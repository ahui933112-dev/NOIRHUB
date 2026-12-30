--====================================================================
-- NOIR HUB | +1 per click helper
-- Place as LocalScript in StarterPlayer > StarterPlayerScripts
--
-- Provenance
--   Map dump DumpedMap2_Map_128329680321338.txt (client rebuild):
--     - Win pads: TouchTransmitter parts under models "Robux Win" and "Win5"
--     - Labels seen: "10x per/click", "50x per/click", "+1B Wins"
--     - NOT in dump: ClickDetector, RemoteEvent, leaderstats
--   UItxt.bin: VERBAL HUB UI template. Only the layout ideas were kept.
--
-- UNKNOWN values stay nil. Their features gate visibly and do nothing else.
--====================================================================

local CONFIG = {
	HUB_NAME          = "NOIR HUB",
	LOGO_ASSET_ID     = nil,     -- UNKNOWN: "rbxassetid://<id>" for the uploaded logo. nil = "N" monogram
	CLICK_REMOTE_NAME = nil,     -- UNKNOWN: RemoteEvent name for the per-click reward (server side)
	CLICK_REMOTE_ARGS = nil,     -- UNKNOWN: argument table the remote expects. {} means no args
	WIN_PAD_PATTERN   = "Win",   -- matched against pad part and model names (from dump)
	SKIP_PAD_PATTERN  = nil,     -- set to "Robux" to skip paid pads. nil = touch all win pads
	CLICK_INTERVAL    = 0.12,    -- seconds between auto clicks. UNCALIBRATED
	WIN_INTERVAL      = 1.5,     -- seconds between pad touches. UNCALIBRATED
	TOGGLE_KEY        = Enum.KeyCode.RightShift,
}

--====================================================================
-- Services and state
--====================================================================
local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LP        = Players.LocalPlayer
local HAS_TOUCH = type(firetouchinterest) == "function"

local state   = { autoWin = false, autoClick = false }
local running = true
local conns   = {}

local function bind(sig, fn)
	local c = sig:Connect(fn)
	table.insert(conns, c)
	return c
end

--====================================================================
-- Pure helpers (checkable without the game)
--====================================================================
local function isFinite(n)
	return type(n) == "number" and n == n and n ~= math.huge and n ~= -math.huge
end

local function nameHas(inst, pattern)
	return string.find(inst.Name, pattern, 1, true) ~= nil
end

-- Walks up from inst to workspace; true if any ancestor name matches the pattern
local function ancestorNameMatches(inst, pattern)
	local cur = inst
	while cur and cur ~= workspace do
		if nameHas(cur, pattern) then return true end
		cur = cur.Parent
	end
	return false
end

-- Nearest pad that has not been visited yet. Returns nil if none left.
local function nearestUnvisited(origin, pads, visited)
	local best, bestD = nil, math.huge
	for _, pad in ipairs(pads) do
		if not visited[pad] and pad.Parent then
			local d = (pad.Position - origin).Magnitude
			if isFinite(d) and d < bestD then
				best, bestD = pad, d
			end
		end
	end
	return best
end

--====================================================================
-- Game access (validated, partial read = failure)
--====================================================================
local function getHRP()
	local char = LP.Character
	if not char then return nil end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hum or hum.Health <= 0 then return nil end
	if not hrp or not hrp:IsA("BasePart") then return nil end
	return hrp
end

local function findWinPads()
	local pads, seen = {}, {}
	for _, d in ipairs(workspace:GetDescendants()) do
		if d:IsA("TouchTransmitter") and d.Parent and d.Parent:IsA("BasePart") then
			local part = d.Parent
			if not seen[part] and ancestorNameMatches(part, CONFIG.WIN_PAD_PATTERN) then
				if not (CONFIG.SKIP_PAD_PATTERN and ancestorNameMatches(part, CONFIG.SKIP_PAD_PATTERN)) then
					seen[part] = true
					table.insert(pads, part)
				end
			end
		end
	end
	return pads
end

local clickRemote = nil
local function resolveClickRemote()
	if clickRemote and clickRemote.Parent then
		return clickRemote
	end
	if not CONFIG.CLICK_REMOTE_NAME then
		return nil, "CLICK_REMOTE_NAME unset"
	end
	if type(CONFIG.CLICK_REMOTE_ARGS) ~= "table" then
		return nil, "CLICK_REMOTE_ARGS unset"
	end
	local r = ReplicatedStorage:FindFirstChild(CONFIG.CLICK_REMOTE_NAME, true)
	if r and r:IsA("RemoteEvent") then
		clickRemote = r
		return r
	end
	return nil, "remote not found: " .. CONFIG.CLICK_REMOTE_NAME
end

