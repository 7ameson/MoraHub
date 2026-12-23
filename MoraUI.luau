-- =====================================================================
-- MORA UI v3.0.4 — 2026 CYBER-BOX MODULAR DASHBOARD LIBRARY
-- Ported 1:1 from Mora UI Studio (Next.js Prototype)
-- Sharp 2px Pro Boxes · Corner Brackets · Shimmer Progress · Lucide Icons
-- 4-Tab Architecture + Gliding Sub-Tabs · Hero Engine · 2-Col Module Tiles
--
-- GitHub:
--   local MoraUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/7ameson/MoraHub/main/MoraUI.luau"))()
-- =====================================================================

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local MoraUI = {}
MoraUI.__index = MoraUI
MoraUI.Version = "3.0.4"

-- =====================================================================
-- DESIGN TOKENS (MORA COBALT · SHARP 2PX PRO BOX)
-- =====================================================================
local DEFAULT_THEME = {
	Name = "MoraHub",
	WindowBg = Color3.fromHex("#0B0F18"),
	WindowBgEnd = Color3.fromHex("#070A10"),
	SidebarBg = Color3.fromHex("#0A0E17"),
	TopbarBg = Color3.fromHex("#0B0F18"),
	FooterBg = Color3.fromHex("#070A11"),
	CardBg = Color3.fromHex("#161D2B"),
	CardBgEnd = Color3.fromHex("#0E131E"),
	CardHover = Color3.fromHex("#1C2538"),
	InputBg = Color3.fromHex("#080C14"),
	Border = Color3.fromHex("#28364D"),
	BorderStrong = Color3.fromHex("#445C80"),
	Accent = Color3.fromHex("#38BDF8"),
	AccentMid = Color3.fromHex("#2EA3E6"),
	AccentDeep = Color3.fromHex("#0D7AC4"),
	AccentTint = Color3.fromHex("#12263B"),
	Text = Color3.fromHex("#FFFFFF"),
	TextSecondary = Color3.fromHex("#D8E3F2"),
	TextMuted = Color3.fromHex("#A3B5CE"),
	Success = Color3.fromHex("#10B981"),
	Emerald = Color3.fromHex("#34D399"),
	Warning = Color3.fromHex("#F59E0B"),
	Danger = Color3.fromHex("#EF4444"),
	SwitchOff = Color3.fromHex("#0B0F18"),
}

local ACTIVE_FONT_PATH = "rbxasset://fonts/families/BuilderSans.json"
local CurrentTheme = DEFAULT_THEME
local DEFAULT_RADIUS = 2

