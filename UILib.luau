--[[
    UILib v4.0 — by Claude (Anthropic)
    Luau UI Library para Roblox
    
    Uso:
        local UILib = loadstring(game:HttpGet("URL"))()
        local win = UILib:CreateWindow({ Title = "Meu Script", Width = 860, Height = 580 })
        win:AddTab({ Id = "home", Label = "Home", Icon = "home" })
        local homePanel = win:GetPanel("home")
        homePanel:AddToggle({ Id = "noclip", Label = "NoClip", Value = false })
        homePanel:AddSlider({ Id = "speed", Label = "Velocidade", Min = 16, Max = 200, Value = 16 })
]]

local UILib = {}
UILib.__index = UILib

-- ═══════════════════════════════════════════════════════════
-- SERVIÇOS
-- ═══════════════════════════════════════════════════════════
local Players        = game:GetService("Players")
local TweenService   = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService     = game:GetService("RunService")
local HttpService    = game:GetService("HttpService")
local LocalPlayer    = Players.LocalPlayer
local PlayerGui      = LocalPlayer:WaitForChild("PlayerGui")

-- ═══════════════════════════════════════════════════════════
-- CONSTANTES DE TEMA
-- ═══════════════════════════════════════════════════════════
local THEMES = {
    Default = {
        Accent       = Color3.fromRGB(212,130,90),
        AccentDark   = Color3.fromRGB(201,114,64),
        AccentLight  = Color3.fromRGB(224,144,112),
        Background   = Color3.fromRGB(26,23,20),
        Background2  = Color3.fromRGB(20,18,16),
        Surface      = Color3.fromRGB(38,34,30),
        SurfaceHover = Color3.fromRGB(46,42,36),
        Border       = Color3.fromRGB(52,48,44),
        BorderMed    = Color3.fromRGB(68,62,56),
        TextHigh     = Color3.fromRGB(245,240,232),
        TextMed      = Color3.fromRGB(200,191,176),
        TextLow      = Color3.fromRGB(122,117,112),
        TextMuted    = Color3.fromRGB(74,69,64),
        Success      = Color3.fromRGB(90,143,110),
        Warning      = Color3.fromRGB(201,148,58),
        Error        = Color3.fromRGB(196,96,96),
        Info         = Color3.fromRGB(90,126,168),
        Sidebar      = Color3.fromRGB(18,16,14),
        TitleBar     = Color3.fromRGB(16,14,12),
        StatusBar    = Color3.fromRGB(14,12,10),
    },
    Light = {
        Accent       = Color3.fromRGB(201,114,64),
        AccentDark   = Color3.fromRGB(184,96,48),
        AccentLight  = Color3.fromRGB(217,128,80),
        Background   = Color3.fromRGB(245,240,232),
        Background2  = Color3.fromRGB(237,228,212),
        Surface      = Color3.fromRGB(230,222,208),
        SurfaceHover = Color3.fromRGB(220,212,198),
        Border       = Color3.fromRGB(200,192,180),
        BorderMed    = Color3.fromRGB(180,170,158),
        TextHigh     = Color3.fromRGB(26,21,16),
        TextMed      = Color3.fromRGB(74,64,56),
        TextLow      = Color3.fromRGB(138,128,120),
        TextMuted    = Color3.fromRGB(176,168,152),
        Success      = Color3.fromRGB(58,112,80),
        Warning      = Color3.fromRGB(154,112,32),
        Error        = Color3.fromRGB(160,64,64),
        Info         = Color3.fromRGB(58,96,136),
        Sidebar      = Color3.fromRGB(237,228,212),
        TitleBar     = Color3.fromRGB(229,220,204),
        StatusBar    = Color3.fromRGB(224,215,200),
    },
    Neon = {
        Accent       = Color3.fromRGB(0,245,160),
        AccentDark   = Color3.fromRGB(0,200,128),
        AccentLight  = Color3.fromRGB(48,255,184),
        Background   = Color3.fromRGB(6,10,18),
        Background2  = Color3.fromRGB(4,8,16),
        Surface      = Color3.fromRGB(10,18,30),
        SurfaceHover = Color3.fromRGB(14,24,40),
        Border       = Color3.fromRGB(0,48,32),
        BorderMed    = Color3.fromRGB(0,64,44),
        TextHigh     = Color3.fromRGB(208,255,232),
        TextMed      = Color3.fromRGB(128,192,160),
        TextLow      = Color3.fromRGB(64,128,96),
        TextMuted    = Color3.fromRGB(32,64,48),
        Success      = Color3.fromRGB(0,245,160),
        Warning      = Color3.fromRGB(245,208,0),
        Error        = Color3.fromRGB(245,80,112),
        Info         = Color3.fromRGB(0,168,245),
        Sidebar      = Color3.fromRGB(4,8,16),
        TitleBar     = Color3.fromRGB(2,6,12),
        StatusBar    = Color3.fromRGB(2,4,10),
    },
    Rose = {
        Accent       = Color3.fromRGB(232,112,128),
        AccentDark   = Color3.fromRGB(208,88,104),
        AccentLight  = Color3.fromRGB(240,136,152),
        Background   = Color3.fromRGB(18,10,12),
        Background2  = Color3.fromRGB(14,6,8),
        Surface      = Color3.fromRGB(28,16,18),
        SurfaceHover = Color3.fromRGB(36,20,24),
        Border       = Color3.fromRGB(52,28,32),
        BorderMed    = Color3.fromRGB(68,36,44),
        TextHigh     = Color3.fromRGB(255,232,236),
        TextMed      = Color3.fromRGB(192,144,152),
        TextLow      = Color3.fromRGB(128,96,104),
        TextMuted    = Color3.fromRGB(80,48,56),
        Success      = Color3.fromRGB(128,208,144),
        Warning      = Color3.fromRGB(208,160,96),
        Error        = Color3.fromRGB(232,112,128),
        Info         = Color3.fromRGB(128,144,208),
        Sidebar      = Color3.fromRGB(12,6,8),
        TitleBar     = Color3.fromRGB(10,4,6),
        StatusBar    = Color3.fromRGB(8,2,4),
    },
    Blue = {
        Accent       = Color3.fromRGB(90,144,208),
        AccentDark   = Color3.fromRGB(72,120,184),
        AccentLight  = Color3.fromRGB(112,168,232),
        Background   = Color3.fromRGB(10,14,24),
        Background2  = Color3.fromRGB(8,12,20),
        Surface      = Color3.fromRGB(16,22,36),
        SurfaceHover = Color3.fromRGB(20,28,46),
        Border       = Color3.fromRGB(28,42,64),
        BorderMed    = Color3.fromRGB(38,56,84),
        TextHigh     = Color3.fromRGB(224,236,255),
        TextMed      = Color3.fromRGB(144,168,200),
        TextLow      = Color3.fromRGB(80,104,136),
        TextMuted    = Color3.fromRGB(48,64,88),
        Success      = Color3.fromRGB(80,192,144),
        Warning      = Color3.fromRGB(192,160,64),
        Error        = Color3.fromRGB(192,96,128),
        Info         = Color3.fromRGB(90,144,208),
        Sidebar      = Color3.fromRGB(6,10,18),
        TitleBar     = Color3.fromRGB(4,8,14),
        StatusBar    = Color3.fromRGB(2,6,12),
    },
}

-- ═══════════════════════════════════════════════════════════
-- ESTADO GLOBAL
-- ═══════════════════════════════════════════════════════════
local State = {
    CurrentTheme = "Default",
    Theme        = THEMES.Default,
    Animations   = true,
    Noise        = true,
    Configs      = {},
    SaveDirty    = false,
    Windows      = {},
    ToastQueue   = {},
}

-- ═══════════════════════════════════════════════════════════
-- HELPERS UTILITÁRIOS
-- ═══════════════════════════════════════════════════════════
local function Tween(obj, props, t, style, dir)
    if not State.Animations then
        for k, v in pairs(props) do obj[k] = v end
        return
    end
    local info = TweenInfo.new(t or 0.18, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out)
    TweenService:Create(obj, info, props):Play()
end

