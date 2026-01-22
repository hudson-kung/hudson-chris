-- Roblox Script Hub
-- Created for educational purposes only
-- This is a placeholder script hub with fake loadstring scripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Main Script Hub GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ScriptHubGUI"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
MainFrame.Size = UDim2.new(0, 500, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
TitleBar.BorderSizePixel = 0
TitleBar.Position = UDim2.new(0, 0, 0, 0)
TitleBar.Size = UDim2.new(1, 0, 0, 40)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = TitleBar
TitleLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.Size = UDim2.new(1, -20, 1, 0)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Text = "🎮 Script Hub v1.0"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Close Button
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Parent = TitleBar
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -40, 0, 5)
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 14

-- Tab Frame
local TabFrame = Instance.new("Frame")
TabFrame.Name = "TabFrame"
TabFrame.Parent = MainFrame
TabFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
TabFrame.BorderSizePixel = 0
TabFrame.Position = UDim2.new(0, 10, 0, 50)
TabFrame.Size = UDim2.new(0, 120, 1, -60)

-- Content Frame
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
ContentFrame.BorderSizePixel = 0
ContentFrame.Position = UDim2.new(0, 140, 0, 50)
ContentFrame.Size = UDim2.new(1, -150, 1, -60)

-- Scrolling Frame for content
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Name = "ScrollingFrame"
ScrollingFrame.Parent = ContentFrame
ScrollingFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.Position = UDim2.new(0, 0, 0, 0)
ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
ScrollingFrame.ScrollBarThickness = 8
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 1000)

-- UI Layout
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = ScrollingFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 5)

-- Script Management
local loadedScripts = {}
local scriptCategories = {
    ["General"] = {},
    ["Aimbot"] = {},
    ["ESP"] = {},
    ["Movement"] = {},
    ["Teleport"] = {},
    ["Money"] = {},
    ["Admin"] = {}
}

-- Create Tab Button
local function createTabButton(name, position)
    local TabButton = Instance.new("TextButton")
    TabButton.Name = name .. "Tab"
    TabButton.Parent = TabFrame
    TabButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    TabButton.BorderSizePixel = 0
    TabButton.Position = position
    TabButton.Size = UDim2.new(1, -10, 0, 35)
    TabButton.Font = Enum.Font.SourceSans
    TabButton.Text = name
    TabButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabButton.TextSize = 14
    
    -- Hover effect
    TabButton.MouseEnter:Connect(function()
        TabButton.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
    end)
    
    TabButton.MouseLeave:Connect(function()
        TabButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end)
    
    return TabButton
end

-- Create Script Button
local function createScriptButton(scriptName, scriptCategory, scriptCode)
    local ScriptButton = Instance.new("TextButton")
    ScriptButton.Name = scriptName
    ScriptButton.Parent = ScrollingFrame
    ScriptButton.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    ScriptButton.BorderSizePixel = 0
    ScriptButton.Size = UDim2.new(1, -10, 0, 40)
    ScriptButton.Font = Enum.Font.SourceSans
    ScriptButton.Text = scriptName
    ScriptButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ScriptButton.TextSize = 14
    ScriptButton.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Status label
    local StatusLabel = Instance.new("TextLabel")
    StatusLabel.Name = "StatusLabel"
    StatusLabel.Parent = ScriptButton
    StatusLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Position = UDim2.new(1, -80, 0, 0)
    StatusLabel.Size = UDim2.new(0, 70, 1, 0)
    StatusLabel.Font = Enum.Font.SourceSans
    StatusLabel.Text = "UNLOADED"
    StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    StatusLabel.TextSize = 12
    
    -- Load/Unload functionality
    local isLoaded = false
    
    ScriptButton.MouseButton1Click:Connect(function()
        if not isLoaded then
            -- Load script
            local success, error = pcall(function()
                loadstring(scriptCode)()
            end)
            
            if success then
                loadedScripts[scriptName] = scriptCode
                isLoaded = true
                StatusLabel.Text = "LOADED"
                StatusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
                ScriptButton.BackgroundColor3 = Color3.fromRGB(80, 120, 80)
            else
                warn("Script load error: " .. tostring(error))
            end
        else
            -- Unload script (placeholder - actual unloading would require more complex logic)
            loadedScripts[scriptName] = nil
            isLoaded = false
            StatusLabel.Text = "UNLOADED"
            StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
            ScriptButton.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        end
    end)
    
    return ScriptButton
end

