-- language: Luau, file: NOIR_HUB_PLUS1_CLICK.lua, target: Roblox client executor
-- NOIR HUB | +1 Click
-- UI layout adapted from the supplied Verbal Hub UI template.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Stats = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Upload the supplied PNG to Roblox and paste its asset ID here.
local LOGO_IMAGE = "" -- example: rbxassetid://1234567890

local CONFIG = {
    WindowWidth = 520,
    WindowHeight = 444,
    ClicksPerSecond = 8,
    AutoWinInterval = 3.5,
    WinTarget = 50000,
    Speed = 16,
    JumpPower = 50,
}

local Theme = {
    Background = Color3.fromRGB(10, 10, 12),
    Panel = Color3.fromRGB(19, 19, 23),
    Panel2 = Color3.fromRGB(27, 27, 32),
    Panel3 = Color3.fromRGB(35, 35, 41),
    Gold = Color3.fromRGB(255, 178, 36),
    GoldLight = Color3.fromRGB(255, 210, 112),
    Text = Color3.fromRGB(245, 245, 247),
    Muted = Color3.fromRGB(151, 151, 161),
    Green = Color3.fromRGB(69, 220, 125),
    Red = Color3.fromRGB(235, 75, 82),
}

local running = true
local autoClick = false
local autoWin = false
local selectingTarget = false
local clickPoint = nil
local currentTab = "MAIN"
local connections = {}

local function bind(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(connections, connection)
    return connection
end

local function create(className, props, children)
    local object = Instance.new(className)
    local parent
    for key, value in pairs(props or {}) do
        if key == "Parent" then
            parent = value
        else
            object[key] = value
        end
    end
    for _, child in ipairs(children or {}) do
        child.Parent = object
    end
    if parent then
        object.Parent = parent
    end
    return object
end

local function addCorner(object, radius)
    return create("UICorner", {CornerRadius = UDim.new(0, radius or 10), Parent = object})
end

local function addStroke(object, color, transparency, thickness)
    return create("UIStroke", {
        Color = color or Theme.Gold,
        Transparency = transparency or 0,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = object,
    })
end

local function addLabel(parent, text, size, color, position, dimensions, font)
    return create("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or Theme.Text,
        TextSize = size or 14,
        Font = font or Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Position = position or UDim2.new(),
        Size = dimensions or UDim2.fromOffset(200, 24),
        Parent = parent,
    })
end

local function makeButton(parent, text, position, size, callback, accent)
    local button = create("TextButton", {
        AutoButtonColor = false,
        BackgroundColor3 = accent and Theme.Gold or Theme.Panel3,
        Text = text,
        TextColor3 = accent and Theme.Background or Theme.Text,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        Position = position,
        Size = size,
        Parent = parent,
    })
    addCorner(button, 9)
    if not accent then addStroke(button, Theme.Gold, 0.78, 1) end
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.16), {
            BackgroundColor3 = accent and Theme.GoldLight or Color3.fromRGB(48, 43, 34),
        }):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.16), {
            BackgroundColor3 = accent and Theme.Gold or Theme.Panel3,
        }):Play()
    end)
    button.Activated:Connect(function()
        if callback then callback() end
    end)
    return button
end

local function getGuiParent()
    if type(gethui) == "function" then
        local ok, result = pcall(gethui)
        if ok and result then return result end
    end
    return PlayerGui
end

local GuiParent = getGuiParent()
local oldGui = GuiParent:FindFirstChild("NOIR_HUB_PLUS1")
if oldGui then oldGui:Destroy() end

local Gui = create("ScreenGui", {
    Name = "NOIR_HUB_PLUS1",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
    Parent = GuiParent,
})

local Main = create("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(CONFIG.WindowWidth, CONFIG.WindowHeight),
    BackgroundColor3 = Theme.Background,
    ClipsDescendants = true,
    Parent = Gui,
})
addCorner(Main, 16)
addStroke(Main, Theme.Gold, 0.38, 1.4)
local MainScale = create("UIScale", {Scale = 1, Parent = Main})