local function TweenSpring(obj, props, t)
    Tween(obj, props, t or 0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

local function MakeFrame(parent, opts)
    local f = Instance.new("Frame")
    f.BackgroundColor3    = opts.BG or Color3.new(0,0,0)
    f.BackgroundTransparency = opts.Transparency or 0
    f.BorderSizePixel     = 0
    f.Size                = opts.Size or UDim2.new(1,0,1,0)
    f.Position            = opts.Pos or UDim2.new(0,0,0,0)
    f.ClipsDescendants    = opts.Clip or false
    f.ZIndex              = opts.Z or 1
    if opts.Name then f.Name = opts.Name end
    f.Parent = parent
    return f
end

local function MakeCorner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = parent
    return c
end

local function MakeStroke(parent, color, thickness, trans)
    local s = Instance.new("UIStroke")
    s.Color = color or Color3.new(1,1,1)
    s.Thickness = thickness or 1
    s.Transparency = trans or 0.85
    s.Parent = parent
    return s
end

local function MakeLabel(parent, opts)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.BorderSizePixel = 0
    l.Text              = opts.Text or ""
    l.TextColor3        = opts.Color or State.Theme.TextHigh
    l.TextSize          = opts.Size or 12
    l.Font              = opts.Font or Enum.Font.GothamMedium
    l.TextXAlignment    = opts.AlignX or Enum.TextXAlignment.Left
    l.TextYAlignment    = opts.AlignY or Enum.TextYAlignment.Center
    l.TextWrapped       = opts.Wrap or false
    l.RichText          = opts.Rich or false
    l.Size              = opts.FrameSize or UDim2.new(1,0,0,20)
    l.Position          = opts.Pos or UDim2.new(0,0,0,0)
    l.ZIndex            = opts.Z or 2
    if opts.Name then l.Name = opts.Name end
    l.Parent = parent
    return l
end

local function MakeButton(parent, opts)
    local b = Instance.new("TextButton")
    b.BackgroundColor3    = opts.BG or State.Theme.Surface
    b.BackgroundTransparency = opts.Transparency or 0
    b.BorderSizePixel     = 0
    b.Text                = opts.Text or ""
    b.TextColor3          = opts.Color or State.Theme.TextHigh
    b.TextSize            = opts.TextSize or 12
    b.Font                = opts.Font or Enum.Font.GothamMedium
    b.Size                = opts.Size or UDim2.new(1,0,0,36)
    b.Position            = opts.Pos or UDim2.new(0,0,0,0)
    b.AutoButtonColor     = false
    b.ZIndex              = opts.Z or 2
    b.ClipsDescendants    = true
    if opts.Name then b.Name = opts.Name end
    b.Parent = parent
    return b
end

local function MakePadding(parent, top, right, bottom, left)
    local p = Instance.new("UIPadding")
    p.PaddingTop    = UDim.new(0, top    or 0)
    p.PaddingRight  = UDim.new(0, right  or 0)
    p.PaddingBottom = UDim.new(0, bottom or 0)
    p.PaddingLeft   = UDim.new(0, left   or 0)
    p.Parent = parent
    return p
end

local function MakeList(parent, spacing, dir)
    local l = Instance.new("UIListLayout")
    l.Padding           = UDim.new(0, spacing or 6)
    l.FillDirection     = dir or Enum.FillDirection.Vertical
    l.HorizontalAlignment = Enum.HorizontalAlignment.Center
    l.SortOrder         = Enum.SortOrder.LayoutOrder
    l.Parent = parent
    return l
end

local function MakeScrollFrame(parent, opts)
    local s = Instance.new("ScrollingFrame")
    s.BackgroundTransparency = 1
    s.BorderSizePixel   = 0
    s.Size              = opts.Size or UDim2.new(1,0,1,0)
    s.Position          = opts.Pos or UDim2.new(0,0,0,0)
    s.ScrollBarThickness = opts.ScrollWidth or 3
    s.ScrollBarImageColor3 = State.Theme.BorderMed
    s.CanvasSize        = UDim2.new(0,0,0,0)
    s.AutomaticCanvasSize = Enum.AutomaticSize.Y
    s.ClipsDescendants  = true
    s.ZIndex            = opts.Z or 1
    if opts.Name then s.Name = opts.Name end
    s.Parent = parent
    return s
end

local function AddHover(btn, normalColor, hoverColor, pressColor)
    btn.MouseEnter:Connect(function()
        Tween(btn, { BackgroundColor3 = hoverColor }, 0.12)
    end)
    btn.MouseLeave:Connect(function()
        Tween(btn, { BackgroundColor3 = normalColor }, 0.12)
    end)
    btn.MouseButton1Down:Connect(function()
        Tween(btn, { BackgroundColor3 = pressColor or normalColor }, 0.08)
    end)
    btn.MouseButton1Up:Connect(function()
        Tween(btn, { BackgroundColor3 = hoverColor }, 0.1)
    end)
end

local function MakeSeparator(parent, order)
    local sep = MakeFrame(parent, {
        BG = State.Theme.Border,
        Size = UDim2.new(1,-24,0,1),
        Pos = UDim2.new(0,12,0,0),
    })
    sep.LayoutOrder = order or 0
    return sep
end

-- ═══════════════════════════════════════════════════════════
-- SISTEMA DE TEMAS
-- ═══════════════════════════════════════════════════════════
local ThemeCallbacks = {}

local function ApplyTheme(name)
    local t = THEMES[name]
    if not t then return end
    State.CurrentTheme = name
    State.Theme = t
    for _, cb in ipairs(ThemeCallbacks) do
        pcall(cb, t)
    end
end

local function OnThemeChange(cb)
    table.insert(ThemeCallbacks, cb)
end

-- ═══════════════════════════════════════════════════════════
-- TOAST / NOTIFICAÇÕES
-- ═══════════════════════════════════════════════════════════
local ToastGui  -- será criado na inicialização
local ToastList

local function CreateToastContainer()
    ToastGui = Instance.new("ScreenGui")
    ToastGui.Name = "UILib_Toasts"
    ToastGui.ResetOnSpawn = false
    ToastGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ToastGui.DisplayOrder = 200
    ToastGui.Parent = PlayerGui

    ToastList = Instance.new("Frame")
    ToastList.BackgroundTransparency = 1
    ToastList.Size = UDim2.new(0, 280, 1, 0)
    ToastList.Position = UDim2.new(1, -288, 0, 0)
    ToastList.Parent = ToastGui

    local layout = MakeList(ToastList, 6, Enum.FillDirection.Vertical)
    layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    ToastList.UIPadding = MakePadding(ToastList, 0, 0, 14, 0)
end

local TOAST_COLORS = {
    success = {Color3.fromRGB(90,143,110),  "✓"},
    warning = {Color3.fromRGB(201,148,58),  "⚠"},
    error   = {Color3.fromRGB(196,96,96),   "✕"},
    info    = {Color3.fromRGB(90,126,168),  "ℹ"},
}

local function ShowToast(message, kind, duration)
    if not ToastGui then CreateToastContainer() end
    kind = kind or "info"
    duration = duration or 3

    local colorData = TOAST_COLORS[kind] or TOAST_COLORS.info
    local accentColor = colorData[1]
    local iconChar = colorData[2]

    -- Container
    local toast = MakeFrame(ToastList, {
        BG = State.Theme.Background2,
        Size = UDim2.new(1,0,0,0),
        Clip = true,
        Z = 10,
    })
    toast.AutomaticSize = Enum.AutomaticSize.Y
    MakeCorner(toast, 10)
    MakeStroke(toast, State.Theme.BorderMed, 1, 0.5)

    -- Barra lateral colorida
    local bar = MakeFrame(toast, {
        BG = accentColor,
        Size = UDim2.new(0,3,1,0),
        Pos = UDim2.new(0,0,0,0),
        Z = 11,
    })

    -- Ícone
    local ico = MakeLabel(toast, {
        Text = iconChar,
        Color = accentColor,
        Size = 14,
        Font = Enum.Font.GothamBold,
        FrameSize = UDim2.new(0,20,0,36),
        Pos = UDim2.new(0,12,0,0),
        AlignX = Enum.TextXAlignment.Center,
        Z = 11,
    })

    -- Mensagem
    local msg = MakeLabel(toast, {
        Text = message,
        Color = State.Theme.TextHigh,
        Size = 11,
        FrameSize = UDim2.new(1,-42,0,36),
        Pos = UDim2.new(0,36,0,0),
        Wrap = true,
        Z = 11,
    })

    -- Animação entrada
    toast.Position = UDim2.new(1, 20, 0, 0)
    task.spawn(function()
        Tween(toast, { Position = UDim2.new(0,0,0,0) }, 0.26, Enum.EasingStyle.Back)
        task.wait(duration)
        Tween(toast, { Position = UDim2.new(1,20,0,0) }, 0.2)
        task.wait(0.22)
        toast:Destroy()
    end)

    return toast
end

-- ═══════════════════════════════════════════════════════════
-- DIALOG / MODAL
-- ═══════════════════════════════════════════════════════════
local function ShowDialog(opts)
    opts = opts or {}
    local title   = opts.Title   or "Confirmar"
    local message = opts.Message or "Tem certeza?"
    local buttons = opts.Buttons or {{ Label = "OK", Variant = "primary", Callback = nil }}
    local kind    = opts.Kind    or "info"

    local DialogGui = Instance.new("ScreenGui")
    DialogGui.Name = "UILib_Dialog"
    DialogGui.ResetOnSpawn = false
    DialogGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    DialogGui.DisplayOrder = 300
    DialogGui.Parent = PlayerGui

    -- Overlay escuro
    local overlay = MakeFrame(DialogGui, {
        BG = Color3.new(0,0,0),
        Transparency = 0.4,
        Size = UDim2.new(1,0,1,0),
        Z = 1,
    })

    -- Caixa do dialog
    local box = MakeFrame(overlay, {
        BG = State.Theme.Background2,
        Size = UDim2.new(0,380,0,0),
        Pos = UDim2.new(.5,-190,.5,0),
        Z = 2,
    })
    box.AutomaticSize = Enum.AutomaticSize.Y
    MakeCorner(box, 14)
    MakeStroke(box, State.Theme.BorderMed, 1, 0.4)

    local padding = MakePadding(box, 22, 22, 22, 22)
    local listLayout = MakeList(box, 12)

    -- Ícone colored dot
    local iconColors = {
        confirm = State.Theme.Warning,
        danger  = State.Theme.Error,
        info    = State.Theme.Info,
        success = State.Theme.Success,
    }
    local icoColor = iconColors[kind] or State.Theme.Accent

    local icoFrame = MakeFrame(box, {
        BG = icoColor,
        Size = UDim2.new(0,36,0,36),
        Transparency = 0.8,
        Z = 3,
    })
    icoFrame.LayoutOrder = 1
    MakeCorner(icoFrame, 10)

    local icoChars = { confirm="⚠", danger="✕", info="ℹ", success="✓" }
    local icoLbl = MakeLabel(icoFrame, {
        Text = icoChars[kind] or "ℹ",
        Color = icoColor,
        Size = 16,
        Font = Enum.Font.GothamBold,
        FrameSize = UDim2.new(1,0,1,0),
        AlignX = Enum.TextXAlignment.Center,
        Z = 4,
    })

    -- Título
    local titleLbl = MakeLabel(box, {
        Text = title,
        Color = State.Theme.TextHigh,
        Size = 15,
        Font = Enum.Font.GothamBold,
        FrameSize = UDim2.new(1,0,0,22),
        Z = 3,
    })
    titleLbl.LayoutOrder = 2

    -- Mensagem
    local msgLbl = MakeLabel(box, {
        Text = message,
        Color = State.Theme.TextLow,
        Size = 11,
        FrameSize = UDim2.new(1,0,0,0),
        Wrap = true,
        Z = 3,
    })
    msgLbl.AutomaticSize = Enum.AutomaticSize.Y
    msgLbl.LayoutOrder = 3

    -- Separador
    local sep = MakeFrame(box, {
        BG = State.Theme.Border,
        Size = UDim2.new(1,0,0,1),
        Z = 3,
    })
    sep.LayoutOrder = 4

    -- Botões
    local btnRow = MakeFrame(box, {
        BG = Color3.new(0,0,0),
        Transparency = 1,
        Size = UDim2.new(1,0,0,36),
        Z = 3,
    })
    btnRow.LayoutOrder = 5
    local btnList = MakeList(btnRow, 8, Enum.FillDirection.Horizontal)
    btnList.HorizontalAlignment = Enum.HorizontalAlignment.Right
    btnList.VerticalAlignment = Enum.VerticalAlignment.Center

    local function closeDialog()
        Tween(box, { Position = UDim2.new(.5,-190,.4,0), BackgroundTransparency = 1 }, 0.2)
        Tween(overlay, { BackgroundTransparency = 1 }, 0.2)
        task.wait(0.22)
        DialogGui:Destroy()
    end

    for i, btnOpts in ipairs(buttons) do
        local isAcc = btnOpts.Variant == "primary"
        local isDanger = btnOpts.Variant == "danger"
        local bgCol = isAcc and State.Theme.Accent or (isDanger and State.Theme.Error or State.Theme.Surface)
        local bgTrans = (isAcc or isDanger) and 0 or 0

        local btn = MakeButton(btnRow, {
            Text = btnOpts.Label,
            BG = bgCol,
            Color = (isAcc or isDanger) and Color3.new(1,1,1) or State.Theme.TextMed,
            Size = UDim2.new(0, 90, 0, 30),
            TextSize = 11,
            Z = 4,
        })
        btn.LayoutOrder = i
        MakeCorner(btn, 7)
        if not (isAcc or isDanger) then
            MakeStroke(btn, State.Theme.Border, 1, 0.4)
        end

        AddHover(btn,
            bgCol,
            isAcc   and State.Theme.AccentLight or
            isDanger and Color3.fromRGB(220,110,110) or State.Theme.SurfaceHover,
            bgCol
        )

        btn.MouseButton1Click:Connect(function()
            closeDialog()
            if btnOpts.Callback then pcall(btnOpts.Callback) end
        end)
    end

    -- Animação entrada
    box.Position = UDim2.new(.5,-190,.4,0)
    box.BackgroundTransparency = 1
    overlay.BackgroundTransparency = 1
    Tween(overlay, { BackgroundTransparency = 0.4 }, 0.2)
    TweenSpring(box, { Position = UDim2.new(.5,-190,.5,0), BackgroundTransparency = 0 }, 0.32)

    return { Close = closeDialog }
end

-- ═══════════════════════════════════════════════════════════
-- COMPONENTE: COLOR PICKER
-- ═══════════════════════════════════════════════════════════
local function CreateColorPicker(parent, opts)
    opts = opts or {}
    local label    = opts.Label    or "Cor"
    local value    = opts.Value    or Color3.fromRGB(255,255,255)
    local onChange = opts.OnChange

    local T = State.Theme
    local container = MakeFrame(parent, {
        BG = T.Surface,
        Size = UDim2.new(1,-24,0,120),
        Z = 2,
    })
    MakeCorner(container, 10)
    MakeStroke(container, T.Border, 1, 0.5)
    MakePadding(container, 12, 12, 12, 12)

    local lbl = MakeLabel(container, {
        Text = label,
        Color = T.TextMed,
        Size = 12,
        FrameSize = UDim2.new(1,0,0,16),
        Pos = UDim2.new(0,0,0,0),
    })

    -- Preview box
    local preview = MakeFrame(container, {
        BG = value,
        Size = UDim2.new(0,44,0,44),
        Pos = UDim2.new(0,0,0,24),
    })
    MakeCorner(preview, 8)
    MakeStroke(preview, T.BorderMed, 1, 0.3)

    -- Hex label
    local function colorToHex(c)
        return string.format("#%02X%02X%02X",
            math.floor(c.R*255),
            math.floor(c.G*255),
            math.floor(c.B*255))
    end

    local hexLabel = MakeLabel(container, {
        Text = colorToHex(value),
        Color = T.Accent,
        Size = 10,
        Font = Enum.Font.Code,
        FrameSize = UDim2.new(0,80,0,16),
        Pos = UDim2.new(0,52,0,30),
    })

    -- RGB label
    local function colorToRGB(c)
        return string.format("rgb(%d,%d,%d)",
            math.floor(c.R*255),
            math.floor(c.G*255),
            math.floor(c.B*255))
    end

    local rgbLabel = MakeLabel(container, {
        Text = colorToRGB(value),
        Color = T.TextLow,
        Size = 9,
        Font = Enum.Font.Code,
        FrameSize = UDim2.new(0,120,0,14),
        Pos = UDim2.new(0,52,0,50),
    })

    -- Sliders H, S, V
    local currentH, currentS, currentV = value:ToHSV()

    local function applyColor()
        local col = Color3.fromHSV(currentH, currentS, currentV)
        preview.BackgroundColor3 = col
        hexLabel.Text = colorToHex(col)
        rgbLabel.Text = colorToRGB(col)
        if onChange then pcall(onChange, col) end
    end

    -- Hue slider
    local hueTrack = MakeFrame(container, {
        BG = T.Surface,
        Size = UDim2.new(1,-56,0,8),
        Pos = UDim2.new(0,52,0,72),
        Z = 2,
    })
    MakeCorner(hueTrack, 4)

    -- Rainbow gradient via UIGradient
    local hueGrad = Instance.new("UIGradient")
    hueGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0,   Color3.fromHSV(0,1,1)),
        ColorSequenceKeypoint.new(0.17,Color3.fromHSV(0.17,1,1)),
        ColorSequenceKeypoint.new(0.33,Color3.fromHSV(0.33,1,1)),
        ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5,1,1)),
        ColorSequenceKeypoint.new(0.67,Color3.fromHSV(0.67,1,1)),
        ColorSequenceKeypoint.new(0.83,Color3.fromHSV(0.83,1,1)),
        ColorSequenceKeypoint.new(1,   Color3.fromHSV(1,1,1)),
    })
    hueGrad.Parent = hueTrack

    local hueKnob = MakeFrame(hueTrack, {
        BG = Color3.new(1,1,1),
        Size = UDim2.new(0,14,0,14),
        Pos = UDim2.new(currentH,-7,0.5,-7),
        Z = 3,
    })
    MakeCorner(hueKnob, 7)
    MakeStroke(hueKnob, T.BorderMed, 2, 0.2)

    -- Dragging for hue
    local hueDragging = false
    hueTrack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            hueDragging = true
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            hueDragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if hueDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local absPos  = hueTrack.AbsolutePosition
            local absSize = hueTrack.AbsoluteSize
            local rel = math.clamp((input.Position.X - absPos.X) / absSize.X, 0, 1)
            currentH = rel
            hueKnob.Position = UDim2.new(rel, -7, 0.5, -7)
            applyColor()
        end
    end)

    return {
        Element = container,
        GetValue = function()
            return Color3.fromHSV(currentH, currentS, currentV)
        end,
        SetValue = function(col)
            currentH, currentS, currentV = col:ToHSV()
            hueKnob.Position = UDim2.new(currentH,-7,.5,-7)
            applyColor()
        end,
    }
end

