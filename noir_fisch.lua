--[[
    NOIR HUB | Fisch (PlaceId 16732694052)
    by NOIR | https://discord.gg/FZ6jSKGuY5
    กด RightControl หรือปุ่มลอยเพื่อเปิด/ปิด

    โลโก้: ใส่ไฟล์ noirhub_logo.png ไว้ในโฟลเดอร์ workspace ของตัวรัน
    หรืออัปโหลดขึ้น Roblox แล้วใส่ ID ที่ LOGO_ASSET
]]
local LOGO_ASSET = "" -- เช่น "rbxassetid://123456"

if not game:IsLoaded() then game.Loaded:Wait() end
local env = (getgenv and getgenv()) or _G
if env.NoirHubUnload then pcall(env.NoirHubUnload) end

local ZONES = {
	{"2hollis Concert", 2056, -638, 2184},
	{"Abaia's Chamber", 3366, 1578, 940},
	{"Above the Clouds", 1496, 2623, -1726},
	{"Abyssal Zenith", -12932, -11004, 109},
	{"Abyssal Zenith - Astral Cavern", -13810, -11546, 108},
	{"Advent Event", 374, 177, 389},
	{"Aether", -97, -650, 964},
	{"Ancient Archives", -3137, -781, 1853},
	{"Ancient Isle", 5943, 328, 339},
	{"Anglerfish Abyss", -10672, -9318, 262},
	{"Apollo's Song of Light", -8786, -2727, 741},
	{"Ashbrook Town", -5159, 194, -1451},
	{"Atlantean Storm", -3497, 268, 314},
	{"Atlantis", -4006, -694, 1013},
	{"Bellona's Frenzy of War", -8794, -2161, 668},
	{"Birch Cay", 1741, 152, -2419},
	{"Blue Moon - First Sea", 2717, 118, 2539},
	{"Boreal Hollow", 902, -2598, 1580},
	{"Boreal Pines", 21606, 478, 3996},
	{"Boreal Pines - Astral Cavern", 21872, -128, 4285},
	{"Brine Pool", -1788, -119, -3384},
	{"Calm Zone", -4302, -11167, 3915},
	{"Carrot Garden", 3709, -1080, -1094},
	{"Castaway Cliffs", 460, 236, -1939},
	{"Challenger's Deep", -619, -3396, -785},
	{"Collapsed Ruins", 3143, -1052, 1625},
	{"Coral Bastion", 2494, -1032, 843},
	{"Crimson Cavern", -995, -281, -4940},
	{"Crowned Ruins", 3123, -1052, 2084},
	{"Cryogenic Canal", 19842, 622, 5647},
	{"Cryogenic Canal - Astral Cavern", -1850, -254, 3986},
	{"Cryoshock Cellar", 15015, -723, -23824},
	{"Crystal Cove", 1371, -587, 2398},
	{"Crystal Fissure", 21713, 123, 4000},
	{"Cultist Lair", 4346, -2035, -4675},
	{"Cultist Lair - Entrance", 50, -281, 1892},
	{"Desolate Deep", -1362, -287, -3114},
	{"Desolate Deep Buoy", -790, 60, -3102},
	{"Desolate Race", -6250, -2524, -5764},
	{"Detonator's Rest", -1404, -844, -3482},
	{"Dr. It Fish's Lair", -863, -225, -2690},
	{"Drylands", -6304, 581, -1202},
	{"Dunehaven", -6544, 240, -1832},
	{"Earmark Island", 1233, 204, 535},
	{"Enchanted Crevice", 780, -656, -436},
	{"Ethereal Abyss", -3725, -598, 1825},
	{"Ethereal Trial", -3803, -664, 1831},
	{"Everturn Forest", 2475, 267, -2515},
	{"Everturn Forest (Night)", 2484, -134, -2493},
	{"Everturn Forest - Astral Cavern", 2522, -118, -2476},
	{"Executive Headquarters", -33, -238, 211},
	{"Forgotten Temple", -5107, -1710, -9860},
	{"Forsaken Shores", -3016, 395, 1627},
	{"Forsaken Shores Ocean", -3371, 465, 1553},
	{"Freezing Waters", 15395, 338, -23872},
	{"Frigid Cavern", 19903, 479, 5356},
	{"Frozen Furnace", 19927, 124, 5483},
	{"Ghosts Tavern", 339, 842, -6894},
	{"Gift Chute", 17269, -740, -14794},
	{"Gingerbread Town", 14614, 294, -14096},
	{"Glacial Grotto", 20016, 945, 5638},
	{"Glacial Ridge", 15495, 174, -23866},
	{"Gloomy Crevice", -82, -2631, -11797},
	{"Glorp's Hideout", -1718, 160, 488},
	{"Grand Reef", -3618, 268, 502},
	{"Haddock Rock", -555, 152, -459},
	{"Hades' Underworld of Indefinite", -8587, -4029, 405},
	{"Hall of Whispers", 4313, -2245, -4683},
	{"Harvesters Spike", -1304, 152, 1570},
	{"Haunted Cemetery", -7192, 17781, -14699},
	{"Hawaii", -1362, 17, -39998},
	{"Heaven", 1467, 9000, -1687},
	{"Igloo", 14618, -1228, -23756},
	{"Inner Tidefall Castle", 4537, -1091, 924},
	{"Keepers Altar", 1264, -766, -69},
	{"Kraken Lair", -4291, -949, 2076},
	{"Living Garden", -2405, -254, -2953},
	{"Lost Jungle", -2760, 165, -2109},
	{"Lower Deep", 1259, -2567, -11581},
	{"Luminescent Cavern", -1009, -318, -4374},
	{"Mariana's Veil", -5693, -7313, 590},
	{"Merlins Hut", -931, 226, -992},
	{"Mermaid Cove", -3964, -1279, 529},
	{"Merrylight Meadow", 14624, -8, -11696},
	{"Mineshaft", -477, -808, -138},
	{"Monty's Lab", -10260, -476, 994},
	{"Moosewood", 517, 165, 274},
	{"Moosewood Village", 468, 193, 257},
	{"Mossjaw Rest", -4849, -1784, -10171},
	{"Mushgrove", 2661, 152, -748},
	{"Mushgrove Alligator", 2689, 122, -694},
	{"Mushgrove Fallen Tower", 2643, 132, -816},
	{"Mushgrove Tower", 2519, 159, -892},
	{"Mysterious Crack", -1109, -295, -3279},
	{"Mysterious River", -1021, -300, -3749},
	{"Nate's Cave", -440, -821, -1323},
	{"Nearby Ancient Isle", 4648, -41, -1417},
	{"Nectar Den", -2024, -250, -3197},
	{"Nevermoor", 20232, 11, 6122},
	{"North Pole", 17232, 1126, -14361},
	{"Northern Summit", 19824, 138, 5292},
	{"Northstar Castle", 14997, 251, -23600},
	{"Northstar Station", 15930, 174, -24026},
	{"Northstar Village", 14920, 230, -23628},
	{"Obsidian Pocket", 109, -6423, 105},
	{"Obsidian Trench", -1664, -12354, -99},
	{"Olympian Fissure", -8828, -4273, -555},
	{"Oscar's Locker", 122, -439, 3786},
	{"Outer Deep", 519, -2022, -13212},
	{"Outside Ancient Archives", -3137, -686, 2221},
	{"Overgrowth Caves", 19903, 324, 5292},
	{"Passage of Oaths", 4313, -2463, -4683},
	{"Phantasmal Zone", 45837, -343, -3014},
	{"Poseidon Temple", -4026, -538, 899},
	{"Poseidon Trial", -3754, -561, 1083},
	{"Poseidon's Storm of Floods", -8844, -3131, 700},
	{"Roslit", -1684, 339, 440},
	{"Roslit Bay", -1511, -467, 534},
	{"Roslit Bay Volcano", -1988, 404, 246},
	{"Roslit Hamlet", -1460, 149, 702},
	{"Roslit Pond", -1781, 179, 623},
	{"Roslit Volcano", -1967, 226, 263},
	{"Scoria Mines", -4698, -687, -2011},
	{"Scoria Reach", -5219, 392, -1520},
	{"Scoria Volcano", -5467, 159, -1563},
	{"Shark Sanctuary", -4012, -1845, -907},
	{"Skycrest", 3144, 1717, 950},
	{"Snowburrow", 2790, 128, 2574},
	{"Snowcap", 2834, -112, 2663},
	{"Snowcap Cave", 2860, 157, 2627},
	{"Snowcap Island - Astral Cavern", 2646, -391, 2461},
	{"Snowfall Village", 17407, 260, -14240},
	{"Sovereignty Mines", 8, 73, -1100},
	{"Statue Of Sovereignty", -32, 204, -1135},
	{"Stranger's Home", 14614, -58, -16870},
	{"Sunken Depths", -4961, -772, 1824},
	{"Sunken Reliquary", 2947, -1091, 79},
	{"Sunken Trial", -4934, -588, 1844},
	{"Sunstone", -1048, 232, -1165},
	{"Sunstone Rift", -947, -566, -1318},
	{"Terrapin", 58, 150, 1940},
	{"Terrapin Island Cave", 49, 161, 2014},
	{"Thalassar's Secret", 2879, -549, 1263},
	{"The Arch", 1083, 204, -1293},
	{"The Bunker", 1823, -338, -2400},
	{"The Deep", 7313, -4124, -18028},
	{"The Depths", 999, -748, 1308},
	{"The Depths - Maze", 1163, -812, 1319},
	{"The Keeper's Secret", 2233, -806, 1036},
	{"The Laboratory", -1944, 303, -512},
	{"The Sanctum", 4442, -2680, -4680},
	{"The Shady Bazaar", -2921, -970, 6038},
	{"The Void", -32103, 10006, -23310},
	{"Tidefall", 3692, -1091, 951},
	{"Tidefall Castle", 3972, -1091, 942},
	{"Tinsel Timberlands", 14614, 294, -16009},
	{"Toxic Cave", -2988, 122, -2091},
	{"Toxic Grove", -2624, -274, -2443},
	{"Toy Factory", 14518, 228, -23733},
	{"Treasure Island", 8385, 154, -17250},
	{"Trident", -1482, -213, -2218},
	{"Trident Entrance", -1480, -206, -2300},
	{"Trident Vault", -1771, -399, -2138},
	{"Underground Music Venue", 2048, -632, 2472},
	{"Underwater Cave", 3225, -476, 925},
	{"Underwater Opening", 3225, 204, 925},
	{"Upper Snowcap", 2797, 460, 2579},
	{"Veil Research Platform", -1950, 124, -330},
	{"Veil of the Forsaken", -2256, -11375, 6873},
	{"Verdant Pocket", -2171, -314, -3048},
	{"Vertigo", -45, -717, 1403},
	{"Vertigo Dip", 115, -748, 1226},
	{"Volcanic Vents", -3066, -2339, 1996},
	{"Winter Village", 22749, 174, -24251},
	{"Zero Pocket", 20304, -4, 6197},
	{"Zeus Trial", -4239, -934, 2655},
	{"Zeus's Sanctuary", -4308, -621, 2717},
	{"Zeus's Thunder of Chaos", -8844, -3432, 700},
}

local NPCS = {
	{"Appraiser", 453, 151, 207},
	{"Daily Challenger", 625, 164, 212},
	{"Daily Shopkeeper", 224, 139, 16},
	{"Inn Keeper", 487, 151, 231},
	{"Lantern Keeper", 716, 168, 336},
	{"Marc Merchant", 466, 151, 224},
	{"Moosewood Angler", 480, 151, 302},
	{"Moosewood Shipwright", 358, 134, 258},
	{"Moosewood Skin Merchant", 416, 135, 189},
	{"Phineas", 470, 151, 278},
	{"Pierre", 391, 135, 197},
}

local SHOP_ITEMS = {
	{"Basic Diving Gear", 369, 133, 250},
	{"Carbon Rod", 454, 151, 225},
	{"Clearcast Totem", 701, 251, 304},
	{"Crew Bobber", 614, 164, 217},
	{"Crew Lantern", 609, 170, 203},
	{"Crew Rod", 618, 162, 237},
	{"Fast Rod", 447, 148, 220},
	{"Fish Radar", 366, 135, 274},
	{"Flimsy Rod", 471, 148, 230},
	{"GPS", 518, 149, 285},
	{"Long Rod", 486, 172, 146},
	{"Lucky Rod", 446, 148, 222},
	{"Plastic Rod", 454, 148, 229},
	{"Training Rod", 458, 148, 230},
}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local Lighting = game:GetService("Lighting")

local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local W, H = 660, 440
local RING_MAX, RING_UNIT = 100, "REELS"

local C = {
	Bg1 = Color3.fromRGB(28, 26, 44),
	Bg2 = Color3.fromRGB(13, 12, 21),
	Panel = Color3.fromRGB(17, 16, 27),
	Card = Color3.fromRGB(22, 20, 34),
	CardHover = Color3.fromRGB(28, 26, 43),
	Stroke = Color3.fromRGB(50, 46, 72),
	StrokeHi = Color3.fromRGB(105, 94, 160),
	Text = Color3.fromRGB(234, 230, 252),
	Sub = Color3.fromRGB(165, 160, 192),
	Dim = Color3.fromRGB(160, 155, 188),
	Accent = Color3.fromRGB(200, 188, 255),
	Accent2 = Color3.fromRGB(130, 100, 235),
	Select = Color3.fromRGB(74, 70, 104),
	TrackOff = Color3.fromRGB(66, 62, 92),
	TrackOn = Color3.fromRGB(118, 104, 178),
	RingTrack = Color3.fromRGB(46, 43, 66),
	Danger = Color3.fromRGB(255, 120, 140),
}

local conns = {}
local function bind(signal, fn)
	local c = signal:Connect(fn)
	table.insert(conns, c)
	return c
end

local function new(class, props)
	local o = Instance.new(class)
	local parent = props.Parent
	props.Parent = nil
	for k, v in pairs(props) do
		o[k] = v
	end
	o.Parent = parent
	return o
end

local function tween(o, t, p, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), p)
	tw:Play()
	return tw
end

local function corner(p, r)
	return new("UICorner", {Parent = p, CornerRadius = r == "full" and UDim.new(1, 0) or UDim.new(0, r)})
end

