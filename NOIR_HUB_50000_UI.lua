--====================================================================
--  NOIR HUB  •  UI Template  (v3.0.1 BETA)
--  ไอคอนทั้งหมดวาดด้วยโค้ด (ไม่ใช้ ImageId)
--  กด RightShift = ซ่อน/แสดง UI
--====================================================================

-- // Services
local Players             = game:GetService("Players")
local TweenService        = game:GetService("TweenService")
local UserInputService    = game:GetService("UserInputService")
local RunService          = game:GetService("RunService")
local Stats               = game:GetService("Stats")
local Lighting            = game:GetService("Lighting")
local LocalizationService = game:GetService("LocalizationService")
local MarketplaceService  = game:GetService("MarketplaceService")
local VirtualInputManager  = game:GetService("VirtualInputManager")

local LP    = Players.LocalPlayer
local START = os.clock()
local W, H  = 1040, 640

local CONFIG = {
    ClicksPerSecond = 8,
    AutoWinInterval = 3.5,
    WinTarget = 50000,
    WalkSpeed = 16,
    JumpPower = 50,
}
local running = true
local autoClick, autoWin, selectingTarget = false, false, false
local clickPoint = nil
local autoClickToggle, autoWinToggle
local targetStatus, winTargetStatus
local infoLabels = {}

-- // Theme
local T = {
    Glass  = Color3.fromRGB(16, 16, 19),
    Side   = Color3.fromRGB(10, 10, 12),
    Nav1   = Color3.fromRGB(30, 27, 22),
    Nav2   = Color3.fromRGB(13, 13, 16),
    Panel1 = Color3.fromRGB(17, 17, 20),
    Panel2 = Color3.fromRGB(30, 25, 17),
    Bar    = Color3.fromRGB(12, 12, 15),
    Card   = Color3.fromRGB(9, 9, 12),
    Dark   = Color3.fromRGB(22, 20, 16),
    Text   = Color3.fromRGB(245, 243, 238),
    Sub    = Color3.fromRGB(190, 185, 174),
    Dim    = Color3.fromRGB(125, 121, 113),
    Green  = Color3.fromRGB(255, 178, 36),
    Purple = Color3.fromRGB(160, 116, 48),
    Red    = Color3.fromRGB(220, 65, 65),
    Orange = Color3.fromRGB(255, 178, 36),
    Pink   = Color3.fromRGB(255, 205, 105),
    Yellow = Color3.fromRGB(255, 210, 112),
    White  = Color3.new(1, 1, 1),
}
local Bold, Medium, Regular = Enum.Font.GothamBold, Enum.Font.GothamMedium, Enum.Font.Gotham

--====================================================================
-- // Helpers
--====================================================================
local function new(class, props, children)
	local o = Instance.new(class)
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then parent = v else o[k] = v end
	end
	for _, c in ipairs(children or {}) do c.Parent = o end
	if parent then o.Parent = parent end
	return o
