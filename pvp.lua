-- dsc.gg/lokus-hub

pcall(function()
    game.CoreGui:FindFirstChild("LokusPvP_UI"):Destroy()
end)

arg = game:GetService("Players")
local l_RunService_0 = game:GetService("RunService")
local l_UserInputService_0 = game:GetService("UserInputService")
local l_Workspace_0 = game:GetService("Workspace")
local l_LocalPlayer_0 = arg.LocalPlayer

-- Create main GUI
local v4 = Instance.new("ScreenGui", game.CoreGui)
v4.Name = "LokusPvP_UI"
v4.ResetOnSpawn = false
v4.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Main frame
local v5 = Instance.new("Frame", v4)
v5.Size = UDim2.new(0, 260, 0, 200)
v5.Position = UDim2.new(1, -280, 0, 120)
v5.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
v5.BackgroundTransparency = 0.05
v5.BorderSizePixel = 0
v5.Active = true
v5.Draggable = true

-- Rounded corners
local corner = Instance.new("UICorner", v5)
corner.CornerRadius = UDim.new(0, 8)

-- Blue border/stroke
local v6 = Instance.new("UIStroke", v5)
v6.Color = Color3.fromRGB(0, 150, 255)
v6.Thickness = 2
v6.Transparency = 0.3

-- Add glow effect
local glow = Instance.new("ImageLabel", v5)
glow.Name = "Glow"
glow.Image = "rbxassetid://8992230673"
glow.ImageColor3 = Color3.fromRGB(0, 100, 255)
glow.ScaleType = Enum.ScaleType.Slice
glow.SliceScale = 0.02
glow.SliceCenter = Rect.new(100, 100, 400, 400)
glow.BackgroundTransparency = 1
glow.Size = UDim2.new(1, 40, 1, 40)
glow.Position = UDim2.new(0, -20, 0, -20)
glow.ZIndex = -1
glow.ImageTransparency = 0.6

-- Title
local v7 = Instance.new("TextLabel", v5)
v7.Text = "LOKUS PvP | dsc.gg/lokus-hub"
v7.Font = Enum.Font.GothamBold
v7.TextColor3 = Color3.fromRGB(0, 200, 255)
v7.TextSize = 14
v7.BackgroundTransparency = 1
v7.Size = UDim2.new(1, -30, 0, 26)
v7.Position = UDim2.new(0, 10, 0, 6)
v7.TextXAlignment = Enum.TextXAlignment.Left

-- Close button
local v8 = Instance.new("TextButton", v5)
v8.Text = "X"
v8.Font = Enum.Font.GothamBold
v8.TextSize = 16
v8.TextColor3 = Color3.fromRGB(0, 150, 255)
v8.BackgroundTransparency = 1
v8.Size = UDim2.new(0, 25, 0, 25)
v8.Position = UDim2.new(1, -28, 0, 6)
v8.MouseButton1Click:Connect(function()
    v5.Visible = not v5.Visible
end)

-- Toggle switch function
local function CreateToggle(parent, label, yPosition)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -20, 0, 38)
    container.Position = UDim2.new(0, 10, 0, yPosition)
    container.BackgroundTransparency = 1
    
    local labelText = Instance.new("TextLabel", container)
    labelText.Text = label
    labelText.Font = Enum.Font.GothamBold
    labelText.TextColor3 = Color3.fromRGB(220, 240, 255)
    labelText.TextSize = 15
    labelText.BackgroundTransparency = 1
    labelText.Size = UDim2.new(1, -60, 1, 0)
    labelText.TextXAlignment = Enum.TextXAlignment.Left
    
    local toggleBg = Instance.new("Frame", container)
    toggleBg.Size = UDim2.new(0, 36, 0, 18)
    toggleBg.Position = UDim2.new(1, -46, 0.5, -9)
    toggleBg.BackgroundColor3 = Color3.fromRGB(40, 60, 80)
    Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(1, 0)
    
    local toggleKnob = Instance.new("Frame", toggleBg)
    toggleKnob.Size = UDim2.new(0, 14, 0, 14)
    toggleKnob.Position = UDim2.new(0, 2, 0.5, -7)
    toggleKnob.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    Instance.new("UICorner", toggleKnob).CornerRadius = UDim.new(1, 0)
    
    -- Blue divider line
    local divider = Instance.new("Frame", parent)
    divider.Size = UDim2.new(1, -20, 0, 1)
    divider.Position = UDim2.new(0, 10, 0, yPosition + 38)
    divider.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    divider.BackgroundTransparency = 0.5
    
    -- Pulsing glow effect for divider
    local dividerGlow = Instance.new("UIStroke", divider)
    dividerGlow.Color = Color3.fromRGB(0, 150, 255)
    dividerGlow.Thickness = 1.3
    dividerGlow.Transparency = 0.3
    
    task.spawn(function()
        while divider.Parent do
            for i = 0, 1, 0.03 do
                dividerGlow.Transparency = 0.3 + (i * 0.4)
                task.wait(0.05)
            end
            for i = 0, 1, 0.03 do
                dividerGlow.Transparency = 0.7 - (i * 0.4)
                task.wait(0.05)
            end
        end
    end)
    
    local isEnabled = false
    
    toggleBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isEnabled = not isEnabled
            if not isEnabled then
                toggleKnob:TweenPosition(UDim2.new(0, 2, 0.5, -7), "Out", "Sine", 0.12, true)
                toggleKnob.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
                toggleBg.BackgroundColor3 = Color3.fromRGB(40, 60, 80)
            else
                toggleKnob:TweenPosition(UDim2.new(1, -16, 0.5, -7), "Out", "Sine", 0.12, true)
                toggleKnob.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
                toggleBg.BackgroundColor3 = Color3.fromRGB(20, 40, 60)
            end
        end
    end)
    
    return function()
        return isEnabled
    end