-- ═══════════════════════════════════════════════════════════
-- COMPONENTE: SAVE BAR
-- ═══════════════════════════════════════════════════════════
local function CreateSaveBar(parent, opts)
    opts = opts or {}
    local T = State.Theme

    local bar = MakeFrame(parent, {
        BG = T.Surface,
        Size = UDim2.new(1,-24,0,38),
        Z = 2,
    })
    MakeCorner(bar, 10)
    MakeStroke(bar, T.Border, 1, 0.5)
    MakePadding(bar, 0, 8, 0, 10)

    local barList = MakeList(bar, 6, Enum.FillDirection.Horizontal)
    barList.VerticalAlignment = Enum.VerticalAlignment.Center
    barList.HorizontalAlignment = Enum.HorizontalAlignment.Left

    -- Dot status
    local dot = MakeFrame(bar, {
        BG = T.Success,
        Size = UDim2.new(0,7,0,7),
        Z = 3,
    })
    MakeCorner(dot, 4)

    -- Pulse animation
    local pulseTween
    local function startPulse(col)
        if pulseTween then pulseTween:Cancel() end
        dot.BackgroundColor3 = col
        local function doPulse()
            pulseTween = TweenService:Create(dot, TweenInfo.new(.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,0,true), {BackgroundTransparency=0.6})
            pulseTween:Play()
            pulseTween.Completed:Connect(function(playback)
                if playback == Enum.PlaybackState.Completed then doPulse() end
            end)
        end
        doPulse()
    end

    local statusText = MakeLabel(bar, {
        Text = "Configurações salvas",
        Color = T.TextLow,
        Size = 10,
        Font = Enum.Font.Code,
        FrameSize = UDim2.new(0,160,1,0),
    })

    -- Spacer
    local spacer = MakeFrame(bar, {
        BG = Color3.new(0,0,0),
        Transparency = 1,
        Size = UDim2.new(1,-244,1,0),
    })

    -- Reset button
    local resetBtn = MakeButton(bar, {
        Text = "Reset",
        BG = T.SurfaceHover,
        Color = T.TextMed,
        Size = UDim2.new(0,52,0,24),
        TextSize = 10,
        Z = 3,
    })
    MakeCorner(resetBtn, 5)
    MakeStroke(resetBtn, T.Border, 1, 0.4)
    AddHover(resetBtn, T.SurfaceHover, T.Surface, T.SurfaceHover)

    -- Save button
    local saveBtn = MakeButton(bar, {
        Text = "Salvar",
        BG = T.Accent,
        Color = Color3.new(1,1,1),
        Size = UDim2.new(0,58,0,24),
        TextSize = 10,
        Z = 3,
    })
    MakeCorner(saveBtn, 5)
    AddHover(saveBtn, T.Accent, T.AccentLight, T.Accent)

    if opts.OnReset then
        resetBtn.MouseButton1Click:Connect(function() pcall(opts.OnReset) end)
    end
    if opts.OnSave then
        saveBtn.MouseButton1Click:Connect(function() pcall(opts.OnSave) end)
    end

    local barAPI = {
        Element = bar,
        SetDirty = function()
            dot.BackgroundColor3 = T.Warning
            startPulse(T.Warning)
            statusText.Text = "Alterações não salvas"
            statusText.TextColor3 = T.Warning
            State.SaveDirty = true
        end,
        SetClean = function(time)
            if pulseTween then pulseTween:Cancel() end
            dot.BackgroundColor3 = T.Success
            dot.BackgroundTransparency = 0
            local timeStr = time or os.date("%H:%M")
            statusText.Text = "Salvo · " .. timeStr
            statusText.TextColor3 = T.TextLow
            State.SaveDirty = false
        end,
    }
    barAPI.SetClean()
    return barAPI
end