local Header = create("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 76),
    BackgroundColor3 = Theme.Panel,
    Parent = Main,
})

local LogoFrame = create("Frame", {
    Position = UDim2.fromOffset(16, 13),
    Size = UDim2.fromOffset(50, 50),
    BackgroundColor3 = Color3.fromRGB(246, 246, 246),
    Parent = Header,
})
addCorner(LogoFrame, 12)
addStroke(LogoFrame, Theme.Gold, 0.3, 1)

local Logo = create("ImageLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    Image = LOGO_IMAGE,
    ImageTransparency = LOGO_IMAGE == "" and 1 or 0,
    ScaleType = Enum.ScaleType.Fit,
    Parent = LogoFrame,
})
addCorner(Logo, 12)
local LogoFallback = addLabel(LogoFrame, "N", 30, Color3.fromRGB(8, 8, 9), UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Enum.Font.GothamBlack)
LogoFallback.TextXAlignment = Enum.TextXAlignment.Center
LogoFallback.Visible = LOGO_IMAGE == ""

addLabel(Header, "NOIR HUB", 20, Theme.Text, UDim2.fromOffset(78, 14), UDim2.fromOffset(250, 28), Enum.Font.GothamBlack)
addLabel(Header, "+1 CLICK  •  GAME TOOLS", 10, Theme.GoldLight, UDim2.fromOffset(80, 43), UDim2.fromOffset(250, 18), Enum.Font.GothamBold)

local Restore
local CloseButton = makeButton(Header, "×", UDim2.new(1, -47, 0, 18), UDim2.fromOffset(30, 30), function()
    Main.Visible = false
    if Restore then Restore.Visible = true end
end, false)
CloseButton.TextSize = 20

local Status = create("Frame", {
    Position = UDim2.new(1, -150, 0, 48),
    Size = UDim2.fromOffset(132, 18),
    BackgroundColor3 = Theme.Panel3,
    Parent = Header,
})
addCorner(Status, 9)
local StatusDot = create("Frame", {
    Position = UDim2.fromOffset(8, 6),
    Size = UDim2.fromOffset(6, 6),
    BackgroundColor3 = Theme.Green,
    Parent = Status,
})
addCorner(StatusDot, 3)
addLabel(Status, "CLIENT READY", 9, Theme.Muted, UDim2.fromOffset(20, 0), UDim2.fromOffset(105, 18), Enum.Font.GothamBold)

local TabBar = create("Frame", {
    Position = UDim2.fromOffset(14, 88),
    Size = UDim2.new(1, -28, 0, 38),
    BackgroundColor3 = Theme.Panel,
    Parent = Main,
})
addCorner(TabBar, 10)
local Pages = {}
local tabButtons = {}
local tabNames = {"MAIN", "PLAYER", "INFO"}

for index, name in ipairs(tabNames) do
    local tab = makeButton(TabBar, name,
        UDim2.new((index - 1) / 3, 4, 0, 4),
        UDim2.new(1 / 3, -8, 1, -8),
        function()
            currentTab = name
            for tabName, page in pairs(Pages) do
                page.Visible = tabName == name
            end
            for tabName, tabButton in pairs(tabButtons) do
                tabButton.BackgroundColor3 = tabName == name and Theme.Gold or Theme.Panel
                tabButton.TextColor3 = tabName == name and Theme.Background or Theme.Muted
            end
        end,
        index == 1)
    if index ~= 1 then
        tab.BackgroundColor3 = Theme.Panel
        tab.TextColor3 = Theme.Muted
        tab:FindFirstChildOfClass("UIStroke").Transparency = 1
    end
    tabButtons[name] = tab
end

local function makePage(name)
    local page = create("ScrollingFrame", {
        Name = name,
        Position = UDim2.fromOffset(14, 138),
        Size = UDim2.new(1, -28, 1, -152),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.Gold,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = name == "MAIN",
        Parent = Main,
    }, {
        create("UIListLayout", {Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder}),
        create("UIPadding", {PaddingBottom = UDim.new(0, 10)}),
    })
    Pages[name] = page
    return page