local function makeFont(weight)
	local ok, f = pcall(function()
		return Font.new(ACTIVE_FONT_PATH, weight or Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	end)
	if ok and f then
		return f
	end
	return Font.fromEnum(Enum.Font.Gotham)
end

-- =====================================================================
-- VERIFIED CRISP LUCIDE VECTOR ICONS (rbxassetid://)
-- =====================================================================
local LUCIDE_ICONS = {
	["layout-dashboard"] = "rbxassetid://7733970318",
	["dashboard"] = "rbxassetid://7733970318",
	["home"] = "rbxassetid://7733960981",
	["ship"] = "rbxassetid://7733911490",
	["anchor"] = "rbxassetid://7733911490",
	["sliders-horizontal"] = "rbxassetid://7734058803",
	["sliders"] = "rbxassetid://7734058803",
	["filter"] = "rbxassetid://7733798407",
	["fish"] = "rbxassetid://7733924216",
	["compass"] = "rbxassetid://7733924216",
	["sprout"] = "rbxassetid://7743872071",
	["leaf"] = "rbxassetid://7743872071",
	["store"] = "rbxassetid://7734056813",
	["shopping-bag"] = "rbxassetid://7734056747",
	["settings"] = "rbxassetid://7734053495",
	["power"] = "rbxassetid://7734042493",
	["play"] = "rbxassetid://7743871480",
	["zap"] = "rbxassetid://7733798747",
	["navigation"] = "rbxassetid://7734020989",
	["droplets"] = "rbxassetid://7733771078",
	["gauge"] = "rbxassetid://7733799969",
	["fuel"] = "rbxassetid://7733799969",
	["trash-2"] = "rbxassetid://7743873772",
	["coins"] = "rbxassetid://7743866529",
	["repeat"] = "rbxassetid://7734051454",
	["refresh-cw"] = "rbxassetid://7734051052",
	["package"] = "rbxassetid://7734021469",
	["bike"] = "rbxassetid://7733678330",
	["sparkles"] = "rbxassetid://7734068321",
	["footprints"] = "rbxassetid://7733992789",
	["undo-2"] = "rbxassetid://7743874974",
	["wand"] = "rbxassetid://8997388430",
	["timer"] = "rbxassetid://7743873443",
	["clock"] = "rbxassetid://7733734848",
	["bell"] = "rbxassetid://7733911828",
	["sun"] = "rbxassetid://7734068495",
	["check"] = "rbxassetid://7733715400",
	["rotate-ccw"] = "rbxassetid://7734051861",
	["terminal"] = "rbxassetid://7743872929",
	["info"] = "rbxassetid://7733964719",
	["shield"] = "rbxassetid://7734056608",
	["key"] = "rbxassetid://7733965118",
	["chevron-down"] = "rbxassetid://7733717447",
	["chevron-right"] = "rbxassetid://7733717755",
	["x"] = "rbxassetid://7743878857",
	["minus"] = "rbxassetid://7734000129",
	["activity"] = "rbxassetid://7733655755",
	["save"] = "rbxassetid://7734052335",
}

local function isImageAsset(str)
	if type(str) ~= "string" or str == "" then
		return false
	end
	return string.find(str, "://", 1, true) ~= nil or string.sub(str, 1, 13) == "rbxassetid://"
end

local function resolveIcon(iconName, fallback)
	if isImageAsset(iconName) then
		return iconName
	end
	if type(iconName) == "string" and iconName ~= "" then
		local id = LUCIDE_ICONS[string.lower(iconName)]
		if id then
			return id
		end
	end
	return LUCIDE_ICONS[fallback or "compass"] or "rbxassetid://7733924216"
end

local function makeIcon(parent, iconName, sizePx, color, fallback)
	local img = Instance.new("ImageLabel")
	img.Name = "Icon"
	img.Size = UDim2.fromOffset(sizePx or 15, sizePx or 15)
	img.BackgroundTransparency = 1
	img.Image = resolveIcon(iconName, fallback)
	img.ImageColor3 = color or CurrentTheme.Accent
	img.ScaleType = Enum.ScaleType.Fit
	img.Parent = parent
	return img
end

local function getGuiParent()
	local genv = (getgenv and getgenv()) or _G
	local getHui = (genv and genv.gethui) or (getfenv and getfenv().gethui)
	if type(getHui) == "function" then
		local ok, hui = pcall(getHui)
		if ok and typeof(hui) == "Instance" then
			return hui
		end
	end
	local okCore = pcall(function()
		return CoreGui.Name
	end)
	if okCore then
		return CoreGui
	end
	local lp = Players.LocalPlayer
	return lp and lp:FindFirstChildOfClass("PlayerGui") or CoreGui
end

local function tween(inst, duration, props, style, dir)
	if not inst or not inst.Parent then
		return nil
	end
	local tw = TweenService:Create(
		inst,
		TweenInfo.new(duration or 0.18, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		props
	)
	tw:Play()
	return tw
end

local function addCorner(parent, radius)
	local r = if radius == nil then DEFAULT_RADIUS else radius
	if r <= 0 then
		return nil
	end
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = parent
	return c
end

local function addStroke(parent, color, thickness, transparency)
	local s = Instance.new("UIStroke")
	s.Color = color or CurrentTheme.Border
	s.Thickness = thickness or 1
	s.Transparency = transparency or 0
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

local function addGradient(parent, colorA, colorB, rotation)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new(colorA, colorB)
	g.Rotation = rotation or 135
	g.Parent = parent
	return g
end

local function addPadding(parent, t, r, b, l)
	local p = Instance.new("UIPadding")
	p.PaddingTop = UDim.new(0, t or 0)
	p.PaddingRight = UDim.new(0, r or t or 0)
	p.PaddingBottom = UDim.new(0, b or t or 0)
	p.PaddingLeft = UDim.new(0, l or r or t or 0)
	p.Parent = parent
	return p
end

local function formatStep(val, step)
	if step and step < 1 then
		local dec = math.max(1, math.ceil(-math.log10(step)))
		return string.format("%." .. tostring(dec) .. "f", val)
	end
	return tostring(math.floor(val + 0.5))
end

function MoraUI:SetFont(fontPath)
	if type(fontPath) == "string" and fontPath ~= "" then
		ACTIVE_FONT_PATH = fontPath
	end
end

-- =====================================================================
-- SHARP 2PX STACKED TOAST NOTIFICATIONS
-- =====================================================================
local notifyGui = nil
local notifyStack = nil

local function ensureNotifyStack()
	if notifyGui and notifyGui.Parent then
		return notifyStack
	end
	local parent = getGuiParent()
	pcall(function()
		local old = parent:FindFirstChild("MoraUI_Notifications")
		if old then old:Destroy() end
	end)

	local sg = Instance.new("ScreenGui")
	sg.Name = "MoraUI_Notifications"
	sg.IgnoreGuiInset = true
	sg.ResetOnSpawn = false
	sg.DisplayOrder = 999960
	sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	sg.Parent = parent

	local stack = Instance.new("Frame")
	stack.Name = "ToastStack"
	stack.AnchorPoint = Vector2.new(1, 1)
	stack.Position = UDim2.new(1, -20, 1, -20)
	stack.Size = UDim2.fromOffset(380, 0)
	stack.AutomaticSize = Enum.AutomaticSize.Y
	stack.BackgroundTransparency = 1
	stack.Parent = sg

	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	layout.Padding = UDim.new(0, 8)
	layout.Parent = stack

	notifyGui = sg
	notifyStack = stack
	return stack
end

function MoraUI:Notify(opts)
	if type(opts) ~= "table" then return end
	local title = tostring(opts.Title or "Mora Hub")
	local content = tostring(opts.Content or opts.Desc or "")
	local duration = tonumber(opts.Duration) or 3.8
	local iconName = opts.Icon
	local accent = CurrentTheme.Accent

	if opts.Type == "success" or iconName == "check" or iconName == "sprout" then
		accent = CurrentTheme.Success
	elseif opts.Type == "warning" or iconName == "bell" then
		accent = CurrentTheme.Warning
	elseif opts.Type == "error" or opts.Type == "danger" or iconName == "trash-2" then
		accent = CurrentTheme.Danger
	elseif typeof(opts.Color) == "Color3" then
		accent = opts.Color
	end

	local stack = ensureNotifyStack()

	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 0)
	holder.AutomaticSize = Enum.AutomaticSize.Y
	holder.BackgroundTransparency = 1
	holder.Parent = stack

	local toast = Instance.new("Frame")
	toast.Position = UDim2.fromOffset(48, 0)
	toast.Size = UDim2.new(1, 0, 0, 0)
	toast.AutomaticSize = Enum.AutomaticSize.Y
	toast.BackgroundColor3 = Color3.fromHex("#0E1420")
	toast.BackgroundTransparency = 1
	toast.BorderSizePixel = 0
	toast.ClipsDescendants = true
	toast.Parent = holder
	addCorner(toast, DEFAULT_RADIUS)
	local stroke = addStroke(toast, accent, 1, 1)

	local leftBar = Instance.new("Frame")
	leftBar.Size = UDim2.new(0, 3, 1, 0)
	leftBar.BackgroundColor3 = accent
	leftBar.BorderSizePixel = 0
	leftBar.Parent = toast

	local body = Instance.new("Frame")
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.BackgroundTransparency = 1
	body.Parent = toast
	addPadding(body, 11, 14, 14, 14)

	local badge = Instance.new("Frame")
	badge.Size = UDim2.fromOffset(32, 32)
	badge.BackgroundColor3 = accent
	badge.BackgroundTransparency = 0.85
	badge.BorderSizePixel = 0
	badge.Parent = body
	addCorner(badge, 1)
	addStroke(badge, accent, 1, 0.65)

	local bi = makeIcon(badge, iconName, 16, accent, "info")
	bi.AnchorPoint = Vector2.new(0.5, 0.5)
	bi.Position = UDim2.fromScale(0.5, 0.5)

	local textCol = Instance.new("Frame")
	textCol.Position = UDim2.fromOffset(42, 0)
	textCol.Size = UDim2.new(1, -42, 0, 0)
	textCol.AutomaticSize = Enum.AutomaticSize.Y
	textCol.BackgroundTransparency = 1
	textCol.Parent = body

	local tl = Instance.new("UIListLayout")
	tl.SortOrder = Enum.SortOrder.LayoutOrder
	tl.Padding = UDim.new(0, 3)
	tl.Parent = textCol

	local titleLbl = Instance.new("TextLabel")
	titleLbl.LayoutOrder = 1
	titleLbl.Size = UDim2.new(1, 0, 0, 0)
	titleLbl.AutomaticSize = Enum.AutomaticSize.Y
	titleLbl.BackgroundTransparency = 1
	titleLbl.FontFace = makeFont(Enum.FontWeight.Bold)
	titleLbl.Text = title
	titleLbl.TextSize = 18
	titleLbl.TextColor3 = CurrentTheme.Text
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.TextWrapped = true
	titleLbl.LineHeight = 1.15
	titleLbl.Parent = textCol

	if content ~= "" then
		local descLbl = Instance.new("TextLabel")
		descLbl.LayoutOrder = 2
		descLbl.Size = UDim2.new(1, 0, 0, 0)
		descLbl.AutomaticSize = Enum.AutomaticSize.Y
		descLbl.BackgroundTransparency = 1
		descLbl.FontFace = makeFont(Enum.FontWeight.Regular)
		descLbl.Text = content
		descLbl.TextSize = 16
		descLbl.TextColor3 = CurrentTheme.TextSecondary
		descLbl.TextXAlignment = Enum.TextXAlignment.Left
		descLbl.TextWrapped = true
		descLbl.LineHeight = 1.2
		descLbl.Parent = textCol
	end

	local progBg = Instance.new("Frame")
	progBg.AnchorPoint = Vector2.new(0, 1)
	progBg.Position = UDim2.new(0, 0, 1, 0)
	progBg.Size = UDim2.new(1, 0, 0, 2)
	progBg.BackgroundColor3 = CurrentTheme.InputBg
	progBg.BorderSizePixel = 0
	progBg.Parent = toast

	local progFill = Instance.new("Frame")
	progFill.Size = UDim2.fromScale(1, 1)
	progFill.BackgroundColor3 = accent
	progFill.BorderSizePixel = 0
	progFill.Parent = progBg

	tween(toast, 0.28, { Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 0.04 }, Enum.EasingStyle.Back)
	tween(stroke, 0.24, { Transparency = 0.45 })
	tween(progFill, duration, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)

	local closed = false
	local function dismiss()
		if closed then return end
		closed = true
		tween(toast, 0.22, { Position = UDim2.fromOffset(52, 0), BackgroundTransparency = 1 })
		tween(stroke, 0.18, { Transparency = 1 })
		for _, d in ipairs(toast:GetDescendants()) do
			if d:IsA("TextLabel") then
				tween(d, 0.16, { TextTransparency = 1 })
			elseif d:IsA("ImageLabel") then
				tween(d, 0.16, { ImageTransparency = 1 })
			elseif d:IsA("Frame") then
				tween(d, 0.16, { BackgroundTransparency = 1 })
			end
		end
		task.delay(0.24, function()
			if holder and holder.Parent then holder:Destroy() end
		end)
	end

	local click = Instance.new("TextButton")
	click.Size = UDim2.fromScale(1, 1)
	click.BackgroundTransparency = 1
	click.Text = ""
	click.ZIndex = 10
	click.Parent = toast
	click.MouseButton1Click:Connect(dismiss)
	task.delay(duration, dismiss)
end

-- =====================================================================
-- CONTAINER BUILDER (ALL 2026 CYBER-BOX MODULAR COMPONENTS)
-- =====================================================================
local function attachContainer(obj, parentFrame, windowRef)
	local nextOrder = 0
	local function getOrder()
		nextOrder += 1
		return nextOrder
	end

	-- -----------------------------------------------------------------
	-- 1. SECTION HEADER ([|] CODE  Title ─────────)
	-- -----------------------------------------------------------------
	function obj:SectionTitle(code, title)
		local row = Instance.new("Frame")
		row.Name = "SectionTitle"
		row.LayoutOrder = getOrder()
		row.Size = UDim2.new(1, 0, 0, 30)
		row.BackgroundTransparency = 1
		row.ClipsDescendants = true
		row.Parent = parentFrame

		local hl = Instance.new("UIListLayout")
		hl.SortOrder = Enum.SortOrder.LayoutOrder
		hl.FillDirection = Enum.FillDirection.Horizontal
		hl.VerticalAlignment = Enum.VerticalAlignment.Center
		hl.Padding = UDim.new(0, 10)
		hl.Parent = row

		local bar = Instance.new("Frame")
		bar.LayoutOrder = 1
		bar.Size = UDim2.fromOffset(3, 18)
		bar.BackgroundColor3 = CurrentTheme.Accent
		bar.BorderSizePixel = 0
		bar.Parent = row

		if code and code ~= "" then
			local cLbl = Instance.new("TextLabel")
			cLbl.LayoutOrder = 2
			cLbl.Size = UDim2.new(0, 0, 1, 0)
			cLbl.AutomaticSize = Enum.AutomaticSize.X
			cLbl.BackgroundTransparency = 1
			cLbl.FontFace = makeFont(Enum.FontWeight.Bold)
			cLbl.Text = string.upper(tostring(code))
			cLbl.TextSize = 14
			cLbl.TextColor3 = CurrentTheme.Accent
			cLbl.Parent = row
		end

		local tLbl = Instance.new("TextLabel")
		tLbl.LayoutOrder = 3
		tLbl.Size = UDim2.new(0, 0, 1, 0)
		tLbl.AutomaticSize = Enum.AutomaticSize.X
		tLbl.BackgroundTransparency = 1
		tLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		tLbl.Text = tostring(title or "")
		tLbl.TextSize = 19
		tLbl.TextColor3 = CurrentTheme.Text
		tLbl.Parent = row

		local line = Instance.new("Frame")
		line.LayoutOrder = 4
		line.Size = UDim2.new(1, -280, 0, 1)
		line.BackgroundColor3 = CurrentTheme.Border
		line.BackgroundTransparency = 0.25
		line.BorderSizePixel = 0
		line.Parent = row
		pcall(function()
			local flex = Instance.new("UIFlexItem")
			flex.FlexMode = Enum.UIFlexMode.Fill
			flex.Parent = line
		end)
		local lg = Instance.new("UIGradient")
		lg.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		})
		lg.Parent = line

		return row
	end

	-- -----------------------------------------------------------------
	-- 2. SYMMETRICAL MULTI-COLUMN ROW (2-COL OR 4-COL MODULAR GRID)
	-- -----------------------------------------------------------------
	function obj:Row(columns, gapPx)
		local cols = math.max(1, tonumber(columns) or 2)
		local gap = tonumber(gapPx) or 10

		local rowFrame = Instance.new("Frame")
		rowFrame.Name = "GridRow"
		rowFrame.LayoutOrder = getOrder()
		rowFrame.Size = UDim2.new(1, 0, 0, 0)
		rowFrame.AutomaticSize = Enum.AutomaticSize.Y
		rowFrame.BackgroundTransparency = 1
		rowFrame.Parent = parentFrame

		local rowObj = { _isGridRow = true, _cols = cols }

		function rowObj._relayout()
			local items = {}
			for _, ch in ipairs(rowFrame:GetChildren()) do
				if ch:IsA("GuiObject") then
					table.insert(items, ch)
				end
			end
			table.sort(items, function(a, b)
				return a.LayoutOrder < b.LayoutOrder
			end)
			local n = math.max(cols, #items)
			for i, it in ipairs(items) do
				it.Size = UDim2.new(1 / n, -gap * (n - 1) / n, it.Size.Y.Scale, it.Size.Y.Offset)
				it.Position = UDim2.new((i - 1) / n, (i - 1) * gap / n, 0, 0)
			end
		end

		attachContainer(rowObj, rowFrame, windowRef)
		return rowObj
	end

	-- -----------------------------------------------------------------
	-- 3. HERO AUTO-ENGINE BANNER (POWER BUTTON + MODE + SEA ZONE)
	-- -----------------------------------------------------------------
	function obj:HeroBanner(opts)
		opts = opts or {}
		local state = opts.Enabled == true
		local onToggle = opts.OnToggle
		local modeVal = opts.ModeValue or "boat"
		local onModeChange = opts.OnModeChange
		local zones = opts.Zones or {}
		local selectedZone = opts.ZoneValue or zones[1] or ""
		local onZoneChange = opts.OnZoneChange

		local card = Instance.new("Frame")
		card.Name = "HeroBanner"
		card.LayoutOrder = getOrder()
		card.Size = UDim2.new(1, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		card.BorderSizePixel = 0
		card.ClipsDescendants = true
		card.Parent = parentFrame
		addCorner(card, DEFAULT_RADIUS)
		local cardGrad = addGradient(
			card,
			if state then Color3.fromHex("#13283E") else CurrentTheme.CardBg,
			CurrentTheme.WindowBg,
			135
		)
		local cardStroke = addStroke(card, if state then CurrentTheme.AccentMid else CurrentTheme.Border, 1, if state then 0.2 else 0.1)

		-- Top luminous hairline
		local topLine = Instance.new("Frame")
		topLine.Size = UDim2.new(1, 0, 0, 2)
		topLine.BackgroundColor3 = CurrentTheme.Accent
		topLine.BackgroundTransparency = if state then 0 else 1
		topLine.BorderSizePixel = 0
		topLine.Parent = card

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = card
		addPadding(inner, 15, 18, 15, 18)

		local vLayout = Instance.new("UIListLayout")
		vLayout.SortOrder = Enum.SortOrder.LayoutOrder
		vLayout.Padding = UDim.new(0, 13)
		vLayout.Parent = inner

		-- Top Row: Status + Title + Big Tactile Power Button
		local topRow = Instance.new("Frame")
		topRow.LayoutOrder = 1
		topRow.Size = UDim2.new(1, 0, 0, 82)
		topRow.BackgroundTransparency = 1
		topRow.Parent = inner

		local tagLbl = Instance.new("TextLabel")
		tagLbl.Position = UDim2.fromOffset(0, 0)
		tagLbl.Size = UDim2.new(1, -192, 0, 20)
		tagLbl.BackgroundTransparency = 1
		tagLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		tagLbl.Text = if state then "● AUTO ENGINE ACTIVE" else "○ ENGINE STANDBY"
		tagLbl.TextSize = 14
		tagLbl.TextColor3 = if state then CurrentTheme.Accent else CurrentTheme.TextMuted
		tagLbl.TextXAlignment = Enum.TextXAlignment.Left
		tagLbl.Parent = topRow

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Position = UDim2.fromOffset(0, 21)
		titleLbl.Size = UDim2.new(1, -192, 0, 34)
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		titleLbl.Text = tostring(opts.Title or "บอทตกปลาออโต้")
		titleLbl.TextSize = 26
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
		titleLbl.Parent = topRow

		local subLbl = Instance.new("TextLabel")
		subLbl.Position = UDim2.fromOffset(0, 57)
		subLbl.Size = UDim2.new(1, -192, 0, 24)
		subLbl.BackgroundTransparency = 1
		subLbl.FontFace = makeFont(Enum.FontWeight.Medium)
		subLbl.Text = tostring(opts.Subtitle or "")
		subLbl.TextSize = 18
		subLbl.TextColor3 = CurrentTheme.TextSecondary
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.TextTruncate = Enum.TextTruncate.AtEnd
		subLbl.Parent = topRow

		-- Big Tactile Power CTA Button
		local pwrBtn = Instance.new("TextButton")
		pwrBtn.AnchorPoint = Vector2.new(1, 0.5)
		pwrBtn.Position = UDim2.new(1, 0, 0.5, 0)
		pwrBtn.Size = UDim2.fromOffset(178, 50)
		pwrBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		pwrBtn.BorderSizePixel = 0
		pwrBtn.Text = ""
		pwrBtn.AutoButtonColor = false
		pwrBtn.Parent = topRow
		addCorner(pwrBtn, DEFAULT_RADIUS)
		local pwrGrad = addGradient(
			pwrBtn,
			if state then CurrentTheme.AccentMid else Color3.fromHex("#1A2233"),
			if state then CurrentTheme.AccentDeep else Color3.fromHex("#121826"),
			135
		)
		local pwrStroke = addStroke(pwrBtn, if state then CurrentTheme.Accent else CurrentTheme.BorderStrong, 1.2, if state then 0.1 else 0.25)

		local pwrScale = Instance.new("UIScale")
		pwrScale.Scale = 1
		pwrScale.Parent = pwrBtn

		local pwrInner = Instance.new("Frame")
		pwrInner.Size = UDim2.fromScale(1, 1)
		pwrInner.BackgroundTransparency = 1
		pwrInner.Parent = pwrBtn

		local pwrList = Instance.new("UIListLayout")
		pwrList.SortOrder = Enum.SortOrder.LayoutOrder
		pwrList.FillDirection = Enum.FillDirection.Horizontal
		pwrList.HorizontalAlignment = Enum.HorizontalAlignment.Center
		pwrList.VerticalAlignment = Enum.VerticalAlignment.Center
		pwrList.Padding = UDim.new(0, 9)
		pwrList.Parent = pwrInner

		local pwrIcon = makeIcon(pwrInner, "power", 19, Color3.fromRGB(255, 255, 255), "power")
		pwrIcon.LayoutOrder = 1
		local pwrLbl = Instance.new("TextLabel")
		pwrLbl.LayoutOrder = 2
		pwrLbl.Size = UDim2.new(0, 0, 1, 0)
		pwrLbl.AutomaticSize = Enum.AutomaticSize.X
		pwrLbl.BackgroundTransparency = 1
		pwrLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		pwrLbl.Text = if state then (opts.ActiveLabel or "ทำงานอยู่") else (opts.InactiveLabel or "เริ่มฟาร์ม")
		pwrLbl.TextSize = 19
		pwrLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
		pwrLbl.Parent = pwrInner

		pwrBtn.MouseEnter:Connect(function()
			tween(pwrScale, 0.14, { Scale = 1.03 }, Enum.EasingStyle.Back)
		end)
		pwrBtn.MouseLeave:Connect(function()
			tween(pwrScale, 0.14, { Scale = 1 })
		end)
		pwrBtn.MouseButton1Down:Connect(function()
			tween(pwrScale, 0.08, { Scale = 0.95 })
		end)
		pwrBtn.MouseButton1Up:Connect(function()
			tween(pwrScale, 0.14, { Scale = 1.03 }, Enum.EasingStyle.Back)
		end)

		-- Divider line
		local div = Instance.new("Frame")
		div.LayoutOrder = 2
		div.Size = UDim2.new(1, 0, 0, 1)
		div.BackgroundColor3 = CurrentTheme.Border
		div.BackgroundTransparency = 0.35
		div.BorderSizePixel = 0
		div.Parent = inner

		-- Bottom Split Controls: Mode Segmented (42%) + Sea Zone Dropdown (58%)
		local ctrlRow = Instance.new("Frame")
		ctrlRow.LayoutOrder = 3
		ctrlRow.Size = UDim2.new(1, 0, 0, 0)
		ctrlRow.AutomaticSize = Enum.AutomaticSize.Y
		ctrlRow.BackgroundTransparency = 1
		ctrlRow.Parent = inner

		local leftPane = Instance.new("Frame")
		leftPane.Size = UDim2.new(0.42, -6, 0, 0)
		leftPane.AutomaticSize = Enum.AutomaticSize.Y
		leftPane.BackgroundTransparency = 1
		leftPane.Parent = ctrlRow
		local leftList = Instance.new("UIListLayout")
		leftList.SortOrder = Enum.SortOrder.LayoutOrder
		leftList.Parent = leftPane

		local rightPane = Instance.new("Frame")
		rightPane.Position = UDim2.new(0.42, 6, 0, 0)
		rightPane.Size = UDim2.new(0.58, -6, 0, 0)
		rightPane.AutomaticSize = Enum.AutomaticSize.Y
		rightPane.BackgroundTransparency = 1
		rightPane.Parent = ctrlRow
		local rightList = Instance.new("UIListLayout")
		rightList.SortOrder = Enum.SortOrder.LayoutOrder
		rightList.Parent = rightPane

		local leftHost = {}
		attachContainer(leftHost, leftPane, windowRef)
		local segCtrl = leftHost:Segmented({
			Label = "โหมดฟาร์ม",
			Value = modeVal,
			Options = opts.ModeOptions or {
				{ Value = "boat", Label = "ฟาร์มเรือ" },
				{ Value = "land", Label = "บนฝั่ง" },
			},
			Callback = function(v)
				modeVal = v
				if type(onModeChange) == "function" then
					onModeChange(v)
				end
			end,
		})

		local rightHost = {}
		attachContainer(rightHost, rightPane, windowRef)
		local zoneDrop = rightHost:Dropdown({
			Label = "โซนตกปลาทะเล",
			Values = zones,
			Value = selectedZone,
			Callback = function(sel)
				selectedZone = sel
				if type(onZoneChange) == "function" then
					onZoneChange(sel)
				end
			end,
		})

		local function applyBannerVisual(animated)
			tagLbl.Text = if state then "● AUTO ENGINE ACTIVE" else "○ ENGINE STANDBY"
			tagLbl.TextColor3 = if state then CurrentTheme.Accent else CurrentTheme.TextMuted
			pwrLbl.Text = if state then (opts.ActiveLabel or "ทำงานอยู่") else (opts.InactiveLabel or "เริ่มฟาร์ม")
			cardGrad.Color = ColorSequence.new(
				if state then Color3.fromHex("#13283E") else CurrentTheme.CardBg,
				CurrentTheme.WindowBg
			)
			pwrGrad.Color = ColorSequence.new(
				if state then CurrentTheme.AccentMid else Color3.fromHex("#1A2233"),
				if state then CurrentTheme.AccentDeep else Color3.fromHex("#121826")
			)
			if animated then
				tween(topLine, 0.22, { BackgroundTransparency = if state then 0 else 1 })
				tween(cardStroke, 0.22, { Color = if state then CurrentTheme.AccentMid else CurrentTheme.Border, Transparency = if state then 0.2 else 0.1 })
				tween(pwrStroke, 0.2, { Color = if state then CurrentTheme.Accent else CurrentTheme.BorderStrong })
			else
				topLine.BackgroundTransparency = if state then 0 else 1
				cardStroke.Color = if state then CurrentTheme.AccentMid else CurrentTheme.Border
				pwrStroke.Color = if state then CurrentTheme.Accent else CurrentTheme.BorderStrong
			end
		end

		local handle = {}
		function handle:Set(newState, silent)
			state = (newState == true)
			applyBannerVisual(true)
			if not silent and type(onToggle) == "function" then
				task.spawn(onToggle, state)
			end
		end
		handle.SetEnabled = handle.Set
		function handle:SetTitle(t) titleLbl.Text = tostring(t or "") end
		function handle:SetSubtitle(s) subLbl.Text = tostring(s or "") end
		function handle:SelectZone(z, silent) zoneDrop:Select(z, silent) end
		function handle:SetMode(m, silent) segCtrl:Set(m, silent) end
		function handle:Get() return state end

		pwrBtn.MouseButton1Click:Connect(function()
			handle:Set(not state, false)
		end)

		return handle
	end

	-- -----------------------------------------------------------------
	-- 4. 2x2 GLOWING STAT TILES (WITH SHIMMER PROGRESS BARS)
	-- -----------------------------------------------------------------
	function obj:StatGrid(cardsConfig, cols)
		local cards = cardsConfig or {}
		local numCols = tonumber(cols) or 2
		local gap = 10

		local gridHolder = Instance.new("Frame")
		gridHolder.Name = "StatGrid"
		gridHolder.LayoutOrder = getOrder()
		gridHolder.Size = UDim2.new(1, 0, 0, 0)
		gridHolder.AutomaticSize = Enum.AutomaticSize.Y
		gridHolder.BackgroundTransparency = 1
		gridHolder.Parent = parentFrame

		local vList = Instance.new("UIListLayout")
		vList.SortOrder = Enum.SortOrder.LayoutOrder
		vList.Padding = UDim.new(0, gap)
		vList.Parent = gridHolder

		local handles = {}
		local byId = {}

		local totalRows = math.ceil(#cards / numCols)
		for r = 1, totalRows do
			local rowF = Instance.new("Frame")
			rowF.LayoutOrder = r
			rowF.Size = UDim2.new(1, 0, 0, 114)
			rowF.BackgroundTransparency = 1
			rowF.Parent = gridHolder

			for c = 1, numCols do
				local idx = (r - 1) * numCols + c
				local cfg = cards[idx]
				if not cfg then break end

				local accent = cfg.AccentColor or CurrentTheme.Accent
				local card = Instance.new("Frame")
				card.Name = "Stat_" .. tostring(cfg.Id or idx)
				card.Size = UDim2.new(1 / numCols, -gap * (numCols - 1) / numCols, 1, 0)
				card.Position = UDim2.new((c - 1) / numCols, (c - 1) * gap / numCols, 0, 0)
				card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				card.BorderSizePixel = 0
				card.ClipsDescendants = true
				card.Parent = rowF
				addCorner(card, DEFAULT_RADIUS)
				addGradient(card, CurrentTheme.CardBg, CurrentTheme.CardBgEnd, 145)
				local stroke = addStroke(card, CurrentTheme.Border, 1, 0.12)

				-- Top accent hairline + corner tick
				local topLine = Instance.new("Frame")
				topLine.Size = UDim2.new(1, 0, 0, 2)
				topLine.BackgroundColor3 = accent
				topLine.BorderSizePixel = 0
				topLine.Parent = card
				local tlGrad = Instance.new("UIGradient")
				tlGrad.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(0.65, 0.65),
					NumberSequenceKeypoint.new(1, 1),
				})
				tlGrad.Parent = topLine

				local cornerTick = Instance.new("Frame")
				cornerTick.Size = UDim2.fromOffset(2, 10)
				cornerTick.BackgroundColor3 = accent
				cornerTick.BorderSizePixel = 0
				cornerTick.Parent = card

				local inner = Instance.new("Frame")
				inner.Size = UDim2.fromScale(1, 1)
				inner.BackgroundTransparency = 1
				inner.Parent = card
				addPadding(inner, 12, 16, 12, 16)

				-- Header: Label + Icon Box
				local labelLbl = Instance.new("TextLabel")
				labelLbl.Size = UDim2.new(1, -40, 0, 24)
				labelLbl.BackgroundTransparency = 1
				labelLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
				labelLbl.Text = tostring(cfg.Title or "Metric")
				labelLbl.TextSize = 18
				labelLbl.TextColor3 = CurrentTheme.TextSecondary
				labelLbl.TextXAlignment = Enum.TextXAlignment.Left
				labelLbl.TextTruncate = Enum.TextTruncate.AtEnd
				labelLbl.Parent = inner

				local iconBox = Instance.new("Frame")
				iconBox.AnchorPoint = Vector2.new(1, 0)
				iconBox.Position = UDim2.new(1, 0, 0, 0)
				iconBox.Size = UDim2.fromOffset(32, 32)
				iconBox.BackgroundColor3 = accent
				iconBox.BackgroundTransparency = 0.86
				iconBox.BorderSizePixel = 0
				iconBox.Parent = inner
				addCorner(iconBox, 1)
				local ibStroke = addStroke(iconBox, accent, 1, 0.6)

				local ic = makeIcon(iconBox, cfg.Icon, 17, accent, "activity")
				ic.AnchorPoint = Vector2.new(0.5, 0.5)
				ic.Position = UDim2.fromScale(0.5, 0.5)

				-- Value + Right-Aligned Subtext
				local valLbl = Instance.new("TextLabel")
				valLbl.Position = UDim2.fromOffset(0, 32)
				valLbl.Size = UDim2.new(0.46, 0, 0, 40)
				valLbl.BackgroundTransparency = 1
				valLbl.FontFace = makeFont(Enum.FontWeight.Bold)
				valLbl.Text = tostring(cfg.Value or "-")
				valLbl.TextSize = 34
				valLbl.TextColor3 = CurrentTheme.Text
				valLbl.TextXAlignment = Enum.TextXAlignment.Left
				valLbl.TextTruncate = Enum.TextTruncate.AtEnd
				valLbl.Parent = inner

				local subLbl = Instance.new("TextLabel")
				subLbl.Position = UDim2.new(0.44, 4, 0, 42)
				subLbl.Size = UDim2.new(0.56, -4, 0, 24)
				subLbl.BackgroundTransparency = 1
				subLbl.FontFace = makeFont(Enum.FontWeight.Medium)
				subLbl.Text = tostring(cfg.Subtext or "")
				subLbl.TextSize = 16
				subLbl.TextColor3 = CurrentTheme.TextSecondary
				subLbl.TextXAlignment = Enum.TextXAlignment.Right
				subLbl.TextTruncate = Enum.TextTruncate.AtEnd
				subLbl.Parent = inner

				-- Shimmer Progress Bar
				local progTrack = Instance.new("Frame")
				progTrack.AnchorPoint = Vector2.new(0, 1)
				progTrack.Position = UDim2.new(0, 0, 1, 0)
				progTrack.Size = UDim2.new(1, 0, 0, 5)
				progTrack.BackgroundColor3 = CurrentTheme.InputBg
				progTrack.BorderSizePixel = 0
				progTrack.Visible = cfg.Progress ~= nil
				progTrack.Parent = inner

				local progFill = Instance.new("Frame")
				progFill.Size = UDim2.fromScale(math.clamp(tonumber(cfg.Progress) or 0, 0, 1), 1)
				progFill.BackgroundColor3 = accent
				progFill.BorderSizePixel = 0
				progFill.ClipsDescendants = true
				progFill.Parent = progTrack

				-- Shimmer light sweep on progress bar
				local shimmer = Instance.new("Frame")
				shimmer.Size = UDim2.new(0.45, 0, 1, 0)
				shimmer.Position = UDim2.fromScale(-0.5, 0)
				shimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				shimmer.BackgroundTransparency = 0.55
				shimmer.BorderSizePixel = 0
				shimmer.Parent = progFill
				local shGrad = Instance.new("UIGradient")
				shGrad.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.5, 0.2),
					NumberSequenceKeypoint.new(1, 1),
				})
				shGrad.Parent = shimmer

				task.spawn(function()
					while not windowRef._destroyed and shimmer and shimmer.Parent do
						shimmer.Position = UDim2.fromScale(-0.5, 0)
						tween(shimmer, 1.4, { Position = UDim2.fromScale(1.2, 0) }, Enum.EasingStyle.Sine)
						task.wait(2.4)
					end
				end)

				card.MouseEnter:Connect(function()
					tween(stroke, 0.16, { Color = accent, Transparency = 0.2 })
				end)
				card.MouseLeave:Connect(function()
					tween(stroke, 0.16, { Color = CurrentTheme.Border, Transparency = 0.12 })
				end)

				local h = {}
				function h:SetTitle(t) labelLbl.Text = tostring(t or "") end
				function h:SetValue(v) valLbl.Text = tostring(v or "-") end
				function h:SetSubtext(s) subLbl.Text = tostring(s or "") end
				function h:SetProgress(p)
					if p == nil then
						progTrack.Visible = false
					else
						progTrack.Visible = true
						tween(progFill, 0.28, { Size = UDim2.fromScale(math.clamp(tonumber(p) or 0, 0, 1), 1) })
					end
				end
				function h:SetColor(col)
					if typeof(col) == "Color3" then
						accent = col
						tween(topLine, 0.22, { BackgroundColor3 = col })
						tween(cornerTick, 0.22, { BackgroundColor3 = col })
						tween(iconBox, 0.22, { BackgroundColor3 = col })
						tween(ibStroke, 0.22, { Color = col })
						tween(ic, 0.22, { ImageColor3 = col })
						tween(progFill, 0.22, { BackgroundColor3 = col })
					end
				end
				function h:Update(data)
					if type(data) ~= "table" then return end
					if data.Title ~= nil then self:SetTitle(data.Title) end
					if data.Value ~= nil then self:SetValue(data.Value) end
					if data.Subtext ~= nil then self:SetSubtext(data.Subtext) end
					if data.Progress ~= nil then self:SetProgress(data.Progress) end
					if data.AccentColor ~= nil then self:SetColor(data.AccentColor) end
				end

				table.insert(handles, h)
				if cfg.Id then byId[cfg.Id] = h end
			end
		end

		local ctrl = {}
		function ctrl:Update(id, data)
			local h = byId[id] or handles[id]
			if h then h:Update(data) end
		end
		return ctrl
	end

	-- -----------------------------------------------------------------
	-- 5. SLEEK 1-AXIS HORIZONTAL BOX TOGGLE CARD
	-- -----------------------------------------------------------------
	function obj:ToggleTile(opts)
		opts = opts or {}
		local state = opts.Value == true
		local callback = opts.Callback
		local tagText = opts.Tag

		local card = Instance.new("TextButton")
		card.Name = "ToggleTile"
		card.LayoutOrder = getOrder()
		card.Size = UDim2.new(1, 0, 0, 76)
		card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		card.BorderSizePixel = 0
		card.Text = ""
		card.AutoButtonColor = false
		card.ClipsDescendants = true
		card.Parent = parentFrame
		addCorner(card, DEFAULT_RADIUS)
		local cardGrad = addGradient(
			card,
			if state then CurrentTheme.AccentTint else CurrentTheme.CardBg,
			CurrentTheme.CardBgEnd,
			130
		)
		local cardStroke = addStroke(card, if state then CurrentTheme.AccentMid else CurrentTheme.Border, 1, if state then 0.28 else 0.15)

		-- Animated Left Rail
		local leftRail = Instance.new("Frame")
		leftRail.AnchorPoint = Vector2.new(0, 0.5)
		leftRail.Position = UDim2.new(0, 0, 0.5, 0)
		leftRail.Size = if state then UDim2.new(0, 3, 1, -12) else UDim2.new(0, 3, 0, 0)
		leftRail.BackgroundColor3 = CurrentTheme.Accent
		leftRail.BackgroundTransparency = if state then 0 else 1
		leftRail.BorderSizePixel = 0
		leftRail.Parent = card

		local inner = Instance.new("Frame")
		inner.Size = UDim2.fromScale(1, 1)
		inner.BackgroundTransparency = 1
		inner.Parent = card
		addPadding(inner, 0, 14, 0, 14)

		-- Left Icon Box (36x36)
		local iconBox = Instance.new("Frame")
		iconBox.AnchorPoint = Vector2.new(0, 0.5)
		iconBox.Position = UDim2.new(0, 0, 0.5, 0)
		iconBox.Size = UDim2.fromOffset(36, 36)
		iconBox.BackgroundColor3 = if state then CurrentTheme.AccentMid else CurrentTheme.InputBg
		iconBox.BackgroundTransparency = if state then 0.82 else 0.08
		iconBox.BorderSizePixel = 0
		iconBox.Parent = inner
		addCorner(iconBox, 1)
		local ibStroke = addStroke(iconBox, if state then CurrentTheme.Accent else CurrentTheme.Border, 1, if state then 0.45 else 0.35)

		local iconImg = makeIcon(iconBox, opts.Icon, 18, if state then CurrentTheme.Accent else CurrentTheme.TextMuted, "power")
		iconImg.AnchorPoint = Vector2.new(0.5, 0.5)
		iconImg.Position = UDim2.fromScale(0.5, 0.5)

		-- Center Title + Live Dot Status
		local titleLbl = Instance.new("TextLabel")
		titleLbl.Position = UDim2.fromOffset(48, if tagText then 13 else 25)
		titleLbl.Size = UDim2.new(1, -108, 0, 26)
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "Toggle")
		titleLbl.TextSize = 18
		titleLbl.TextColor3 = if state then CurrentTheme.Text else CurrentTheme.TextSecondary
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
		titleLbl.Parent = inner

		local statusDot = nil
		local statusLbl = nil
		if tagText then
			statusDot = Instance.new("Frame")
			statusDot.Position = UDim2.fromOffset(48, 48)
			statusDot.Size = UDim2.fromOffset(7, 7)
			statusDot.BackgroundColor3 = if state then CurrentTheme.Accent else Color3.fromHex("#475569")
			statusDot.BorderSizePixel = 0
			statusDot.Parent = inner

			statusLbl = Instance.new("TextLabel")
			statusLbl.Position = UDim2.fromOffset(60, 41)
			statusLbl.Size = UDim2.new(1, -120, 0, 22)
			statusLbl.BackgroundTransparency = 1
			statusLbl.FontFace = makeFont(Enum.FontWeight.Medium)
			statusLbl.Text = (if state then "เปิดอยู่ · " else "ปิด · ") .. tostring(tagText)
			statusLbl.TextSize = 15
			statusLbl.TextColor3 = if state then CurrentTheme.Accent else CurrentTheme.TextMuted
			statusLbl.TextXAlignment = Enum.TextXAlignment.Left
			statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
			statusLbl.Parent = inner
		end

		-- Right: Proportional 48x26 Sharp Box Switch
		local track = Instance.new("Frame")
		track.AnchorPoint = Vector2.new(1, 0.5)
		track.Position = UDim2.new(1, 0, 0.5, 0)
		track.Size = UDim2.fromOffset(48, 26)
		track.BackgroundColor3 = if state then CurrentTheme.AccentDeep else CurrentTheme.SwitchOff
		track.BorderSizePixel = 0
		track.Parent = inner
		addCorner(track, DEFAULT_RADIUS)
		local trackStroke = addStroke(track, if state then CurrentTheme.Accent else CurrentTheme.BorderStrong, 1, if state then 0.1 else 0.35)

		local knob = Instance.new("Frame")
		knob.AnchorPoint = Vector2.new(0, 0.5)
		knob.Position = if state then UDim2.new(1, -22, 0.5, 0) else UDim2.new(0, 4, 0.5, 0)
		knob.Size = UDim2.fromOffset(18, 18)
		knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		knob.BorderSizePixel = 0
		knob.Parent = track
		addCorner(knob, 1)

		local function render(anim)
			cardGrad.Color = ColorSequence.new(
				if state then CurrentTheme.AccentTint else CurrentTheme.CardBg,
				CurrentTheme.CardBgEnd
			)
			if statusLbl and statusDot then
				statusLbl.Text = (if state then "เปิดอยู่ · " else "ปิด · ") .. tostring(tagText)
				statusLbl.TextColor3 = if state then CurrentTheme.Accent else CurrentTheme.TextMuted
				statusDot.BackgroundColor3 = if state then CurrentTheme.Accent else Color3.fromHex("#475569")
			end
			titleLbl.TextColor3 = if state then CurrentTheme.Text else CurrentTheme.TextSecondary

			local kPos = if state then UDim2.new(1, -22, 0.5, 0) else UDim2.new(0, 4, 0.5, 0)
			if anim then
				tween(knob, 0.22, { Position = kPos }, Enum.EasingStyle.Back)
				tween(track, 0.18, { BackgroundColor3 = if state then CurrentTheme.AccentDeep else CurrentTheme.SwitchOff })
				tween(trackStroke, 0.18, { Color = if state then CurrentTheme.Accent else CurrentTheme.BorderStrong, Transparency = if state then 0.1 else 0.35 })
				tween(leftRail, 0.2, { Size = if state then UDim2.new(0, 3, 1, -12) else UDim2.new(0, 3, 0, 0), BackgroundTransparency = if state then 0 else 1 })
				tween(cardStroke, 0.18, { Color = if state then CurrentTheme.AccentMid else CurrentTheme.Border, Transparency = if state then 0.28 else 0.15 })
				tween(iconBox, 0.18, { BackgroundColor3 = if state then CurrentTheme.AccentMid else CurrentTheme.InputBg, BackgroundTransparency = if state then 0.82 else 0.08 })
				tween(ibStroke, 0.18, { Color = if state then CurrentTheme.Accent else CurrentTheme.Border })
				tween(iconImg, 0.18, { ImageColor3 = if state then CurrentTheme.Accent else CurrentTheme.TextMuted })
			else
				knob.Position = kPos
			end
		end

		card.MouseEnter:Connect(function()
			tween(cardStroke, 0.14, { Color = if state then CurrentTheme.Accent else CurrentTheme.BorderStrong, Transparency = 0.05 })
		end)
		card.MouseLeave:Connect(function()
			tween(cardStroke, 0.14, { Color = if state then CurrentTheme.AccentMid else CurrentTheme.Border, Transparency = if state then 0.28 else 0.15 })
		end)

		local handle = {}
		function handle:Set(v, silent)
			state = (v == true)
			render(true)
			if not silent and type(callback) == "function" then
				task.spawn(callback, state)
			end
		end
		function handle:Get() return state end

		card.MouseButton1Click:Connect(function()
			handle:Set(not state, false)
		end)

		if obj._relayout then obj._relayout() end
		return handle
	end
	obj.Toggle = obj.ToggleTile

	-- -----------------------------------------------------------------
	-- 6. MODERN GLOW SLIDER CARD
	-- -----------------------------------------------------------------
	function obj:SliderCard(opts)
		opts = opts or {}
		local vc = opts.Value or {}
		local minV = tonumber(vc.Min or opts.Min) or 0
		local maxV = tonumber(vc.Max or opts.Max) or 100
		local step = tonumber(opts.Step) or 1
		local suffix = tostring(opts.Suffix or "")
		local cur = math.clamp(tonumber(vc.Default or opts.Default) or minV, minV, maxV)
		local callback = opts.Callback

		local card = Instance.new("Frame")
		card.Name = "SliderCard"
		card.LayoutOrder = getOrder()
		card.Size = UDim2.new(1, 0, 0, 78)
		card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		card.BorderSizePixel = 0
		card.Parent = parentFrame
		addCorner(card, DEFAULT_RADIUS)
		addGradient(card, CurrentTheme.CardBg, CurrentTheme.CardBgEnd, 145)
		local stroke = addStroke(card, CurrentTheme.Border, 1, 0.15)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.fromScale(1, 1)
		inner.BackgroundTransparency = 1
		inner.Parent = card
		addPadding(inner, 10, 14, 10, 14)

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -86, 0, 26)
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "Slider")
		titleLbl.TextSize = 18
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
		titleLbl.Parent = inner

		local badge = Instance.new("Frame")
		badge.AnchorPoint = Vector2.new(1, 0)
		badge.Position = UDim2.new(1, 0, 0, 0)
		badge.Size = UDim2.fromOffset(76, 28)
		badge.BackgroundColor3 = CurrentTheme.AccentTint
		badge.BorderSizePixel = 0
		badge.Parent = inner
		addCorner(badge, 1)
		addStroke(badge, CurrentTheme.AccentMid, 1, 0.45)

		local valLbl = Instance.new("TextLabel")
		valLbl.Size = UDim2.fromScale(1, 1)
		valLbl.BackgroundTransparency = 1
		valLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		valLbl.Text = formatStep(cur, step) .. suffix
		valLbl.TextSize = 16
		valLbl.TextColor3 = CurrentTheme.Accent
		valLbl.Parent = badge

		local hit = Instance.new("TextButton")
		hit.AnchorPoint = Vector2.new(0, 1)
		hit.Position = UDim2.new(0, 0, 1, 0)
		hit.Size = UDim2.new(1, 0, 0, 22)
		hit.BackgroundTransparency = 1
		hit.Text = ""
		hit.AutoButtonColor = false
		hit.Parent = inner

		local track = Instance.new("Frame")
		track.AnchorPoint = Vector2.new(0, 0.5)
		track.Position = UDim2.new(0, 0, 0.5, 0)
		track.Size = UDim2.new(1, 0, 0, 6)
		track.BackgroundColor3 = CurrentTheme.InputBg
		track.BorderSizePixel = 0
		track.Parent = hit

		local initA = if maxV > minV then (cur - minV) / (maxV - minV) else 0
		local fill = Instance.new("Frame")
		fill.Size = UDim2.fromScale(math.clamp(initA, 0, 1), 1)
		fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		fill.BorderSizePixel = 0
		fill.Parent = track
		addGradient(fill, CurrentTheme.AccentDeep, CurrentTheme.Accent, 0)

		local thumb = Instance.new("Frame")
		thumb.AnchorPoint = Vector2.new(0.5, 0.5)
		thumb.Position = UDim2.new(math.clamp(initA, 0, 1), 0, 0.5, 0)
		thumb.Size = UDim2.fromOffset(16, 16)
		thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		thumb.BorderSizePixel = 0
		thumb.Parent = track
		addCorner(thumb, 1)
		addStroke(thumb, CurrentTheme.Accent, 2, 0)

		local dragging = false
		local function apply(v, silent)
			local snapped = minV + math.floor(((v - minV) / step) + 0.5) * step
			if step < 1 then
				local m = math.pow(10, math.max(1, math.ceil(-math.log10(step))))
				snapped = math.floor(snapped * m + 0.5) / m
			end
			snapped = math.clamp(snapped, minV, maxV)
			local changed = snapped ~= cur
			cur = snapped
			local a = if maxV > minV then (cur - minV) / (maxV - minV) else 0
			fill.Size = UDim2.fromScale(a, 1)
			thumb.Position = UDim2.new(a, 0, 0.5, 0)
			valLbl.Text = formatStep(cur, step) .. suffix
			if changed and not silent and type(callback) == "function" then
				task.spawn(callback, cur)
			end
		end

		local function fromX(absX)
			local w = math.max(track.AbsoluteSize.X, 1)
			apply(minV + math.clamp((absX - track.AbsolutePosition.X) / w, 0, 1) * (maxV - minV), false)
		end

		hit.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				tween(stroke, 0.14, { Color = CurrentTheme.Accent })
				fromX(inp.Position.X)
			end
		end)
		table.insert(windowRef._connections, UserInputService.InputChanged:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
				fromX(inp.Position.X)
			end
		end))
		table.insert(windowRef._connections, UserInputService.InputEnded:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				tween(stroke, 0.16, { Color = CurrentTheme.Border })
			end
		end))

		if obj._relayout then obj._relayout() end
		local h = {}
		function h:Set(v, silent) if tonumber(v) then apply(tonumber(v), silent) end end
		function h:Get() return cur end
		return h
	end
	obj.Slider = obj.SliderCard

	-- -----------------------------------------------------------------
	-- 7. SEGMENTED CONTROL (GLIDING COBALT BOX)
	-- -----------------------------------------------------------------
	function obj:Segmented(opts)
		opts = opts or {}
		local options = opts.Options or {}
		local current = opts.Value or (options[1] and options[1].Value) or ""
		local callback = opts.Callback

		local wrap = Instance.new("Frame")
		wrap.Name = "Segmented"
		wrap.LayoutOrder = getOrder()
		wrap.Size = UDim2.new(1, 0, 0, if opts.Label then 72 else 46)
		wrap.BackgroundTransparency = 1
		wrap.Parent = parentFrame

		local yOff = 0
		if opts.Label then
			yOff = 26
			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, 0, 0, 22)
			lbl.BackgroundTransparency = 1
			lbl.FontFace = makeFont(Enum.FontWeight.Bold)
			lbl.Text = tostring(opts.Label)
			lbl.TextSize = 16
			lbl.TextColor3 = CurrentTheme.TextSecondary
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Parent = wrap
		end

		local bar = Instance.new("Frame")
		bar.Position = UDim2.fromOffset(0, yOff)
		bar.Size = UDim2.new(1, 0, 0, 46)
		bar.BackgroundColor3 = CurrentTheme.InputBg
		bar.BorderSizePixel = 0
		bar.Parent = wrap
		addCorner(bar, DEFAULT_RADIUS)
		addStroke(bar, CurrentTheme.Border, 1, 0.15)
		addPadding(bar, 3, 3, 3, 3)

		local n = math.max(1, #options)
		local glide = Instance.new("Frame")
		glide.Size = UDim2.new(1 / n, -2, 1, 0)
		glide.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		glide.BorderSizePixel = 0
		glide.ZIndex = 1
		glide.Parent = bar
		addCorner(glide, 1)
		addGradient(glide, CurrentTheme.AccentMid, CurrentTheme.AccentDeep, 135)
		addStroke(glide, CurrentTheme.Accent, 1, 0.3)

		local btns = {}
		local function updateVisual(anim)
			for idx, item in ipairs(btns) do
				local active = (item.val == current)
				item.lbl.TextColor3 = if active then Color3.fromRGB(255, 255, 255) else CurrentTheme.TextMuted
				if active then
					local targetPos = UDim2.new((idx - 1) / n, 1, 0, 0)
					if anim then
						tween(glide, 0.2, { Position = targetPos })
					else
						glide.Position = targetPos
					end
				end
			end
		end

		local handle = {}
		for idx, opt in ipairs(options) do
			local b = Instance.new("TextButton")
			b.Position = UDim2.new((idx - 1) / n, 0, 0, 0)
			b.Size = UDim2.new(1 / n, 0, 1, 0)
			b.BackgroundTransparency = 1
			b.Text = ""
			b.ZIndex = 3
			b.Parent = bar

			local l = Instance.new("TextLabel")
			l.Size = UDim2.fromScale(1, 1)
			l.BackgroundTransparency = 1
			l.FontFace = makeFont(Enum.FontWeight.Bold)
			l.Text = tostring(opt.Label or opt.Value)
			l.TextSize = 17
			l.TextColor3 = CurrentTheme.TextMuted
			l.TextTruncate = Enum.TextTruncate.AtEnd
			l.ZIndex = 4
			l.Parent = b

			b.MouseButton1Click:Connect(function()
				handle:Set(opt.Value, false)
			end)
			table.insert(btns, { val = opt.Value, btn = b, lbl = l })
		end

		updateVisual(false)

		function handle:Set(v, silent)
			current = v
			updateVisual(true)
			if not silent and type(callback) == "function" then
				task.spawn(callback, current)
			end
		end
		function handle:Get() return current end

		if obj._relayout then obj._relayout() end
		return handle
	end

	-- -----------------------------------------------------------------
	-- 8. MODERN DROPDOWN BOX (INLINE DRAWER + ROTATING CHEVRON)
	-- -----------------------------------------------------------------
	function obj:Dropdown(opts)
		opts = opts or {}
		local values = opts.Values or {}
		local selected = opts.Value or values[1] or ""
		local callback = opts.Callback
		local isOpen = false

		local wrap = Instance.new("Frame")
		wrap.Name = "DropdownBox"
		wrap.LayoutOrder = getOrder()
		wrap.Size = UDim2.new(1, 0, 0, 0)
		wrap.AutomaticSize = Enum.AutomaticSize.Y
		wrap.BackgroundTransparency = 1
		wrap.Parent = parentFrame

		local wl = Instance.new("UIListLayout")
		wl.SortOrder = Enum.SortOrder.LayoutOrder
		wl.Padding = UDim.new(0, 4)
		wl.Parent = wrap

		if opts.Label or opts.Title then
			local lbl = Instance.new("TextLabel")
			lbl.LayoutOrder = 1
			lbl.Size = UDim2.new(1, 0, 0, 22)
			lbl.BackgroundTransparency = 1
			lbl.FontFace = makeFont(Enum.FontWeight.Bold)
			lbl.Text = tostring(opts.Label or opts.Title)
			lbl.TextSize = 16
			lbl.TextColor3 = CurrentTheme.TextSecondary
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Parent = wrap
		end

		local selBtn = Instance.new("TextButton")
		selBtn.LayoutOrder = 2
		selBtn.Size = UDim2.new(1, 0, 0, 46)
		selBtn.BackgroundColor3 = CurrentTheme.InputBg
		selBtn.BorderSizePixel = 0
		selBtn.Text = ""
		selBtn.AutoButtonColor = false
		selBtn.Parent = wrap
		addCorner(selBtn, DEFAULT_RADIUS)
		local selStroke = addStroke(selBtn, CurrentTheme.Border, 1, 0.12)

		local selLbl = Instance.new("TextLabel")
		selLbl.Position = UDim2.fromOffset(14, 0)
		selLbl.Size = UDim2.new(1, -40, 1, 0)
		selLbl.BackgroundTransparency = 1
		selLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		selLbl.Text = tostring(selected)
		selLbl.TextSize = 18
		selLbl.TextColor3 = CurrentTheme.Text
		selLbl.TextXAlignment = Enum.TextXAlignment.Left
		selLbl.TextTruncate = Enum.TextTruncate.AtEnd
		selLbl.Parent = selBtn

		local chev = makeIcon(selBtn, "chevron-down", 16, CurrentTheme.TextMuted, "chevron-down")
		chev.AnchorPoint = Vector2.new(1, 0.5)
		chev.Position = UDim2.new(1, -12, 0.5, 0)

		local drawer = Instance.new("Frame")
		drawer.LayoutOrder = 3
		drawer.Size = UDim2.new(1, 0, 0, 0)
		drawer.BackgroundTransparency = 1
		drawer.Visible = false
		drawer.ClipsDescendants = true
		drawer.Parent = wrap

		local scroll = Instance.new("ScrollingFrame")
		scroll.Size = UDim2.fromScale(1, 1)
		scroll.BackgroundColor3 = Color3.fromHex("#070B12")
		scroll.BorderSizePixel = 0
		scroll.ScrollBarThickness = 3
		scroll.ScrollBarImageColor3 = CurrentTheme.AccentMid
		scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
		scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		scroll.Parent = drawer
		addCorner(scroll, DEFAULT_RADIUS)
		addStroke(scroll, CurrentTheme.BorderStrong, 1, 0.25)
		addPadding(scroll, 4, 4, 4, 4)

		local ol = Instance.new("UIListLayout")
		ol.SortOrder = Enum.SortOrder.LayoutOrder
		ol.Padding = UDim.new(0, 2)
		ol.Parent = scroll

		local optBtns = {}
		local handle = {}

		local function setOpen(st)
			isOpen = st
			if isOpen then
				local h = math.min(#values * 40 + 12, 220)
				drawer.Visible = true
				tween(drawer, 0.2, { Size = UDim2.new(1, 0, 0, h) })
				tween(selStroke, 0.16, { Color = CurrentTheme.Accent })
				tween(chev, 0.2, { Rotation = 180, ImageColor3 = CurrentTheme.Accent })
			else
				tween(drawer, 0.16, { Size = UDim2.new(1, 0, 0, 0) })
				tween(selStroke, 0.16, { Color = CurrentTheme.Border })
				tween(chev, 0.18, { Rotation = 0, ImageColor3 = CurrentTheme.TextMuted })
				task.delay(0.17, function()
					if not isOpen and drawer then drawer.Visible = false end
				end)
			end
		end

		local function highlight()
			for _, it in ipairs(optBtns) do
				local act = (it.v == selected)
				it.b.BackgroundColor3 = if act then CurrentTheme.AccentTint else Color3.fromHex("#070B12")
				it.b.BackgroundTransparency = if act then 0.05 else 0.6
				it.l.TextColor3 = if act then CurrentTheme.Accent else CurrentTheme.TextSecondary
				it.ck.Visible = act
			end
		end

		local function build()
			for _, it in ipairs(optBtns) do
				if it.b and it.b.Parent then it.b:Destroy() end
			end
			table.clear(optBtns)
			for i, v in ipairs(values) do
				local sv = tostring(v)
				local b = Instance.new("TextButton")
				b.LayoutOrder = i
				b.Size = UDim2.new(1, 0, 0, 38)
				b.BackgroundColor3 = Color3.fromHex("#070B12")
				b.BackgroundTransparency = 0.6
				b.BorderSizePixel = 0
				b.Text = ""
				b.AutoButtonColor = false
				b.Parent = scroll
				addCorner(b, 1)

				local l = Instance.new("TextLabel")
				l.Position = UDim2.fromOffset(12, 0)
				l.Size = UDim2.new(1, -36, 1, 0)
				l.BackgroundTransparency = 1
				l.FontFace = makeFont(Enum.FontWeight.Medium)
				l.Text = sv
				l.TextSize = 17
				l.TextColor3 = CurrentTheme.TextSecondary
				l.TextXAlignment = Enum.TextXAlignment.Left
				l.TextTruncate = Enum.TextTruncate.AtEnd
				l.Parent = b

				local ck = makeIcon(b, "check", 15, CurrentTheme.Accent, "check")
				ck.AnchorPoint = Vector2.new(1, 0.5)
				ck.Position = UDim2.new(1, -8, 0.5, 0)
				ck.Visible = false

				b.MouseButton1Click:Connect(function()
					handle:Select(sv, false)
					setOpen(false)
				end)
				table.insert(optBtns, { v = sv, b = b, l = l, ck = ck })
			end
			highlight()
		end

		build()
		selBtn.MouseButton1Click:Connect(function() setOpen(not isOpen) end)

		function handle:Select(val, silent)
			selected = tostring(val or "")
			selLbl.Text = selected
			highlight()
			if not silent and type(callback) == "function" then
				task.spawn(callback, selected)
			end
		end
		handle.Set = handle.Select
		function handle:Get() return selected end

		if obj._relayout then obj._relayout() end
		return handle
	end

	-- -----------------------------------------------------------------
	-- 9. INPUT CARD (NUMERIC / TEXT)
	-- -----------------------------------------------------------------
	function obj:InputCard(opts)
		opts = opts or {}
		local cur = tostring(opts.Value or "")
		local callback = opts.Callback

		local card = Instance.new("Frame")
		card.Name = "InputCard"
		card.LayoutOrder = getOrder()
		card.Size = UDim2.new(1, 0, 0, 82)
		card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		card.BorderSizePixel = 0
		card.Parent = parentFrame
		addCorner(card, DEFAULT_RADIUS)
		addGradient(card, CurrentTheme.CardBg, CurrentTheme.CardBgEnd, 145)
		addStroke(card, CurrentTheme.Border, 1, 0.15)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.fromScale(1, 1)
		inner.BackgroundTransparency = 1
		inner.Parent = card
		addPadding(inner, 10, 14, 10, 14)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 0, 22)
		lbl.BackgroundTransparency = 1
		lbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		lbl.Text = tostring(opts.Title or "Input")
		lbl.TextSize = 16
		lbl.TextColor3 = CurrentTheme.TextSecondary
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = inner

		local box = Instance.new("Frame")
		box.AnchorPoint = Vector2.new(0, 1)
		box.Position = UDim2.new(0, 0, 1, 0)
		box.Size = UDim2.new(1, 0, 0, 38)
		box.BackgroundColor3 = CurrentTheme.InputBg
		box.BorderSizePixel = 0
		box.Parent = inner
		addCorner(box, 1)
		local bStroke = addStroke(box, CurrentTheme.Border, 1, 0.1)

		local tb = Instance.new("TextBox")
		tb.Position = UDim2.fromOffset(12, 0)
		tb.Size = UDim2.new(1, -24, 1, 0)
		tb.BackgroundTransparency = 1
		tb.FontFace = makeFont(Enum.FontWeight.Bold)
		tb.Text = cur
		tb.PlaceholderText = tostring(opts.Placeholder or "")
		tb.PlaceholderColor3 = CurrentTheme.TextMuted
		tb.TextColor3 = CurrentTheme.Text
		tb.TextSize = 18
		tb.TextXAlignment = Enum.TextXAlignment.Left
		tb.ClearTextOnFocus = false
		tb.Parent = box

		tb.Focused:Connect(function() tween(bStroke, 0.14, { Color = CurrentTheme.Accent }) end)
		tb.FocusLost:Connect(function()
			tween(bStroke, 0.14, { Color = CurrentTheme.Border })
			cur = tb.Text
			if type(callback) == "function" then task.spawn(callback, cur) end
		end)

		if obj._relayout then obj._relayout() end
		local h = {}
		function h:Set(v) cur = tostring(v or ""); tb.Text = cur end
		function h:Get() return tb.Text end
		return h
	end
	obj.Input = obj.InputCard

	-- -----------------------------------------------------------------
	-- 10. ILLUMINATED QUICK ACTION TILE
	-- -----------------------------------------------------------------
	function obj:ActionTile(opts)
		opts = opts or {}
		local variant = opts.Variant or "default"
		local callback = opts.Callback
		local isPrimary = variant == "primary"
		local isDanger = variant == "danger"

		local btn = Instance.new("TextButton")
		btn.Name = "ActionTile"
		btn.LayoutOrder = getOrder()
		btn.Size = UDim2.new(1, 0, 0, 72)
		btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.ClipsDescendants = true
		btn.Parent = parentFrame
		addCorner(btn, DEFAULT_RADIUS)

		local cA = if isPrimary then CurrentTheme.AccentMid elseif isDanger then Color3.fromHex("#5A1C24") else Color3.fromHex("#181F2D")
		local cB = if isPrimary then CurrentTheme.AccentDeep elseif isDanger then Color3.fromHex("#361016") else CurrentTheme.CardBgEnd
		addGradient(btn, cA, cB, 145)
		local baseStroke = if isPrimary then CurrentTheme.Accent elseif isDanger then CurrentTheme.Danger else CurrentTheme.Border
		local stroke = addStroke(btn, baseStroke, 1, if isPrimary then 0.1 else 0.15)

		local topGlow = Instance.new("Frame")
		topGlow.Size = UDim2.new(1, 0, 0, 2)
		topGlow.BackgroundColor3 = if isDanger then CurrentTheme.Danger else CurrentTheme.Accent
		topGlow.BackgroundTransparency = if isPrimary then 0.2 else 1
		topGlow.BorderSizePixel = 0
		topGlow.Parent = btn

		local inner = Instance.new("Frame")
		inner.Size = UDim2.fromScale(1, 1)
		inner.BackgroundTransparency = 1
		inner.Parent = btn
		addPadding(inner, 0, 12, 0, 12)

		local icBox = Instance.new("Frame")
		icBox.AnchorPoint = Vector2.new(0, 0.5)
		icBox.Position = UDim2.new(0, 0, 0.5, 0)
		icBox.Size = UDim2.fromOffset(34, 34)
		icBox.BackgroundColor3 = if isPrimary then Color3.fromRGB(255, 255, 255) elseif isDanger then CurrentTheme.Danger else CurrentTheme.Accent
		icBox.BackgroundTransparency = 0.84
		icBox.BorderSizePixel = 0
		icBox.Parent = inner
		addCorner(icBox, 1)

		local ic = makeIcon(
			icBox,
			opts.Icon,
			17,
			if isPrimary then Color3.fromRGB(255, 255, 255) elseif isDanger then Color3.fromHex("#FCA5A5") else CurrentTheme.Accent,
			"zap"
		)
		ic.AnchorPoint = Vector2.new(0.5, 0.5)
		ic.Position = UDim2.fromScale(0.5, 0.5)

		local hasSub = opts.Sub and opts.Sub ~= ""
		local tLbl = Instance.new("TextLabel")
		tLbl.Position = UDim2.fromOffset(44, if hasSub then 11 else 23)
		tLbl.Size = UDim2.new(1, -46, 0, 26)
		tLbl.BackgroundTransparency = 1
		tLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		tLbl.Text = tostring(opts.Title or "Action")
		tLbl.TextSize = 18
		tLbl.TextColor3 = if isDanger then Color3.fromHex("#FCA5A5") else CurrentTheme.Text
		tLbl.TextXAlignment = Enum.TextXAlignment.Left
		tLbl.TextTruncate = Enum.TextTruncate.AtEnd
		tLbl.Parent = inner

		if hasSub then
			local sLbl = Instance.new("TextLabel")
			sLbl.Position = UDim2.fromOffset(44, 38)
			sLbl.Size = UDim2.new(1, -46, 0, 22)
			sLbl.BackgroundTransparency = 1
			sLbl.FontFace = makeFont(Enum.FontWeight.Medium)
			sLbl.Text = tostring(opts.Sub)
			sLbl.TextSize = 15
			sLbl.TextColor3 = if isPrimary then Color3.fromHex("#E6F4FF") else CurrentTheme.TextSecondary
			sLbl.TextXAlignment = Enum.TextXAlignment.Left
			sLbl.TextTruncate = Enum.TextTruncate.AtEnd
			sLbl.Parent = inner
		end

		local sc = Instance.new("UIScale")
		sc.Scale = 1
		sc.Parent = btn

		btn.MouseEnter:Connect(function()
			tween(topGlow, 0.14, { BackgroundTransparency = 0 })
			tween(stroke, 0.14, { Color = if isDanger then CurrentTheme.Danger else CurrentTheme.Accent, Transparency = 0.05 })
			tween(sc, 0.14, { Scale = 1.018 }, Enum.EasingStyle.Back)
		end)
		btn.MouseLeave:Connect(function()
			tween(topGlow, 0.14, { BackgroundTransparency = if isPrimary then 0.2 else 1 })
			tween(stroke, 0.14, { Color = baseStroke, Transparency = if isPrimary then 0.1 else 0.15 })
			tween(sc, 0.14, { Scale = 1 })
		end)
		btn.MouseButton1Down:Connect(function() tween(sc, 0.07, { Scale = 0.965 }) end)
		btn.MouseButton1Up:Connect(function() tween(sc, 0.14, { Scale = 1.018 }, Enum.EasingStyle.Back) end)
		btn.MouseButton1Click:Connect(function()
			if type(callback) == "function" then task.spawn(callback) end
		end)

		if obj._relayout then obj._relayout() end
		return btn
	end
	obj.Button = obj.ActionTile

	-- -----------------------------------------------------------------
	-- 11. LIVE 12-PLOT GARDEN GRID (4 COLUMNS x 3 ROWS)
	-- -----------------------------------------------------------------
	function obj:PlotGrid(maxPlots)
		local count = tonumber(maxPlots) or 12
		local cols = 4
		local gap = 8

		local holder = Instance.new("Frame")
		holder.Name = "GardenPlotGrid"
		holder.LayoutOrder = getOrder()
		holder.Size = UDim2.new(1, 0, 0, 0)
		holder.AutomaticSize = Enum.AutomaticSize.Y
		holder.BackgroundTransparency = 1
		holder.Parent = parentFrame

		local vl = Instance.new("UIListLayout")
		vl.SortOrder = Enum.SortOrder.LayoutOrder
		vl.Padding = UDim.new(0, gap)
		vl.Parent = holder

		local cells = {}
		local rows = math.ceil(count / cols)
		for r = 1, rows do
			local rf = Instance.new("Frame")
			rf.LayoutOrder = r
			rf.Size = UDim2.new(1, 0, 0, 72)
			rf.BackgroundTransparency = 1
			rf.Parent = holder

			for c = 1, cols do
				local idx = (r - 1) * cols + c
				if idx > count then break end

				local cell = Instance.new("Frame")
				cell.Size = UDim2.new(1 / cols, -gap * (cols - 1) / cols, 1, 0)
				cell.Position = UDim2.new((c - 1) / cols, (c - 1) * gap / cols, 0, 0)
				cell.BackgroundColor3 = Color3.fromHex("#0E1420")
				cell.BorderSizePixel = 0
				cell.Parent = rf
				addCorner(cell, DEFAULT_RADIUS)
				local st = addStroke(cell, CurrentTheme.Border, 1, 0.25)
				addPadding(cell, 9, 11, 9, 11)

				local numLbl = Instance.new("TextLabel")
				numLbl.Size = UDim2.fromOffset(34, 18)
				numLbl.BackgroundTransparency = 1
				numLbl.FontFace = makeFont(Enum.FontWeight.Bold)
				numLbl.Text = "#" .. tostring(idx)
				numLbl.TextSize = 14
				numLbl.TextColor3 = CurrentTheme.TextMuted
				numLbl.TextXAlignment = Enum.TextXAlignment.Left
				numLbl.Parent = cell

				local stateLbl = Instance.new("TextLabel")
				stateLbl.AnchorPoint = Vector2.new(1, 0)
				stateLbl.Position = UDim2.new(1, 0, 0, 0)
				stateLbl.Size = UDim2.new(1, -36, 0, 18)
				stateLbl.BackgroundTransparency = 1
				stateLbl.FontFace = makeFont(Enum.FontWeight.Bold)
				stateLbl.Text = "ว่าง"
				stateLbl.TextSize = 14
				stateLbl.TextColor3 = CurrentTheme.TextMuted
				stateLbl.TextXAlignment = Enum.TextXAlignment.Right
				stateLbl.TextTruncate = Enum.TextTruncate.AtEnd
				stateLbl.Parent = cell

				local nameLbl = Instance.new("TextLabel")
				nameLbl.AnchorPoint = Vector2.new(0, 1)
				nameLbl.Position = UDim2.new(0, 0, 1, 0)
				nameLbl.Size = UDim2.new(1, 0, 0, 24)
				nameLbl.BackgroundTransparency = 1
				nameLbl.FontFace = makeFont(Enum.FontWeight.Bold)
				nameLbl.Text = "-"
				nameLbl.TextSize = 17
				nameLbl.TextColor3 = CurrentTheme.Text
				nameLbl.TextXAlignment = Enum.TextXAlignment.Left
				nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
				nameLbl.Parent = cell

				cells[idx] = { frame = cell, stroke = st, state = stateLbl, name = nameLbl }
			end
		end

		local ctrl = {}
		function ctrl:Update(items)
			if type(items) ~= "table" then return end
			for i = 1, count do
				local cell = cells[i]
				local d = items[i]
				if cell then
					if type(d) ~= "table" then
						cell.frame.Visible = false
					else
						cell.frame.Visible = true
						cell.name.Text = tostring(d.Name or "ว่าง")
						cell.state.Text = tostring(d.Status or "ว่าง")
						local kind = d.Kind or "empty"
						if kind == "ready" then
							cell.frame.BackgroundColor3 = Color3.fromHex("#0D2620")
							cell.stroke.Color = CurrentTheme.Emerald
							cell.stroke.Transparency = 0.25
							cell.state.TextColor3 = CurrentTheme.Emerald
						elseif kind == "old" then
							cell.frame.BackgroundColor3 = Color3.fromHex("#261D0D")
							cell.stroke.Color = CurrentTheme.Warning
							cell.stroke.Transparency = 0.3
							cell.state.TextColor3 = CurrentTheme.Warning
						elseif kind == "growing" then
							cell.frame.BackgroundColor3 = Color3.fromHex("#101724")
							cell.stroke.Color = CurrentTheme.Border
							cell.stroke.Transparency = 0.15
							cell.state.TextColor3 = CurrentTheme.Accent
						else
							cell.frame.BackgroundColor3 = Color3.fromHex("#0B0F18")
							cell.stroke.Color = CurrentTheme.Border
							cell.stroke.Transparency = 0.55
							cell.state.TextColor3 = CurrentTheme.TextMuted
						end
					end
				end
			end
		end
		return ctrl
	end

	-- -----------------------------------------------------------------
	-- 12. SUB-TABS BAR INSIDE A TAB (GLIDING COBALT INDICATOR)
	-- -----------------------------------------------------------------
	function obj:SubTabs(tabDefs)
		local defs = tabDefs or {}
		local n = math.max(1, #defs)

		local bar = Instance.new("Frame")
		bar.Name = "SubTabBar"
		bar.LayoutOrder = getOrder()
		bar.Size = UDim2.new(1, 0, 0, 48)
		bar.BackgroundColor3 = Color3.fromHex("#0A0E16")
		bar.BorderSizePixel = 0
		bar.Parent = parentFrame
		addCorner(bar, DEFAULT_RADIUS)
		addStroke(bar, CurrentTheme.Border, 1, 0.15)
		addPadding(bar, 4, 4, 4, 4)

		local glide = Instance.new("Frame")
		glide.Size = UDim2.new(1 / n, -2, 1, 0)
		glide.BackgroundColor3 = CurrentTheme.AccentTint
		glide.BorderSizePixel = 0
		glide.ZIndex = 1
		glide.Parent = bar
		addCorner(glide, 1)
		addStroke(glide, CurrentTheme.AccentMid, 1, 0.35)

		local subPagesHolder = Instance.new("Frame")
		subPagesHolder.Name = "SubPages"
		subPagesHolder.LayoutOrder = getOrder()
		subPagesHolder.Size = UDim2.new(1, 0, 0, 0)
		subPagesHolder.AutomaticSize = Enum.AutomaticSize.Y
		subPagesHolder.BackgroundTransparency = 1
		subPagesHolder.Parent = parentFrame

		local subObjs = {}
		local btnRefs = {}
		local activeId = defs[1] and defs[1].Id

		local function selectSub(id, anim)
			activeId = id
			for idx, ref in ipairs(btnRefs) do
				local act = (ref.id == id)
				ref.lbl.TextColor3 = if act then Color3.fromRGB(255, 255, 255) else CurrentTheme.TextMuted
				ref.page.Visible = act
				if act then
					local targetPos = UDim2.new((idx - 1) / n, 1, 0, 0)
					if anim then
						tween(glide, 0.22, { Position = targetPos })
						ref.page.Position = UDim2.fromOffset(0, 8)
						tween(ref.page, 0.2, { Position = UDim2.fromOffset(0, 0) })
					else
						glide.Position = targetPos
					end
				end
			end
		end

		for idx, def in ipairs(defs) do
			local b = Instance.new("TextButton")
			b.Position = UDim2.new((idx - 1) / n, 0, 0, 0)
			b.Size = UDim2.new(1 / n, 0, 1, 0)
			b.BackgroundTransparency = 1
			b.Text = ""
			b.ZIndex = 3
			b.Parent = bar

			local l = Instance.new("TextLabel")
			l.Size = UDim2.fromScale(1, 1)
			l.BackgroundTransparency = 1
			l.FontFace = makeFont(Enum.FontWeight.Bold)
			l.Text = tostring(def.Label or def.Id)
			l.TextSize = 17
			l.TextColor3 = CurrentTheme.TextMuted
			l.ZIndex = 4
			l.Parent = b

			local sp = Instance.new("Frame")
			sp.Name = "SubPage_" .. tostring(def.Id)
			sp.Size = UDim2.new(1, 0, 0, 0)
			sp.AutomaticSize = Enum.AutomaticSize.Y
			sp.BackgroundTransparency = 1
			sp.Visible = (idx == 1)
			sp.Parent = subPagesHolder

			local spl = Instance.new("UIListLayout")
			spl.SortOrder = Enum.SortOrder.LayoutOrder
			spl.Padding = UDim.new(0, 12)
			spl.Parent = sp

			local sObj = {}
			attachContainer(sObj, sp, windowRef)
			subObjs[def.Id] = sObj
			table.insert(btnRefs, { id = def.Id, btn = b, lbl = l, page = sp })

			b.MouseButton1Click:Connect(function()
				selectSub(def.Id, true)
			end)
		end

		if activeId then selectSub(activeId, false) end
		return subObjs
	end
end

-- =====================================================================
-- CREATE FLAGSHIP WINDOW (940 x 600 · 2PX SHARP PRO BOX)
-- =====================================================================
function MoraUI:CreateWindow(opts)
	opts = opts or {}
	local titleText = tostring(opts.Title or "MORA HUB")
	local badgeText = tostring(opts.Badge or "v1.1 · NATIVE")
	local logoAsset = opts.Logo
	local toggleKey = opts.ToggleKey or Enum.KeyCode.RightControl
	local sidebarWidth = tonumber(opts.SideBarWidth) or 198
	local reqSize = opts.Size or UDim2.fromOffset(940, 600)
	local minSize = opts.MinSize or Vector2.new(720, 480)
	local maxSize = opts.MaxSize or Vector2.new(1280, 860)

	local cam = workspace.CurrentCamera
	local vp = if cam then cam.ViewportSize else Vector2.new(1280, 720)
	local initW = math.clamp(reqSize.X.Offset, math.min(minSize.X, vp.X - 24), math.max(380, vp.X - 28))
	local initH = math.clamp(reqSize.Y.Offset, math.min(minSize.Y, vp.Y - 24), math.max(320, vp.Y - 28))
	if vp.X < 800 then
		sidebarWidth = math.min(sidebarWidth, 152)
	end

	local parentGui = getGuiParent()
	local guiName = "MoraUI_" .. tostring(opts.Folder or "Window")
	pcall(function()
		local old = parentGui:FindFirstChild(guiName)
		if old then old:Destroy() end
	end)

	local sg = Instance.new("ScreenGui")
	sg.Name = guiName
	sg.IgnoreGuiInset = true
	sg.ResetOnSpawn = false
	sg.DisplayOrder = 999900
	sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	sg.Parent = parentGui

	local win = {
		_screenGui = sg,
		_connections = {},
		_tabs = {},
		_activeTab = nil,
		_visible = true,
		_destroyed = false,
	}

	-- Outer Shell (Shadow + Main Window)
	local shell = Instance.new("Frame")
	shell.Name = "WindowShell"
	shell.AnchorPoint = Vector2.new(0.5, 0.5)
	shell.Position = UDim2.new(0.5, 0, 0.5, 16)
	shell.Size = UDim2.fromOffset(initW, initH)
	shell.BackgroundTransparency = 1
	shell.Parent = sg

	local winScale = Instance.new("UIScale")
	winScale.Scale = 0.93
	winScale.Parent = shell

	-- Main Sharp 2px Outer Box (Clean crisp border, zero blocky outer shadow boxes)
	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "MainWindow"
	mainFrame.Size = UDim2.fromScale(1, 1)
	mainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	mainFrame.BackgroundTransparency = 0.03
	mainFrame.BorderSizePixel = 0
	mainFrame.ClipsDescendants = true
	mainFrame.ZIndex = 1
	mainFrame.Parent = shell
	addCorner(mainFrame, DEFAULT_RADIUS)
	addGradient(mainFrame, CurrentTheme.WindowBg, CurrentTheme.WindowBgEnd, 150)
	addStroke(mainFrame, CurrentTheme.BorderStrong, 1.2, 0.2)

	-- Top 2px Luminous Specular Bar + 4 Tactical Corner Brackets
	local topAccent = Instance.new("Frame")
	topAccent.Size = UDim2.new(1, 0, 0, 2)
	topAccent.BackgroundColor3 = CurrentTheme.Accent
	topAccent.BorderSizePixel = 0
	topAccent.ZIndex = 20
	topAccent.Parent = mainFrame
	local taGrad = Instance.new("UIGradient")
	taGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.45, 0.35),
		NumberSequenceKeypoint.new(1, 0.9),
	})
	taGrad.Parent = topAccent

	local function addBracket(xScale, xOff, yScale, yOff, w, h, trans)
		local b = Instance.new("Frame")
		b.Position = UDim2.new(xScale, xOff, yScale, yOff)
		b.Size = UDim2.fromOffset(w, h)
		b.BackgroundColor3 = CurrentTheme.Accent
		b.BackgroundTransparency = trans or 0
		b.BorderSizePixel = 0
		b.ZIndex = 21
		b.Parent = mainFrame
	end
	addBracket(0, 0, 0, 0, 2, 12, 0)
	addBracket(1, -2, 0, 0, 2, 12, 0)
	addBracket(0, 0, 1, -10, 2, 10, 0.35)
	addBracket(0, 0, 1, -2, 10, 2, 0.35)
	addBracket(1, -2, 1, -10, 2, 10, 0.35)
	addBracket(1, -10, 1, -2, 10, 2, 0.35)

	tween(winScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
	tween(shell, 0.28, { Position = UDim2.fromScale(0.5, 0.5) })

	-- =================================================================
	-- TOP HEADER BAR (60px · SLEEK & UNCLUTTERED · AUTO-LAYOUT BRAND)
	-- =================================================================
	local topH, footH = 60, 42

	local topbar = Instance.new("Frame")
	topbar.Name = "Topbar"
	topbar.Size = UDim2.new(1, 0, 0, topH)
	topbar.BackgroundColor3 = CurrentTheme.TopbarBg
	topbar.BackgroundTransparency = 0.08
	topbar.BorderSizePixel = 0
	topbar.Parent = mainFrame

	local topDiv = Instance.new("Frame")
	topDiv.AnchorPoint = Vector2.new(0, 1)
	topDiv.Position = UDim2.new(0, 0, 1, 0)
	topDiv.Size = UDim2.new(1, 0, 0, 1)
	topDiv.BackgroundColor3 = CurrentTheme.Border
	topDiv.BackgroundTransparency = 0.2
	topDiv.BorderSizePixel = 0
	topDiv.Parent = topbar

	local leftBrand = Instance.new("Frame")
	leftBrand.AnchorPoint = Vector2.new(0, 0.5)
	leftBrand.Position = UDim2.new(0, 18, 0.5, 0)
	leftBrand.Size = UDim2.new(0, 0, 0, 38)
	leftBrand.AutomaticSize = Enum.AutomaticSize.X
	leftBrand.BackgroundTransparency = 1
	leftBrand.Parent = topbar

	local lbList = Instance.new("UIListLayout")
	lbList.SortOrder = Enum.SortOrder.LayoutOrder
	lbList.FillDirection = Enum.FillDirection.Horizontal
	lbList.VerticalAlignment = Enum.VerticalAlignment.Center
	lbList.Padding = UDim.new(0, 12)
	lbList.Parent = leftBrand

	local logoBox = Instance.new("Frame")
	logoBox.LayoutOrder = 1
	logoBox.Size = UDim2.fromOffset(36, 36)
	logoBox.BackgroundColor3 = CurrentTheme.AccentDeep
	logoBox.BorderSizePixel = 0
	logoBox.ClipsDescendants = true
	logoBox.Parent = leftBrand
	addCorner(logoBox, DEFAULT_RADIUS)

	if isImageAsset(logoAsset) then
		logoBox.BackgroundTransparency = 1
		local li = Instance.new("ImageLabel")
		li.Size = UDim2.fromScale(1, 1)
		li.BackgroundTransparency = 1
		li.Image = logoAsset
		li.ScaleType = Enum.ScaleType.Crop
		li.Parent = logoBox
		addCorner(li, DEFAULT_RADIUS)
		addStroke(logoBox, CurrentTheme.Accent, 1.2, 0.35)
	else
		addGradient(logoBox, CurrentTheme.Accent, CurrentTheme.AccentDeep, 135)
	end

	local brandLbl = Instance.new("TextLabel")
	brandLbl.LayoutOrder = 2
	brandLbl.Size = UDim2.new(0, 0, 0, 28)
	brandLbl.AutomaticSize = Enum.AutomaticSize.X
	brandLbl.BackgroundTransparency = 1
	brandLbl.FontFace = makeFont(Enum.FontWeight.Bold)
	brandLbl.Text = string.upper(titleText)
	brandLbl.TextSize = 22
	brandLbl.TextColor3 = CurrentTheme.Text
	brandLbl.Parent = leftBrand

	local verBadge = Instance.new("Frame")
	verBadge.LayoutOrder = 3
	verBadge.Size = UDim2.new(0, 0, 0, 26)
	verBadge.AutomaticSize = Enum.AutomaticSize.X
	verBadge.BackgroundColor3 = CurrentTheme.AccentTint
	verBadge.BorderSizePixel = 0
	verBadge.Parent = leftBrand
	addCorner(verBadge, 1)
	addStroke(verBadge, CurrentTheme.AccentMid, 1, 0.45)
	addPadding(verBadge, 0, 10, 0, 10)

	local verLbl = Instance.new("TextLabel")
	verLbl.Size = UDim2.new(0, 0, 1, 0)
	verLbl.AutomaticSize = Enum.AutomaticSize.X
	verLbl.BackgroundTransparency = 1
	verLbl.FontFace = makeFont(Enum.FontWeight.Bold)
	verLbl.Text = badgeText
	verLbl.TextSize = 14
	verLbl.TextColor3 = CurrentTheme.Accent
	verLbl.Parent = verBadge

	-- Right Controls: ONLINE/STANDBY Box + Minimize + Close
	local rightCtrl = Instance.new("Frame")
	rightCtrl.AnchorPoint = Vector2.new(1, 0.5)
	rightCtrl.Position = UDim2.new(1, -16, 0.5, 0)
	rightCtrl.Size = UDim2.fromOffset(230, 34)
	rightCtrl.BackgroundTransparency = 1
	rightCtrl.Parent = topbar

	local rcList = Instance.new("UIListLayout")
	rcList.SortOrder = Enum.SortOrder.LayoutOrder
	rcList.FillDirection = Enum.FillDirection.Horizontal
	rcList.HorizontalAlignment = Enum.HorizontalAlignment.Right
	rcList.VerticalAlignment = Enum.VerticalAlignment.Center
	rcList.Padding = UDim.new(0, 8)
	rcList.Parent = rightCtrl

	local onlineBox = Instance.new("Frame")
	onlineBox.LayoutOrder = 1
	onlineBox.Size = UDim2.new(0, 0, 0, 32)
	onlineBox.AutomaticSize = Enum.AutomaticSize.X
	onlineBox.BackgroundColor3 = CurrentTheme.AccentTint
	onlineBox.BorderSizePixel = 0
	onlineBox.Parent = rightCtrl
	addCorner(onlineBox, DEFAULT_RADIUS)
	local onlineStroke = addStroke(onlineBox, CurrentTheme.Accent, 1, 0.4)
	addPadding(onlineBox, 0, 12, 0, 12)

	local olLayout = Instance.new("UIListLayout")
	olLayout.SortOrder = Enum.SortOrder.LayoutOrder
	olLayout.FillDirection = Enum.FillDirection.Horizontal
	olLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	olLayout.Padding = UDim.new(0, 7)
	olLayout.Parent = onlineBox

	local onlineDot = Instance.new("Frame")
	onlineDot.LayoutOrder = 1
	onlineDot.Size = UDim2.fromOffset(7, 7)
	onlineDot.BackgroundColor3 = CurrentTheme.Accent
	onlineDot.BorderSizePixel = 0
	onlineDot.Parent = onlineBox

	local onlineLbl = Instance.new("TextLabel")
	onlineLbl.LayoutOrder = 2
	onlineLbl.Size = UDim2.new(0, 0, 1, 0)
	onlineLbl.AutomaticSize = Enum.AutomaticSize.X
	onlineLbl.BackgroundTransparency = 1
	onlineLbl.FontFace = makeFont(Enum.FontWeight.Bold)
	onlineLbl.Text = "STANDBY"
	onlineLbl.TextSize = 14
	onlineLbl.TextColor3 = CurrentTheme.Accent
	onlineLbl.Parent = onlineBox

	local function makeTopBtn(order, iconName, hoverColor)
		local b = Instance.new("TextButton")
		b.LayoutOrder = order
		b.Size = UDim2.fromOffset(32, 32)
		b.BackgroundColor3 = Color3.fromHex("#131926")
		b.BorderSizePixel = 0
		b.Text = ""
		b.AutoButtonColor = false
		b.Parent = rightCtrl
		addCorner(b, DEFAULT_RADIUS)
		local bs = addStroke(b, CurrentTheme.Border, 1, 0.25)

		local ic = makeIcon(b, iconName, 16, CurrentTheme.TextSecondary, iconName)
		ic.AnchorPoint = Vector2.new(0.5, 0.5)
		ic.Position = UDim2.fromScale(0.5, 0.5)

		b.MouseEnter:Connect(function()
			tween(b, 0.12, { BackgroundColor3 = hoverColor })
			tween(bs, 0.12, { Color = hoverColor })
			tween(ic, 0.12, { ImageColor3 = Color3.fromRGB(255, 255, 255) })
		end)
		b.MouseLeave:Connect(function()
			tween(b, 0.12, { BackgroundColor3 = Color3.fromHex("#131926") })
			tween(bs, 0.12, { Color = CurrentTheme.Border })
			tween(ic, 0.12, { ImageColor3 = CurrentTheme.TextSecondary })
		end)
		return b
	end

	local minBtn = makeTopBtn(2, "minus", Color3.fromHex("#253047"))
	local closeBtn = makeTopBtn(3, "x", CurrentTheme.Danger)

	-- =================================================================
	-- BODY: 198px SIDEBAR (4 TABS + VIP BOX) + MODULAR CONTENT AREA
	-- =================================================================
	local body = Instance.new("Frame")
	body.Position = UDim2.fromOffset(0, topH)
	body.Size = UDim2.new(1, 0, 1, -(topH + footH))
	body.BackgroundTransparency = 1
	body.Parent = mainFrame

	local sidebar = Instance.new("Frame")
	sidebar.Name = "Sidebar"
	sidebar.Size = UDim2.new(0, sidebarWidth, 1, 0)
	sidebar.BackgroundColor3 = CurrentTheme.SidebarBg
	sidebar.BackgroundTransparency = 0.05
	sidebar.BorderSizePixel = 0
	sidebar.Parent = body

	local sideDiv = Instance.new("Frame")
	sideDiv.Position = UDim2.fromOffset(sidebarWidth, 0)
	sideDiv.Size = UDim2.new(0, 1, 1, 0)
	sideDiv.BackgroundColor3 = CurrentTheme.Border
	sideDiv.BackgroundTransparency = 0.25
	sideDiv.BorderSizePixel = 0
	sideDiv.Parent = body

	-- Gliding Active Bar on Sidebar
	local glideBar = Instance.new("Frame")
	glideBar.Size = UDim2.fromOffset(3, 58)
	glideBar.Position = UDim2.fromOffset(12, 12)
	glideBar.BackgroundColor3 = CurrentTheme.Accent
	glideBar.BorderSizePixel = 0
	glideBar.ZIndex = 10
	glideBar.Visible = false
	glideBar.Parent = sidebar

	local navHolder = Instance.new("Frame")
	navHolder.Position = UDim2.fromOffset(12, 14)
	navHolder.Size = UDim2.new(1, -24, 1, -124)
	navHolder.BackgroundTransparency = 1
	navHolder.Parent = sidebar

	local navLayout = Instance.new("UIListLayout")
	navLayout.SortOrder = Enum.SortOrder.LayoutOrder
	navLayout.Padding = UDim.new(0, 8)
	navLayout.Parent = navHolder

	-- VIP License Status Box pinned at bottom of sidebar
	local licBox = Instance.new("Frame")
	licBox.AnchorPoint = Vector2.new(0, 1)
	licBox.Position = UDim2.new(0, 12, 1, -14)
	licBox.Size = UDim2.new(1, -24, 0, 96)
	licBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	licBox.BorderSizePixel = 0
	licBox.ClipsDescendants = true
	licBox.Parent = sidebar
	addCorner(licBox, DEFAULT_RADIUS)
	addGradient(licBox, Color3.fromHex("#121927"), Color3.fromHex("#0B0F18"), 135)
	addStroke(licBox, CurrentTheme.Border, 1, 0.15)

	local licTop = Instance.new("Frame")
	licTop.Size = UDim2.new(1, 0, 0, 2)
	licTop.BackgroundColor3 = CurrentTheme.Accent
	licTop.BorderSizePixel = 0
	licTop.Parent = licBox

	local licInner = Instance.new("Frame")
	licInner.Size = UDim2.fromScale(1, 1)
	licInner.BackgroundTransparency = 1
	licInner.Parent = licBox
	addPadding(licInner, 12, 13, 12, 13)

	local licIcon = makeIcon(licInner, "key", 15, CurrentTheme.Accent, "key")
	licIcon.Position = UDim2.fromOffset(0, 2)

	local licHeader = Instance.new("TextLabel")
	licHeader.Position = UDim2.fromOffset(22, 0)
	licHeader.Size = UDim2.new(1, -42, 0, 20)
	licHeader.BackgroundTransparency = 1
	licHeader.FontFace = makeFont(Enum.FontWeight.Bold)
	licHeader.Text = "VIP LICENSE"
	licHeader.TextSize = 14
	licHeader.TextColor3 = CurrentTheme.Text
	licHeader.TextXAlignment = Enum.TextXAlignment.Left
	licHeader.TextTruncate = Enum.TextTruncate.AtEnd
	licHeader.Parent = licInner

	local licShield = makeIcon(licInner, "shield", 16, CurrentTheme.Emerald, "shield")
	licShield.AnchorPoint = Vector2.new(1, 0)
	licShield.Position = UDim2.new(1, 0, 0, 1)

	local licVal = Instance.new("TextLabel")
	licVal.Position = UDim2.fromOffset(0, 28)
	licVal.Size = UDim2.new(1, 0, 0, 26)
	licVal.BackgroundTransparency = 1
	licVal.FontFace = makeFont(Enum.FontWeight.Bold)
	licVal.Text = "โหมด Dev"
	licVal.TextSize = 18
	licVal.TextColor3 = CurrentTheme.TextSecondary
	licVal.TextXAlignment = Enum.TextXAlignment.Left
	licVal.TextTruncate = Enum.TextTruncate.AtEnd
	licVal.Parent = licInner

	local licProgBg = Instance.new("Frame")
	licProgBg.AnchorPoint = Vector2.new(0, 1)
	licProgBg.Position = UDim2.new(0, 0, 1, 0)
	licProgBg.Size = UDim2.new(1, 0, 0, 3)
	licProgBg.BackgroundColor3 = CurrentTheme.InputBg
	licProgBg.BorderSizePixel = 0
	licProgBg.Parent = licInner

	local licProgFill = Instance.new("Frame")
	licProgFill.Size = UDim2.fromScale(0.75, 1)
	licProgFill.BackgroundColor3 = CurrentTheme.Accent
	licProgFill.BorderSizePixel = 0
	licProgFill.Parent = licProgBg

	-- Content Viewport
	local contentArea = Instance.new("Frame")
	contentArea.Position = UDim2.fromOffset(sidebarWidth + 1, 0)
	contentArea.Size = UDim2.new(1, -(sidebarWidth + 1), 1, 0)
	contentArea.BackgroundTransparency = 1
	contentArea.ClipsDescendants = true
	contentArea.Parent = body

	-- =================================================================
	-- FOOTER LIVE TICKER BAR (32px)
	-- =================================================================
	local footer = Instance.new("Frame")
	footer.Name = "Footer"
	footer.AnchorPoint = Vector2.new(0, 1)
	footer.Position = UDim2.new(0, 0, 1, 0)
	footer.Size = UDim2.new(1, 0, 0, footH)
	footer.BackgroundColor3 = CurrentTheme.FooterBg
	footer.BorderSizePixel = 0
	footer.Parent = mainFrame

	local footDiv = Instance.new("Frame")
	footDiv.Size = UDim2.new(1, 0, 0, 1)
	footDiv.BackgroundColor3 = CurrentTheme.Border
	footDiv.BackgroundTransparency = 0.25
	footDiv.BorderSizePixel = 0
	footDiv.Parent = footer

	local footDot = Instance.new("Frame")
	footDot.AnchorPoint = Vector2.new(0, 0.5)
	footDot.Position = UDim2.new(0, 18, 0.5, 0)
	footDot.Size = UDim2.fromOffset(7, 7)
	footDot.BackgroundColor3 = CurrentTheme.Accent
	footDot.BorderSizePixel = 0
	footDot.Parent = footer

	local footLbl = Instance.new("TextLabel")
	footLbl.Position = UDim2.fromOffset(34, 0)
	footLbl.Size = UDim2.new(1, -260, 1, 0)
	footLbl.BackgroundTransparency = 1
	footLbl.FontFace = makeFont(Enum.FontWeight.Medium)
	footLbl.Text = "พร้อมใช้งาน · Mora Hub v3.0"
	footLbl.TextSize = 16
	footLbl.TextColor3 = CurrentTheme.TextSecondary
	footLbl.TextXAlignment = Enum.TextXAlignment.Left
	footLbl.TextTruncate = Enum.TextTruncate.AtEnd
	footLbl.Parent = footer

	local hintLbl = Instance.new("TextLabel")
	hintLbl.AnchorPoint = Vector2.new(1, 0.5)
	hintLbl.Position = UDim2.new(1, -24, 0.5, 0)
	hintLbl.Size = UDim2.fromOffset(220, 24)
	hintLbl.BackgroundTransparency = 1
	hintLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
	hintLbl.Text = tostring(toggleKey.Name) .. " พับหน้าต่าง"
	hintLbl.TextSize = 15
	hintLbl.TextColor3 = CurrentTheme.TextMuted
	hintLbl.TextXAlignment = Enum.TextXAlignment.Right
	hintLbl.Parent = footer

	-- Gentle breathing pulse on live dots
	task.spawn(function()
		while not win._destroyed and footDot and footDot.Parent do
			tween(footDot, 0.85, { BackgroundTransparency = 0.6 }, Enum.EasingStyle.Sine)
			tween(onlineDot, 0.85, { BackgroundTransparency = 0.6 }, Enum.EasingStyle.Sine)
			task.wait(0.9)
			if win._destroyed or not footDot or not footDot.Parent then break end
			tween(footDot, 0.85, { BackgroundTransparency = 0 }, Enum.EasingStyle.Sine)
			tween(onlineDot, 0.85, { BackgroundTransparency = 0 }, Enum.EasingStyle.Sine)
			task.wait(0.9)
		end
	end)

	-- Dragging Topbar + Bottom-Right Resize Grip
	do
		local dragging, dragStart, startPos = false, nil, nil
		topbar.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = inp.Position
				startPos = shell.Position
			end
		end)
		table.insert(win._connections, UserInputService.InputChanged:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
				local d = inp.Position - dragStart
				shell.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end))
		table.insert(win._connections, UserInputService.InputEnded:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
			end
		end))
	end

	-- Floating Sharp Mini-HUD Box (when minimized)
	local miniHud = Instance.new("TextButton")
	miniHud.Name = "FloatingMiniHUD"
	miniHud.Position = UDim2.fromOffset(20, 84)
	miniHud.Size = UDim2.new(0, 0, 0, 50)
	miniHud.AutomaticSize = Enum.AutomaticSize.X
	miniHud.BackgroundColor3 = Color3.fromHex("#0E1420")
	miniHud.BorderSizePixel = 0
	miniHud.Text = ""
	miniHud.AutoButtonColor = false
	miniHud.Visible = false
	miniHud.ZIndex = 30
	miniHud.Parent = sg
	addCorner(miniHud, DEFAULT_RADIUS)
	addStroke(miniHud, CurrentTheme.Accent, 1.3, 0.2)
	addPadding(miniHud, 0, 14, 0, 10)

	local mhTop = Instance.new("Frame")
	mhTop.Position = UDim2.fromOffset(-10, 0)
	mhTop.Size = UDim2.new(1, 24, 0, 2)
	mhTop.BackgroundColor3 = CurrentTheme.Accent
	mhTop.BorderSizePixel = 0
	mhTop.Parent = miniHud

	local mhScale = Instance.new("UIScale")
	mhScale.Scale = 0.88
	mhScale.Parent = miniHud

	local mhList = Instance.new("UIListLayout")
	mhList.SortOrder = Enum.SortOrder.LayoutOrder
	mhList.FillDirection = Enum.FillDirection.Horizontal
	mhList.VerticalAlignment = Enum.VerticalAlignment.Center
	mhList.Padding = UDim.new(0, 9)
	mhList.Parent = miniHud

	local mhLogo = Instance.new("ImageLabel")
	mhLogo.LayoutOrder = 1
	mhLogo.Size = UDim2.fromOffset(30, 30)
	mhLogo.BackgroundColor3 = CurrentTheme.AccentDeep
	mhLogo.BackgroundTransparency = if isImageAsset(logoAsset) then 1 else 0
	mhLogo.Image = if isImageAsset(logoAsset) then logoAsset else ""
	mhLogo.ScaleType = Enum.ScaleType.Crop
	mhLogo.Parent = miniHud
	addCorner(mhLogo, 1)

	local mhTitle = Instance.new("TextLabel")
	mhTitle.LayoutOrder = 2
	mhTitle.Size = UDim2.new(0, 0, 1, 0)
	mhTitle.AutomaticSize = Enum.AutomaticSize.X
	mhTitle.BackgroundTransparency = 1
	mhTitle.FontFace = makeFont(Enum.FontWeight.Bold)
	mhTitle.Text = "MORA HUB"
	mhTitle.TextSize = 17
	mhTitle.TextColor3 = CurrentTheme.Text
	mhTitle.Parent = miniHud

	local mhDot = Instance.new("Frame")
	mhDot.LayoutOrder = 3
	mhDot.Size = UDim2.fromOffset(7, 7)
	mhDot.BackgroundColor3 = CurrentTheme.Accent
	mhDot.BorderSizePixel = 0
	mhDot.Parent = miniHud

	local mhSub = Instance.new("TextLabel")
	mhSub.LayoutOrder = 4
	mhSub.Size = UDim2.new(0, 0, 1, 0)
	mhSub.AutomaticSize = Enum.AutomaticSize.X
	mhSub.BackgroundTransparency = 1
	mhSub.FontFace = makeFont(Enum.FontWeight.Medium)
	mhSub.Text = "คลิกเพื่อเปิด"
	mhSub.TextSize = 16
	mhSub.TextColor3 = CurrentTheme.TextSecondary
	mhSub.Parent = miniHud

	do
		local pDrag, pMoved, pStart, pInit = false, false, nil, nil
		miniHud.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				pDrag, pMoved, pStart, pInit = true, false, inp.Position, miniHud.Position
			end
		end)
		table.insert(win._connections, UserInputService.InputChanged:Connect(function(inp)
			if pDrag and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
				local d = inp.Position - pStart
				if d.Magnitude > 5 then pMoved = true end
				miniHud.Position = UDim2.new(pInit.X.Scale, pInit.X.Offset + d.X, pInit.Y.Scale, pInit.Y.Offset + d.Y)
			end
		end))
		table.insert(win._connections, UserInputService.InputEnded:Connect(function(inp)
			if pDrag and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
				pDrag = false
				if not pMoved then win:Open() end
			end
		end))
	end

	-- Window Public Control Methods
	function win:SetStatus(isActive, footerText, miniText)
		local col = if isActive then CurrentTheme.Accent else CurrentTheme.TextMuted
		onlineLbl.Text = if isActive then "ONLINE" else "STANDBY"
		onlineLbl.TextColor3 = col
		onlineDot.BackgroundColor3 = col
		onlineBox.BackgroundColor3 = if isActive then CurrentTheme.AccentTint else Color3.fromHex("#18202E")
		onlineStroke.Color = if isActive then CurrentTheme.Accent else CurrentTheme.Border
		footDot.BackgroundColor3 = col
		mhDot.BackgroundColor3 = col
		if footerText ~= nil then footLbl.Text = tostring(footerText) end
		if miniText ~= nil then mhSub.Text = tostring(miniText) end
	end

	function win:SetLicense(headerText, valueText, progress, accentCol)
		if headerText then licHeader.Text = tostring(headerText) end
		if valueText then licVal.Text = tostring(valueText) end
		if progress ~= nil then
			tween(licProgFill, 0.25, { Size = UDim2.fromScale(math.clamp(tonumber(progress) or 0, 0, 1), 1) })
		end
		if typeof(accentCol) == "Color3" then
			licTop.BackgroundColor3 = accentCol
			licIcon.ImageColor3 = accentCol
			licProgFill.BackgroundColor3 = accentCol
		end
	end

	function win:Open()
		if self._destroyed then return end
		self._visible = true
		shell.Visible = true
		miniHud.Visible = false
		winScale.Scale = 0.93
		tween(winScale, 0.26, { Scale = 1 }, Enum.EasingStyle.Back)
	end

	function win:Close()
		if self._destroyed then return end
		self._visible = false
		tween(winScale, 0.14, { Scale = 0.93 })
		task.delay(0.14, function()
			if not self._visible and shell then
				shell.Visible = false
				miniHud.Visible = true
				mhScale.Scale = 0.86
				tween(mhScale, 0.24, { Scale = 1 }, Enum.EasingStyle.Back)
			end
		end)
	end

	function win:Toggle()
		if self._visible then self:Close() else self:Open() end
	end

	function win:Destroy()
		if self._destroyed then return end
		self._destroyed = true
		for _, c in ipairs(self._connections) do pcall(function() c:Disconnect() end) end
		table.clear(self._connections)
		if sg and sg.Parent then sg:Destroy() end
	end

	minBtn.MouseButton1Click:Connect(function() win:Close() end)
	closeBtn.MouseButton1Click:Connect(function() win:Close() end)
	table.insert(win._connections, UserInputService.InputBegan:Connect(function(inp, gp)
		if not gp and inp.KeyCode == toggleKey then win:Toggle() end
	end))

	-- =================================================================
	-- 4-TAB SIDEBAR CREATION (ICON BOX + TITLE + MICRO-CODE + BADGE)
	-- =================================================================
	local tabOrder = 0
	local function glideTo(btn)
		task.defer(function()
			if not btn or not btn.Parent or not sidebar or not sidebar.Parent then return end
			local y = btn.AbsolutePosition.Y - sidebar.AbsolutePosition.Y
			if not glideBar.Visible then
				glideBar.Position = UDim2.fromOffset(12, y)
				glideBar.Visible = true
			else
				tween(glideBar, 0.22, { Position = UDim2.fromOffset(12, y) })
			end
		end)
	end

	function win:Tab(tOpts)
		tOpts = tOpts or {}
		tabOrder += 1

		local btn = Instance.new("TextButton")
		btn.Name = "TabBtn_" .. tostring(tOpts.Title or tabOrder)
		btn.LayoutOrder = tabOrder
		btn.Size = UDim2.new(1, 0, 0, 58)
		btn.BackgroundColor3 = CurrentTheme.AccentTint
		btn.BackgroundTransparency = 1
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.Parent = navHolder
		addCorner(btn, DEFAULT_RADIUS)
		local bStroke = addStroke(btn, CurrentTheme.AccentMid, 1, 1)

		local icBox = Instance.new("Frame")
		icBox.AnchorPoint = Vector2.new(0, 0.5)
		icBox.Position = UDim2.new(0, 12, 0.5, 0)
		icBox.Size = UDim2.fromOffset(36, 36)
		icBox.BackgroundColor3 = Color3.fromHex("#131A26")
		icBox.BorderSizePixel = 0
		icBox.Parent = btn
		addCorner(icBox, 1)
		local icStroke = addStroke(icBox, CurrentTheme.Border, 1, 0.4)

		local icImg = makeIcon(icBox, tOpts.Icon, 18, CurrentTheme.TextMuted, "layout-dashboard")
		icImg.AnchorPoint = Vector2.new(0.5, 0.5)
		icImg.Position = UDim2.fromScale(0.5, 0.5)

		local tLbl = Instance.new("TextLabel")
		tLbl.Position = UDim2.fromOffset(58, if tOpts.Code then 7 else 16)
		tLbl.Size = UDim2.new(1, -66, 0, 26)
		tLbl.BackgroundTransparency = 1
		tLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		tLbl.Text = tostring(tOpts.Title or "Tab")
		tLbl.TextSize = 20
		tLbl.TextColor3 = CurrentTheme.TextSecondary
		tLbl.TextXAlignment = Enum.TextXAlignment.Left
		tLbl.TextTruncate = Enum.TextTruncate.AtEnd
		tLbl.Parent = btn

		if tOpts.Code then
			local cLbl = Instance.new("TextLabel")
			cLbl.Position = UDim2.fromOffset(58, 34)
			cLbl.Size = UDim2.new(1, -66, 0, 16)
			cLbl.BackgroundTransparency = 1
			cLbl.FontFace = makeFont(Enum.FontWeight.Bold)
			cLbl.Text = string.upper(tostring(tOpts.Code))
			cLbl.TextSize = 13
			cLbl.TextColor3 = CurrentTheme.TextMuted
			cLbl.TextXAlignment = Enum.TextXAlignment.Left
			cLbl.Parent = btn
		end

		local badgeBox = Instance.new("Frame")
		badgeBox.AnchorPoint = Vector2.new(1, 0.5)
		badgeBox.Position = UDim2.new(1, -8, 0.5, 0)
		badgeBox.Size = UDim2.new(0, 0, 0, 22)
		badgeBox.AutomaticSize = Enum.AutomaticSize.X
		badgeBox.BackgroundColor3 = Color3.fromHex("#0D2B22")
		badgeBox.BorderSizePixel = 0
		badgeBox.Visible = tOpts.Badge ~= nil and tostring(tOpts.Badge) ~= ""
		badgeBox.Parent = btn
		addCorner(badgeBox, 1)
		addStroke(badgeBox, CurrentTheme.Emerald, 1, 0.45)
		addPadding(badgeBox, 0, 7, 0, 7)

		local badgeLbl = Instance.new("TextLabel")
		badgeLbl.Size = UDim2.new(0, 0, 1, 0)
		badgeLbl.AutomaticSize = Enum.AutomaticSize.X
		badgeLbl.BackgroundTransparency = 1
		badgeLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		badgeLbl.Text = tostring(tOpts.Badge or "")
		badgeLbl.TextSize = 13
		badgeLbl.TextColor3 = CurrentTheme.Emerald
		badgeLbl.Parent = badgeBox

		local page = Instance.new("ScrollingFrame")
		page.Name = "Page_" .. tostring(tOpts.Title or tabOrder)
		page.Size = UDim2.fromScale(1, 1)
		page.BackgroundTransparency = 1
		page.BorderSizePixel = 0
		page.ScrollBarThickness = 4
		page.ScrollBarImageColor3 = CurrentTheme.BorderStrong
		page.CanvasSize = UDim2.new(0, 0, 0, 0)
		page.AutomaticCanvasSize = Enum.AutomaticSize.Y
		page.Visible = false
		page.Parent = contentArea
		addPadding(page, 14, 18, 16, 18)

		local pList = Instance.new("UIListLayout")
		pList.SortOrder = Enum.SortOrder.LayoutOrder
		pList.Padding = UDim.new(0, 12)
		pList.Parent = page

		local tabObj = {
			_btn = btn,
			_stroke = bStroke,
			_icBox = icBox,
			_icStroke = icStroke,
			_icImg = icImg,
			_lbl = tLbl,
			_page = page,
		}

		function tabObj:SetBadge(txt)
			local s = tostring(txt or "")
			badgeLbl.Text = s
			badgeBox.Visible = (s ~= "" and s ~= "0")
		end

		function tabObj:Select()
			if win._activeTab == self then
				glideTo(self._btn)
				return
			end
			if win._activeTab then
				local p = win._activeTab
				p._page.Visible = false
				tween(p._btn, 0.14, { BackgroundTransparency = 1 })
				tween(p._stroke, 0.14, { Transparency = 1 })
				tween(p._icBox, 0.14, { BackgroundColor3 = Color3.fromHex("#131A26") })
				tween(p._icStroke, 0.14, { Color = CurrentTheme.Border })
				tween(p._icImg, 0.14, { ImageColor3 = CurrentTheme.TextMuted })
				tween(p._lbl, 0.14, { TextColor3 = CurrentTheme.TextSecondary })
			end
			win._activeTab = self
			self._page.Visible = true
			self._page.Position = UDim2.fromOffset(0, 12)
			tween(self._page, 0.22, { Position = UDim2.fromOffset(0, 0) })
			tween(self._btn, 0.16, { BackgroundTransparency = 0.1 })
			tween(self._stroke, 0.16, { Transparency = 0.55 })
			tween(self._icBox, 0.16, { BackgroundColor3 = CurrentTheme.AccentTint })
			tween(self._icStroke, 0.16, { Color = CurrentTheme.Accent })
			tween(self._icImg, 0.16, { ImageColor3 = CurrentTheme.Accent })
			tween(self._lbl, 0.16, { TextColor3 = CurrentTheme.Text })
			glideTo(self._btn)
		end

		btn.MouseEnter:Connect(function()
			if win._activeTab ~= tabObj then
				tween(btn, 0.12, { BackgroundTransparency = 0.72 })
				tween(tLbl, 0.12, { TextColor3 = CurrentTheme.Text })
			end
		end)
		btn.MouseLeave:Connect(function()
			if win._activeTab ~= tabObj then
				tween(btn, 0.12, { BackgroundTransparency = 1 })
				tween(tLbl, 0.12, { TextColor3 = CurrentTheme.TextSecondary })
			end
		end)
		btn.MouseButton1Click:Connect(function() tabObj:Select() end)

		attachContainer(tabObj, page, win)
		table.insert(win._tabs, tabObj)
		if #win._tabs == 1 then tabObj:Select() end
		return tabObj
	end

	function win:SelectTab(idxOrTab)
		if type(idxOrTab) == "number" then
			local t = self._tabs[idxOrTab]
			if t then t:Select() end
		elseif type(idxOrTab) == "table" and type(idxOrTab.Select) == "function" then
			idxOrTab:Select()
		end
	end

	return win
end

return MoraUI
