-- Script Hub Configuration Settings
-- Customize the behavior and appearance of the script hub

local Settings = {
    -- GUI Settings
    GUI = {
        -- Main window settings
        MainFrame = {
            Size = UDim2.new(0, 500, 0, 400),
            Position = UDim2.new(0.5, -250, 0.5, -200),
            BackgroundColor = Color3.fromRGB(25, 25, 35),
            Draggable = true
        },
        
        -- Title bar settings
        TitleBar = {
            Height = 40,
            BackgroundColor = Color3.fromRGB(45, 45, 65),
            Title = "🎮 Script Hub v1.0",
            Font = Enum.Font.SourceSansBold,
            TextSize = 18
        },
        
        -- Tab settings
        Tabs = {
            Width = 120,
            ButtonHeight = 35,
            BackgroundColor = Color3.fromRGB(35, 35, 55),
            SelectedColor = Color3.fromRGB(80, 80, 120),
            HoverColor = Color3.fromRGB(70, 70, 90),
            Font = Enum.Font.SourceSans,
            TextSize = 14
        },
        
        -- Content area settings
        Content = {
            BackgroundColor = Color3.fromRGB(30, 30, 45),
            ScrollBarThickness = 8,
            ButtonHeight = 40,
            ButtonSpacing = 5
        }
    },
    
    -- Script Settings
    Scripts = {
        -- Default script behavior
        AutoLoad = false,
        ShowNotifications = true,
        LogToConsole = true,
        
        -- Script categories
        Categories = {
            "General",
            "Aimbot", 
            "ESP",
            "Movement",
            "Teleport",
            "Money",
            "Admin"
        },
        
        -- Script execution settings
        Execution = {
            Timeout = 5, -- seconds
            RetryAttempts = 3,
            SafeMode = true
        }
    },
    
    -- Performance Settings
    Performance = {
        -- GUI performance
        MaxFPS = 60,
        ReduceAnimations = false,
        DisableEffects = false,
        
        -- Script performance
        MaxLoadedScripts = 20,
        CleanupInterval = 30, -- seconds
        MemoryLimit = 100 -- MB
    },
    
    -- Security Settings
    Security = {
        -- Anti-detection measures
        ObfuscateCode = false,
        RandomizeNames = false,
        HideFromLogs = false,
        
        -- Permission settings
        RequireConfirmation = true,
        AllowUnsafeScripts = false,
        LogScriptUsage = true
    },
    
    -- User Preferences
    UserPreferences = {
        -- Appearance
        Theme = "Dark", -- Dark, Light, Custom
        AccentColor = Color3.fromRGB(100, 150, 255),
        FontSize = 14,
        
        -- Behavior
        AutoSave = true,
        ShowTooltips = true,
        EnableSounds = false,
        
        -- Notifications
        ShowLoadMessages = true,
        ShowErrorMessages = true,
        NotificationDuration = 3 -- seconds
    },
    
    -- Key Bindings
    KeyBindings = {
        -- GUI controls
        ToggleGUI = Enum.KeyCode.RightShift,
        CloseGUI = Enum.KeyCode.Escape,
        
        -- Script controls
        ReloadScripts = Enum.KeyCode.R,
        UnloadAll = Enum.KeyCode.U,
        
        -- Movement scripts
        FlyToggle = Enum.KeyCode.F,
        SpeedBoost = Enum.KeyCode.LeftShift,
        SuperJump = Enum.KeyCode.Space
    },
    
    -- Network Settings
    Network = {
        -- Update settings
        CheckForUpdates = true,
        UpdateInterval = 3600, -- seconds
        AutoUpdate = false,
        
        -- Remote script loading
        AllowRemoteScripts = false,
        RemoteScriptTimeout = 10,
        TrustedDomains = {}
    },
    
    -- Debug Settings
    Debug = {
        -- Debug mode
        Enabled = false,
        LogLevel = "INFO", -- DEBUG, INFO, WARN, ERROR
        LogToFile = false,
        
        -- Development tools
        ShowDebugInfo = false,
        EnableConsole = false,
        PerformanceMonitoring = false
    }
}

-- Helper functions for settings management
local SettingsManager = {}

-- Get a setting value
function SettingsManager.get(path)
    local current = Settings
    for part in string.gmatch(path, "[^.]+") do
        current = current[part]
        if not current then
            return nil
        end
    end
    return current
end

-- Set a setting value
function SettingsManager.set(path, value)
    local parts = {}
    for part in string.gmatch(path, "[^.]+") do
        table.insert(parts, part)
    end
    
    local current = Settings
    for i = 1, #parts - 1 do
        if not current[parts[i]] then
            current[parts[i]] = {}
        end
        current = current[parts[i]]
    end
    
    current[parts[#parts]] = value
end

-- Reset settings to default
function SettingsManager.reset()
    -- Settings are already at default values
    -- This function would reset any user modifications
end

-- Export settings to string
function SettingsManager.export()
    return HttpService:JSONEncode(Settings)
end

-- Import settings from string
function SettingsManager.import(settingsString)
    local success, importedSettings = pcall(function()
        return HttpService:JSONDecode(settingsString)
    end)
    
    if success then
        Settings = importedSettings
        return true
    else
        return false
    end
end

-- Validate settings
function SettingsManager.validate()
    local errors = {}
    
    -- Validate GUI settings
    if Settings.GUI.MainFrame.Size.X.Offset < 300 then
        table.insert(errors, "GUI width too small (minimum 300px)")
    end
    
    if Settings.GUI.MainFrame.Size.Y.Offset < 200 then
        table.insert(errors, "GUI height too small (minimum 200px)")
    end
    
    -- Validate script settings
    if Settings.Scripts.Execution.Timeout < 1 then
        table.insert(errors, "Script timeout too short (minimum 1 second)")
    end
    
    -- Validate performance settings
    if Settings.Performance.MaxLoadedScripts < 1 then
        table.insert(errors, "Max loaded scripts must be at least 1")
    end
    
    return #errors == 0, errors
end

-- Return the settings and manager
return {
    Settings = Settings,
    Manager = SettingsManager
}