-- ═══════════════════════════════════════════════════════════
-- PANEL API (retornado por GetPanel)
-- ═══════════════════════════════════════════════════════════
local function CreatePanelAPI(panelFrame, T)
    local api = {}
    local layoutOrder = 0

    local function nextOrder()
        layoutOrder += 1
        return layoutOrder
    end

    local scrollFrame = MakeScrollFrame(panelFrame, {
        Size = UDim2.new(1,0,1,0),
        Z = 2,
    })
    local list = MakeList(scrollFrame, 8)
    MakePadding(scrollFrame, 14, 12, 14, 12)

    -- ── Cabeçalho do panel ──
    function api:SetHeader(opts)
        local hdr = MakeFrame(scrollFrame, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,52),
            Z = 3,
        })
        hdr.LayoutOrder = nextOrder()

        local iconFrame = MakeFrame(hdr, {
            BG = T.Accent,
            Size = UDim2.new(0,36,0,36),
            Pos = UDim2.new(0,0,.5,-18),
            Transparency = 0.82,
            Z = 3,
        })
        MakeCorner(iconFrame, 10)
        MakeStroke(iconFrame, T.AccentDark, 1, 0.5)

        local iconLbl = MakeLabel(iconFrame, {
            Text = opts.Icon or "◈",
            Color = T.Accent,
            Size = 16,
            Font = Enum.Font.GothamBold,
            FrameSize = UDim2.new(1,0,1,0),
            AlignX = Enum.TextXAlignment.Center,
            Z = 4,
        })

        local titleLbl = MakeLabel(hdr, {
            Text = opts.Title or "",
            Color = T.TextHigh,
            Size = 15,
            Font = Enum.Font.GothamBold,
            FrameSize = UDim2.new(1,-50,0,22),
            Pos = UDim2.new(0,48,0,6),
        })

        local descLbl = MakeLabel(hdr, {
            Text = opts.Description or "",
            Color = T.TextLow,
            Size = 10,
            FrameSize = UDim2.new(1,-50,0,16),
            Pos = UDim2.new(0,48,0,28),
        })

        -- Separator
        local sep = MakeFrame(scrollFrame, {
            BG = T.Border,
            Size = UDim2.new(1,0,0,1),
            Z = 2,
        })
        sep.LayoutOrder = nextOrder()
    end

    -- ── Separador ──
    function api:AddSeparator()
        local sep = MakeFrame(scrollFrame, {
            BG = T.Border,
            Size = UDim2.new(1,0,0,1),
            Z = 2,
        })
        sep.LayoutOrder = nextOrder()
    end

    -- ── Label de seção ──
    function api:AddLabel(text)
        local lbl = MakeLabel(scrollFrame, {
            Text = text,
            Color = T.TextMuted,
            Size = 9,
            Font = Enum.Font.Code,
            FrameSize = UDim2.new(1,0,0,18),
        })
        lbl.Text = string.upper(text)
        lbl.LayoutOrder = nextOrder()
    end

    -- ── Texto simples ──
    function api:AddText(text)
        local lbl = MakeLabel(scrollFrame, {
            Text = text,
            Color = T.TextLow,
            Size = 10,
            FrameSize = UDim2.new(1,0,0,0),
            Wrap = true,
        })
        lbl.AutomaticSize = Enum.AutomaticSize.Y
        lbl.LayoutOrder = nextOrder()
        return lbl
    end

    -- ── Toggle ──
    function api:AddToggle(opts)
        opts = opts or {}
        local id       = opts.Id or tostring(math.random(1e6))
        local label    = opts.Label or "Toggle"
        local value    = opts.Value ~= nil and opts.Value or false
        local locked   = opts.Locked or false
        local onChange = opts.OnChange
        local iconChar = opts.Icon or "◉"

        local row = MakeButton(scrollFrame, {
            Text = "",
            BG = T.Surface,
            Size = UDim2.new(1,0,0,40),
            Z = 2,
        })
        row.LayoutOrder = nextOrder()
        MakeCorner(row, 10)
        MakeStroke(row, T.Border, 1, 0.5)

        -- Icon
        local ico = MakeLabel(row, {
            Text = iconChar,
            Color = value and T.Accent or T.TextLow,
            Size = 13,
            Font = Enum.Font.GothamBold,
            FrameSize = UDim2.new(0,32,1,0),
            Pos = UDim2.new(0,8,0,0),
            AlignX = Enum.TextXAlignment.Center,
        })

        -- Label
        local lbl = MakeLabel(row, {
            Text = label .. (locked and "  🔒" or ""),
            Color = value and T.TextHigh or T.TextMed,
            Size = 12,
            Font = Enum.Font.GothamMedium,
            FrameSize = UDim2.new(1,-90,1,0),
            Pos = UDim2.new(0,38,0,0),
        })

        -- Switch track
        local switchTrack = MakeFrame(row, {
            BG = value and T.Accent or T.TextMuted,
            Size = UDim2.new(0,36,0,20),
            Pos = UDim2.new(1,-46,0.5,-10),
            Z = 3,
        })
        MakeCorner(switchTrack, 10)

        -- Switch knob
        local knob = MakeFrame(switchTrack, {
            BG = Color3.new(1,1,1),
            Size = UDim2.new(0,14,0,14),
            Pos = value and UDim2.new(0,19,0.5,-7) or UDim2.new(0,3,0.5,-7),
            Z = 4,
        })
        MakeCorner(knob, 7)

        local currentValue = value

        local function apply(v)
            currentValue = v
            Tween(switchTrack, { BackgroundColor3 = v and T.Accent or T.TextMuted }, 0.2)
            Tween(knob, { Position = v and UDim2.new(0,19,.5,-7) or UDim2.new(0,3,.5,-7) }, 0.2, Enum.EasingStyle.Back)
            Tween(ico, { TextColor3 = v and T.Accent or T.TextLow }, 0.15)
            Tween(lbl, { TextColor3 = v and T.TextHigh or T.TextMed }, 0.15)
        end

        if not locked then
            AddHover(row, T.Surface, T.SurfaceHover, T.Surface)
            row.MouseButton1Click:Connect(function()
                apply(not currentValue)
                if onChange then pcall(onChange, currentValue) end
                ShowToast(label .. " " .. (currentValue and "ativado" or "desativado"), currentValue and "success" or "info", 2)
                State.SaveDirty = true
            end)
        else
            row.AutoButtonColor = false
        end

        State.Configs[id] = { Get = function() return currentValue end, Set = apply }

        return {
            Element  = row,
            GetValue = function() return currentValue end,
            SetValue = apply,
        }
    end

    -- ── Slider ──
    function api:AddSlider(opts)
        opts = opts or {}
        local id       = opts.Id or tostring(math.random(1e6))
        local label    = opts.Label   or "Slider"
        local min      = opts.Min     or 0
        local max      = opts.Max     or 100
        local value    = opts.Value   or min
        local suffix   = opts.Suffix  or ""
        local onChange = opts.OnChange

        local container = MakeFrame(scrollFrame, {
            BG = T.Surface,
            Size = UDim2.new(1,0,0,58),
            Z = 2,
        })
        container.LayoutOrder = nextOrder()
        MakeCorner(container, 10)
        MakeStroke(container, T.Border, 1, 0.5)
        MakePadding(container, 10, 14, 10, 14)

        -- Header row
        local titleLbl = MakeLabel(container, {
            Text = label,
            Color = T.TextMed,
            Size = 12,
            FrameSize = UDim2.new(0.7,0,0,18),
            Pos = UDim2.new(0,0,0,0),
        })

        local valLbl = MakeLabel(container, {
            Text = tostring(value) .. suffix,
            Color = T.Accent,
            Size = 12,
            Font = Enum.Font.Code,
            FrameSize = UDim2.new(0.3,0,0,18),
            Pos = UDim2.new(0.7,0,0,0),
            AlignX = Enum.TextXAlignment.Right,
        })

        -- Track
        local track = MakeFrame(container, {
            BG = T.Border,
            Size = UDim2.new(1,0,0,4),
            Pos = UDim2.new(0,0,1,-14),
            Z = 3,
        })
        MakeCorner(track, 2)

        -- Fill
        local fillPct = (value - min) / (max - min)
        local fill = MakeFrame(track, {
            BG = T.Accent,
            Size = UDim2.new(fillPct, 0, 1, 0),
            Z = 4,
        })
        MakeCorner(fill, 2)

        -- Knob
        local knob = MakeFrame(track, {
            BG = Color3.new(1,1,1),
            Size = UDim2.new(0,14,0,14),
            Pos = UDim2.new(fillPct,-7,0.5,-7),
            Z = 5,
        })
        MakeCorner(knob, 7)
        MakeStroke(knob, T.Accent, 2, 0.2)

        local currentValue = value
        local dragging = false

        local function applyValue(v)
            currentValue = math.clamp(math.round(v), min, max)
            local pct = (currentValue - min) / (max - min)
            fill.Size = UDim2.new(pct, 0, 1, 0)
            knob.Position = UDim2.new(pct, -7, 0.5, -7)
            valLbl.Text = tostring(currentValue) .. suffix
            if onChange then pcall(onChange, currentValue) end
            State.SaveDirty = true
        end

        track.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
            end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local absPos  = track.AbsolutePosition
                local absSize = track.AbsoluteSize
                local rel = math.clamp((input.Position.X - absPos.X) / absSize.X, 0, 1)
                applyValue(min + rel * (max - min))
            end
        end)

        State.Configs[id] = { Get = function() return currentValue end, Set = applyValue }

        return {
            Element  = container,
            GetValue = function() return currentValue end,
            SetValue = applyValue,
        }
    end

    -- ── Dropdown (single) ──
    function api:AddDropdown(opts)
        opts = opts or {}
        local id       = opts.Id     or tostring(math.random(1e6))
        local label    = opts.Label  or "Selecionar"
        local items    = opts.Items  or {}
        local value    = opts.Value  or (items[1] and items[1].Value or nil)
        local onChange = opts.OnChange

        local wrap = MakeFrame(scrollFrame, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,42),
            Z = 2,
        })
        wrap.ClipsDescendants = false
        wrap.LayoutOrder = nextOrder()

        -- Header button
        local header = MakeButton(wrap, {
            Text = "",
            BG = T.Surface,
            Size = UDim2.new(1,0,0,42),
            Z = 3,
        })
        MakeCorner(header, 10)
        MakeStroke(header, T.Border, 1, 0.5)

        local headerLabel = MakeLabel(header, {
            Text = label,
            Color = T.TextMed,
            Size = 12,
            FrameSize = UDim2.new(0.6,0,1,0),
            Pos = UDim2.new(0,12,0,0),
        })

        local selectedLabel = MakeLabel(header, {
            Text = "",
            Color = T.TextLow,
            Size = 10,
            Font = Enum.Font.Code,
            FrameSize = UDim2.new(0.35,0,1,0),
            Pos = UDim2.new(0.62,0,0,0),
            AlignX = Enum.TextXAlignment.Right,
        })

        local chevron = MakeLabel(header, {
            Text = "▾",
            Color = T.TextMuted,
            Size = 12,
            FrameSize = UDim2.new(0,20,1,0),
            Pos = UDim2.new(1,-22,0,0),
            AlignX = Enum.TextXAlignment.Center,
        })

        -- Dropdown menu (acima dos outros elementos)
        local menu = MakeFrame(wrap, {
            BG = T.Background2,
            Size = UDim2.new(1,0,0,0),
            Pos = UDim2.new(0,0,1,4),
            Z = 100,
        })
        menu.AutomaticSize = Enum.AutomaticSize.Y
        menu.ClipsDescendants = true
        menu.Visible = false
        MakeCorner(menu, 10)
        MakeStroke(menu, T.BorderMed, 1, 0.3)

        local menuList = MakeList(menu, 2)
        MakePadding(menu, 4, 4, 4, 4)

        local isOpen = false
        local currentValue = value

        local function updateSelected()
            for _, item in ipairs(items) do
                if item.Value == currentValue then
                    selectedLabel.Text = item.Label or item.Value
                    return
                end
            end
            selectedLabel.Text = value or ""
        end

        local function buildMenu()
            for _, child in ipairs(menu:GetChildren()) do
                if child:IsA("TextButton") then child:Destroy() end
            end
            for _, item in ipairs(items) do
                local isSel = item.Value == currentValue
                local itemBtn = MakeButton(menu, {
                    Text = "",
                    BG = isSel and T.AccentDark or Color3.new(0,0,0),
                    Transparency = isSel and 0.7 or 1,
                    Size = UDim2.new(1,0,0,28),
                    TextSize = 11,
                    Z = 101,
                })
                MakeCorner(itemBtn, 6)

                local check = MakeLabel(itemBtn, {
                    Text = isSel and "✓" or "",
                    Color = T.Accent,
                    Size = 11,
                    Font = Enum.Font.GothamBold,
                    FrameSize = UDim2.new(0,22,1,0),
                    AlignX = Enum.TextXAlignment.Center,
                })

                local itemLbl = MakeLabel(itemBtn, {
                    Text = item.Label or item.Value,
                    Color = isSel and T.TextHigh or T.TextLow,
                    Size = 11,
                    FrameSize = UDim2.new(1,-26,1,0),
                    Pos = UDim2.new(0,24,0,0),
                })

                AddHover(itemBtn, isSel and T.AccentDark or Color3.new(0,0,0), T.SurfaceHover, T.Surface)

                itemBtn.MouseButton1Click:Connect(function()
                    currentValue = item.Value
                    updateSelected()
                    buildMenu()
                    isOpen = false
                    menu.Visible = false
                    Tween(chevron, { TextColor3 = T.TextMuted }, 0.15)
                    if onChange then pcall(onChange, currentValue, item) end
                    State.SaveDirty = true
                end)
            end
        end

        local function toggleMenu()
            isOpen = not isOpen
            menu.Visible = isOpen
            if isOpen then
                buildMenu()
                TweenSpring(chevron, { TextColor3 = T.Accent }, 0.2)
                header.BackgroundColor3 = T.SurfaceHover
                MakeStroke(header, T.AccentDark, 1, 0.5)
            else
                Tween(chevron, { TextColor3 = T.TextMuted }, 0.15)
                header.BackgroundColor3 = T.Surface
            end
        end

        header.MouseButton1Click:Connect(toggleMenu)
        AddHover(header, T.Surface, T.SurfaceHover, T.Surface)

        -- Close on outside click
        UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 and isOpen then
                local pos = input.Position
                local absPos  = menu.AbsolutePosition
                local absSize = menu.AbsoluteSize
                if pos.X < absPos.X or pos.X > absPos.X + absSize.X or
                   pos.Y < absPos.Y or pos.Y > absPos.Y + absSize.Y then
                    isOpen = false
                    menu.Visible = false
                    Tween(chevron, { TextColor3 = T.TextMuted }, 0.15)
                    header.BackgroundColor3 = T.Surface
                end
            end
        end)

        updateSelected()
        buildMenu()

        State.Configs[id] = {
            Get = function() return currentValue end,
            Set = function(v) currentValue = v; updateSelected(); buildMenu() end,
        }

        return {
            Element  = wrap,
            GetValue = function() return currentValue end,
            SetValue = function(v) currentValue = v; updateSelected(); buildMenu() end,
        }
    end

    -- ── Multi-Dropdown ──
    function api:AddMultiDropdown(opts)
        opts = opts or {}
        local id       = opts.Id     or tostring(math.random(1e6))
        local label    = opts.Label  or "Selecionar"
        local items    = opts.Items  or {}
        local values   = opts.Values or {}
        local onChange = opts.OnChange

        local selectedSet = {}
        for _, v in ipairs(values) do selectedSet[v] = true end

        local wrap = MakeFrame(scrollFrame, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,42),
            Z = 2,
        })
        wrap.ClipsDescendants = false
        wrap.LayoutOrder = nextOrder()

        local header = MakeButton(wrap, {
            Text = "",
            BG = T.Surface,
            Size = UDim2.new(1,0,0,42),
            Z = 3,
        })
        MakeCorner(header, 10)
        MakeStroke(header, T.Border, 1, 0.5)

        local headerLabel = MakeLabel(header, {
            Text = label,
            Color = T.TextMed,
            Size = 12,
            FrameSize = UDim2.new(0.6,0,1,0),
            Pos = UDim2.new(0,12,0,0),
        })

        local selectedLabel = MakeLabel(header, {
            Text = "Nenhuma",
            Color = T.TextLow,
            Size = 10,
            Font = Enum.Font.Code,
            FrameSize = UDim2.new(0.35,0,1,0),
            Pos = UDim2.new(0.62,0,0,0),
            AlignX = Enum.TextXAlignment.Right,
        })

        local chevron = MakeLabel(header, {
            Text = "▾",
            Color = T.TextMuted,
            Size = 12,
            FrameSize = UDim2.new(0,20,1,0),
            Pos = UDim2.new(1,-22,0,0),
            AlignX = Enum.TextXAlignment.Center,
        })

        local menu = MakeFrame(wrap, {
            BG = T.Background2,
            Size = UDim2.new(1,0,0,0),
            Pos = UDim2.new(0,0,1,4),
            Z = 100,
        })
        menu.AutomaticSize = Enum.AutomaticSize.Y
        menu.ClipsDescendants = true
        menu.Visible = false
        MakeCorner(menu, 10)
        MakeStroke(menu, T.BorderMed, 1, 0.3)
        MakePadding(menu, 4, 4, 4, 4)
        MakeList(menu, 2)

        local isOpen = false

        local function updateLabel()
            local count = 0
            local first = nil
            for v, _ in pairs(selectedSet) do
                count += 1
                if not first then first = v end
            end
            if count == 0 then
                selectedLabel.Text = "Nenhuma"
            elseif count == 1 then
                for _, item in ipairs(items) do
                    if item.Value == first then
                        selectedLabel.Text = item.Label or item.Value
                        return
                    end
                end
                selectedLabel.Text = first
            else
                selectedLabel.Text = count .. " selecionados"
            end
        end

        local function buildMenu()
            for _, child in ipairs(menu:GetChildren()) do
                if child:IsA("TextButton") then child:Destroy() end
            end
            for _, item in ipairs(items) do
                local isSel = selectedSet[item.Value] == true

                local itemBtn = MakeButton(menu, {
                    Text = "",
                    BG = isSel and T.AccentDark or Color3.new(0,0,0),
                    Transparency = isSel and 0.7 or 1,
                    Size = UDim2.new(1,0,0,28),
                    Z = 101,
                })
                MakeCorner(itemBtn, 6)

                -- Checkbox
                local chkFrame = MakeFrame(itemBtn, {
                    BG = isSel and T.Accent or Color3.new(0,0,0),
                    Transparency = isSel and 0 or 1,
                    Size = UDim2.new(0,14,0,14),
                    Pos = UDim2.new(0,7,.5,-7),
                    Z = 102,
                })
                MakeCorner(chkFrame, 4)
                MakeStroke(chkFrame, isSel and T.Accent or T.BorderMed, 1, isSel and 0.5 or 0.3)

                if isSel then
                    local chk = MakeLabel(chkFrame, {
                        Text = "✓",
                        Color = Color3.new(1,1,1),
                        Size = 9,
                        Font = Enum.Font.GothamBold,
                        FrameSize = UDim2.new(1,0,1,0),
                        AlignX = Enum.TextXAlignment.Center,
                    })
                end

                local itemLbl = MakeLabel(itemBtn, {
                    Text = item.Label or item.Value,
                    Color = isSel and T.TextHigh or T.TextLow,
                    Size = 11,
                    FrameSize = UDim2.new(1,-28,1,0),
                    Pos = UDim2.new(0,26,0,0),
                })

                AddHover(itemBtn, isSel and T.AccentDark or Color3.new(0,0,0), T.SurfaceHover, T.Surface)

                itemBtn.MouseButton1Click:Connect(function()
                    if selectedSet[item.Value] then
                        selectedSet[item.Value] = nil
                    else
                        selectedSet[item.Value] = true
                    end
                    updateLabel()
                    buildMenu()
                    local vals = {}
                    for v, _ in pairs(selectedSet) do table.insert(vals, v) end
                    if onChange then pcall(onChange, vals) end
                    State.SaveDirty = true
                end)
            end
        end

        header.MouseButton1Click:Connect(function()
            isOpen = not isOpen
            menu.Visible = isOpen
            if isOpen then
                buildMenu()
                Tween(chevron, { TextColor3 = T.Accent }, 0.15)
            else
                Tween(chevron, { TextColor3 = T.TextMuted }, 0.15)
            end
        end)
        AddHover(header, T.Surface, T.SurfaceHover, T.Surface)

        updateLabel()

        return {
            Element    = wrap,
            GetValues  = function()
                local vals = {}
                for v, _ in pairs(selectedSet) do table.insert(vals, v) end
                return vals
            end,
        }
    end

    -- ── Botão ──
    function api:AddButton(opts)
        opts = opts or {}
        local label    = opts.Label    or "Botão"
        local variant  = opts.Variant  or "default"
        local locked   = opts.Locked   or false
        local callback = opts.Callback

        local isAcc    = variant == "primary"
        local isDanger = variant == "danger"

        local bgColor = isAcc and T.Accent or (isDanger and T.Error or T.Surface)
        local txColor = (isAcc or isDanger) and Color3.new(1,1,1) or T.TextHigh

        local btn = MakeButton(scrollFrame, {
            Text = label .. (locked and "  🔒" or ""),
            BG = bgColor,
            Color = locked and T.TextLow or txColor,
            Size = UDim2.new(1,0,0,36),
            TextSize = 12,
            Z = 2,
        })
        btn.LayoutOrder = nextOrder()
        MakeCorner(btn, 10)
        if not (isAcc or isDanger) then
            MakeStroke(btn, T.Border, 1, 0.5)
        end

        if locked then
            btn.AutoButtonColor = false
        else
            local hoverColor = isAcc and T.AccentLight or (isDanger and Color3.fromRGB(220,110,110) or T.SurfaceHover)
            AddHover(btn, bgColor, hoverColor, bgColor)
            btn.MouseButton1Click:Connect(function()
                if callback then pcall(callback) end
            end)
        end

        return { Element = btn }
    end

    -- ── Grid de botões ──
    function api:AddButtonRow(buttonsOpts)
        local row = MakeFrame(scrollFrame, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,36),
            Z = 2,
        })
        row.LayoutOrder = nextOrder()
        local cols = #buttonsOpts
        local rowList = MakeList(row, 8, Enum.FillDirection.Horizontal)

        for i, bOpts in ipairs(buttonsOpts) do
            local isAcc    = bOpts.Variant == "primary"
            local isDanger = bOpts.Variant == "danger"
            local bgColor  = isAcc and T.Accent or (isDanger and T.Error or T.Surface)
            local txColor  = (isAcc or isDanger) and Color3.new(1,1,1) or T.TextHigh

            local btn = MakeButton(row, {
                Text = bOpts.Label or "Btn",
                BG = bgColor,
                Color = txColor,
                Size = UDim2.new(1/cols, -(8*(cols-1)/cols), 1, 0),
                TextSize = 11,
                Z = 3,
            })
            MakeCorner(btn, 9)
            if not (isAcc or isDanger) then
                MakeStroke(btn, T.Border, 1, 0.5)
            end

            local hoverColor = isAcc and T.AccentLight or (isDanger and Color3.fromRGB(220,110,110) or T.SurfaceHover)
            AddHover(btn, bgColor, hoverColor, bgColor)
            if bOpts.Callback then
                btn.MouseButton1Click:Connect(function() pcall(bOpts.Callback) end)
            end
        end

        return { Element = row }
    end

    -- ── Input ──
    function api:AddInput(opts)
        opts = opts or {}
        local id          = opts.Id          or tostring(math.random(1e6))
        local placeholder = opts.Placeholder or "Digite aqui..."
        local iconChar    = opts.Icon        or "›"
        local onEnter     = opts.OnEnter
        local onChange    = opts.OnChange

        local wrap = MakeFrame(scrollFrame, {
            BG = T.Surface,
            Size = UDim2.new(1,0,0,38),
            Z = 2,
        })
        wrap.LayoutOrder = nextOrder()
        MakeCorner(wrap, 10)
        MakeStroke(wrap, T.Border, 1, 0.5)

        local ico = MakeLabel(wrap, {
            Text = iconChar,
            Color = T.TextMuted,
            Size = 13,
            Font = Enum.Font.GothamBold,
            FrameSize = UDim2.new(0,28,1,0),
            Pos = UDim2.new(0,0,0,0),
            AlignX = Enum.TextXAlignment.Center,
        })

        local box = Instance.new("TextBox")
        box.BackgroundTransparency = 1
        box.Size = UDim2.new(1,-36,1,-8)
        box.Position = UDim2.new(0,28,0,4)
        box.Text = opts.Value or ""
        box.PlaceholderText = placeholder
        box.PlaceholderColor3 = T.TextMuted
        box.TextColor3 = T.TextHigh
        box.TextSize = 12
        box.Font = Enum.Font.Gotham
        box.TextXAlignment = Enum.TextXAlignment.Left
        box.ClearTextOnFocus = false
        box.BorderSizePixel = 0
        box.ZIndex = 3
        box.Parent = wrap

        -- Focus glow
        box.Focused:Connect(function()
            MakeStroke(wrap, T.AccentDark, 1, 0.4)
        end)
        box.FocusLost:Connect(function(enterPressed)
            MakeStroke(wrap, T.Border, 1, 0.5)
            if enterPressed and onEnter then
                local v = box.Text
                pcall(onEnter, v)
                box.Text = ""
            end
        end)
        if onChange then
            box:GetPropertyChangedSignal("Text"):Connect(function()
                pcall(onChange, box.Text)
            end)
        end

        return {
            Element  = wrap,
            GetValue = function() return box.Text end,
            SetValue = function(v) box.Text = v end,
            Clear    = function() box.Text = "" end,
        }
    end

    -- ── Color Picker ──
    function api:AddColorPicker(opts)
        opts = opts or {}
        local cp = CreateColorPicker(scrollFrame, opts)
        cp.Element.LayoutOrder = nextOrder()
        return cp
    end

    -- ── Save Bar ──
    function api:AddSaveBar(opts)
        local bar = CreateSaveBar(scrollFrame, opts)
        bar.Element.LayoutOrder = nextOrder()
        return bar
    end

    -- ── Stats Grid (4 colunas) ──
    function api:AddStatsGrid(stats)
        local grid = MakeFrame(scrollFrame, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,0),
            Z = 2,
        })
        grid.AutomaticSize = Enum.AutomaticSize.Y
        grid.LayoutOrder = nextOrder()

        local gridLayout = Instance.new("UIGridLayout")
        gridLayout.CellSize = UDim2.new(0.25,-4,0,58)
        gridLayout.CellPaddingValue = UDim.new(0,5)
        gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
        gridLayout.Parent = grid

        for i, stat in ipairs(stats) do
            local cell = MakeFrame(grid, {
                BG = T.Surface,
                Z = 3,
            })
            MakeCorner(cell, 9)
            MakeStroke(cell, T.Border, 1, 0.5)
            MakePadding(cell, 9, 10, 9, 10)

            local statLabel = MakeLabel(cell, {
                Text = string.upper(stat.Label or ""),
                Color = T.TextMuted,
                Size = 8,
                Font = Enum.Font.Code,
                FrameSize = UDim2.new(1,0,0,12),
                Pos = UDim2.new(0,0,0,0),
            })

            local statValLbl = MakeLabel(cell, {
                Text = tostring(stat.Value or "—"),
                Color = stat.Accent and T.Accent or T.TextHigh,
                Size = 16,
                Font = Enum.Font.GothamBold,
                FrameSize = UDim2.new(1,0,0,22),
                Pos = UDim2.new(0,0,0,16),
            })

            local statSubLbl = MakeLabel(cell, {
                Text = stat.Sub or "",
                Color = T.TextMuted,
                Size = 9,
                FrameSize = UDim2.new(1,0,0,12),
                Pos = UDim2.new(0,0,0,40),
            })

            stat._valLabel = statValLbl
        end

        return {
            Element  = grid,
            SetValue = function(index, value)
                if stats[index] and stats[index]._valLabel then
                    stats[index]._valLabel.Text = tostring(value)
                end
            end,
        }
    end

    -- ── Card 2 colunas ──
    function api:AddTwoColCards(leftOpts, rightOpts)
        local row = MakeFrame(scrollFrame, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,0),
            Z = 2,
        })
        row.AutomaticSize = Enum.AutomaticSize.Y
        row.LayoutOrder = nextOrder()

        local function makeCard(parent, cardOpts, xPos)
            local card = MakeFrame(parent, {
                BG = T.Surface,
                Size = UDim2.new(0.5,-4,1,0),
                Pos = UDim2.new(xPos,xPos > 0 and 4 or 0,0,0),
                Z = 3,
            })
            card.AutomaticSize = Enum.AutomaticSize.Y
            MakeCorner(card, 14)
            MakeStroke(card, T.Border, 1, 0.5)

            local cardHdr = MakeFrame(card, {
                BG = Color3.new(0,0,0),
                Transparency = 1,
                Size = UDim2.new(1,0,0,36),
                Z = 4,
            })

            local hdrBorder = MakeFrame(card, {
                BG = T.Border,
                Size = UDim2.new(1,0,0,1),
                Pos = UDim2.new(0,0,0,36),
                Z = 4,
            })

            local hdrIco = MakeLabel(cardHdr, {
                Text = cardOpts.Icon or "◈",
                Color = T.Accent,
                Size = 12,
                FrameSize = UDim2.new(0,28,1,0),
                Pos = UDim2.new(0,8,0,0),
                AlignX = Enum.TextXAlignment.Center,
            })

            local hdrTitle = MakeLabel(cardHdr, {
                Text = cardOpts.Title or "",
                Color = T.TextHigh,
                Size = 11,
                Font = Enum.Font.GothamSemibold,
                FrameSize = UDim2.new(1,-32,1,0),
                Pos = UDim2.new(0,28,0,0),
            })

            local cardBody = MakeFrame(card, {
                BG = Color3.new(0,0,0),
                Transparency = 1,
                Size = UDim2.new(1,0,0,0),
                Pos = UDim2.new(0,0,0,37),
                Z = 4,
            })
            cardBody.AutomaticSize = Enum.AutomaticSize.Y
            MakePadding(cardBody, 10, 10, 10, 10)

            if cardOpts.Build then pcall(cardOpts.Build, cardBody) end

            return card
        end

        makeCard(row, leftOpts,  0)
        makeCard(row, rightOpts, 0.5)

        return { Element = row }
    end

    -- ── Changelog list ──
    function api:AddChangelog(entries)
        local listWrap = MakeFrame(scrollFrame, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,0),
            Z = 2,
        })
        listWrap.AutomaticSize = Enum.AutomaticSize.Y
        listWrap.LayoutOrder = nextOrder()
        MakeList(listWrap, 10)

        for i, entry in ipairs(entries) do
            local item = MakeFrame(listWrap, {
                BG = Color3.new(0,0,0),
                Transparency = 1,
                Size = UDim2.new(1,0,0,0),
                Z = 3,
            })
            item.AutomaticSize = Enum.AutomaticSize.Y

            -- Dot + line column
            local dotFrame = MakeFrame(item, {
                BG = Color3.new(0,0,0),
                Transparency = 1,
                Size = UDim2.new(0,14,1,0),
                Z = 3,
            })

            local dot = MakeFrame(dotFrame, {
                BG = i == 1 and T.Accent or T.TextMuted,
                Size = UDim2.new(0,10,0,10),
                Pos = UDim2.new(0.5,-5,0,3),
                Z = 4,
            })
            MakeCorner(dot, 5)
            if i == 1 then
                MakeStroke(dot, T.AccentDark, 1, 0.4)
            end

            if i < #entries then
                local line = MakeFrame(dotFrame, {
                    BG = T.Border,
                    Size = UDim2.new(0,1,1,-16),
                    Pos = UDim2.new(0.5,0,0,16),
                    Z = 3,
                })
            end

            -- Text column
            local textCol = MakeFrame(item, {
                BG = Color3.new(0,0,0),
                Transparency = 1,
                Size = UDim2.new(1,-20,0,0),
                Pos = UDim2.new(0,20,0,0),
                Z = 3,
            })
            textCol.AutomaticSize = Enum.AutomaticSize.Y

            local titleLbl = MakeLabel(textCol, {
                Text = entry.Title or "",
                Color = T.TextHigh,
                Size = 11,
                Font = Enum.Font.GothamSemibold,
                FrameSize = UDim2.new(1,0,0,16),
            })

            local dateLbl = MakeLabel(textCol, {
                Text = entry.Date or "",
                Color = T.Accent,
                Size = 9,
                Font = Enum.Font.Code,
                FrameSize = UDim2.new(1,0,0,13),
                Pos = UDim2.new(0,0,0,16),
            })

            local descLbl = MakeLabel(textCol, {
                Text = entry.Description or "",
                Color = T.TextLow,
                Size = 10,
                FrameSize = UDim2.new(1,0,0,0),
                Pos = UDim2.new(0,0,0,30),
                Wrap = true,
            })
            descLbl.AutomaticSize = Enum.AutomaticSize.Y
        end

        return { Element = listWrap }
    end

    -- ── Discord banner ──
    function api:AddDiscordBanner(opts)
        opts = opts or {}
        local invite    = opts.Invite   or "discord.gg/server"
        local title     = opts.Title    or "Servidor do Discord"
        local subtitle  = opts.Subtitle or "Suporte, novidades e updates"

        local banner = MakeButton(scrollFrame, {
            Text = "",
            BG = Color3.fromRGB(42,46,98),
            Size = UDim2.new(1,0,0,52),
            Z = 2,
        })
        banner.LayoutOrder = nextOrder()
        MakeCorner(banner, 14)
        MakeStroke(banner, Color3.fromRGB(88,101,242), 1, 0.7)

        AddHover(banner, Color3.fromRGB(42,46,98), Color3.fromRGB(52,58,118), Color3.fromRGB(42,46,98))

        local dcIco = MakeLabel(banner, {
            Text = "💬",
            Color = Color3.fromRGB(114,137,218),
            Size = 20,
            FrameSize = UDim2.new(0,44,1,0),
            Pos = UDim2.new(0,8,0,0),
            AlignX = Enum.TextXAlignment.Center,
        })

        local titleLbl = MakeLabel(banner, {
            Text = title,
            Color = Color3.fromRGB(220,222,255),
            Size = 12,
            Font = Enum.Font.GothamSemibold,
            FrameSize = UDim2.new(0.6,0,0,20),
            Pos = UDim2.new(0,52,0,8),
        })

        local subLbl = MakeLabel(banner, {
            Text = subtitle,
            Color = Color3.fromRGB(140,150,200),
            Size = 10,
            FrameSize = UDim2.new(0.6,0,0,16),
            Pos = UDim2.new(0,52,0,28),
        })

        local pillLbl = MakeLabel(banner, {
            Text = invite,
            Color = Color3.fromRGB(144,153,248),
            Size = 10,
            Font = Enum.Font.Code,
            FrameSize = UDim2.new(0,140,0,24),
            Pos = UDim2.new(1,-148,0.5,-12),
            AlignX = Enum.TextXAlignment.Center,
        })
        local pillFrame = MakeFrame(banner, {
            BG = Color3.fromRGB(88,101,242),
            Size = UDim2.new(0,140,0,24),
            Pos = UDim2.new(1,-148,0.5,-12),
            Transparency = 0.82,
            Z = 3,
        })
        MakeCorner(pillFrame, 12)
        MakeStroke(pillFrame, Color3.fromRGB(88,101,242), 1, 0.5)
        pillLbl.ZIndex = 4

        local originalText = invite
        banner.MouseButton1Click:Connect(function()
            pillLbl.Text = "✓ Copiado!"
            pillLbl.TextColor3 = Color3.fromRGB(100,220,140)
            pillFrame.BackgroundColor3 = Color3.fromRGB(60,140,80)
            ShowToast("Discord copiado!", "success", 2)
            if setclipboard then pcall(setclipboard, invite) end
            task.wait(2.5)
            pillLbl.Text = originalText
            pillLbl.TextColor3 = Color3.fromRGB(144,153,248)
            pillFrame.BackgroundColor3 = Color3.fromRGB(88,101,242)
        end)

        return { Element = banner }
    end

    -- ── Theme grid (para panel de settings) ──
    function api:AddThemeGrid(themeNames)
        local themeColors = {
            Default = {Color3.fromRGB(212,130,90), Color3.fromRGB(201,114,64)},
            Light   = {Color3.fromRGB(201,114,64), Color3.fromRGB(184,96,48)},
            Neon    = {Color3.fromRGB(0,245,160),  Color3.fromRGB(0,200,128)},
            Rose    = {Color3.fromRGB(232,112,128), Color3.fromRGB(208,88,104)},
            Blue    = {Color3.fromRGB(90,144,208),  Color3.fromRGB(72,120,184)},
        }

        local grid = MakeFrame(scrollFrame, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,76),
            Z = 2,
        })
        grid.LayoutOrder = nextOrder()

        local gridLayout = Instance.new("UIGridLayout")
        gridLayout.CellSize = UDim2.new(0.2,-5,0,68)
        gridLayout.CellPaddingValue = UDim.new(0,5)
        gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
        gridLayout.Parent = grid

        local swatches = {}

        for i, name in ipairs(themeNames or {"Default","Light","Neon","Rose","Blue"}) do
            local colors = themeColors[name] or {T.Accent, T.AccentDark}

            local swatch = MakeButton(grid, {
                Text = "",
                BG = name == State.CurrentTheme and T.AccentDark or T.Surface,
                Transparency = name == State.CurrentTheme and 0.7 or 0,
                Size = UDim2.new(1,0,0,68),
                Z = 3,
            })
            MakeCorner(swatch, 10)
            local stroke = MakeStroke(swatch, name == State.CurrentTheme and T.Accent or T.Border, 1, name == State.CurrentTheme and 0.3 or 0.5)

            local circle = MakeFrame(swatch, {
                BG = colors[1],
                Size = UDim2.new(0,20,0,20),
                Pos = UDim2.new(0.5,-10,0,10),
                Z = 4,
            })
            MakeCorner(circle, 10)

            local grad = Instance.new("UIGradient")
            grad.Color = ColorSequence.new(colors[1], colors[2])
            grad.Rotation = 135
            grad.Parent = circle

            local nameLbl = MakeLabel(swatch, {
                Text = name,
                Color = T.TextLow,
                Size = 9,
                Font = Enum.Font.Code,
                FrameSize = UDim2.new(1,0,0,14),
                Pos = UDim2.new(0,0,0,34),
                AlignX = Enum.TextXAlignment.Center,
            })

            swatches[name] = { btn = swatch, stroke = stroke }

            AddHover(swatch, T.Surface, T.SurfaceHover, T.Surface)

            swatch.MouseButton1Click:Connect(function()
                -- Reset outros
                for n, sw in pairs(swatches) do
                    Tween(sw.btn, { BackgroundColor3 = T.Surface, BackgroundTransparency = 0 }, 0.18)
                    sw.stroke.Color = T.Border
                end
                -- Ativar este
                Tween(swatch, { BackgroundColor3 = T.AccentDark, BackgroundTransparency = 0.7 }, 0.18)
                stroke.Color = T.Accent
                ApplyTheme(name)
                ShowToast("Tema: " .. name, "info", 2)
            end)
        end

        return { Element = grid }
    end

    -- ── Accent color picker row ──
    function api:AddAccentRow()
        local row = MakeFrame(scrollFrame, {
            BG = T.Surface,
            Size = UDim2.new(1,0,0,42),
            Z = 2,
        })
        row.LayoutOrder = nextOrder()
        MakeCorner(row, 10)
        MakeStroke(row, T.Border, 1, 0.5)
        MakePadding(row, 0, 10, 0, 12)

        local rowList = MakeList(row, 8, Enum.FillDirection.Horizontal)
        rowList.VerticalAlignment = Enum.VerticalAlignment.Center

        local lbl = MakeLabel(row, {
            Text = "Cor de Destaque",
            Color = T.TextMed,
            Size = 12,
            FrameSize = UDim2.new(0,140,1,0),
        })

        local preview = MakeFrame(row, {
            BG = T.Accent,
            Size = UDim2.new(0,22,0,22),
            Z = 3,
        })
        MakeCorner(preview, 11)
        MakeStroke(preview, T.BorderMed, 1, 0.3)

        local chooseFn = nil

        local resetBtn = MakeButton(row, {
            Text = "Reset",
            BG = T.SurfaceHover,
            Color = T.TextMed,
            Size = UDim2.new(0,54,0,26),
            TextSize = 10,
            Z = 3,
        })
        MakeCorner(resetBtn, 6)
        MakeStroke(resetBtn, T.Border, 1, 0.4)
        AddHover(resetBtn, T.SurfaceHover, T.Surface, T.SurfaceHover)

        resetBtn.MouseButton1Click:Connect(function()
            local baseAccent = THEMES[State.CurrentTheme].Accent
            preview.BackgroundColor3 = baseAccent
            ApplyTheme(State.CurrentTheme)
            ShowToast("Accent resetado!", "info", 2)
        end)

        return { Element = row, Preview = preview }
    end

    -- ── Sobre ──
    function api:AddAboutCard(opts)
        opts = opts or {}
        local card = MakeFrame(scrollFrame, {
            BG = T.Surface,
            Size = UDim2.new(1,0,0,80),
            Z = 2,
        })
        card.LayoutOrder = nextOrder()
        MakeCorner(card, 12)
        MakeStroke(card, T.Border, 1, 0.5)
        MakePadding(card, 14, 14, 14, 16)

        local topRow = MakeFrame(card, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,24),
            Z = 3,
        })

        local titleLbl = MakeLabel(topRow, {
            Text = opts.Title or "UILib v4.0",
            Color = T.TextHigh,
            Size = 13,
            Font = Enum.Font.GothamBold,
            FrameSize = UDim2.new(0.8,0,1,0),
        })

        local gemLbl = MakeLabel(topRow, {
            Text = "◈",
            Color = T.Accent,
            Size = 24,
            FrameSize = UDim2.new(0.2,0,1,0),
            Pos = UDim2.new(0.8,0,0,0),
            AlignX = Enum.TextXAlignment.Right,
        })
        gemLbl.TextTransparency = 0.6

        local buildLbl = MakeLabel(card, {
            Text = opts.Build or "Build 2026 · Made with ♥",
            Color = T.TextLow,
            Size = 10,
            Font = Enum.Font.Code,
            FrameSize = UDim2.new(1,0,0,16),
            Pos = UDim2.new(0,0,0,28),
        })

        local tagsLbl = MakeLabel(card, {
            Text = opts.Tags or "ColorPicker · SaveManager · Dialogs · MultiDropdown · Themes",
            Color = T.TextMuted,
            Size = 9,
            FrameSize = UDim2.new(1,0,0,16),
            Pos = UDim2.new(0,0,0,46),
            Wrap = true,
        })

        return { Element = card }
    end

    -- ── Expor o scrollFrame para uso avançado ──
    api.ScrollFrame = scrollFrame

    return api