--====================================================================
-- Loops
--====================================================================
-- Auto win: touch win pads nearest-first, cycle when all are visited
task.spawn(function()
	local visited = {}
	while running do
		local hrp = state.autoWin and HAS_TOUCH and getHRP() or nil
		if hrp then
			local pads = findWinPads()
			local pad = nearestUnvisited(hrp.Position, pads, visited)
			if pad then
				visited[pad] = true
				firetouchinterest(hrp, pad, 0)
				task.wait(0.05)
				firetouchinterest(hrp, pad, 1)
			else
				visited = {}
			end
			task.wait(CONFIG.WIN_INTERVAL)
		else
			task.wait(0.25)
		end
	end
end)

-- Auto click: fire the configured click remote. Gated until both values are set
task.spawn(function()
	while running do
		if state.autoClick then
			local r = resolveClickRemote()
			if r then
				r:FireServer(table.unpack(CONFIG.CLICK_REMOTE_ARGS))
			end
			task.wait(CONFIG.CLICK_INTERVAL)
		else
			task.wait(0.25)
		end
	end
end)

--====================================================================
-- Hub UI
--====================================================================
local gui = Instance.new("ScreenGui")
gui.Name = "NoirHubUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = LP:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 260)
main.Position = UDim2.new(0.5, -150, 0.5, -130)
main.BackgroundColor3 = Color3.fromRGB(32, 28, 38)
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local logo
if CONFIG.LOGO_ASSET_ID then
	logo = Instance.new("ImageLabel")
	logo.Image = CONFIG.LOGO_ASSET_ID
	logo.BackgroundTransparency = 1
else
	logo = Instance.new("TextLabel")
	logo.Text = "N"
	logo.BackgroundColor3 = Color3.fromRGB(10, 9, 13)
	logo.TextColor3 = Color3.fromRGB(245, 243, 250)
	logo.Font = Enum.Font.GothamBold
	logo.TextSize = 22
	Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)
end
logo.Size = UDim2.fromOffset(40, 40)
logo.Position = UDim2.fromOffset(16, 14)
logo.Parent = main

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Text = CONFIG.HUB_NAME
title.TextColor3 = Color3.fromRGB(245, 243, 250)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Position = UDim2.fromOffset(66, 22)
title.Size = UDim2.fromOffset(220, 24)
title.Parent = main

local function makeToggle(label, y, key)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -32, 0, 40)
	b.Position = UDim2.fromOffset(16, y)
	b.BackgroundColor3 = Color3.fromRGB(66, 58, 74)
	b.TextColor3 = Color3.fromRGB(245, 243, 250)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 15
	b.AutoButtonColor = false
	b.Parent = main
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
	local function refresh()
		b.Text = label .. (state[key] and "  [ON]" or "  [OFF]")
	end
	refresh()
	bind(b.MouseButton1Click, function()
		state[key] = not state[key]
		refresh()
	end)
	return b
end

makeToggle("Auto Win", 64, "autoWin")
makeToggle("Auto Click", 112, "autoClick")

local status = Instance.new("TextLabel")
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(196, 190, 206)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.TextWrapped = true
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextYAlignment = Enum.TextYAlignment.Top
status.Position = UDim2.fromOffset(16, 166)
status.Size = UDim2.new(1, -32, 0, 44)
status.Parent = main

local unloadBtn = Instance.new("TextButton")
unloadBtn.Size = UDim2.new(1, -32, 0, 30)
unloadBtn.Position = UDim2.fromOffset(16, 218)
unloadBtn.BackgroundColor3 = Color3.fromRGB(214, 58, 68)
unloadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
unloadBtn.Font = Enum.Font.GothamBold
unloadBtn.TextSize = 13
unloadBtn.Text = "Unload"
unloadBtn.AutoButtonColor = false
unloadBtn.Parent = main
Instance.new("UICorner", unloadBtn).CornerRadius = UDim.new(0, 8)

local function statusText()
	local parts = {}
	if not HAS_TOUCH then
		table.insert(parts, "auto win: executor lacks firetouchinterest")
	end
	local _, why = resolveClickRemote()
	if why then
		table.insert(parts, "auto click: " .. why)
	end
	return #parts == 0 and "ready" or table.concat(parts, " | ")
end

local function unload()
	running = false
	state.autoWin = false
	state.autoClick = false
	for _, c in ipairs(conns) do
		c:Disconnect()
	end
	gui:Destroy()
end

bind(unloadBtn.MouseButton1Click, unload)

bind(UserInputService.InputBegan, function(input, gp)
	if gp then return end
	if input.KeyCode == CONFIG.TOGGLE_KEY then
		main.Visible = not main.Visible
	end
end)

-- Status refresh (exits when unloaded)
task.spawn(function()
	while running do
		status.Text = statusText()
		task.wait(1)
	end
end)