end
local function corner(r) return new("UICorner", {CornerRadius = UDim.new(0, r)}) end
local function stroke(color, th, tr)
	return new("UIStroke", {Color = color, Thickness = th or 1, Transparency = tr or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
end
local function gradient(c1, c2, rot)
	return new("UIGradient", {Color = ColorSequence.new(c1, c2), Rotation = rot or 90})
end
local function tween(o, t, props, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint,
		dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end
local function mkLabel(parent, txt, size, color, font, props)
	local l = new("TextLabel", {
		BackgroundTransparency = 1, Text = txt, TextSize = size, TextColor3 = color or T.Text,
		Font = font or Regular, TextXAlignment = Enum.TextXAlignment.Left,
		Size = UDim2.fromOffset(260, size + 6), Parent = parent,
	})
	for k, v in pairs(props or {}) do l[k] = v end
	return l
end

--====================================================================
-- // Icon Engine (วาดบนกริด 24x24 แล้ว scale ตามขนาด)
--====================================================================
local D = {}
local function S(c) return c:GetAttribute("S") or 1 end

function D.line(c, k, x1, y1, x2, y2, th)
	th = th or 2
	local dx, dy = x2 - x1, y2 - y1
	local len = math.sqrt(dx * dx + dy * dy)
	return new("Frame", {
		AnchorPoint = Vector2.new(.5, .5), BorderSizePixel = 0, BackgroundColor3 = k,
		Position = UDim2.fromScale(((x1 + x2) / 2) / 24, ((y1 + y2) / 2) / 24),
		Size = UDim2.fromScale((len + th) / 24, th / 24),
		Rotation = math.deg(math.atan2(dy, dx)), Parent = c,
	}, {corner(999)})
end
function D.poly(c, k, pts, th, closed)
	for i = 1, #pts - 1 do
		D.line(c, k, pts[i][1], pts[i][2], pts[i + 1][1], pts[i + 1][2], th)
	end
	if closed then
		D.line(c, k, pts[#pts][1], pts[#pts][2], pts[1][1], pts[1][2], th)
	end
end
function D.circle(c, k, cx, cy, r, th)
	th = th or 2
	local f = new("Frame", {
		AnchorPoint = Vector2.new(.5, .5), BackgroundTransparency = 1,
		Position = UDim2.fromScale(cx / 24, cy / 24),
		Size = UDim2.fromScale((2 * r - th) / 24, (2 * r - th) / 24), Parent = c,
	}, {corner(999)})
	new("UIStroke", {Color = k, Thickness = math.max(1, th * S(c)), Parent = f})
	return f
end
function D.ellipse(c, k, cx, cy, rx, ry, th)
	th = th or 2
	local f = new("Frame", {
		AnchorPoint = Vector2.new(.5, .5), BackgroundTransparency = 1,
		Position = UDim2.fromScale(cx / 24, cy / 24),
		Size = UDim2.fromScale((2 * rx - th) / 24, (2 * ry - th) / 24), Parent = c,
	}, {new("UICorner", {CornerRadius = UDim.new(1, 0)})})
	new("UIStroke", {Color = k, Thickness = math.max(1, th * S(c)), Parent = f})
end
function D.dot(c, k, cx, cy, r)
	return new("Frame", {
		AnchorPoint = Vector2.new(.5, .5), BorderSizePixel = 0, BackgroundColor3 = k,
		Position = UDim2.fromScale(cx / 24, cy / 24),
		Size = UDim2.fromScale(2 * r / 24, 2 * r / 24), Parent = c,
	}, {corner(999)})
end
function D.rect(c, k, x, y, w, h, rad, th)
	th = th or 2
	local f = new("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromScale((x + th / 2) / 24, (y + th / 2) / 24),
		Size = UDim2.fromScale((w - th) / 24, (h - th) / 24), Parent = c,
	}, {corner(math.floor((rad or 0) * S(c)))})
	new("UIStroke", {Color = k, Thickness = math.max(1, th * S(c)), Parent = f})
end
function D.box(c, k, x, y, w, h, rad)
	return new("Frame", {
		BorderSizePixel = 0, BackgroundColor3 = k,
		Position = UDim2.fromScale(x / 24, y / 24),
		Size = UDim2.fromScale(w / 24, h / 24), Parent = c,
	}, {corner(math.floor((rad or 0) * S(c)))})
end

local Icons = {}
Icons.home = function(c, k)
	D.poly(c, k, {{2.5, 11.5}, {12, 3}, {21.5, 11.5}})
	D.poly(c, k, {{5.5, 9}, {5.5, 21}, {18.5, 21}, {18.5, 9}})
	D.rect(c, k, 9.8, 13.5, 4.4, 7.5, 1)
end
Icons.layers = function(c, k)
	D.poly(c, k, {{12, 3}, {21, 8}, {12, 13}, {3, 8}}, 2, true)
	D.poly(c, k, {{3, 12.5}, {12, 17.5}, {21, 12.5}})
	D.poly(c, k, {{3, 16.5}, {12, 21.5}, {21, 16.5}})
end
Icons.gear = function(c, k)
	for i = 0, 7 do
		local a = math.rad(i * 45)
		D.line(c, k, 12 + math.cos(a) * 7, 12 + math.sin(a) * 7, 12 + math.cos(a) * 9.6, 12 + math.sin(a) * 9.6, 3.4)
	end
	D.circle(c, k, 12, 12, 7.2, 2)
	D.circle(c, k, 12, 12, 3, 2)
end
Icons.palette = function(c, k)
	D.circle(c, k, 12, 12, 9.5, 2)
	D.dot(c, k, 8, 9.5, 1.4) D.dot(c, k, 12, 7, 1.4)
	D.dot(c, k, 16, 9.5, 1.4) D.dot(c, k, 15.5, 14.8, 1.6)
end
Icons.info = function(c, k)
	D.circle(c, k, 12, 12, 9.5, 2)
	D.dot(c, k, 12, 7.6, 1.4)
	D.line(c, k, 12, 11, 12, 16.8, 2.2)
end
Icons.alert = function(c, k)
	D.circle(c, k, 12, 12, 9.5, 2)
	D.line(c, k, 12, 7, 12, 13, 2.2)
	D.dot(c, k, 12, 16.6, 1.4)
end
Icons.pulse = function(c, k) D.poly(c, k, {{2, 12}, {6, 12}, {9, 5}, {14, 19}, {17, 12}, {22, 12}}) end
Icons.music = function(c, k)
	D.dot(c, k, 7, 18, 2.8) D.dot(c, k, 17, 16, 2.8)
	D.line(c, k, 9.6, 18, 9.6, 5) D.line(c, k, 19.6, 16, 19.6, 3.5)
	D.line(c, k, 9.6, 5, 19.6, 3.5, 2.6)
end
Icons.code = function(c, k)
	D.poly(c, k, {{8, 6}, {2.5, 12}, {8, 18}})
	D.poly(c, k, {{16, 6}, {21.5, 12}, {16, 18}})
	D.line(c, k, 14, 4, 10, 20)
end
Icons.cloud = function(c, k)
	D.dot(c, k, 8.5, 14, 4.8) D.dot(c, k, 14, 11, 6) D.dot(c, k, 18.5, 15, 3.8)
	D.box(c, k, 4, 14.5, 16.5, 4.3, 2)
end
Icons.folder = function(c, k) D.poly(c, k, {{3, 5.5}, {9.5, 5.5}, {11.5, 8}, {21, 8}, {21, 19}, {3, 19}}, 2, true) end
Icons.shield = function(c, k) D.poly(c, k, {{12, 2.5}, {20, 5.5}, {19.2, 13}, {12, 21.5}, {4.8, 13}, {4, 5.5}}, 2, true) end
Icons.expand = function(c, k)
	D.line(c, k, 14, 10, 20, 4) D.poly(c, k, {{15, 4}, {20, 4}, {20, 9}})
	D.line(c, k, 10, 14, 4, 20) D.poly(c, k, {{4, 15}, {4, 20}, {9, 20}})
end
Icons.compress = function(c, k)
	D.line(c, k, 20, 4, 14, 10) D.poly(c, k, {{14, 5}, {14, 10}, {19, 10}})
	D.line(c, k, 4, 20, 10, 14) D.poly(c, k, {{5, 14}, {10, 14}, {10, 19}})
end
Icons.search = function(c, k) D.circle(c, k, 10.5, 10.5, 7, 2) D.line(c, k, 15.5, 15.5, 20.5, 20.5, 2.4) end
Icons.chevrons = function(c, k)
	D.poly(c, k, {{5, 6}, {11, 12}, {5, 18}})
	D.poly(c, k, {{13, 6}, {19, 12}, {13, 18}})
end
Icons.chevLeft  = function(c, k) D.poly(c, k, {{15, 5}, {8, 12}, {15, 19}}, 2.2) end
Icons.chevRight = function(c, k) D.poly(c, k, {{9, 5}, {16, 12}, {9, 19}}, 2.2) end
Icons.chevDown  = function(c, k) D.poly(c, k, {{5, 9}, {12, 16}, {19, 9}}, 2.2) end
Icons.chevUp    = function(c, k) D.poly(c, k, {{4, 16}, {12, 7}, {20, 16}}, 3) end
Icons.sidebar = function(c, k) D.rect(c, k, 3, 4, 18, 16, 3) D.line(c, k, 9.5, 5, 9.5, 19) end
Icons.monitor = function(c, k)
	D.rect(c, k, 3, 3.5, 18, 13.5, 2)
	D.line(c, k, 12, 17, 12, 20) D.line(c, k, 8, 20.5, 16, 20.5)
	D.dot(c, k, 12, 8.8, 2) D.box(c, k, 8.6, 11.6, 6.8, 2.6, 1.2)
end
Icons.pin = function(c, k)
	D.circle(c, k, 12, 9.5, 7, 2)
	D.line(c, k, 6.3, 13.4, 12, 21) D.line(c, k, 17.7, 13.4, 12, 21)
	D.circle(c, k, 12, 9.5, 2.6, 2)
end
Icons.notes = function(c, k)
	D.line(c, k, 3, 6, 20, 6) D.line(c, k, 3, 11, 20, 11) D.line(c, k, 3, 16, 11, 16)
	D.line(c, k, 14.5, 20.5, 21, 14, 3)
end
Icons.sun = function(c, k)
	D.dot(c, k, 12, 12, 4.6)
	for i = 0, 7 do
		local a = math.rad(i * 45)
		D.line(c, k, 12 + math.cos(a) * 7.4, 12 + math.sin(a) * 7.4, 12 + math.cos(a) * 10, 12 + math.sin(a) * 10, 2)
	end
end
Icons.close = function(c, k) D.line(c, k, 6, 6, 18, 18, 2.6) D.line(c, k, 18, 6, 6, 18, 2.6) end
Icons.star = function(c, k)
	local pts = {}
	for i = 0, 9 do
		local a = math.rad(-90 + i * 36)
		local r = (i % 2 == 0) and 9.5 or 4.2
		table.insert(pts, {12 + math.cos(a) * r, 12.8 + math.sin(a) * r})
	end
	D.poly(c, k, pts, 1.8, true)
end
Icons.server = function(c, k)
	for _, y in ipairs({3, 9.5, 16}) do
		D.rect(c, k, 3, y, 18, 5.5, 1.5)
		D.dot(c, k, 7, y + 2.75, 1)
	end
end
Icons.globe = function(c, k)
	D.circle(c, k, 12, 12, 9.5, 2)
	D.ellipse(c, k, 12, 12, 4.2, 9.5, 2)
	D.line(c, k, 3, 12, 21, 12)
end
Icons.gamepad = function(c, k)
	D.rect(c, k, 2, 7, 20, 11, 5)
	D.line(c, k, 6, 12.5, 10, 12.5) D.line(c, k, 8, 10.5, 8, 14.5)
	D.dot(c, k, 15.5, 11.3, 1.2) D.dot(c, k, 17.5, 13.8, 1.2)
end
Icons.user = function(c, k)
	D.circle(c, k, 12, 8, 4.2, 2)
	D.poly(c, k, {{4, 21}, {5, 16.5}, {8.5, 14}, {15.5, 14}, {19, 16.5}, {20, 21}})
end
Icons.send = function(c, k)
	D.poly(c, k, {{3, 11}, {21, 3}, {14, 21}, {11, 13}}, 2, true)
	D.line(c, k, 11, 13, 21, 3)
end
Icons.bolt = function(c, k) D.poly(c, k, {{13, 2}, {5, 14}, {12, 14}, {11, 22}, {19, 10}, {12, 10}}, 2, true) end

local function icon(name, parent, size, color, pos)
	local c = new("Frame", {Name = "Icon_" .. name, BackgroundTransparency = 1,
		Size = UDim2.fromOffset(size, size), Position = pos or UDim2.new(), Parent = parent})
	c:SetAttribute("S", size / 24)
	if Icons[name] then Icons[name](c, color or T.Text) end
	return c
end
local function tweenIcon(c, t, color)
	for _, d in ipairs(c:GetDescendants()) do
		if d:IsA("UIStroke") then tween(d, t, {Color = color})
		elseif d:IsA("Frame") and d.BackgroundTransparency < 1 then tween(d, t, {BackgroundColor3 = color}) end
	end
end

--====================================================================
-- // ScreenGui
--====================================================================
local function getParent()
	local ok, hui = pcall(function() return gethui and gethui() end)
	if ok and hui then return hui end
	local ok2 = pcall(function()
		local f = Instance.new("Folder"); f.Parent = game:GetService("CoreGui"); f:Destroy()
	end)
	if ok2 then return game:GetService("CoreGui") end
	return LP:WaitForChild("PlayerGui")
end
local GuiParent = getParent()
local old = GuiParent:FindFirstChild("NOIR_HUB_UI")
if old then old:Destroy() end

local Gui = new("ScreenGui", {Name = "NOIR_HUB_UI", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999, Parent = GuiParent})

local Conns = {}
local function bind(sig, fn) local c = sig:Connect(fn) table.insert(Conns, c) return c end
Gui.Destroying:Connect(function()
    running = false
    autoClick = false
    autoWin = false
    for _, c in ipairs(Conns) do pcall(function() c:Disconnect() end) end
end)

-- // Notifications
local ToastHolder = new("Frame", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -20, 1, -20),
	Size = UDim2.fromOffset(290, 400), BackgroundTransparency = 1, Parent = Gui},
	{new("UIListLayout", {VerticalAlignment = Enum.VerticalAlignment.Bottom, Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder})})

local function notify(title, msg, col)
	col = col or T.Green
	local holder = new("Frame", {Size = UDim2.fromOffset(290, 64), BackgroundTransparency = 1, Parent = ToastHolder})
	local f = new("Frame", {Position = UDim2.fromOffset(320, 0), Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = T.Card, Parent = holder}, {corner(10), stroke(col, 1.2, .4)})
	new("Frame", {Position = UDim2.fromOffset(8, 12), Size = UDim2.new(0, 3, 1, -24),
		BackgroundColor3 = col, BorderSizePixel = 0, Parent = f}, {corner(2)})
	mkLabel(f, title, 14, T.Text, Bold, {Position = UDim2.fromOffset(20, 10)})
	mkLabel(f, msg, 12, T.Sub, Regular, {Position = UDim2.fromOffset(20, 32), Size = UDim2.new(1, -30, 0, 16),
		TextTruncate = Enum.TextTruncate.AtEnd})
	local prog = new("Frame", {Position = UDim2.new(0, 10, 1, -3), Size = UDim2.new(1, -20, 0, 2),
		BackgroundColor3 = col, BorderSizePixel = 0, Parent = f})
	tween(f, .45, {Position = UDim2.fromOffset(0, 0)}, Enum.EasingStyle.Back)
	tween(prog, 3, {Size = UDim2.new(0, 0, 0, 2)}, Enum.EasingStyle.Linear)
	task.delay(3, function()
		tween(f, .35, {Position = UDim2.fromOffset(320, 0)}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			.Completed:Wait()
		holder:Destroy()
	end)
end

-- // Ripple effect
local function ripple(btn)
	local m = UserInputService:GetMouseLocation()
	local rel = (m - btn.AbsolutePosition) / btn.AbsoluteSize
	btn.ClipsDescendants = true
	local r = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(rel.X, rel.Y),
		Size = UDim2.fromScale(0, 0), SizeConstraint = Enum.SizeConstraint.RelativeXX,
		BackgroundColor3 = T.White, BackgroundTransparency = .75, Parent = btn},
		{new("UICorner", {CornerRadius = UDim.new(1, 0)})})
	tween(r, .6, {Size = UDim2.fromScale(2.4, 2.4), BackgroundTransparency = 1}).Completed:Connect(function()
		r:Destroy()
	end)
end

-- // Icon button
local function iconButton(parent, name, size, pos, color, bg, iconScale)
	local b = new("TextButton", {Text = "", AutoButtonColor = false, Size = UDim2.fromOffset(size, size),
		Position = pos, BackgroundColor3 = bg or T.White, BackgroundTransparency = bg and 0 or 1,
		Parent = parent}, {corner(bg and 5 or 8)})
	local sc = new("UIScale", {Parent = b})
	local ic = icon(name, b, math.floor(size * (iconScale or .58)), color or T.Text)
	ic.AnchorPoint = Vector2.new(.5, .5)
	ic.Position = UDim2.fromScale(.5, .5)
	b.MouseEnter:Connect(function() tween(b, .2, {BackgroundTransparency = bg and .25 or .88}) end)
	b.MouseLeave:Connect(function()
		tween(b, .2, {BackgroundTransparency = bg and 0 or 1})
		tween(sc, .2, {Scale = 1})
	end)
	b.MouseButton1Down:Connect(function() tween(sc, .12, {Scale = .86}) end)
	b.MouseButton1Up:Connect(function() tween(sc, .35, {Scale = 1}, Enum.EasingStyle.Back) end)
	return b, ic
end

--====================================================================
-- // Main window
--====================================================================
local Main = new("Frame", {Name = "Main", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
	Size = UDim2.fromOffset(W, H), BackgroundColor3 = T.Glass, BackgroundTransparency = .28,
	ClipsDescendants = true, Visible = false, Parent = Gui},
	{corner(26), stroke(T.White, 2, .35)})
local MainScale = new("UIScale", {Scale = 0, Parent = Main})
local userScale = 1
local maximized = false
local function fitScale()
	local vp = workspace.CurrentCamera.ViewportSize
	if maximized then return math.min(vp.X * .97 / W, vp.Y * .97 / H) end
	return math.min(1, vp.X * .92 / W, vp.Y * .92 / H) * userScale
end

local switchTab -- forward declare

-- ========== SIDEBAR ==========
local Sidebar = new("Frame", {Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(200, 616),
	BackgroundTransparency = 1, Parent = Main})

local LogoCard = new("Frame", {Size = UDim2.fromOffset(200, 108), BackgroundColor3 = T.Side, Parent = Sidebar},
	{corner(16), stroke(T.White, 1, .85)})
icon("home", LogoCard, 44, T.Text, UDim2.fromOffset(18, 32))
mkLabel(LogoCard, "NOIR HUB", 16, T.Text, Medium, {Position = UDim2.fromOffset(74, 36)})
mkLabel(LogoCard, "+1 CLICK  •  GAME TOOLS", 9, T.Dim, Regular, {Position = UDim2.fromOffset(74, 58)})

local NavCard = new("Frame", {Position = UDim2.fromOffset(0, 116), Size = UDim2.fromOffset(200, 380),
	BackgroundColor3 = T.White, Parent = Sidebar},
	{corner(16), stroke(T.White, 1, .8), gradient(T.Nav1, T.Nav2, 90)})

local NavList = new("ScrollingFrame", {Position = UDim2.fromOffset(6, 10), Size = UDim2.new(1, -12, 1, -20),
	BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = T.Sub,
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = NavCard},
	{new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder})})