end

-- ═══════════════════════════════════════════════════════════
-- JANELA PRINCIPAL — CreateWindow
-- ═══════════════════════════════════════════════════════════
function UILib:CreateWindow(opts)
    opts = opts or {}
    local title     = opts.Title     or "UILib"
    local version   = opts.Version   or "v4.0"
    local width     = opts.Width     or 860
    local height    = opts.Height    or 580
    local userName  = opts.UserName  or "User"
    local userRole  = opts.UserRole  or "Member"
    local theme     = opts.Theme     or "Default"

    ApplyTheme(theme)
    local T = State.Theme

    -- ── ScreenGui ──
    local gui = Instance.new("ScreenGui")
    gui.Name = "UILib_" .. title:gsub("%s","_")
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.DisplayOrder = 100
    gui.IgnoreGuiInset = true
    gui.Parent = PlayerGui

    -- ── Background layers ──
    local bgCanvas = MakeFrame(gui, {
        BG = T.Background,
        Size = UDim2.new(1,0,1,0),
        Z = 1,
    })
    bgCanvas.Name = "BG_Canvas"

    local grad = Instance.new("UIGradient")
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, T.Accent),
        ColorSequenceKeypoint.new(1, T.Background),
    })
    grad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.88),
        NumberSequenceKeypoint.new(1, 1),
    })
    grad.Rotation = 135
    grad.Parent = bgCanvas

    -- ── Main window frame ──
    local win = MakeFrame(gui, {
        BG = T.Background,
        Size = UDim2.new(0,width,0,height),
        Pos = UDim2.new(0.5,-width/2,0.5,-height/2),
        Z = 5,
    })
    win.Name = "Window"
    MakeCorner(win, 18)
    MakeStroke(win, T.BorderMed, 1, 0.35)

    -- Shadow
    local shadow = MakeFrame(gui, {
        BG = Color3.new(0,0,0),
        Size = UDim2.new(0,width+60,0,height+60),
        Pos = UDim2.new(0.5,-(width+60)/2,0.5,-(height+60)/2),
        Transparency = 0.55,
        Z = 4,
    })
    MakeCorner(shadow, 24)

    -- Entrance animation
    win.BackgroundTransparency = 1
    win.Position = UDim2.new(0.5,-width/2,0.5,-height/2 + 20)
    task.defer(function()
        TweenSpring(win, {
            BackgroundTransparency = 0,
            Position = UDim2.new(0.5,-width/2,0.5,-height/2),
        }, 0.5)
    end)

    -- ── Title Bar ──
    local titleBar = MakeFrame(win, {
        BG = T.TitleBar,
        Size = UDim2.new(1,0,0,48),
        Z = 6,
    })
    titleBar.Name = "TitleBar"
    local titleBarBottom = MakeFrame(win, {
        BG = T.Border,
        Size = UDim2.new(1,0,0,1),
        Pos = UDim2.new(0,0,0,48),
        Z = 7,
    })

    -- Traffic lights
    local function makeTrafficDot(color, xPos)
        local dot = MakeButton(titleBar, {
            Text = "",
            BG = color,
            Size = UDim2.new(0,12,0,12),
            Pos = UDim2.new(0,xPos,0.5,-6),
            Z = 8,
        })
        MakeCorner(dot, 6)
        return dot
    end

    local tdClose    = makeTrafficDot(Color3.fromRGB(255,95,87),  14)
    local tdMinimize = makeTrafficDot(Color3.fromRGB(254,188,46), 30)
    local tdExpand   = makeTrafficDot(Color3.fromRGB(40,200,64),  46)

    -- Logo mark
    local logoLbl = MakeLabel(titleBar, {
        Text = "◈",
        Color = T.Accent,
        Size = 18,
        Font = Enum.Font.GothamBold,
        FrameSize = UDim2.new(0,24,1,0),
        Pos = UDim2.new(0,70,0,0),
        AlignX = Enum.TextXAlignment.Center,
    })

    local titleLbl = MakeLabel(titleBar, {
        Text = title,
        Color = T.TextHigh,
        Size = 13,
        Font = Enum.Font.GothamBold,
        FrameSize = UDim2.new(0,140,1,0),
        Pos = UDim2.new(0,96,0,0),
    })

    local verLbl = MakeButton(titleBar, {
        Text = version,
        BG = T.Surface,
        Color = T.TextLow,
        Size = UDim2.new(0,40,0,20),
        Pos = UDim2.new(0,240,0.5,-10),
        TextSize = 10,
        Z = 7,
    })
    MakeCorner(verLbl, 5)
    MakeStroke(verLbl, T.Border, 1, 0.4)
    verLbl.AutoButtonColor = false

    -- Settings shortcut button
    local settingsBtn = MakeButton(titleBar, {
        Text = "⚙",
        BG = Color3.new(0,0,0),
        Transparency = 1,
        Color = T.TextLow,
        Size = UDim2.new(0,28,0,28),
        Pos = UDim2.new(1,-38,0.5,-14),
        TextSize = 14,
        Z = 7,
    })
    MakeCorner(settingsBtn, 7)

    -- ── Body: Sidebar + Content ──
    local body = MakeFrame(win, {
        BG = Color3.new(0,0,0),
        Transparency = 1,
        Size = UDim2.new(1,0,1,-74),
        Pos = UDim2.new(0,0,0,49),
        Z = 5,
    })

    -- ── Sidebar ──
    local sidebar = MakeFrame(body, {
        BG = T.Sidebar,
        Size = UDim2.new(0,158,1,0),
        Z = 6,
    })
    local sidebarRight = MakeFrame(body, {
        BG = T.Border,
        Size = UDim2.new(0,1,1,0),
        Pos = UDim2.new(0,158,0,0),
        Z = 7,
    })

    local sidebarScroll = MakeScrollFrame(sidebar, {
        Size = UDim2.new(1,0,1,-50),
        ScrollWidth = 0,
        Z = 7,
    })
    MakePadding(sidebarScroll, 8, 7, 8, 7)
    local sbList = MakeList(sidebarScroll, 2)

    -- Sidebar footer (user)
    local sbFooter = MakeFrame(sidebar, {
        BG = Color3.new(0,0,0),
        Transparency = 1,
        Size = UDim2.new(1,0,0,50),
        Pos = UDim2.new(0,0,1,-50),
        Z = 8,
    })
    local sbFooterTop = MakeFrame(sbFooter, {
        BG = T.Border,
        Size = UDim2.new(1,0,0,1),
        Z = 8,
    })

    local userBtn = MakeButton(sbFooter, {
        Text = "",
        BG = Color3.new(0,0,0),
        Transparency = 1,
        Size = UDim2.new(1,-14,0,38),
        Pos = UDim2.new(0,7,0,6),
        Z = 8,
    })
    MakeCorner(userBtn, 8)
    AddHover(userBtn, Color3.new(0,0,0), T.Surface, Color3.new(0,0,0))

    local avatarFrame = MakeFrame(userBtn, {
        BG = T.Accent,
        Size = UDim2.new(0,24,0,24),
        Pos = UDim2.new(0,6,0.5,-12),
        Z = 9,
    })
    MakeCorner(avatarFrame, 12)
    local avatarGrad = Instance.new("UIGradient")
    avatarGrad.Color = ColorSequence.new(T.Accent, T.AccentDark)
    avatarGrad.Rotation = 135
    avatarGrad.Parent = avatarFrame

    local avatarLbl = MakeLabel(avatarFrame, {
        Text = string.upper(string.sub(userName, 1, 1)),
        Color = Color3.new(1,1,1),
        Size = 10,
        Font = Enum.Font.GothamBold,
        FrameSize = UDim2.new(1,0,1,0),
        AlignX = Enum.TextXAlignment.Center,
    })

    local userNameLbl = MakeLabel(userBtn, {
        Text = userName,
        Color = T.TextMed,
        Size = 11,
        Font = Enum.Font.GothamSemibold,
        FrameSize = UDim2.new(1,-38,0,16),
        Pos = UDim2.new(0,36,0,5),
    })
    local userRoleLbl = MakeLabel(userBtn, {
        Text = userRole,
        Color = T.TextMuted,
        Size = 9,
        Font = Enum.Font.Code,
        FrameSize = UDim2.new(1,-38,0,13),
        Pos = UDim2.new(0,36,0,20),
    })

    -- ── Content area ──
    local contentArea = MakeFrame(body, {
        BG = Color3.new(0,0,0),
        Transparency = 1,
        Size = UDim2.new(1,-159,1,0),
        Pos = UDim2.new(0,159,0,0),
        Z = 5,
    })

    -- ── Status bar ──
    local statusBar = MakeFrame(win, {
        BG = T.StatusBar,
        Size = UDim2.new(1,0,0,24),
        Pos = UDim2.new(0,0,1,-24),
        Z = 9,
    })
    local statusTop = MakeFrame(statusBar, {
        BG = T.Border,
        Size = UDim2.new(1,0,0,1),
        Z = 10,
    })
    MakePadding(statusBar, 0, 14, 0, 14)

    local sDotGreen = MakeFrame(statusBar, {
        BG = T.Success,
        Size = UDim2.new(0,6,0,6),
        Pos = UDim2.new(0,0,0.5,-3),
        Z = 10,
    })
    MakeCorner(sDotGreen, 3)

    local sConnLbl = MakeLabel(statusBar, {
        Text = "  Conectado",
        Color = T.TextMuted,
        Size = 9,
        Font = Enum.Font.Code,
        FrameSize = UDim2.new(0,90,1,0),
        Pos = UDim2.new(0,4,0,0),
    })

    local sDotYellow = MakeFrame(statusBar, {
        BG = T.Warning,
        Size = UDim2.new(0,6,0,6),
        Pos = UDim2.new(0,100,0.5,-3),
        Z = 10,
    })
    MakeCorner(sDotYellow, 3)

    local sPingLbl = MakeLabel(statusBar, {
        Text = "Ping: 42ms",
        Color = T.TextMuted,
        Size = 9,
        Font = Enum.Font.Code,
        FrameSize = UDim2.new(0,80,1,0),
        Pos = UDim2.new(0,110,0,0),
    })

    local sSaveLbl = MakeLabel(statusBar, {
        Text = "● Salvo",
        Color = T.Success,
        Size = 9,
        Font = Enum.Font.Code,
        FrameSize = UDim2.new(0,70,1,0),
        Pos = UDim2.new(0,196,0,0),
    })

    local sVerLbl = MakeLabel(statusBar, {
        Text = title .. " " .. version,
        Color = T.TextMuted,
        Size = 9,
        Font = Enum.Font.Code,
        FrameSize = UDim2.new(0,200,1,0),
        Pos = UDim2.new(1,-200,0,0),
        AlignX = Enum.TextXAlignment.Right,
    })

    -- Ping pulse animation
    task.spawn(function()
        while win.Parent do
            local fp = 38 + math.random(-8, 8)
            sPingLbl.Text = "Ping: " .. fp .. "ms"
            task.wait(2)
        end
    end)

    -- ── Status dot pulse ──
    task.spawn(function()
        while win.Parent do
            Tween(sDotGreen,  { BackgroundTransparency = 0.5 }, 1)
            Tween(sDotYellow, { BackgroundTransparency = 0.5 }, 1)
            task.wait(1)
            Tween(sDotGreen,  { BackgroundTransparency = 0 }, 1)
            Tween(sDotYellow, { BackgroundTransparency = 0 }, 1)
            task.wait(1)
        end
    end)

    -- ── Resize handle ──
    local resizeHandle = MakeButton(win, {
        Text = "⊿",
        BG = Color3.new(0,0,0),
        Transparency = 1,
        Color = T.Accent,
        Size = UDim2.new(0,22,0,22),
        Pos = UDim2.new(1,-24,1,-26),
        TextSize = 12,
        Z = 15,
    })
    resizeHandle.TextTransparency = 0.5
    resizeHandle.MouseEnter:Connect(function()
        Tween(resizeHandle, { TextTransparency = 0.1 }, 0.15)
    end)
    resizeHandle.MouseLeave:Connect(function()
        Tween(resizeHandle, { TextTransparency = 0.5 }, 0.15)
    end)

    -- ── DRAG ──
    local isDragging = false
    local dragStart, startPos

    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = true
            dragStart  = input.Position
            startPos   = win.Position
        end
    end)
    titleBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            win.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
            shadow.Position = UDim2.new(
                win.Position.X.Scale,
                win.Position.X.Offset - 30,
                win.Position.Y.Scale,
                win.Position.Y.Offset - 30
            )
        end
    end)

    -- ── RESIZE ──
    local isResizing = false
    local resizeStart, resizeStartSize

    resizeHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isResizing = true
            resizeStart = input.Position
            resizeStartSize = win.AbsoluteSize
        end
    end)
    resizeHandle.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isResizing = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if isResizing and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - resizeStart
            local newW = math.max(480, resizeStartSize.X + delta.X)
            local newH = math.max(300, resizeStartSize.Y + delta.Y)
            win.Size = UDim2.new(0, newW, 0, newH)
            shadow.Size = UDim2.new(0, newW+60, 0, newH+60)
        end
    end)

    -- ── TABS state ──
    local tabs    = {}  -- { id = { btn, panel, locked } }
    local panels  = {}  -- { id = panelAPI }
    local activeTab = nil
    local minimized = false
    local storedH   = height

    -- ── Add tab ──
    local function addTab(tabOpts)
        tabOpts = tabOpts or {}
        local id      = tabOpts.Id     or tostring(math.random(1e6))
        local label   = tabOpts.Label  or "Tab"
        local icon    = tabOpts.Icon   or "◉"
        local locked  = tabOpts.Locked or false
        local badge   = tabOpts.Badge

        -- Section label check
        if tabOpts.Section then
            local secLbl = MakeLabel(sidebarScroll, {
                Text = string.upper(tabOpts.Section),
                Color = T.TextMuted,
                Size = 8,
                Font = Enum.Font.Code,
                FrameSize = UDim2.new(1,0,0,18),
            })
            secLbl.LayoutOrder = #tabs * 2
        end

        -- Tab button
        local tabBtn = MakeButton(sidebarScroll, {
            Text = "",
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,0,34),
            Z = 8,
        })
        tabBtn.LayoutOrder = #tabs * 2 + 1
        MakeCorner(tabBtn, 9)

        -- Active bar
        local activeBar = MakeFrame(tabBtn, {
            BG = T.Accent,
            Size = UDim2.new(0,3,0,0),
            Pos = UDim2.new(0,0,0.5,0),
            Z = 9,
        })
        MakeCorner(activeBar, 2)

        -- Icon
        local icoLbl = MakeLabel(tabBtn, {
            Text = icon,
            Color = locked and T.TextMuted or T.TextMuted,
            Size = 13,
            FrameSize = UDim2.new(0,28,1,0),
            Pos = UDim2.new(0,6,0,0),
            AlignX = Enum.TextXAlignment.Center,
        })

        -- Label
        local tabLbl = MakeLabel(tabBtn, {
            Text = label .. (locked and " 🔒" or ""),
            Color = locked and T.TextMuted or T.TextLow,
            Size = 11,
            Font = Enum.Font.GothamMedium,
            FrameSize = UDim2.new(1,-36,1,0),
            Pos = UDim2.new(0,30,0,0),
        })

        -- Badge
        if badge then
            local bdg = MakeButton(tabBtn, {
                Text = badge,
                BG = T.Accent,
                Color = Color3.new(1,1,1),
                Size = UDim2.new(0,30,0,16),
                Pos = UDim2.new(1,-34,0.5,-8),
                TextSize = 8,
                Z = 9,
            })
            MakeCorner(bdg, 4)
            bdg.AutoButtonColor = false
        end

        -- Panel frame (hidden by default)
        local panelFrame = MakeFrame(contentArea, {
            BG = Color3.new(0,0,0),
            Transparency = 1,
            Size = UDim2.new(1,0,1,0),
            Z = 6,
        })
        panelFrame.Visible = false

        local panelAPI = CreatePanelAPI(panelFrame, T)

        tabs[id]   = { btn = tabBtn, activeBar = activeBar, icoLbl = icoLbl, tabLbl = tabLbl, panel = panelFrame, locked = locked }
        panels[id] = panelAPI

        if not locked then
            AddHover(tabBtn, Color3.new(0,0,0), T.SurfaceHover, Color3.new(0,0,0))
            tabBtn.MouseButton1Click:Connect(function()
                winAPI.SwitchTab(id)
            end)
        end

        return panelAPI
    end

    -- ── Switch tab ──
    local function switchTab(id)
        if not tabs[id] then return end
        if tabs[id].locked then return end

        -- Deactivate all
        for tid, tab in pairs(tabs) do
            if tid ~= id then
                Tween(tab.btn, { BackgroundTransparency = 1, BackgroundColor3 = Color3.new(0,0,0) }, 0.15)
                Tween(tab.activeBar, { Size = UDim2.new(0,3,0,0), Position = UDim2.new(0,0,.5,0) }, 0.2, Enum.EasingStyle.Back)
                Tween(tab.icoLbl, { TextColor3 = T.TextMuted }, 0.15)
                Tween(tab.tabLbl, { TextColor3 = T.TextLow }, 0.15)
                tab.panel.Visible = false
            end
        end

        -- Activate target
        local target = tabs[id]
        Tween(target.btn, { BackgroundTransparency = 0.88, BackgroundColor3 = T.SurfaceHover }, 0.18)
        TweenSpring(target.activeBar, { Size = UDim2.new(0,3,0.55,0), Position = UDim2.new(0,0,.225,0) }, 0.3)
        Tween(target.icoLbl, { TextColor3 = T.Accent }, 0.18)
        Tween(target.tabLbl, { TextColor3 = T.TextHigh }, 0.18)
        target.panel.Visible = true

        activeTab = id
    end

    -- ── Traffic lights ──
    tdClose.MouseButton1Click:Connect(function()
        ShowDialog({
            Title   = "Fechar UI",
            Message = "Tem certeza que deseja fechar a UI?",
            Kind    = "danger",
            Buttons = {
                { Label = "Cancelar", Variant = "", Callback = nil },
                { Label = "Fechar",   Variant = "danger", Callback = function()
                    Tween(win,    { BackgroundTransparency = 1, Position = UDim2.new(0.5,-width/2,0.5,-height/2+20) }, 0.25)
                    Tween(shadow, { BackgroundTransparency = 1 }, 0.25)
                    task.wait(0.28)
                    gui:Destroy()
                    if ToastGui then ToastGui:Destroy() end
                end },
            },
        })
    end)

    tdMinimize.MouseButton1Click:Connect(function()
        minimized = not minimized
        if minimized then
            storedH = win.AbsoluteSize.Y
            Tween(win, { Size = UDim2.new(0, win.AbsoluteSize.X, 0, 48) }, 0.3, Enum.EasingStyle.Quad)
            body.Visible = false
            statusBar.Visible = false
        else
            body.Visible = true
            statusBar.Visible = true
            Tween(win, { Size = UDim2.new(0, win.AbsoluteSize.X, 0, storedH) }, 0.3, Enum.EasingStyle.Back)
        end
    end)

    tdExpand.MouseButton1Click:Connect(function()
        Tween(win, { Size = UDim2.new(0,width,0,height), Position = UDim2.new(0.5,-width/2,0.5,-height/2) }, 0.3, Enum.EasingStyle.Back)
    end)

    settingsBtn.MouseButton1Click:Connect(function()
        switchTab("settings")
    end)
    settingsBtn.MouseEnter:Connect(function()
        Tween(settingsBtn, { TextTransparency = 0, BackgroundTransparency = 0.8 }, 0.15)
    end)
    settingsBtn.MouseLeave:Connect(function()
        Tween(settingsBtn, { TextTransparency = 0, BackgroundTransparency = 1 }, 0.15)
    end)

    -- ── Theme change callback ──
    OnThemeChange(function(newT)
        -- Update UI colors (principais)
        win.BackgroundColor3        = newT.Background
        titleBar.BackgroundColor3   = newT.TitleBar
        statusBar.BackgroundColor3  = newT.StatusBar
        sidebar.BackgroundColor3    = newT.Sidebar
        bgCanvas.BackgroundColor3   = newT.Background
        logoLbl.TextColor3          = newT.Accent
        sSaveLbl.TextColor3         = newT.Success
    end)

    -- ── Public Window API ──
    winAPI = {
        Gui         = gui,
        Window      = win,

        AddSection = function(self, text)
            local secLbl = MakeLabel(sidebarScroll, {
                Text = string.upper(text),
                Color = T.TextMuted,
                Size = 8,
                Font = Enum.Font.Code,
                FrameSize = UDim2.new(1,0,0,18),
            })
            secLbl.LayoutOrder = #tabs * 2 - 1
            return self
        end,

        AddTab = function(self, tabOpts)
            return addTab(tabOpts)
        end,

        GetPanel = function(self, id)
            return panels[id]
        end,

        SwitchTab = function(id)
            switchTab(id)
        end,

        SetPing = function(self, ms)
            sPingLbl.Text = "Ping: " .. tostring(ms) .. "ms"
        end,

        SetSaveStatus = function(self, saved)
            if saved then
                sSaveLbl.Text = "● Salvo"
                sSaveLbl.TextColor3 = T.Success
            else
                sSaveLbl.Text = "● Não salvo"
                sSaveLbl.TextColor3 = T.Warning
            end
        end,

        SetTheme = function(self, name)
            ApplyTheme(name)
        end,

        Toast = function(self, message, kind, duration)
            ShowToast(message, kind, duration)
        end,

        Dialog = function(self, opts)
            return ShowDialog(opts)
        end,

        Close = function(self)
            Tween(win, { BackgroundTransparency = 1, Position = UDim2.new(0.5,-width/2,0.5,-height/2+20) }, 0.25)
            task.wait(0.28)
            gui:Destroy()
        end,
    }

    -- Criar toast container
    CreateToastContainer()

    -- Boot toast
    task.delay(0.6, function()
        ShowToast(title .. " carregado! 🎉", "success", 4)
    end)

    return winAPI
