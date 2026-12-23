-- SLR HUB | Modern Blue & Black
-- Roblox Studio GUI Starter

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "SLR_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(330, 370)
main.Position = UDim2.new(0.5, -165, 0.5, -185)
main.BackgroundColor3 = Color3.fromRGB(13, 21, 36)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(35, 130, 255)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundColor3 = Color3.fromRGB(20, 38, 65)
title.Text = "SLR HUB  |  V1.0"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = main

Instance.new("UICorner", title).CornerRadius = UDim.new(0, 12)

local function createButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 42)
    button.Position = UDim2.fromOffset(15, y)
    button.BackgroundColor3 = Color3.fromRGB(25, 48, 78)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamSemibold
    button.Text = name
    button.Parent = main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseButton1Click:Connect(callback)
    return button
end

local stamina = false
local esp = false
local prompts = false

createButton("Infinite Stamina: OFF", 65, function()
    stamina = not stamina
    -- Connect your own authorized stamina system here.
end)

createButton("Player ESP: OFF", 115, function()
    esp = not esp
    -- Connect your own authorized player highlighting here.
end)

createButton("Instant Prompts: OFF", 165, function()
    prompts = not prompts
    -- Connect your own authorized prompt system here.
end)

createButton("OPEN EQUIPMENT SHOP", 215, function()
    print("Equipment shop opened")
end)

createButton("CLOSE GUI", 265, function()
    gui:Destroy()
end)

print("SLR HUB loaded successfully!")
