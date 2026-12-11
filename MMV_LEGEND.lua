-- MMV LEGEND V2.0
-- Mobile-friendly black/red GUI demo.
-- This file creates the interface only. It does not include cheats,
-- Silent Aim, ESP through exploits, remote-event firing, or anti-cheat bypasses.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove an older copy
local old = playerGui:FindFirstChild("MMV_LEGEND")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "MMV_LEGEND"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 50
gui.Parent = playerGui

local RED = Color3.fromRGB(235, 35, 42)

local DARK = Color3.fromRGB(15, 15, 18)
local PANEL = Color3.fromRGB(25, 25, 30)
local MUTED = Color3.fromRGB(165, 165, 175)
local WHITE = Color3.fromRGB(245, 245, 248)

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = parent
    return c
end

local function stroke(parent, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or RED
    s.Thickness = thickness or 1.5
    s.Parent = parent
    return s
end

local function tween(object, duration, properties)
    local t = TweenService:Create(
        object,
        TweenInfo.new(duration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    )
    t:Play()
    return t
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(370, 300)
main.Position = UDim2.new(0.5, -185, 0.5, -150)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 14)
stroke(main, RED, 2)

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = Color3.fromRGB(38, 17, 20)
header.BorderSizePixel = 0
header.Parent = main
corner(header, 12)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(14, 0)
title.Size = UDim2.new(1, -160, 1, 0)
title.Font = Enum.Font.GothamBold
title.Text = "MMV LEGEND"
title.TextColor3 = RED
title.TextSize = 19
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local function headerButton(text, x, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(32, 30)
    b.Position = UDim2.new(1, x, 0, 9)
    b.BackgroundColor3 = color or Color3.fromRGB(75, 28, 32)
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 17
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = false
    b.Parent = header
    corner(b, 8)
    return b
end

local minimizeButton = headerButton("—", -112)
local resizeButton = headerButton("□", -74)
local closeButton = headerButton("×", -36, Color3.fromRGB(145, 30, 36))

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(10, 58)
sidebar.Size = UDim2.new(0, 112, 1, -68)
sidebar.BackgroundColor3 = PANEL
sidebar.BorderSizePixel = 0
sidebar.Parent = main
corner(sidebar, 10)

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 7)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 9)
sidePadding.PaddingLeft = UDim.new(0, 7)
sidePadding.PaddingRight = UDim.new(0, 7)
sidePadding.Parent = sidebar

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(132, 58)
content.Size = UDim2.new(1, -142, 1, -68)
content.BackgroundColor3 = PANEL
content.BorderSizePixel = 0
content.Parent = main
corner(content, 10)

local pageTitle = Instance.new("TextLabel")
pageTitle.Position = UDim2.fromOffset(13, 10)
pageTitle.Size = UDim2.new(1, -26, 0, 26)
pageTitle.BackgroundTransparency = 1
pageTitle.Font = Enum.Font.GothamBold
pageTitle.Text = "HOME"
pageTitle.TextColor3 = WHITE
pageTitle.TextSize = 16
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Parent = content

local pageDescription = Instance.new("TextLabel")
pageDescription.Position = UDim2.fromOffset(13, 39)
pageDescription.Size = UDim2.new(1, -26, 0, 36)
pageDescription.BackgroundTransparency = 1
pageDescription.Font = Enum.Font.Gotham
pageDescription.Text = "Выбери раздел слева."
pageDescription.TextColor3 = MUTED
pageDescription.TextSize = 12
pageDescription.TextWrapped = true
pageDescription.TextXAlignment = Enum.TextXAlignment.Left
pageDescription.TextYAlignment = Enum.TextYAlignment.Top
pageDescription.Parent = content

local status = Instance.new("TextLabel")
status.Position = UDim2.new(0, 13, 1, -34)
status.Size = UDim2.new(1, -26, 0, 22)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.Text = "Интерфейс загружен"
status.TextColor3 = RED
status.TextSize = 11
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = content

local pages = {
    HOME = "MMV LEGEND V2.0\nМобильный интерфейс в чёрно-красном стиле.",
    ESP = "Раздел визуальных настроек.\nИгровой ESP-функционал здесь не реализован.",
    AIM = "Настройки интерфейса прицеливания.\nАвтоматическое наведение не включено.",
    SKINS = "Кастомизация внешнего вида через функции, разрешённые самой игрой.",
    SHIFT = "Настройки собственного визуального Shift Lock.\nИгровая камера не изменяется этим демо.",
    MISC = "Дополнительные настройки и управление окном."
}