end

-- ═══════════════════════════════════════════════════════════
-- DEMONSTRAÇÃO COMPLETA (executa automaticamente)
-- ═══════════════════════════════════════════════════════════
task.defer(function()

    local win = UILib:CreateWindow({
        Title    = "Claude UI",
        Version  = "v4.0.0",
        Width    = 860,
        Height   = 580,
        UserName = "ClaudeUser",
        UserRole = "Admin",
        Theme    = "Default",
    })

    -- ── HOME ──
    win:AddSection("Main")
    local homePanel = win:AddTab({ Id = "home", Label = "Home", Icon = "⌂", Section = "Main" })

    homePanel:SetHeader({
        Icon        = "⌂",
        Title       = "Home",
        Description = "Bem-vindo ao Claude UI v4",
    })

    -- Clock + greeting
    local clockLbl = homePanel:AddText("...")
    task.spawn(function()
        while clockLbl.Parent do
            local h = tonumber(os.date("%H"))
            local greet = h < 6 and "Vai dormir," or h < 12 and "Bom dia," or h < 18 and "Boa tarde," or "Boa noite,"
            clockLbl.Text = greet .. " ClaudeUser!  ·  " .. os.date("%H:%M:%S") .. "  ·  " .. os.date("%d/%m/%Y")
            task.wait(1)
        end
    end)

    -- Stats
    local uptime = 0
    local statsGrid = homePanel:AddStatsGrid({
        { Label = "Ping",     Value = "42",     Accent = true,  Sub = "ms latência" },
        { Label = "Players",  Value = "12/20",  Accent = false, Sub = "no servidor" },
        { Label = "Executor", Value = "Synapse", Accent = false, Sub = "✓ Suportado" },
        { Label = "Uptime",   Value = "0s",     Accent = true,  Sub = "sessão" },
    })
    task.spawn(function()
        while true do
            task.wait(1)
            uptime += 1
            local val = uptime >= 3600 and (math.floor(uptime/3600) .. "h") or uptime >= 60 and (math.floor(uptime/60) .. "m" .. (uptime%60) .. "s") or (uptime .. "s")
            statsGrid.SetValue(4, val)
        end
    end)

    -- Changelog + Friends
    homePanel:AddTwoColCards(
        {
            Icon = "◷", Title = "Changelog",
            Build = function(parent)
                local list = CreatePanelAPI(parent, State.Theme)
                list:AddChangelog({
                    { Title = "v4.0 — Ultimate",     Date = "21/02/2026", Description = "ColorPicker, SaveManager, Dialogs, MultiDropdown, ResizeHandle, Temas." },
                    { Title = "v3.0 — HTML Rewrite", Date = "10/02/2026", Description = "Migração para HTML com acrylic e tema Claude completo." },
                    { Title = "v2.0 — Lua Base",     Date = "05/01/2026", Description = "Versão original em Lua para Roblox." },
                })
            end,
        },
        {
            Icon = "◑", Title = "Amigos",
            Build = function(parent)
                local subAPI = CreatePanelAPI(parent, State.Theme)
                subAPI:AddStatsGrid({
                    { Label = "Server", Value = "2",  Accent = true  },
                    { Label = "Online", Value = "5",  Accent = false },
                    { Label = "Offline",Value = "11", Accent = false },
                    { Label = "Total",  Value = "18", Accent = false },
                })
            end,
        }
    )

    homePanel:AddDiscordBanner({
        Invite   = "discord.gg/meuserver",
        Title    = "Servidor do Discord",
        Subtitle = "Suporte, novidades e updates",
    })

    -- ── PLAYER ──
    local playerPanel = win:AddTab({ Id = "player", Label = "Player", Icon = "👤" })

    playerPanel:SetHeader({ Icon = "👤", Title = "Player", Description = "Controle de movimento e física" })

    local saveBar = playerPanel:AddSaveBar({
        OnSave = function()
            saveBar.SetClean()
            win:SetSaveStatus(true)
            ShowToast("Configurações salvas!", "success", 2)
        end,
        OnReset = function()
            ShowDialog({
                Title   = "Resetar Configurações",
                Message = "Todos os valores serão resetados para o padrão.",
                Kind    = "confirm",
                Buttons = {
                    { Label = "Cancelar", Variant = "",      Callback = nil },
                    { Label = "Resetar",  Variant = "danger", Callback = function()
                        speedSld.SetValue(16)
                        jumpSld.SetValue(7)
                        noclipTgl.SetValue(false)
                        infjumpTgl.SetValue(false)
                        saveBar.SetDirty()
                        win:SetSaveStatus(false)
                        ShowToast("Valores resetados!", "info")
                    end },
                },
            })
        end,
    })

    playerPanel:AddLabel("Movimento")

    local speedSld = playerPanel:AddSlider({
        Id = "speed", Label = "Velocidade", Min = 16, Max = 200, Value = 16,
        OnChange = function(v)
            saveBar.SetDirty()
            win:SetSaveStatus(false)
        end,
    })

    local jumpSld = playerPanel:AddSlider({
        Id = "jump", Label = "Altura do Pulo", Min = 7, Max = 100, Value = 7,
        OnChange = function(v)
            saveBar.SetDirty()
            win:SetSaveStatus(false)
        end,
    })

    playerPanel:AddSeparator()
    playerPanel:AddLabel("Físicas")

    local noclipTgl = playerPanel:AddToggle({
        Id = "noclip", Label = "NoClip", Icon = "⊘",
        OnChange = function(v)
            saveBar.SetDirty()
        end,
    })

    local infjumpTgl = playerPanel:AddToggle({
        Id = "infjump", Label = "Infinite Jump", Icon = "↑",
        OnChange = function(v)
            saveBar.SetDirty()
        end,
    })

    playerPanel:AddToggle({
        Id = "fly", Label = "Fly (Locked)", Icon = "✈", Locked = true,
    })

    playerPanel:AddSeparator()
    playerPanel:AddLabel("Ações")

    playerPanel:AddButtonRow({
        {
            Label = "Resetar", Variant = "default",
            Callback = function()
                speedSld.SetValue(16)
                jumpSld.SetValue(7)
                noclipTgl.SetValue(false)
                infjumpTgl.SetValue(false)
                saveBar.SetDirty()
                ShowToast("Valores resetados", "info")
            end,
        },
        {
            Label = "Ir ao Spawn", Variant = "primary",
            Callback = function()
                ShowDialog({
                    Title   = "Teletransporte",
                    Message = "Escolha o destino.",
                    Kind    = "info",
                    Buttons = {
                        { Label = "Cancelar", Variant = "",       Callback = nil },
                        { Label = "Spawn",    Variant = "",       Callback = function() ShowToast("Teletransportando para Spawn!", "success") end },
                        { Label = "Waypoint", Variant = "primary",Callback = function() ShowToast("Teletransportando para Waypoint!", "success") end },
                    },
                })
            end,
        },
    })

    playerPanel:AddButton({
        Label = "Speed Hack (Locked)", Locked = true,
    })

    -- ── VISUAL ──
    local visualPanel = win:AddTab({ Id = "visual", Label = "Visual", Icon = "◉" })

    visualPanel:SetHeader({ Icon = "◉", Title = "Visual", Description = "ESP, câmera e overlays" })
    visualPanel:AddLabel("ESP")

    visualPanel:AddToggle({ Id = "esp",   Label = "ESP Jogadores", Icon = "⊞" })
    visualPanel:AddToggle({ Id = "names", Label = "Mostrar Nomes", Icon = "≡", Value = true })

    visualPanel:AddSeparator()
    visualPanel:AddLabel("Cor do ESP")

    visualPanel:AddColorPicker({
        Label    = "Selecione a cor do ESP",
        Value    = Color3.fromRGB(255,80,80),
        OnChange = function(col)
            ShowToast("Cor do ESP atualizada", "info", 1.5)
        end,
    })

    visualPanel:AddSeparator()
    visualPanel:AddLabel("Câmera")

    visualPanel:AddSlider({ Id = "fov", Label = "FOV", Min = 60, Max = 120, Value = 70 })

    visualPanel:AddSeparator()
    visualPanel:AddLabel("Tags a mostrar — Multi-select")

    visualPanel:AddMultiDropdown({
        Id     = "esp_tags",
        Label  = "Tags do ESP",
        Items  = {
            { Value = "nome",      Label = "Nome" },
            { Value = "vida",      Label = "Vida" },
            { Value = "distancia", Label = "Distância" },
            { Value = "time",      Label = "Time" },
            { Value = "arma",      Label = "Arma" },
        },
        Values = {},
    })

    -- ── AIMBOT ──
    local aimbotPanel = win:AddTab({ Id = "aimbot", Label = "Aimbot", Icon = "◎", Badge = "HOT" })

    aimbotPanel:SetHeader({ Icon = "◎", Title = "Aimbot", Description = "Assistência de mira avançada" })
    aimbotPanel:AddLabel("Controles")

    aimbotPanel:AddToggle({ Id = "aimbot_on",  Label = "Aimbot",     Icon = "◎" })
    aimbotPanel:AddToggle({ Id = "silentaim",  Label = "Silentaim",  Icon = "∿" })

    aimbotPanel:AddSeparator()
    aimbotPanel:AddLabel("Configurações")

    aimbotPanel:AddSlider({ Id = "smooth", Label = "Suavidade",     Min = 1,  Max = 20,  Value = 5  })
    aimbotPanel:AddSlider({ Id = "afov",   Label = "FOV do Aimbot", Min = 10, Max = 300, Value = 120 })

    aimbotPanel:AddSeparator()
    aimbotPanel:AddLabel("Alvos — MultiDropdown")

    aimbotPanel:AddMultiDropdown({
        Id     = "hitboxes",
        Label  = "Hitboxes Alvo",
        Items  = {
            { Value = "head",  Label = "Cabeça" },
            { Value = "torso", Label = "Tronco" },
            { Value = "arms",  Label = "Braços" },
            { Value = "legs",  Label = "Pernas" },
        },
        Values = { "head" },
    })

    aimbotPanel:AddLabel("Modo")

    aimbotPanel:AddDropdown({
        Id    = "amode",
        Label = "Modo de Mira",
        Items = {
            { Value = "mouse",  Label = "Mouse (padrão)" },
            { Value = "toggle", Label = "Teclado (Toggle)" },
            { Value = "always", Label = "Sempre ativo" },
        },
        Value = "mouse",
    })

    -- ── MISC ──
    win:AddSection("System")
    local miscPanel = win:AddTab({ Id = "misc", Label = "Misc", Icon = "≡", Section = "System" })

    miscPanel:SetHeader({ Icon = "≡", Title = "Misc", Description = "Utilitários, dialogs e comandos" })
    miscPanel:AddLabel("Dialogs")

    miscPanel:AddButtonRow({
        { Label = "Dialog Confirmar", Variant = "default", Callback = function()
            ShowDialog({
                Title="Confirmar Ação", Message="Você tem certeza que deseja realizar esta ação?", Kind="confirm",
                Buttons={ {Label="Cancelar",Variant=""}, {Label="Confirmar",Variant="primary",Callback=function() ShowToast("Confirmado!","success") end} },
            })
        end },
        { Label = "Dialog Perigo", Variant = "danger", Callback = function()
            ShowDialog({
                Title="Ação Perigosa", Message="Esta operação irá encerrar o script. Deseja continuar?", Kind="danger",
                Buttons={ {Label="Cancelar",Variant=""}, {Label="Executar",Variant="danger",Callback=function() ShowToast("Ação perigosa executada!","error") end} },
            })
        end },
    })

    miscPanel:AddButtonRow({
        { Label = "Dialog Info", Variant = "default", Callback = function()
            ShowDialog({
                Title="Informação", Message="Claude UI v4.0.0. Visite nosso Discord para updates.", Kind="info",
                Buttons={ {Label="Entendido",Variant="primary"} },
            })
        end },
        { Label = "Dialog 3 Botões", Variant = "default", Callback = function()
            ShowDialog({
                Title="Escolha", Message="Como deseja prosseguir com esta configuração?", Kind="success",
                Buttons={
                    {Label="Opção 1",Variant="",Callback=function() ShowToast("Opção 1","info") end},
                    {Label="Opção 2",Variant="",Callback=function() ShowToast("Opção 2","info") end},
                    {Label="Opção 3",Variant="primary",Callback=function() ShowToast("Opção 3","success") end},
                },
            })
        end },
    })

    miscPanel:AddSeparator()
    miscPanel:AddLabel("Notificações")

    miscPanel:AddButtonRow({
        { Label = "✓ OK",   Variant = "default", Callback = function() ShowToast("Operação realizada!", "success") end },
        { Label = "⚠ Warn", Variant = "default", Callback = function() ShowToast("Anticheat detectado!", "warning") end },
        { Label = "✕ Err",  Variant = "danger",  Callback = function() ShowToast("Erro fatal!", "error") end },
        { Label = "ℹ Info", Variant = "default", Callback = function() ShowToast("Info do sistema", "info") end },
    })

    miscPanel:AddSeparator()
    miscPanel:AddLabel("Comando")

    miscPanel:AddInput({
        Id          = "cmd",
        Placeholder = "Digite um comando...",
        Icon        = "›",
        OnEnter     = function(v)
            if v ~= "" then
                ShowToast("Cmd: " .. v, "info")
            end
        end,
    })

    miscPanel:AddSeparator()

    miscPanel:AddButtonRow({
        { Label = "↺ Recarregar", Variant = "default", Callback = function() ShowToast("Recarregando...", "warning") end },
        { Label = "✕ Fechar UI",  Variant = "danger",  Callback = function()
            ShowDialog({
                Title="Fechar UI", Message="Tem certeza?", Kind="danger",
                Buttons={ {Label="Cancelar"}, {Label="Fechar",Variant="danger",Callback=function() win:Close() end} },
            })
        end },
    })

    -- ── SETTINGS ──
    local settingsPanel = win:AddTab({ Id = "settings", Label = "Settings", Icon = "⚙" })

    settingsPanel:SetHeader({ Icon = "⚙", Title = "Settings", Description = "Temas, aparência e preferências" })
    settingsPanel:AddLabel("Tema")

    settingsPanel:AddThemeGrid({"Default","Light","Neon","Rose","Blue"})

    settingsPanel:AddAccentRow()

    settingsPanel:AddSeparator()
    settingsPanel:AddLabel("Interface")

    settingsPanel:AddToggle({
        Id = "animations", Label = "Animações", Icon = "◌", Value = true,
        OnChange = function(v)
            State.Animations = v
        end,
    })

    settingsPanel:AddToggle({
        Id = "noise_toggle", Label = "Noise Texture", Icon = "⊡", Value = true,
        OnChange = function(v)
            -- Noise é decorativa — sem efeito real no Roblox
            ShowToast("Noise texture " .. (v and "ativada" or "desativada"), "info", 2)
        end,
    })

    settingsPanel:AddSeparator()
    settingsPanel:AddLabel("Save Manager")

    settingsPanel:AddSaveBar({
        OnReset = function()
            ShowDialog({
                Title="Resetar Tudo", Message="Todas as configurações serão resetadas.", Kind="confirm",
                Buttons={
                    {Label="Cancelar",Variant=""},
                    {Label="Resetar Tudo",Variant="danger",Callback=function()
                        ApplyTheme("Default")
                        ShowToast("Configurações resetadas!", "success")
                    end},
                },
            })
        end,
        OnSave = function()
            ShowToast("Config exportada!", "success", 2.5)
        end,
    })

    settingsPanel:AddSeparator()
    settingsPanel:AddLabel("Sobre")

    settingsPanel:AddAboutCard({
        Title = "Claude UI v4.0",
        Build = "Build 2026.02.21 · Made by Claude (Anthropic)",
        Tags  = "ColorPicker · SaveManager · Dialogs · MultiDropdown · ResizeHandle · Temas · Locked Components",
    })

    -- ── Activar tab inicial ──
    win.SwitchTab("home")

end)

return UILib
