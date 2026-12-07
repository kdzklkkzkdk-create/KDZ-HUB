-- KDZ HUB V1 - LIGHT SPEED
-- Safe LocalScript for your OWN Roblox experience.
-- Place this file in: StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local NORMAL_SPEED = 16
local BOOST_SPEED = 50
local savedCFrame = nil
local boosted = false

local gui = Instance.new("ScreenGui")
gui.Name = "KDZHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.fromOffset(230, 245)
frame.Position = UDim2.new(0, 20, 0.35, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 22, 32)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -16, 0, 38)
title.Position = UDim2.fromOffset(8, 5)
title.BackgroundTransparency = 1
title.Text = "KDZ HUB V1"
title.TextColor3 = Color3.fromRGB(90, 190, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function getCharacterParts()
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    return humanoid, root
end

local function makeButton(label, y, callback, color)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 36)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = color or Color3.fromRGB(45, 85, 130)
    button.BorderSizePixel = 0
    button.Text = label
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamSemibold
    button.Parent = frame

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = button

    button.Activated:Connect(callback)
    return button
end

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 22)
status.Position = UDim2.fromOffset(10, 202)
status.BackgroundTransparency = 1
status.Text = "Status: Ready"
status.TextColor3 = Color3.fromRGB(210, 215, 225)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.Parent = frame

makeButton("Save My Position", 48, function()
    local _, root = getCharacterParts()
    if root then
        savedCFrame = root.CFrame
        status.Text = "Status: Position saved"
    end
end)

makeButton("Return to Saved Position", 90, function()
    local _, root = getCharacterParts()
    if root and savedCFrame then
        root.CFrame = savedCFrame + Vector3.new(0, 3, 0)
        status.Text = "Status: Returned"
    else
        status.Text = "Status: Save a position first"
    end
end)

local speedButton
speedButton = makeButton("Light Speed: OFF", 132, function()
    local humanoid = getCharacterParts()
    if humanoid then
        boosted = not boosted
        humanoid.WalkSpeed = boosted and BOOST_SPEED or NORMAL_SPEED
        speedButton.Text = boosted and "Light Speed: ON" or "Light Speed: OFF"
        status.Text = boosted and "Status: Speed 50" or "Status: Speed 16"
    end
end)

makeButton("Close", 174, function()
    gui:Destroy()
end, Color3.fromRGB(145, 55, 65))

player.CharacterAdded:Connect(function()
    boosted = false
end)