local function stroke(p, color, th, tr)
	return new("UIStroke", {Parent = p, Color = color, Thickness = th or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
end

local function ns(...)
	local a, k = {...}, {}
	for i = 1, #a, 2 do
		table.insert(k, NumberSequenceKeypoint.new(a[i], a[i + 1]))
	end
	return NumberSequence.new(k)
end

local function label(parent, txt, size, color, font, pos, sz, extra)
	local l = new("TextLabel", {
		Parent = parent,
		BackgroundTransparency = 1,
		Text = txt,
		TextSize = size,
		TextColor3 = color,
		Font = font or Enum.Font.Gotham,
		Position = pos,
		Size = sz,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	if extra then
		for k, v in pairs(extra) do
			l[k] = v
		end
	end
	return l
end

local function shape(parent, list, x, y, w, h, rot, r, color)
	local f = new("Frame", {
		Parent = parent,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(x / 20, y / 20),
		Size = UDim2.fromScale(w / 20, h / 20),
		Rotation = rot or 0,
		BackgroundColor3 = color,
		BorderSizePixel = 0,
	})
	if r then
		corner(f, r)
	end
	table.insert(list, f)
	return f
end

local function box(parent, list, x, y, w, h, th, r, color, rot)
	local f = new("Frame", {
		Parent = parent,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(x / 20, y / 20),
		Size = UDim2.fromScale(w / 20, h / 20),
		Rotation = rot or 0,
		BackgroundTransparency = 1,
	})
	corner(f, r)
	table.insert(list, stroke(f, color, th))
	return f
end

local function ring(parent, list, x, y, d, th, color)
	return box(parent, list, x, y, d, d, th, "full", color)
end

local function line(parent, list, x1, y1, x2, y2, th, color)
	local dx, dy = x2 - x1, y2 - y1
	return shape(parent, list, (x1 + x2) / 2, (y1 + y2) / 2, math.sqrt(dx * dx + dy * dy) + th, th, math.deg(math.atan2(dy, dx)), "full", color)
end

local function arc(parent, list, cx, cy, d, th, color, y0, y1)
	local clip = new("Frame", {
		Parent = parent,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = UDim2.fromScale(-0.2, y0 / 20),
		Size = UDim2.fromScale(1.4, (y1 - y0) / 20),
	})
	local f = new("Frame", {
		Parent = clip,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale((cx + 4) / 28, (cy - y0) / (y1 - y0)),
		Size = UDim2.fromScale(d / 28, d / (y1 - y0)),
	})
	corner(f, "full")
	table.insert(list, stroke(f, color, th))
end

local Icons = {}

Icons.home = function(p, l, c)
	line(p, l, 2.5, 9.5, 10, 3, 1.9, c)
	line(p, l, 10, 3, 17.5, 9.5, 1.9, c)
	box(p, l, 10, 13.2, 10.5, 8, 1.5, 2, c)
	line(p, l, 10, 14.5, 10, 16.5, 1.9, c)
end

Icons.bag = function(p, l, c)
	box(p, l, 10, 12.6, 12, 10, 1.5, 2, c)
	arc(p, l, 10, 7.2, 6, 1.5, c, 1, 7.4)
end

Icons.user = function(p, l, c)
	ring(p, l, 10, 6, 6, 1.5, c)
	arc(p, l, 10, 19.5, 13.5, 1.5, c, 10.5, 18.5)
end

Icons.plane = function(p, l, c)
	line(p, l, 2.5, 9, 17.5, 2.5, 1.9, c)
	line(p, l, 17.5, 2.5, 12, 17.5, 1.9, c)
	line(p, l, 2.5, 9, 8, 11.5, 1.9, c)
	line(p, l, 8, 11.5, 12, 17.5, 1.9, c)
	line(p, l, 8, 11.5, 17.5, 2.5, 1.9, c)
	line(p, l, 8, 11.5, 8, 16, 1.9, c)
end

Icons.compass = function(p, l, c)
	ring(p, l, 10, 10, 15, 1.5, c)
	shape(p, l, 10, 10, 3.2, 9, 45, 1, c)
end

Icons.gauge = function(p, l, c)
	arc(p, l, 10, 11.5, 15, 1.5, c, 1.5, 13.5)
	line(p, l, 10, 11.5, 13.5, 7.5, 1.9, c)
	shape(p, l, 10, 11.5, 3.2, 3.2, 0, "full", c)
end

Icons.gear = function(p, l, c)
	ring(p, l, 10, 10, 11.5, 1.5, c)
	ring(p, l, 10, 10, 4.5, 1.5, c)
	for i = 0, 7 do
		local a = math.rad(i * 45)
		shape(p, l, 10 + math.cos(a) * 7.4, 10 + math.sin(a) * 7.4, 3.2, 3.2, i * 45, 1, c)
	end
end

Icons.minimize = function(p, l, c)
	line(p, l, 3, 10, 17, 10, 2.2, c)
end

Icons.maximize = function(p, l, c)
	for _, s in ipairs({{3, 3, 1, 1}, {17, 3, -1, 1}, {3, 17, 1, -1}, {17, 17, -1, -1}}) do
		line(p, l, s[1], s[2], s[1] + 4.5 * s[3], s[2], 2, c)
		line(p, l, s[1], s[2], s[1], s[2] + 4.5 * s[4], 2, c)
	end
end

Icons.close = function(p, l, c)
	line(p, l, 3.5, 3.5, 16.5, 16.5, 2.2, c)
	line(p, l, 16.5, 3.5, 3.5, 16.5, 2.2, c)
end

Icons.chevron = function(p, l, c)
	line(p, l, 7, 4, 13, 10, 2.4, c)
	line(p, l, 13, 10, 7, 16, 2.4, c)
end

Icons.logo = function(p, l, c)
	ring(p, l, 10, 10, 18.5, 1.8, c)
	line(p, l, 6, 5.8, 6, 14.2, 2.4, c)
	line(p, l, 6, 5.8, 14, 14.2, 3, c)
	line(p, l, 14, 5.8, 14, 14.2, 2.4, c)
end

Icons.fish = function(p, l, c)
	box(p, l, 8.5, 10, 11, 7.5, 1.5, "full", c)
	line(p, l, 14, 10, 18, 6, 1.9, c)
	line(p, l, 14, 10, 18, 14, 1.9, c)
	line(p, l, 18, 6, 18, 14, 1.9, c)
	shape(p, l, 6, 9, 2, 2, 0, "full", c)
end

Icons.eye = function(p, l, c)
	box(p, l, 10, 10, 17, 10, 1.5, "full", c)
	shape(p, l, 10, 10, 4.5, 4.5, 0, "full", c)
end

local logoImage
do
	if LOGO_ASSET ~= "" then
		logoImage = LOGO_ASSET
	elseif getcustomasset and isfile and isfile("noirhub_logo.png") then
		local ok, id = pcall(getcustomasset, "noirhub_logo.png")
		if ok then logoImage = id end
	end
end

local function logoBox(parent, size)
	if logoImage then
		return new("ImageLabel", {
			Parent = parent, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(size + 8, size + 8), BackgroundTransparency = 1,
			Image = logoImage, ScaleType = Enum.ScaleType.Fit,
		})
	end
	local b = new("Frame", {
		Parent = parent, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1,
	})
	Icons.logo(b, {}, C.Accent)
	return b
end

local function paint(list, color, t)
	for _, o in ipairs(list) do
		if o:IsA("UIStroke") then
			tween(o, t or 0.25, {Color = color})
		else
			tween(o, t or 0.25, {BackgroundColor3 = color})
		end
	end
end

local function iconBox(parent, name, color, size)
	local b = new("Frame", {
		Parent = parent,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(size, size),
		BackgroundTransparency = 1,
	})
	local list = {}
	Icons[name](b, list, color)
	return b, list
end

local function pressable(btn, amount)
	local s = new("UIScale", {Parent = btn})
	btn.MouseButton1Down:Connect(function()
		tween(s, 0.12, {Scale = amount or 0.95})
	end)
	btn.MouseButton1Up:Connect(function()
		tween(s, 0.4, {Scale = 1}, Enum.EasingStyle.Back)
	end)
	btn.MouseLeave:Connect(function()
		tween(s, 0.3, {Scale = 1})
	end)
	return s
end

local function ripple(btn)
	local m = UserInputService:GetMouseLocation()
	local a, s = btn.AbsolutePosition, btn.AbsoluteSize
	local rx, ry = (m.X - a.X) / s.X, (m.Y - a.Y) / s.Y
	if rx < 0 or rx > 1 or ry < 0 or ry > 1 then
		rx, ry = 0.5, 0.5
	end
	local r = new("Frame", {
		Parent = btn,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(rx, ry),
		Size = UDim2.fromScale(0, 0),
		SizeConstraint = Enum.SizeConstraint.RelativeXX,
		BackgroundColor3 = C.Accent,
		BackgroundTransparency = 0.82,
		BorderSizePixel = 0,
		ZIndex = 0,
	})
	corner(r, "full")
	tween(r, 0.65, {Size = UDim2.fromScale(1.6, 1.6), BackgroundTransparency = 1}, Enum.EasingStyle.Quad)
	task.delay(0.65, function()
		r:Destroy()
	end)
end

local function isMove(input, start)
	if start.UserInputType == Enum.UserInputType.Touch then
		return input == start
	end
	return input.UserInputType == Enum.UserInputType.MouseMovement
end

local function isEnd(input, start)
	if start.UserInputType == Enum.UserInputType.Touch then
		return input == start
	end
	return input.UserInputType == Enum.UserInputType.MouseButton1
end

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local gui = new("ScreenGui", {
	Name = "NoirHub",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})

local placed = pcall(function()
	gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end)
if not placed or not gui.Parent then
	gui.Parent = LP:WaitForChild("PlayerGui")
end

local holder = new("Frame", {
	Parent = gui,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(W, H),
	BackgroundTransparency = 1,
})
local fit = new("UIScale", {Parent = holder})

local wrap = new("Frame", {
	Parent = holder,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Visible = false,
})
local anim = new("UIScale", {Parent = wrap, Scale = 0.9})

local main = new("CanvasGroup", {
	Parent = wrap,
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.Bg2,
	BorderSizePixel = 0,
	GroupTransparency = 1,
})
corner(main, 16)

local bg = new("Frame", {Parent = main, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0})
corner(bg, 16)
new("UIGradient", {Parent = bg, Color = ColorSequence.new(C.Bg1, C.Bg2), Rotation = 55})

local border = new("Frame", {Parent = wrap, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5})
corner(border, 16)
local borderStroke = stroke(border, Color3.fromRGB(72, 66, 104), 1.4, 1)

local top = new("Frame", {Parent = main, Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1})

local logo = logoBox(top, 30)
logo.Position = UDim2.fromOffset(42, 32)
label(top, "NOIR HUB", 18, C.Text, Enum.Font.GothamBold, UDim2.fromOffset(70, 13), UDim2.fromOffset(160, 24))
label(top, "by NOIR", 12, C.Sub, Enum.Font.GothamMedium, UDim2.fromOffset(70, 36), UDim2.fromOffset(160, 16))

local function winButton(offset, iconName, hoverColor)
	local b = new("TextButton", {
		Parent = top,
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -offset, 0, 32),
		Size = UDim2.fromOffset(30, 30),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 1,
	})
	corner(b, 8)
	local _, list = iconBox(b, iconName, C.Text, 15)
	b.MouseEnter:Connect(function()
		tween(b, 0.2, {BackgroundTransparency = 0.92})
		paint(list, hoverColor or C.Accent)
	end)
	b.MouseLeave:Connect(function()
		tween(b, 0.2, {BackgroundTransparency = 1})
		paint(list, C.Text)
	end)
	pressable(b, 0.85)
	return b
end

local closeBtn = winButton(18, "close", C.Danger)
local maxBtn = winButton(54, "maximize")
local minBtn = winButton(90, "minimize")

local side = new("Frame", {
	Parent = main,
	Position = UDim2.fromOffset(0, 62),
	Size = UDim2.new(0, 190, 1, -62),
	BackgroundTransparency = 1,
})

local highlight = new("Frame", {
	Parent = side,
	Position = UDim2.fromOffset(14, 12),
	Size = UDim2.fromOffset(162, 32),
	BackgroundColor3 = C.Select,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
})
corner(highlight, 9)
stroke(highlight, Color3.new(1, 1, 1), 1, 0.93)
new("UIGradient", {Parent = highlight, Transparency = ns(0, 0, 1, 0.35)})

local dot = new("Frame", {
	Parent = side,
	Position = UDim2.fromOffset(4, 35),
	Size = UDim2.fromOffset(7, 7),
	BackgroundColor3 = C.Accent,
	BorderSizePixel = 0,
})
corner(dot, "full")

new("Frame", {
	Parent = side,
	Position = UDim2.new(0, 30, 1, -62),
	Size = UDim2.fromOffset(130, 2),
	BackgroundColor3 = Color3.fromRGB(62, 58, 88),
	BorderSizePixel = 0,
})

local panel = new("Frame", {
	Parent = main,
	Position = UDim2.fromOffset(190, 62),
	Size = UDim2.new(1, -170, 1, -42),
	BackgroundColor3 = C.Panel,
	BorderSizePixel = 0,
})
corner(panel, 16)
stroke(panel, C.Stroke, 1)

local content = new("Frame", {
	Parent = panel,
	Size = UDim2.new(1, -20, 1, -20),
	BackgroundTransparency = 1,
})

local toast = new("Frame", {
	Parent = main,
	AnchorPoint = Vector2.new(0.5, 1),
	Position = UDim2.new(0.5, 95, 1, 60),
	Size = UDim2.fromOffset(0, 36),
	AutomaticSize = Enum.AutomaticSize.X,
	BackgroundColor3 = Color3.fromRGB(34, 31, 52),
	BorderSizePixel = 0,
	ZIndex = 10,
})
corner(toast, 10)
stroke(toast, C.Accent2, 1, 0.3)
new("UIPadding", {Parent = toast, PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16)})
local toastText = label(toast, "", 13, C.Text, Enum.Font.GothamMedium, UDim2.new(), UDim2.new(0, 0, 1, 0), {
	AutomaticSize = Enum.AutomaticSize.X,
	ZIndex = 11,
	TextTruncate = Enum.TextTruncate.None,
})

local toastId = 0
local function notify(msg)
	toastId += 1
	local id = toastId
	toastText.Text = msg
	tween(toast, 0.5, {Position = UDim2.new(0.5, 95, 1, -16)}, Enum.EasingStyle.Back)
	task.delay(2.2, function()
		if id == toastId then
			tween(toast, 0.35, {Position = UDim2.new(0.5, 95, 1, 60)}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		end
	end)
end

local order = 0
local function nextOrder()
	order += 1
	return order
end

local pages = {}

local function makePage()
	local cg = new("CanvasGroup", {
		Parent = content,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		GroupTransparency = 1,
	})
	local sc = new("ScrollingFrame", {
		Parent = cg,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = C.Accent,
		ScrollBarImageTransparency = 0.5,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
	})
	new("UIPadding", {
		Parent = sc,
		PaddingTop = UDim.new(0, 16),
		PaddingLeft = UDim.new(0, 18),
		PaddingRight = UDim.new(0, 18),
		PaddingBottom = UDim.new(0, 18),
	})
	new("UIListLayout", {Parent = sc, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder})
	table.insert(pages, cg)
	return sc
end

local function section(parent, text)
	return label(parent, text, 14, Color3.fromRGB(215, 210, 236), Enum.Font.GothamMedium, UDim2.new(), UDim2.new(1, 0, 0, 20), {
		LayoutOrder = nextOrder(),
	})
end

local function divider(parent)
	local d = new("Frame", {
		Parent = parent,
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundColor3 = Color3.fromRGB(62, 58, 88),
		BorderSizePixel = 0,
		LayoutOrder = nextOrder(),
	})
	corner(d, "full")
	return d
end

local function cardBase(parent, h)
	local f = new("TextButton", {
		Parent = parent,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.new(1, 0, 0, h),
		BackgroundColor3 = C.Card,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = nextOrder(),
	})
	corner(f, 10)
	local st = stroke(f, C.Stroke, 1)
	f.MouseEnter:Connect(function()
		tween(f, 0.25, {BackgroundColor3 = C.CardHover})
		tween(st, 0.25, {Color = C.StrokeHi})
	end)
	f.MouseLeave:Connect(function()
		tween(f, 0.25, {BackgroundColor3 = C.Card})
		tween(st, 0.25, {Color = C.Stroke})
	end)
	return f, st
end

local function rowText(f, title, desc, rightPad)
	if desc then
		label(f, title, 15, C.Text, Enum.Font.GothamBold, UDim2.fromOffset(20, 12), UDim2.new(1, -(rightPad + 20), 0, 20))
		label(f, desc, 13, C.Sub, Enum.Font.Gotham, UDim2.fromOffset(20, 32), UDim2.new(1, -(rightPad + 20), 0, 18))
	else
		label(f, title, 15, C.Text, Enum.Font.GothamBold, UDim2.fromOffset(20, 0), UDim2.new(1, -(rightPad + 20), 1, 0))
	end
end

local Config = {file = "noirhub_config.json", controls = {}, skip = {
	["Full Auto Fish"] = true, ["Lock Fishing Spot"] = true, ["Noclip"] = true,
	["Fly"] = true, ["Auto Totem"] = true, ["AFK Black Screen"] = true, ["Search"] = true,
}}

local function toggleRow(parent, title, desc, default, cb)
	local f = cardBase(parent, desc and 62 or 48)
	rowText(f, title, desc, 90)
	local track = new("Frame", {
		Parent = f,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -18, 0.5, 0),
		Size = UDim2.fromOffset(50, 28),
		BackgroundColor3 = C.TrackOff,
		BorderSizePixel = 0,
	})
	corner(track, "full")
	stroke(track, Color3.new(1, 1, 1), 1, 0.92)
	local knob = new("Frame", {
		Parent = track,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Size = UDim2.fromOffset(20, 20),
		BackgroundColor3 = C.Accent,
		BorderSizePixel = 0,
	})
	corner(knob, "full")
	local state = false
	local function set(v, silent)
		state = v
		tween(track, 0.3, {BackgroundColor3 = v and C.TrackOn or C.TrackOff})
		tween(knob, 0.45, {Position = UDim2.new(0, v and 36 or 14, 0.5, 0)}, Enum.EasingStyle.Back)
		tween(knob, 0.3, {BackgroundColor3 = v and Color3.fromRGB(236, 232, 255) or C.Accent})
		tween(knob, 0.14, {Size = UDim2.fromOffset(26, 20)}).Completed:Connect(function()
			tween(knob, 0.3, {Size = UDim2.fromOffset(20, 20)}, Enum.EasingStyle.Back)
		end)
		if not silent and cb then
			task.spawn(cb, v)
		end
	end
	set(default and true or false, true)
	Config.controls[title] = {get = function() return state end, set = set}
	f.MouseButton1Click:Connect(function()
		ripple(f)
		set(not state)
	end)
	return set
end

local function buttonRow(parent, title, desc, cb)
	local f = cardBase(parent, desc and 62 or 48)
	rowText(f, title, desc, 50)
	local ic, list = iconBox(f, "chevron", C.Sub, 14)
	ic.Position = UDim2.new(1, -28, 0.5, 0)
	pressable(f, 0.98)
	f.MouseEnter:Connect(function()
		tween(ic, 0.3, {Position = UDim2.new(1, -24, 0.5, 0)})
		paint(list, C.Accent)
	end)
	f.MouseLeave:Connect(function()
		tween(ic, 0.3, {Position = UDim2.new(1, -28, 0.5, 0)})
		paint(list, C.Sub)
	end)
	f.MouseButton1Click:Connect(function()
		ripple(f)
		if cb then
			task.spawn(cb)
		end
	end)
	return f
end

local function sliderRow(parent, scroll, title, min, max, default, suffix, cb)
	local f = cardBase(parent, 66)
	label(f, title, 15, C.Text, Enum.Font.GothamBold, UDim2.fromOffset(20, 12), UDim2.new(1, -140, 0, 20))
	local val = label(f, "", 14, C.Accent, Enum.Font.GothamBold, UDim2.new(1, -120, 0, 12), UDim2.fromOffset(100, 20), {
		TextXAlignment = Enum.TextXAlignment.Right,
	})
	local bar = new("Frame", {
		Parent = f,
		Position = UDim2.fromOffset(20, 44),
		Size = UDim2.new(1, -40, 0, 6),
		BackgroundColor3 = C.TrackOff,
		BorderSizePixel = 0,
	})
	corner(bar, "full")
	local fill = new("Frame", {
		Parent = bar,
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
	})
	corner(fill, "full")
	new("UIGradient", {Parent = fill, Color = ColorSequence.new(C.Accent2, C.Accent)})
	local knob = new("Frame", {
		Parent = bar,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = Color3.fromRGB(242, 238, 255),
		BorderSizePixel = 0,
	})
	corner(knob, "full")
	stroke(knob, C.Accent2, 2)
	local ks = new("UIScale", {Parent = knob})
	local value
	local function set(v, silent)
		v = math.clamp(math.floor(v + 0.5), min, max)
		if v == value then
			return
		end
		value = v
		local a = (v - min) / (max - min)
		tween(fill, 0.18, {Size = UDim2.fromScale(a, 1)})
		tween(knob, 0.18, {Position = UDim2.fromScale(a, 0.5)})
		val.Text = v .. (suffix or "")
		if not silent and cb then
			task.spawn(cb, v)
		end
	end
	local dragging
	local function update(x)
		local a = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
		set(min + a * (max - min))
	end
	f.InputBegan:Connect(function(input)
		if isPress(input) then
			dragging = input
			scroll.ScrollingEnabled = false
			tween(ks, 0.3, {Scale = 1.35}, Enum.EasingStyle.Back)
			update(input.Position.X)
		end
	end)
	bind(UserInputService.InputChanged, function(input)
		if dragging and isMove(input, dragging) then
			update(input.Position.X)
		end
	end)
	bind(UserInputService.InputEnded, function(input)
		if dragging and isEnd(input, dragging) then
			dragging = nil
			scroll.ScrollingEnabled = true
			tween(ks, 0.3, {Scale = 1})
		end
	end)
	set(default, true)
	Config.controls[title] = {get = function() return value end, set = set}
	return set
end

local function inputRow(parent, title, placeholder, cb)
	local f = cardBase(parent, 84)
	label(f, title, 15, C.Text, Enum.Font.GothamBold, UDim2.fromOffset(20, 12), UDim2.new(1, -40, 0, 20))
	local field = new("Frame", {
		Parent = f,
		Position = UDim2.fromOffset(20, 40),
		Size = UDim2.new(1, -40, 0, 30),
		BackgroundColor3 = Color3.fromRGB(14, 13, 22),
		BorderSizePixel = 0,
	})
	corner(field, 8)
	local st = stroke(field, C.Stroke, 1)
	local tb = new("TextBox", {
		Parent = field,
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -20, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = placeholder,
		PlaceholderColor3 = Color3.fromRGB(110, 105, 135),
		TextColor3 = C.Text,
		TextSize = 13,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
	})
	tb.Focused:Connect(function()
		tween(st, 0.25, {Color = C.Accent2})
	end)
	tb.FocusLost:Connect(function()
		tween(st, 0.25, {Color = C.Stroke})
		if cb then
			task.spawn(cb, tb.Text)
		end
	end)
	Config.controls[title] = {get = function() return tb.Text end, set = function(v)
		tb.Text = v
		if cb then task.spawn(cb, v) end
	end}
	return tb
end

local function statRow(parent, names)
	local row = new("Frame", {
		Parent = parent,
		Size = UDim2.new(1, 0, 0, 70),
		BackgroundTransparency = 1,
		LayoutOrder = nextOrder(),
	})
	new("UIListLayout", {
		Parent = row,
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 10),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
	local n, out = #names, {}
	for i, name in ipairs(names) do
		local c = new("Frame", {
			Parent = row,
			Size = UDim2.new(1 / n, -10 * (n - 1) / n, 1, 0),
			BackgroundColor3 = C.Card,
			BorderSizePixel = 0,
			LayoutOrder = i,
		})
		corner(c, 10)
		local st = stroke(c, C.Stroke, 1)
		c.MouseEnter:Connect(function()
			tween(st, 0.25, {Color = C.StrokeHi})
		end)
		c.MouseLeave:Connect(function()
			tween(st, 0.25, {Color = C.Stroke})
		end)
		label(c, name, 12, C.Sub, Enum.Font.GothamMedium, UDim2.fromOffset(14, 12), UDim2.new(1, -28, 0, 16))
		out[name] = label(c, "...", 20, C.Text, Enum.Font.GothamBold, UDim2.fromOffset(14, 32), UDim2.new(1, -28, 0, 24))
	end
	return out
end

local liveOrder
---------------------------------------------------------------------------
-- NOIR HUB | ระบบฟังก์ชัน
---------------------------------------------------------------------------
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")

local alive = true

local S = {
	autoEquip = false, autoCast = false, autoShake = false, autoReel = false,
	snapReel = true, perfect = true, castPower = 100, castDelay = 1,
	stuckReset = true, stuckTime = 60, freeze = false,
	autoSell = false, sellMinutes = 10,
	walkOn = false, walkSpeed = 40, jumpOn = false, jumpPower = 90,
	infJump = false, noclip = false, fly = false, flySpeed = 80, waterWalk = false,
	espPlayers = false, espNpc = false, espZones = false, fullbright = false, noFog = false,
	antiAfk = true, tpPlatform = true,
	hookUrl = "", hookCatch = false, hookStats = false, hookMinutes = 10,
	fpsBoost = false,
	instantReel = false, instantDelay = 1, legitCast = false, quickRecast = false,
	shakeMs = 50, shakeClick = false, lockSpot = false, autoZone = false, zoneName = "",
	stopAt = 0, sellAt = 0, stopBase = 0, safeTp = true, oxygen = false, autoTotem = false, totemName = "", totemMinutes = 15, autoClaim = false, mode = "",
}

local catches = 0

local function getChar() return LP.Character end
local function getHum()
	local c = getChar()
	return c and c:FindFirstChildOfClass("Humanoid")
end
local function getRoot()
	local c = getChar()
	return c and c:FindFirstChild("HumanoidRootPart")
end

---------------------------------------------------------------- เบ็ด
local function isRod(tool)
	return tool:IsA("Tool") and tool:FindFirstChild("values") ~= nil and tool:FindFirstChild("events") ~= nil
		and (tool.values:FindFirstChild("casted") ~= nil)
end

local function equippedRod()
	local c = getChar()
	if not c then return nil end
	for _, t in ipairs(c:GetChildren()) do
		if isRod(t) then return t end
	end
end

local function playerStat(name)
	local ok, v = pcall(function()
		return workspace.PlayerStats[LP.Name].T[LP.Name].Stats[name].Value
	end)
	return ok and v or nil
end

local function equipRod()
	if equippedRod() then return true end
	local hum, bp = getHum(), LP:FindFirstChildOfClass("Backpack")
	if not hum or not bp then return false end
	local wanted, pick = playerStat("rod"), nil
	for _, t in ipairs(bp:GetChildren()) do
		if isRod(t) then
			pick = pick or t
			if t.Name == wanted then pick = t break end
		end
	end
	if pick then
		hum:EquipTool(pick)
		return true
	end
	return false
end

local rodState
pcall(function()
	rodState = require(ReplicatedStorage.shared.modules.fishing.BiteTypes).RodState
end)

local remoteCache = {}
local function netRemote(kind, name)
	local key = kind .. "/" .. name
	if remoteCache[key] and remoteCache[key].Parent then return remoteCache[key] end
	local r
	pcall(function()
		r = ReplicatedStorage.packages.Net:FindFirstChild(key)
	end)
	if not r then
		pcall(function()
			local Net = require(ReplicatedStorage.packages.Net)
			if kind == "RF" then
				r = Net:RemoteFunction(name, -1)
			else
				r = Net:RemoteEvent(name, -1)
			end
		end)
	end
	remoteCache[key] = r
	return r
end

local function reelGui()
	local pg = LP:FindFirstChild("PlayerGui")
	local g = pg and pg:FindFirstChild("reel")
	if g and g.Enabled then return g end
end

local function shakeGui()
	local pg = LP:FindFirstChild("PlayerGui")
	local g = pg and pg:FindFirstChild("shakeui")
	if g and g.Enabled then return g end
end

local function isFishing(rod)
	local casted = rod.values:FindFirstChild("casted")
	return (casted and casted.Value == true) or rod:FindFirstChild("bobber") ~= nil
end

local function resetRod()
	local r = netRemote("RE", "FishingRod/Reset")
	if r then r:FireServer() return true end
	return false
end

local casting, lastCast, lastActivity, castWarned = false, 0, tick(), false
local reelModule, reelTried

local function castOnce()
	local rod, hum = equippedRod(), getHum()
	if casting or not rod or not hum or hum.Health <= 0 then return end
	if hum:GetState() == Enum.HumanoidStateType.Swimming then return end
	if LP:GetAttribute("BlockCast") or LP:GetAttribute("RodEquipInProgress") or rod:GetAttribute("BlockCast") then return end
	if isFishing(rod) or reelGui() or shakeGui() or (reelModule and reelModule.ActiveReel) then return end
	local state = rod.values:FindFirstChild("state")
	if state and rodState and rodState.Casting and state.Value >= rodState.Casting then return end

	local rf = netRemote("RF", "FishingRod/Cast")
	if not rf then
		if not castWarned then
			castWarned = true
			notify("หา Remote FishingRod/Cast ไม่เจอ")
		end
		return
	end

	casting = true
	lastCast, lastActivity = tick(), tick()
	task.spawn(function()
		local ok, res = pcall(function()
			return rf:InvokeServer(S.castPower, S.perfect)
		end)
		if not ok or not res then
			lastCast = tick() + 2
		end
		casting = false
	end)
end

------------------------------------------------------------ เขย่า / ม้วน
local VIM
pcall(function() VIM = game:GetService("VirtualInputManager") end)

local lastShake = 0
local function doShake()
	local g = shakeGui()
	local zone = g and g:FindFirstChild("safezone")
	local button = zone and zone:FindFirstChild("button")
	if not button then
		if GuiService.SelectedObject and GuiService.SelectedObject.Name == "button" then
			GuiService.SelectedObject = nil
		end
		return
	end
	lastActivity = tick()
	local gap = S.mode == "safe" and (Config.shakeWait or 0.35) or S.shakeMs / 1000
	if tick() - lastShake < gap then return end
	lastShake = tick()
	Config.shakeWait = math.random(25, 55) / 100
	if S.shakeClick and firesignal then
		pcall(firesignal, button.MouseButton1Click)
		return
	end
	local ok = pcall(function()
		button.Selectable = true
		GuiService.SelectedObject = button
		VIM:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
		VIM:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
	end)
	if not ok and firesignal then
		pcall(firesignal, button.MouseButton1Click)
	end
end

local holding, lastBarX = false, nil
local fishHistX, reactQueue = nil, {}
local function setHold(down)
	if holding == down or not VIM then return end
	holding = down
	local vp = Camera.ViewportSize
	pcall(function()
		VIM:SendMouseButtonEvent(vp.X * 0.88, vp.Y * 0.25, 0, down, game, 0)
	end)
end

local wasReeling, legitHolding = false, false

-- ดึง object มินิเกมของเกมเอง: ReelController.ActiveReel (เห็นใน rodClient)
local gcList, lastGc = {}, 0
local reelEngine = "รอปลา"

local function gcReel()
	if not getgc or not reelGui() then
		table.clear(gcList)
		return nil
	end
	if #gcList == 0 and tick() - lastGc > 0.5 then
		lastGc = tick()
		for _, v in ipairs(getgc(true)) do
			if type(v) == "table" and rawget(v, "fishPosition") ~= nil and rawget(v, "barPosition") ~= nil then
				table.insert(gcList, {reel = v, first = v.fishPosition})
			end
		end
	end
	if #gcList == 1 then return gcList[1].reel end
	for _, c in ipairs(gcList) do
		if c.reel.fishPosition ~= c.first then return c.reel end
	end
end

local function getReel()
	if not reelTried then
		reelTried = true
		pcall(function()
			reelModule = require(ReplicatedStorage.client.legacyControllers.ReelController)
		end)
	end
	if type(reelModule) == "table" and type(reelModule.ActiveReel) == "table" then
		return reelModule.ActiveReel, "Controller"
	end
	local r = gcReel()
	if r then return r, "Memory" end
end

local function lockReel(r)
	pcall(function()
		local target = r.fishPosition
		if target == nil then return end
		r.barPosition = target
		r.onbar = true
		for k, v in pairs(r) do
			if type(k) == "string" then
				local key = k:lower()
				if type(v) == "number" and key:find("bar") and key:find("vel") then
					r[k] = 0
				elseif type(v) == "boolean" and (key == "perfect" or key == "isperfect") then
					r[k] = true
				end
			end
		end
	end)
end

local reelSeen = setmetatable({}, {__mode = "k"})
local reelEnded = setmetatable({}, {__mode = "k"})
local reelInfo = "ยังไม่เคยเจอ reel object"

local function describeReel(r)
	local out = {}
	pcall(function()
		for k, v in pairs(r) do
			table.insert(out, tostring(k) .. " : " .. type(v) .. " = " .. tostring(v))
		end
		local meta = getmetatable(r)
		local index = meta and rawget(meta, "__index")
		if type(index) == "table" then
			for k, v in pairs(index) do
				table.insert(out, "method " .. tostring(k) .. " : " .. type(v))
			end
		end
	end)
	table.sort(out)
	return table.concat(out, "\n")
end

local function reelObjectStep()
	if not (S.autoReel or S.instantReel) then return false end
	if S.mode == "safe" and not S.instantReel then return false end
	local r, engine = getReel()
	if not r then return false end
	wasReeling, lastActivity, reelEngine = true, tick(), engine
	if not reelSeen[r] then
		reelSeen[r] = tick()
		reelInfo = describeReel(r)
	end
	if reelEnded[r] then return true end
	lockReel(r)
	if S.instantReel and r.ready ~= false and tick() - reelSeen[r] >= S.instantDelay then
		reelEnded[r] = true
		local ok, err = pcall(function() r:EndMinigame(true) end)
		if not ok then
			reelEnded[r] = nil
			S.instantReel = false
			Config.controls["Instant Reel"].set(false, true)
			notify("Instant Reel ใช้ไม่ได้กับเกมเวอร์ชันนี้")
			Config.lastErr = "EndMinigame: " .. tostring(err)
			warn("[NOIR HUB] EndMinigame", err)
		end
	end
	return true
end
local function doReel(dt)
	if reelObjectStep() then
		if not legitHolding then setHold(false) end
		return
	end
	local g = S.autoReel and reelGui()
	local bar = g and g:FindFirstChild("bar")
	local fish = bar and bar:FindFirstChild("fish")
	local pbar = bar and bar:FindFirstChild("playerbar")
	if not fish or not pbar then
		if not legitHolding then setHold(false) end
		lastBarX, fishHistX, reactQueue = nil, nil, {}
		return
	end
	wasReeling, lastActivity, reelEngine = true, tick(), "GUI สำรอง"
	-- กดค้าง/ปล่อยตามตำแหน่งปลา (ใช้ได้แม้เกมเขียนทับตำแหน่งแถบ)
	local barX = pbar.AbsolutePosition.X + pbar.AbsoluteSize.X / 2
	local fishX = fish.AbsolutePosition.X + fish.AbsoluteSize.X / 2
	local vel = (lastBarX and dt > 0) and (barX - lastBarX) / dt or 0
	lastBarX = barX
	if S.mode == "safe" then
		-- ตามตำแหน่งปลาแบบต่อเนื่องทุกเฟรม (ไม่ข้ามเฟรมแบบเดิม) แล้วค่อยหน่วงคำสั่งออก
		-- ให้เหมือนเวลาปฏิกิริยาคนจริง แทนที่จะข้ามการอ่านตำแหน่งไปเฉย ๆ
		local now = tick()
		local fishVel = (fishHistX and dt > 0) and (fishX - fishHistX) / dt or 0
		fishHistX = fishX
		local lead = fishX + fishVel * 0.05 -- ทำนายล่วงหน้าสั้น ๆ ชดเชยดีเลย์ของคำสั่ง
		table.insert(reactQueue, {t = now, want = lead - barX > 0})
		if now >= (Config.nextJitter or 0) then
			Config.reactDelay = math.random(70, 130) / 1000
			Config.nextJitter = now + math.random(2, 5)
		end
		local delay = Config.reactDelay or 0.1
		while #reactQueue > 0 and now - reactQueue[1].t >= delay do
			setHold(table.remove(reactQueue, 1).want)
		end
	else
		setHold(fishX - (barX + vel * 0.12) > 0)
	end
	if S.snapReel then
		pbar.Position = UDim2.new(fish.Position.X.Scale, fish.Position.X.Offset, pbar.Position.Y.Scale, pbar.Position.Y.Offset)
	end
end

------------------------------------------------------------ เหวี่ยงแบบกดค้าง
local function legitCast()
	local rod, root = equippedRod(), getRoot()
	if casting or not rod or not root or isFishing(rod) or reelGui() or shakeGui() then return end
	casting, legitHolding = true, true
	lastCast, lastActivity = tick(), tick()
	task.spawn(function()
		pcall(function()
			setHold(true)
			local start = tick()
			local goal = math.min(S.castPower / 100, 0.95)
			if S.mode == "safe" then goal = math.random(75, 93) / 100 end
			while alive and tick() - start < 6 do
				task.wait()
				if root:FindFirstChild("thunderpower") and tick() - start > 0.4 then break end
				local gauge = root:FindFirstChild("power")
				local powerbar = gauge and gauge:FindFirstChild("powerbar")
				local bar = powerbar and powerbar:FindFirstChild("bar")
				if bar and tick() - start > 0.15 and bar.Size.Y.Scale >= goal then break end
			end
		end)
		setHold(false)
		legitHolding, casting = false, false
		lastCast = tick()
	end)
end

------------------------------------------------------------ เทเลพอร์ต
local spotCF
local platform, savedCF

local function removePlatform()
	if platform then platform:Destroy() platform = nil end
end

-- Safe Teleport: เลือดลดหรือร่วงหลังวาร์ป ดึงกลับจุดก่อนวาร์ป
function Config.guard(back, pad, dest)
	Config.tpToken = (Config.tpToken or 0) + 1
	local token, hum = Config.tpToken, getHum()
	if not S.safeTp or not hum then return end
	local best = hum.Health
	task.spawn(function()
		while alive and S.safeTp and token == Config.tpToken do
			task.wait(0.1)
			local root = getRoot()
			if not root or getHum() ~= hum or hum.Health <= 0 then return end
			best = math.max(best, hum.Health)
			local hurt = best - hum.Health >= hum.MaxHealth * 0.2
			if (root.Position - dest).Magnitude > 150 then
				if root.AssemblyLinearVelocity.Y > -60 then return end
				hurt = true -- ร่วงลงเหว
			end
			if hurt then
				removePlatform()
				root.AssemblyLinearVelocity = Vector3.new()
				root.CFrame = back
				if pad then
					platform = new("Part", {
						Parent = workspace, Name = "NoirPlatform", Anchored = true,
						Size = Vector3.new(14, 1, 14), Transparency = 0.6,
						Color = Color3.fromRGB(130, 100, 235), CFrame = pad,
					})
				end
				if S.lockSpot then spotCF = back end
				notify("จุดนั้นอันตราย ดึงกลับให้แล้ว")
				return
			end
		end
	end)
end

local function teleport(pos, name, noPlatform)
	local root = getRoot()
	if not root then notify("ยังไม่มีตัวละคร") return end
	local back, pad = root.CFrame, platform and platform.CFrame
	Config.tpToken = (Config.tpToken or 0) + 1 -- หยุดตัวเฝ้าของรอบก่อน
	removePlatform()
	task.spawn(function()
		pcall(function() LP:RequestStreamAroundAsync(pos, 5) end)
		root = getRoot()
		if not root then return end
		root.AssemblyLinearVelocity = Vector3.new()
		root.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0))
		if S.lockSpot then spotCF = root.CFrame end
		if S.tpPlatform and not noPlatform then
			platform = new("Part", {
				Parent = workspace, Name = "NoirPlatform", Anchored = true,
				Size = Vector3.new(14, 1, 14), Transparency = 0.6,
				Color = Color3.fromRGB(130, 100, 235),
				CFrame = CFrame.new(pos + Vector3.new(0, 1, 0)),
			})
		end
		notify("ย้ายไป " .. (name or "ตำแหน่ง") .. " แล้ว")
		Config.guard(back, pad, pos)
	end)
end

------------------------------------------------------------ ร้านค้า
local function fireGui(btn)
	if not btn then return false end
	if getconnections then
		for _, sig in ipairs({btn.MouseButton1Click, btn.Activated}) do
			local list = getconnections(sig)
			if #list > 0 then
				for _, c in ipairs(list) do
					if c.Fire then c:Fire() elseif c.Function then task.spawn(c.Function) end
				end
				return true
			end
		end
	end
	if firesignal then
		firesignal(btn.MouseButton1Click)
		return true
	end
	return false
end

local function inventory()
	local pg = LP:FindFirstChild("PlayerGui")
	local bp = pg and pg:FindFirstChild("backpack")
	return bp and bp:FindFirstChild("inventory")
end

local function sellAll()
	local inv = inventory()
	local top = inv and inv:FindFirstChild("TopButtons")
	local sell = top and top:FindFirstChild("Sell")
	if not sell then notify("หาปุ่ม Sell All ของเกมไม่เจอ") return end
	if not fireGui(sell) then notify("ตัวรันไม่รองรับ firesignal/getconnections") return end
	task.spawn(function()
		local conf = inv:FindFirstChild("Confirmation")
		local t = tick()
		while conf and not conf.Visible and tick() - t < 2 do task.wait(0.05) end
		if conf and conf.Visible then
			task.wait(0.15)
			fireGui(conf:FindFirstChild("Confirm"))
			notify("กดยืนยันขายแล้ว")
		else
			notify("เกมไม่เปิดหน้ายืนยัน (อาจต้องมี Gamepass)")
		end
	end)
end

local function appraise()
	local inv = inventory()
	local top = inv and inv:FindFirstChild("TopButtons")
	if not fireGui(top and top:FindFirstChild("Appraise")) then
		notify("กดปุ่ม Appraise ไม่ได้")
	else
		notify("กดปุ่ม Appraise ของเกมแล้ว")
	end
end

local function firePromptNear(pos, radius)
	if not fireproximityprompt then notify("ตัวรันไม่รองรับ fireproximityprompt") return end
	task.delay(0.8, function()
		local folder = workspace:FindFirstChild("world")
		folder = folder and folder:FindFirstChild("interactables")
		if not folder then return end
		local best, dist = nil, radius
		for _, d in ipairs(folder:GetDescendants()) do
			if d:IsA("ProximityPrompt") and d.Parent then
				local p = d.Parent
				local at = p:IsA("BasePart") and p.Position or (p:IsA("Model") and p:GetPivot().Position)
				if at and (at - pos).Magnitude < dist then
					best, dist = d, (at - pos).Magnitude
				end
			end
		end
		if best then fireproximityprompt(best) else notify("ไม่เจอปุ่มกดของร้านนี้ ลองกดเอง") end
	end)
end

------------------------------------------------------------ เดิน / บิน / น้ำ
local waterPad
local flyBV, flyBG
local noclipParts = {}
local defaultSpeed, defaultJump

local function stopFly()
	if flyBV then flyBV:Destroy() flyBV = nil end
	if flyBG then flyBG:Destroy() flyBG = nil end
	local hum = getHum()
	if hum then hum.PlatformStand = false end
end

local function flyStep()
	local root, hum = getRoot(), getHum()
	if not root or not hum then return end
	if not flyBV or flyBV.Parent ~= root then
		stopFly()
		flyBV = new("BodyVelocity", {Parent = root, MaxForce = Vector3.new(1e9, 1e9, 1e9), Velocity = Vector3.new()})
		flyBG = new("BodyGyro", {Parent = root, MaxTorque = Vector3.new(1e9, 1e9, 1e9), P = 3e4, CFrame = root.CFrame})
	end
	hum.PlatformStand = true
	local cf = Camera.CFrame
	local dir = Vector3.new()
	local md = hum.MoveDirection
	if md.Magnitude > 0 then
		local flat = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
		if flat.Magnitude > 0 then
			flat = flat.Unit
			dir = cf.LookVector * md:Dot(flat) + cf.RightVector * md:Dot(Vector3.new(-flat.Z, 0, flat.X))
		end
	end
	if not UserInputService:GetFocusedTextBox() then
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end
	end
	flyBV.Velocity = dir.Magnitude > 0 and dir.Unit * S.flySpeed or Vector3.new()
	flyBG.CFrame = cf
end

local function waterSurface(pos)
	local best
	for _, w in ipairs(CollectionService:GetTagged("PartWater")) do
		if w:IsA("BasePart") then
			local lp = w.CFrame:PointToObjectSpace(pos)
			if math.abs(lp.X) <= w.Size.X / 2 and math.abs(lp.Z) <= w.Size.Z / 2 then
				local top = w.Position.Y + w.Size.Y / 2
				if pos.Y > top - 2 and (not best or top > best) then best = top end
			end
		end
	end
	if not best then
		local rp = RaycastParams.new()
		rp.FilterType = Enum.RaycastFilterType.Include
		rp.FilterDescendantsInstances = {workspace.Terrain}
		rp.IgnoreWater = false
		local hit = workspace:Raycast(pos + Vector3.new(0, 2, 0), Vector3.new(0, -60, 0), rp)
		if hit and hit.Material == Enum.Material.Water then best = hit.Position.Y end
	end
	return best
end

local function waterStep()
	local root = getRoot()
	local top = root and waterSurface(root.Position)
	if not top then
		if waterPad then waterPad:Destroy() waterPad = nil end
		return
	end
	if not waterPad then
		waterPad = new("Part", {Parent = workspace, Name = "NoirWaterPad", Anchored = true, Transparency = 1, Size = Vector3.new(16, 1, 16)})
	end
	waterPad.CFrame = CFrame.new(root.Position.X, top - 0.4, root.Position.Z)
end

local function setNoclip(on)
	S.noclip = on
	if not on then
		for part in pairs(noclipParts) do
			if part.Parent then part.CanCollide = true end
		end
		table.clear(noclipParts)
	end
end

------------------------------------------------------------ ESP
local espFolder = new("Folder", {Parent = gui.Parent, Name = "NoirESP"})
local espItems = {players = {}, npc = {}, zones = {}}

local function dropEsp(kind, key)
	local e = espItems[kind][key]
	if not e then return end
	for _, o in ipairs(e.objs) do o:Destroy() end
	espItems[kind][key] = nil
end

local function clearEsp(kind)
	for key in pairs(espItems[kind]) do dropEsp(kind, key) end
end

-- สร้างครั้งเดียว รอบต่อไปแค่เปลี่ยนข้อความ
local function upsertEsp(kind, key, text, color, make)
	local e = espItems[kind][key]
	if e then
		for _, o in ipairs(e.objs) do
			if not o.Parent then
				dropEsp(kind, key)
				e = nil
				break
			end
		end
	end
	if not e then
		local adornee, objs = make()
		local b = new("BillboardGui", {
			Parent = espFolder, Adornee = adornee, AlwaysOnTop = true,
			Size = UDim2.fromOffset(220, 30), MaxDistance = 1e6,
		})
		local l = new("TextLabel", {
			Parent = b, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
			Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = color,
			TextStrokeTransparency = 0.2, Text = text,
		})
		table.insert(objs, b)
		e = {label = l, objs = objs}
		espItems[kind][key] = e
	end
	e.label.Text = text
end

local function refreshEsp()
	local root = getRoot()
	local function dist(p)
		return root and math.floor((p - root.Position).Magnitude) or 0
	end
	local seen = {players = {}, npc = {}, zones = {}}
	if S.espPlayers then
		for _, plr in ipairs(Players:GetPlayers()) do
			local c = plr ~= LP and plr.Character
			local hrp = c and c:FindFirstChild("HumanoidRootPart")
			if hrp then
				seen.players[hrp] = true
				upsertEsp("players", hrp, plr.DisplayName .. " [" .. dist(hrp.Position) .. "]", C.Accent, function()
					local h = new("Highlight", {Parent = c, Adornee = c, FillTransparency = 0.7, FillColor = C.Accent2, OutlineColor = C.Accent})
					return hrp, {h}
				end)
			end
		end
	end
	if S.espNpc then
		for _, n in ipairs(NPCS) do
			local p = Vector3.new(n[2], n[3], n[4])
			seen.npc[n[1]] = true
			upsertEsp("npc", n[1], n[1] .. " [" .. dist(p) .. "]", Color3.fromRGB(255, 210, 120), function()
				local a = new("Attachment", {Parent = workspace.Terrain, Position = p + Vector3.new(0, 3, 0)})
				return a, {a}
			end)
		end
	end
	if S.espZones then
		local z = workspace:FindFirstChild("zones")
		z = z and z:FindFirstChild("fishing")
		for _, part in ipairs(z and z:GetChildren() or {}) do
			if part:IsA("BasePart") then
				seen.zones[part] = true
				upsertEsp("zones", part, part.Name .. " [" .. dist(part.Position) .. "]", Color3.fromRGB(120, 230, 255), function()
					return part, {}
				end)
			end
		end
	end
	for kind, list in pairs(espItems) do
		for key in pairs(list) do
			if not seen[kind][key] then dropEsp(kind, key) end
		end
	end
end

------------------------------------------------------------ แสง / FPS
local lightBackup, fogBackup = {}, {}
local function setFullbright(on)
	S.fullbright = on
	if on then
		for _, k in ipairs({"Ambient", "OutdoorAmbient", "Brightness", "ClockTime"}) do lightBackup[k] = Lighting[k] end
	else
		for k, v in pairs(lightBackup) do Lighting[k] = v end
		table.clear(lightBackup)
	end
end

local function setNoFog(on)
	S.noFog = on
	if not on then
		for inst, v in pairs(fogBackup) do
			if inst.Parent then inst[v[1]] = v[2] end
		end
		table.clear(fogBackup)
	end
end

local function lightingStep()
	if S.fullbright then
		Lighting.Ambient = Color3.fromRGB(190, 190, 190)
		Lighting.OutdoorAmbient = Color3.fromRGB(190, 190, 190)
		Lighting.Brightness = 2
		Lighting.ClockTime = 14
	end
	if S.noFog then
		if not fogBackup[Lighting] then fogBackup[Lighting] = {"FogEnd", Lighting.FogEnd} end
		Lighting.FogEnd = 1e9
		for _, a in ipairs(Lighting:GetChildren()) do
			if a:IsA("Atmosphere") and a.Density > 0 then
				fogBackup[a] = fogBackup[a] or {"Density", a.Density}
				a.Density = 0
			end
		end
	end
end

local effectsBackup = {}
local function setFpsBoost(on)
	S.fpsBoost = on
	if on then
		for i, d in ipairs(workspace:GetDescendants()) do
			if (d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam")) and d.Enabled then
				d.Enabled = false
				effectsBackup[d] = true
			end
			if i % 4000 == 0 then task.wait() end
		end
	else
		for d in pairs(effectsBackup) do
			if d.Parent then d.Enabled = true end
		end
		table.clear(effectsBackup)
	end
end

------------------------------------------------------------ Webhook
local httpRequest = (syn and syn.request) or http_request or request

local function sendHook(title, desc)
	if S.hookUrl == "" then notify("ใส่ Webhook URL ก่อน") return end
	if not httpRequest then notify("ตัวรันไม่รองรับ request()") return end
	task.spawn(function()
		local ok, res = pcall(httpRequest, {
			Url = S.hookUrl,
			Method = "POST",
			Headers = {["Content-Type"] = "application/json"},
			Body = HttpService:JSONEncode({username = "NOIR HUB", embeds = {{title = title, description = desc, color = 0x8264EB}}}),
		})
		local code = ok and res and (res.StatusCode or res.status_code)
		if not code or code >= 300 then notify("Webhook ส่งไม่สำเร็จ " .. tostring(code or "")) end
	end)
end

local function statsText()
	return ("Coins: %s\nLevel: %s\nRod: %s\nBait: %s\nม้วนสายรอบนี้: %d"):format(
		tostring(playerStat("coins") or "?"), tostring(playerStat("level") or "?"),
		tostring(playerStat("rod") or "?"), tostring(playerStat("bait") or "?"), catches)
end

local seenTools = setmetatable({}, {__mode = "k"})
local function watchBackpack(bp)
	for _, t in ipairs(bp:GetChildren()) do seenTools[t] = true end
	bind(bp.ChildAdded, function(t)
		if seenTools[t] then return end
		seenTools[t] = true
		if S.hookCatch and t:IsA("Tool") and not isRod(t) then
			sendHook("ได้ของใหม่", "**" .. t.Name .. "**\n" .. statsText())
		end
	end)
end
do
	local bp = LP:FindFirstChildOfClass("Backpack")
	if bp then watchBackpack(bp) end
	bind(LP.ChildAdded, function(c)
		if c:IsA("Backpack") then task.defer(watchBackpack, c) end
	end)
	bind(LP.CharacterAdded, function(c)
		for _, t in ipairs(c:GetChildren()) do seenTools[t] = true end
		bind(c.ChildAdded, function(t) if t:IsA("Tool") then seenTools[t] = true end end)
	end)
	if LP.Character then
		for _, t in ipairs(LP.Character:GetChildren()) do seenTools[t] = true end
		bind(LP.Character.ChildAdded, function(t) if t:IsA("Tool") then seenTools[t] = true end end)
	end
end

------------------------------------------------------------ Debug ละเอียด
function Config.deepProbe(out)
	local function add(t) table.insert(out, t) end
	local function safe(f, ...)
		local ok, v = pcall(f, ...)
		return ok and v or ("ERR " .. tostring(v))
	end
	local function val(v)
		if typeof(v) == "Instance" then return v:GetFullName() end
		return tostring(v)
	end

	add("=== ENV ===")
	add("script_version 1.0.2 | time " .. os.date("!%Y-%m-%d %H:%M:%S UTC"))
	add("PlaceId " .. game.PlaceId .. " | PlaceVersion " .. tostring(game.PlaceVersion) .. " | JobId " .. tostring(game.JobId))
	add("executor " .. tostring(identifyexecutor and safe(identifyexecutor) or "unknown"))
	local caps = {"writefile", "readfile", "isfile", "setclipboard", "toclipboard", "firesignal", "getconnections",
		"hookmetamethod", "getgc", "fireclickdetector", "firetouchinterest", "mouse1click", "queue_on_teleport", "request", "http_request"}
	local have = {}
	for _, n in ipairs(caps) do
		local okf, f = pcall(function() return (getgenv and getgenv() or getfenv())[n] end)
		f = okf and f
		table.insert(have, n .. "=" .. (f and "yes" or "no"))
	end
	add("caps " .. table.concat(have, " "))
	add("VirtualInputManager " .. tostring(pcall(function() return game:GetService("VirtualInputManager") end)))

	add("=== SCRIPT STATE ===")
	add("alive " .. tostring(alive) .. " | mode " .. tostring(S.mode) .. " | catches " .. catches)
	add("reelEngine " .. tostring(reelEngine) .. " | holding " .. tostring(holding) .. " | casting " .. tostring(casting) .. " | legitHolding " .. tostring(legitHolding))
	add("renderstep heartbeat age " .. (Config.hb and string.format("%.2fs", tick() - Config.hb) or "never") .. " | last dt " .. tostring(Config.lastDt))
	add("last error: " .. tostring(Config.lastErr or "none"))
	add("teleportBuilt " .. tostring(Config.teleportBuilt) .. " | tpToken " .. tostring(Config.tpToken))

	add("=== SETTINGS (S) ===")
	local keys = {}
	for k in pairs(S) do table.insert(keys, k) end
	table.sort(keys)
	for _, k in ipairs(keys) do
		local v = S[k]
		if (tostring(k):lower():find("url") or tostring(k):lower():find("hook")) and type(v) == "string" then
			v = (v == "" or v == false) and "(empty)" or "(set, hidden)"
		end
		add("S." .. k .. " = " .. tostring(v))
	end
	add("=== UI CONTROLS ===")
	local ckeys = {}
	for k in pairs(Config.controls) do table.insert(ckeys, k) end
	table.sort(ckeys)
	for _, k in ipairs(ckeys) do
		local ok, v = pcall(Config.controls[k].get)
		add("ctrl " .. k .. " = " .. (ok and tostring(v) or "ERR"))
	end

	add("=== PERFORMANCE ===")
	add("ping " .. tostring(safe(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValueString() end)))
	add("memory MB " .. tostring(safe(function() return math.floor(Stats:GetTotalMemoryUsageMb()) end)))
	add("physicsFPS " .. tostring(safe(function() return math.floor(workspace:GetRealPhysicsFPS()) end)))
	add("instances in PlayerGui " .. tostring(safe(function() return #LP.PlayerGui:GetDescendants() end)))

	add("=== CHARACTER ===")
	local c, hum, root = getChar(), getHum(), getRoot()
	if not c then
		add("no character")
	else
		if hum then
			add(string.format("humanoid hp %.0f/%.0f state %s walk %s jump %s sit %s platformStand %s",
				hum.Health, hum.MaxHealth, tostring(hum:GetState()), tostring(hum.WalkSpeed),
				tostring(hum.JumpPower), tostring(hum.Sit), tostring(hum.PlatformStand)))
		end
		if root then
			local p, v = root.Position, root.AssemblyLinearVelocity
			add(string.format("root pos %.1f %.1f %.1f | vel %.1f %.1f %.1f | anchored %s", p.X, p.Y, p.Z, v.X, v.Y, v.Z, tostring(root.Anchored)))
		end
		local kids = {}
		for _, ch in ipairs(c:GetChildren()) do table.insert(kids, ch.ClassName .. ":" .. ch.Name) end
		add("char children: " .. table.concat(kids, ", "))
		for _, inst in ipairs({c, hum, LP}) do
			if inst then
				for k, v in pairs(inst:GetAttributes()) do add("ATTR " .. inst.ClassName .. "." .. k .. " = " .. val(v)) end
			end
		end
	end
	local rod = equippedRod()
	add("equipped rod " .. tostring(rod and rod.Name or "none") .. " | fishing " .. tostring(rod and isFishing(rod) or false))
	local bp = LP:FindFirstChildOfClass("Backpack")
	local tools = {}
	for _, t in ipairs(bp and bp:GetChildren() or {}) do table.insert(tools, t.Name) end
	add("backpack (" .. #tools .. "): " .. table.concat(tools, ", "))
	local ls = LP:FindFirstChild("leaderstats")
	for _, v in ipairs(ls and ls:GetChildren() or {}) do add("leaderstat " .. v.Name .. " = " .. val(v.Value)) end

	add("=== PLAYERGUI TOP LEVEL ===")
	for _, g in ipairs(LP.PlayerGui:GetChildren()) do
		local st = g:IsA("ScreenGui") and ("enabled=" .. tostring(g.Enabled)) or ""
		add(g.ClassName .. " " .. g.Name .. " " .. st .. " children=" .. #g:GetChildren())
	end
	add("reelGui " .. tostring(reelGui() ~= nil) .. " | shakeGui " .. tostring(shakeGui() ~= nil))

	add("=== WORLD ===")
	add("workspace children " .. #workspace:GetChildren())
	local z = workspace:FindFirstChild("zones")
	z = z and z:FindFirstChild("fishing")
	add("fishing zones " .. tostring(z and #z:GetChildren() or "none"))
	add("camera FOV " .. tostring(workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView))
	add("lighting shadows " .. tostring(Lighting.GlobalShadows) .. " | clock " .. tostring(Lighting.ClockTime))

	add("=== CONSOLE (ล่าสุด error/warning + NOIR) ===")
	local hist = safe(function() return game:GetService("LogService"):GetLogHistory() end)
	if type(hist) == "table" then
		local shown = 0
		for i = #hist, 1, -1 do
			local e = hist[i]
			if shown >= 60 then break end
			if e.messageType == Enum.MessageType.MessageError or e.messageType == Enum.MessageType.MessageWarning
				or tostring(e.message):find("NOIR") then
				shown += 1
				add("[" .. e.messageType.Name:gsub("Message", "") .. "] " .. tostring(e.message):sub(1, 300))
			end
		end
		if shown == 0 then add("(ไม่มี)") end
	else
		add(tostring(hist))
	end
end

------------------------------------------------------------ Debug
local function probeReport()
	local out = {"NOIR HUB PROBE " .. tostring(game.PlaceId)}
	local okDeep, errDeep = pcall(Config.deepProbe, out)
	if not okDeep then table.insert(out, "deepProbe FAILED: " .. tostring(errDeep)) end
	local function tree(inst, depth)
		if depth > 4 or #out > 600 then return end
		local extra = ""
		if inst:IsA("ValueBase") then extra = " = " .. tostring(inst.Value) end
		table.insert(out, string.rep("  ", depth) .. inst.ClassName .. " " .. inst.Name .. extra)
		for _, ch in ipairs(inst:GetChildren()) do tree(ch, depth + 1) end
	end
	local pg = LP:FindFirstChild("PlayerGui")
	for _, n in ipairs({"reel", "shakeui"}) do
		local g = pg and pg:FindFirstChild(n)
		if g then tree(g, 0) else table.insert(out, "no " .. n) end
	end
	local rod = equippedRod()
	if rod then tree(rod.values, 0) tree(rod.events, 0) end
	pcall(function()
		for _, r in ipairs(ReplicatedStorage.packages.Net:GetChildren()) do
			if r.Name:find("Fish") or r.Name:find("Reel") or r.Name:find("Sell") or r.Name:find("Appraise") then
				table.insert(out, "NET " .. r.ClassName .. " " .. r.Name)
			end
		end
	end)
	table.insert(out, "--- REEL OBJECT ---")
	table.insert(out, reelInfo)
	table.insert(out, "--- OXYGEN ---")
	local c, hum = getChar(), getHum()
	for _, inst in ipairs({c, hum, LP}) do
		if inst then
			for k, v in pairs(inst:GetAttributes()) do
				if tostring(k):lower():find("ox") or tostring(k):lower():find("air") or tostring(k):lower():find("breath") then
					table.insert(out, "ATTR " .. inst:GetFullName() .. "." .. k .. " = " .. tostring(v))
				end
			end
		end
	end
	local ls = LP:FindFirstChild("leaderstats")
	for _, v in ipairs(ls and ls:GetChildren() or {}) do
		if v.Name:lower():find("ox") or v.Name:lower():find("air") or v.Name:lower():find("breath") then
			table.insert(out, "LEADERSTAT " .. v.Name .. " = " .. tostring(v.Value))
		end
	end
	local gcount = 0
	for _, d in ipairs(pg and pg:GetDescendants() or {}) do
		if gcount < 60 then
			local n = d.Name:lower()
			if n:find("ox") or n:find("air") or n:find("breath") or n:find("lung") then
				gcount += 1
				table.insert(out, "GUI " .. d.ClassName .. " " .. d:GetFullName()
					.. (d:IsA("TextLabel") and (" = " .. d.Text) or "")
					.. (d:IsA("Frame") and (" vis=" .. tostring(d.Visible)) or ""))
			end
		end
	end
	table.insert(out, "--- TOTEM / QUEST ---")
	for _, d in ipairs(c and c:GetDescendants() or {}) do
		if d:IsA("LuaSourceContainer") then table.insert(out, "SCRIPT " .. d.Name) end
	end
	local bp = LP:FindFirstChildOfClass("Backpack")
	for _, t in ipairs(bp and bp:GetChildren() or {}) do
		if t.Name:lower():find("totem", 1, true) then table.insert(out, "TOTEM " .. t.Name) end
	end
	local count = 0
	for _, d in ipairs(pg and pg:GetDescendants() or {}) do
		if count < 150 and (d:IsA("GuiButton") or d:IsA("TextLabel")) and d:GetFullName():lower():find("quest", 1, true) then
			count += 1
			table.insert(out, "QUEST " .. d:GetFullName() .. (d:IsA("TextLabel") and (" = " .. d.Text) or ""))
		end
	end
	local text = table.concat(out, "\n")
	text = text:gsub((LP.Name:gsub("%p", "%%%0")), "<you>")
	if #text > 90000 then text = text:sub(1, 90000) .. "\n...ตัดท้าย (ยาวเกิน)" end
	if writefile then pcall(writefile, "noirhub_probe.txt", text) end
	if setclipboard then pcall(setclipboard, text) end
	notify(setclipboard and "คัดลอกข้อมูลแล้ว ส่งกลับมาได้เลย" or (writefile and "บันทึกเป็น noirhub_probe.txt แล้ว" or "ตัวรันคัดลอกไม่ได้"))
end

------------------------------------------------------------ ลูปหลัก
bind(RunService.RenderStepped, function(dt)
	Config.hb, Config.lastDt = tick(), dt
	doReel(dt)
	if S.autoShake then doShake() end
	if S.fly then flyStep() end
end)

bind(RunService.Stepped, function()
	reelObjectStep()
	if S.noclip and getChar() then
		for _, p in ipairs(getChar():GetDescendants()) do
			if p:IsA("BasePart") and p.CanCollide then
				noclipParts[p] = true
				p.CanCollide = false
			end
		end
	end
end)

local frozenRoot
bind(RunService.Heartbeat, function()
	reelObjectStep()
	local hum = getHum()
	if hum then
		if S.walkOn then hum.WalkSpeed = S.walkSpeed end
		if S.jumpOn then
			hum.UseJumpPower = true
			hum.JumpPower = S.jumpPower
			hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		end
	end
	if S.waterWalk then waterStep() end
	local root, rod = getRoot(), equippedRod()
	local want = S.freeze and rod ~= nil and isFishing(rod)
	if want and root and not frozenRoot then
		frozenRoot = root
		root.Anchored = true
	elseif not want and frozenRoot then
		if frozenRoot.Parent then frozenRoot.Anchored = false end
		frozenRoot = nil
	end
end)

bind(UserInputService.JumpRequest, function()
	local hum = getHum()
	if S.infJump and hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

bind(LP.Idled, function()
	if S.antiAfk then
		pcall(function()
			local vu = game:GetService("VirtualUser")
			vu:CaptureController()
			vu:ClickButton2(Vector2.new())
		end)
	end
end)

local sessionStart, soldAtCatch = tick(), 0
local basePerfect
local stopFishing -- กำหนดในหน้า Fishing
local visitedZones = setmetatable({}, {__mode = "k"})

local function zoneStep()
	local want = S.zoneName:lower()
	if not S.autoZone or want == "" or reelGui() then return end
	local z = workspace:FindFirstChild("zones")
	z = z and z:FindFirstChild("fishing")
	for _, part in ipairs(z and z:GetChildren() or {}) do
		if part:IsA("BasePart") and part.Name:lower():find(want, 1, true) then
			if not visitedZones[part] then
				visitedZones[part] = true
				local rod = equippedRod()
				if rod and isFishing(rod) then resetRod() end
				teleport(part.Position, part.Name)
			end
			return
		end
	end
end

task.spawn(function()
	local lastSell, lastHook, lastEsp = tick(), tick(), 0
	while alive do
		task.wait(0.25)
		local ok, err = pcall(function()
			-- นับรอบที่ม้วนเสร็จ
			if wasReeling and not reelGui() and not getReel() then
				wasReeling = false
				reelEngine = "รอปลา"
				catches += 1
				lastCast = S.quickRecast and 0 or tick()
				if S.stopAt > 0 and catches - S.stopBase >= S.stopAt and stopFishing then
					stopFishing()
					notify("ครบ " .. S.stopAt .. " รอบแล้ว หยุดฟาร์ม")
					if S.hookStats then sendHook("ฟาร์มครบแล้ว", statsText()) end
				end
				if S.sellAt > 0 and catches - soldAtCatch >= S.sellAt then
					soldAtCatch = catches
					sellAll()
				end
			end
			zoneStep()
			if S.lockSpot and spotCF then
				local r = getRoot()
				if r and (r.CFrame.Position - spotCF.Position).Magnitude > 6 then r.CFrame = spotCF end
			end
			if reelGui() or shakeGui() or getReel() then lastActivity = tick() end
			if Config.totemBusy then return end
			if S.autoEquip and (S.autoCast or S.autoReel or S.autoShake or S.instantReel) then equipRod() end
			local rod = equippedRod()
			if S.autoCast and rod then
				if isFishing(rod) then
					if S.stuckReset and tick() - lastActivity > S.stuckTime then
						lastActivity = tick()
						if resetRod() then notify("เบ็ดค้าง รีเซ็ตแล้ว") end
					end
				elseif tick() - lastCast > (S.quickRecast and 0.2 or (S.mode == "safe" and (Config.castWait or 3)) or S.castDelay) then
					Config.castWait = math.random(20, 50) / 10
					if S.legitCast then legitCast() else castOnce() end
				end
			end
			if S.autoSell and tick() - lastSell > S.sellMinutes * 60 and not reelGui() then
				lastSell = tick()
				sellAll()
			end
			if S.hookStats and tick() - lastHook > S.hookMinutes * 60 then
				lastHook = tick()
				sendHook("สรุปสถานะ", statsText())
			end
			if tick() - lastEsp > 1.5 and (S.espPlayers or S.espNpc or S.espZones) then
				lastEsp = tick()
				refreshEsp()
			end
			lightingStep()
		end)
		if not ok then Config.lastErr = "mainloop: " .. tostring(err) warn("[NOIR HUB]", err) end
	end
end)

local function cleanup()
	alive = false
	if Config.restoreOxygen then Config.restoreOxygen() end
	if Config.shadows ~= nil then Lighting.GlobalShadows = Config.shadows end
	if Config.fov then Camera.FieldOfView = Config.fov end
	for k, v in pairs(S) do
		if v == true then S[k] = false end
	end
	setHold(false)
	stopFly()
	setNoclip(false)
	setFullbright(false)
	setNoFog(false)
	setFpsBoost(false)
	removePlatform()
	if waterPad then waterPad:Destroy() waterPad = nil end
	if frozenRoot then frozenRoot.Anchored = false frozenRoot = nil end
	clearEsp("players") clearEsp("npc") clearEsp("zones")
	espFolder:Destroy()
	pcall(function() RunService:Set3dRenderingEnabled(true) end)
	local hum = getHum()
	if hum then
		if defaultSpeed then hum.WalkSpeed = defaultSpeed end
		if defaultJump then hum.JumpPower = defaultJump end
	end
end

---------------------------------------------------------------------------
-- หน้าต่าง ๆ
---------------------------------------------------------------------------
-- ส่วนหน้าเมนูแยกขอบเขตเอง เพราะ Luau จำกัด local ได้ 200 ตัวต่อฟังก์ชัน
;(function()
local tabs = {
	{"home", "Main"},
	{"fish", "Fishing"},
	{"bag", "Shop"},
	{"compass", "Teleport"},
	{"user", "Player"},
	{"eye", "Visuals"},
	{"plane", "Webhook"},
	{"gauge", "Performance"},
	{"gear", "Settings"},
}

local scrolls = {}
for i = 1, #tabs do
	scrolls[i] = makePage()
end

local function flag(key, name, after)
	return function(v)
		S[key] = v
		if after then after(v) end
		notify(name .. (v and " เปิด" or " ปิด"))
	end
end
local function value(key)
	return function(v) S[key] = v end
end

------------------------------------------------------------ Main
local mp = scrolls[1]
section(mp, "Dashboard")

local dash = new("Frame", {Parent = mp, Size = UDim2.new(1, 0, 0, 118), BackgroundTransparency = 1, LayoutOrder = nextOrder()})

local banner = new("CanvasGroup", {
	Parent = dash,
	Size = UDim2.new(0.5, -7, 1, 0),
	BackgroundColor3 = Color3.fromRGB(60, 40, 140),
	BorderSizePixel = 0,
})
corner(banner, 10)

local bannerBg = new("Frame", {Parent = banner, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0})
local bannerGrad = new("UIGradient", {
	Parent = bannerBg,
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 24, 100)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(112, 82, 222)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(46, 28, 112)),
	}),
	Rotation = 30,
})

local swirlHolder = new("Frame", {
	Parent = banner,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
})
local swirlScale = new("UIScale", {Parent = swirlHolder})

local swirlColors = {
	Color3.fromRGB(20, 12, 46),
	Color3.fromRGB(138, 108, 240),
	Color3.fromRGB(86, 58, 190),
	Color3.fromRGB(176, 156, 252),
	Color3.fromRGB(34, 22, 82),
	Color3.fromRGB(110, 80, 215),
}

local rnd = Random.new(42)
local swirls = {}
for i = 1, 20 do
	local x, y = rnd:NextNumber(-0.1, 1.1), rnd:NextNumber(-0.25, 1.25)
	local f = new("Frame", {
		Parent = swirlHolder,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(x, y),
		Size = UDim2.fromOffset(rnd:NextInteger(140, 360), rnd:NextInteger(28, 120)),
		Rotation = rnd:NextNumber(0, 180),
		BackgroundTransparency = 1,
	})
	corner(f, "full")
	stroke(f, swirlColors[i % #swirlColors + 1], rnd:NextInteger(5, 14), rnd:NextNumber(0, 0.35))
	table.insert(swirls, {
		f = f,
		base = f.Rotation,
		x = x,
		y = y,
		sp = rnd:NextNumber(0.25, 0.6) * (i % 2 == 0 and 1 or -1),
		ph = rnd:NextNumber(0, math.pi * 2),
	})
end

local shade = new("Frame", {
	Parent = banner,
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BorderSizePixel = 0,
	ZIndex = 2,
})
new("UIGradient", {Parent = shade, Transparency = ns(0, 0.35, 0.55, 0.85, 1, 1)})

label(banner, "NOIR HUB", 22, Color3.fromRGB(242, 238, 255), Enum.Font.GothamBold, UDim2.fromOffset(16, 14), UDim2.new(1, -32, 0, 26), {ZIndex = 3})
label(banner, "Fisch Edition · by NOIR", 14, Color3.fromRGB(218, 208, 252), Enum.Font.GothamMedium, UDim2.fromOffset(16, 40), UDim2.new(1, -32, 0, 18), {ZIndex = 3})

banner.MouseEnter:Connect(function()
	tween(swirlScale, 0.6, {Scale = 1.12})
end)
banner.MouseLeave:Connect(function()
	tween(swirlScale, 0.6, {Scale = 1})
end)

local ringCard = new("Frame", {
	Parent = dash,
	Position = UDim2.new(0.5, 7, 0, 0),
	Size = UDim2.new(0.5, -7, 1, 0),
	BackgroundColor3 = C.Card,
	BorderSizePixel = 0,
})
corner(ringCard, 10)
local ringStroke = stroke(ringCard, C.Stroke, 1)
ringCard.MouseEnter:Connect(function()
	tween(ringStroke, 0.25, {Color = C.StrokeHi})
end)
ringCard.MouseLeave:Connect(function()
	tween(ringStroke, 0.25, {Color = C.Stroke})
end)

local ringHolder = new("Frame", {
	Parent = ringCard,
	AnchorPoint = Vector2.new(0, 0.5),
	Position = UDim2.new(0, 16, 0.5, 0),
	Size = UDim2.fromOffset(84, 84),
	BackgroundTransparency = 1,
})

local ringTrack = new("Frame", {Parent = ringHolder, Size = UDim2.fromScale(1, 1), BackgroundColor3 = C.RingTrack, BorderSizePixel = 0, ZIndex = 1})
corner(ringTrack, "full")

local ringGrads = {}
for s = 0, 1 do
	local clip = new("Frame", {
		Parent = ringHolder,
		Position = UDim2.fromScale(s * 0.5, 0),
		Size = UDim2.fromScale(0.5, 1),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 2,
	})
	local circ = new("Frame", {
		Parent = clip,
		Position = UDim2.fromScale(-s, 0),
		Size = UDim2.fromScale(2, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
	})
	corner(circ, "full")
	ringGrads[s] = new("UIGradient", {
		Parent = circ,
		Color = ColorSequence.new(Color3.fromRGB(150, 128, 235), C.Accent),
		Transparency = ns(0, 0, 0.499, 0, 0.5, 1, 1, 1),
		Rotation = s == 0 and -180 or 0,
	})
end

local ringMask = new("Frame", {
	Parent = ringHolder,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(68, 68),
	BackgroundColor3 = C.Card,
	BorderSizePixel = 0,
	ZIndex = 3,
})
corner(ringMask, "full")

local ringNum = label(ringMask, "0", 22, C.Text, Enum.Font.GothamBold, UDim2.new(0, 0, 0.5, -17), UDim2.new(1, 0, 0, 24), {
	TextXAlignment = Enum.TextXAlignment.Center,
})
label(ringMask, RING_UNIT, 8, C.Sub, Enum.Font.GothamBold, UDim2.new(0, 0, 0.5, 8), UDim2.new(1, 0, 0, 10), {
	TextXAlignment = Enum.TextXAlignment.Center,
})

local coinLabel = label(ringCard, "-", 18, C.Text, Enum.Font.GothamBold, UDim2.new(0, 116, 0.5, -24), UDim2.new(1, -128, 0, 26))
local levelLabel = label(ringCard, "-", 14, C.Sub, Enum.Font.GothamMedium, UDim2.new(0, 116, 0.5, 4), UDim2.new(1, -128, 0, 18))

local ringValue = Instance.new("NumberValue")
ringValue.Changed:Connect(function(p)
	ringGrads[1].Rotation = math.clamp(p * 360, 0, 180)
	ringGrads[0].Rotation = math.clamp(p * 360 - 360, -180, 0)
	ringNum.Text = tostring(math.floor(p * RING_MAX + 0.5))
end)

local function playRing()
	ringValue.Value = 0
	tween(ringValue, 1.4, {Value = math.clamp((catches % RING_MAX) / RING_MAX, 0, 1)}, Enum.EasingStyle.Quint)
end



local fishSetters = {}
divider(mp)
section(mp, "Quick Actions")
local setFull = toggleRow(mp, "Full Auto Fish", "ถือเบ็ด + เหวี่ยง + เขย่า + ม้วน ครบชุด", false, function(v)
	for _, set in ipairs(fishSetters) do set(v) end
	notify("Full Auto Fish" .. (v and " เปิด" or " ปิด"))
end)
toggleRow(mp, "Anti AFK", "กันโดนเตะตอนยืนฟาร์ม", true, value("antiAfk"))

------------------------------------------------------------ Extra: ออกซิเจน / โทเท็ม / เควส
function Config.extras(page)
	local off = {}
	function Config.restoreOxygen()
		for d in pairs(off) do
			if d.Parent then d.Disabled = false end
		end
		table.clear(off)
	end

	local function oxygenStep()
		local c = getChar()
		for _, d in ipairs(c and c:GetDescendants() or {}) do
			if d:IsA("LocalScript") and not d.Disabled and d.Name:lower():find("oxygen", 1, true) then
				d.Disabled = true
				off[d] = true
			end
		end
	end

	local function findTotem()
		local want = S.totemName:lower()
		if want == "" then return nil end
		for _, holder_ in ipairs({getChar(), LP:FindFirstChildOfClass("Backpack")}) do
			for _, t in ipairs(holder_:GetChildren()) do
				local n = t.Name:lower()
				if t:IsA("Tool") and n:find("totem", 1, true) and n:find(want, 1, true) then return t end
			end
		end
	end

	local function useTotem()
		local hum = getHum()
		if not hum or hum.Health <= 0 or reelGui() or shakeGui() then return false end
		local totem = findTotem()
		if not totem then
			notify(S.totemName == "" and "ใส่ชื่อโทเท็มก่อน" or "ไม่เจอโทเท็มชื่อนี้ในกระเป๋า")
			return true
		end
		Config.totemBusy = true
		local ok, err = pcall(function()
			local rod = equippedRod()
			if rod and isFishing(rod) then resetRod() task.wait(0.5) end
			hum:EquipTool(totem)
			task.wait(0.6)
			if totem.Parent == getChar() then totem:Activate() end
			task.wait(1.5)
			hum:UnequipTools()
			equipRod()
		end)
		Config.totemBusy = false
		if ok then notify("สั่งใช้โทเท็มแล้ว") else Config.lastErr = "totem: " .. tostring(err) warn("[NOIR HUB] totem", err) end
		return true
	end

	local function claimStep()
		local pg = LP:FindFirstChild("PlayerGui")
		for _, d in ipairs(pg and pg:GetDescendants() or {}) do
			if d:IsA("GuiButton") and d.Visible and d.Name:lower():find("claim", 1, true)
				and d:GetFullName():lower():find("quest", 1, true) then
				fireGui(d)
			end
		end
	end

	section(page, "Extra")
	toggleRow(page, "Infinite Oxygen", "ปิดสคริปต์ออกซิเจนฝั่งตัวละคร", false, function(v)
		S.oxygen = v
		if not v then Config.restoreOxygen() end
	end)
	local nextTotem = 0
	inputRow(page, "Totem Name", "เช่น Sundial แล้วกด Enter", function(t)
		S.totemName = t
		nextTotem = 0
	end)
	sliderRow(page, page, "Totem Every", 1, 60, 15, " min", value("totemMinutes"))
	toggleRow(page, "Auto Totem", "ใช้ทันทีที่เปิด แล้วใช้ซ้ำตามเวลา", false, function(v)
		S.autoTotem = v
		nextTotem = 0
	end)
	toggleRow(page, "Auto Claim Quest", "กดรับรางวัลเควสที่ปุ่มขึ้นแล้ว", false, value("autoClaim"))

	task.spawn(function()
		local nextClaim = 0
		while alive do
			task.wait(1)
			local ok, err = pcall(function()
				if S.oxygen then oxygenStep() end
				if S.autoTotem and tick() >= nextTotem and useTotem() then
					nextTotem = tick() + S.totemMinutes * 60
				end
				if S.autoClaim and tick() >= nextClaim then
					nextClaim = tick() + 30
					claimStep()
				end
			end)
			if not ok then Config.lastErr = "extras: " .. tostring(err) warn("[NOIR HUB]", err) end
		end
	end)
end
Config.extras(mp)

------------------------------------------------------------ Fishing
local fp = scrolls[2]
section(fp, "เลือกโหมดตกปลา")
do
	local presets = {
		risky = {
			["Instant Reel"] = true, ["Instant Delay"] = 0, ["Quick Recast"] = true,
			["Legit Cast"] = false, ["Perfect Cast"] = true, ["Cast Power"] = 100,
			["Recast Delay"] = 1, ["Shake Interval"] = 10, ["GUI Snap Backup"] = true,
		},
		safe = {
			["Instant Reel"] = false, ["Quick Recast"] = false, ["Legit Cast"] = true,
			["Perfect Cast"] = false, ["GUI Snap Backup"] = false,
		},
	}
	local names = {risky = "เสี่ยง", safe = "ปลอดภัย"}
	local shown = statRow(fp, {"โหมดตอนนี้"})["โหมดตอนนี้"]
	local function show(m)
		S.mode = m
		shown.Text = names[m] or "ยังไม่เลือก"
	end
	show(S.mode)
	Config.controls["Fish Mode"] = {get = function() return S.mode end, set = show}
	local function apply(m)
		show(m)
		for title, v in pairs(presets[m]) do
			local c = Config.controls[title]
			if c then c.set(v) end
		end
		notify("ใช้โหมด" .. names[m] .. " แล้ว เปิด Full Auto Fish เพื่อเริ่ม")
	end
	buttonRow(fp, "⚡ แบบเสี่ยง", "ตกไว โยนไว จบมินิเกมทันที โดนจับง่าย", function() apply("risky") end)
	buttonRow(fp, "🛡️ แบบปลอดภัย", "ช้า จังหวะสุ่ม กดค้าง/ปล่อยเหมือนคน", function() apply("safe") end)
end
section(fp, "Session")
local fishStats = statRow(fp, {"Reels", "Perfect", "Per Hour"})
local rodStats = statRow(fp, {"Reel Engine", "Rod", "Bait"})
for _, l in pairs(rodStats) do l.TextSize = 13 end

section(fp, "Auto Fishing")
table.insert(fishSetters, toggleRow(fp, "Auto Equip Rod", "หยิบเบ็ดที่ใส่อยู่ให้เอง", false, value("autoEquip")))
table.insert(fishSetters, toggleRow(fp, "Auto Cast", "เหวี่ยงเบ็ดเองต่อเนื่อง", false, function(v)
	if v and not S.autoCast then S.stopBase = catches end
	S.autoCast = v
end))
table.insert(fishSetters, toggleRow(fp, "Auto Shake", "กดปุ่มเขย่าให้ทันที", false, value("autoShake")))
table.insert(fishSetters, toggleRow(fp, "Auto Reel (Perfect)", "ล็อกแถบในมินิเกมให้ตรงปลา", false, value("autoReel")))

section(fp, "Reel")
local setInstant = toggleRow(fp, "Instant Reel", "สั่งจบมินิเกมแบบชนะเลย (เสี่ยงกว่า)", false, flag("instantReel", "Instant Reel"))
sliderRow(fp, fp, "Instant Delay", 0, 10, 1, "s", value("instantDelay"))
toggleRow(fp, "GUI Snap Backup", "ใช้เมื่อเข้าถึงข้อมูลมินิเกมไม่ได้", true, value("snapReel"))

section(fp, "Cast")
toggleRow(fp, "Perfect Cast", "ส่งค่า perfect ทุกครั้ง", true, value("perfect"))
toggleRow(fp, "Legit Cast", "กดค้างจริงแล้วปล่อยตอนหลอดเต็ม (มีอนิเมชัน)", false, value("legitCast"))
sliderRow(fp, fp, "Cast Power", 1, 100, 100, "%", value("castPower"))
sliderRow(fp, fp, "Recast Delay", 1, 10, 1, "s", value("castDelay"))
toggleRow(fp, "Quick Recast", "เหวี่ยงต่อทันทีหลังจบรอบ", false, value("quickRecast"))
toggleRow(fp, "Auto Unstuck", "รีเซ็ตเบ็ดถ้าไม่มีอะไรเกิดขึ้นนานเกิน", true, value("stuckReset"))
sliderRow(fp, fp, "Unstuck After", 20, 180, 60, "s", value("stuckTime"))

section(fp, "Shake")
sliderRow(fp, fp, "Shake Interval", 10, 500, 50, " ms", value("shakeMs"))
toggleRow(fp, "Shake By Click", "ยิงคลิกที่ปุ่มแทนการกด Enter", false, value("shakeClick"))

section(fp, "Spot / Zone")
toggleRow(fp, "Freeze While Fishing", "ล็อกตัวไม่ให้โดนคลื่น/คนดัน", false, value("freeze"))
toggleRow(fp, "Lock Fishing Spot", "ดึงกลับจุดเดิมถ้าหลุดออกไป", false, function(v)
	S.lockSpot = v
	local r = getRoot()
	spotCF = v and r and r.CFrame or nil
end)
inputRow(fp, "Target Zone", "ชื่อโซน เช่น Isonade แล้วกด Enter", function(t)
	S.zoneName = t
	table.clear(visitedZones)
end)
toggleRow(fp, "Auto Go To Zone", "วาร์ปไปเมื่อโซนนั้นโผล่", false, function(v)
	S.autoZone = v
	table.clear(visitedZones)
end)

section(fp, "Limits")
sliderRow(fp, fp, "Stop After (0 = ไม่หยุด)", 0, 500, 0, " รอบ", value("stopAt"))
sliderRow(fp, fp, "Sell Every (0 = ปิด)", 0, 200, 0, " รอบ", value("sellAt"))

section(fp, "Tools")
buttonRow(fp, "Cast Once", "เหวี่ยงหนึ่งครั้ง", function()
	if not equippedRod() then equipRod() task.wait(0.4) end
	if S.legitCast then legitCast() else castOnce() end
end)
buttonRow(fp, "Reset Rod", "ยกเลิกสายที่ค้าง", function()
	notify(resetRod() and "รีเซ็ตเบ็ดแล้ว" or "หา Remote Reset ไม่เจอ")
end)
buttonRow(fp, "Reset Session Stats", nil, function()
	catches, soldAtCatch, sessionStart = 0, 0, tick()
	S.stopBase = 0
	basePerfect = playerStat("tracker_perfectcatches")
end)

stopFishing = function()
	for _, set in ipairs(fishSetters) do set(false) end
	setInstant(false)
	Config.controls["Full Auto Fish"].set(false, true)
end

basePerfect = playerStat("tracker_perfectcatches")
task.spawn(function()
	while alive do
		task.wait(0.5)
		local now = tonumber(playerStat("tracker_perfectcatches"))
		basePerfect = tonumber(basePerfect) or now
		fishStats.Reels.Text = tostring(catches)
		fishStats.Perfect.Text = now and tostring(now - basePerfect) or "?"
		fishStats["Per Hour"].Text = tostring(math.floor(catches / math.max(tick() - sessionStart, 60) * 3600))
		rodStats["Reel Engine"].Text = reelEngine
		rodStats.Rod.Text = tostring(playerStat("rod") or "-")
		rodStats.Bait.Text = tostring(playerStat("bait") or "-")
	end
end)

------------------------------------------------------------ Shop
local sp = scrolls[3]
section(sp, "Sell")
buttonRow(sp, "Sell All", "กดขายทั้งหมดของเกม (เก็บของ Favourite ไว้ก่อน)", sellAll)
toggleRow(sp, "Auto Sell", "ขายทุกอย่างตามเวลา ระวังปลาแรร์", false, flag("autoSell", "Auto Sell"))
sliderRow(sp, sp, "Sell Every", 1, 60, 10, " min", value("sellMinutes"))
buttonRow(sp, "Appraise Held Fish", "ถือปลาไว้แล้วกด (เสียเงินตามเกม)", appraise)
section(sp, "Buy (วาร์ปไปร้านแล้วเปิดเมนูซื้อ)")
for _, it in ipairs(SHOP_ITEMS) do
	buttonRow(sp, it[1], nil, function()
		local p = Vector3.new(it[2], it[3], it[4])
		teleport(p, it[1], true)
		firePromptNear(p, 14)
	end)
end

------------------------------------------------------------ Teleport
local tp = scrolls[4]
section(tp, "Teleport")
toggleRow(tp, "Safe Teleport", "เลือดลดหรือร่วงหลังวาร์ป ดึงกลับจุดเดิม", true, value("safeTp"))
toggleRow(tp, "Safe Platform", "สร้างพื้นรองกันร่วง/จมน้ำ", true, value("tpPlatform"))
buttonRow(tp, "Remove Platform", nil, removePlatform)
buttonRow(tp, "Save Position", nil, function()
	local r = getRoot()
	if r then savedCF = r.CFrame notify("จำตำแหน่งแล้ว") end
end)
buttonRow(tp, "Return To Saved", nil, function()
	local r = getRoot()
	if r and savedCF then
		removePlatform()
		r.CFrame = savedCF
		if S.lockSpot then spotCF = savedCF end
	else
		notify("ยังไม่ได้จำตำแหน่ง")
	end
end)

local searchRows = {}
local function listButton(text, pos, noPlatform)
	local row = buttonRow(tp, text, nil, function() teleport(pos, text, noPlatform) end)
	table.insert(searchRows, {row = row, key = text:lower()})
	return row
end
do
	local box_ = inputRow(tp, "Search", "พิมพ์ชื่อสถานที่", nil)
	function Config.filter()
		local q = box_.Text:lower()
		for _, row in ipairs(searchRows) do
			row.row.Visible = q == "" or row.key:find(q, 1, true) ~= nil
		end
	end
	box_:GetPropertyChangedSignal("Text"):Connect(Config.filter)
end

local liveRows = {}
buttonRow(tp, "Scan Event Zones", "โซนตกปลาที่โหลดอยู่ตอนนี้ (Isonade ฯลฯ)", function()
	for _, r in ipairs(liveRows) do r:Destroy() end
	table.clear(liveRows)
	local z = workspace:FindFirstChild("zones")
	z = z and z:FindFirstChild("fishing")
	local seen = {}
	for _, part in ipairs(z and z:GetChildren() or {}) do
		if part:IsA("BasePart") and not seen[part.Name] then
			seen[part.Name] = true
			local row = buttonRow(tp, "★ " .. part.Name, nil, function()
				if part.Parent then teleport(part.Position, part.Name) else notify("โซนหายไปแล้ว") end
			end)
			row.LayoutOrder = liveOrder
			table.insert(liveRows, row)
		end
	end
	notify("เจอ " .. #liveRows .. " โซน")
end)
liveOrder = nextOrder()

section(tp, "Players")
local playerRows, playerOrder = {}, nil
buttonRow(tp, "Refresh Players", nil, function()
	for _, r in ipairs(playerRows) do r:Destroy() end
	table.clear(playerRows)
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP then
			local row = buttonRow(tp, plr.DisplayName .. " (@" .. plr.Name .. ")", nil, function()
				local r = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
				if r then teleport(r.Position, plr.DisplayName, true) else notify("ตัวเขายังไม่โหลด") end
			end)
			row.LayoutOrder = playerOrder
			table.insert(playerRows, row)
		end
	end
end)
playerOrder = nextOrder()

function Config.buildTeleport()
	if Config.teleportBuilt then return end
	Config.teleportBuilt = true
	section(tp, "NPC")
	for _, n in ipairs(NPCS) do
		listButton(n[1], Vector3.new(n[2], n[3], n[4]), true)
	end
	section(tp, "Locations (" .. #ZONES .. ")")
	for _, z in ipairs(ZONES) do
		listButton(z[1], Vector3.new(z[2], z[3], z[4]))
	end
	if Config.filter then Config.filter() end
end

------------------------------------------------------------ Player
local pp = scrolls[5]
section(pp, "Profile")
local prof = cardBase(pp, 76)
local avatar = new("ImageLabel", {
	Parent = prof, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0),
	Size = UDim2.fromOffset(50, 50), BackgroundColor3 = Color3.fromRGB(34, 32, 50), BorderSizePixel = 0,
})
corner(avatar, "full")
stroke(avatar, C.Accent2, 1.5, 0.3)
label(prof, LP.DisplayName, 16, C.Text, Enum.Font.GothamBold, UDim2.fromOffset(80, 18), UDim2.new(1, -96, 0, 20))
label(prof, "@" .. LP.Name, 13, C.Sub, Enum.Font.Gotham, UDim2.fromOffset(80, 40), UDim2.new(1, -96, 0, 18))

section(pp, "Movement")
toggleRow(pp, "WalkSpeed", nil, false, flag("walkOn", "WalkSpeed", function(v)
	local h = getHum()
	if not h then return end
	if v then defaultSpeed = h.WalkSpeed elseif defaultSpeed then h.WalkSpeed = defaultSpeed end
end))
sliderRow(pp, pp, "Speed", 16, 250, 40, "", value("walkSpeed"))
toggleRow(pp, "JumpPower", nil, false, flag("jumpOn", "JumpPower", function(v)
	local h = getHum()
	if not h then return end
	if v then defaultJump = h.JumpPower elseif defaultJump then h.JumpPower = defaultJump end
end))
sliderRow(pp, pp, "Jump", 50, 300, 90, "", value("jumpPower"))
toggleRow(pp, "Infinite Jump", nil, false, flag("infJump", "Infinite Jump"))
toggleRow(pp, "Noclip", nil, false, flag("noclip", "Noclip", setNoclip))
toggleRow(pp, "Fly", "WASD / จอยสติ๊ก, Space ขึ้น, Ctrl ลง", false, flag("fly", "Fly", function(v)
	if not v then stopFly() end
end))
sliderRow(pp, pp, "Fly Speed", 20, 300, 80, "", value("flySpeed"))
toggleRow(pp, "Walk On Water", "เดินบนผิวน้ำ", false, flag("waterWalk", "Walk On Water", function(v)
	if not v and waterPad then waterPad:Destroy() waterPad = nil end
end))

section(pp, "Camera")
local setFov = sliderRow(pp, pp, "Field of View", 50, 120, math.floor(Camera.FieldOfView + 0.5), "°", function(v)
	Config.fov = Config.fov or Camera.FieldOfView
	Camera.FieldOfView = v
end)
buttonRow(pp, "Reset Camera", "คืนค่ามุมมองเดิม", function()
	setFov(70)
	notify("Camera reset")
end)

------------------------------------------------------------ Visuals
local vp_ = scrolls[6]
section(vp_, "ESP")
toggleRow(vp_, "Player ESP", nil, false, flag("espPlayers", "Player ESP", refreshEsp))
toggleRow(vp_, "NPC ESP", "ร้านและ NPC หลักใน Moosewood", false, flag("espNpc", "NPC ESP", refreshEsp))
toggleRow(vp_, "Fishing Zone ESP", "โซนตกปลา/อีเวนต์ที่โหลดอยู่", false, flag("espZones", "Zone ESP", refreshEsp))
section(vp_, "World")
toggleRow(vp_, "Fullbright", nil, false, flag("fullbright", "Fullbright", setFullbright))
toggleRow(vp_, "No Fog", nil, false, flag("noFog", "No Fog", setNoFog))

------------------------------------------------------------ Webhook
local wp = scrolls[7]
section(wp, "Discord Webhook")
inputRow(wp, "Webhook URL", "https://discord.com/api/webhooks/...", function(t)
	S.hookUrl = (t:match("^https://[%w%.]*discord%.com/api/webhooks/") or t:match("^https://discordapp%.com/api/webhooks/")) and t or ""
	if t ~= "" and S.hookUrl == "" then notify("ลิงก์ไม่ใช่ Discord Webhook") end
end)
toggleRow(wp, "Notify New Item", "แจ้งเมื่อมีของใหม่เข้ากระเป๋า", false, flag("hookCatch", "แจ้งของใหม่"))
toggleRow(wp, "Periodic Stats", "ส่งเงิน/เลเวลเป็นรอบ ๆ", false, flag("hookStats", "สรุปสถานะ"))
sliderRow(wp, wp, "Every", 1, 60, 10, " min", value("hookMinutes"))
buttonRow(wp, "Test Webhook", "ส่งข้อความทดสอบ", function()
	sendHook("NOIR HUB", "ทดสอบสำเร็จ\n" .. statsText())
end)

------------------------------------------------------------ Performance
local perf = scrolls[8]
section(perf, "Statistics")
local statLabels = statRow(perf, {"FPS", "Ping", "Memory"})
section(perf, "Graphics")
toggleRow(perf, "Disable Shadows", "ปิดเงา เพิ่ม FPS", false, function(v)
	if Config.shadows == nil then Config.shadows = Lighting.GlobalShadows end
	if v then Lighting.GlobalShadows = false else Lighting.GlobalShadows = Config.shadows end
	notify(v and "ปิดเงาแล้ว" or "เปิดเงาแล้ว")
end)
toggleRow(perf, "FPS Boost", "ปิดพาร์ติเคิล/เทรล/บีม", false, flag("fpsBoost", "FPS Boost", function(v)
	task.spawn(setFpsBoost, v)
end))
toggleRow(perf, "AFK Black Screen", "หยุดเรนเดอร์ 3D ตอนฟาร์มทิ้งไว้", false, function(v)
	RunService:Set3dRenderingEnabled(not v)
end)

local userScale = 1
local function updateFit()
	local vp = Camera.ViewportSize
	fit.Scale = math.clamp(math.min((vp.X - 110) / W, (vp.Y - 30) / H), 0.45, 1) * userScale
end

local toggle

local st = scrolls[9]
section(st, "Interface")
toggleRow(st, "Floating Button", "ปุ่มลอยสำหรับมือถือ", true, function(v)
	if toggle then toggle.Visible = v end
end)
sliderRow(st, st, "UI Scale", 60, 120, 100, "%", function(v)
	userScale = v / 100
	updateFit()
end)
section(st, "Credits")
buttonRow(st, "NOIR HUB by NOIR", "กดเพื่อคัดลอกลิงก์ Discord", function()
	local copy = setclipboard or toclipboard
	if copy and pcall(copy, "https://discord.gg/FZ6jSKGuY5") then
		notify("คัดลอกลิงก์ Discord แล้ว")
	else
		notify("discord.gg/FZ6jSKGuY5")
	end
end)
section(st, "Other")
buttonRow(st, "Keybind", "กด RightControl เพื่อเปิด/ปิด", function()
	notify("Keybind: RightControl")
end)
buttonRow(st, "Copy Debug Info", "กดตอนกำลังเขย่า/ม้วน ถ้าฟังก์ชันไหนไม่ทำงาน", function()
	task.delay(3, probeReport)
	notify("จะเก็บข้อมูลใน 3 วินาที")
end)

local navs = {}
local current = 0

local function selectTab(i)
	if i == current then
		return
	end
	if i == 4 then
		Config.buildTeleport()
	end
	local nv = navs[i]
	tween(highlight, 0.45, {Position = nv.pos})
	tween(dot, 0.45, {Position = UDim2.new(nv.pos.X.Scale, 4, nv.pos.Y.Scale, nv.pos.Y.Offset + 12)})
	tween(dot, 0.15, {Size = UDim2.fromOffset(7, 11)}).Completed:Connect(function()
		tween(dot, 0.3, {Size = UDim2.fromOffset(7, 7)}, Enum.EasingStyle.Back)
	end)
	for j, n in ipairs(navs) do
		local on = j == i
		paint(n.list, on and C.Text or C.Dim)
		tween(n.text, 0.25, {TextColor3 = on and C.Text or C.Dim})
		tween(n.inner, 0.35, {Position = UDim2.fromOffset(on and 4 or 0, 0)})
	end
	local old = pages[current]
	current = i
	if old then
		local tw = tween(old, 0.2, {GroupTransparency = 1, Position = UDim2.fromOffset(-10, 0)})
		tw.Completed:Connect(function()
			if pages[current] ~= old then
				old.Visible = false
			end
		end)
	end
	local p = pages[i]
	p.Visible = true
	p.GroupTransparency = 1
	p.Position = UDim2.fromOffset(16, 0)
	tween(p, 0.45, {GroupTransparency = 0, Position = UDim2.fromOffset(0, 0)})
	if i == 1 then
		playRing()
	end
end

for i, t in ipairs(tabs) do
	local pos = i == #tabs and UDim2.new(0, 14, 1, -46) or UDim2.fromOffset(14, 12 + (i - 1) * 34)
	local b = new("TextButton", {
		Parent = side,
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Position = pos,
		Size = UDim2.fromOffset(162, 32),
		ZIndex = 2,
	})
	local inner = new("Frame", {Parent = b, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1})
	local ic, list = iconBox(inner, t[1], C.Dim, 17)
	ic.Position = UDim2.fromOffset(22, 17)
	local icScale = new("UIScale", {Parent = ic})
	local txt = label(inner, t[2], 14, C.Dim, Enum.Font.GothamMedium, UDim2.fromOffset(42, 0), UDim2.new(1, -46, 1, 0))
	navs[i] = {btn = b, inner = inner, list = list, text = txt, pos = pos}
	b.MouseEnter:Connect(function()
		tween(icScale, 0.3, {Scale = 1.12}, Enum.EasingStyle.Back)
		if current ~= i then
			tween(inner, 0.3, {Position = UDim2.fromOffset(3, 0)})
			tween(txt, 0.2, {TextColor3 = Color3.fromRGB(208, 202, 235)})
			paint(list, Color3.fromRGB(208, 202, 235))
		end
	end)
	b.MouseLeave:Connect(function()
		tween(icScale, 0.3, {Scale = 1})
		if current ~= i then
			tween(inner, 0.3, {Position = UDim2.fromOffset(0, 0)})
			tween(txt, 0.2, {TextColor3 = C.Dim})
			paint(list, C.Dim)
		end
	end)
	b.MouseButton1Down:Connect(function()
		tween(icScale, 0.1, {Scale = 0.85})
	end)
	b.MouseButton1Up:Connect(function()
		tween(icScale, 0.35, {Scale = 1}, Enum.EasingStyle.Back)
	end)
	b.MouseButton1Click:Connect(function()
		selectTab(i)
	end)
end

local opened = false
local collapsed = false
local maxed = false

local function setOpen(state)
	opened = state
	if state then
		wrap.Visible = true
		tween(anim, 0.55, {Scale = 1}, Enum.EasingStyle.Back)
		tween(main, 0.35, {GroupTransparency = 0})
		tween(borderStroke, 0.35, {Transparency = 0})
		for i, n in ipairs(navs) do
			n.inner.Position = UDim2.fromOffset(-30, 0)
			task.delay(0.04 * i, function()
				tween(n.inner, 0.5, {Position = UDim2.fromOffset(i == current and 4 or 0, 0)}, Enum.EasingStyle.Back)
			end)
		end
		if current == 1 then
			playRing()
		end
	else
		tween(anim, 0.3, {Scale = 0.9}, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		tween(main, 0.28, {GroupTransparency = 1})
		tween(borderStroke, 0.28, {Transparency = 1})
		task.delay(0.3, function()
			if not opened then
				wrap.Visible = false
			end
		end)
	end
end

closeBtn.MouseButton1Click:Connect(function()
	setOpen(false)
end)

minBtn.MouseButton1Click:Connect(function()
	collapsed = not collapsed
	local size = collapsed and UDim2.new(1, 0, 0, 62) or UDim2.fromScale(1, 1)
	tween(main, 0.5, {Size = size})
	tween(border, 0.5, {Size = size})
end)

maxBtn.MouseButton1Click:Connect(function()
	maxed = not maxed
	local vp = Camera.ViewportSize
	local s = fit.Scale
	if maxed then
		tween(holder, 0.55, {
			Size = UDim2.fromOffset(math.floor((vp.X - 40) / s), math.floor((vp.Y - 40) / s)),
			Position = UDim2.fromScale(0.5, 0.5),
		})
	else
		tween(holder, 0.55, {Size = UDim2.fromOffset(W, H)})
	end
end)

toggle = new("TextButton", {
	Parent = gui,
	Text = "",
	AutoButtonColor = false,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0, 50, 0.5, 0),
	Size = UDim2.fromOffset(54, 54),
	BackgroundColor3 = C.Bg1,
	ZIndex = 5,
})
corner(toggle, "full")
stroke(toggle, C.Accent2, 1.5, 0.25)
new("UIGradient", {Parent = toggle, Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 140, 190)), Rotation = 90})
local toggleScale = new("UIScale", {Parent = toggle})

local pulse = new("Frame", {
	Parent = toggle,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(54, 54),
	BackgroundTransparency = 1,
})
corner(pulse, "full")
local pulseStroke = stroke(pulse, C.Accent, 2, 1)

local toggleIcon = logoBox(toggle, 30)

local tgInput, tgStart, tgPos, tgMoved
toggle.InputBegan:Connect(function(input)
	if isPress(input) then
		tgInput, tgStart, tgPos, tgMoved = input, input.Position, toggle.Position, false
		tween(toggleScale, 0.12, {Scale = 0.88})
	end
end)

local dragInput, dragStart, dragPos
top.InputBegan:Connect(function(input)
	if isPress(input) then
		dragInput, dragStart, dragPos = input, input.Position, holder.Position
	end
end)

bind(UserInputService.InputChanged, function(input)
	if tgInput and isMove(input, tgInput) then
		local d = input.Position - tgStart
		if d.Magnitude > 6 then
			tgMoved = true
		end
		if tgMoved then
			tween(toggle, 0.08, {Position = UDim2.new(tgPos.X.Scale, tgPos.X.Offset + d.X, tgPos.Y.Scale, tgPos.Y.Offset + d.Y)}, Enum.EasingStyle.Linear)
		end
	end
	if dragInput and isMove(input, dragInput) then
		local d = input.Position - dragStart
		tween(holder, 0.12, {Position = UDim2.new(dragPos.X.Scale, dragPos.X.Offset + d.X, dragPos.Y.Scale, dragPos.Y.Offset + d.Y)})
	end
end)

bind(UserInputService.InputEnded, function(input)
	if tgInput and isEnd(input, tgInput) then
		tgInput = nil
		tween(toggleScale, 0.4, {Scale = 1}, Enum.EasingStyle.Back)
		if not tgMoved then
			setOpen(not opened)
			tween(toggleIcon, 0.6, {Rotation = toggleIcon.Rotation + 360}, Enum.EasingStyle.Back)
		end
	end
	if dragInput and isEnd(input, dragInput) then
		dragInput = nil
	end
end)

bind(UserInputService.InputBegan, function(input, gp)
	if not gp and input.KeyCode == Enum.KeyCode.RightControl then
		setOpen(not opened)
	end
end)

buttonRow(st, "Unload UI", "Remove the interface completely", function()
	setOpen(false)
	tween(toggleScale, 0.3, {Scale = 0}, Enum.EasingStyle.Back, Enum.EasingDirection.In)
	cleanup()
	task.wait(0.35)
	for _, c in ipairs(conns) do
		c:Disconnect()
	end
	gui:Destroy()
end)

env.NoirHubUnload = function()
	cleanup()
	for _, c in ipairs(conns) do c:Disconnect() end
	gui:Destroy()
end

updateFit()
bind(Camera:GetPropertyChangedSignal("ViewportSize"), updateFit)

local frames, clock = 0, 0
bind(RunService.RenderStepped, function(dt)
	frames += 1
	if wrap.Visible and current == 1 then
		clock += dt
		for _, s in ipairs(swirls) do
			s.f.Rotation = s.base + math.sin(clock * s.sp + s.ph) * 22
			s.f.Position = UDim2.fromScale(
				s.x + math.sin(clock * s.sp * 0.7 + s.ph) * 0.05,
				s.y + math.cos(clock * s.sp * 0.6 + s.ph) * 0.08
			)
		end
		bannerGrad.Rotation = (30 + clock * 12) % 360
	end
end)

local function getPing()
	local ok, v = pcall(function()
		return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
	end)
	if ok and v and v > 0 then
		return math.floor(v)
	end
	local ok2, v2 = pcall(function()
		return LP:GetNetworkPing() * 2000
	end)
	return ok2 and math.floor(v2) or 0
end

task.spawn(function()
	while gui.Parent do
		task.wait(1)
		statLabels.FPS.Text = tostring(frames)
		frames = 0
		statLabels.Ping.Text = getPing() .. "ms"
		local ok, mem = pcall(function()
			return Stats:GetTotalMemoryUsageMb()
		end)
		statLabels.Memory.Text = ok and (math.floor(mem) .. "MB") or "N/A"
		coinLabel.Text = tostring(playerStat("coins") or "-") .. " C$"
		levelLabel.Text = "Level " .. tostring(playerStat("level") or "-")
		ringValue.Value = math.clamp((catches % RING_MAX) / RING_MAX, 0, 1)
	end
end)

task.spawn(function()
	while gui.Parent do
		pulse.Size = UDim2.fromOffset(54, 54)
		pulseStroke.Transparency = 0.3
		tween(pulse, 1.6, {Size = UDim2.fromOffset(80, 80)}, Enum.EasingStyle.Quad)
		tween(pulseStroke, 1.6, {Transparency = 1}, Enum.EasingStyle.Quad)
		task.wait(2.4)
	end
end)

task.spawn(function()
	local ok, img = pcall(function()
		return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
	end)
	if ok then
		avatar.Image = img
	end
end)

function Config.start()
	if readfile and isfile and isfile(Config.file) then
		local ok, data = pcall(function()
			return HttpService:JSONDecode(readfile(Config.file))
		end)
		if ok and type(data) == "table" then
			for title, v in pairs(data) do
				local c = Config.controls[title]
				if c and not Config.skip[title] and type(v) == type(c.get()) and v ~= c.get() then
					c.set(v)
				end
			end
		else
			notify("ไฟล์ค่าที่บันทึกเสีย ใช้ค่าเริ่มต้น")
		end
	end
	if writefile then
		task.spawn(function()
			local last = {}
			while alive do
				task.wait(2)
				if not alive then break end
				local data, changed = {}, false
				for title, c in pairs(Config.controls) do
					if not Config.skip[title] then
						data[title] = c.get()
						if last[title] ~= data[title] then changed = true end
					end
				end
				if changed then
					local ok = pcall(function()
						writefile(Config.file, HttpService:JSONEncode(data))
					end)
					if ok then last = data end
				end
			end
		end)
	end
end
Config.start()

selectTab(1)
setOpen(true)
notify("NOIR HUB พร้อมใช้งาน")
end)()
