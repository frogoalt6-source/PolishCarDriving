local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- UI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "StealerHub_VehicleBoost"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 360, 0, 200)
MainFrame.Position = UDim2.new(0, 20, 1, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

-- Header Text
local Credits = Instance.new("TextLabel")
Credits.Size = UDim2.new(1, -20, 0, 40)
Credits.Position = UDim2.new(0, 10, 0, 10)
Credits.BackgroundTransparency = 1
Credits.Text = "Cleaned by Stealer Hub\nOriginal by lmzc | Premium Cracked"
Credits.TextColor3 = Color3.new(1, 1, 1)
Credits.Font = Enum.Font.Gotham
Credits.TextSize = 13
Credits.TextXAlignment = Enum.TextXAlignment.Left
Credits.Parent = MainFrame

-- Boost Configuration
local BoostValue = 350
local BoostEnabled = false

local BoostInput = Instance.new("TextBox")
BoostInput.Size = UDim2.new(0, 150, 0, 30)
BoostInput.Position = UDim2.new(0.5, 0, 0, 80)
BoostInput.AnchorPoint = Vector2.new(0.5, 0)
BoostInput.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
BoostInput.Text = "350"
BoostInput.TextColor3 = Color3.new(1, 1, 1)
BoostInput.Font = Enum.Font.GothamBold
BoostInput.Parent = MainFrame

Instance.new("UICorner", BoostInput).CornerRadius = UDim.new(0, 6)

-- Logic for Vehicle Detection
local function GetVehicle()
    local carFolder = workspace:FindFirstChild("Cars")
    if carFolder then
        return carFolder:FindFirstChild(LocalPlayer.Name)
    end
    return nil
end

-- Boost Execution
RunService.RenderStepped:Connect(function()
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        local vehicle = GetVehicle()
        if vehicle and vehicle:FindFirstChild("DriveSeat") then
            local seat = vehicle.DriveSeat
            if seat.Occupant and seat.Occupant.Parent == LocalPlayer.Character then
                local primary = vehicle.PrimaryPart
                if primary then
                    -- Apply the Boost
                    primary.Velocity = primary.CFrame.LookVector * tonumber(BoostInput.Text or 350)
                end
            end
        end
    end
end)

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.Parent = MainFrame

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