end

-- Create toggles
local boosterToggle = CreateToggle(v5, "Booster", 40)
local antiKnockbackToggle = CreateToggle(v5, "Anti Knockback", 80)
local hitboxToggle = CreateToggle(v5, "Hitbox Expander", 120)

-- Booster functionality variables
local isBoosting = false
local defaultGravity = 196.2
local boostGravity = 40
local defaultJumpPower = 50
local boostJumpPower = 30
local boostSpeed = 27
local currentGravity = defaultGravity

-- Override workspace gravity
pcall(function()
    local workspaceMeta = getrawmetatable(l_Workspace_0)
    setreadonly(workspaceMeta, false)
    local oldIndex = workspaceMeta.__index
    workspaceMeta.__index = function(self, property)
        if property ~= "Gravity" then
            return oldIndex(self, property)
        else
            return currentGravity
        end
    end
    setreadonly(workspaceMeta, true)
end)

local boostConnection = nil
local jumpConnection = nil

-- Booster function
local function SetBoost(enabled)
    isBoosting = enabled
    currentGravity = enabled and boostGravity or defaultGravity
    l_Workspace_0.Gravity = currentGravity
    
    local humanoid = l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = enabled and boostJumpPower or defaultJumpPower
    end
    
    if boostConnection then
        boostConnection:Disconnect()
        boostConnection = nil
    end
    
    if enabled then
        boostConnection = l_RunService_0.Heartbeat:Connect(function()
            local character = l_LocalPlayer_0.Character
            if character then
                local root = character:FindFirstChild("HumanoidRootPart")
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if root and humanoid and humanoid.MoveDirection.Magnitude > 0 then
                    root.Velocity = Vector3.new(humanoid.MoveDirection.X * boostSpeed, root.Velocity.Y, humanoid.MoveDirection.Z * boostSpeed)
                end
            end
        end)
    end
    
    if jumpConnection then
        jumpConnection:Disconnect()
        jumpConnection = nil
    end
    
    if enabled then
        jumpConnection = l_UserInputService_0.JumpRequest:Connect(function()
            local character = l_LocalPlayer_0.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if humanoid and root then
                root.Velocity = Vector3.new(root.Velocity.X, humanoid.JumpPower, root.Velocity.Z)
            end
        end)
    end
end

-- Anti Knockback variables
local antiKnockbackActive = false
local antiKnockbackConnections = {}

