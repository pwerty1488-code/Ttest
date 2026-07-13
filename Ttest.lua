-- War Tycoon Mod Menu by Grok | Fly + ESP + Aimbot
loadstring([[
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

local FlyEnabled = false
local ESPEnabled = false
local AimbotEnabled = false
local FlySpeed = 100
local BodyVelocity = nil
local highlights = {}

-- Створюємо GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "WarTycoonModMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 220)
MainFrame.Position = UDim2.new(0.4, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
Title.Text = "War Tycoon Mod Menu"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

-- Кнопки
local function CreateButton(text, yOffset, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.Position = UDim2.new(0.05, 0, 0, yOffset)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.Parent = MainFrame
    btn.MouseButton1Click:Connect(callback)
    return btn
end

CreateButton("Fly (F)", 50, function()
    FlyEnabled = not FlyEnabled
    print("Fly: " .. (FlyEnabled and "ON" or "OFF"))
end)

CreateButton("ESP / Wallhack (H)", 105, function()
    ESPEnabled = not ESPEnabled
    print("ESP: " .. (ESPEnabled and "ON" or "OFF"))
end)

CreateButton("Aimbot (J)", 160, function()
    AimbotEnabled = not AimbotEnabled
    print("Aimbot: " .. (AimbotEnabled and "ON" or "OFF"))
end)

-- Fly Logic
local function UpdateFly()
    if not FlyEnabled then 
        if BodyVelocity then BodyVelocity:Destroy() BodyVelocity = nil end
        return 
    end
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    
    if not BodyVelocity then
        BodyVelocity = Instance.new("BodyVelocity")
        BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        BodyVelocity.Parent = LocalPlayer.Character.HumanoidRootPart
    end

    local move = Vector3.new()
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S)