local activeNav
local function setNav(item)
	if activeNav == item then return end
	if activeNav then
		tween(activeNav.btn, .25, {BackgroundTransparency = 1})
		tween(activeNav.bar, .25, {Size = UDim2.fromOffset(3, 0)})
		tween(activeNav.text, .25, {TextColor3 = T.Sub})
		tweenIcon(activeNav.icon, .25, T.Sub)
	end
	activeNav = item
	tween(item.btn, .25, {BackgroundTransparency = .1})
	tween(item.bar, .4, {Size = UDim2.fromOffset(3, 26)}, Enum.EasingStyle.Back)
	tween(item.text, .25, {TextColor3 = T.Text})
	tweenIcon(item.icon, .25, T.Text)
end

local navItems = {}
local function navItem(parent, order, iconName, text, onClick)
	local btn = new("TextButton", {Text = "", AutoButtonColor = false, LayoutOrder = order,
		Size = UDim2.new(1, -6, 0, 50), BackgroundColor3 = T.Dark, BackgroundTransparency = 1, Parent = parent},
		{corner(8)})
	local bar = new("Frame", {AnchorPoint = Vector2.new(0, .5), Position = UDim2.new(0, 6, .5, 0),
		Size = UDim2.fromOffset(3, 0), BackgroundColor3 = T.White, BorderSizePixel = 0, Parent = btn}, {corner(2)})
	local ic = icon(iconName, btn, 20, T.Sub, UDim2.fromOffset(20, 15))
	local tx = mkLabel(btn, text, 15, T.Sub, Regular, {Position = UDim2.fromOffset(50, 14),
		Size = UDim2.fromOffset(62, 22), TextTruncate = Enum.TextTruncate.AtEnd})
	local star, starIc = iconButton(btn, "star", 26, UDim2.new(1, -34, 0, 12), T.Sub, nil, .7)
	local fav = false
	star.MouseButton1Click:Connect(function()
		fav = not fav
		tweenIcon(starIc, .25, fav and T.Yellow or T.Sub)
		notify(fav and "Favorited" or "Removed", text .. (fav and " added to favorites" or " removed"), T.Yellow)
	end)
	local item = {btn = btn, bar = bar, icon = ic, text = tx}
	btn.MouseEnter:Connect(function() if activeNav ~= item then tween(btn, .2, {BackgroundTransparency = .6}) end end)
	btn.MouseLeave:Connect(function() if activeNav ~= item then tween(btn, .2, {BackgroundTransparency = 1}) end end)
	btn.MouseButton1Click:Connect(function()
		ripple(btn)
		setNav(item)
		if onClick then onClick() end
	end)
	table.insert(navItems, item)
	return item
end

local function navSection(order, iconName, title, items)
	local head = new("TextButton", {Text = "", AutoButtonColor = false, LayoutOrder = order,
		Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1, Parent = NavList})
	icon(iconName, head, 20, T.Sub, UDim2.fromOffset(14, 13))
	mkLabel(head, title, 15, T.Sub, Medium, {Position = UDim2.fromOffset(46, 12), Size = UDim2.fromOffset(100, 22)})
	local chev = icon("chevDown", head, 14, T.Sub, UDim2.new(1, -30, 0, 16))
	local full = #items * 54 + 2
	local holder = new("Frame", {LayoutOrder = order + 1, BackgroundTransparency = 1, ClipsDescendants = true,
		Size = UDim2.new(1, 0, 0, full), Parent = NavList}, {
		new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}),
		new("UIPadding", {PaddingLeft = UDim.new(0, 14), PaddingTop = UDim.new(0, 2)}),
	})
	local created = {}
	for i, it in ipairs(items) do created[i] = navItem(holder, i, it[1], it[2], it[3]) end
	local open = true
	head.MouseButton1Click:Connect(function()
		open = not open
		tween(holder, .4, {Size = UDim2.new(1, 0, 0, open and full or 0)})
		tween(chev, .4, {Rotation = open and 0 or -90})
	end)
	return created
end

local elemItems = navSection(1, "layers", "Elements", {
	{"home", "Home", function() switchTab(1) end},
	{"gear", "Controls", function() switchTab(3) end},
	{"palette", "Visuals", function() switchTab(3) end},
})
navSection(3, "info", "Other", {
	{"pulse", "Metrics", function() switchTab(2) end},
})

-- Profile
local Profile = new("Frame", {Position = UDim2.fromOffset(0, 504), Size = UDim2.fromOffset(200, 58),
	BackgroundColor3 = Color3.fromRGB(104, 94, 112), Parent = Sidebar}, {corner(14), stroke(T.White, 1, .85)})
local ProfileAvatar = new("ImageLabel", {Position = UDim2.fromOffset(10, 9), Size = UDim2.fromOffset(40, 40),
	BackgroundColor3 = T.Dark, Parent = Profile}, {corner(20)})
new("Frame", {Position = UDim2.fromOffset(40, 39), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = T.Green,
	Parent = Profile}, {corner(5), stroke(Color3.fromRGB(104, 94, 112), 2)})
mkLabel(Profile, LP.DisplayName, 14, T.Text, Medium, {Position = UDim2.fromOffset(60, 11),
	Size = UDim2.fromOffset(130, 18), TextTruncate = Enum.TextTruncate.AtEnd})
mkLabel(Profile, "@" .. LP.Name, 12, T.Dim, Regular, {Position = UDim2.fromOffset(60, 30),
	Size = UDim2.fromOffset(130, 16), TextTruncate = Enum.TextTruncate.AtEnd})

-- Bottom bar
local BottomBar = new("Frame", {Position = UDim2.fromOffset(0, 570), Size = UDim2.fromOffset(200, 46),
	BackgroundColor3 = T.Side, Parent = Sidebar}, {corner(14), stroke(T.White, 1, .85)})
