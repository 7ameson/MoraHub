-- =====================================================================
-- MORA UI — MODERN BENTO DASHBOARD LIBRARY (v1.0.0)
-- Designed exclusively for Mora Hub · Clean Dark Carbon + Cobalt Azure
-- Self-contained Roblox Luau UI Library · Native Crisp Thai Support
--
-- Usage (from GitHub):
--   local MoraUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/7ameson/MoraHub/main/MoraUI.luau"))()
-- =====================================================================

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local MoraUI = {}
MoraUI.__index = MoraUI
MoraUI.Version = "1.0.0"

-- =====================================================================
-- DESIGN TOKENS (MORA HUB CARBON CHARCOAL + COBALT AZURE)
-- =====================================================================
local DEFAULT_THEME = {
	Name = "MoraHub",
	WindowBg = Color3.fromHex("#13161B"),
	SidebarBg = Color3.fromHex("#161A21"),
	TopbarBg = Color3.fromHex("#161A21"),
	CardBg = Color3.fromHex("#1B2028"),
	CardHover = Color3.fromHex("#212733"),
	ElementBg = Color3.fromHex("#222834"),
	ElementHover = Color3.fromHex("#2A3242"),
	InputBg = Color3.fromHex("#141820"),
	Border = Color3.fromHex("#28303E"),
	BorderStrong = Color3.fromHex("#364154"),
	Accent = Color3.fromHex("#2EA3E6"),
	AccentDeep = Color3.fromHex("#0D7AC4"),
	AccentTint = Color3.fromHex("#162A3E"),
	Text = Color3.fromHex("#F8FAFC"),
	TextSecondary = Color3.fromHex("#B4BFCE"),
	TextMuted = Color3.fromHex("#7D8899"),
	Success = Color3.fromHex("#10B981"),
	Warning = Color3.fromHex("#F59E0B"),
	Danger = Color3.fromHex("#EF4444"),
	SwitchOff = Color3.fromHex("#303847"),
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

-- BuilderSans-safe crisp minimal geometric icons (zero broken tofu boxes on any platform)
local ICON_GLYPHS = {
	["layout-dashboard"] = "◈",
	["dashboard"] = "◈",
	["ship"] = "▲",
	["sliders-horizontal"] = "≡",
	["fish"] = "◇",
	["sprout"] = "✦",
	["leaf"] = "✦",
	["store"] = "◆",
	["shopping-bag"] = "◆",
	["settings"] = "◎",
	["power"] = "⏻",
	["play"] = "▶",
	["zap"] = "⚡",
	["navigation"] = "➤",
	["anchor"] = "⚓",
	["droplets"] = "◉",
	["trash-2"] = "✕",
	["coins"] = "฿",
	["compass"] = "◎",
	["repeat"] = "↻",
	["refresh-cw"] = "↻",
	["package"] = "■",
	["bike"] = "➤",
	["sparkles"] = "✦",
	["footprints"] = "•",
	["undo-2"] = "↩",
	["wand"] = "✦",
	["timer"] = "◔",
	["clock"] = "◔",
	["bell"] = "◉",
	["sun"] = "☀",
	["check"] = "✓",
	["rotate-ccw"] = "↺",
	["terminal"] = ">_",
	["info"] = "i",
	["shield"] = "◆",
	["key"] = "◈",
}

local function resolveGlyph(iconName, fallback)
	if type(iconName) ~= "string" or iconName == "" then
		return fallback or "•"
	end
	return ICON_GLYPHS[string.lower(iconName)] or fallback or "•"
end

local function isImageAsset(str)
	if type(str) ~= "string" or str == "" then
		return false
	end
	return string.find(str, "://", 1, true) ~= nil or string.sub(str, 1, 13) == "rbxassetid://"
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
	local info = TweenInfo.new(
		duration or 0.18,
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
	-- Map compatible keys (also accepts WindUI-like names gracefully)
	if themeTbl.Background then merged.WindowBg = themeTbl.Background end
	if themeTbl.Accent then merged.CardBg = themeTbl.Accent end
	if themeTbl.ElementBackground then merged.ElementBg = themeTbl.ElementBackground end
	if themeTbl.Outline then merged.Accent = themeTbl.Outline end
	if themeTbl.Primary then merged.AccentDeep = themeTbl.Primary end
	if themeTbl.Text then merged.Text = themeTbl.Text end
	if themeTbl.Placeholder then merged.TextMuted = themeTbl.Placeholder end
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
-- GLOBAL TOAST NOTIFICATION SYSTEM (BENTO STACKED TOASTS)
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
	sg.DisplayOrder = 999950
	sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	sg.Parent = parent

	local stack = Instance.new("Frame")
	stack.Name = "ToastStack"
	stack.AnchorPoint = Vector2.new(1, 1)
	stack.Position = UDim2.new(1, -18, 1, -18)
	stack.Size = UDim2.fromOffset(320, 0)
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

	local toast = Instance.new("Frame")
	toast.Name = "Toast"
	toast.Size = UDim2.new(1, 0, 0, 0)
	toast.AutomaticSize = Enum.AutomaticSize.Y
	toast.BackgroundColor3 = CurrentTheme.CardBg
	toast.BackgroundTransparency = 1
	toast.BorderSizePixel = 0
	toast.ClipsDescendants = true
	toast.Parent = stack
	addCorner(toast, 12)
	local stroke = addStroke(toast, CurrentTheme.Border, 1, 1)

	-- Left accent bar
	local accentBar = Instance.new("Frame")
	accentBar.Size = UDim2.new(0, 3, 1, -16)
	accentBar.Position = UDim2.fromOffset(0, 8)
	accentBar.BackgroundColor3 = accentColor
	accentBar.BorderSizePixel = 0
	accentBar.Parent = toast
	addCorner(accentBar, 2)

	local body = Instance.new("Frame")
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.BackgroundTransparency = 1
	body.Parent = toast
	addPadding(body, 11, 14, 13, 14)

	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	row.BackgroundTransparency = 1
	row.Parent = body

	local badge = Instance.new("Frame")
	badge.Size = UDim2.fromOffset(26, 26)
	badge.Position = UDim2.fromOffset(0, 1)
	badge.BackgroundColor3 = accentColor
	badge.BackgroundTransparency = 0.84
	badge.BorderSizePixel = 0
	badge.Parent = row
	addCorner(badge, 7)

	local badgeIcon = Instance.new("TextLabel")
	badgeIcon.Size = UDim2.fromScale(1, 1)
	badgeIcon.BackgroundTransparency = 1
	badgeIcon.FontFace = makeFont(Enum.FontWeight.Bold)
	badgeIcon.Text = resolveGlyph(iconName, "i")
	badgeIcon.TextSize = 13
	badgeIcon.TextColor3 = accentColor
	badgeIcon.Parent = badge

	local textCol = Instance.new("Frame")
	textCol.Position = UDim2.fromOffset(36, 0)
	textCol.Size = UDim2.new(1, -36, 0, 0)
	textCol.AutomaticSize = Enum.AutomaticSize.Y
	textCol.BackgroundTransparency = 1
	textCol.Parent = row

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
	titleLbl.Text = title
	titleLbl.TextSize = 14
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
		descLbl.TextSize = 12
		descLbl.TextColor3 = CurrentTheme.TextSecondary
		descLbl.TextXAlignment = Enum.TextXAlignment.Left
		descLbl.TextWrapped = true
		descLbl.LineHeight = 1.2
		descLbl.Parent = textCol
	end

	-- Bottom countdown progress bar
	local progBg = Instance.new("Frame")
	progBg.AnchorPoint = Vector2.new(0, 1)
	progBg.Position = UDim2.new(0, 0, 1, 0)
	progBg.Size = UDim2.new(1, 0, 0, 2)
	progBg.BackgroundColor3 = CurrentTheme.Border
	progBg.BackgroundTransparency = 0.4
	progBg.BorderSizePixel = 0
	progBg.Parent = toast

	local progFill = Instance.new("Frame")
	progFill.Size = UDim2.fromScale(1, 1)
	progFill.BackgroundColor3 = accentColor
	progFill.BorderSizePixel = 0
	progFill.Parent = progBg

	local uiScale = Instance.new("UIScale")
	uiScale.Scale = 0.94
	uiScale.Parent = toast

	tween(toast, 0.22, { BackgroundTransparency = 0.03 })
	tween(stroke, 0.22, { Transparency = 0 })
	tween(uiScale, 0.24, { Scale = 1 })
	tween(progFill, duration, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)

	local dismissed = false
	local function dismiss()
		if dismissed then
			return
		end
		dismissed = true
		tween(toast, 0.2, { BackgroundTransparency = 1 })
		tween(stroke, 0.2, { Transparency = 1 })
		tween(uiScale, 0.2, { Scale = 0.92 })
		for _, d in ipairs(toast:GetDescendants()) do
			if d:IsA("TextLabel") then
				tween(d, 0.16, { TextTransparency = 1 })
			elseif d:IsA("Frame") then
				tween(d, 0.16, { BackgroundTransparency = 1 })
			end
		end
		task.delay(0.22, function()
			if toast and toast.Parent then
				toast:Destroy()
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
-- COMPONENT BUILDER (SHARED BY TABS, SECTIONS, AND GROUPS)
-- =====================================================================
local function attachContainerMethods(containerObj, parentFrame, windowRef)
	local nextOrder = 0
	local function getOrder()
		nextOrder += 1
		return nextOrder
	end

	-- -----------------------------------------------------------------
	-- 1. BENTO KPI GRID (2-4 live stat cards with progress bars)
	-- -----------------------------------------------------------------
	function containerObj:KPIGrid(cardsConfig)
		local cards = cardsConfig or {}
		local count = math.max(1, #cards)

		local gridHolder = Instance.new("Frame")
		gridHolder.Name = "KPIGrid"
		gridHolder.LayoutOrder = getOrder()
		gridHolder.Size = UDim2.new(1, 0, 0, 86)
		gridHolder.BackgroundTransparency = 1
		gridHolder.Parent = parentFrame

		local gap = 10
		local cardHandles = {}
		local cardHandlesById = {}

		for idx, cfg in ipairs(cards) do
			local accent = cfg.AccentColor or CurrentTheme.Accent
			local card = Instance.new("Frame")
			card.Name = "KPI_" .. tostring(cfg.Id or idx)
			card.Size = UDim2.new(1 / count, -gap * (count - 1) / count, 1, 0)
			card.Position = UDim2.new((idx - 1) / count, (idx - 1) * gap / count, 0, 0)
			card.BackgroundColor3 = CurrentTheme.CardBg
			card.BorderSizePixel = 0
			card.ClipsDescendants = true
			card.Parent = gridHolder
			addCorner(card, 12)
			local cardStroke = addStroke(card, CurrentTheme.Border, 1, 0)

			-- Subtle top accent sheen
			local topLine = Instance.new("Frame")
			topLine.Size = UDim2.new(1, 0, 0, 2)
			topLine.BackgroundColor3 = accent
			topLine.BackgroundTransparency = 0.25
			topLine.BorderSizePixel = 0
			topLine.Parent = card

			local inner = Instance.new("Frame")
			inner.Size = UDim2.fromScale(1, 1)
			inner.BackgroundTransparency = 1
			inner.Parent = card
			addPadding(inner, 10, 12, 10, 12)

			local headerRow = Instance.new("Frame")
			headerRow.Size = UDim2.new(1, 0, 0, 18)
			headerRow.BackgroundTransparency = 1
			headerRow.Parent = inner

			local dot = Instance.new("Frame")
			dot.Size = UDim2.fromOffset(7, 7)
			dot.Position = UDim2.fromOffset(0, 5)
			dot.BackgroundColor3 = accent
			dot.BorderSizePixel = 0
			dot.Parent = headerRow
			addCorner(dot, 4)

			local titleLbl = Instance.new("TextLabel")
			titleLbl.Position = UDim2.fromOffset(13, 0)
			titleLbl.Size = UDim2.new(1, -13, 1, 0)
			titleLbl.BackgroundTransparency = 1
			titleLbl.FontFace = makeFont(Enum.FontWeight.Medium)
			titleLbl.Text = tostring(cfg.Title or "Metric")
			titleLbl.TextSize = 12
			titleLbl.TextColor3 = CurrentTheme.TextMuted
			titleLbl.TextXAlignment = Enum.TextXAlignment.Left
			titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
			titleLbl.Parent = headerRow

			local valueLbl = Instance.new("TextLabel")
			valueLbl.Position = UDim2.fromOffset(0, 21)
			valueLbl.Size = UDim2.new(1, 0, 0, 24)
			valueLbl.BackgroundTransparency = 1
			valueLbl.FontFace = makeFont(Enum.FontWeight.Bold)
			valueLbl.Text = tostring(cfg.Value or "-")
			valueLbl.TextSize = 18
			valueLbl.TextColor3 = CurrentTheme.Text
			valueLbl.TextXAlignment = Enum.TextXAlignment.Left
			valueLbl.TextTruncate = Enum.TextTruncate.AtEnd
			valueLbl.Parent = inner

			local subLbl = Instance.new("TextLabel")
			subLbl.Position = UDim2.fromOffset(0, 46)
			subLbl.Size = UDim2.new(1, 0, 0, 15)
			subLbl.BackgroundTransparency = 1
			subLbl.FontFace = makeFont(Enum.FontWeight.Regular)
			subLbl.Text = tostring(cfg.Subtext or "")
			subLbl.TextSize = 11
			subLbl.TextColor3 = CurrentTheme.TextSecondary
			subLbl.TextXAlignment = Enum.TextXAlignment.Left
			subLbl.TextTruncate = Enum.TextTruncate.AtEnd
			subLbl.Parent = inner

			local progTrack = Instance.new("Frame")
			progTrack.AnchorPoint = Vector2.new(0, 1)
			progTrack.Position = UDim2.new(0, 0, 1, 0)
			progTrack.Size = UDim2.new(1, 0, 0, 4)
			progTrack.BackgroundColor3 = CurrentTheme.ElementBg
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

			card.MouseEnter:Connect(function()
				tween(card, 0.14, { BackgroundColor3 = CurrentTheme.CardHover })
				tween(cardStroke, 0.14, { Color = CurrentTheme.BorderStrong })
			end)
			card.MouseLeave:Connect(function()
				tween(card, 0.14, { BackgroundColor3 = CurrentTheme.CardBg })
				tween(cardStroke, 0.14, { Color = CurrentTheme.Border })
			end)

			local handle = {}
			function handle:SetTitle(t)
				titleLbl.Text = tostring(t or "")
			end
			function handle:SetValue(v)
				valueLbl.Text = tostring(v or "-")
			end
			function handle:SetSubtext(s)
				subLbl.Text = tostring(s or "")
			end
			function handle:SetProgress(p)
				if p == nil then
					progTrack.Visible = false
				else
					progTrack.Visible = true
					tween(progFill, 0.22, { Size = UDim2.fromScale(math.clamp(tonumber(p) or 0, 0, 1), 1) })
				end
			end
			function handle:SetColor(c)
				if typeof(c) == "Color3" then
					topLine.BackgroundColor3 = c
					dot.BackgroundColor3 = c
					progFill.BackgroundColor3 = c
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
	-- 2. PARAGRAPH / INFO CARD
	-- -----------------------------------------------------------------
	function containerObj:Paragraph(opts)
		opts = opts or {}
		local accent = opts.AccentColor or CurrentTheme.Accent

		local card = Instance.new("Frame")
		card.Name = "ParagraphCard"
		card.LayoutOrder = getOrder()
		card.Size = UDim2.new(1, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundColor3 = CurrentTheme.CardBg
		card.BorderSizePixel = 0
		card.Parent = parentFrame
		addCorner(card, 11)
		addStroke(card, CurrentTheme.Border, 1, 0)

		local leftBar = Instance.new("Frame")
		leftBar.Size = UDim2.new(0, 3, 1, -18)
		leftBar.Position = UDim2.fromOffset(0, 9)
		leftBar.BackgroundColor3 = accent
		leftBar.BorderSizePixel = 0
		leftBar.Parent = card
		addCorner(leftBar, 2)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = card
		addPadding(inner, 11, 14, 12, 16)

		local col = Instance.new("UIListLayout")
		col.SortOrder = Enum.SortOrder.LayoutOrder
		col.Padding = UDim.new(0, 5)
		col.Parent = inner

		local headerRow = Instance.new("Frame")
		headerRow.LayoutOrder = 1
		headerRow.Size = UDim2.new(1, 0, 0, 0)
		headerRow.AutomaticSize = Enum.AutomaticSize.Y
		headerRow.BackgroundTransparency = 1
		headerRow.Parent = inner

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, 0, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.Y
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "")
		titleLbl.TextSize = 14
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextWrapped = true
		titleLbl.LineHeight = 1.18
		titleLbl.Parent = headerRow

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
		descLbl.LineHeight = 1.28
		descLbl.Parent = inner

		local handle = {}
		function handle:SetTitle(t)
			titleLbl.Text = tostring(t or "")
		end
		function handle:SetDesc(d)
			descLbl.Text = tostring(d or "")
		end
		function handle:SetColor(c)
			if typeof(c) == "Color3" then
				leftBar.BackgroundColor3 = c
			end
		end
		return handle
	end

	-- -----------------------------------------------------------------
	-- 3. TOGGLE SWITCH ROW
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
		row.BackgroundColor3 = CurrentTheme.ElementBg
		row.BackgroundTransparency = 0.25
		row.BorderSizePixel = 0
		row.Parent = parentFrame
		addCorner(row, 10)
		local rowStroke = addStroke(row, CurrentTheme.Border, 1, 0.25)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = row
		addPadding(inner, 10, 12, 10, 12)

		local leftIconOffset = 0
		if opts.Icon then
			leftIconOffset = 34
			local iconBox = Instance.new("Frame")
			iconBox.Size = UDim2.fromOffset(26, 26)
			iconBox.AnchorPoint = Vector2.new(0, 0.5)
			iconBox.Position = UDim2.new(0, 0, 0.5, 0)
			iconBox.BackgroundColor3 = CurrentTheme.AccentTint
			iconBox.BorderSizePixel = 0
			iconBox.Parent = inner
			addCorner(iconBox, 7)

			local iconLbl = Instance.new("TextLabel")
			iconLbl.Size = UDim2.fromScale(1, 1)
			iconLbl.BackgroundTransparency = 1
			iconLbl.FontFace = makeFont(Enum.FontWeight.Bold)
			iconLbl.Text = resolveGlyph(opts.Icon, "•")
			iconLbl.TextSize = 12
			iconLbl.TextColor3 = CurrentTheme.Accent
			iconLbl.Parent = iconBox
		end

		local textCol = Instance.new("Frame")
		textCol.Position = UDim2.fromOffset(leftIconOffset, 0)
		textCol.Size = UDim2.new(1, -(leftIconOffset + 54), 0, 0)
		textCol.AutomaticSize = Enum.AutomaticSize.Y
		textCol.BackgroundTransparency = 1
		textCol.Parent = inner

		local textLayout = Instance.new("UIListLayout")
		textLayout.SortOrder = Enum.SortOrder.LayoutOrder
		textLayout.Padding = UDim.new(0, 2)
		textLayout.Parent = textCol

		local titleLbl = Instance.new("TextLabel")
		titleLbl.LayoutOrder = 1
		titleLbl.Size = UDim2.new(1, 0, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.Y
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "Toggle")
		titleLbl.TextSize = 14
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
			descLbl.TextSize = 12
			descLbl.TextColor3 = CurrentTheme.TextSecondary
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextWrapped = true
			descLbl.LineHeight = 1.22
			descLbl.Parent = textCol
		end

		-- Pill Switch
		local track = Instance.new("Frame")
		track.AnchorPoint = Vector2.new(1, 0.5)
		track.Position = UDim2.new(1, 0, 0.5, 0)
		track.Size = UDim2.fromOffset(44, 24)
		track.BackgroundColor3 = if state then CurrentTheme.Accent else CurrentTheme.SwitchOff
		track.BorderSizePixel = 0
		track.Parent = inner
		addCorner(track, 12)
		local trackStroke = addStroke(track, if state then CurrentTheme.Accent else CurrentTheme.BorderStrong, 1, 0.35)

		local knob = Instance.new("Frame")
		knob.AnchorPoint = Vector2.new(0, 0.5)
		knob.Position = if state then UDim2.new(1, -21, 0.5, 0) else UDim2.new(0, 3, 0.5, 0)
		knob.Size = UDim2.fromOffset(18, 18)
		knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		knob.BorderSizePixel = 0
		knob.Parent = track
		addCorner(knob, 9)

		local clickBtn = Instance.new("TextButton")
		clickBtn.Size = UDim2.fromScale(1, 1)
		clickBtn.BackgroundTransparency = 1
		clickBtn.Text = ""
		clickBtn.ZIndex = 5
		clickBtn.Parent = row

		local function renderState(animated)
			local targetBg = if state then CurrentTheme.Accent else CurrentTheme.SwitchOff
			local targetPos = if state then UDim2.new(1, -21, 0.5, 0) else UDim2.new(0, 3, 0.5, 0)
			local targetStroke = if state then CurrentTheme.Accent else CurrentTheme.BorderStrong
			if animated then
				tween(track, 0.18, { BackgroundColor3 = targetBg })
				tween(trackStroke, 0.18, { Color = targetStroke })
				tween(knob, 0.18, { Position = targetPos })
			else
				track.BackgroundColor3 = targetBg
				trackStroke.Color = targetStroke
				knob.Position = targetPos
			end
		end

		clickBtn.MouseEnter:Connect(function()
			tween(row, 0.12, { BackgroundColor3 = CurrentTheme.ElementHover, BackgroundTransparency = 0.05 })
			tween(rowStroke, 0.12, { Color = CurrentTheme.BorderStrong, Transparency = 0 })
		end)
		clickBtn.MouseLeave:Connect(function()
			tween(row, 0.12, { BackgroundColor3 = CurrentTheme.ElementBg, BackgroundTransparency = 0.25 })
			tween(rowStroke, 0.12, { Color = CurrentTheme.Border, Transparency = 0.25 })
		end)

		local handle = {}
		function handle:Set(newVal, silent)
			local b = newVal == true
			state = b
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
	-- 4. SLIDER ROW (DRAGGABLE MOUSE + TOUCH)
	-- -----------------------------------------------------------------
	function containerObj:Slider(opts)
		opts = opts or {}
		local valCfg = opts.Value or {}
		local minVal = tonumber(valCfg.Min or opts.Min) or 0
		local maxVal = tonumber(valCfg.Max or opts.Max) or 100
		local step = tonumber(opts.Step) or 1
		local currentVal = tonumber(valCfg.Default or opts.Default) or minVal
		currentVal = math.clamp(currentVal, minVal, maxVal)
		local callback = opts.Callback

		local row = Instance.new("Frame")
		row.Name = "SliderRow"
		row.LayoutOrder = getOrder()
		row.Size = UDim2.new(1, 0, 0, 0)
		row.AutomaticSize = Enum.AutomaticSize.Y
		row.BackgroundColor3 = CurrentTheme.ElementBg
		row.BackgroundTransparency = 0.25
		row.BorderSizePixel = 0
		row.Parent = parentFrame
		addCorner(row, 10)
		addStroke(row, CurrentTheme.Border, 1, 0.25)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = row
		addPadding(inner, 10, 12, 12, 12)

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
		titleLbl.Size = UDim2.new(1, -68, 0, 0)
		titleLbl.AutomaticSize = Enum.AutomaticSize.Y
		titleLbl.BackgroundTransparency = 1
		titleLbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		titleLbl.Text = tostring(opts.Title or "Slider")
		titleLbl.TextSize = 14
		titleLbl.TextColor3 = CurrentTheme.Text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextWrapped = true
		titleLbl.LineHeight = 1.18
		titleLbl.Parent = topRow

		local valBadge = Instance.new("Frame")
		valBadge.AnchorPoint = Vector2.new(1, 0)
		valBadge.Position = UDim2.new(1, 0, 0, 0)
		valBadge.Size = UDim2.fromOffset(58, 22)
		valBadge.BackgroundColor3 = CurrentTheme.AccentTint
		valBadge.BorderSizePixel = 0
		valBadge.Parent = topRow
		addCorner(valBadge, 6)

		local valLbl = Instance.new("TextLabel")
		valLbl.Size = UDim2.fromScale(1, 1)
		valLbl.BackgroundTransparency = 1
		valLbl.FontFace = makeFont(Enum.FontWeight.Bold)
		valLbl.Text = formatNumberStep(currentVal, step)
		valLbl.TextSize = 12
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
			descLbl.TextSize = 12
			descLbl.TextColor3 = CurrentTheme.TextSecondary
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextWrapped = true
			descLbl.LineHeight = 1.2
			descLbl.Parent = inner
		end

		local sliderHit = Instance.new("TextButton")
		sliderHit.LayoutOrder = 3
		sliderHit.Size = UDim2.new(1, 0, 0, 22)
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
		fill.BackgroundColor3 = CurrentTheme.Accent
		fill.BorderSizePixel = 0
		fill.Parent = track
		addCorner(fill, 3)

		local thumb = Instance.new("Frame")
		thumb.AnchorPoint = Vector2.new(0.5, 0.5)
		thumb.Position = UDim2.new(math.clamp(initialAlpha, 0, 1), 0, 0.5, 0)
		thumb.Size = UDim2.fromOffset(15, 15)
		thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		thumb.BorderSizePixel = 0
		thumb.Parent = track
		addCorner(thumb, 8)
		addStroke(thumb, CurrentTheme.Accent, 2, 0)

		local dragging = false
		local handle = {}

		local function applyValue(newVal, silent)
			local snapped = minVal + math.floor(((newVal - minVal) / step) + 0.5) * step
			-- Fix floating point precision artifacts
			if step < 1 then
				local mult = math.pow(10, math.max(1, math.ceil(-math.log10(step))))
				snapped = math.floor(snapped * mult + 0.5) / mult
			end
			snapped = math.clamp(snapped, minVal, maxVal)
			local changed = snapped ~= currentVal
			currentVal = snapped
			local alpha = if maxVal > minVal then (currentVal - minVal) / (maxVal - minVal) else 0
			fill.Size = UDim2.fromScale(alpha, 1)
			thumb.Position = UDim2.new(alpha, 0, 0.5, 0)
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

		sliderHit.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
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
	-- 5. INLINE EXPANDABLE DROPDOWN (ZERO ZINDEX CLIPPING)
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
		wrapper.BackgroundTransparency = 0.25
		wrapper.BorderSizePixel = 0
		wrapper.ClipsDescendants = true
		wrapper.Parent = parentFrame
		addCorner(wrapper, 10)
		local wrapStroke = addStroke(wrapper, CurrentTheme.Border, 1, 0.25)

		local wrapLayout = Instance.new("UIListLayout")
		wrapLayout.SortOrder = Enum.SortOrder.LayoutOrder
		wrapLayout.Padding = UDim.new(0, 0)
		wrapLayout.Parent = wrapper

		-- Top clickable header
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
		addPadding(headerInner, 10, 12, 10, 12)

		local headLayout = Instance.new("UIListLayout")
		headLayout.SortOrder = Enum.SortOrder.LayoutOrder
		headLayout.Padding = UDim.new(0, 6)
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
		titleLbl.TextSize = 14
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
			descLbl.TextSize = 12
			descLbl.TextColor3 = CurrentTheme.TextSecondary
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextWrapped = true
			descLbl.LineHeight = 1.2
			descLbl.Parent = labelCol
		end

		-- Selected value selector box
		local selBox = Instance.new("Frame")
		selBox.LayoutOrder = 2
		selBox.Size = UDim2.new(1, 0, 0, 34)
		selBox.BackgroundColor3 = CurrentTheme.InputBg
		selBox.BorderSizePixel = 0
		selBox.Parent = headerInner
		addCorner(selBox, 8)
		local selStroke = addStroke(selBox, CurrentTheme.Border, 1, 0)

		local selLbl = Instance.new("TextLabel")
		selLbl.Position = UDim2.fromOffset(12, 0)
		selLbl.Size = UDim2.new(1, -38, 1, 0)
		selLbl.BackgroundTransparency = 1
		selLbl.FontFace = makeFont(Enum.FontWeight.Medium)
		selLbl.Text = tostring(selected)
		selLbl.TextSize = 13
		selLbl.TextColor3 = CurrentTheme.Text
		selLbl.TextXAlignment = Enum.TextXAlignment.Left
		selLbl.TextTruncate = Enum.TextTruncate.AtEnd
		selLbl.Parent = selBox

		local chevron = Instance.new("TextLabel")
		chevron.AnchorPoint = Vector2.new(1, 0.5)
		chevron.Position = UDim2.new(1, -10, 0.5, 0)
		chevron.Size = UDim2.fromOffset(18, 18)
		chevron.BackgroundTransparency = 1
		chevron.FontFace = makeFont(Enum.FontWeight.Bold)
		chevron.Text = "▾"
		chevron.TextSize = 14
		chevron.TextColor3 = CurrentTheme.TextMuted
		chevron.Parent = selBox

		-- Expandable option list drawer
		local listDrawer = Instance.new("Frame")
		listDrawer.LayoutOrder = 2
		listDrawer.Size = UDim2.new(1, 0, 0, 0)
		listDrawer.BackgroundTransparency = 1
		listDrawer.Visible = false
		listDrawer.ClipsDescendants = true
		listDrawer.Parent = wrapper

		local listScroll = Instance.new("ScrollingFrame")
		listScroll.Position = UDim2.fromOffset(12, 0)
		listScroll.Size = UDim2.new(1, -24, 1, -10)
		listScroll.BackgroundColor3 = CurrentTheme.InputBg
		listScroll.BorderSizePixel = 0
		listScroll.ScrollBarThickness = 3
		listScroll.ScrollBarImageColor3 = CurrentTheme.Accent
		listScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
		listScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		listScroll.Parent = listDrawer
		addCorner(listScroll, 8)
		addStroke(listScroll, CurrentTheme.Border, 1, 0)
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
				local itemH = 30
				local totalH = math.min(#values * (itemH + 4) + 22, 210)
				listDrawer.Visible = true
				tween(listDrawer, 0.18, { Size = UDim2.new(1, 0, 0, totalH) })
				tween(selStroke, 0.15, { Color = CurrentTheme.Accent })
				tween(wrapStroke, 0.15, { Color = CurrentTheme.BorderStrong, Transparency = 0 })
				chevron.Text = "▴"
				chevron.TextColor3 = CurrentTheme.Accent
			else
				tween(listDrawer, 0.15, { Size = UDim2.new(1, 0, 0, 0) })
				tween(selStroke, 0.15, { Color = CurrentTheme.Border })
				tween(wrapStroke, 0.15, { Color = CurrentTheme.Border, Transparency = 0.25 })
				chevron.Text = "▾"
				chevron.TextColor3 = CurrentTheme.TextMuted
				task.delay(0.16, function()
					if not isOpen and listDrawer then
						listDrawer.Visible = false
					end
				end)
			end
		end

		local function refreshOptionHighlights()
			for _, item in ipairs(optionBtns) do
				local active = (item.val == selected)
				item.btn.BackgroundColor3 = if active then CurrentTheme.AccentTint else CurrentTheme.InputBg
				item.btn.BackgroundTransparency = if active then 0 else 0.5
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
				ob.Size = UDim2.new(1, 0, 0, 30)
				ob.BackgroundColor3 = CurrentTheme.InputBg
				ob.BackgroundTransparency = 0.5
				ob.BorderSizePixel = 0
				ob.Text = ""
				ob.AutoButtonColor = false
				ob.Parent = listScroll
				addCorner(ob, 6)

				local ol = Instance.new("TextLabel")
				ol.Position = UDim2.fromOffset(10, 0)
				ol.Size = UDim2.new(1, -34, 1, 0)
				ol.BackgroundTransparency = 1
				ol.FontFace = makeFont(Enum.FontWeight.Medium)
				ol.Text = strVal
				ol.TextSize = 13
				ol.TextColor3 = CurrentTheme.TextSecondary
				ol.TextXAlignment = Enum.TextXAlignment.Left
				ol.TextTruncate = Enum.TextTruncate.AtEnd
				ol.Parent = ob

				local ck = Instance.new("TextLabel")
				ck.AnchorPoint = Vector2.new(1, 0.5)
				ck.Position = UDim2.new(1, -10, 0.5, 0)
				ck.Size = UDim2.fromOffset(16, 16)
				ck.BackgroundTransparency = 1
				ck.FontFace = makeFont(Enum.FontWeight.Bold)
				ck.Text = "✓"
				ck.TextSize = 13
				ck.TextColor3 = CurrentTheme.Accent
				ck.Visible = false
				ck.Parent = ob

				ob.MouseEnter:Connect(function()
					if strVal ~= selected then
						tween(ob, 0.1, { BackgroundColor3 = CurrentTheme.ElementHover, BackgroundTransparency = 0.1 })
					end
				end)
				ob.MouseLeave:Connect(function()
					if strVal ~= selected then
						tween(ob, 0.1, { BackgroundColor3 = CurrentTheme.InputBg, BackgroundTransparency = 0.5 })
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
	-- 6. TEXT / NUMERIC INPUT ROW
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
		row.BackgroundTransparency = 0.25
		row.BorderSizePixel = 0
		row.Parent = parentFrame
		addCorner(row, 10)
		addStroke(row, CurrentTheme.Border, 1, 0.25)

		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, 0, 0, 0)
		inner.AutomaticSize = Enum.AutomaticSize.Y
		inner.BackgroundTransparency = 1
		inner.Parent = row
		addPadding(inner, 10, 12, 10, 12)

		local layout = Instance.new("UIListLayout")
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 6)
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
		titleLbl.TextSize = 14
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
			descLbl.TextSize = 12
			descLbl.TextColor3 = CurrentTheme.TextSecondary
			descLbl.TextXAlignment = Enum.TextXAlignment.Left
			descLbl.TextWrapped = true
			descLbl.LineHeight = 1.2
			descLbl.Parent = textCol
		end

		local boxWrap = Instance.new("Frame")
		boxWrap.LayoutOrder = 2
		boxWrap.Size = UDim2.new(1, 0, 0, 34)
		boxWrap.BackgroundColor3 = CurrentTheme.InputBg
		boxWrap.BorderSizePixel = 0
		boxWrap.Parent = inner
		addCorner(boxWrap, 8)
		local boxStroke = addStroke(boxWrap, CurrentTheme.Border, 1, 0)

		local textBox = Instance.new("TextBox")
		textBox.Position = UDim2.fromOffset(12, 0)
		textBox.Size = UDim2.new(1, -24, 1, 0)
		textBox.BackgroundTransparency = 1
		textBox.FontFace = makeFont(Enum.FontWeight.Medium)
		textBox.Text = currentText
		textBox.PlaceholderText = tostring(opts.Placeholder or "")
		textBox.PlaceholderColor3 = CurrentTheme.TextMuted
		textBox.TextColor3 = CurrentTheme.Text
		textBox.TextSize = 13
		textBox.TextXAlignment = Enum.TextXAlignment.Left
		textBox.ClearTextOnFocus = false
		textBox.Parent = boxWrap

		textBox.Focused:Connect(function()
			tween(boxStroke, 0.14, { Color = CurrentTheme.Accent })
		end)
		textBox.FocusLost:Connect(function()
			tween(boxStroke, 0.14, { Color = CurrentTheme.Border })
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
	-- 7. TACTILE BUTTON (SINGLE OR AUTO-EQUAL-WIDTH IN GROUP)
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
			hoverBg = CurrentTheme.Accent
			strokeCol = CurrentTheme.Accent
			iconCol = Color3.fromRGB(255, 255, 255)
		elseif variant == "danger" then
			baseBg = Color3.fromHex("#361C22")
			hoverBg = Color3.fromHex("#4D232C")
			strokeCol = CurrentTheme.Danger
			textCol = Color3.fromHex("#FCA5A5")
			iconCol = CurrentTheme.Danger
		end

		local btn = Instance.new("TextButton")
		btn.Name = "ActionButton"
		btn.LayoutOrder = getOrder()
		btn.BackgroundColor3 = baseBg
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		if isRowChild then
			btn.Size = UDim2.new(1, 0, 0, 40)
		else
			btn.Size = UDim2.new(1, 0, 0, 0)
			btn.AutomaticSize = Enum.AutomaticSize.Y
		end
		btn.Parent = parentFrame
		addCorner(btn, 9)
		local btnStroke = addStroke(btn, strokeCol, 1, if variant == "default" then 0.15 else 0.3)

		local inner = Instance.new("Frame")
		inner.Size = if isRowChild then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0, 0)
		if not isRowChild then
			inner.AutomaticSize = Enum.AutomaticSize.Y
		end
		inner.BackgroundTransparency = 1
		inner.Parent = btn
		addPadding(inner, if isRowChild then 0 else 10, 12, if isRowChild then 0 else 10, 12)

		if isRowChild then
			local hLayout = Instance.new("UIListLayout")
			hLayout.FillDirection = Enum.FillDirection.Horizontal
			hLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			hLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			hLayout.Padding = UDim.new(0, 7)
			hLayout.Parent = inner

			if opts.Icon then
				local ic = Instance.new("TextLabel")
				ic.Size = UDim2.fromOffset(16, 16)
				ic.BackgroundTransparency = 1
				ic.FontFace = makeFont(Enum.FontWeight.Bold)
				ic.Text = resolveGlyph(opts.Icon, "•")
				ic.TextSize = 13
				ic.TextColor3 = iconCol
				ic.Parent = inner
			end

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(0, 0, 1, 0)
			lbl.AutomaticSize = Enum.AutomaticSize.X
			lbl.BackgroundTransparency = 1
			lbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
			lbl.Text = tostring(opts.Title or "Button")
			lbl.TextSize = 13
			lbl.TextColor3 = textCol
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Parent = inner
		else
			local leftOff = 0
			if opts.Icon then
				leftOff = 32
				local iconBox = Instance.new("Frame")
				iconBox.Size = UDim2.fromOffset(24, 24)
				iconBox.AnchorPoint = Vector2.new(0, 0.5)
				iconBox.Position = UDim2.new(0, 0, 0.5, 0)
				iconBox.BackgroundColor3 = CurrentTheme.AccentTint
				iconBox.BorderSizePixel = 0
				iconBox.Parent = inner
				addCorner(iconBox, 6)

				local ic = Instance.new("TextLabel")
				ic.Size = UDim2.fromScale(1, 1)
				ic.BackgroundTransparency = 1
				ic.FontFace = makeFont(Enum.FontWeight.Bold)
				ic.Text = resolveGlyph(opts.Icon, "▶")
				ic.TextSize = 12
				ic.TextColor3 = iconCol
				ic.Parent = iconBox
			end

			local textColFrame = Instance.new("Frame")
			textColFrame.Position = UDim2.fromOffset(leftOff, 0)
			textColFrame.Size = UDim2.new(1, -(leftOff + 18), 0, 0)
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
			titleLbl.TextSize = 14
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
				descLbl.TextSize = 12
				descLbl.TextColor3 = CurrentTheme.TextSecondary
				descLbl.TextXAlignment = Enum.TextXAlignment.Left
				descLbl.TextWrapped = true
				descLbl.LineHeight = 1.2
				descLbl.Parent = textColFrame
			end

			local arrow = Instance.new("TextLabel")
			arrow.AnchorPoint = Vector2.new(1, 0.5)
			arrow.Position = UDim2.new(1, 0, 0.5, 0)
			arrow.Size = UDim2.fromOffset(14, 14)
			arrow.BackgroundTransparency = 1
			arrow.FontFace = makeFont(Enum.FontWeight.Bold)
			arrow.Text = "▸"
			arrow.TextSize = 13
			arrow.TextColor3 = CurrentTheme.TextMuted
			arrow.Parent = inner
		end

		btn.MouseEnter:Connect(function()
			tween(btn, 0.12, { BackgroundColor3 = hoverBg })
			tween(btnStroke, 0.12, { Color = CurrentTheme.Accent, Transparency = 0.25 })
		end)
		btn.MouseLeave:Connect(function()
			tween(btn, 0.12, { BackgroundColor3 = baseBg })
			tween(btnStroke, 0.12, { Color = strokeCol, Transparency = if variant == "default" then 0.15 else 0.3 })
		end)
		btn.MouseButton1Down:Connect(function()
			tween(btn, 0.06, { BackgroundColor3 = CurrentTheme.AccentDeep })
		end)
		btn.MouseButton1Up:Connect(function()
			tween(btn, 0.12, { BackgroundColor3 = hoverBg })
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
	-- 8. HORIZONTAL EQUAL-WIDTH BUTTON ROW (:Group / :Row)
	-- -----------------------------------------------------------------
	function containerObj:Group()
		local rowFrame = Instance.new("Frame")
		rowFrame.Name = "ButtonRow"
		rowFrame.LayoutOrder = getOrder()
		rowFrame.Size = UDim2.new(1, 0, 0, 40)
		rowFrame.BackgroundTransparency = 1
		rowFrame.Parent = parentFrame

		local gap = 8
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
			if n == 0 then
				return
			end
			for i, b in ipairs(btns) do
				b.Size = UDim2.new(1 / n, -gap * (n - 1) / n, 0, 40)
				b.Position = UDim2.new((i - 1) / n, (i - 1) * gap / n, 0, 0)
			end
		end

		attachContainerMethods(rowObj, rowFrame, windowRef)
		return rowObj
	end
	containerObj.Row = containerObj.Group

	-- -----------------------------------------------------------------
	-- 9. COLLAPSIBLE BENTO SECTION CARD (ON TAB)
	-- -----------------------------------------------------------------
	function containerObj:Section(opts)
		opts = opts or {}
		local isOpen = if opts.Opened == nil then true else (opts.Opened == true)

		local card = Instance.new("Frame")
		card.Name = "SectionCard"
		card.LayoutOrder = getOrder()
		card.Size = UDim2.new(1, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundColor3 = CurrentTheme.CardBg
		card.BorderSizePixel = 0
		card.Parent = parentFrame
		addCorner(card, 12)
		addStroke(card, CurrentTheme.Border, 1, 0)

		local cardLayout = Instance.new("UIListLayout")
		cardLayout.SortOrder = Enum.SortOrder.LayoutOrder
		cardLayout.Padding = UDim.new(0, 0)
		cardLayout.Parent = card

		local headBtn = Instance.new("TextButton")
		headBtn.LayoutOrder = 1
		headBtn.Size = UDim2.new(1, 0, 0, 42)
		headBtn.BackgroundTransparency = 1
		headBtn.Text = ""
		headBtn.AutoButtonColor = false
		headBtn.Parent = card

		local headInner = Instance.new("Frame")
		headInner.Size = UDim2.fromScale(1, 1)
		headInner.BackgroundTransparency = 1
		headInner.Parent = headBtn
		addPadding(headInner, 0, 14, 0, 14)

		local iconOff = 0
		if opts.Icon then
			iconOff = 26
			local ic = Instance.new("TextLabel")
			ic.AnchorPoint = Vector2.new(0, 0.5)
			ic.Position = UDim2.new(0, 0, 0.5, 0)
			ic.Size = UDim2.fromOffset(18, 18)
			ic.BackgroundTransparency = 1
			ic.FontFace = makeFont(Enum.FontWeight.Bold)
			ic.Text = resolveGlyph(opts.Icon, "◈")
			ic.TextSize = 13
			ic.TextColor3 = CurrentTheme.Accent
			ic.Parent = headInner
		end

		local secTitle = Instance.new("TextLabel")
		secTitle.Position = UDim2.fromOffset(iconOff, 0)
		secTitle.Size = UDim2.new(1, -(iconOff + 24), 1, 0)
		secTitle.BackgroundTransparency = 1
		secTitle.FontFace = makeFont(Enum.FontWeight.SemiBold)
		secTitle.Text = tostring(opts.Title or "Section")
		secTitle.TextSize = 15
		secTitle.TextColor3 = CurrentTheme.Text
		secTitle.TextXAlignment = Enum.TextXAlignment.Left
		secTitle.TextTruncate = Enum.TextTruncate.AtEnd
		secTitle.Parent = headInner

		local chevron = Instance.new("TextLabel")
		chevron.AnchorPoint = Vector2.new(1, 0.5)
		chevron.Position = UDim2.new(1, 0, 0.5, 0)
		chevron.Size = UDim2.fromOffset(18, 18)
		chevron.BackgroundTransparency = 1
		chevron.FontFace = makeFont(Enum.FontWeight.Bold)
		chevron.Text = if isOpen then "▾" else "▸"
		chevron.TextSize = 14
		chevron.TextColor3 = CurrentTheme.TextMuted
		chevron.Parent = headInner

		local divider = Instance.new("Frame")
		divider.LayoutOrder = 2
		divider.Size = UDim2.new(1, -24, 0, 1)
		divider.BackgroundColor3 = CurrentTheme.Border
		divider.BorderSizePixel = 0
		divider.Visible = isOpen
		divider.Parent = card

		local contentWrap = Instance.new("Frame")
		contentWrap.LayoutOrder = 3
		contentWrap.Size = UDim2.new(1, 0, 0, 0)
		contentWrap.AutomaticSize = Enum.AutomaticSize.Y
		contentWrap.BackgroundTransparency = 1
		contentWrap.Visible = isOpen
		contentWrap.Parent = card
		addPadding(contentWrap, 10, 12, 12, 12)

		local contentLayout = Instance.new("UIListLayout")
		contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
		contentLayout.Padding = UDim.new(0, 8)
		contentLayout.Parent = contentWrap

		headBtn.MouseButton1Click:Connect(function()
			isOpen = not isOpen
			contentWrap.Visible = isOpen
			divider.Visible = isOpen
			chevron.Text = if isOpen then "▾" else "▸"
		end)

		local secObj = {}
		function secObj:Open()
			isOpen = true
			contentWrap.Visible = true
			divider.Visible = true
			chevron.Text = "▾"
		end
		function secObj:Close()
			isOpen = false
			contentWrap.Visible = false
			divider.Visible = false
			chevron.Text = "▸"
		end

		attachContainerMethods(secObj, contentWrap, windowRef)
		return secObj
	end
end

-- =====================================================================
-- CREATE MAIN WINDOW (MODERN BENTO DASHBOARD)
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
	local sidebarWidth = tonumber(opts.SideBarWidth) or 196
	local reqSize = opts.Size or UDim2.fromOffset(820, 620)
	local minSize = opts.MinSize or Vector2.new(620, 440)
	local maxSize = opts.MaxSize or Vector2.new(1180, 860)

	-- Viewport-aware responsive clamp (works cleanly on mobile/small screens too)
	local cam = workspace.CurrentCamera
	local vp = if cam then cam.ViewportSize else Vector2.new(1280, 720)
	local initW = math.clamp(reqSize.X.Offset, math.min(minSize.X, vp.X - 24), math.max(360, vp.X - 28))
	local initH = math.clamp(reqSize.Y.Offset, math.min(minSize.Y, vp.Y - 24), math.max(300, vp.Y - 28))
	if vp.X < 720 then
		sidebarWidth = math.min(sidebarWidth, 148)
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

	-- Main Bento Window Shell
	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "MainWindow"
	mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	mainFrame.Position = UDim2.fromScale(0.5, 0.5)
	mainFrame.Size = UDim2.fromOffset(initW, initH)
	mainFrame.BackgroundColor3 = CurrentTheme.WindowBg
	mainFrame.BorderSizePixel = 0
	mainFrame.ClipsDescendants = true
	mainFrame.Parent = screenGui
	addCorner(mainFrame, 14)
	addStroke(mainFrame, CurrentTheme.BorderStrong, 1.2, 0.1)

	local winScale = Instance.new("UIScale")
	winScale.Scale = 0.94
	winScale.Parent = mainFrame
	tween(winScale, 0.24, { Scale = 1 })

	-- Top Header Bar (54px)
	local topbarHeight = 54
	local topbar = Instance.new("Frame")
	topbar.Name = "Topbar"
	topbar.Size = UDim2.new(1, 0, 0, topbarHeight)
	topbar.BackgroundColor3 = CurrentTheme.TopbarBg
	topbar.BorderSizePixel = 0
	topbar.Parent = mainFrame

	local topDivider = Instance.new("Frame")
	topDivider.AnchorPoint = Vector2.new(0, 1)
	topDivider.Position = UDim2.new(0, 0, 1, 0)
	topDivider.Size = UDim2.new(1, 0, 0, 1)
	topDivider.BackgroundColor3 = CurrentTheme.Border
	topDivider.BorderSizePixel = 0
	topDivider.Parent = topbar

	-- Brand Logo + Title on Top-Left
	local brandBox = Instance.new("Frame")
	brandBox.Position = UDim2.fromOffset(14, 0)
	brandBox.Size = UDim2.new(0, 240, 1, 0)
	brandBox.BackgroundTransparency = 1
	brandBox.Parent = topbar

	local logoHolder = Instance.new("Frame")
	logoHolder.AnchorPoint = Vector2.new(0, 0.5)
	logoHolder.Position = UDim2.new(0, 0, 0.5, 0)
	logoHolder.Size = UDim2.fromOffset(32, 32)
	logoHolder.BackgroundColor3 = CurrentTheme.AccentDeep
	logoHolder.BorderSizePixel = 0
	logoHolder.ClipsDescendants = true
	logoHolder.Parent = brandBox
	addCorner(logoHolder, 9)

	if isImageAsset(logoAsset) then
		logoHolder.BackgroundTransparency = 1
		local img = Instance.new("ImageLabel")
		img.Size = UDim2.fromScale(1, 1)
		img.BackgroundTransparency = 1
		img.Image = logoAsset
		img.ScaleType = Enum.ScaleType.Crop
		img.Parent = logoHolder
		addCorner(img, 9)
		addStroke(logoHolder, CurrentTheme.Accent, 1, 0.4)
	else
		local grad = Instance.new("UIGradient")
		grad.Color = ColorSequence.new(CurrentTheme.Accent, CurrentTheme.AccentDeep)
		grad.Rotation = 135
		grad.Parent = logoHolder

		local mono = Instance.new("TextLabel")
		mono.Size = UDim2.fromScale(1, 1)
		mono.BackgroundTransparency = 1
		mono.FontFace = makeFont(Enum.FontWeight.Bold)
		mono.Text = string.sub(titleText, 1, 1)
		mono.TextSize = 16
		mono.TextColor3 = Color3.fromRGB(255, 255, 255)
		mono.Parent = logoHolder
	end

	local titleLbl = Instance.new("TextLabel")
	titleLbl.Position = UDim2.fromOffset(42, if subtitleText ~= "" then 9 else 16)
	titleLbl.Size = UDim2.fromOffset(195, 19)
	titleLbl.BackgroundTransparency = 1
	titleLbl.FontFace = makeFont(Enum.FontWeight.Bold)
	titleLbl.Text = titleText
	titleLbl.TextSize = 15
	titleLbl.TextColor3 = CurrentTheme.Text
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.Parent = brandBox

	if subtitleText ~= "" then
		local subLbl = Instance.new("TextLabel")
		subLbl.Position = UDim2.fromOffset(42, 28)
		subLbl.Size = UDim2.fromOffset(210, 15)
		subLbl.BackgroundTransparency = 1
		subLbl.FontFace = makeFont(Enum.FontWeight.Medium)
		subLbl.Text = subtitleText
		subLbl.TextSize = 11
		subLbl.TextColor3 = CurrentTheme.TextMuted
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.Parent = brandBox
	end

	-- Right Side of Topbar: Live Status Pills + Minimize/Close Controls
	local controlsBox = Instance.new("Frame")
	controlsBox.AnchorPoint = Vector2.new(1, 0.5)
	controlsBox.Position = UDim2.new(1, -12, 0.5, 0)
	controlsBox.Size = UDim2.fromOffset(64, 28)
	controlsBox.BackgroundTransparency = 1
	controlsBox.Parent = topbar

	local minBtn = Instance.new("TextButton")
	minBtn.Size = UDim2.fromOffset(28, 28)
	minBtn.Position = UDim2.fromOffset(0, 0)
	minBtn.BackgroundColor3 = CurrentTheme.ElementBg
	minBtn.BorderSizePixel = 0
	minBtn.FontFace = makeFont(Enum.FontWeight.Bold)
	minBtn.Text = "—"
	minBtn.TextSize = 13
	minBtn.TextColor3 = CurrentTheme.TextSecondary
	minBtn.AutoButtonColor = false
	minBtn.Parent = controlsBox
	addCorner(minBtn, 7)

	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.fromOffset(28, 28)
	closeBtn.Position = UDim2.fromOffset(34, 0)
	closeBtn.BackgroundColor3 = CurrentTheme.ElementBg
	closeBtn.BorderSizePixel = 0
	closeBtn.FontFace = makeFont(Enum.FontWeight.Bold)
	closeBtn.Text = "✕"
	closeBtn.TextSize = 12
	closeBtn.TextColor3 = CurrentTheme.TextSecondary
	closeBtn.AutoButtonColor = false
	closeBtn.Parent = controlsBox
	addCorner(closeBtn, 7)

	minBtn.MouseEnter:Connect(function()
		tween(minBtn, 0.12, { BackgroundColor3 = CurrentTheme.ElementHover, TextColor3 = CurrentTheme.Text })
	end)
	minBtn.MouseLeave:Connect(function()
		tween(minBtn, 0.12, { BackgroundColor3 = CurrentTheme.ElementBg, TextColor3 = CurrentTheme.TextSecondary })
	end)
	closeBtn.MouseEnter:Connect(function()
		tween(closeBtn, 0.12, { BackgroundColor3 = CurrentTheme.Danger, TextColor3 = Color3.fromRGB(255, 255, 255) })
	end)
	closeBtn.MouseLeave:Connect(function()
		tween(closeBtn, 0.12, { BackgroundColor3 = CurrentTheme.ElementBg, TextColor3 = CurrentTheme.TextSecondary })
	end)

	local tagTray = Instance.new("Frame")
	tagTray.AnchorPoint = Vector2.new(1, 0.5)
	tagTray.Position = UDim2.new(1, -86, 0.5, 0)
	tagTray.Size = UDim2.new(1, -340, 0, 26)
	tagTray.BackgroundTransparency = 1
	tagTray.ClipsDescendants = true
	tagTray.Parent = topbar

	local tagLayout = Instance.new("UIListLayout")
	tagLayout.FillDirection = Enum.FillDirection.Horizontal
	tagLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	tagLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	tagLayout.Padding = UDim.new(0, 6)
	tagLayout.Parent = tagTray

	-- Body Split: Sidebar + Content Viewport
	local bodyFrame = Instance.new("Frame")
	bodyFrame.Name = "Body"
	bodyFrame.Position = UDim2.fromOffset(0, topbarHeight)
	bodyFrame.Size = UDim2.new(1, 0, 1, -topbarHeight)
	bodyFrame.BackgroundTransparency = 1
	bodyFrame.Parent = mainFrame

	local sidebar = Instance.new("ScrollingFrame")
	sidebar.Name = "Sidebar"
	sidebar.Size = UDim2.new(0, sidebarWidth, 1, 0)
	sidebar.BackgroundColor3 = CurrentTheme.SidebarBg
	sidebar.BorderSizePixel = 0
	sidebar.ScrollBarThickness = 2
	sidebar.ScrollBarImageColor3 = CurrentTheme.BorderStrong
	sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
	sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sidebar.Parent = bodyFrame
	addPadding(sidebar, 12, 10, 14, 10)

	local sideLayout = Instance.new("UIListLayout")
	sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
	sideLayout.Padding = UDim.new(0, 4)
	sideLayout.Parent = sidebar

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
	contentArea.Parent = bodyFrame

	-- Subtle Resize Grip (Bottom-Right Corner)
	if opts.Resizable ~= false then
		local grip = Instance.new("TextButton")
		grip.Name = "ResizeGrip"
		grip.AnchorPoint = Vector2.new(1, 1)
		grip.Position = UDim2.new(1, -2, 1, -2)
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
				startSize = mainFrame.Size
			end
		end)
		table.insert(windowObj._connections, UserInputService.InputChanged:Connect(function(input)
			if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - startPos
				local nw = math.clamp(startSize.X.Offset + delta.X, minSize.X, maxSize.X)
				local nh = math.clamp(startSize.Y.Offset + delta.Y, minSize.Y, maxSize.Y)
				mainFrame.Size = UDim2.fromOffset(nw, nh)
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
				startPos = mainFrame.Position
			end
		end)
		table.insert(windowObj._connections, UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragStart
				mainFrame.Position = UDim2.new(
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

	-- Floating Draggable Re-open Pill Button
	local openBtnCfg = opts.OpenButton or {}
	local floatingPill = nil
	if openBtnCfg.Enabled ~= false then
		local pill = Instance.new("TextButton")
		pill.Name = "FloatingOpenPill"
		pill.AnchorPoint = Vector2.new(0, 0)
		pill.Position = UDim2.fromOffset(18, 80)
		pill.Size = UDim2.fromOffset(140, 38)
		pill.BackgroundColor3 = CurrentTheme.CardBg
		pill.BorderSizePixel = 0
		pill.Text = ""
		pill.AutoButtonColor = false
		pill.Visible = false
		pill.ZIndex = 30
		pill.Parent = screenGui
		addCorner(pill, 19)
		addStroke(pill, CurrentTheme.Accent, 1.4, 0.25)

		local pLogo = Instance.new("Frame")
		pLogo.AnchorPoint = Vector2.new(0, 0.5)
		pLogo.Position = UDim2.new(0, 7, 0.5, 0)
		pLogo.Size = UDim2.fromOffset(24, 24)
		pLogo.BackgroundColor3 = CurrentTheme.AccentDeep
		pLogo.BorderSizePixel = 0
		pLogo.ClipsDescendants = true
		pLogo.Parent = pill
		addCorner(pLogo, 12)

		local pillLogoAsset = openBtnCfg.Logo or logoAsset
		if isImageAsset(pillLogoAsset) then
			pLogo.BackgroundTransparency = 1
			local pi = Instance.new("ImageLabel")
			pi.Size = UDim2.fromScale(1, 1)
			pi.BackgroundTransparency = 1
			pi.Image = pillLogoAsset
			pi.ScaleType = Enum.ScaleType.Crop
			pi.Parent = pLogo
			addCorner(pi, 12)
		else
			local pm = Instance.new("TextLabel")
			pm.Size = UDim2.fromScale(1, 1)
			pm.BackgroundTransparency = 1
			pm.FontFace = makeFont(Enum.FontWeight.Bold)
			pm.Text = string.sub(titleText, 1, 1)
			pm.TextSize = 13
			pm.TextColor3 = Color3.fromRGB(255, 255, 255)
			pm.Parent = pLogo
		end

		local pTitle = Instance.new("TextLabel")
		pTitle.Position = UDim2.fromOffset(38, 0)
		pTitle.Size = UDim2.new(1, -46, 1, 0)
		pTitle.BackgroundTransparency = 1
		pTitle.FontFace = makeFont(Enum.FontWeight.SemiBold)
		pTitle.Text = tostring(openBtnCfg.Title or titleText)
		pTitle.TextSize = 13
		pTitle.TextColor3 = CurrentTheme.Text
		pTitle.TextXAlignment = Enum.TextXAlignment.Left
		pTitle.TextTruncate = Enum.TextTruncate.AtEnd
		pTitle.Parent = pill

		-- Draggable vs Click detection
		local pDrag = false
		local pMoved = false
		local pStart, pInitPos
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
				if d.Magnitude > 5 then
					pMoved = true
				end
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

	-- Window Open / Close / Toggle / Destroy
	function windowObj:Open()
		if self._destroyed then return end
		self._visible = true
		mainFrame.Visible = true
		if floatingPill then
			floatingPill.Visible = false
		end
		winScale.Scale = 0.95
		tween(winScale, 0.2, { Scale = 1 })
	end

	function windowObj:Close()
		if self._destroyed then return end
		self._visible = false
		tween(winScale, 0.14, { Scale = 0.94 })
		task.delay(0.14, function()
			if not self._visible and mainFrame then
				mainFrame.Visible = false
				if floatingPill then
					floatingPill.Visible = true
				end
			end
		end)
	end

	function windowObj:Toggle()
		if self._visible then
			self:Close()
		else
			self:Open()
		end
	end

	function windowObj:Destroy()
		if self._destroyed then return end
		self._destroyed = true
		for _, conn in ipairs(self._connections) do
			pcall(function()
				conn:Disconnect()
			end)
		end
		table.clear(self._connections)
		if screenGui and screenGui.Parent then
			screenGui:Destroy()
		end
	end

	minBtn.MouseButton1Click:Connect(function()
		windowObj:Close()
	end)
	closeBtn.MouseButton1Click:Connect(function()
		windowObj:Close()
	end)

	-- Toggle Keybind (default: RightControl)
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
		pill.Size = UDim2.new(0, 0, 0, 24)
		pill.AutomaticSize = Enum.AutomaticSize.X
		pill.BackgroundColor3 = pillColor
		pill.BorderSizePixel = 0
		pill.Parent = tagTray
		addCorner(pill, 12)
		addPadding(pill, 0, 10, 0, 10)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(0, 0, 1, 0)
		lbl.AutomaticSize = Enum.AutomaticSize.X
		lbl.BackgroundTransparency = 1
		lbl.FontFace = makeFont(Enum.FontWeight.SemiBold)
		lbl.Text = tostring(tagOpts.Title or "")
		lbl.TextSize = 11
		lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
		lbl.Parent = pill

		local handle = {}
		function handle:SetTitle(t)
			lbl.Text = tostring(t or "")
		end
		function handle:SetColor(c)
			if typeof(c) == "Color3" then
				tween(pill, 0.18, { BackgroundColor3 = c })
			end
		end
		return handle
	end

	-- -----------------------------------------------------------------
	-- SIDEBAR TAB CREATION (TOP-LEVEL OR GROUPED)
	-- -----------------------------------------------------------------
	local sideOrder = 0
	local function createTabInside(tabOpts, navParent)
		tabOpts = tabOpts or {}
		sideOrder += 1

		-- Sidebar Navigation Button
		local navBtn = Instance.new("TextButton")
		navBtn.Name = "TabBtn_" .. tostring(tabOpts.Title or sideOrder)
		navBtn.LayoutOrder = sideOrder
		navBtn.Size = UDim2.new(1, 0, 0, 34)
		navBtn.BackgroundColor3 = CurrentTheme.AccentTint
		navBtn.BackgroundTransparency = 1
		navBtn.BorderSizePixel = 0
		navBtn.Text = ""
		navBtn.AutoButtonColor = false
		navBtn.Parent = navParent
		addCorner(navBtn, 8)

		local activeBar = Instance.new("Frame")
		activeBar.AnchorPoint = Vector2.new(0, 0.5)
		activeBar.Position = UDim2.new(0, 0, 0.5, 0)
		activeBar.Size = UDim2.fromOffset(3, 18)
		activeBar.BackgroundColor3 = CurrentTheme.Accent
		activeBar.BorderSizePixel = 0
		activeBar.Visible = false
		activeBar.Parent = navBtn
		addCorner(activeBar, 2)

		local navIcon = Instance.new("TextLabel")
		navIcon.AnchorPoint = Vector2.new(0, 0.5)
		navIcon.Position = UDim2.new(0, 11, 0.5, 0)
		navIcon.Size = UDim2.fromOffset(18, 18)
		navIcon.BackgroundTransparency = 1
		navIcon.FontFace = makeFont(Enum.FontWeight.Bold)
		navIcon.Text = resolveGlyph(tabOpts.Icon, "◈")
		navIcon.TextSize = 13
		navIcon.TextColor3 = CurrentTheme.TextMuted
		navIcon.Parent = navBtn

		local navLabel = Instance.new("TextLabel")
		navLabel.Position = UDim2.fromOffset(34, 0)
		navLabel.Size = UDim2.new(1, -40, 1, 0)
		navLabel.BackgroundTransparency = 1
		navLabel.FontFace = makeFont(Enum.FontWeight.SemiBold)
		navLabel.Text = tostring(tabOpts.Title or "Tab")
		navLabel.TextSize = 14
		navLabel.TextColor3 = CurrentTheme.TextSecondary
		navLabel.TextXAlignment = Enum.TextXAlignment.Left
		navLabel.TextTruncate = Enum.TextTruncate.AtEnd
		navLabel.Parent = navBtn

		-- Tab Scrollable Content Page
		local page = Instance.new("ScrollingFrame")
		page.Name = "Page_" .. tostring(tabOpts.Title or sideOrder)
		page.Size = UDim2.fromScale(1, 1)
		page.BackgroundTransparency = 1
		page.BorderSizePixel = 0
		page.ScrollBarThickness = 4
		page.ScrollBarImageColor3 = CurrentTheme.BorderStrong
		page.CanvasSize = UDim2.new(0, 0, 0, 0)
		page.AutomaticCanvasSize = Enum.AutomaticSize.Y
		page.Visible = false
		page.Parent = contentArea
		addPadding(page, 14, 16, 18, 16)

		local pageLayout = Instance.new("UIListLayout")
		pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
		pageLayout.Padding = UDim.new(0, 12)
		pageLayout.Parent = page

		local tabObj = {
			_navBtn = navBtn,
			_activeBar = activeBar,
			_navIcon = navIcon,
			_navLabel = navLabel,
			_page = page,
			Title = tostring(tabOpts.Title or "Tab"),
		}

		function tabObj:Select()
			if windowObj._activeTab == self then
				return
			end
			if windowObj._activeTab then
				local prev = windowObj._activeTab
				prev._page.Visible = false
				prev._activeBar.Visible = false
				tween(prev._navBtn, 0.14, { BackgroundTransparency = 1 })
				tween(prev._navIcon, 0.14, { TextColor3 = CurrentTheme.TextMuted })
				tween(prev._navLabel, 0.14, { TextColor3 = CurrentTheme.TextSecondary })
			end
			windowObj._activeTab = self
			self._page.Visible = true
			self._activeBar.Visible = true
			tween(self._navBtn, 0.14, { BackgroundTransparency = 0.05 })
			tween(self._navIcon, 0.14, { TextColor3 = CurrentTheme.Accent })
			tween(self._navLabel, 0.14, { TextColor3 = CurrentTheme.Text })
		end

		navBtn.MouseEnter:Connect(function()
			if windowObj._activeTab ~= tabObj then
				tween(navBtn, 0.12, { BackgroundTransparency = 0.65 })
				tween(navLabel, 0.12, { TextColor3 = CurrentTheme.Text })
			end
		end)
		navBtn.MouseLeave:Connect(function()
			if windowObj._activeTab ~= tabObj then
				tween(navBtn, 0.12, { BackgroundTransparency = 1 })
				tween(navLabel, 0.12, { TextColor3 = CurrentTheme.TextSecondary })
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
		return createTabInside(tabOpts, sidebar)
	end

	-- Sidebar Category Group (e.g. ฟาร์มเรือ & ปลา, สวนผัก, ระบบ)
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
		grpFrame.Parent = sidebar
		addPadding(grpFrame, 10, 0, 2, 0)

		local grpLayout = Instance.new("UIListLayout")
		grpLayout.SortOrder = Enum.SortOrder.LayoutOrder
		grpLayout.Padding = UDim.new(0, 3)
		grpLayout.Parent = grpFrame

		local header = Instance.new("Frame")
		header.LayoutOrder = 0
		header.Size = UDim2.new(1, 0, 0, 20)
		header.BackgroundTransparency = 1
		header.Parent = grpFrame

		local headerLbl = Instance.new("TextLabel")
		headerLbl.Position = UDim2.fromOffset(8, 0)
		headerLbl.Size = UDim2.new(1, -12, 1, 0)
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
		function grpObj:Open()
			itemsHolder.Visible = true
		end
		function grpObj:Close()
			itemsHolder.Visible = false
		end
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
