-- Example Usage Script for Script Hub
-- This script demonstrates how to use the Script Hub

-- Load the main script hub
local ScriptHub = loadstring(game:HttpGet("file://ScriptHub.lua"))()

-- Example: Automatically load specific scripts when the hub starts
local function autoLoadScripts()
    wait(2) -- Wait for hub to fully load
    
    -- Find and click specific script buttons
    local screenGui = game.CoreGui:FindFirstChild("ScriptHubGUI")
    if screenGui then
        local contentFrame = screenGui.MainFrame.ContentFrame.ScrollingFrame
        
        -- Example: Load Infinite Jump script
        for _, child in pairs(contentFrame:GetChildren()) do
            if child:IsA("TextButton") and child.Name == "Infinite Jump" then
                child:FireServer("MouseButton1Click")
                break
            end
        end
    end
end

-- Example: Custom key bindings
local UserInputService = game:GetService("UserInputService")

UserInputService.InputBegan:Connect(function(input)
    -- Custom key binding to open/close the hub
    if input.KeyCode == Enum.KeyCode.RightShift then
        local screenGui = game.CoreGui:FindFirstChild("ScriptHubGUI")
        if screenGui then
            screenGui.Enabled = not screenGui.Enabled
        end
    end
    
    -- Custom key binding to unload all scripts
    if input.KeyCode == Enum.KeyCode.U and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        local screenGui = game.CoreGui:FindFirstChild("ScriptHubGUI")
        if screenGui then
            local contentFrame = screenGui.MainFrame.ContentFrame.ScrollingFrame
            
            for _, child in pairs(contentFrame:GetChildren()) do
                if child:IsA("TextButton") then
                    local statusLabel = child:FindFirstChild("StatusLabel")
                    if statusLabel and statusLabel.Text == "LOADED" then
                        child:FireServer("MouseButton1Click") -- Unload the script
                    end
                end
            end
        end
    end
end)

-- Example: Add custom notification system
local function showNotification(message, duration)
    duration = duration or 3
    
    local notificationGui = Instance.new("ScreenGui")
    notificationGui.Name = "NotificationGUI"
    notificationGui.Parent = game.CoreGui
    notificationGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    local notificationFrame = Instance.new("Frame")
    notificationFrame.Name = "NotificationFrame"
    notificationFrame.Parent = notificationGui
    notificationFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    notificationFrame.BorderSizePixel = 0
    notificationFrame.Position = UDim2.new(1, -300, 0, 50)
    notificationFrame.Size = UDim2.new(0, 280, 0, 80)
    
    local notificationLabel = Instance.new("TextLabel")
    notificationLabel.Name = "NotificationLabel"
    notificationLabel.Parent = notificationFrame
    notificationLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    notificationLabel.BackgroundTransparency = 1
    notificationLabel.Position = UDim2.new(0, 10, 0, 10)
    notificationLabel.Size = UDim2.new(1, -20, 1, -20)
    notificationLabel.Font = Enum.Font.SourceSans
    notificationLabel.Text = message
    notificationLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    notificationLabel.TextSize = 14
    notificationLabel.TextWrapped = true
    notificationLabel.TextXAlignment = Enum.TextXAlignment.Left
    notificationLabel.TextYAlignment = Enum.TextYAlignment.Top
    
    -- Animate notification
    local TweenService = game:GetService("TweenService")
    local slideIn = TweenService:Create(
        notificationFrame,
        TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Position = UDim2.new(1, -290, 0, 50)}
    )
    
    local slideOut = TweenService:Create(
        notificationFrame,
        TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {Position = UDim2.new(1, 50, 0, 50)}
    )
    
    slideIn:Play()
    
    wait(duration)
    slideOut:Play()
    slideOut.Completed:Connect(function()
        notificationGui:Destroy()
    end)
end

-- Example: Script status monitor
local function monitorScriptStatus()
    local screenGui = game.CoreGui:FindFirstChild("ScriptHubGUI")
    if not screenGui then return end
    
    local contentFrame = screenGui.MainFrame.ContentFrame.ScrollingFrame
    local loadedCount = 0
    local totalCount = 0
    
    for _, child in pairs(contentFrame:GetChildren()) do
        if child:IsA("TextButton") then
            totalCount = totalCount + 1
            local statusLabel = child:FindFirstChild("StatusLabel")
            if statusLabel and statusLabel.Text == "LOADED" then
                loadedCount = loadedCount + 1
            end
        end
    end
    
    return loadedCount, totalCount
end

-- Example: Periodic status update
spawn(function()
    while true do
        wait(10) -- Check every 10 seconds
        
        local loaded, total = monitorScriptStatus()
        if loaded > 0 then
            showNotification("Script Status: " .. loaded .. "/" .. total .. " scripts loaded", 2)
        end
    end
end)

-- Example: Game detection and script recommendations
local function detectGameAndRecommend()
    local gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    
    local recommendations = {
        ["Adopt Me!"] = {"Money Farm", "Auto Collect"},
        ["Brookhaven"] = {"Fly", "Speed Boost", "No Clip"},
        ["Arsenal"] = {"Aimbot", "ESP", "Silent Aim"},
        ["Murder Mystery 2"] = {"ESP", "Teleport", "Admin Commands"},
        ["Phantom Forces"] = {"Aimbot", "ESP", "No Recoil"},
        ["Jailbreak"] = {"Money Farm", "Teleport", "Speed Boost"},
        ["Tower of Hell"] = {"Fly", "Super Jump", "No Clip"},
        ["MeepCity"] = {"Money Farm", "Speed Boost", "Fly"}
    }
    
    if recommendations[gameName] then
        showNotification("Detected: " .. gameName .. "\nRecommended scripts: " .. table.concat(recommendations[gameName], ", "), 5)
    else
        showNotification("Detected: " .. gameName .. "\nGeneral scripts recommended", 3)
    end
end

-- Initialize example features
spawn(function()
    wait(3) -- Wait for everything to load
    detectGameAndRecommend()
    showNotification("Script Hub Example Usage Loaded!\nPress RightShift to toggle GUI", 4)
end)

-- Export functions for external use
return {
    showNotification = showNotification,
    monitorScriptStatus = monitorScriptStatus,
    detectGameAndRecommend = detectGameAndRecommend,
    autoLoadScripts = autoLoadScripts
}