end

local MainPage = makePage("MAIN")
local PlayerPage = makePage("PLAYER")
local InfoPage = makePage("INFO")

local function section(parent, title)
    local frame = create("Frame", {
        Size = UDim2.new(1, 0, 0, 27),
        BackgroundTransparency = 1,
        Parent = parent,
    })
    addLabel(frame, title, 11, Theme.Gold, UDim2.fromOffset(5, 0), UDim2.new(1, -10, 1, 0), Enum.Font.GothamBlack)
    return frame
end

local function makeToggle(parent, title, description, callback)
    local row = create("Frame", {
        Size = UDim2.new(1, -2, 0, 62),
        BackgroundColor3 = Theme.Panel,
        Parent = parent,
    })
    addCorner(row, 10)
    addStroke(row, Theme.Gold, 0.88, 1)
    addLabel(row, title, 14, Theme.Text, UDim2.fromOffset(14, 9), UDim2.new(1, -92, 0, 20), Enum.Font.GothamBold)
    addLabel(row, description, 10, Theme.Muted, UDim2.fromOffset(14, 32), UDim2.new(1, -94, 0, 18))

    local switch = create("TextButton", {
        Text = "",
        AutoButtonColor = false,
        Position = UDim2.new(1, -62, 0.5, -12),
        Size = UDim2.fromOffset(46, 24),
        BackgroundColor3 = Theme.Panel3,
        Parent = row,
    })
    addCorner(switch, 12)
    local knob = create("Frame", {
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = Theme.Muted,
        Parent = switch,
    })
    addCorner(knob, 9)

    local state = false
    local function setState(value, callCallback)
        state = value == true
        TweenService:Create(switch, TweenInfo.new(0.18), {
            BackgroundColor3 = state and Theme.Gold or Theme.Panel3,
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint), {
            Position = state and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3),
            BackgroundColor3 = state and Theme.Background or Theme.Muted,
        }):Play()
        if callCallback ~= false and callback then callback(state) end
    end
    switch.Activated:Connect(function() setState(not state, true) end)
    return {Set = setState, Get = function() return state end}
end