local bMusic = iconButton(BottomBar, "music", 36, UDim2.fromOffset(18, 5), T.Sub)
local bCode  = iconButton(BottomBar, "code", 36, UDim2.fromOffset(82, 5), T.Sub)
local bCloud = iconButton(BottomBar, "cloud", 36, UDim2.fromOffset(146, 5), T.Sub)

-- ========== CONTENT PANEL ==========
local Content = new("Frame", {Position = UDim2.fromOffset(222, 12), Size = UDim2.fromOffset(806, 560),
	BackgroundColor3 = T.White, Parent = Main}, {corner(14), gradient(T.Panel1, T.Panel2, 90)})
local BorderStroke = new("UIStroke", {Thickness = 2.5, Color = T.White,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = Content})
local BorderGrad = new("UIGradient", {Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 220, 90)),
	ColorSequenceKeypoint.new(.5, Color3.fromRGB(190, 255, 140)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 220, 90)),
}), Parent = BorderStroke})

-- Top bar
local TopBar = new("Frame", {Size = UDim2.fromOffset(806, 72), BackgroundTransparency = 1, Parent = Content})
new("Frame", {Position = UDim2.fromOffset(0, 72), Size = UDim2.fromOffset(806, 1), BackgroundColor3 = T.White,
	BackgroundTransparency = .85, BorderSizePixel = 0, Parent = Content})
local tSidebar = iconButton(TopBar, "sidebar", 36, UDim2.fromOffset(14, 18), T.Text)
local tPrev    = iconButton(TopBar, "chevLeft", 32, UDim2.fromOffset(56, 20), T.Text)
local tNext    = iconButton(TopBar, "chevRight", 32, UDim2.fromOffset(88, 20), T.Dim)
local TitleLbl = mkLabel(TopBar, "NOIR HUB", 19, T.Text, Medium, {Position = UDim2.fromOffset(134, 10)})
local SubLbl   = mkLabel(TopBar, "NOIR HUB game controls", 14, T.Sub, Regular,
	{Position = UDim2.fromOffset(134, 40), Size = UDim2.fromOffset(280, 18)})

local Ver = new("TextLabel", {Position = UDim2.fromOffset(420, 20), Size = UDim2.fromOffset(58, 26),
	BackgroundColor3 = T.Dark, BackgroundTransparency = .3, Text = "v3.0.1", TextSize = 11, Font = Medium,
	TextColor3 = T.Sub, Parent = TopBar}, {corner(13), stroke(T.Sub, 1, .5)})
local Beta = new("TextLabel", {Position = UDim2.fromOffset(484, 20), Size = UDim2.fromOffset(60, 26),
	BackgroundColor3 = T.Purple, Text = "BETA", TextSize = 11, Font = Bold, TextColor3 = T.White,
	Parent = TopBar}, {corner(13), stroke(Color3.fromRGB(170, 150, 255), 1, .3)})

local Toolbar = new("Frame", {Position = UDim2.fromOffset(806 - 262 - 14, 14), Size = UDim2.fromOffset(262, 44),
	BackgroundTransparency = 1, Parent = TopBar}, {corner(10), stroke(T.White, 1.2, .45)})
local toolNames = {"folder", "gear", "shield", "expand", "search", "compress", "chevrons"}
local tools = {}
for i, n in ipairs(toolNames) do
	tools[n] = iconButton(Toolbar, n, 34, UDim2.fromOffset(6 + (i - 1) * 36, 5), T.Text)
end

-- Tabs
local TabBar = new("Frame", {Position = UDim2.fromOffset(8, 80), Size = UDim2.fromOffset(790, 40),
	BackgroundColor3 = Color3.fromRGB(70, 62, 78), BackgroundTransparency = .35, Parent = Content}, {corner(10)})
local TabPill = new("Frame", {Position = UDim2.fromOffset(6, 5), Size = UDim2.fromOffset(92, 30),
	BackgroundColor3 = T.Dark, Parent = TabBar}, {corner(15), stroke(T.White, 1, .9)})
local tabNames = {"Main", "Network", "Scripts", "Direct"}
local tabSubs = {"NOIR HUB game controls", "Live connection statistics",
	"Auto Click, Auto Win and player settings", "Direct notes & messages"}
local tabButtons = {}
for i, n in ipairs(tabNames) do
	local b = new("TextButton", {Text = n, AutoButtonColor = false, Font = Medium, TextSize = 14,
		TextColor3 = i == 1 and T.Text or T.Sub, BackgroundTransparency = 1,
		Position = UDim2.fromOffset(6 + (i - 1) * 104, 5), Size = UDim2.fromOffset(92, 30), Parent = TabBar})
	tabButtons[i] = b
end

local PagesHolder = new("Frame", {Position = UDim2.fromOffset(0, 126), Size = UDim2.fromOffset(806, 430),
	BackgroundTransparency = 1, ClipsDescendants = true, Parent = Content})
local Pages = {}
for i = 1, 4 do
	Pages[i] = new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = i == 1,
		Parent = PagesHolder})
end

local currentTab = 1
switchTab = function(i)
	i = math.clamp(i, 1, #Pages)
	if i == currentTab then return end
	local dir = i > currentTab and 1 or -1
	for j, p in ipairs(Pages) do if j ~= i then p.Visible = false end end
	Pages[i].Position = UDim2.fromOffset(40 * dir, 0)
	Pages[i].Visible = true
	tween(Pages[i], .45, {Position = UDim2.fromOffset(0, 0)})
	currentTab = i
	tween(TabPill, .45, {Position = UDim2.fromOffset(tabButtons[i].Position.X.Offset, 5)}, Enum.EasingStyle.Quint)
	for j, tb in ipairs(tabButtons) do tween(tb, .25, {TextColor3 = j == i and T.Text or T.Sub}) end
	SubLbl.Text = tabSubs[i]
	SubLbl.TextTransparency = 1
	tween(SubLbl, .4, {TextTransparency = 0})
end
for i, b in ipairs(tabButtons) do b.MouseButton1Click:Connect(function() switchTab(i) end) end

-- // Info card builder
local function infoCard(parent, title, iconName, nLines, x, y, w, h)
	local f = new("Frame", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w or 375, h or 124),
		BackgroundColor3 = T.Card, Parent = parent}, {corner(12)})
	local st = stroke(T.White, 1, .92); st.Parent = f
	local sc = new("UIScale", {Parent = f})
	mkLabel(f, title, 16, T.Text, Bold, {Position = UDim2.fromOffset(16, 16)})
	icon(iconName, f, 24, T.Text, UDim2.new(1, -42, 0, 14))
	local lines = {}
	for i = 1, nLines do
		lines[i] = mkLabel(f, "...", 13, Color3.fromRGB(222, 220, 228), Regular, {
			Position = UDim2.fromOffset(16, 46 + (i - 1) * 18), Size = UDim2.new(1, -32, 0, 16),
			TextTruncate = Enum.TextTruncate.AtEnd})
	end
	f.MouseEnter:Connect(function()
		tween(sc, .3, {Scale = 1.02}, Enum.EasingStyle.Back)
		tween(st, .3, {Transparency = .5, Color = T.Green})
	end)
	f.MouseLeave:Connect(function()
		tween(sc, .3, {Scale = 1})
		tween(st, .3, {Transparency = .92, Color = T.White})
	end)
	return f, lines
end

--====================================================================
-- // PAGE 1 : MAIN
--====================================================================
local P1 = Pages[1]
local SubRow = new("Frame", {Position = UDim2.fromOffset(14, 0), Size = UDim2.fromOffset(778, 40),
	BackgroundTransparency = 1, Parent = P1})
local SubLine = new("Frame", {Position = UDim2.fromOffset(28, 36), Size = UDim2.fromOffset(40, 2),
	BackgroundColor3 = T.White, BorderSizePixel = 0, Parent = SubRow}, {corner(1)})
local subDefs = {{"shield", "Info"}, {"user"}, {"monitor"}, {"globe"}, {"server"}, {"gamepad"}}
for i, d in ipairs(subDefs) do
	local x = i == 1 and 0 or 100 + (i - 2) * 120
	local b = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
		Position = UDim2.fromOffset(x, 2), Size = UDim2.fromOffset(d[2] and 80 or 40, 32), Parent = SubRow})
	icon(d[1], b, 20, i == 1 and T.Orange or T.Sub, UDim2.fromOffset(d[2] and 4 or 10, 6))
	if d[2] then mkLabel(b, d[2], 15, T.Text, Medium, {Position = UDim2.fromOffset(32, 6), Size = UDim2.fromOffset(50, 20)}) end
	b.MouseButton1Click:Connect(function()
		tween(SubLine, .35, {Position = UDim2.fromOffset(x + (d[2] and 28 or 0), 36)}, Enum.EasingStyle.Back)
		if i > 1 then notify("Coming soon", "This sub-page is a placeholder", T.Purple) end
	end)
end

local MainScroll = new("ScrollingFrame", {Position = UDim2.fromOffset(0, 44), Size = UDim2.new(1, -6, 1, -44),
	BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = T.Sub,
	CanvasSize = UDim2.fromOffset(0, 540), Parent = P1})

local WelcomeAvatar = new("ImageLabel", {Position = UDim2.fromOffset(20, 4), Size = UDim2.fromOffset(80, 80),
	BackgroundTransparency = 1, Parent = MainScroll})
local WelcomeLbl = mkLabel(MainScroll, "Welcome, " .. LP.DisplayName, 22, T.Text, Bold,
	{Position = UDim2.fromOffset(112, 18), Size = UDim2.fromOffset(400, 28)})
