-- =====================================================================
-- MORA UI v2.0 — FLAGSHIP MODERN BENTO DASHBOARD LIBRARY
-- Designed exclusively for Mora Hub · Layered Carbon Glass + Cobalt Azure
-- Crisp Lucide Vector Icons · Spring Micro-Animations · Native Thai UX
--
-- Usage (from GitHub):
--   local MoraUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/7ameson/MoraHub/main/MoraUI.luau"))()
-- =====================================================================

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local MoraUI = {}
MoraUI.__index = MoraUI
MoraUI.Version = "2.0.0"

-- =====================================================================
-- DESIGN TOKENS (FLAGSHIP CARBON GLASS + LUMINOUS COBALT AZURE)
-- =====================================================================
local DEFAULT_THEME = {
	Name = "MoraHub",
	WindowBg = Color3.fromHex("#0D1017"),
	WindowBgEnd = Color3.fromHex("#121722"),
	SidebarBg = Color3.fromHex("#0F131C"),
	TopbarBg = Color3.fromHex("#101520"),
	FooterBg = Color3.fromHex("#0C1018"),
	CardBg = Color3.fromHex("#151B26"),
	CardBgEnd = Color3.fromHex("#121721"),
	CardHover = Color3.fromHex("#1B2332"),
	ElementBg = Color3.fromHex("#1A2130"),
	ElementHover = Color3.fromHex("#222B3E"),
	InputBg = Color3.fromHex("#0E121B"),
	Border = Color3.fromHex("#242E40"),
	BorderStrong = Color3.fromHex("#34445E"),
	Accent = Color3.fromHex("#38BDF8"),
	AccentMid = Color3.fromHex("#2EA3E6"),
	AccentDeep = Color3.fromHex("#0D7AC4"),
	AccentTint = Color3.fromHex("#14283D"),
	Text = Color3.fromHex("#F8FAFC"),
	TextSecondary = Color3.fromHex("#AEBCD0"),
	TextMuted = Color3.fromHex("#75859C"),
	Success = Color3.fromHex("#10B981"),
	Warning = Color3.fromHex("#F59E0B"),
	Danger = Color3.fromHex("#EF4444"),
	SwitchOff = Color3.fromHex("#2A3446"),
}

local ACTIVE_FONT_PATH = "rbxasset://fonts/families/BuilderSans.json"
local Themes = { MoraHub = DEFAULT_THEME }
local CurrentTheme = DEFAULT_THEME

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
	["ship"] = "rbxassetid://7733911490", -- anchor/marine
	["anchor"] = "rbxassetid://7733911490",
	["sliders-horizontal"] = "rbxassetid://7734058803",
	["sliders"] = "rbxassetid://7734058803",
	["filter"] = "rbxassetid://7733798407",
	["fish"] = "rbxassetid://7733924216", -- compass/sea
	["compass"] = "rbxassetid://7733924216",
	["sprout"] = "rbxassetid://7743872071",
	["leaf"] = "rbxassetid://7743872071",
	["store"] = "rbxassetid://7734056813", -- shopping-cart
	["shopping-bag"] = "rbxassetid://7734056747",
	["shopping-cart"] = "rbxassetid://7734056813",
	["settings"] = "rbxassetid://7734053495",
	["power"] = "rbxassetid://7734042493",
	["play"] = "rbxassetid://7743871480",
	["zap"] = "rbxassetid://7733798747", -- flame/instant action
	["flame"] = "rbxassetid://7733798747",
	["navigation"] = "rbxassetid://7734020989",
	["droplets"] = "rbxassetid://7733771078",
	["droplet"] = "rbxassetid://7733770982",
	["fuel"] = "rbxassetid://7733799969", -- gauge
	["gauge"] = "rbxassetid://7733799969",
	["trash-2"] = "rbxassetid://7743873772",
	["coins"] = "rbxassetid://7743866529",
	["wallet"] = "rbxassetid://7743877573",
	["repeat"] = "rbxassetid://7734051454",
	["refresh-cw"] = "rbxassetid://7734051052",
	["package"] = "rbxassetid://7734021469",
	["bike"] = "rbxassetid://7733678330",
	["sparkles"] = "rbxassetid://7734068321", -- star
	["star"] = "rbxassetid://7734068321",
	["footprints"] = "rbxassetid://7733992789", -- map-pin
	["map-pin"] = "rbxassetid://7733992789",
	["undo-2"] = "rbxassetid://7743874974",
	["undo"] = "rbxassetid://7743874974",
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
	["search"] = "rbxassetid://7734052925",
	["activity"] = "rbxassetid://7733655755",
	["trending-up"] = "rbxassetid://7743874262",
	["bar-chart-2"] = "rbxassetid://7733674239",
	["layers"] = "rbxassetid://7743868936",
	["cpu"] = "rbxassetid://7733765045",
	["save"] = "rbxassetid://7734052335",
	["award"] = "rbxassetid://7733673987",
}

local function isImageAsset(str)
	if type(str) ~= "string" or str == "" then
		return false
	end
	return string.find(str, "://", 1, true) ~= nil or string.sub(str, 1, 13) == "rbxassetid://"
end

local function resolveIconAsset(iconName, fallbackKey)
	if isImageAsset(iconName) then
		return iconName
	end
	if type(iconName) == "string" and iconName ~= "" then
		local id = LUCIDE_ICONS[string.lower(iconName)]
		if id then
			return id
		end
	end
	return LUCIDE_ICONS[fallbackKey or "compass"] or "rbxassetid://7733924216"
end

local function createIconImage(parent, iconName, sizePx, color, fallbackKey)
	local img = Instance.new("ImageLabel")
	img.Name = "Icon"
	img.Size = UDim2.fromOffset(sizePx or 16, sizePx or 16)
	img.BackgroundTransparency = 1
	img.Image = resolveIconAsset(iconName, fallbackKey)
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
	local info = TweenInfo.new(
		duration or 0.2,
		style or Enum.EasingStyle.Quint,
		dir or Enum.EasingDirection.Out
	)
	local tw = TweenService:Create(inst, info, props)
	tw:Play()
	return tw
end

local function addCorner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 8)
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

local function addGradient(parent, colorA, colorB, rotation, transSeq)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new(colorA, colorB)
	g.Rotation = rotation or 90
	if transSeq then
		g.Transparency = transSeq
	end
	g.Parent = parent
	return g
end

local function addPadding(parent, top, right, bottom, left)
	local p = Instance.new("UIPadding")
	p.PaddingTop = UDim.new(0, top or 0)
	p.PaddingRight = UDim.new(0, right or top or 0)
	p.PaddingBottom = UDim.new(0, bottom or top or 0)
	p.PaddingLeft = UDim.new(0, left or right or top or 0)
	p.Parent = parent
	return p
end

local function formatNumberStep(val, step)
	if step and step < 1 then
		local decimals = math.max(1, math.ceil(-math.log10(step)))
		return string.format("%." .. tostring(decimals) .. "f", val)
	end
	return tostring(math.floor(val + 0.5))
end

-- =====================================================================
-- PUBLIC THEME & FONT CONFIG
-- =====================================================================
function MoraUI:SetFont(fontPath)
	if type(fontPath) == "string" and fontPath ~= "" then
		ACTIVE_FONT_PATH = fontPath
	end
end

function MoraUI:AddTheme(themeTbl)
	if type(themeTbl) ~= "table" or type(themeTbl.Name) ~= "string" then
		return
	end
	local merged = {}
	for k, v in pairs(DEFAULT_THEME) do
		merged[k] = v
	end
	if themeTbl.Background then merged.WindowBg = themeTbl.Background end
	if themeTbl.ElementBackground then merged.ElementBg = themeTbl.ElementBackground end
	if themeTbl.Outline then merged.Accent = themeTbl.Outline end
	if themeTbl.Primary then merged.AccentDeep = themeTbl.Primary end
	if themeTbl.Text then merged.Text = themeTbl.Text end
	for k, v in pairs(themeTbl) do
		if merged[k] ~= nil then
			merged[k] = v
		end
	end
	Themes[themeTbl.Name] = merged
end

function MoraUI:SetTheme(name)
	if Themes[name] then
		CurrentTheme = Themes[name]
	end
end

-- =====================================================================
-- GLOBAL STACKED BENTO TOAST NOTIFICATIONS (SLIDE-IN + PROGRESS BAR)
-- =====================================================================
local notifyGui = nil
local notifyStack = nil