local function makeSlider(parent, title, minimum, maximum, defaultValue, suffix, callback)
    local row = create("Frame", {
        Size = UDim2.new(1, -2, 0, 68),
        BackgroundColor3 = Theme.Panel,
        Parent = parent,
    })
    addCorner(row, 10)
    addStroke(row, Theme.Gold, 0.88, 1)
    addLabel(row, title, 13, Theme.Text, UDim2.fromOffset(14, 7), UDim2.new(1, -110, 0, 20), Enum.Font.GothamBold)
    local valueLabel = addLabel(row, tostring(defaultValue) .. suffix, 12, Theme.GoldLight,
        UDim2.new(1, -100, 0, 7), UDim2.fromOffset(85, 20), Enum.Font.GothamBold)
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    local track = create("TextButton", {
        Text = "",
        AutoButtonColor = false,
        Position = UDim2.fromOffset(14, 43),
        Size = UDim2.new(1, -28, 0, 7),
        BackgroundColor3 = Theme.Panel3,
        Parent = row,
    })
    addCorner(track, 4)
    local relative = (defaultValue - minimum) / (maximum - minimum)
    local fill = create("Frame", {
        Size = UDim2.fromScale(relative, 1),
        BackgroundColor3 = Theme.Gold,
        Parent = track,
    })
    addCorner(fill, 4)
    local dragging = false
    local value = defaultValue
    local function setFromX(x)
        local ratio = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        value = math.floor(minimum + (maximum - minimum) * ratio + 0.5)
        fill.Size = UDim2.fromScale((value - minimum) / (maximum - minimum), 1)
        valueLabel.Text = tostring(value) .. suffix
        if callback then callback(value) end
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    bind(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    bind(UserInputService.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return {Get = function() return value end}
end

local ToastHolder = create("Frame", {
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -14, 1, -14),
    Size = UDim2.fromOffset(300, 170),
    BackgroundTransparency = 1,
    Parent = Gui,
}, {create("UIListLayout", {VerticalAlignment = Enum.VerticalAlignment.Bottom, Padding = UDim.new(0, 7)})})

local function notify(title, message, color)
    local toast = create("Frame", {
        Size = UDim2.fromOffset(286, 56),
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.03,
        Parent = ToastHolder,
    })
    addCorner(toast, 9)
    addStroke(toast, color or Theme.Gold, 0.35, 1)
    local accent = create("Frame", {
        Position = UDim2.fromOffset(8, 9),
        Size = UDim2.fromOffset(3, 38),
        BackgroundColor3 = color or Theme.Gold,
        Parent = toast,
    })
    addCorner(accent, 2)
    addLabel(toast, title, 12, Theme.Text, UDim2.fromOffset(20, 7), UDim2.new(1, -28, 0, 18), Enum.Font.GothamBold)
    addLabel(toast, message, 10, Theme.Muted, UDim2.fromOffset(20, 28), UDim2.new(1, -28, 0, 18))
    toast.BackgroundTransparency = 1
    task.delay(3.3, function()
        if toast and toast.Parent then toast:Destroy() end
    end)
end

-- MAIN PAGE
section(MainPage, "CLICK AUTOMATION")
local targetStatus = addLabel(MainPage, "Click target: not set", 11, Theme.Muted,
    UDim2.fromOffset(6, 0), UDim2.new(1, -12, 0, 20))
local setTargetButton = makeButton(MainPage, "SET CLICK TARGET", UDim2.new(), UDim2.new(1, -2, 0, 36), function()
    selectingTarget = true
    targetStatus.Text = "Tap the game's +1 click button outside this menu..."
    targetStatus.TextColor3 = Theme.GoldLight
    notify("Target selection", "Tap the game's click button once.", Theme.Gold)
end, true)

local autoClickToggle
local autoWinToggle

autoClickToggle = makeToggle(MainPage, "Auto Click", "Repeats a click at the selected screen position.", function(enabled)
    if enabled and not clickPoint then
        autoClickToggle.Set(false, false)
        autoClick = false
        notify("Target required", "Press SET CLICK TARGET first.", Theme.Red)
        return
    end
    autoClick = enabled
    notify("Auto Click", enabled and "Enabled" or "Disabled", enabled and Theme.Green or Theme.Muted)
end)

makeSlider(MainPage, "Click speed", 1, 20, CONFIG.ClicksPerSecond, " CPS", function(value)
    CONFIG.ClicksPerSecond = value
end)

section(MainPage, "WIN AUTOMATION")
local winTargetStatus = addLabel(MainPage, "Target: 50,000 Wins  |  Current: reading...", 11, Theme.GoldLight,
    UDim2.fromOffset(6, 0), UDim2.new(1, -12, 0, 20))

local function getWinsValue()
    local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
    local wins = leaderstats and leaderstats:FindFirstChild("Wins")
    if wins and (wins:IsA("IntValue") or wins:IsA("NumberValue")) then
        return wins.Value
    end
    return nil
end

local function refreshWinTargetStatus()
    local currentWins = getWinsValue()
    if currentWins == nil then
        winTargetStatus.Text = "Target: 50,000 Wins  |  Current: unavailable"
        return nil
    end
    winTargetStatus.Text = ("Target: %s Wins  |  Current: %s"):format(
        tostring(CONFIG.WinTarget), tostring(currentWins))
    return currentWins
end

refreshWinTargetStatus()

autoWinToggle = makeToggle(MainPage, "Auto Win", "Touches Win pads and stops at 50,000 Wins or higher.", function(enabled)
    local currentWins = getWinsValue()
    if enabled and currentWins == nil then
        autoWin = false
        autoWinToggle.Set(false, false)
        notify("Wins stat unavailable", "Could not find leaderstats.Wins.", Theme.Red)
        return
    end
    if enabled and currentWins >= CONFIG.WinTarget then
        autoWin = false
        autoWinToggle.Set(false, false)
        notify("Target already reached", "You already have 50,000 Wins or more.", Theme.Green)
        return
    end
    autoWin = enabled
    notify("Auto Win", enabled and "Running until 50,000 Wins." or "Disabled", enabled and Theme.Green or Theme.Muted)
end)

makeButton(MainPage, "WIN NOW", UDim2.new(), UDim2.new(1, -2, 0, 36), function()
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then
        notify("Character unavailable", "Respawn and try again.", Theme.Red)
        return
    end
    local bestPart, bestDistance, bestVolume = nil, math.huge, -1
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
                    bestPart, bestDistance, bestVolume = modelPart, distance, modelVolume
                end
            end
        end
    end
    if not bestPart then
        notify("Win pad not found", "No model named Win with TouchInterest was found.", Theme.Red)
        return
    end
    root.CFrame = bestPart.CFrame + Vector3.new(0, 3.2, 0)
    task.wait(0.18)
    if type(firetouchinterest) == "function" then
        pcall(firetouchinterest, root, bestPart, 0)
        task.wait(0.12)
        pcall(firetouchinterest, root, bestPart, 1)
        notify("Win pad touched", "Touch request sent to the nearest Win pad.", Theme.Green)
    else
        notify("Teleported to Win", "firetouchinterest is unavailable; touch was not explicitly fired.", Theme.Gold)
    end
end, false)

-- PLAYER PAGE
section(PlayerPage, "MOVEMENT")
local speedValue = makeSlider(PlayerPage, "WalkSpeed", 16, 60, CONFIG.Speed, "", function(value)
    CONFIG.Speed = value
    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.WalkSpeed = value end
end)
local jumpValue = makeSlider(PlayerPage, "JumpPower", 50, 120, CONFIG.JumpPower, "", function(value)
    CONFIG.JumpPower = value
    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = value
    end
end)
makeButton(PlayerPage, "RESET MOVEMENT", UDim2.new(), UDim2.new(1, -2, 0, 36), function()
    CONFIG.Speed, CONFIG.JumpPower = 16, 50
    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = 16
        humanoid.UseJumpPower = true
        humanoid.JumpPower = 50
    end
    notify("Movement reset", "WalkSpeed 16  •  JumpPower 50", Theme.Green)
end, false)

-- INFO PAGE
section(InfoPage, "SESSION INFORMATION")
local infoCard = create("Frame", {
    Size = UDim2.new(1, -2, 0, 145),
    BackgroundColor3 = Theme.Panel,
    Parent = InfoPage,
})
addCorner(infoCard, 10)
addStroke(infoCard, Theme.Gold, 0.88, 1)
local executorName = "Standard Client"
pcall(function()
    if type(identifyexecutor) == "function" then executorName = identifyexecutor() end
end)
local infoLines = {
    "Game: " .. tostring(game.Name),
    "PlaceId: " .. tostring(game.PlaceId),
    "Player: " .. LocalPlayer.Name,
    "Executor: " .. tostring(executorName),
    "Click target: waiting",
}
local infoLabels = {}
for index, line in ipairs(infoLines) do
    infoLabels[index] = addLabel(infoCard, line, 11, index == 5 and Theme.GoldLight or Theme.Muted,
        UDim2.fromOffset(14, 9 + (index - 1) * 25), UDim2.new(1, -28, 0, 20))
end
makeButton(InfoPage, "UNLOAD NOIR HUB", UDim2.new(), UDim2.new(1, -2, 0, 36), function()
    running = false
    autoClick = false
    autoWin = false
    for _, connection in ipairs(connections) do
        pcall(function() connection:Disconnect() end)
    end
    Gui:Destroy()
end, false)

-- Click target capture: tap outside the NOIR HUB window after pressing SET CLICK TARGET.
local function pointInsideMain(position)
    local topLeft = Main.AbsolutePosition
    local size = Main.AbsoluteSize
    return position.X >= topLeft.X and position.X <= topLeft.X + size.X
        and position.Y >= topLeft.Y and position.Y <= topLeft.Y + size.Y
end

bind(UserInputService.InputBegan, function(input)
    if not selectingTarget then return end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end
    local position = input.Position
    if pointInsideMain(position) then return end
    clickPoint = Vector2.new(position.X, position.Y)
    selectingTarget = false
    targetStatus.Text = ("Click target: X %d  /  Y %d"):format(math.floor(position.X), math.floor(position.Y))
    targetStatus.TextColor3 = Theme.Green
    infoLabels[5].Text = "Click target: set"
    infoLabels[5].TextColor3 = Theme.Green
    notify("Target saved", "Auto Click will use this screen position.", Theme.Green)
end)

local function sendClick()
    if not clickPoint then return false, "Click target is not set." end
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
    return false, "This executor does not expose a supported input method."
end

local function getRoot()
    local character = LocalPlayer.Character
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
    if not root or not part then return false, "No reachable Win pad was found." end
    root.CFrame = part.CFrame + Vector3.new(0, 3.2, 0)
    task.wait(0.18)
    if type(firetouchinterest) == "function" then
        local ok = pcall(firetouchinterest, root, part, 0)
        task.wait(0.12)
        pcall(firetouchinterest, root, part, 1)
        return ok, ok and "Touch sent." or "Touch call failed."
    end
    return true, "Teleported above the Win pad; firetouchinterest is unavailable."
end

-- Automation loops
 task.spawn(function()
    while running and Gui.Parent do
        if autoClick then
            local ok, reason = sendClick()
            if not ok then
                autoClick = false
                if autoClickToggle then autoClickToggle.Set(false, false) end
                notify("Auto Click stopped", reason, Theme.Red)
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
                notify("Auto Win stopped", "leaderstats.Wins was not found.", Theme.Red)
            elseif currentWins >= CONFIG.WinTarget then
                autoWin = false
                if autoWinToggle then autoWinToggle.Set(false, false) end
                refreshWinTargetStatus()
                notify("TARGET REACHED", "Auto Win stopped at " .. tostring(currentWins) .. " Wins.", Theme.Green)
            else
                local ok, reason = touchNearestWin()
                task.wait(0.25)
                currentWins = getWinsValue()
                refreshWinTargetStatus()
                if currentWins ~= nil and currentWins >= CONFIG.WinTarget then
                    autoWin = false
                    if autoWinToggle then autoWinToggle.Set(false, false) end
                    notify("TARGET REACHED", "Auto Win stopped at " .. tostring(currentWins) .. " Wins.", Theme.Green)
                elseif not ok then
                    autoWin = false
                    if autoWinToggle then autoWinToggle.Set(false, false) end
                    notify("Auto Win stopped", reason, Theme.Red)
                end
                if autoWin then
                    task.wait(CONFIG.AutoWinInterval)
                end
            end
        else
            task.wait(0.15)
        end
    end
end)

-- Window dragging and visibility control.
do
    local dragging = false
    local dragStart, startPosition
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    bind(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end
    end)
end

Restore = makeButton(Gui, "N", UDim2.new(0, 16, 0.5, -25), UDim2.fromOffset(50, 50), function()
    Main.Visible = true
    Restore.Visible = false
end, true)
Restore.Visible = false
local restoreCorner = Restore:FindFirstChildOfClass("UICorner")
if restoreCorner then restoreCorner.CornerRadius = UDim.new(0, 25) end
Restore.TextSize = 22

local function fitWindow()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    MainScale.Scale = math.clamp(math.min(viewport.X / (CONFIG.WindowWidth + 24), viewport.Y / (CONFIG.WindowHeight + 24), 1), 0.55, 1)
end
fitWindow()
if workspace.CurrentCamera then
    bind(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), fitWindow)
end

bind(UserInputService.InputBegan, function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
        Restore.Visible = not Main.Visible
    end
end)

bind(RunService.Heartbeat, function()
    if not running then return end
    if Main.Visible then
        StatusDot.BackgroundColor3 = (autoClick or autoWin) and Theme.Green or Theme.Gold
    end
end)

notify("NOIR HUB loaded", "RightShift hides or restores the menu.", Theme.Gold)