icon("sun", MainScroll, 18, T.Yellow, UDim2.fromOffset(112, 52))
local TimeLbl = mkLabel(MainScroll, "--:--:--", 14, T.Sub, Regular, {Position = UDim2.fromOffset(136, 52)})
local PingLbl = mkLabel(MainScroll, "-- ms PING", 14, T.Sub, Regular, {Position = UDim2.fromOffset(560, 52),
	Size = UDim2.fromOffset(222, 20), TextXAlignment = Enum.TextXAlignment.Right})

local mainCards = {}
local cardDefs = {
	{"Session", "monitor"}, {"Location", "pin"},
	{"Weather", "cloud"},  {"Details", "notes"},
	{"Character", "user"}, {"Performance", "bolt"},
}
local L = {}
for i, d in ipairs(cardDefs) do
	local col = (i - 1) % 2
	local row = math.floor((i - 1) / 2)
	local f, lines = infoCard(MainScroll, d[1], d[2], 3, 20 + col * 391, 100 + row * 140)
	mainCards[i] = f
	L[d[1]] = lines
end

--====================================================================
-- // PAGE 2 : NETWORK
--====================================================================
local P2 = Pages[2]
local NetScroll = new("ScrollingFrame", {Size = UDim2.new(1, -6, 1, 0), BackgroundTransparency = 1,
	BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = T.Sub,
	CanvasSize = UDim2.fromOffset(0, 480), Parent = P2})
local Graph = new("Frame", {Position = UDim2.fromOffset(20, 10), Size = UDim2.fromOffset(766, 170),
	BackgroundColor3 = T.Card, Parent = NetScroll}, {corner(12), stroke(T.White, 1, .92)})
mkLabel(Graph, "Ping History", 16, T.Text, Bold, {Position = UDim2.fromOffset(16, 14)})
local GraphPing = mkLabel(Graph, "-- ms", 14, T.Green, Medium, {Position = UDim2.new(1, -216, 0, 16),
	Size = UDim2.fromOffset(200, 18), TextXAlignment = Enum.TextXAlignment.Right})
local BarsHolder = new("Frame", {Position = UDim2.fromOffset(16, 48), Size = UDim2.new(1, -32, 0, 106),
	BackgroundTransparency = 1, Parent = Graph})
local BARS, pingHist, bars = 40, {}, {}
for i = 1, BARS do
	bars[i] = new("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new((i - 1) / BARS, 2, 1, 0),
		Size = UDim2.new(1 / BARS, -4, .04, 0), BackgroundColor3 = T.Green, BorderSizePixel = 0,
		Parent = BarsHolder}, {corner(3)})
end
local NL = {}
local netDefs = {{"Connection", "globe"}, {"Traffic", "pulse"}, {"Server", "server"}, {"Client", "monitor"}}
for i, d in ipairs(netDefs) do
	local col = (i - 1) % 2
	local row = math.floor((i - 1) / 2)
	local _, lines = infoCard(NetScroll, d[1], d[2], 3, 20 + col * 391, 196 + row * 140)
	NL[d[1]] = lines
end

--====================================================================
-- // PAGE 3 : SCRIPTS (Components)
--====================================================================
local P3 = Pages[3]
local CompScroll = new("ScrollingFrame", {Size = UDim2.new(1, -6, 1, 0), BackgroundTransparency = 1,
	BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = T.Sub, CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = P3}, {
	new("UIListLayout", {Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}),
	new("UIPadding", {PaddingLeft = UDim.new(0, 20), PaddingRight = UDim.new(0, 20),
		PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 16)}),
})
--====================================================================
-- // PAGE 4 : DIRECT (notes/chat)
--====================================================================
local function makeChat(parent, pos, size, placeholder, onSend)
	local box = new("Frame", {Position = pos, Size = size, BackgroundColor3 = T.Card, BackgroundTransparency = .05,
		Parent = parent}, {corner(12), stroke(T.White, 1, .92)})
	local list = new("ScrollingFrame", {Position = UDim2.fromOffset(10, 10), Size = UDim2.new(1, -20, 1, -64),
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = T.Sub,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = box},
		{new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})})
	local input = new("TextBox", {Position = UDim2.new(0, 10, 1, -46), Size = UDim2.new(1, -66, 0, 36),
		BackgroundColor3 = T.Dark, Text = "", PlaceholderText = placeholder, PlaceholderColor3 = T.Dim,
		TextColor3 = T.Text, Font = Regular, TextSize = 13, ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left, Parent = box},
		{corner(8), stroke(T.White, 1, .85), new("UIPadding", {PaddingLeft = UDim.new(0, 10)})})
	local send = iconButton(box, "send", 36, UDim2.new(1, -46, 1, -46), T.Card, T.Green)
	local n = 0
	local function add(text, mine)
		n += 1
		local row = new("Frame", {LayoutOrder = n, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, Parent = list})
		local bub = new("TextLabel", {AnchorPoint = Vector2.new(mine and 1 or 0, 0),
			Position = UDim2.new(mine and 1 or 0, mine and -4 or 0, 0, 0), Size = UDim2.new(.75, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = mine and T.Purple or T.Dark, Text = text,
			TextWrapped = true, TextColor3 = T.Text, Font = Regular, TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left, TextTransparency = 1, BackgroundTransparency = 1, Parent = row},
			{corner(10), new("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
				PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8)})})
		tween(bub, .35, {TextTransparency = 0, BackgroundTransparency = 0})
		task.defer(function() list.CanvasPosition = Vector2.new(0, 1e6) end)
	end
	local function submit()
		local t = input.Text
		if t:gsub("%s", "") == "" then return end
		input.Text = ""
		add(t, true)
		if onSend then task.delay(.4, function() local r = onSend(t) if r then add(r, false) end end) end
	end
	send.MouseButton1Click:Connect(submit)
	input.FocusLost:Connect(function(enter) if enter then submit() end end)
	return box, add
end
local _, addNote = makeChat(Pages[4], UDim2.fromOffset(20, 10), UDim2.fromOffset(766, 410),
	"Write a note...", function() return "Saved locally ✓" end)
addNote("Welcome to NOIR HUB — local notes panel.", false)

--====================================================================
-- // AI floating window
--====================================================================
local AI = new("Frame", {Position = UDim2.fromOffset(668, 205), Size = UDim2.fromOffset(360, 40),
	BackgroundColor3 = Color3.fromRGB(10, 10, 14), ClipsDescendants = true, Parent = Main},
	{corner(4), stroke(T.White, 1, .85)})
local AIScale = new("UIScale", {Parent = AI})
local AIHead = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Parent = AI})
mkLabel(AIHead, "NOIR HUB AI", 15, T.Text, Bold, {Position = UDim2.fromOffset(16, 9)})
mkLabel(AIHead, "GAME TOOLS", 10, T.Sub, Regular, {Position = UDim2.fromOffset(186, 14), Size = UDim2.fromOffset(70, 12)})
local aiUp, aiUpIcon = iconButton(AIHead, "chevUp", 30, UDim2.fromOffset(256, 5), T.Text)
local aiGear  = iconButton(AIHead, "gear", 28, UDim2.fromOffset(292, 6), T.Text, Color3.fromRGB(70, 74, 86))
local aiClose = iconButton(AIHead, "close", 28, UDim2.fromOffset(326, 6), T.White, T.Red, .5)

local fpsNow, pingNow = 0, 0
local _, addAI = makeChat(AI, UDim2.fromOffset(8, 46), UDim2.new(1, -16, 0, 214), "Ask: fps / ping / time",
	function(q)
		q = q:lower()
		if q:find("fps") then return ("Current FPS: %d"):format(math.floor(fpsNow)) end
		if q:find("ping") then return ("Current ping: %d ms"):format(math.floor(pingNow)) end
		if q:find("time") then return "Local time: " .. os.date("%I:%M:%S %p") end
		return "I'm a NOIR HUB assistant. Try: fps, ping, time"
	end)
addAI("Hi! I'm NOIR AI. Ask me about fps, ping or time.", false)

local aiOpen = false
aiUp.MouseButton1Click:Connect(function()
	aiOpen = not aiOpen
	tween(AI, .45, {Size = UDim2.fromOffset(360, aiOpen and 270 or 40)}, Enum.EasingStyle.Quint)
	tween(aiUpIcon, .45, {Rotation = aiOpen and 180 or 0})
end)
aiGear.MouseButton1Click:Connect(function() switchTab(3) end)
local function setAI(v)
	if v then
		AI.Visible = true
		tween(AIScale, .4, {Scale = 1}, Enum.EasingStyle.Back)
	else
		tween(AIScale, .3, {Scale = 0}, Enum.EasingStyle.Back, Enum.EasingDirection.In).Completed:Connect(function()
			if AIScale.Scale < .05 then AI.Visible = false end
		end)
	end
end
aiClose.MouseButton1Click:Connect(function() setAI(false) end)

--====================================================================
-- // Status bar + sidebar handle + resize mark
--====================================================================
local StatusBar = new("Frame", {Position = UDim2.fromOffset(222, 580), Size = UDim2.fromOffset(806, 48),
	BackgroundColor3 = T.Bar, Parent = Main}, {corner(12), stroke(T.White, 1, .85)})
local sClose = iconButton(StatusBar, "close", 28, UDim2.fromOffset(12, 10), T.Red, nil, .62)
icon("alert", StatusBar, 22, T.Orange, UDim2.fromOffset(50, 13))
local MemLbl  = mkLabel(StatusBar, "Memory Usage: -- MB", 14, T.Text, Regular, {Position = UDim2.fromOffset(88, 14)})
local APingLbl = mkLabel(StatusBar, "Avg. Ping: -- ms", 14, T.Text, Regular, {Position = UDim2.fromOffset(282, 14)})
local FpsLbl  = mkLabel(StatusBar, "FPS: --", 14, T.Text, Regular, {Position = UDim2.fromOffset(556, 14), Size = UDim2.fromOffset(110, 20)})
local RegLbl  = mkLabel(StatusBar, "Region: --", 14, T.Text, Regular, {AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -18, 0, 14), Size = UDim2.fromOffset(150, 20), TextXAlignment = Enum.TextXAlignment.Right})

