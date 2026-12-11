
-- MMV LEGEND V3.0
-- GUI DEMO FOR YOUR OWN ROBLOX STUDIO GAME

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("MMV_LEGEND")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "MMV_LEGEND"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local RED = Color3.fromRGB(220, 35, 45)
local DARK = Color3.fromRGB(15, 15, 18)
local PANEL = Color3.fromRGB(25, 25, 30)
local WHITE = Color3.fromRGB(245, 245, 245)

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function tween(obj, duration, properties)
    TweenService:Create(
        obj,
        TweenInfo.new(duration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    ):Play()
end

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(440, 310)
main.Position = UDim2.new(0.5, -220, 0.5, -155)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = RED
stroke.Thickness = 2
stroke.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main
corner(header, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -110, 1, 0)
title.Position = UDim2.fromOffset(15, 0)
title.BackgroundTransparency = 1
title.Text = "MMV LEGEND V3.0"
title.TextColor3 = RED
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -42, 0, 7)
close.BackgroundColor3 = RED
close.Text = "X"
close.TextColor3 = WHITE
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.Parent = header
corner(close, 7)

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 30)
minimize.Position = UDim2.new(1, -82, 0, 7)
minimize.BackgroundColor3 = DARK
minimize.Text = "-"
minimize.TextColor3 = WHITE
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 20
minimize.Parent = header
corner(minimize, 7)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(10, 55)
sidebar.Size = UDim2.fromOffset(115, 245)
sidebar.BackgroundColor3 = PANEL
sidebar.BorderSizePixel = 0
sidebar.Parent = main
corner(sidebar, 8)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(135, 55)
content.Size = UDim2.new(1, -145, 1, -65)
content.BackgroundColor3 = PANEL
content.BorderSizePixel = 0
content.Parent = main
corner(content, 8)

local pages = {}
local currentPage

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    currentPage = name
end

local function createPage(name, description)
    local page = Instance.new("Frame")
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content

    local label = Instance.new("TextLabel")
    label.Position = UDim2.fromOffset(12, 12)
    label.Size = UDim2.new(1, -24, 1, -24)
    label.BackgroundTransparency = 1
    label.Text = name .. "\n\n" .. description
    label.TextColor3 = WHITE
    label.TextSize = 15
    label.Font = Enum.Font.Gotham
    label.TextWrapped = true
    label.TextYAlignment = Enum.TextYAlignment.Top
    label.Parent = page

    pages[name] = page
end

createPage("HOME", "Welcome to MMV LEGEND!\n\nVersion 3.0\nBlack & Red Edition")
createPage("VISUAL", "Visual settings for your own Roblox game.\n\nThis demo does not track other players.")
createPage("AIM", "Practice settings and interface preview.\n\nNo automatic targeting.")
createPage("SKINS", "Skin preview section.\n\nUse only cosmetics supported by your own game.")
createPage("SHIFT", "Custom interface settings.\n\nConfigure controls for your own game.")
createPage("MISC", "MMV LEGEND\n\nMore features coming soon!")

local names = {"HOME", "VISUAL", "AIM", "SKINS", "SHIFT", "MISC"}

for i, name in ipairs(names) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 32)
    button.Position = UDim2.fromOffset(6, 7 + (i - 1) * 38)
    button.BackgroundColor3 = DARK
    button.Text = name
    button.TextColor3 = WHITE
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.Parent = sidebar
    corner(button, 6)

    button.Activated:Connect(function()
        showPage(name)
        for _, b in ipairs(sidebar:GetChildren()) do
            if b:IsA("TextButton") then
                tween(b, 0.15, {
                    BackgroundColor3 = b == button and RED or DARK
                })
            end
        end
    end)
end

showPage("HOME")
sidebar:FindFirstChildOfClass("TextButton").BackgroundColor3 = RED

local icon = Instance.new("TextButton")
icon.Size = UDim2.fromOffset(48, 48)
icon.Position = UDim2.new(0, 20, 0.5, -24)
icon.BackgroundColor3 = RED
icon.Text = "M"
icon.TextColor3 = WHITE
icon.TextSize = 24
icon.Font = Enum.Font.GothamBold
icon.Visible = false
icon.Parent = gui
corner(icon, 14)

local closed = false

local function toggleMenu()
    if closed then
        closed = false
        main.Visible = true
    else
        main.Visible = not main.Visible
    end

    if main.Visible then
        main.BackgroundTransparency = 1
        tween(main, 0.22, {BackgroundTransparency = 0})
    end
end

icon.Activated:Connect(function()
    toggleMenu()
end)

minimize.Activated:Connect(function()
    main.Visible = false
    icon.Visible = true
end)

close.Activated:Connect(function()
    main.Visible = false
    icon.Visible = true
    closed = true
end)

-- Drag window with touch or mouse
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("MMV LEGEND V3.0 loaded!")