local function showPage(name)
    pageTitle.Text = name
    pageDescription.Text = pages[name] or "Раздел"
    status.Text = "Открыт раздел: " .. name
    pageDescription.TextTransparency = 1
    tween(pageDescription, 0.2, {TextTransparency = 0})
end

local tabs = {"HOME", "ESP", "AIM", "SKINS", "SHIFT", "MISC"}
for index, name in ipairs(tabs) do
    local tab = Instance.new("TextButton")
    tab.Name = name .. "Tab"
    tab.Size = UDim2.new(1, 0, 0, 32)
    tab.BackgroundColor3 = name == "HOME" and Color3.fromRGB(105, 27, 33) or Color3.fromRGB(38, 38, 44)
    tab.Text = name
    tab.TextColor3 = WHITE
    tab.TextSize = 11
    tab.Font = Enum.Font.GothamBold
    tab.AutoButtonColor = false
    tab.LayoutOrder = index
    tab.Parent = sidebar
    corner(tab, 7)

    tab.Activated:Connect(function()
        for _, child in ipairs(sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                tween(child, 0.15, {
                    BackgroundColor3 = Color3.fromRGB(38, 38, 44)
                })
            end
        end
        tween(tab, 0.15, {BackgroundColor3 = Color3.fromRGB(105, 27, 33)})
        showPage(name)
    end)
end

-- Floating icon remains visible while the main window is hidden.
local icon = Instance.new("TextButton")
icon.Name = "FloatingToggle"
icon.Size = UDim2.fromOffset(54, 54)
icon.Position = UDim2.new(0, 18, 0.5, -27)
icon.BackgroundColor3 = DARK
icon.Text = "M"
icon.TextColor3 = RED
icon.TextSize = 25
icon.Font = Enum.Font.GothamBlack
icon.AutoButtonColor = false
icon.Visible = true
icon.Parent = gui
corner(icon, 27)
stroke(icon, RED, 2)

local minimized = false
local compact = false
local closed = false

local function toggleMenu()
    if closed then
        closed = false
        main.Visible = true
    end
    main.Visible = not main.Visible
    if main.Visible then
        main.BackgroundTransparency = 1
        main.Size = UDim2.fromOffset(340, 275)
        tween(main, 0.22, {
            BackgroundTransparency = 0,
            Size = compact and UDim2.fromOffset(315, 255) or UDim2.fromOffset(370, 300)
        })
    end
end

icon.Activated:Connect(toggleMenu)

minimizeButton.Activated:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    content.Visible = not minimized
    tween(main, 0.2, {
        Size = minimized and UDim2.fromOffset(370, 48) or
            (compact and UDim2.fromOffset(315, 255) or UDim2.fromOffset(370, 300))
    })
end)

resizeButton.Activated:Connect(function()
    compact = not compact
    if not minimized then
        tween(main, 0.2, {
            Size = compact and UDim2.fromOffset(315, 255) or UDim2.fromOffset(370, 300)
        })
    end
end)

closeButton.Activated:Connect(function()
    main.Visible = false
    closed = true
end)

-- Drag the main window using the header.
local draggingMain = false
local mainDragStart
local mainStartPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        draggingMain = true
        mainDragStart = input.Position
        mainStartPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingMain and (input.UserInputType == Enum.UserInputType.MouseMovement or
       input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - mainDragStart
        main.Position = UDim2.new(
            mainStartPosition.X.Scale,
            mainStartPosition.X.Offset + delta.X,
            mainStartPosition.Y.Scale,
            mainStartPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        draggingMain = false
    end
end)

-- Drag the floating icon without triggering a toggle.
local iconDragging = false
local iconMoved = false
local iconStart
local iconPosition

icon.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        iconDragging = true
        iconMoved = false
        iconStart = input.Position
        iconPosition = icon.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if iconDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or
       input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - iconStart
        if delta.Magnitude > 8 then iconMoved = true end
        icon.Position = UDim2.new(
            iconPosition.X.Scale,
            iconPosition.X.Offset + delta.X,
            iconPosition.Y.Scale,
            iconPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        iconDragging = false
    end
end)

icon.Activated:Connect(function()
    if iconMoved then return end
    toggleMenu()
end)

print("MMV LEGEND V2.0 interface loaded")