-- pink resize mark
new("Frame", {Position = UDim2.new(1, -10, 1, -30), Size = UDim2.fromOffset(4, 22), BackgroundColor3 = T.Pink,
	BorderSizePixel = 0, Parent = Content}, {corner(2)})
new("Frame", {Position = UDim2.new(1, -30, 1, -10), Size = UDim2.fromOffset(24, 4), BackgroundColor3 = T.Pink,
	BorderSizePixel = 0, Parent = Content}, {corner(2)})

local Handle = new("TextButton", {Text = "", AutoButtonColor = false, Position = UDim2.fromOffset(204, 262),
	Size = UDim2.fromOffset(24, 86), BackgroundColor3 = Color3.fromRGB(84, 76, 92), Parent = Main},
	{corner(12), stroke(T.White, 1.5, .3)})
local HandleIcon = icon("chevLeft", Handle, 14, T.Sub, UDim2.fromOffset(5, 14))
for i = 0, 2 do
	new("Frame", {Position = UDim2.fromOffset(10, 44 + i * 7), Size = UDim2.fromOffset(4, 4),
		BackgroundColor3 = T.White, Parent = Handle}, {corner(2)})
end

--====================================================================
-- // Behaviours
--====================================================================
local function makeDraggable(handle, target)
	local dragging, startPos, startInput
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, startInput, startPos = true, input.Position, target.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	bind(UserInputService.InputChanged, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - startInput
			tween(target, .12, {Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
				startPos.Y.Scale, startPos.Y.Offset + d.Y)}, Enum.EasingStyle.Sine)
		end
	end)
end
makeDraggable(TopBar, Main)
makeDraggable(LogoCard, Main)

-- sidebar collapse
local collapsed = false
local function toggleSidebar()
	collapsed = not collapsed
	local off = collapsed and -210 or 0
	local ti = .55
	tween(Sidebar, ti, {Position = UDim2.fromOffset(12 + off, 12)})
	tween(Content, ti, {Position = UDim2.fromOffset(222 + off, 12)})
	tween(StatusBar, ti, {Position = UDim2.fromOffset(222 + off, 580)})
	tween(Handle, ti, {Position = UDim2.fromOffset(collapsed and 2 or 204, 262)})
	tween(HandleIcon, ti, {Rotation = collapsed and 180 or 0})
	tween(AI, ti, {Position = UDim2.fromOffset(AI.Position.X.Offset + (collapsed and -210 or 210), AI.Position.Y.Offset)})
	tween(Main, ti, {Size = UDim2.fromOffset(W + off, H)})
end
Handle.MouseButton1Click:Connect(toggleSidebar)
tSidebar.MouseButton1Click:Connect(toggleSidebar)
tools.chevrons.MouseButton1Click:Connect(toggleSidebar)
tPrev.MouseButton1Click:Connect(function() switchTab(currentTab - 1) end)
tNext.MouseButton1Click:Connect(function() switchTab(currentTab + 1) end)

-- visibility + restore bubble
local Restore = new("TextButton", {Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(.5, .5),
	Position = UDim2.new(0, 50, .5, 0), Size = UDim2.fromOffset(56, 56), BackgroundColor3 = T.Side,
	Visible = false, Parent = Gui}, {corner(28), stroke(T.Green, 2, .2)})
local RestoreScale = new("UIScale", {Scale = 0, Parent = Restore})
local rIcon = icon("home", Restore, 26, T.Text)
rIcon.AnchorPoint = Vector2.new(.5, .5); rIcon.Position = UDim2.fromScale(.5, .5)
makeDraggable(Restore, Restore)

local visible, busy = true, false
local function setVisible(v)
	if busy or v == visible then return end
	busy, visible = true, v
	if v then
		tween(RestoreScale, .25, {Scale = 0}).Completed:Connect(function() Restore.Visible = false end)
		Main.Visible = true
		tween(MainScale, .55, {Scale = fitScale()}, Enum.EasingStyle.Back).Completed:Wait()
	else
		tween(MainScale, .35, {Scale = 0}, Enum.EasingStyle.Back, Enum.EasingDirection.In).Completed:Wait()
		Main.Visible = false
		Restore.Visible = true
		tween(RestoreScale, .4, {Scale = 1}, Enum.EasingStyle.Back)
	end
	busy = false
end
Restore.MouseButton1Click:Connect(function() setVisible(true) end)
tools.compress.MouseButton1Click:Connect(function() setVisible(false) end)
sClose.MouseButton1Click:Connect(function() setVisible(false) end)
bind(UserInputService.InputBegan, function(input, gp)
	if not gp and input.KeyCode == Enum.KeyCode.RightShift then setVisible(not visible) end
end)

tools.expand.MouseButton1Click:Connect(function()
	maximized = not maximized
	tween(Main, .5, {Position = UDim2.fromScale(.5, .5)})
	tween(MainScale, .5, {Scale = fitScale()}, Enum.EasingStyle.Quint)
end)
tools.folder.MouseButton1Click:Connect(function() notify("Configs", "Config folder opened (demo)", T.Orange) end)
tools.gear.MouseButton1Click:Connect(function() switchTab(3) end)
tools.shield.MouseButton1Click:Connect(function() notify("Status", "Everything is running smoothly", T.Green) end)
tools.search.MouseButton1Click:Connect(function() notify("Search", "Search is coming soon", T.Purple) end)
bMusic.MouseButton1Click:Connect(function() notify("Music", "Music player coming soon", T.Pink) end)
bCode.MouseButton1Click:Connect(function() setAI(not AI.Visible or AIScale.Scale < .5) end)
bCloud.MouseButton1Click:Connect(function() notify("Cloud", "Settings synced (demo)", T.Green) end)

-- // NOIR HUB : GAME CONTROLS
--====================================================================
local function getWinsValue()
    local leaderstats = LP:FindFirstChild("leaderstats")
    local wins = leaderstats and leaderstats:FindFirstChild("Wins")
    if wins and (wins:IsA("IntValue") or wins:IsA("NumberValue")) then
        return wins.Value
    end
    return nil
end

local function refreshWinTargetStatus()
    local currentWins = getWinsValue()
    if not winTargetStatus then return currentWins end
    if currentWins == nil then
        winTargetStatus.Text = "Target: 50,000 Wins  |  Current: unavailable"
        winTargetStatus.TextColor3 = T.Orange
    else
        winTargetStatus.Text = ("Target: %s Wins  |  Current: %s"):format(
            tostring(CONFIG.WinTarget), tostring(currentWins))
        winTargetStatus.TextColor3 = currentWins >= CONFIG.WinTarget and T.Green or T.Sub
    end
    return currentWins
end

local function getRoot()
    local character = LP.Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function findNearestWinPad()
    local root = getRoot()
    if not root then return nil end
    local bestPart, bestDistance = nil, math.huge
    for _, object in ipairs(workspace:GetDescendants()) do
        if object:IsA("Model") and object.Name == "Win" then
            local modelPart, modelVolume = nil, -1
            for _, part in ipairs(object:GetDescendants()) do
                if part:IsA("BasePart") and part:FindFirstChild("TouchInterest") then
                    local volume = part.Size.X * part.Size.Y * part.Size.Z
                    if volume > modelVolume then
                        modelPart, modelVolume = part, volume
                    end
                end
            end
            if modelPart then
                local distance = (root.Position - modelPart.Position).Magnitude
                if distance < bestDistance then
                    bestPart, bestDistance = modelPart, distance
                end
            end
        end
    end
    return bestPart
end

local function touchNearestWin()
    local root = getRoot()
    local part = findNearestWinPad()
    if not root or not part then return false, "No Win pad with TouchInterest was found." end
    local okMove = pcall(function() root.CFrame = part.CFrame + Vector3.new(0, 3.2, 0) end)
    if not okMove then return false, "Could not move character to the Win pad." end
    task.wait(0.18)
    if type(firetouchinterest) == "function" then
        local fired = pcall(firetouchinterest, root, part, 0)
        task.wait(0.12)
        pcall(firetouchinterest, root, part, 1)
        return fired, fired and "Touch request sent." or "Touch request failed."
    end
    return true, "Moved above the Win pad; this executor has no firetouchinterest function."
end

local function pointInsideMain(position)
    local topLeft = Main.AbsolutePosition
    local size = Main.AbsoluteSize
    return position.X >= topLeft.X and position.X <= topLeft.X + size.X
        and position.Y >= topLeft.Y and position.Y <= topLeft.Y + size.Y
end

local function sendClick()
    if not clickPoint then return false, "Set a click target first." end
    local x, y = clickPoint.X, clickPoint.Y
    local ok = pcall(function()
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
        task.wait(0.025)
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
    end)
    if ok then return true end
    if type(mousemoveabs) == "function" and type(mouse1click) == "function" then
        local moved = pcall(mousemoveabs, x, y)
        local clicked = pcall(mouse1click)
        if moved and clicked then return true end
    end
    return false, "No supported input method was found in this executor."
end

local compOrder = 0
local function compBase(h)
    compOrder += 1
    return new("Frame", {LayoutOrder = compOrder, Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = T.Card,
        BackgroundTransparency = .05, Parent = CompScroll}, {corner(10), stroke(T.White, 1, .92)})