-- Placeholder Scripts
local placeholderScripts = {
    ["General"] = {
        ["Infinite Jump"] = [[
            -- Infinite Jump Script (Placeholder)
            local UserInputService = game:GetService("UserInputService")
            local player = game.Players.LocalPlayer
            
            UserInputService.JumpRequest:Connect(function()
                if player.Character and player.Character:FindFirstChild("Humanoid") then
                    player.Character.Humanoid.Jump = true
                end
            end)
            
            print("Infinite Jump Loaded")
        ]],
        ["Speed Boost"] = [[
            -- Speed Boost Script (Placeholder)
            local player = game.Players.LocalPlayer
            
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.WalkSpeed = 50
            end
            
            print("Speed Boost Loaded")
        ]],
        ["No Clip"] = [[
            -- No Clip Script (Placeholder)
            local player = game.Players.LocalPlayer
            
            if player.Character then
                for _, part in pairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
            
            print("No Clip Loaded")
        ]]
    },
    ["Aimbot"] = {
        ["Silent Aim"] = [[
            -- Silent Aim Script (Placeholder)
            local UserInputService = game:GetService("UserInputService")
            local Players = game:GetService("Players")
            local camera = workspace.CurrentCamera
            
            local function getClosestPlayer()
                local closestPlayer = nil
                local closestDistance = math.huge
                
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= game.Players.LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
                        local distance = (player.Character.HumanoidRootPart.Position - camera.CFrame.Position).Magnitude
                        if distance < closestDistance then
                            closestDistance = distance
                            closestPlayer = player
                        end
                    end
                end
                
                return closestPlayer
            end
            
            UserInputService.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    local target = getClosestPlayer()
                    if target and target.Character:FindFirstChild("Head") then
                        -- Placeholder aimbot logic
                        print("Aiming at: " .. target.Name)
                    end
                end
            end)
            
            print("Silent Aim Loaded")
        ]],
        ["Lock On"] = [[
            -- Lock On Script (Placeholder)
            local Players = game:GetService("Players")
            local RunService = game:GetService("RunService")
            
            local lockedTarget = nil
            
            local function lockOn()
                local closestPlayer = nil
                local closestDistance = math.huge
                
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= game.Players.LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
                        local distance = (player.Character.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                        if distance < closestDistance then
                            closestDistance = distance
                            closestPlayer = player
                        end
                    end
                end
                
                lockedTarget = closestPlayer
            end
            
            RunService.Heartbeat:Connect(function()
                if lockedTarget and lockedTarget.Character and lockedTarget.Character:FindFirstChild("Head") then
                    -- Placeholder lock on logic
                    print("Locked on to: " .. lockedTarget.Name)
                end
            end)
            
            lockOn()
            print("Lock On Loaded")
        ]]
    },
    ["ESP"] = {
        ["Box ESP"] = [[
            -- Box ESP Script (Placeholder)
            local Players = game:GetService("Players")
            local RunService = game:GetService("RunService")
            
            local espBoxes = {}
            
            local function createESPBox(player)
                local box = Instance.new("BoxHandleAdornment")
                box.Name = "ESPBox"
                box.Adornee = player.Character:FindFirstChild("HumanoidRootPart")
                box.Size = Vector3.new(4, 6, 4)
                box.Color3 = Color3.new(1, 0, 0)
                box.Transparency = 0.5
                box.ZIndex = 10
                box.AlwaysOnTop = true
                box.Visible = true
                box.Parent = game.Workspace
                
                espBoxes[player] = box
            end
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= game.Players.LocalPlayer and player.Character then
                    createESPBox(player)
                end
            end
            
            Players.PlayerAdded:Connect(function(player)
                player.CharacterAdded:Connect(function()
                    createESPBox(player)
                end)
            end)
            
            print("Box ESP Loaded")
        ]],
        ["Name ESP"] = [[
            -- Name ESP Script (Placeholder)
            local Players = game:GetService("Players")
            local RunService = game:GetService("RunService")
            
            local espNames = {}
            
            local function createESPName(player)
                local billboard = Instance.new("BillboardGui")
                billboard.Name = "ESPName"
                billboard.Adornee = player.Character:FindFirstChild("Head")
                billboard.Size = UDim2.new(0, 100, 0, 50)
                billboard.StudsOffset = Vector3.new(0, 3, 0)
                billboard.AlwaysOnTop = true
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.Text = player.Name
                label.TextColor3 = Color3.new(1, 1, 1)
                label.TextStrokeTransparency = 0
                label.TextSize = 14
                label.Font = Enum.Font.SourceSansBold
                label.Parent = billboard
                
                billboard.Parent = game.Workspace
                espNames[player] = billboard
            end
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= game.Players.LocalPlayer and player.Character then
                    createESPName(player)
                end
            end
            
            print("Name ESP Loaded")
        ]]
    },
    ["Movement"] = {
        ["Fly"] = [[
            -- Fly Script (Placeholder)
            local player = game.Players.LocalPlayer
            local UserInputService = game:GetService("UserInputService")
            local RunService = game:GetService("RunService")
            
            local flying = false
            local flySpeed = 50
            
            local function startFlying()
                if player.Character and player.Character:FindFirstChild("Humanoid") then
                    player.Character.Humanoid.PlatformStand = true
                    flying = true
                end
            end
            
            local function stopFlying()
                if player.Character and player.Character:FindFirstChild("Humanoid") then
                    player.Character.Humanoid.PlatformStand = false
                    flying = false
                end
            end
            
            UserInputService.InputBegan:Connect(function(input)
                if input.KeyCode == Enum.KeyCode.F then
                    if flying then
                        stopFlying()
                    else
                        startFlying()
                    end
                end
            end)
            
            RunService.Heartbeat:Connect(function()
                if flying and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local moveDirection = player.Character.Humanoid.MoveDirection
                    player.Character.HumanoidRootPart.Velocity = moveDirection * flySpeed
                end
            end)
            
            print("Fly Script Loaded")
        ]],
        ["Super Jump"] = [[
            -- Super Jump Script (Placeholder)
            local player = game.Players.LocalPlayer
            
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.JumpPower = 100
            end
            
            print("Super Jump Loaded")
        ]]
    },
    ["Teleport"] = {
        ["TP to Player"] = [[
            -- TP to Player Script (Placeholder)
            local player = game.Players.LocalPlayer
            local UserInputService = game:GetService("UserInputService")
            
            local function teleportToPlayer(targetPlayer)
                if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        player.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame
                    end
                end
            end
            
            -- Example: Teleport to first player in list
            for _, target in pairs(game.Players:GetPlayers()) do
                if target ~= player then
                    teleportToPlayer(target)
                    break
                end
            end
            
            print("TP to Player Loaded")
        ]],
        ["TP to Spawn"] = [[
            -- TP to Spawn Script (Placeholder)
            local player = game.Players.LocalPlayer
            
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
            end
            
            print("TP to Spawn Loaded")
        ]]
    },
    ["Money"] = {
        ["Money Farm"] = [[
            -- Money Farm Script (Placeholder)
            local player = game.Players.LocalPlayer
            
            -- Placeholder money farming logic
            for i = 1, 100 do
                wait(1)
                print("Farming money... " .. i .. "/100")
            end
            
            print("Money Farm Loaded")
        ]],
        ["Auto Collect"] = [[
            -- Auto Collect Script (Placeholder)
            local workspace = game.Workspace
            
            -- Placeholder auto collect logic
            for _, item in pairs(workspace:GetDescendants()) do
                if item.Name:find("Coin") or item.Name:find("Money") then
                    -- Placeholder collection logic
                    print("Collecting: " .. item.Name)
                end
            end
            
            print("Auto Collect Loaded")
        ]]
    },
    ["Admin"] = {
        ["Admin Commands"] = [[
            -- Admin Commands Script (Placeholder)
            local player = game.Players.LocalPlayer
            local UserInputService = game:GetService("UserInputService")
            
            local function executeCommand(command)
                if command == "/kill all" then
                    for _, target in pairs(game.Players:GetPlayers()) do
                        if target.Character and target.Character:FindFirstChild("Humanoid") then
                            target.Character.Humanoid.Health = 0
                        end
                    end
                elseif command == "/god" then
                    if player.Character and player.Character:FindFirstChild("Humanoid") then
                        player.Character.Humanoid.MaxHealth = math.huge
                        player.Character.Humanoid.Health = math.huge
                    end
                end
            end
            
            -- Example command execution
            executeCommand("/god")
            
            print("Admin Commands Loaded")
        ]],
        ["Server Control"] = [[
            -- Server Control Script (Placeholder)
            local player = game.Players.LocalPlayer
            
            -- Placeholder server control logic
            print("Server Control Loaded")
            print("Note: This is a placeholder script")
        ]]
    }
}