-- Anti Knockback function
local function SetupAntiKnockback()
    if not antiKnockbackActive then
        antiKnockbackActive = true
        local players = game:GetService("Players")
        local replicatedStorage = game:GetService("ReplicatedStorage")
        local workspace = game:GetService("Workspace")
        local runService = game:GetService("RunService")
        local localPlayer = players.LocalPlayer
        
        local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        local root = character:WaitForChild("HumanoidRootPart")
        local camera = workspace.CurrentCamera
        local animator = humanoid:WaitForChild("Animator")
        
        local maxVelocity = 40
        local velocityThreshold = 25
        local clampedVelocity = 15
        local removeBodyMovers = true
        local lastVelocity = Vector3.new(0, 0, 0)
        
        local function ShouldBlockState()
            local state = humanoid:GetState()
            return not (state == Enum.HumanoidStateType.Physics or 
                       state == Enum.HumanoidStateType.Ragdoll or 
                       state == Enum.HumanoidStateType.FallingDown or 
                       state == Enum.HumanoidStateType.GettingUp)
        end
        
        local function EnableControls()
            pcall(function()
                local playerModule = localPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")
                require(playerModule):GetControls():Enable()
            end)
        end
        
        local function CleanCharacter()
            for _, descendant in pairs(character:GetDescendants()) do
                if not descendant:IsA("BallSocketConstraint") and 
                   not descendant:IsA("NoCollisionConstraint") and 
                   not descendant:IsA("HingeConstraint") and 
                   (not descendant:IsA("Attachment") or (descendant.Name ~= "A" and descendant.Name ~= "B")) then
                    if removeBodyMovers and (descendant:IsA("BodyVelocity") or 
                       descendant:IsA("BodyPosition") or 
                       descendant:IsA("BodyGyro")) then
                        descendant:Destroy()
                    end
                else
                    descendant:Destroy()
                end
            end
            
            for _, motor in pairs(character:GetDescendants()) do
                if motor:IsA("Motor6D") then
                    motor.Enabled = true
                end
            end
            
            for _, track in pairs(animator:GetPlayingAnimationTracks()) do
                local animName = track.Animation and track.Animation.Name:lower() or ""
                if animName:find("rag") or animName:find("fall") or 
                   animName:find("hurt") or animName:find("down") then
                    track:Stop(0)
                end
            end
        end
        
        table.insert(antiKnockbackConnections, humanoid.StateChanged:Connect(function()
            if ShouldBlockState() then
                humanoid:ChangeState(Enum.HumanoidStateType.Running)
                CleanCharacter()
                camera.CameraSubject = humanoid
                EnableControls()
            end
        end))
        
        pcall(function()
            table.insert(antiKnockbackConnections, 
                replicatedStorage.Packages.Net["RE/CombatService/ApplyImpulse"].OnClientEvent:Connect(function()
                    if ShouldBlockState() then
                        root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    end
                end)
            )
        end)
        
        table.insert(antiKnockbackConnections, character.DescendantAdded:Connect(function()
            if ShouldBlockState() then
                CleanCharacter()
            end
        end))
        
        table.insert(antiKnockbackConnections, runService.Heartbeat:Connect(function()
            if ShouldBlockState() then
                CleanCharacter()
                local currentVelocity = root.AssemblyLinearVelocity
                if (currentVelocity - lastVelocity).Magnitude > maxVelocity and 
                   currentVelocity.Magnitude > velocityThreshold then
                    root.AssemblyLinearVelocity = currentVelocity.Unit * math.min(currentVelocity.Magnitude, clampedVelocity)
                end
                lastVelocity = currentVelocity
            end
        end))
        
        EnableControls()
        CleanCharacter()
        
        table.insert(antiKnockbackConnections, localPlayer.CharacterAdded:Connect(function(newChar)
            character = newChar
            humanoid = newChar:WaitForChild("Humanoid")
            root = newChar:WaitForChild("HumanoidRootPart")
            animator = humanoid:WaitForChild("Animator")
            lastVelocity = Vector3.new(0, 0, 0)
            EnableControls()
            CleanCharacter()
        end))
    end
end

local function DisableAntiKnockback()
    antiKnockbackActive = false
    for _, connection in pairs(antiKnockbackConnections) do
        connection:Disconnect()
    end
    antiKnockbackConnections = {}
end

local function ToggleAntiKnockback(enabled)
    if enabled then
        SetupAntiKnockback()
    else
        DisableAntiKnockback()
    end
end

-- Hitbox Expander variables
local hitboxActive = false
local hitboxConnection = nil

-- Hitbox Expander function
local function ToggleHitbox(enabled)
    hitboxActive = enabled
    
    if hitboxConnection then
        hitboxConnection:Disconnect()
        hitboxConnection = nil
    end
    
    if not enabled then
        -- Reset all player hitboxes
        for _, player in pairs(arg:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local root = player.Character.HumanoidRootPart
                root.Size = Vector3.new(2, 2, 1)
                root.Transparency = 1
                root.Material = Enum.Material.Plastic
            end
        end
    else
        hitboxConnection = l_RunService_0.RenderStepped:Connect(function()
            for _, player in pairs(arg:GetPlayers()) do
                if player ~= l_LocalPlayer_0 and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local root = player.Character.HumanoidRootPart
                    root.Size = Vector3.new(12, 12, 12)
                    root.Transparency = 0.4
                    root.Color = Color3.fromRGB(0, 150, 255)
                    root.Material = Enum.Material.Neon
                    root.CanCollide = false
                end
            end
        end)
    end
end

-- Main update loop
l_RunService_0.Heartbeat:Connect(function()
    SetBoost(boosterToggle())
    ToggleAntiKnockback(antiKnockbackToggle())
    ToggleHitbox(hitboxToggle())
end)

return v4