end
local function Section(text)
    compOrder += 1
    mkLabel(CompScroll, text, 13, T.Sub, Bold, {LayoutOrder = compOrder, Size = UDim2.new(1, 0, 0, 20)})
end
local function Toggle(text, default, cb)
    local f = compBase(52)
    mkLabel(f, text, 14, T.Text, Medium, {Position = UDim2.fromOffset(16, 15)})
    local sw = new("TextButton", {Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(1, .5),
        Position = UDim2.new(1, -16, .5, 0), Size = UDim2.fromOffset(46, 24), BackgroundColor3 = T.Dark,
        Parent = f}, {corner(12), stroke(T.White, 1, .8)})
    local knob = new("Frame", {AnchorPoint = Vector2.new(0, .5), Position = UDim2.new(0, 3, .5, 0),
        Size = UDim2.fromOffset(18, 18), BackgroundColor3 = T.Sub, Parent = sw}, {corner(9)})
    local state = default == true
    local function render(t)
        tween(sw, t, {BackgroundColor3 = state and T.Green or T.Dark})
        tween(knob, t, {Position = state and UDim2.new(1, -21, .5, 0) or UDim2.new(0, 3, .5, 0),
            BackgroundColor3 = state and T.White or T.Sub}, Enum.EasingStyle.Back)
    end
    local function setState(value, callCallback)
        state = value == true
        render(.25)
        if callCallback ~= false and cb then task.spawn(cb, state) end
    end
    render(0)
    sw.MouseButton1Click:Connect(function() setState(not state, true) end)
    return {Set = setState, Get = function() return state end}
end
local function Slider(text, min, max, default, suffix, cb)
    local f = compBase(66)
    mkLabel(f, text, 14, T.Text, Medium, {Position = UDim2.fromOffset(16, 12)})
    local val = mkLabel(f, tostring(default) .. suffix, 13, T.Green, Medium, {AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -16, 0, 12), Size = UDim2.fromOffset(100, 18), TextXAlignment = Enum.TextXAlignment.Right})
    local track = new("TextButton", {Text = "", AutoButtonColor = false, Position = UDim2.fromOffset(16, 44),
        Size = UDim2.new(1, -32, 0, 6), BackgroundColor3 = Color3.fromRGB(44, 40, 32), Parent = f}, {corner(3)})
    local rel0 = (default - min) / (max - min)
    local fill = new("Frame", {Size = UDim2.fromScale(rel0, 1), BackgroundColor3 = T.Green, BorderSizePixel = 0,
        Parent = track}, {corner(3)})
    local dragging = false
    local function set(px)
        local rel = math.clamp((px - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        local v = math.floor(min + (max - min) * rel + .5)
        tween(fill, .08, {Size = UDim2.fromScale((v - min) / (max - min), 1)})
        val.Text = tostring(v) .. suffix
        if cb then cb(v) end
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            set(input.Position.X)
        end
    end)
    bind(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            set(input.Position.X)
        end
    end)
    bind(UserInputService.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end
local function Button(text, iconName, cb)
    compOrder += 1
    local b = new("TextButton", {LayoutOrder = compOrder, Text = "", AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = T.Card, BackgroundTransparency = .05, Parent = CompScroll},
        {corner(10), stroke(T.White, 1, .92)})
    icon(iconName, b, 18, T.Green, UDim2.fromOffset(16, 14))
    mkLabel(b, text, 14, T.Text, Medium, {Position = UDim2.fromOffset(44, 13)})
    icon("chevRight", b, 14, T.Dim, UDim2.new(1, -30, 0, 16))
    b.MouseEnter:Connect(function() tween(b, .2, {BackgroundColor3 = Color3.fromRGB(26, 24, 19)}) end)
    b.MouseLeave:Connect(function() tween(b, .2, {BackgroundColor3 = T.Card}) end)
    b.MouseButton1Click:Connect(function() ripple(b); task.spawn(cb) end)
end

Section("+1 CLICK  /  AUTOMATION")
compOrder += 1
targetStatus = mkLabel(CompScroll, "Click target: not set", 12, T.Sub, Regular,
    {LayoutOrder = compOrder, Size = UDim2.new(1, 0, 0, 20)})
Button("SET CLICK TARGET", "pin", function()
    selectingTarget = true
    notify("Select click target", "Tap the game button outside this UI.", T.Orange)
end)
autoClickToggle = Toggle("Auto Click", false, function(enabled)
    if enabled and not clickPoint then
        autoClick = false
        autoClickToggle.Set(false, false)
        notify("Click target missing", "Press SET CLICK TARGET first.", T.Red)
        return
    end
    autoClick = enabled
    notify("Auto Click", enabled and "Started." or "Stopped.", enabled and T.Green or T.Sub)
end)
Slider("Click speed", 1, 20, CONFIG.ClicksPerSecond, " CPS", function(value)
    CONFIG.ClicksPerSecond = value
end)

Section("WIN AUTOMATION")
compOrder += 1
winTargetStatus = mkLabel(CompScroll, "Target: 50,000 Wins  |  Current: reading...", 12, T.Sub, Regular,
    {LayoutOrder = compOrder, Size = UDim2.new(1, 0, 0, 20)})
refreshWinTargetStatus()
autoWinToggle = Toggle("Auto Win", false, function(enabled)
    local currentWins = getWinsValue()
    if enabled and currentWins == nil then
        autoWin = false
        autoWinToggle.Set(false, false)
        notify("Wins stat unavailable", "Could not find leaderstats.Wins.", T.Red)
        return
    end
    if enabled and currentWins >= CONFIG.WinTarget then
        autoWin = false
        autoWinToggle.Set(false, false)
        notify("Target already reached", "You already have 50,000 Wins or more.", T.Green)
        return
    end
    autoWin = enabled
    notify("Auto Win", enabled and "Running toward 50,000 Wins." or "Stopped.", enabled and T.Green or T.Sub)
end)
Button("WIN NOW", "bolt", function()
    local ok, reason = touchNearestWin()
    if ok then notify("Win pad", reason, T.Green) else notify("Win failed", reason, T.Red) end
    refreshWinTargetStatus()
end)

Section("PLAYER SETTINGS")
Slider("WalkSpeed", 16, 60, CONFIG.WalkSpeed, "", function(value)
    CONFIG.WalkSpeed = value
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = value end
end)
Slider("JumpPower", 50, 120, CONFIG.JumpPower, "", function(value)
    CONFIG.JumpPower = value
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.UseJumpPower = true; hum.JumpPower = value end
end)
Button("RESET MOVEMENT", "expand", function()
    CONFIG.WalkSpeed, CONFIG.JumpPower = 16, 50
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = 16; hum.UseJumpPower = true; hum.JumpPower = 50 end
    notify("Movement reset", "WalkSpeed 16  •  JumpPower 50", T.Green)
end)

Section("INTERFACE")
local rainbow, borderSpeed = false, 90
Toggle("Rainbow Border", false, function(v) rainbow = v end)
Toggle("Show NOIR Tools Window", true, function(v) setAI(v) end)
Slider("UI Scale", 70, 130, 100, "%", function(v)
    userScale = v / 100
    if Main.Visible and not maximized then MainScale.Scale = fitScale() end
end)
Slider("Border Speed", 0, 360, 90, "°/s", function(v) borderSpeed = v end)

Section("ACTIONS")
Button("Send Test Notification", "bolt", function() notify("NOIR HUB", "Interface is working.", T.Green) end)
Button("Copy JobId", "notes", function()
    if setclipboard then
        setclipboard(game.JobId)
        notify("Copied", "JobId copied to clipboard.", T.Green)
    else
        notify("Unavailable", "Clipboard function is not supported.", T.Red)
    end
end)
Button("Reset Window Position", "expand", function() tween(Main, .5, {Position = UDim2.fromScale(.5, .5)}) end)
Button("UNLOAD NOIR HUB", "close", function()
    running = false
    autoClick = false
    autoWin = false
    Gui:Destroy()
end)

-- Save a click target by tapping the actual game area after pressing SET CLICK TARGET.
bind(UserInputService.InputBegan, function(input, processed)
    if not selectingTarget then return end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local position = input.Position
    if pointInsideMain(position) then return end
    clickPoint = Vector2.new(position.X, position.Y)
    selectingTarget = false
    targetStatus.Text = ("Click target: X %d / Y %d"):format(math.floor(position.X), math.floor(position.Y))
    targetStatus.TextColor3 = T.Green
    notify("Target saved", "Auto Click will use this screen position.", T.Green)
end)

-- Automation loops
 task.spawn(function()
    while running and Gui.Parent do
        if autoClick then
            local ok, reason = sendClick()
            if not ok then
                autoClick = false
                if autoClickToggle then autoClickToggle.Set(false, false) end
                notify("Auto Click stopped", reason, T.Red)
            end
            task.wait(1 / math.clamp(CONFIG.ClicksPerSecond, 1, 20))
        else
            task.wait(0.12)
        end
    end
end)

task.spawn(function()
    while running and Gui.Parent do
        if autoWin then
            local currentWins = getWinsValue()
            if currentWins == nil then
                autoWin = false
                if autoWinToggle then autoWinToggle.Set(false, false) end
                notify("Auto Win stopped", "leaderstats.Wins was not found.", T.Red)
            elseif currentWins >= CONFIG.WinTarget then
                autoWin = false
                if autoWinToggle then autoWinToggle.Set(false, false) end
                refreshWinTargetStatus()
                notify("TARGET REACHED", "Auto Win stopped at " .. tostring(currentWins) .. " Wins.", T.Green)
            else
                local ok, reason = touchNearestWin()
                task.wait(0.25)
                currentWins = getWinsValue()
                refreshWinTargetStatus()
                if currentWins ~= nil and currentWins >= CONFIG.WinTarget then
                    autoWin = false
                    if autoWinToggle then autoWinToggle.Set(false, false) end
                    notify("TARGET REACHED", "Auto Win stopped at " .. tostring(currentWins) .. " Wins.", T.Green)
                elseif not ok then
                    autoWin = false
                    if autoWinToggle then autoWinToggle.Set(false, false) end
                    notify("Auto Win stopped", reason, T.Red)
                end
                if autoWin then task.wait(CONFIG.AutoWinInterval) end
            end
        else
            refreshWinTargetStatus()
            task.wait(0.75)
        end
    end
end)

--====================================================================
-- // Live data
--====================================================================
local frames, lastT = 0, os.clock()
bind(RunService.RenderStepped, function(dt)
	frames += 1
	local now = os.clock()
	if now - lastT >= 1 then fpsNow = frames / (now - lastT); frames = 0; lastT = now end
	-- animated border
	BorderGrad.Rotation = (BorderGrad.Rotation + dt * borderSpeed) % 360
	if rainbow then
		local h = (now * .15) % 1
		BorderGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromHSV(h, .8, 1)),
			ColorSequenceKeypoint.new(.5, Color3.fromHSV((h + .33) % 1, .8, 1)),
			ColorSequenceKeypoint.new(1, Color3.fromHSV((h + .66) % 1, .8, 1)),
		})
	end