-- Initialize Tabs and Scripts
local currentCategory = "General"
local tabButtons = {}

-- Create tab buttons
local yPos = 10
for categoryName, _ in pairs(scriptCategories) do
    local tabButton = createTabButton(categoryName, UDim2.new(0, 5, 0, yPos))
    tabButtons[categoryName] = tabButton
    yPos = yPos + 40
    
    -- Tab click handler
    tabButton.MouseButton1Click:Connect(function()
        currentCategory = categoryName
        loadCategoryScripts(categoryName)
        
        -- Update tab button colors
        for name, button in pairs(tabButtons) do
            if name == categoryName then
                button.BackgroundColor3 = Color3.fromRGB(80, 80, 120)
            else
                button.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
            end
        end
    end)
end

-- Load scripts for category
local function loadCategoryScripts(categoryName)
    -- Clear existing scripts
    for _, child in pairs(ScrollingFrame:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    -- Add scripts for this category
    if placeholderScripts[categoryName] then
        for scriptName, scriptCode in pairs(placeholderScripts[categoryName]) do
            createScriptButton(scriptName, categoryName, scriptCode)
        end
    end
    
    -- Update canvas size
    local contentSize = UIListLayout.AbsoluteContentSize
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, contentSize.Y)
end

-- Close button handler
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Initialize with General category
loadCategoryScripts("General")
tabButtons["General"].BackgroundColor3 = Color3.fromRGB(80, 80, 120)

-- Make GUI visible
ScreenGui.Enabled = true

print("Script Hub Loaded Successfully!")
print("Press F to toggle fly (if fly script is loaded)")
print("Click on scripts to load/unload them")
