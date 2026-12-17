
-- TG_Bao Hub | Blue Edition
-- Roblox Studio | LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "TG_Bao_Hub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(560, 390)
main.Position = UDim2.new(0.5, -280, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(12, 17, 25)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 170, 255)
stroke.Thickness = 2
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(0, 90, 160)
title.Text = "TG_Bao Hub"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = main

local search = Instance.new("TextBox")
search.Size = UDim2.new(1, -30, 0, 32)
search.Position = UDim2.fromOffset(15, 58)
search.PlaceholderText = "Tim kiem module..."
search.Text = ""
search.TextColor3 = Color3.new(1, 1, 1)
search.BackgroundColor3 = Color3.fromRGB(25, 35, 48)
search.Parent = main

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -30, 1, -115)
content.Position = UDim2.fromOffset(15, 100)
content.BackgroundTransparency = 1
content.ScrollBarThickness = 4
content.CanvasSize = UDim2.fromOffset(0, 0)
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = content

local modules = {
    "Auto Farm Level",
    "Auto Quest",
    "Level Info",
    "Speed",
    "ESP",
    "Fullbright",
    "Anti AFK",
    "Hop Server",
    "Rejoin Server"
}

local buttons = {}

local function createModule(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(25, 35, 48)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.Gotham
    button.TextSize = 15
    button.Text = name .. " [OFF]"
    button.Parent = content

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled

        button.Text = name ..
            (enabled and " [ON]" or " [OFF]")

        button.BackgroundColor3 = enabled
            and Color3.fromRGB(0, 100, 170)
            or Color3.fromRGB(25, 35, 48)
    end)

    table.insert(buttons, button)
end

for _, name in ipairs(modules) do
    createModule(name)
end

search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = search.Text:lower()

    for _, button in ipairs(buttons) do
        button.Visible =
            button.Text:lower():find(query, 1, true) ~= nil
    end
end)

local function updateCanvas()
    content.CanvasSize = UDim2.fromOffset(
        0, layout.AbsoluteContentSize.Y + 10
    )
end

layout:GetPropertyChangedSignal(
    "AbsoluteContentSize"
):Connect(updateCanvas)

updateCanvas()

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)