end)
local defaultBorder = BorderGrad.Color

local function getPing()
	local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
	if ok and v and v > 0 then return v end
	ok, v = pcall(function() return LP:GetNetworkPing() * 2000 end)
	return ok and v or 0
end
local function fmtTime(s)
	s = math.floor(s)
	return ("%02d:%02d:%02d"):format(s // 3600, (s % 3600) // 60, s % 60)
end
local device = (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled) and "Mobile"
	or (UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled) and "Console" or "PC"
local executor = "Unknown"
pcall(function() if identifyexecutor then executor = (identifyexecutor()) end end)
local country = "--"
local gameName = "Loading..."
task.spawn(function()
	local ok, c = pcall(function() return LocalizationService:GetCountryRegionForPlayerAsync(LP) end)
	if ok and c then country = c end
	local ok2, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
	gameName = (ok2 and info and info.Name) or "Unknown"
	local ok3, img = pcall(function()
		return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
	end)
	if ok3 then WelcomeAvatar.Image = img; ProfileAvatar.Image = img end
end)

task.spawn(function()
	while Gui.Parent do
		if not rainbow then BorderGrad.Color = defaultBorder end
		local ping = getPing(); pingNow = ping
		table.insert(pingHist, ping)
		if #pingHist > BARS then table.remove(pingHist, 1) end
		local sum = 0 for _, v in ipairs(pingHist) do sum += v end
		local avg = sum / #pingHist
		local mem = Stats:GetTotalMemoryUsageMb()
		local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
		local clock = Lighting.ClockTime
		local plrs = #Players:GetPlayers()

		TimeLbl.Text = os.date("%I:%M:%S %p")
		PingLbl.Text = ("%dms PING"):format(math.floor(ping))
		MemLbl.Text = ("Memory Usage: %d MB"):format(math.floor(mem))
		APingLbl.Text = ("Avg. Ping: %d ms"):format(math.floor(avg))
		FpsLbl.Text = ("FPS: %.1f/s"):format(fpsNow)
		RegLbl.Text = "Region: " .. country

		L.Session[1].Text = "Players: " .. plrs
		L.Session[2].Text = "Device: " .. device
		L.Session[3].Text = "Executor: " .. tostring(executor)
		L.Location[1].Text = "Country: " .. country
		L.Location[2].Text = "Locale: " .. LP.LocaleId
		L.Location[3].Text = "Account Age: " .. LP.AccountAge .. " days"
		L.Weather[1].Text = "Condition: " .. ((clock >= 6 and clock < 18) and "Daytime" or "Night")
		L.Weather[2].Text = ("Clock: %02d:%02d"):format(math.floor(clock), math.floor((clock % 1) * 60))
		L.Weather[3].Text = ("Brightness: %.1f  |  Fog: %d"):format(Lighting.Brightness, math.floor(Lighting.FogEnd))
		L.Details[1].Text = "Game: " .. gameName
		L.Details[2].Text = "PlaceId: " .. game.PlaceId
		L.Details[3].Text = "Session: " .. fmtTime(os.clock() - START)
		L.Character[1].Text = hum and ("Health: %d / %d"):format(hum.Health, hum.MaxHealth) or "Health: --"
		L.Character[2].Text = hum and ("WalkSpeed: %d"):format(hum.WalkSpeed) or "WalkSpeed: --"
		L.Character[3].Text = hum and ("JumpPower: %d"):format(hum.JumpPower) or "JumpPower: --"
		L.Performance[1].Text = ("FPS: %d"):format(math.floor(fpsNow))
		L.Performance[2].Text = ("Memory: %d MB"):format(math.floor(mem))
		L.Performance[3].Text = "Instances: " .. tostring(Stats.InstanceCount)
		local winsNow = getWinsValue()
		if L.Details[3] then L.Details[3].Text = "Wins: " .. (winsNow ~= nil and tostring(winsNow) or "unavailable") end

		NL.Connection[1].Text = ("Ping: %d ms"):format(math.floor(ping))
		NL.Connection[2].Text = ("Average: %d ms"):format(math.floor(avg))
		NL.Connection[3].Text = "Quality: " .. (ping < 80 and "Excellent" or ping < 150 and "Good" or "Poor")
		NL.Traffic[1].Text = ("Send: %.1f KB/s"):format(Stats.DataSendKbps)
		NL.Traffic[2].Text = ("Receive: %.1f KB/s"):format(Stats.DataReceiveKbps)
		NL.Traffic[3].Text = ("Physics: %.1f KB/s"):format(Stats.PhysicsReceiveKbps)
		NL.Server[1].Text = ("Players: %d / %d"):format(plrs, Players.MaxPlayers)
		NL.Server[2].Text = "Uptime: " .. fmtTime(workspace.DistributedGameTime)
		NL.Server[3].Text = "JobId: " .. (game.JobId ~= "" and game.JobId:sub(1, 18) .. "..." or "Studio")
		NL.Client[1].Text = "Device: " .. device
		NL.Client[2].Text = "Executor: " .. tostring(executor)
		NL.Client[3].Text = "Region: " .. country

		GraphPing.Text = ("%d ms"):format(math.floor(ping))
		local offset = BARS - #pingHist
		for i = 1, BARS do
			local v = pingHist[i - offset]
			local hgt = v and math.clamp(v / 250, .04, 1) or .04
			local col = not v and T.Dark or v < 80 and T.Green or v < 150 and T.Orange or T.Red
			tween(bars[i], .4, {Size = UDim2.new(1 / BARS, -4, hgt, 0), BackgroundColor3 = col})
		end
		task.wait(1)
	end
end)

--====================================================================
-- // Intro (Splash -> Main)
--====================================================================
local Splash = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
	Size = UDim2.fromOffset(340, 150), BackgroundColor3 = T.Side, Parent = Gui},
	{corner(18), stroke(T.Green, 1.5, .3)})
local SplashScale = new("UIScale", {Scale = 0, Parent = Splash})
local sIcon = icon("home", Splash, 44, T.Text, UDim2.fromOffset(28, 30))
mkLabel(Splash, "NOIR HUB", 20, T.Text, Bold, {Position = UDim2.fromOffset(86, 32)})
local SplashStatus = mkLabel(Splash, "Initializing NOIR HUB...", 12, T.Sub, Regular, {Position = UDim2.fromOffset(86, 60)})
local barBg = new("Frame", {Position = UDim2.fromOffset(28, 108), Size = UDim2.fromOffset(284, 6),
	BackgroundColor3 = T.Dark, Parent = Splash}, {corner(3)})
local SplashBar = new("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = T.Green, Parent = barBg}, {corner(3)})

task.spawn(function()
	tween(SplashScale, .55, {Scale = 1}, Enum.EasingStyle.Back)
	local steps = {"Loading NOIR modules...", "Drawing icons...", "Building NOIR interface...", "Ready!"}
	for i, s in ipairs(steps) do
		SplashStatus.Text = s
		tween(SplashBar, .4, {Size = UDim2.fromScale(i / #steps, 1)})
		tween(sIcon, .4, {Rotation = (i % 2 == 0) and 0 or 8}, Enum.EasingStyle.Back)
		task.wait(.45)
	end
	tween(SplashScale, .35, {Scale = 0}, Enum.EasingStyle.Back, Enum.EasingDirection.In).Completed:Wait()
	Splash:Destroy()

	-- prepare stagger
	local origins = {}
	for i, c in ipairs(mainCards) do
		origins[i] = c.Position
		c.Position = c.Position + UDim2.fromOffset(0, 40)
	end
	Main.Visible = true
	tween(MainScale, .65, {Scale = fitScale()}, Enum.EasingStyle.Back)
	setNav(elemItems[1])
	for i, c in ipairs(mainCards) do
		task.delay(.2 + i * .07, function() tween(c, .55, {Position = origins[i]}, Enum.EasingStyle.Back) end)
	end
	-- typewriter "loaded"
	local word = "loaded"
	for i = 1, #word do TitleLbl.Text = word:sub(1, i) task.wait(.06) end
	notify("NOIR HUB loaded", "Press RightShift to hide or show the UI.", T.Green)
end)