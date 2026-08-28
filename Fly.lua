-- سكريبت طيران شغال لـ Delta
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local flying = false
local speed = 50
local bodyVelocity = Instance.new("BodyVelocity")
local bodyGyro = Instance.new("BodyGyro")

bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
bodyVelocity.Velocity = Vector3.new(0, 0, 0)
bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)

-- واجهة بسيطة لتفعيل وإيقاف الطيران
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FlyGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local flyButton = Instance.new("TextButton")
flyButton.Size = UDim2.new(0, 100, 0, 40)
flyButton.Position = UDim2.new(0.05, 0, 0.4, 0)
flyButton.BackgroundColor3 = Color3.fromRGB(40, 180, 80)
flyButton.Text = "طيران: OFF"
flyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
flyButton.TextScaled = true
flyButton.Font = Enum.Font.SourceSansBold
flyButton.Active = true
flyButton.Draggable = true
flyButton.Parent = screenGui

flyButton.MouseButton1Click:Connect(function()
    flying = not flying
    if flying then
        flyButton.Text = "طيران: ON"
        flyButton.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        bodyVelocity.Parent = HumanoidRootPart
        bodyGyro.Parent = HumanoidRootPart
    else
        flyButton.Text = "طيران: OFF"
        flyButton.BackgroundColor3 = Color3.fromRGB(40, 180, 80)
        bodyVelocity.Parent = nil
        bodyGyro.Parent = nil
    end
end)

RunService.RenderStepped:Connect(function()
    if flying and Character and Character:FindFirstChild("HumanoidRootPart") then
        local camera = workspace.CurrentCamera
        local moveDir = Vector3.new(0, 0, 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveDir = moveDir + camera.CoordinateFrame.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveDir = moveDir - camera.CoordinateFrame.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveDir = moveDir - camera.CoordinateFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveDir = moveDir + camera.CoordinateFrame.RightVector
        end
        
        bodyVelocity.Velocity = moveDir * speed
        bodyGyro.CFrame = camera.CoordinateFrame
    end
end)