local function ensureNotifyContainer()
	if notifyGui and notifyGui.Parent then
		return notifyStack
	end
	local parent = getGuiParent()
	pcall(function()
		local old = parent:FindFirstChild("MoraUI_Notifications")
		if old then
			old:Destroy()
		end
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
	stack.Size = UDim2.fromOffset(340, 0)
	stack.AutomaticSize = Enum.AutomaticSize.Y
	stack.BackgroundTransparency = 1
	stack.Parent = sg

	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	layout.Padding = UDim.new(0, 10)
	layout.Parent = stack

	notifyGui = sg
	notifyStack = stack
	return stack
end

function MoraUI:Notify(opts)
	if type(opts) ~= "table" then
		return
	end
	local title = tostring(opts.Title or "Mora Hub")
	local content = tostring(opts.Content or opts.Desc or "")
	local duration = tonumber(opts.Duration) or 4
	local iconName = opts.Icon
	local accentColor = CurrentTheme.Accent

	if opts.Type == "success" or iconName == "check" or iconName == "sprout" then
		accentColor = CurrentTheme.Success
	elseif opts.Type == "warning" or iconName == "bell" then
		accentColor = CurrentTheme.Warning
	elseif opts.Type == "error" or iconName == "trash-2" then
		accentColor = CurrentTheme.Danger
	elseif typeof(opts.Color) == "Color3" then
		accentColor = opts.Color
	end

	local stack = ensureNotifyContainer()

	-- Outer wrapper enables slide-in horizontal offset inside UIListLayout
	local holder = Instance.new("Frame")
	holder.Name = "ToastHolder"
	holder.Size = UDim2.new(1, 0, 0, 0)
	holder.AutomaticSize = Enum.AutomaticSize.Y
	holder.BackgroundTransparency = 1
	holder.Parent = stack

	local toast = Instance.new("Frame")
	toast.Name = "Toast"
	toast.Position = UDim2.fromOffset(48, 0)
	toast.Size = UDim2.new(1, 0, 0, 0)
	toast.AutomaticSize = Enum.AutomaticSize.Y
	toast.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	toast.BackgroundTransparency = 1
	toast.BorderSizePixel = 0
	toast.ClipsDescendants = true
	toast.Parent = holder
	addCorner(toast, 12)
	addGradient(toast, CurrentTheme.CardHover, CurrentTheme.CardBgEnd, 135)
	local stroke = addStroke(toast, accentColor, 1, 1)

	-- Soft left ambient glow strip
	local accentBar = Instance.new("Frame")
	accentBar.Size = UDim2.new(0, 3, 1, -18)
	accentBar.Position = UDim2.fromOffset(0, 9)
	accentBar.BackgroundColor3 = accentColor
	accentBar.BorderSizePixel = 0
	accentBar.Parent = toast
	addCorner(accentBar, 2)

	local body = Instance.new("Frame")
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.BackgroundTransparency = 1
	body.Parent = toast
	addPadding(body, 12, 14, 15, 14)

	local badge = Instance.new("Frame")
	badge.Size = UDim2.fromOffset(30, 30)
	badge.Position = UDim2.fromOffset(0, 1)
	badge.BackgroundColor3 = accentColor
	badge.BackgroundTransparency = 0.85
	badge.BorderSizePixel = 0
	badge.Parent = body
	addCorner(badge, 9)
	addStroke(badge, accentColor, 1, 0.7)

	local badgeIcon = createIconImage(badge, iconName, 16, accentColor, "info")
	badgeIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	badgeIcon.Position = UDim2.fromScale(0.5, 0.5)

	local textCol = Instance.new("Frame")
	textCol.Position = UDim2.fromOffset(40, 0)
	textCol.Size = UDim2.new(1, -40, 0, 0)
	textCol.AutomaticSize = Enum.AutomaticSize.Y
	textCol.BackgroundTransparency = 1
	textCol.Parent = body

	local textLayout = Instance.new("UIListLayout")
	textLayout.SortOrder = Enum.SortOrder.LayoutOrder
	textLayout.Padding = UDim.new(0, 3)
	textLayout.Parent = textCol

	local titleLbl = Instance.new("TextLabel")
	titleLbl.LayoutOrder = 1
	titleLbl.Size = UDim2.new(1, 0, 0, 0)
	titleLbl.AutomaticSize = Enum.AutomaticSize.Y
	titleLbl.BackgroundTransparency = 1
	titleLbl.FontFace = makeFont(Enum.FontWeight.Bold)
	titleLbl.Text = title
	titleLbl.TextSize = 14
	titleLbl.TextColor3 = CurrentTheme.Text
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.TextWrapped = true
	titleLbl.LineHeight = 1.18
	titleLbl.Parent = textCol

	if content ~= "" then
		local descLbl = Instance.new("TextLabel")
		descLbl.LayoutOrder = 2
		descLbl.Size = UDim2.new(1, 0, 0, 0)
		descLbl.AutomaticSize = Enum.AutomaticSize.Y
		descLbl.BackgroundTransparency = 1
		descLbl.FontFace = makeFont(Enum.FontWeight.Regular)
		descLbl.Text = content
		descLbl.TextSize = 13
		descLbl.TextColor3 = CurrentTheme.TextSecondary
		descLbl.TextXAlignment = Enum.TextXAlignment.Left
		descLbl.TextWrapped = true
		descLbl.LineHeight = 1.22
		descLbl.Parent = textCol
	end

	-- Bottom animated countdown line
	local progBg = Instance.new("Frame")
	progBg.AnchorPoint = Vector2.new(0, 1)
	progBg.Position = UDim2.new(0, 0, 1, 0)
	progBg.Size = UDim2.new(1, 0, 0, 3)
	progBg.BackgroundColor3 = CurrentTheme.InputBg
	progBg.BackgroundTransparency = 0.2
	progBg.BorderSizePixel = 0
	progBg.Parent = toast

	local progFill = Instance.new("Frame")
	progFill.Size = UDim2.fromScale(1, 1)
	progFill.BackgroundColor3 = accentColor
	progFill.BorderSizePixel = 0
	progFill.Parent = progBg

	-- Smooth spring slide-in
	tween(toast, 0.32, { Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 0.04 }, Enum.EasingStyle.Back)
	tween(stroke, 0.28, { Transparency = 0.55 })
	tween(progFill, duration, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)

	local dismissed = false
	local function dismiss()
		if dismissed then return end
		dismissed = true
		tween(toast, 0.24, { Position = UDim2.fromOffset(56, 0), BackgroundTransparency = 1 }, Enum.EasingStyle.Quint)
		tween(stroke, 0.2, { Transparency = 1 })
		for _, d in ipairs(toast:GetDescendants()) do
			if d:IsA("TextLabel") then
				tween(d, 0.18, { TextTransparency = 1 })
			elseif d:IsA("ImageLabel") then
				tween(d, 0.18, { ImageTransparency = 1 })
			elseif d:IsA("Frame") then
				tween(d, 0.18, { BackgroundTransparency = 1 })
			end
		end
		task.delay(0.26, function()
			if holder and holder.Parent then
				holder:Destroy()
			end
		end)
	end

	local clickDismiss = Instance.new("TextButton")
	clickDismiss.Size = UDim2.fromScale(1, 1)
	clickDismiss.BackgroundTransparency = 1
	clickDismiss.Text = ""
	clickDismiss.ZIndex = 10
	clickDismiss.Parent = toast
	clickDismiss.MouseButton1Click:Connect(dismiss)

	task.delay(duration, dismiss)
end

-- =====================================================================
-- SHARED COMPONENT BUILDER (TABS, SECTIONS, AND GROUPS)
-- =====================================================================
local function attachContainerMethods(containerObj, parentFrame, windowRef)
	local nextOrder = 0
	local function getOrder()
		nextOrder += 1
		return nextOrder
	end

	-- -----------------------------------------------------------------
	-- 1. HERO BENTO KPI GRID (2-4 GLOWING STAT CARDS + PROGRESS BARS)
	-- -----------------------------------------------------------------
	function containerObj:KPIGrid(cardsConfig)
		local cards = cardsConfig or {}
		local count = math.max(1, #cards)

		local gridHolder = Instance.new("Frame")
		gridHolder.Name = "KPIGrid"
		gridHolder.LayoutOrder = getOrder()
		gridHolder.Size = UDim2.new(1, 0, 0, 102)
		gridHolder.BackgroundTransparency = 1
		gridHolder.Parent = parentFrame

		local gap = 10
		local cardHandles = {}
		local cardHandlesById = {}

		local defaultCardIcons = {
			crate = "package",
			fuel = "gauge",
			money = "coins",
			key = "key",
		}

		for idx, cfg in ipairs(cards) do
			local accent = cfg.AccentColor or CurrentTheme.Accent
			local card = Instance.new("Frame")
			card.Name = "KPI_" .. tostring(cfg.Id or idx)
			card.Size = UDim2.new(1 / count, -gap * (count - 1) / count, 1, 0)
			card.Position = UDim2.new((idx - 1) / count, (idx - 1) * gap / count, 0, 0)
			card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			card.BorderSizePixel = 0
			card.ClipsDescendants = true
			card.Parent = gridHolder
			addCorner(card, 13)
			addGradient(card, CurrentTheme.CardHover, CurrentTheme.CardBgEnd, 145)
			local cardStroke = addStroke(card, CurrentTheme.Border, 1, 0.15)

			-- Luminous top hairline accent gradient
			local topLine = Instance.new("Frame")
			topLine.Size = UDim2.new(1, 0, 0, 2)
			topLine.BackgroundColor3 = accent
			topLine.BorderSizePixel = 0
			topLine.Parent = card
			local topLineGrad = Instance.new("UIGradient")
			topLineGrad.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.1),
				NumberSequenceKeypoint.new(0.65, 0.35),
				NumberSequenceKeypoint.new(1, 0.92),
			})
			topLineGrad.Parent = topLine

			-- Subtle radial corner sheen
			local cornerGlow = Instance.new("Frame")
			cornerGlow.AnchorPoint = Vector2.new(1, 0)
			cornerGlow.Position = UDim2.new(1, 18, 0, -18)
			cornerGlow.Size = UDim2.fromOffset(72, 72)
			cornerGlow.BackgroundColor3 = accent
			cornerGlow.BackgroundTransparency = 0.88
			cornerGlow.BorderSizePixel = 0
			cornerGlow.Parent = card
			addCorner(cornerGlow, 36)

			local inner = Instance.new("Frame")
			inner.Size = UDim2.fromScale(1, 1)
			inner.BackgroundTransparency = 1
			inner.Parent = card
			addPadding(inner, 11, 12, 11, 12)

			-- Header Row: Title + Tinted Icon Badge on right
			local headerRow = Instance.new("Frame")
			headerRow.Size = UDim2.new(1, 0, 0, 24)
			headerRow.BackgroundTransparency = 1
			headerRow.Parent = inner

			local titleLbl = Instance.new("TextLabel")
			titleLbl.Size = UDim2.new(1, -30, 1, 0)
			titleLbl.BackgroundTransparency = 1
			titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
			titleLbl.Text = tostring(cfg.Title or "Metric")
			titleLbl.TextSize = 13
			titleLbl.TextColor3 = CurrentTheme.TextSecondary
			titleLbl.TextXAlignment = Enum.TextXAlignment.Left
			titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
			titleLbl.Parent = headerRow

			local iconBadge = Instance.new("Frame")
			iconBadge.AnchorPoint = Vector2.new(1, 0.5)
			iconBadge.Position = UDim2.new(1, 0, 0.5, 0)
			iconBadge.Size = UDim2.fromOffset(24, 24)
			iconBadge.BackgroundColor3 = accent
			iconBadge.BackgroundTransparency = 0.84
			iconBadge.BorderSizePixel = 0
			iconBadge.Parent = headerRow
			addCorner(iconBadge, 7)

			local kpiIcon = createIconImage(iconBadge, cfg.Icon or defaultCardIcons[cfg.Id] or "activity", 13, accent, "activity")
			kpiIcon.AnchorPoint = Vector2.new(0.5, 0.5)
			kpiIcon.Position = UDim2.fromScale(0.5, 0.5)

			-- Big Hero Value
			local valueLbl = Instance.new("TextLabel")
			valueLbl.Position = UDim2.fromOffset(0, 27)
			valueLbl.Size = UDim2.new(1, 0, 0, 26)
			valueLbl.BackgroundTransparency = 1
			valueLbl.FontFace = makeFont(Enum.FontWeight.Bold)
			valueLbl.Text = tostring(cfg.Value or "-")
			valueLbl.TextSize = 21
			valueLbl.TextColor3 = CurrentTheme.Text
			valueLbl.TextXAlignment = Enum.TextXAlignment.Left
			valueLbl.TextTruncate = Enum.TextTruncate.AtEnd
			valueLbl.Parent = inner

			-- Subtext
			local subLbl = Instance.new("TextLabel")
			subLbl.Position = UDim2.fromOffset(0, 55)
			subLbl.Size = UDim2.new(1, 0, 0, 16)
			subLbl.BackgroundTransparency = 1
			subLbl.FontFace = makeFont(Enum.FontWeight.Regular)
			subLbl.Text = tostring(cfg.Subtext or "")
			subLbl.TextSize = 12
			subLbl.TextColor3 = CurrentTheme.TextMuted
			subLbl.TextXAlignment = Enum.TextXAlignment.Left
			subLbl.TextTruncate = Enum.TextTruncate.AtEnd
			subLbl.Parent = inner

			-- Sleek Progress Bar
			local progTrack = Instance.new("Frame")
			progTrack.AnchorPoint = Vector2.new(0, 1)
			progTrack.Position = UDim2.new(0, 0, 1, 0)
			progTrack.Size = UDim2.new(1, 0, 0, 5)
			progTrack.BackgroundColor3 = CurrentTheme.InputBg
			progTrack.BorderSizePixel = 0
			progTrack.Visible = cfg.Progress ~= nil
			progTrack.Parent = inner
			addCorner(progTrack, 3)

			local progFill = Instance.new("Frame")
			progFill.Size = UDim2.fromScale(math.clamp(tonumber(cfg.Progress) or 0, 0, 1), 1)
			progFill.BackgroundColor3 = accent
			progFill.BorderSizePixel = 0
			progFill.Parent = progTrack
			addCorner(progFill, 3)

			-- Hover lift micro-interaction
			local cardScale = Instance.new("UIScale")
			cardScale.Scale = 1
			cardScale.Parent = card

			card.MouseEnter:Connect(function()
				tween(cardStroke, 0.18, { Color = accent, Transparency = 0.35 })
				tween(cornerGlow, 0.22, { BackgroundTransparency = 0.78 })
				tween(cardScale, 0.18, { Scale = 1.015 })
			end)
			card.MouseLeave:Connect(function()
				tween(cardStroke, 0.18, { Color = CurrentTheme.Border, Transparency = 0.15 })
				tween(cornerGlow, 0.22, { BackgroundTransparency = 0.88 })
				tween(cardScale, 0.18, { Scale = 1 })
			end)

			local handle = {}
			function handle:SetTitle(t)
				titleLbl.Text = tostring(t or "")
			end
			function handle:SetValue(v)
				local s = tostring(v or "-")
				if valueLbl.Text ~= s then
					valueLbl.Text = s
				end
			end
			function handle:SetSubtext(s)
				subLbl.Text = tostring(s or "")
			end
			function handle:SetProgress(p)
				if p == nil then
					progTrack.Visible = false
				else
					progTrack.Visible = true
					tween(progFill, 0.35, { Size = UDim2.fromScale(math.clamp(tonumber(p) or 0, 0, 1), 1) })
				end
			end
			function handle:SetColor(c)
				if typeof(c) == "Color3" then
					accent = c
					tween(topLine, 0.25, { BackgroundColor3 = c })
					tween(cornerGlow, 0.25, { BackgroundColor3 = c })
					tween(iconBadge, 0.25, { BackgroundColor3 = c })
					tween(kpiIcon, 0.25, { ImageColor3 = c })
					tween(progFill, 0.25, { BackgroundColor3 = c })
				end
			end
			function handle:Update(data)
				if type(data) ~= "table" then return end
				if data.Title ~= nil then self:SetTitle(data.Title) end
				if data.Value ~= nil then self:SetValue(data.Value) end
				if data.Subtext ~= nil then self:SetSubtext(data.Subtext) end
				if data.Progress ~= nil then self:SetProgress(data.Progress) end
				if data.AccentColor ~= nil then self:SetColor(data.AccentColor) end
			end

			table.insert(cardHandles, handle)
			if cfg.Id then
				cardHandlesById[cfg.Id] = handle
			end
		end

		local gridCtrl = {}
		function gridCtrl:GetCard(idOrIdx)
			return cardHandlesById[idOrIdx] or cardHandles[idOrIdx]
		end
		function gridCtrl:Update(idOrIdx, data)
			local h = self:GetCard(idOrIdx)
			if h then
				h:Update(data)
			end
		end
		return gridCtrl
	end

	-- -----------------------------------------------------------------
	-- 2. ELEVATED BENTO INFO CARD (PARAGRAPH)
	-- -----------------------------------------------------------------
	function containerObj:Paragraph(opts)
		opts = opts or {}
		local accent = opts.AccentColor or CurrentTheme.AccentMid

		local card = Instance.new("Frame")
		card.Name = "ParagraphCard"
		card.LayoutOrder = getOrder()
		card.Size = UDim2.new(1, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		card.BorderSizePixel = 0
		card.Parent = parentFrame
		addCorner(card, 12)
		addGradient(card, CurrentTheme.CardBg, CurrentTheme.CardBgEnd, 135)
		local stroke = addStroke(card, CurrentTheme.Border, 1, 0.15)

		local leftBar = Instance.new("Frame")
		leftBar.Size = UDim2.new(0, 3, 1, -20)
		leftBar.Position = UDim2.fromOffset(0, 10)
		leftBar.BackgroundColor3 = accent
		leftBar.BorderSizePixel = 0
		leftBar.Parent = card
		addCorner(leftBar, 2)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = card
		addPadding(inner, 12, 16, 13, 17)

		local col = Instance.new("UIListLayout")
		col.SortOrder = Enum.SortOrder.LayoutOrder
		col.Padding = UDim.new(0, 5)
		col.Parent = inner

		local titleLbl = Instance.new("TextLabel")
		titleLbl.LayoutOrder = 1
		titleLbl.Size = UDim2.new(1, 0, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.Y
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		titleLbl.Text = tostring(opts.Title or "")
		titleLbl.TextSize = 15
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextWrapped = true
		titleLbl.LineHeight = 1.2
		titleLbl.Parent = inner

		local descLbl = Instance.new("TextLabel")
		descLbl.LayoutOrder = 2
		descLbl.Size = UDim2.new(1, 0, 0, 0)
		descLbl.AutomaticSize = Enum.AutomaticSize.Y
		descLbl.BackgroundTransparency = 1
		descLbl.FontFace = makeFont(Enum.FontWeight.Regular)
		descLbl.Text = tostring(opts.Desc or opts.Content or "")
		descLbl.TextSize = 13
		descLbl.TextColor3 = CurrentTheme.TextSecondary
		descLbl.TextXAlignment = Enum.TextXAlignment.Left
		descLbl.TextWrapped = true
		descLbl.LineHeight = 1.32
		descLbl.Parent = inner

		card.MouseEnter:Connect(function()
			tween(stroke, 0.16, { Color = CurrentTheme.BorderStrong, Transparency = 0 })
		end)
		card.MouseLeave:Connect(function()
			tween(stroke, 0.16, { Color = CurrentTheme.Border, Transparency = 0.15 })
		end)

		local handle = {}
		function handle:SetTitle(t)
			titleLbl.Text = tostring(t or "")
		end
		function handle:SetDesc(d)
			descLbl.Text = tostring(d or "")
		end
		function handle:SetColor(c)
			if typeof(c) == "Color3" then
				tween(leftBar, 0.2, { BackgroundColor3 = c })
			end
		end
		return handle
	end

	-- -----------------------------------------------------------------
	-- 3. SPRING TOGGLE SWITCH ROW (ELASTIC KNOB + GLOW HALO)
	-- -----------------------------------------------------------------
	function containerObj:Toggle(opts)
		opts = opts or {}
		local state = opts.Value == true
		local callback = opts.Callback

		local row = Instance.new("Frame")
		row.Name = "ToggleRow"
		row.LayoutOrder = getOrder()
		row.Size = UDim2.new(1, 0, 0, 0)
		row.AutomaticSize = Enum.AutomaticSize.Y
		row.BackgroundColor3 = if state then CurrentTheme.AccentTint else CurrentTheme.ElementBg
		row.BackgroundTransparency = if state then 0.35 else 0.32
		row.BorderSizePixel = 0
		row.Parent = parentFrame
		addCorner(row, 11)
		local rowStroke = addStroke(row, if state then CurrentTheme.AccentMid else CurrentTheme.Border, 1, if state then 0.55 else 0.35)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = row
		addPadding(inner, 11, 14, 11, 13)

		local leftIconOffset = 0
		local iconBox = nil
		local iconImg = nil
		if opts.Icon then
			leftIconOffset = 40
			iconBox = Instance.new("Frame")
			iconBox.Size = UDim2.fromOffset(30, 30)
			iconBox.AnchorPoint = Vector2.new(0, 0.5)
			iconBox.Position = UDim2.new(0, 0, 0.5, 0)
			iconBox.BackgroundColor3 = if state then CurrentTheme.AccentMid else CurrentTheme.InputBg
			iconBox.BackgroundTransparency = if state then 0.8 else 0.1
			iconBox.BorderSizePixel = 0
			iconBox.Parent = inner
			addCorner(iconBox, 8)
			addStroke(iconBox, if state then CurrentTheme.Accent else CurrentTheme.Border, 1, 0.55)

			iconImg = createIconImage(iconBox, opts.Icon, 15, if state then CurrentTheme.Accent else CurrentTheme.TextSecondary, "power")
			iconImg.AnchorPoint = Vector2.new(0.5, 0.5)
			iconImg.Position = UDim2.fromScale(0.5, 0.5)
		end

		local textCol = Instance.new("Frame")
		textCol.Position = UDim2.fromOffset(leftIconOffset, 0)
		textCol.Size = UDim2.new(1, -(leftIconOffset + 58), 0, 0)
		textCol.AutomaticSize = Enum.AutomaticSize.Y
		textCol.BackgroundTransparency = 1
		textCol.Parent = inner

		local textLayout = Instance.new("UIListLayout")
		textLayout.SortOrder = Enum.SortOrder.LayoutOrder
		textLayout.Padding = UDim.new(0, 3)
		textLayout.Parent = textCol

		local titleLbl = Instance.new("TextLabel")
		titleLbl.LayoutOrder = 1
		titleLbl.Size = UDim2.new(1, 0, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.Y
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "Toggle")
		titleLbl.TextSize = 15
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextWrapped = true
		titleLbl.LineHeight = 1.18
		titleLbl.Parent = textCol

		if opts.Desc and opts.Desc ~= "" then
			local descLbl = Instance.new("TextLabel")
			descLbl.LayoutOrder = 2
			descLbl.Size = UDim2.new(1, 0, 0, 0)
			descLbl.AutomaticSize = Enum.AutomaticSize.Y
			descLbl.BackgroundTransparency = 1
			descLbl.FontFace = makeFont(Enum.FontWeight.Regular)
			descLbl.Text = tostring(opts.Desc)
			descLbl.TextSize = 13
			descLbl.TextColor3 = CurrentTheme.TextSecondary
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextWrapped = true
			descLbl.LineHeight = 1.22
			descLbl.Parent = textCol
		end

		-- Premium Pill Switch with Glow
		local track = Instance.new("Frame")
		track.AnchorPoint = Vector2.new(1, 0.5)
		track.Position = UDim2.new(1, 0, 0.5, 0)
		track.Size = UDim2.fromOffset(48, 26)
		track.BackgroundColor3 = if state then CurrentTheme.AccentMid else CurrentTheme.SwitchOff
		track.BorderSizePixel = 0
		track.Parent = inner
		addCorner(track, 13)
		local trackStroke = addStroke(track, if state then CurrentTheme.Accent else CurrentTheme.BorderStrong, 1.2, if state then 0.2 else 0.4)

		local knob = Instance.new("Frame")
		knob.AnchorPoint = Vector2.new(0.5, 0.5)
		knob.Position = if state then UDim2.new(1, -13, 0.5, 0) else UDim2.new(0, 13, 0.5, 0)
		knob.Size = UDim2.fromOffset(20, 20)
		knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		knob.BorderSizePixel = 0
		knob.Parent = track
		addCorner(knob, 10)

		local clickBtn = Instance.new("TextButton")
		clickBtn.Size = UDim2.fromScale(1, 1)
		clickBtn.BackgroundTransparency = 1
		clickBtn.Text = ""
		clickBtn.ZIndex = 5
		clickBtn.Parent = row

		local function renderState(animated)
			local targetTrackBg = if state then CurrentTheme.AccentMid else CurrentTheme.SwitchOff
			local targetTrackStroke = if state then CurrentTheme.Accent else CurrentTheme.BorderStrong
			local targetTrackStrokeTrans = if state then 0.15 else 0.4
			local targetKnobPos = if state then UDim2.new(1, -13, 0.5, 0) else UDim2.new(0, 13, 0.5, 0)
			local targetRowBg = if state then CurrentTheme.AccentTint else CurrentTheme.ElementBg
			local targetRowStroke = if state then CurrentTheme.AccentMid else CurrentTheme.Border
			local targetRowStrokeTrans = if state then 0.55 else 0.35

			if animated then
				tween(track, 0.22, { BackgroundColor3 = targetTrackBg })
				tween(trackStroke, 0.22, { Color = targetTrackStroke, Transparency = targetTrackStrokeTrans })
				-- Elastic stretch + glide!
				tween(knob, 0.1, { Size = UDim2.fromOffset(24, 18) })
				tween(knob, 0.26, { Position = targetKnobPos }, Enum.EasingStyle.Back)
				task.delay(0.11, function()
					if knob and knob.Parent then
						tween(knob, 0.16, { Size = UDim2.fromOffset(20, 20) }, Enum.EasingStyle.Back)
					end
				end)
				tween(row, 0.22, { BackgroundColor3 = targetRowBg, BackgroundTransparency = if state then 0.35 else 0.32 })
				tween(rowStroke, 0.22, { Color = targetRowStroke, Transparency = targetRowStrokeTrans })
				if iconBox and iconImg then
					tween(iconBox, 0.2, { BackgroundColor3 = if state then CurrentTheme.AccentMid else CurrentTheme.InputBg, BackgroundTransparency = if state then 0.8 else 0.1 })
					tween(iconImg, 0.2, { ImageColor3 = if state then CurrentTheme.Accent else CurrentTheme.TextSecondary })
				end
			else
				track.BackgroundColor3 = targetTrackBg
				trackStroke.Color = targetTrackStroke
				knob.Position = targetKnobPos
				row.BackgroundColor3 = targetRowBg
				rowStroke.Color = targetRowStroke
			end
		end

		clickBtn.MouseEnter:Connect(function()
			tween(row, 0.15, { BackgroundTransparency = 0.12 })
			tween(rowStroke, 0.15, { Color = CurrentTheme.Accent, Transparency = 0.35 })
		end)
		clickBtn.MouseLeave:Connect(function()
			tween(row, 0.15, { BackgroundTransparency = if state then 0.35 else 0.32 })
			tween(rowStroke, 0.15, { Color = if state then CurrentTheme.AccentMid else CurrentTheme.Border, Transparency = if state then 0.55 else 0.35 })
		end)

		local handle = {}
		function handle:Set(newVal, silent)
			state = (newVal == true)
			renderState(true)
			if not silent and type(callback) == "function" then
				task.spawn(callback, state)
			end
		end
		function handle:Get()
			return state
		end

		clickBtn.MouseButton1Click:Connect(function()
			handle:Set(not state, false)
		end)

		return handle
	end

	-- -----------------------------------------------------------------
	-- 4. INTERACTIVE SLIDER ROW (GROWING THUMB + LIVE BADGE)
	-- -----------------------------------------------------------------
	function containerObj:Slider(opts)
		opts = opts or {}
		local valCfg = opts.Value or {}
		local minVal = tonumber(valCfg.Min or opts.Min) or 0
		local maxVal = tonumber(valCfg.Max or opts.Max) or 100
		local step = tonumber(opts.Step) or 1
		local currentVal = math.clamp(tonumber(valCfg.Default or opts.Default) or minVal, minVal, maxVal)
		local callback = opts.Callback

		local row = Instance.new("Frame")
		row.Name = "SliderRow"
		row.LayoutOrder = getOrder()
		row.Size = UDim2.new(1, 0, 0, 0)
		row.AutomaticSize = Enum.AutomaticSize.Y
		row.BackgroundColor3 = CurrentTheme.ElementBg
		row.BackgroundTransparency = 0.32
		row.BorderSizePixel = 0
		row.Parent = parentFrame
		addCorner(row, 11)
		local rowStroke = addStroke(row, CurrentTheme.Border, 1, 0.35)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = row
		addPadding(inner, 11, 14, 13, 14)

		local vLayout = Instance.new("UIListLayout")
		vLayout.SortOrder = Enum.SortOrder.LayoutOrder
		vLayout.Padding = UDim.new(0, 6)
		vLayout.Parent = inner

		local topRow = Instance.new("Frame")
		topRow.LayoutOrder = 1
		topRow.Size = UDim2.new(1, 0, 0, 0)
		topRow.AutomaticSize = Enum.AutomaticSize.Y
		topRow.BackgroundTransparency = 1
		topRow.Parent = inner

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -76, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.Y
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "Slider")
		titleLbl.TextSize = 15
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextWrapped = true
		titleLbl.LineHeight = 1.18
		titleLbl.Parent = topRow

		local valBadge = Instance.new("Frame")
		valBadge.AnchorPoint = Vector2.new(1, 0)
		valBadge.Position = UDim2.new(1, 0, 0, 0)
		valBadge.Size = UDim2.fromOffset(64, 24)
		valBadge.BackgroundColor3 = CurrentTheme.AccentTint
		valBadge.BorderSizePixel = 0
		valBadge.Parent = topRow
		addCorner(valBadge, 7)
		addStroke(valBadge, CurrentTheme.AccentMid, 1, 0.5)

		local valLbl = Instance.new("TextLabel")
		valLbl.Size = UDim2.fromScale(1, 1)
		valLbl.BackgroundTransparency = 1
		valLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		valLbl.Text = formatNumberStep(currentVal, step)
		valLbl.TextSize = 13
		valLbl.TextColor3 = CurrentTheme.Accent
		valLbl.Parent = valBadge

		if opts.Desc and opts.Desc ~= "" then
			local descLbl = Instance.new("TextLabel")
			descLbl.LayoutOrder = 2
			descLbl.Size = UDim2.new(1, 0, 0, 0)
			descLbl.AutomaticSize = Enum.AutomaticSize.Y
			descLbl.BackgroundTransparency = 1
			descLbl.FontFace = makeFont(Enum.FontWeight.Regular)
			descLbl.Text = tostring(opts.Desc)
			descLbl.TextSize = 13
			descLbl.TextColor3 = CurrentTheme.TextSecondary
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextWrapped = true
			descLbl.LineHeight = 1.2
			descLbl.Parent = inner
		end

		local sliderHit = Instance.new("TextButton")
		sliderHit.LayoutOrder = 3
		sliderHit.Size = UDim2.new(1, 0, 0, 26)
		sliderHit.BackgroundTransparency = 1
		sliderHit.Text = ""
		sliderHit.AutoButtonColor = false
		sliderHit.Parent = inner

		local track = Instance.new("Frame")
		track.AnchorPoint = Vector2.new(0, 0.5)
		track.Position = UDim2.new(0, 0, 0.5, 0)
		track.Size = UDim2.new(1, 0, 0, 6)
		track.BackgroundColor3 = CurrentTheme.InputBg
		track.BorderSizePixel = 0
		track.Parent = sliderHit
		addCorner(track, 3)

		local initialAlpha = if maxVal > minVal then (currentVal - minVal) / (maxVal - minVal) else 0
		local fill = Instance.new("Frame")
		fill.Size = UDim2.fromScale(math.clamp(initialAlpha, 0, 1), 1)
		fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		fill.BorderSizePixel = 0
		fill.Parent = track
		addCorner(fill, 3)
		addGradient(fill, CurrentTheme.AccentDeep, CurrentTheme.Accent, 0)

		local thumb = Instance.new("Frame")
		thumb.AnchorPoint = Vector2.new(0.5, 0.5)
		thumb.Position = UDim2.new(math.clamp(initialAlpha, 0, 1), 0, 0.5, 0)
		thumb.Size = UDim2.fromOffset(15, 15)
		thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		thumb.BorderSizePixel = 0
		thumb.Parent = track
		addCorner(thumb, 10)
		addStroke(thumb, CurrentTheme.Accent, 2.2, 0)

		local dragging = false
		local handle = {}

		local function applyValue(newVal, silent)
			local snapped = minVal + math.floor(((newVal - minVal) / step) + 0.5) * step
			if step < 1 then
				local mult = math.pow(10, math.max(1, math.ceil(-math.log10(step))))
				snapped = math.floor(snapped * mult + 0.5) / mult
			end
			snapped = math.clamp(snapped, minVal, maxVal)
			local changed = snapped ~= currentVal
			currentVal = snapped
			local alpha = if maxVal > minVal then (currentVal - minVal) / (maxVal - minVal) else 0
			tween(fill, 0.08, { Size = UDim2.fromScale(alpha, 1) })
			tween(thumb, 0.08, { Position = UDim2.new(alpha, 0, 0.5, 0) })
			valLbl.Text = formatNumberStep(currentVal, step)
			if changed and not silent and type(callback) == "function" then
				task.spawn(callback, currentVal)
			end
		end

		local function updateFromInputX(absX)
			local trackWidth = math.max(track.AbsoluteSize.X, 1)
			local rel = math.clamp((absX - track.AbsolutePosition.X) / trackWidth, 0, 1)
			applyValue(minVal + rel * (maxVal - minVal), false)
		end

		sliderHit.MouseEnter:Connect(function()
			tween(thumb, 0.16, { Size = UDim2.fromOffset(18, 18) }, Enum.EasingStyle.Back)
			tween(rowStroke, 0.16, { Color = CurrentTheme.BorderStrong, Transparency = 0.1 })
		end)
		sliderHit.MouseLeave:Connect(function()
			if not dragging then
				tween(thumb, 0.16, { Size = UDim2.fromOffset(15, 15) })
				tween(rowStroke, 0.16, { Color = CurrentTheme.Border, Transparency = 0.35 })
			end
		end)

		sliderHit.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				tween(thumb, 0.14, { Size = UDim2.fromOffset(19, 19) }, Enum.EasingStyle.Back)
				tween(rowStroke, 0.14, { Color = CurrentTheme.Accent, Transparency = 0.25 })
				updateFromInputX(input.Position.X)
			end
		end)

		table.insert(windowRef._connections, UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				updateFromInputX(input.Position.X)
			end
		end))

		table.insert(windowRef._connections, UserInputService.InputEnded:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				tween(thumb, 0.18, { Size = UDim2.fromOffset(15, 15) })
				tween(rowStroke, 0.18, { Color = CurrentTheme.Border, Transparency = 0.35 })
			end
		end))

		function handle:Set(v, silent)
			if tonumber(v) then
				applyValue(tonumber(v), silent)
			end
		end
		function handle:Get()
			return currentVal
		end
		return handle
	end

	-- -----------------------------------------------------------------
	-- 5. SMOOTH ANIMATED DROPDOWN (ROTATING CHEVRON + CHECKMARK)
	-- -----------------------------------------------------------------
	function containerObj:Dropdown(opts)
		opts = opts or {}
		local values = opts.Values or {}
		local selected = opts.Value or values[1] or ""
		local callback = opts.Callback
		local isOpen = false

		local wrapper = Instance.new("Frame")
		wrapper.Name = "DropdownRow"
		wrapper.LayoutOrder = getOrder()
		wrapper.Size = UDim2.new(1, 0, 0, 0)
		wrapper.AutomaticSize = Enum.AutomaticSize.Y
		wrapper.BackgroundColor3 = CurrentTheme.ElementBg
		wrapper.BackgroundTransparency = 0.32
		wrapper.BorderSizePixel = 0
		wrapper.ClipsDescendants = true
		wrapper.Parent = parentFrame
		addCorner(wrapper, 11)
		local wrapStroke = addStroke(wrapper, CurrentTheme.Border, 1, 0.35)

		local wrapLayout = Instance.new("UIListLayout")
		wrapLayout.SortOrder = Enum.SortOrder.LayoutOrder
		wrapLayout.Padding = UDim.new(0, 0)
		wrapLayout.Parent = wrapper

		local headerBtn = Instance.new("TextButton")
		headerBtn.LayoutOrder = 1
		headerBtn.Size = UDim2.new(1, 0, 0, 0)
		headerBtn.AutomaticSize = Enum.AutomaticSize.Y
		headerBtn.BackgroundTransparency = 1
		headerBtn.Text = ""
		headerBtn.AutoButtonColor = false
		headerBtn.Parent = wrapper

		local headerInner = Instance.new("Frame")
		headerInner.Size = UDim2.new(1, 0, 0, 0)
		headerInner.AutomaticSize = Enum.AutomaticSize.Y
		headerInner.BackgroundTransparency = 1
		headerInner.Parent = headerBtn
		addPadding(headerInner, 11, 14, 11, 14)

		local headLayout = Instance.new("UIListLayout")
		headLayout.SortOrder = Enum.SortOrder.LayoutOrder
		headLayout.Padding = UDim.new(0, 7)
		headLayout.Parent = headerInner

		local labelCol = Instance.new("Frame")
		labelCol.LayoutOrder = 1
		labelCol.Size = UDim2.new(1, 0, 0, 0)
		labelCol.AutomaticSize = Enum.AutomaticSize.Y
		labelCol.BackgroundTransparency = 1
		labelCol.Parent = headerInner

		local labelLayout = Instance.new("UIListLayout")
		labelLayout.SortOrder = Enum.SortOrder.LayoutOrder
		labelLayout.Padding = UDim.new(0, 2)
		labelLayout.Parent = labelCol

		local titleLbl = Instance.new("TextLabel")
		titleLbl.LayoutOrder = 1
		titleLbl.Size = UDim2.new(1, 0, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.Y
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "Dropdown")
		titleLbl.TextSize = 15
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextWrapped = true
		titleLbl.LineHeight = 1.18
		titleLbl.Parent = labelCol

		if opts.Desc and opts.Desc ~= "" then
			local descLbl = Instance.new("TextLabel")
			descLbl.LayoutOrder = 2
			descLbl.Size = UDim2.new(1, 0, 0, 0)
			descLbl.AutomaticSize = Enum.AutomaticSize.Y
			descLbl.BackgroundTransparency = 1
			descLbl.FontFace = makeFont(Enum.FontWeight.Regular)
			descLbl.Text = tostring(opts.Desc)
			descLbl.TextSize = 13
			descLbl.TextColor3 = CurrentTheme.TextSecondary
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextWrapped = true
			descLbl.LineHeight = 1.2
			descLbl.Parent = labelCol
		end

		local selBox = Instance.new("Frame")
		selBox.LayoutOrder = 2
		selBox.Size = UDim2.new(1, 0, 0, 38)
		selBox.BackgroundColor3 = CurrentTheme.InputBg
		selBox.BorderSizePixel = 0
		selBox.Parent = headerInner
		addCorner(selBox, 9)
		local selStroke = addStroke(selBox, CurrentTheme.Border, 1, 0.1)

		local selLbl = Instance.new("TextLabel")
		selLbl.Position = UDim2.fromOffset(13, 0)
		selLbl.Size = UDim2.new(1, -40, 1, 0)
		selLbl.BackgroundTransparency = 1
		selLbl.FontFace = makeFont(Enum.FontWeight.Medium)
		selLbl.Text = tostring(selected)
		selLbl.TextSize = 14
		selLbl.TextColor3 = CurrentTheme.Text
		selLbl.TextXAlignment = Enum.TextXAlignment.Left
		selLbl.TextTruncate = Enum.TextTruncate.AtEnd
		selLbl.Parent = selBox

		local chevron = createIconImage(selBox, "chevron-down", 16, CurrentTheme.TextMuted, "chevron-down")
		chevron.AnchorPoint = Vector2.new(1, 0.5)
		chevron.Position = UDim2.new(1, -12, 0.5, 0)

		-- Smooth expanding drawer
		local listDrawer = Instance.new("Frame")
		listDrawer.LayoutOrder = 2
		listDrawer.Size = UDim2.new(1, 0, 0, 0)
		listDrawer.BackgroundTransparency = 1
		listDrawer.Visible = false
		listDrawer.ClipsDescendants = true
		listDrawer.Parent = wrapper

		local listScroll = Instance.new("ScrollingFrame")
		listScroll.Position = UDim2.fromOffset(14, 0)
		listScroll.Size = UDim2.new(1, -28, 1, -12)
		listScroll.BackgroundColor3 = CurrentTheme.InputBg
		listScroll.BorderSizePixel = 0
		listScroll.ScrollBarThickness = 3
		listScroll.ScrollBarImageColor3 = CurrentTheme.AccentMid
		listScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
		listScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		listScroll.Parent = listDrawer
		addCorner(listScroll, 9)
		addStroke(listScroll, CurrentTheme.BorderStrong, 1, 0.25)
		addPadding(listScroll, 6, 6, 6, 6)

		local optLayout = Instance.new("UIListLayout")
		optLayout.SortOrder = Enum.SortOrder.LayoutOrder
		optLayout.Padding = UDim.new(0, 4)
		optLayout.Parent = listScroll

		local optionBtns = {}
		local handle = {}

		local function setOpen(openState)
			isOpen = openState
			if isOpen then
				local itemH = 34
				local totalH = math.min(#values * (itemH + 4) + 26, 226)
				listDrawer.Visible = true
				tween(listDrawer, 0.24, { Size = UDim2.new(1, 0, 0, totalH) })
				tween(selStroke, 0.18, { Color = CurrentTheme.Accent, Transparency = 0.1 })
				tween(wrapStroke, 0.18, { Color = CurrentTheme.BorderStrong, Transparency = 0.05 })
				tween(chevron, 0.22, { Rotation = 180, ImageColor3 = CurrentTheme.Accent })
			else
				tween(listDrawer, 0.18, { Size = UDim2.new(1, 0, 0, 0) })
				tween(selStroke, 0.18, { Color = CurrentTheme.Border, Transparency = 0.1 })
				tween(wrapStroke, 0.18, { Color = CurrentTheme.Border, Transparency = 0.35 })
				tween(chevron, 0.2, { Rotation = 0, ImageColor3 = CurrentTheme.TextMuted })
				task.delay(0.19, function()
					if not isOpen and listDrawer then
						listDrawer.Visible = false
					end
				end)
			end
		end

		local function refreshOptionHighlights()
			for _, item in ipairs(optionBtns) do
				local active = (item.val == selected)
				tween(item.btn, 0.14, {
					BackgroundColor3 = if active then CurrentTheme.AccentTint else CurrentTheme.InputBg,
					BackgroundTransparency = if active then 0.05 else 0.5,
				})
				item.lbl.TextColor3 = if active then CurrentTheme.Accent else CurrentTheme.TextSecondary
				item.check.Visible = active
			end
		end

		local function rebuildOptions()
			for _, item in ipairs(optionBtns) do
				if item.btn and item.btn.Parent then
					item.btn:Destroy()
				end
			end
			table.clear(optionBtns)

			for idx, v in ipairs(values) do
				local strVal = tostring(v)
				local ob = Instance.new("TextButton")
				ob.LayoutOrder = idx
				ob.Size = UDim2.new(1, 0, 0, 34)
				ob.BackgroundColor3 = CurrentTheme.InputBg
				ob.BackgroundTransparency = 0.5
				ob.BorderSizePixel = 0
				ob.Text = ""
				ob.AutoButtonColor = false
				ob.Parent = listScroll
				addCorner(ob, 7)

				local ol = Instance.new("TextLabel")
				ol.Position = UDim2.fromOffset(12, 0)
				ol.Size = UDim2.new(1, -38, 1, 0)
				ol.BackgroundTransparency = 1
				ol.FontFace = makeFont(Enum.FontWeight.Medium)
				ol.Text = strVal
				ol.TextSize = 14
				ol.TextColor3 = CurrentTheme.TextSecondary
				ol.TextXAlignment = Enum.TextXAlignment.Left
				ol.TextTruncate = Enum.TextTruncate.AtEnd
				ol.Parent = ob

				local ck = createIconImage(ob, "check", 15, CurrentTheme.Accent, "check")
				ck.AnchorPoint = Vector2.new(1, 0.5)
				ck.Position = UDim2.new(1, -11, 0.5, 0)
				ck.Visible = false

				ob.MouseEnter:Connect(function()
					if strVal ~= selected then
						tween(ob, 0.12, { BackgroundColor3 = CurrentTheme.ElementHover, BackgroundTransparency = 0.1 })
					end
				end)
				ob.MouseLeave:Connect(function()
					if strVal ~= selected then
						tween(ob, 0.12, { BackgroundColor3 = CurrentTheme.InputBg, BackgroundTransparency = 0.5 })
					end
				end)
				ob.MouseButton1Click:Connect(function()
					handle:Select(strVal, false)
					setOpen(false)
				end)

				table.insert(optionBtns, { val = strVal, btn = ob, lbl = ol, check = ck })
			end
			refreshOptionHighlights()
		end

		rebuildOptions()

		headerBtn.MouseEnter:Connect(function()
			if not isOpen then
				tween(selStroke, 0.14, { Color = CurrentTheme.BorderStrong })
			end
		end)
		headerBtn.MouseLeave:Connect(function()
			if not isOpen then
				tween(selStroke, 0.14, { Color = CurrentTheme.Border })
			end
		end)
		headerBtn.MouseButton1Click:Connect(function()
			setOpen(not isOpen)
		end)

		function handle:Select(val, silent)
			selected = tostring(val or "")
			selLbl.Text = selected
			refreshOptionHighlights()
			if not silent and type(callback) == "function" then
				task.spawn(callback, selected)
			end
		end
		handle.Set = handle.Select
		function handle:Get()
			return selected
		end
		function handle:Refresh(newValues, newSelected)
			values = newValues or {}
			if newSelected ~= nil then
				selected = tostring(newSelected)
				selLbl.Text = selected
			end
			rebuildOptions()
		end

		return handle
	end

	-- -----------------------------------------------------------------
	-- 6. TEXT / NUMERIC INPUT ROW (FOCUS GLOW BORDER)
	-- -----------------------------------------------------------------
	function containerObj:Input(opts)
		opts = opts or {}
		local currentText = tostring(opts.Value or "")
		local callback = opts.Callback

		local row = Instance.new("Frame")
		row.Name = "InputRow"
		row.LayoutOrder = getOrder()
		row.Size = UDim2.new(1, 0, 0, 0)
		row.AutomaticSize = Enum.AutomaticSize.Y
		row.BackgroundColor3 = CurrentTheme.ElementBg
		row.BackgroundTransparency = 0.32
		row.BorderSizePixel = 0
		row.Parent = parentFrame
		addCorner(row, 11)
		addStroke(row, CurrentTheme.Border, 1, 0.35)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = row
		addPadding(inner, 11, 14, 11, 14)

		local layout = Instance.new("UIListLayout")
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 7)
		layout.Parent = inner

		local textCol = Instance.new("Frame")
		textCol.LayoutOrder = 1
		textCol.Size = UDim2.new(1, 0, 0, 0)
		textCol.AutomaticSize = Enum.AutomaticSize.Y
		textCol.BackgroundTransparency = 1
		textCol.Parent = inner

		local tLayout = Instance.new("UIListLayout")
		tLayout.SortOrder = Enum.SortOrder.LayoutOrder
		tLayout.Padding = UDim.new(0, 2)
		tLayout.Parent = textCol

		local titleLbl = Instance.new("TextLabel")
		titleLbl.LayoutOrder = 1
		titleLbl.Size = UDim2.new(1, 0, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.Y
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "Input")
		titleLbl.TextSize = 15
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextWrapped = true
		titleLbl.LineHeight = 1.18
		titleLbl.Parent = textCol

		if opts.Desc and opts.Desc ~= "" then
			local descLbl = Instance.new("TextLabel")
			descLbl.LayoutOrder = 2
			descLbl.Size = UDim2.new(1, 0, 0, 0)
			descLbl.AutomaticSize = Enum.AutomaticSize.Y
			descLbl.BackgroundTransparency = 1
			descLbl.FontFace = makeFont(Enum.FontWeight.Regular)
			descLbl.Text = tostring(opts.Desc)
			descLbl.TextSize = 13
			descLbl.TextColor3 = CurrentTheme.TextSecondary
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextWrapped = true
			descLbl.LineHeight = 1.2
			descLbl.Parent = textCol
		end

		local boxWrap = Instance.new("Frame")
		boxWrap.LayoutOrder = 2
		boxWrap.Size = UDim2.new(1, 0, 0, 38)
		boxWrap.BackgroundColor3 = CurrentTheme.InputBg
		boxWrap.BorderSizePixel = 0
		boxWrap.Parent = inner
		addCorner(boxWrap, 9)
		local boxStroke = addStroke(boxWrap, CurrentTheme.Border, 1, 0.1)

		local inputLeft = 12
		if opts.InputIcon then
			inputLeft = 36
			local ic = createIconImage(boxWrap, opts.InputIcon, 15, CurrentTheme.TextMuted, "coins")
			ic.AnchorPoint = Vector2.new(0, 0.5)
			ic.Position = UDim2.new(0, 12, 0.5, 0)
		end

		local textBox = Instance.new("TextBox")
		textBox.Position = UDim2.fromOffset(inputLeft, 0)
		textBox.Size = UDim2.new(1, -(inputLeft + 12), 1, 0)
		textBox.BackgroundTransparency = 1
		textBox.FontFace = makeFont(Enum.FontWeight.Medium)
		textBox.Text = currentText
		textBox.PlaceholderText = tostring(opts.Placeholder or "")
		textBox.PlaceholderColor3 = CurrentTheme.TextMuted
		textBox.TextColor3 = CurrentTheme.Text
		textBox.TextSize = 14
		textBox.TextXAlignment = Enum.TextXAlignment.Left
		textBox.ClearTextOnFocus = false
		textBox.Parent = boxWrap

		textBox.Focused:Connect(function()
			tween(boxStroke, 0.16, { Color = CurrentTheme.Accent, Thickness = 1.4 })
		end)
		textBox.FocusLost:Connect(function()
			tween(boxStroke, 0.16, { Color = CurrentTheme.Border, Thickness = 1 })
			currentText = textBox.Text
			if type(callback) == "function" then
				task.spawn(callback, currentText)
			end
		end)

		local handle = {}
		function handle:Set(val)
			currentText = tostring(val or "")
			textBox.Text = currentText
		end
		function handle:Get()
			return textBox.Text
		end
		return handle
	end

	-- -----------------------------------------------------------------
	-- 7. TACTILE SPRING BUTTON (PRESS BOUNCE + GRADIENT SHEEN)
	-- -----------------------------------------------------------------
	function containerObj:Button(opts)
		opts = opts or {}
		local callback = opts.Callback
		local isRowChild = containerObj._isRow == true
		local variant = opts.Variant or "default"

		local baseBg = CurrentTheme.ElementBg
		local hoverBg = CurrentTheme.ElementHover
		local strokeCol = CurrentTheme.Border
		local textCol = CurrentTheme.Text
		local iconCol = CurrentTheme.Accent

		if variant == "primary" then
			baseBg = CurrentTheme.AccentDeep
			hoverBg = CurrentTheme.AccentMid
			strokeCol = CurrentTheme.Accent
			iconCol = Color3.fromRGB(255, 255, 255)
		elseif variant == "danger" then
			baseBg = Color3.fromHex("#361A20")
			hoverBg = Color3.fromHex("#4F222B")
			strokeCol = CurrentTheme.Danger
			textCol = Color3.fromHex("#FCA5A5")
			iconCol = CurrentTheme.Danger
		end

		local btn = Instance.new("TextButton")
		btn.Name = "ActionButton"
		btn.LayoutOrder = getOrder()
		btn.BackgroundColor3 = if variant == "primary" then Color3.fromRGB(255, 255, 255) else baseBg
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		if isRowChild then
			btn.Size = UDim2.new(1, 0, 0, 44)
		else
			btn.Size = UDim2.new(1, 0, 0, 0)
			btn.AutomaticSize = Enum.AutomaticSize.Y
		end
		btn.Parent = parentFrame
		addCorner(btn, 10)
		local btnStroke = addStroke(btn, strokeCol, 1, if variant == "default" then 0.25 else 0.2)

		if variant == "primary" then
			addGradient(btn, CurrentTheme.AccentMid, CurrentTheme.AccentDeep, 135)
		end

		local btnScale = Instance.new("UIScale")
		btnScale.Scale = 1
		btnScale.Parent = btn

		local inner = Instance.new("Frame")
		inner.Size = if isRowChild then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0, 0)
		if not isRowChild then
			inner.AutomaticSize = Enum.AutomaticSize.Y
		end
		inner.BackgroundTransparency = 1
		inner.Parent = btn
		addPadding(inner, if isRowChild then 0 else 12, 13, if isRowChild then 0 else 12, 13)

		if isRowChild then
			local hLayout = Instance.new("UIListLayout")
			hLayout.FillDirection = Enum.FillDirection.Horizontal
			hLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			hLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			hLayout.Padding = UDim.new(0, 8)
			hLayout.Parent = inner

			if opts.Icon then
				createIconImage(inner, opts.Icon, 16, iconCol, "zap")
			end

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(0, 0, 1, 0)
			lbl.AutomaticSize = Enum.AutomaticSize.X
			lbl.BackgroundTransparency = 1
			lbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
			lbl.Text = tostring(opts.Title or "Button")
			lbl.TextSize = 14
			lbl.TextColor3 = textCol
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Parent = inner
		else
			local leftOff = 0
			if opts.Icon then
				leftOff = 40
				local iconBox = Instance.new("Frame")
				iconBox.Size = UDim2.fromOffset(30, 30)
				iconBox.AnchorPoint = Vector2.new(0, 0.5)
				iconBox.Position = UDim2.new(0, 0, 0.5, 0)
				iconBox.BackgroundColor3 = if variant == "danger" then CurrentTheme.Danger else CurrentTheme.AccentMid
				iconBox.BackgroundTransparency = 0.84
				iconBox.BorderSizePixel = 0
				iconBox.Parent = inner
				addCorner(iconBox, 8)

				local ic = createIconImage(iconBox, opts.Icon, 15, iconCol, "zap")
				ic.AnchorPoint = Vector2.new(0.5, 0.5)
				ic.Position = UDim2.fromScale(0.5, 0.5)
			end

			local textColFrame = Instance.new("Frame")
			textColFrame.Position = UDim2.fromOffset(leftOff, 0)
			textColFrame.Size = UDim2.new(1, -(leftOff + 22), 0, 0)
			textColFrame.AutomaticSize = Enum.AutomaticSize.Y
			textColFrame.BackgroundTransparency = 1
			textColFrame.Parent = inner

			local tl = Instance.new("UIListLayout")
			tl.SortOrder = Enum.SortOrder.LayoutOrder
			tl.Padding = UDim.new(0, 2)
			tl.Parent = textColFrame

			local titleLbl = Instance.new("TextLabel")
			titleLbl.LayoutOrder = 1
			titleLbl.Size = UDim2.new(1, 0, 0, 0)
			titleLbl.AutomaticSize = Enum.AutomaticSize.Y
			titleLbl.BackgroundTransparency = 1
			titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
			titleLbl.Text = tostring(opts.Title or "Button")
			titleLbl.TextSize = 15
			titleLbl.TextColor3 = textCol
			titleLbl.TextXAlignment = Enum.TextXAlignment.Left
			titleLbl.TextWrapped = true
			titleLbl.LineHeight = 1.18
			titleLbl.Parent = textColFrame

			if opts.Desc and opts.Desc ~= "" then
				local descLbl = Instance.new("TextLabel")
				descLbl.LayoutOrder = 2
				descLbl.Size = UDim2.new(1, 0, 0, 0)
				descLbl.AutomaticSize = Enum.AutomaticSize.Y
				descLbl.BackgroundTransparency = 1
				descLbl.FontFace = makeFont(Enum.FontWeight.Regular)
				descLbl.Text = tostring(opts.Desc)
				descLbl.TextSize = 13
				descLbl.TextColor3 = CurrentTheme.TextSecondary
				descLbl.TextXAlignment = Enum.TextXAlignment.Left
				descLbl.TextWrapped = true
				descLbl.LineHeight = 1.2
				descLbl.Parent = textColFrame
			end

			local arrow = createIconImage(inner, "chevron-right", 16, CurrentTheme.TextMuted, "chevron-right")
			arrow.AnchorPoint = Vector2.new(1, 0.5)
			arrow.Position = UDim2.new(1, 0, 0.5, 0)
		end

		btn.MouseEnter:Connect(function()
			if variant ~= "primary" then
				tween(btn, 0.14, { BackgroundColor3 = hoverBg })
			end
			tween(btnStroke, 0.14, { Color = if variant == "danger" then CurrentTheme.Danger else CurrentTheme.Accent, Transparency = 0.15 })
			tween(btnScale, 0.16, { Scale = 1.015 }, Enum.EasingStyle.Back)
		end)
		btn.MouseLeave:Connect(function()
			if variant ~= "primary" then
				tween(btn, 0.14, { BackgroundColor3 = baseBg })
			end
			tween(btnStroke, 0.14, { Color = strokeCol, Transparency = if variant == "default" then 0.25 else 0.2 })
			tween(btnScale, 0.16, { Scale = 1 })
		end)
		btn.MouseButton1Down:Connect(function()
			tween(btnScale, 0.08, { Scale = 0.965 })
		end)
		btn.MouseButton1Up:Connect(function()
			tween(btnScale, 0.16, { Scale = 1.015 }, Enum.EasingStyle.Back)
		end)
		btn.MouseButton1Click:Connect(function()
			if type(callback) == "function" then
				task.spawn(callback)
			end
		end)

		if isRowChild and containerObj._relayoutRow then
			containerObj._relayoutRow()
		end
		return btn
	end

	-- -----------------------------------------------------------------
	-- 8. EQUAL-WIDTH BUTTON ROW (:Group / :Row)
	-- -----------------------------------------------------------------
	function containerObj:Group()
		local rowFrame = Instance.new("Frame")
		rowFrame.Name = "ButtonRow"
		rowFrame.LayoutOrder = getOrder()
		rowFrame.Size = UDim2.new(1, 0, 0, 44)
		rowFrame.BackgroundTransparency = 1
		rowFrame.Parent = parentFrame

		local gap = 9
		local rowObj = { _isRow = true }

		function rowObj._relayoutRow()
			local btns = {}
			for _, child in ipairs(rowFrame:GetChildren()) do
				if child:IsA("GuiObject") then
					table.insert(btns, child)
				end
			end
			table.sort(btns, function(a, b)
				return a.LayoutOrder < b.LayoutOrder
			end)
			local n = #btns
			if n == 0 then return end
			for i, b in ipairs(btns) do
				b.Size = UDim2.new(1 / n, -gap * (n - 1) / n, 0, 44)
				b.Position = UDim2.new((i - 1) / n, (i - 1) * gap / n, 0, 0)
			end
		end

		attachContainerMethods(rowObj, rowFrame, windowRef)
		return rowObj
	end
	containerObj.Row = containerObj.Group

	-- -----------------------------------------------------------------
	-- 9. SMOOTH COLLAPSIBLE BENTO SECTION CARD
	-- -----------------------------------------------------------------
	function containerObj:Section(opts)
		opts = opts or {}
		local isOpen = if opts.Opened == nil then true else (opts.Opened == true)

		local card = Instance.new("Frame")
		card.Name = "SectionCard"
		card.LayoutOrder = getOrder()
		card.Size = UDim2.new(1, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		card.BorderSizePixel = 0
		card.ClipsDescendants = true
		card.Parent = parentFrame
		addCorner(card, 13)
		addGradient(card, CurrentTheme.CardBg, CurrentTheme.CardBgEnd, 140)
		local cardStroke = addStroke(card, CurrentTheme.Border, 1, 0.15)

		local cardLayout = Instance.new("UIListLayout")
		cardLayout.SortOrder = Enum.SortOrder.LayoutOrder
		cardLayout.Padding = UDim.new(0, 0)
		cardLayout.Parent = card

		local headBtn = Instance.new("TextButton")
		headBtn.LayoutOrder = 1
		headBtn.Size = UDim2.new(1, 0, 0, 46)
		headBtn.BackgroundTransparency = 1
		headBtn.Text = ""
		headBtn.AutoButtonColor = false
		headBtn.Parent = card

		local headInner = Instance.new("Frame")
		headInner.Size = UDim2.fromScale(1, 1)
		headInner.BackgroundTransparency = 1
		headInner.Parent = headBtn
		addPadding(headInner, 0, 15, 0, 14)

		local iconOff = 0
		if opts.Icon then
			iconOff = 34
			local iconPill = Instance.new("Frame")
			iconPill.AnchorPoint = Vector2.new(0, 0.5)
			iconPill.Position = UDim2.new(0, 0, 0.5, 0)
			iconPill.Size = UDim2.fromOffset(26, 26)
			iconPill.BackgroundColor3 = CurrentTheme.AccentTint
			iconPill.BorderSizePixel = 0
			iconPill.Parent = headInner
			addCorner(iconPill, 7)

			local ic = createIconImage(iconPill, opts.Icon, 14, CurrentTheme.Accent, "layers")
			ic.AnchorPoint = Vector2.new(0.5, 0.5)
			ic.Position = UDim2.fromScale(0.5, 0.5)
		end

		local secTitle = Instance.new("TextLabel")
		secTitle.Position = UDim2.fromOffset(iconOff, 0)
		secTitle.Size = UDim2.new(1, -(iconOff + 26), 1, 0)
		secTitle.BackgroundTransparency = 1
		secTitle.FontFace = makeFont(Enum.FontWeight.Bold)
		secTitle.Text = tostring(opts.Title or "Section")
		secTitle.TextSize = 15
		secTitle.TextColor3 = CurrentTheme.Text
		secTitle.TextXAlignment = Enum.TextXAlignment.Left
		secTitle.TextTruncate = Enum.TextTruncate.AtEnd
		secTitle.Parent = headInner

		local chevron = createIconImage(headInner, "chevron-down", 16, CurrentTheme.TextMuted, "chevron-down")
		chevron.AnchorPoint = Vector2.new(1, 0.5)
		chevron.Position = UDim2.new(1, 0, 0.5, 0)
		chevron.Rotation = if isOpen then 0 else -90

		local divider = Instance.new("Frame")
		divider.LayoutOrder = 2
		divider.Size = UDim2.new(1, -28, 0, 1)
		divider.BackgroundColor3 = CurrentTheme.Border
		divider.BackgroundTransparency = if isOpen then 0.2 else 1
		divider.BorderSizePixel = 0
		divider.Visible = isOpen
		divider.Parent = card

		local contentWrap = Instance.new("Frame")
		contentWrap.LayoutOrder = 3
		contentWrap.Size = UDim2.new(1, 0, 0, 0)
		contentWrap.AutomaticSize = if isOpen then Enum.AutomaticSize.Y else Enum.AutomaticSize.None
		contentWrap.BackgroundTransparency = 1
		contentWrap.ClipsDescendants = true
		contentWrap.Visible = isOpen
		contentWrap.Parent = card
		addPadding(contentWrap, 10, 13, 13, 13)

		local contentLayout = Instance.new("UIListLayout")
		contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
		contentLayout.Padding = UDim.new(0, 9)
		contentLayout.Parent = contentWrap

		local function setOpen(openVal)
			isOpen = openVal
			tween(chevron, 0.22, { Rotation = if isOpen then 0 else -90, ImageColor3 = if isOpen then CurrentTheme.Accent else CurrentTheme.TextMuted })
			if isOpen then
				divider.Visible = true
				tween(divider, 0.2, { BackgroundTransparency = 0.2 })
				contentWrap.Visible = true
				contentWrap.AutomaticSize = Enum.AutomaticSize.None
				local targetH = contentLayout.AbsoluteContentSize.Y + 23
				contentWrap.Size = UDim2.new(1, 0, 0, 0)
				tween(contentWrap, 0.24, { Size = UDim2.new(1, 0, 0, targetH) })
				task.delay(0.25, function()
					if isOpen and contentWrap and contentWrap.Parent then
						contentWrap.Size = UDim2.new(1, 0, 0, 0)
						contentWrap.AutomaticSize = Enum.AutomaticSize.Y
					end
				end)
			else
				local curH = contentWrap.AbsoluteSize.Y
				contentWrap.AutomaticSize = Enum.AutomaticSize.None
				contentWrap.Size = UDim2.new(1, 0, 0, curH)
				tween(contentWrap, 0.2, { Size = UDim2.new(1, 0, 0, 0) })
				tween(divider, 0.16, { BackgroundTransparency = 1 })
				task.delay(0.21, function()
					if not isOpen and contentWrap and contentWrap.Parent then
						contentWrap.Visible = false
						divider.Visible = false
					end
				end)
			end
		end

		headBtn.MouseEnter:Connect(function()
			tween(cardStroke, 0.16, { Color = CurrentTheme.BorderStrong, Transparency = 0 })
		end)
		headBtn.MouseLeave:Connect(function()
			tween(cardStroke, 0.16, { Color = CurrentTheme.Border, Transparency = 0.15 })
		end)
		headBtn.MouseButton1Click:Connect(function()
			setOpen(not isOpen)
		end)

		local secObj = {}
		function secObj:Open() setOpen(true) end
		function secObj:Close() setOpen(false) end

		attachContainerMethods(secObj, contentWrap, windowRef)
		return secObj
	end
end

-- =====================================================================
-- CREATE MAIN WINDOW (FLAGSHIP MODERN BENTO DASHBOARD v2.0)
-- =====================================================================
function MoraUI:CreateWindow(opts)
	opts = opts or {}
	if type(opts.Theme) == "string" and Themes[opts.Theme] then
		CurrentTheme = Themes[opts.Theme]
	end

	local titleText = tostring(opts.Title or "Mora Hub")
	local subtitleText = tostring(opts.Subtitle or opts.Author or "")
	local logoAsset = opts.Logo or opts.Icon
	local toggleKey = opts.ToggleKey or Enum.KeyCode.RightControl
	local sidebarWidth = tonumber(opts.SideBarWidth) or 212
	local reqSize = opts.Size or UDim2.fromOffset(880, 650)
	local minSize = opts.MinSize or Vector2.new(660, 480)
	local maxSize = opts.MaxSize or Vector2.new(1240, 880)

	local cam = workspace.CurrentCamera
	local vp = if cam then cam.ViewportSize else Vector2.new(1280, 720)
	local initW = math.clamp(reqSize.X.Offset, math.min(minSize.X, vp.X - 24), math.max(380, vp.X - 28))
	local initH = math.clamp(reqSize.Y.Offset, math.min(minSize.Y, vp.Y - 24), math.max(320, vp.Y - 28))
	if vp.X < 760 then
		sidebarWidth = math.min(sidebarWidth, 156)
	end

	local parentGui = getGuiParent()
	local guiName = "MoraUI_" .. tostring(opts.Folder or "Window")
	pcall(function()
		local old = parentGui:FindFirstChild(guiName)
		if old then
			old:Destroy()
		end
	end)

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = guiName
	screenGui.IgnoreGuiInset = true
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 999900
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = parentGui

	local windowObj = {
		_screenGui = screenGui,
		_connections = {},
		_tabs = {},
		_activeTab = nil,
		_visible = true,
		_destroyed = false,
	}

	-- Outer Wrapper (holds ambient drop shadow + main window cleanly)
	local shellWrap = Instance.new("Frame")
	shellWrap.Name = "WindowShell"
	shellWrap.AnchorPoint = Vector2.new(0.5, 0.5)
	shellWrap.Position = UDim2.new(0.5, 0, 0.5, 16)
	shellWrap.Size = UDim2.fromOffset(initW, initH)
	shellWrap.BackgroundTransparency = 1
	shellWrap.Parent = screenGui

	local winScale = Instance.new("UIScale")
	winScale.Scale = 0.91
	winScale.Parent = shellWrap

	-- Soft Layered Ambient Drop Shadow + Cobalt Underglow
	local glowShadow = Instance.new("Frame")
	glowShadow.Name = "AmbientGlow"
	glowShadow.AnchorPoint = Vector2.new(0.5, 0.5)
	glowShadow.Position = UDim2.new(0.5, 0, 0.5, 6)
	glowShadow.Size = UDim2.new(1, 22, 1, 22)
	glowShadow.BackgroundColor3 = Color3.fromHex("#04070D")
	glowShadow.BackgroundTransparency = 0.42
	glowShadow.BorderSizePixel = 0
	glowShadow.ZIndex = 0
	glowShadow.Parent = shellWrap
	addCorner(glowShadow, 22)

	local outerShadow = Instance.new("Frame")
	outerShadow.Name = "OuterShadow"
	outerShadow.AnchorPoint = Vector2.new(0.5, 0.5)
	outerShadow.Position = UDim2.new(0.5, 0, 0.5, 10)
	outerShadow.Size = UDim2.new(1, 40, 1, 40)
	outerShadow.BackgroundColor3 = Color3.fromHex("#020408")
	outerShadow.BackgroundTransparency = 0.68
	outerShadow.BorderSizePixel = 0
	outerShadow.ZIndex = 0
	outerShadow.Parent = shellWrap
	addCorner(outerShadow, 28)

	-- Main Window Canvas (Layered Dark Glass + Luminous Rim Border)
	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "MainWindow"
	mainFrame.Size = UDim2.fromScale(1, 1)
	mainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	mainFrame.BackgroundTransparency = 0.03
	mainFrame.BorderSizePixel = 0
	mainFrame.ClipsDescendants = true
	mainFrame.ZIndex = 1
	mainFrame.Parent = shellWrap
	addCorner(mainFrame, 16)
	addGradient(mainFrame, CurrentTheme.WindowBg, CurrentTheme.WindowBgEnd, 135)

	local rimStroke = addStroke(mainFrame, Color3.fromRGB(255, 255, 255), 1.35, 0.25)
	local rimGrad = Instance.new("UIGradient")
	rimGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, CurrentTheme.Accent),
		ColorSequenceKeypoint.new(0.35, CurrentTheme.BorderStrong),
		ColorSequenceKeypoint.new(1, CurrentTheme.Border),
	})
	rimGrad.Rotation = 135
	rimGrad.Parent = rimStroke

	-- Subtle Top Atmospheric Cobalt Accent Hairline
	local topAccentGlow = Instance.new("Frame")
	topAccentGlow.Size = UDim2.new(1, 0, 0, 2)
	topAccentGlow.BackgroundColor3 = CurrentTheme.Accent
	topAccentGlow.BorderSizePixel = 0
	topAccentGlow.ZIndex = 10
	topAccentGlow.Parent = mainFrame
	local topGlowGrad = Instance.new("UIGradient")
	topGlowGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.85),
		NumberSequenceKeypoint.new(0.28, 0.05),
		NumberSequenceKeypoint.new(0.55, 0.15),
		NumberSequenceKeypoint.new(1, 0.9),
	})
	topGlowGrad.Parent = topAccentGlow

	-- Entrance Animation (Spring scale + gentle upward glide)
	tween(winScale, 0.34, { Scale = 1 }, Enum.EasingStyle.Back)
	tween(shellWrap, 0.32, { Position = UDim2.fromScale(0.5, 0.5) })

	-- =================================================================
	-- TOP HEADER BAR (58px)
	-- =================================================================
	local topbarHeight = 58
	local footerHeight = 32

	local topbar = Instance.new("Frame")
	topbar.Name = "Topbar"
	topbar.Size = UDim2.new(1, 0, 0, topbarHeight)
	topbar.BackgroundColor3 = CurrentTheme.TopbarBg
	topbar.BackgroundTransparency = 0.06
	topbar.BorderSizePixel = 0
	topbar.Parent = mainFrame

	local topDivider = Instance.new("Frame")
	topDivider.AnchorPoint = Vector2.new(0, 1)
	topDivider.Position = UDim2.new(0, 0, 1, 0)
	topDivider.Size = UDim2.new(1, 0, 0, 1)
	topDivider.BackgroundColor3 = CurrentTheme.Border
	topDivider.BorderSizePixel = 0
	topDivider.Parent = topbar

	-- Brand Logo + Title + Subtitle
	local brandBox = Instance.new("Frame")
	brandBox.Position = UDim2.fromOffset(16, 0)
	brandBox.Size = UDim2.new(0, 260, 1, 0)
	brandBox.BackgroundTransparency = 1
	brandBox.Parent = topbar

	local logoHolder = Instance.new("Frame")
	logoHolder.AnchorPoint = Vector2.new(0, 0.5)
	logoHolder.Position = UDim2.new(0, 0, 0.5, 0)
	logoHolder.Size = UDim2.fromOffset(36, 36)
	logoHolder.BackgroundColor3 = CurrentTheme.AccentDeep
	logoHolder.BorderSizePixel = 0
	logoHolder.ClipsDescendants = true
	logoHolder.Parent = brandBox
	addCorner(logoHolder, 10)

	if isImageAsset(logoAsset) then
		logoHolder.BackgroundTransparency = 1
		local img = Instance.new("ImageLabel")
		img.Size = UDim2.fromScale(1, 1)
		img.BackgroundTransparency = 1
		img.Image = logoAsset
		img.ScaleType = Enum.ScaleType.Crop
		img.Parent = logoHolder
		addCorner(img, 10)
		addStroke(logoHolder, CurrentTheme.Accent, 1.2, 0.3)
	else
		addGradient(logoHolder, CurrentTheme.Accent, CurrentTheme.AccentDeep, 135)
		local mono = Instance.new("TextLabel")
		mono.Size = UDim2.fromScale(1, 1)
		mono.BackgroundTransparency = 1
		mono.FontFace = makeFont(Enum.FontWeight.Bold)
		mono.Text = string.sub(titleText, 1, 1)
		mono.TextSize = 18
		mono.TextColor3 = Color3.fromRGB(255, 255, 255)
		mono.Parent = logoHolder
	end

	local titleLbl = Instance.new("TextLabel")
	titleLbl.Position = UDim2.fromOffset(46, if subtitleText ~= "" then 10 else 18)
	titleLbl.Size = UDim2.fromOffset(210, 20)
	titleLbl.BackgroundTransparency = 1
	titleLbl.FontFace = makeFont(Enum.FontWeight.Bold)
	titleLbl.Text = titleText
	titleLbl.TextSize = 16
	titleLbl.TextColor3 = CurrentTheme.Text
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.Parent = brandBox

	if subtitleText ~= "" then
		local subLbl = Instance.new("TextLabel")
		subLbl.Position = UDim2.fromOffset(46, 30)
		subLbl.Size = UDim2.fromOffset(220, 16)
		subLbl.BackgroundTransparency = 1
		subLbl.FontFace = makeFont(Enum.FontWeight.Medium)
		subLbl.Text = subtitleText
		subLbl.TextSize = 12
		subLbl.TextColor3 = CurrentTheme.TextMuted
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.Parent = brandBox
	end

	-- Topbar Right Window Controls (Minimize + Close with Lucide Icons)
	local controlsBox = Instance.new("Frame")
	controlsBox.AnchorPoint = Vector2.new(1, 0.5)
	controlsBox.Position = UDim2.new(1, -14, 0.5, 0)
	controlsBox.Size = UDim2.fromOffset(68, 30)
	controlsBox.BackgroundTransparency = 1
	controlsBox.Parent = topbar

	local function makeWinBtn(xOff, iconName, hoverBg)
		local b = Instance.new("TextButton")
		b.Position = UDim2.fromOffset(xOff, 0)
		b.Size = UDim2.fromOffset(30, 30)
		b.BackgroundColor3 = CurrentTheme.ElementBg
		b.BackgroundTransparency = 0.25
		b.BorderSizePixel = 0
		b.Text = ""
		b.AutoButtonColor = false
		b.Parent = controlsBox
		addCorner(b, 8)
		local bs = addStroke(b, CurrentTheme.Border, 1, 0.3)

		local ic = createIconImage(b, iconName, 14, CurrentTheme.TextSecondary, iconName)
		ic.AnchorPoint = Vector2.new(0.5, 0.5)
		ic.Position = UDim2.fromScale(0.5, 0.5)

		b.MouseEnter:Connect(function()
			tween(b, 0.14, { BackgroundColor3 = hoverBg, BackgroundTransparency = 0 })
			tween(bs, 0.14, { Transparency = 0.1 })
			tween(ic, 0.14, { ImageColor3 = Color3.fromRGB(255, 255, 255) })
		end)
		b.MouseLeave:Connect(function()
			tween(b, 0.14, { BackgroundColor3 = CurrentTheme.ElementBg, BackgroundTransparency = 0.25 })
			tween(bs, 0.14, { Transparency = 0.3 })
			tween(ic, 0.14, { ImageColor3 = CurrentTheme.TextSecondary })
		end)
		return b
	end

	local minBtn = makeWinBtn(0, "minus", CurrentTheme.ElementHover)
	local closeBtn = makeWinBtn(36, "x", CurrentTheme.Danger)

	-- Topbar Live Status Pills Tray
	local tagTray = Instance.new("Frame")
	tagTray.Name = "TagTray"
	tagTray.AnchorPoint = Vector2.new(1, 0.5)
	tagTray.Position = UDim2.new(1, -92, 0.5, 0)
	tagTray.Size = UDim2.new(1, -365, 0, 28)
	tagTray.BackgroundTransparency = 1
	tagTray.ClipsDescendants = true
	tagTray.Parent = topbar

	local tagLayout = Instance.new("UIListLayout")
	tagLayout.FillDirection = Enum.FillDirection.Horizontal
	tagLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	tagLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	tagLayout.Padding = UDim.new(0, 7)
	tagLayout.Parent = tagTray

	-- =================================================================
	-- BODY SPLIT (SIDEBAR + CONTENT AREA)
	-- =================================================================
	local bodyFrame = Instance.new("Frame")
	bodyFrame.Name = "Body"
	bodyFrame.Position = UDim2.fromOffset(0, topbarHeight)
	bodyFrame.Size = UDim2.new(1, 0, 1, -(topbarHeight + footerHeight))
	bodyFrame.BackgroundTransparency = 1
	bodyFrame.Parent = mainFrame

	local sidebar = Instance.new("ScrollingFrame")
	sidebar.Name = "Sidebar"
	sidebar.Size = UDim2.new(0, sidebarWidth, 1, 0)
	sidebar.BackgroundColor3 = CurrentTheme.SidebarBg
	sidebar.BackgroundTransparency = 0.08
	sidebar.BorderSizePixel = 0
	sidebar.ScrollBarThickness = 2
	sidebar.ScrollBarImageColor3 = CurrentTheme.BorderStrong
	sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
	sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sidebar.Parent = bodyFrame

	-- Shared Gliding Cobalt Indicator Bar (slides smoothly between active tabs!)
	local glideIndicator = Instance.new("Frame")
	glideIndicator.Name = "GlideIndicator"
	glideIndicator.Size = UDim2.fromOffset(3, 22)
	glideIndicator.Position = UDim2.fromOffset(8, 18)
	glideIndicator.BackgroundColor3 = CurrentTheme.Accent
	glideIndicator.BorderSizePixel = 0
	glideIndicator.ZIndex = 10
	glideIndicator.Visible = false
	glideIndicator.Parent = sidebar
	addCorner(glideIndicator, 2)

	local sideInner = Instance.new("Frame")
	sideInner.Name = "SideInner"
	sideInner.Size = UDim2.new(1, 0, 0, 0)
	sideInner.AutomaticSize = Enum.AutomaticSize.Y
	sideInner.BackgroundTransparency = 1
	sideInner.Parent = sidebar
	addPadding(sideInner, 14, 12, 16, 12)

	local sideLayout = Instance.new("UIListLayout")
	sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
	sideLayout.Padding = UDim.new(0, 4)
	sideLayout.Parent = sideInner

	local sideDivider = Instance.new("Frame")
	sideDivider.Position = UDim2.fromOffset(sidebarWidth, 0)
	sideDivider.Size = UDim2.new(0, 1, 1, 0)
	sideDivider.BackgroundColor3 = CurrentTheme.Border
	sideDivider.BorderSizePixel = 0
	sideDivider.Parent = bodyFrame

	local contentArea = Instance.new("Frame")
	contentArea.Name = "ContentArea"
	contentArea.Position = UDim2.fromOffset(sidebarWidth + 1, 0)
	contentArea.Size = UDim2.new(1, -(sidebarWidth + 1), 1, 0)
	contentArea.BackgroundTransparency = 1
	contentArea.ClipsDescendants = true
	contentArea.Parent = bodyFrame

	-- =================================================================
	-- BOTTOM LIVE STATUS FOOTER BAR (32px)
	-- =================================================================
	local footer = Instance.new("Frame")
	footer.Name = "Footer"
	footer.AnchorPoint = Vector2.new(0, 1)
	footer.Position = UDim2.new(0, 0, 1, 0)
	footer.Size = UDim2.new(1, 0, 0, footerHeight)
	footer.BackgroundColor3 = CurrentTheme.FooterBg
	footer.BorderSizePixel = 0
	footer.Parent = mainFrame

	local footDiv = Instance.new("Frame")
	footDiv.Size = UDim2.new(1, 0, 0, 1)
	footDiv.BackgroundColor3 = CurrentTheme.Border
	footDiv.BorderSizePixel = 0
	footDiv.Parent = footer

	local pulseOrb = Instance.new("Frame")
	pulseOrb.AnchorPoint = Vector2.new(0, 0.5)
	pulseOrb.Position = UDim2.new(0, 16, 0.5, 0)
	pulseOrb.Size = UDim2.fromOffset(8, 8)
	pulseOrb.BackgroundColor3 = CurrentTheme.Accent
	pulseOrb.BorderSizePixel = 0
	pulseOrb.Parent = footer
	addCorner(pulseOrb, 4)

	local footerStatusLbl = Instance.new("TextLabel")
	footerStatusLbl.Position = UDim2.fromOffset(32, 0)
	footerStatusLbl.Size = UDim2.new(1, -210, 1, 0)
	footerStatusLbl.BackgroundTransparency = 1
	footerStatusLbl.FontFace = makeFont(Enum.FontWeight.Medium)
	footerStatusLbl.Text = "พร้อมใช้งาน · Mora Hub"
	footerStatusLbl.TextSize = 12
	footerStatusLbl.TextColor3 = CurrentTheme.TextSecondary
	footerStatusLbl.TextXAlignment = Enum.TextXAlignment.Left
	footerStatusLbl.TextTruncate = Enum.TextTruncate.AtEnd
	footerStatusLbl.Parent = footer

	local keyHintBadge = Instance.new("Frame")
	keyHintBadge.AnchorPoint = Vector2.new(1, 0.5)
	keyHintBadge.Position = UDim2.new(1, -28, 0.5, 0)
	keyHintBadge.Size = UDim2.new(0, 0, 0, 20)
	keyHintBadge.AutomaticSize = Enum.AutomaticSize.X
	keyHintBadge.BackgroundColor3 = CurrentTheme.ElementBg
	keyHintBadge.BorderSizePixel = 0
	keyHintBadge.Parent = footer
	addCorner(keyHintBadge, 5)
	addPadding(keyHintBadge, 0, 8, 0, 8)

	local keyHintLbl = Instance.new("TextLabel")
	keyHintLbl.Size = UDim2.new(0, 0, 1, 0)
	keyHintLbl.AutomaticSize = Enum.AutomaticSize.X
	keyHintLbl.BackgroundTransparency = 1
	keyHintLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
	keyHintLbl.Text = tostring(toggleKey.Name) .. " พับหน้าต่าง · MoraUI v2"
	keyHintLbl.TextSize = 11
	keyHintLbl.TextColor3 = CurrentTheme.TextMuted
	keyHintLbl.Parent = keyHintBadge

	-- Gentle Breathing Pulse on Status Orb
	task.spawn(function()
		while not windowObj._destroyed and pulseOrb and pulseOrb.Parent do
			tween(pulseOrb, 0.9, { BackgroundTransparency = 0.55 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(0.95)
			if windowObj._destroyed or not pulseOrb or not pulseOrb.Parent then break end
			tween(pulseOrb, 0.9, { BackgroundTransparency = 0 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			task.wait(0.95)
		end
	end)

	-- Bottom-Right Resize Grip
	if opts.Resizable ~= false then
		local grip = Instance.new("TextButton")
		grip.Name = "ResizeGrip"
		grip.AnchorPoint = Vector2.new(1, 1)
		grip.Position = UDim2.new(1, -4, 1, -4)
		grip.Size = UDim2.fromOffset(18, 18)
		grip.BackgroundTransparency = 1
		grip.FontFace = makeFont(Enum.FontWeight.Bold)
		grip.Text = "⌟"
		grip.TextSize = 13
		grip.TextColor3 = CurrentTheme.TextMuted
		grip.AutoButtonColor = false
		grip.ZIndex = 20
		grip.Parent = mainFrame

		local resizing = false
		local startPos, startSize
		grip.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				resizing = true
				startPos = input.Position
				startSize = shellWrap.Size
			end
		end)
		table.insert(windowObj._connections, UserInputService.InputChanged:Connect(function(input)
			if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - startPos
				local nw = math.clamp(startSize.X.Offset + delta.X, minSize.X, maxSize.X)
				local nh = math.clamp(startSize.Y.Offset + delta.Y, minSize.Y, maxSize.Y)
				shellWrap.Size = UDim2.fromOffset(nw, nh)
			end
		end))
		table.insert(windowObj._connections, UserInputService.InputEnded:Connect(function(input)
			if resizing and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				resizing = false
			end
		end))
	end

	-- Smooth Topbar Window Dragging
	do
		local dragging = false
		local dragStart, startPos
		topbar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = input.Position
				startPos = shellWrap.Position
			end
		end)
		table.insert(windowObj._connections, UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragStart
				shellWrap.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end))
		table.insert(windowObj._connections, UserInputService.InputEnded:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
			end
		end))
	end

	-- =================================================================
	-- FLOATING MINI-HUD PILL (SHOWS WHEN MINIMIZED · DRAGGABLE · LIVE)
	-- =================================================================
	local openBtnCfg = opts.OpenButton or {}
	local floatingPill = nil
	local pillScale = nil
	local pillSubLbl = nil
	local pillDot = nil

	if openBtnCfg.Enabled ~= false then
		local pill = Instance.new("TextButton")
		pill.Name = "FloatingMiniHUD"
		pill.Position = UDim2.fromOffset(20, 84)
		pill.Size = UDim2.new(0, 0, 0, 42)
		pill.AutomaticSize = Enum.AutomaticSize.X
		pill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		pill.BorderSizePixel = 0
		pill.Text = ""
		pill.AutoButtonColor = false
		pill.Visible = false
		pill.ZIndex = 30
		pill.Parent = screenGui
		addCorner(pill, 21)
		addGradient(pill, CurrentTheme.CardHover, CurrentTheme.WindowBg, 135)
		local pStroke = addStroke(pill, CurrentTheme.Accent, 1.4, 0.25)
		addPadding(pill, 0, 14, 0, 8)

		pillScale = Instance.new("UIScale")
		pillScale.Scale = 0.85
		pillScale.Parent = pill

		local pLayout = Instance.new("UIListLayout")
		pLayout.FillDirection = Enum.FillDirection.Horizontal
		pLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		pLayout.Padding = UDim.new(0, 9)
		pLayout.Parent = pill

		local pLogo = Instance.new("Frame")
		pLogo.LayoutOrder = 1
		pLogo.Size = UDim2.fromOffset(28, 28)
		pLogo.BackgroundColor3 = CurrentTheme.AccentDeep
		pLogo.BorderSizePixel = 0
		pLogo.ClipsDescendants = true
		pLogo.Parent = pill
		addCorner(pLogo, 14)

		local pillLogoAsset = openBtnCfg.Logo or logoAsset
		if isImageAsset(pillLogoAsset) then
			pLogo.BackgroundTransparency = 1
			local pi = Instance.new("ImageLabel")
			pi.Size = UDim2.fromScale(1, 1)
			pi.BackgroundTransparency = 1
			pi.Image = pillLogoAsset
			pi.ScaleType = Enum.ScaleType.Crop
			pi.Parent = pLogo
			addCorner(pi, 14)
		else
			addGradient(pLogo, CurrentTheme.Accent, CurrentTheme.AccentDeep, 135)
			local pm = Instance.new("TextLabel")
			pm.Size = UDim2.fromScale(1, 1)
			pm.BackgroundTransparency = 1
			pm.FontFace = makeFont(Enum.FontWeight.Bold)
			pm.Text = string.sub(titleText, 1, 1)
			pm.TextSize = 14
			pm.TextColor3 = Color3.fromRGB(255, 255, 255)
			pm.Parent = pLogo
		end

		local pTitle = Instance.new("TextLabel")
		pTitle.LayoutOrder = 2
		pTitle.Size = UDim2.new(0, 0, 1, 0)
		pTitle.AutomaticSize = Enum.AutomaticSize.X
		pTitle.BackgroundTransparency = 1
		pTitle.FontFace = makeFont(Enum.FontWeight.Bold)
		pTitle.Text = tostring(openBtnCfg.Title or titleText)
		pTitle.TextSize = 14
		pTitle.TextColor3 = CurrentTheme.Text
		pTitle.Parent = pill

		pillDot = Instance.new("Frame")
		pillDot.LayoutOrder = 3
		pillDot.Size = UDim2.fromOffset(7, 7)
		pillDot.BackgroundColor3 = CurrentTheme.Accent
		pillDot.BorderSizePixel = 0
		pillDot.Parent = pill
		addCorner(pillDot, 4)

		pillSubLbl = Instance.new("TextLabel")
		pillSubLbl.LayoutOrder = 4
		pillSubLbl.Size = UDim2.new(0, 0, 1, 0)
		pillSubLbl.AutomaticSize = Enum.AutomaticSize.X
		pillSubLbl.BackgroundTransparency = 1
		pillSubLbl.FontFace = makeFont(Enum.FontWeight.Medium)
		pillSubLbl.Text = "เปิดเมนู"
		pillSubLbl.TextSize = 12
		pillSubLbl.TextColor3 = CurrentTheme.TextSecondary
		pillSubLbl.Parent = pill

		pill.MouseEnter:Connect(function()
			tween(pillScale, 0.16, { Scale = 1.04 }, Enum.EasingStyle.Back)
			tween(pStroke, 0.16, { Transparency = 0 })
		end)
		pill.MouseLeave:Connect(function()
			tween(pillScale, 0.16, { Scale = 1 })
			tween(pStroke, 0.16, { Transparency = 0.25 })
		end)

		local pDrag, pMoved, pStart, pInitPos = false, false, nil, nil
		pill.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				pDrag = true
				pMoved = false
				pStart = input.Position
				pInitPos = pill.Position
			end
		end)
		table.insert(windowObj._connections, UserInputService.InputChanged:Connect(function(input)
			if pDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local d = input.Position - pStart
				if d.Magnitude > 5 then pMoved = true end
				pill.Position = UDim2.new(pInitPos.X.Scale, pInitPos.X.Offset + d.X, pInitPos.Y.Scale, pInitPos.Y.Offset + d.Y)
			end
		end))
		table.insert(windowObj._connections, UserInputService.InputEnded:Connect(function(input)
			if pDrag and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				pDrag = false
				if not pMoved then
					windowObj:Open()
				end
			end
		end))

		floatingPill = pill
	end

	-- Live Footer & Mini-HUD Status Updater
	function windowObj:SetStatus(text, isActive, pillShort)
		footerStatusLbl.Text = tostring(text or "")
		local orbColor = if isActive == true then CurrentTheme.Accent elseif isActive == false then CurrentTheme.TextMuted else CurrentTheme.Accent
		tween(pulseOrb, 0.2, { BackgroundColor3 = orbColor })
		if pillDot then
			tween(pillDot, 0.2, { BackgroundColor3 = orbColor })
		end
		if pillSubLbl and pillShort ~= nil then
			pillSubLbl.Text = tostring(pillShort)
		end
	end

	-- Window Lifecycle Choreography
	function windowObj:Open()
		if self._destroyed then return end
		self._visible = true
		shellWrap.Visible = true
		if floatingPill then
			floatingPill.Visible = false
		end
		winScale.Scale = 0.92
		tween(winScale, 0.28, { Scale = 1 }, Enum.EasingStyle.Back)
	end

	function windowObj:Close()
		if self._destroyed then return end
		self._visible = false
		tween(winScale, 0.16, { Scale = 0.92 })
		task.delay(0.16, function()
			if not self._visible and shellWrap then
				shellWrap.Visible = false
				if floatingPill and pillScale then
					floatingPill.Visible = true
					pillScale.Scale = 0.82
					tween(pillScale, 0.26, { Scale = 1 }, Enum.EasingStyle.Back)
				end
			end
		end)
	end

	function windowObj:Toggle()
		if self._visible then self:Close() else self:Open() end
	end

	function windowObj:Destroy()
		if self._destroyed then return end
		self._destroyed = true
		for _, conn in ipairs(self._connections) do
			pcall(function() conn:Disconnect() end)
		end
		table.clear(self._connections)
		if screenGui and screenGui.Parent then
			screenGui:Destroy()
		end
	end

	minBtn.MouseButton1Click:Connect(function() windowObj:Close() end)
	closeBtn.MouseButton1Click:Connect(function() windowObj:Close() end)

	table.insert(windowObj._connections, UserInputService.InputBegan:Connect(function(input, gp)
		if gp then return end
		if input.KeyCode == toggleKey then
			windowObj:Toggle()
		end
	end))

	-- -----------------------------------------------------------------
	-- TOPBAR LIVE STATUS PILLS (:Tag)
	-- -----------------------------------------------------------------
	local tagOrder = 0
	function windowObj:Tag(tagOpts)
		tagOpts = tagOpts or {}
		tagOrder += 1
		local pillColor = tagOpts.Color or CurrentTheme.ElementBg

		local pill = Instance.new("Frame")
		pill.LayoutOrder = tagOrder
		pill.Size = UDim2.new(0, 0, 0, 26)
		pill.AutomaticSize = Enum.AutomaticSize.X
		pill.BackgroundColor3 = pillColor
		pill.BackgroundTransparency = 0.14
		pill.BorderSizePixel = 0
		pill.Parent = tagTray
		addCorner(pill, 13)
		local ps = addStroke(pill, pillColor, 1, 0.4)
		addPadding(pill, 0, 11, 0, 11)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(0, 0, 1, 0)
		lbl.AutomaticSize = Enum.AutomaticSize.X
		lbl.BackgroundTransparency = 1
		lbl.FontFace = makeFont(Enum.FontWeight.Bold)
		lbl.Text = tostring(tagOpts.Title or "")
		lbl.TextSize = 12
		lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
		lbl.Parent = pill

		local handle = {}
		function handle:SetTitle(t)
			lbl.Text = tostring(t or "")
		end
		function handle:SetColor(c)
			if typeof(c) == "Color3" then
				tween(pill, 0.22, { BackgroundColor3 = c })
				tween(ps, 0.22, { Color = c })
			end
		end
		return handle
	end

	-- -----------------------------------------------------------------
	-- SIDEBAR TABS (GLIDING ACTIVE INDICATOR + SLIDE-UP PAGE TRANSITION)
	-- -----------------------------------------------------------------
	local sideOrder = 0
	local function moveGlideIndicatorTo(navBtn)
		task.defer(function()
			if not navBtn or not navBtn.Parent or not sidebar or not sidebar.Parent then
				return
			end
			local relY = (navBtn.AbsolutePosition.Y - sidebar.AbsolutePosition.Y) + sidebar.CanvasPosition.Y + math.floor((navBtn.AbsoluteSize.Y - 22) / 2)
			if not glideIndicator.Visible then
				glideIndicator.Position = UDim2.fromOffset(8, relY)
				glideIndicator.Visible = true
			else
				tween(glideIndicator, 0.24, { Position = UDim2.fromOffset(8, relY) }, Enum.EasingStyle.Quint)
			end
		end)
	end

	local function createTabInside(tabOpts, navParent)
		tabOpts = tabOpts or {}
		sideOrder += 1

		local navBtn = Instance.new("TextButton")
		navBtn.Name = "TabBtn_" .. tostring(tabOpts.Title or sideOrder)
		navBtn.LayoutOrder = sideOrder
		navBtn.Size = UDim2.new(1, 0, 0, 38)
		navBtn.BackgroundColor3 = CurrentTheme.AccentTint
		navBtn.BackgroundTransparency = 1
		navBtn.BorderSizePixel = 0
		navBtn.Text = ""
		navBtn.AutoButtonColor = false
		navBtn.Parent = navParent
		addCorner(navBtn, 9)
		local navStroke = addStroke(navBtn, CurrentTheme.AccentMid, 1, 1)

		local navIcon = createIconImage(navBtn, tabOpts.Icon, 16, CurrentTheme.TextMuted, "layout-dashboard")
		navIcon.AnchorPoint = Vector2.new(0, 0.5)
		navIcon.Position = UDim2.new(0, 14, 0.5, 0)

		local navLabel = Instance.new("TextLabel")
		navLabel.Position = UDim2.fromOffset(40, 0)
		navLabel.Size = UDim2.new(1, -46, 1, 0)
		navLabel.BackgroundTransparency = 1
		navLabel.FontFace = makeFont(Enum.FontWeight.SemiBold)
		navLabel.Text = tostring(tabOpts.Title or "Tab")
		navLabel.TextSize = 15
		navLabel.TextColor3 = CurrentTheme.TextSecondary
		navLabel.TextXAlignment = Enum.TextXAlignment.Left
		navLabel.TextTruncate = Enum.TextTruncate.AtEnd
		navLabel.Parent = navBtn

		-- Scrollable Tab Page with Slide-Up Entrance Animation
		local page = Instance.new("ScrollingFrame")
		page.Name = "Page_" .. tostring(tabOpts.Title or sideOrder)
		page.Position = UDim2.fromOffset(0, 0)
		page.Size = UDim2.fromScale(1, 1)
		page.BackgroundTransparency = 1
		page.BorderSizePixel = 0
		page.ScrollBarThickness = 4
		page.ScrollBarImageColor3 = CurrentTheme.BorderStrong
		page.CanvasSize = UDim2.new(0, 0, 0, 0)
		page.AutomaticCanvasSize = Enum.AutomaticSize.Y
		page.Visible = false
		page.Parent = contentArea
		addPadding(page, 16, 18, 22, 18)

		local pageLayout = Instance.new("UIListLayout")
		pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
		pageLayout.Padding = UDim.new(0, 13)
		pageLayout.Parent = page

		local tabObj = {
			_navBtn = navBtn,
			_navStroke = navStroke,
			_navIcon = navIcon,
			_navLabel = navLabel,
			_page = page,
			Title = tostring(tabOpts.Title or "Tab"),
		}

		function tabObj:Select()
			if windowObj._activeTab == self then
				moveGlideIndicatorTo(self._navBtn)
				return
			end
			if windowObj._activeTab then
				local prev = windowObj._activeTab
				prev._page.Visible = false
				tween(prev._navBtn, 0.16, { BackgroundTransparency = 1 })
				tween(prev._navStroke, 0.16, { Transparency = 1 })
				tween(prev._navIcon, 0.16, { ImageColor3 = CurrentTheme.TextMuted })
				tween(prev._navLabel, 0.16, { TextColor3 = CurrentTheme.TextSecondary })
			end
			windowObj._activeTab = self
			self._page.Visible = true
			self._page.Position = UDim2.fromOffset(0, 14)
			tween(self._page, 0.24, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quint)
			tween(self._navBtn, 0.18, { BackgroundTransparency = 0.08 })
			tween(self._navStroke, 0.18, { Transparency = 0.65 })
			tween(self._navIcon, 0.18, { ImageColor3 = CurrentTheme.Accent })
			tween(self._navLabel, 0.18, { TextColor3 = CurrentTheme.Text })
			moveGlideIndicatorTo(self._navBtn)
		end

		navBtn.MouseEnter:Connect(function()
			if windowObj._activeTab ~= tabObj then
				tween(navBtn, 0.14, { BackgroundTransparency = 0.68 })
				tween(navIcon, 0.14, { ImageColor3 = CurrentTheme.Text })
				tween(navLabel, 0.14, { TextColor3 = CurrentTheme.Text })
			end
		end)
		navBtn.MouseLeave:Connect(function()
			if windowObj._activeTab ~= tabObj then
				tween(navBtn, 0.14, { BackgroundTransparency = 1 })
				tween(navIcon, 0.14, { ImageColor3 = CurrentTheme.TextMuted })
				tween(navLabel, 0.14, { TextColor3 = CurrentTheme.TextSecondary })
			end
		end)
		navBtn.MouseButton1Click:Connect(function()
			tabObj:Select()
		end)

		attachContainerMethods(tabObj, page, windowObj)
		table.insert(windowObj._tabs, tabObj)

		if #windowObj._tabs == 1 then
			tabObj:Select()
		end

		return tabObj
	end

	function windowObj:Tab(tabOpts)
		return createTabInside(tabOpts, sideInner)
	end

	-- Sidebar Category Group
	function windowObj:Section(secOpts)
		secOpts = secOpts or {}
		sideOrder += 1
		local groupColor = secOpts.Color or CurrentTheme.TextMuted

		local grpFrame = Instance.new("Frame")
		grpFrame.Name = "SidebarGroup_" .. tostring(secOpts.Title or sideOrder)
		grpFrame.LayoutOrder = sideOrder
		grpFrame.Size = UDim2.new(1, 0, 0, 0)
		grpFrame.AutomaticSize = Enum.AutomaticSize.Y
		grpFrame.BackgroundTransparency = 1
		grpFrame.Parent = sideInner
		addPadding(grpFrame, 12, 0, 2, 0)

		local grpLayout = Instance.new("UIListLayout")
		grpLayout.SortOrder = Enum.SortOrder.LayoutOrder
		grpLayout.Padding = UDim.new(0, 4)
		grpLayout.Parent = grpFrame

		local header = Instance.new("Frame")
		header.LayoutOrder = 0
		header.Size = UDim2.new(1, 0, 0, 20)
		header.BackgroundTransparency = 1
		header.Parent = grpFrame

		local gDot = Instance.new("Frame")
		gDot.AnchorPoint = Vector2.new(0, 0.5)
		gDot.Position = UDim2.new(0, 8, 0.5, 0)
		gDot.Size = UDim2.fromOffset(6, 6)
		gDot.BackgroundColor3 = groupColor
		gDot.BorderSizePixel = 0
		gDot.Parent = header
		addCorner(gDot, 3)

		local headerLbl = Instance.new("TextLabel")
		headerLbl.Position = UDim2.fromOffset(20, 0)
		headerLbl.Size = UDim2.new(1, -24, 1, 0)
		headerLbl.BackgroundTransparency = 1
		headerLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		headerLbl.Text = tostring(secOpts.Title or "GROUP")
		headerLbl.TextSize = 12
		headerLbl.TextColor3 = groupColor
		headerLbl.TextXAlignment = Enum.TextXAlignment.Left
		headerLbl.Parent = header

		local itemsHolder = Instance.new("Frame")
		itemsHolder.LayoutOrder = 1
		itemsHolder.Size = UDim2.new(1, 0, 0, 0)
		itemsHolder.AutomaticSize = Enum.AutomaticSize.Y
		itemsHolder.BackgroundTransparency = 1
		itemsHolder.Parent = grpFrame

		local itemsLayout = Instance.new("UIListLayout")
		itemsLayout.SortOrder = Enum.SortOrder.LayoutOrder
		itemsLayout.Padding = UDim.new(0, 3)
		itemsLayout.Parent = itemsHolder

		local grpObj = {}
		function grpObj:Tab(tOpts)
			return createTabInside(tOpts, itemsHolder)
		end
		function grpObj:Open() itemsHolder.Visible = true end
		function grpObj:Close() itemsHolder.Visible = false end
		return grpObj
	end

	function windowObj:SelectTab(idxOrTab)
		if type(idxOrTab) == "number" then
			local t = self._tabs[idxOrTab]
			if t then t:Select() end
		elseif type(idxOrTab) == "table" and type(idxOrTab.Select) == "function" then
			idxOrTab:Select()
		end
	end

	return windowObj
end

return MoraUI
