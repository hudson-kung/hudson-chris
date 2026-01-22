// Script Hub Web Interface JavaScript

// Script Data
const scriptData = {
    general: [
        {
            id: 'infinite-jump',
            name: 'Infinite Jump',
            description: 'Allows continuous jumping without cooldown',
            code: `-- Infinite Jump Script
local UserInputService = game:GetService("UserInputService")
local player = game.Players.LocalPlayer

UserInputService.JumpRequest:Connect(function()
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.Jump = true
    end
end)

print("Infinite Jump Loaded")`,
            loaded: false
        },
        {
            id: 'speed-boost',
            name: 'Speed Boost',
            description: 'Increases walking speed significantly',
            code: `-- Speed Boost Script
local player = game.Players.LocalPlayer

if player.Character and player.Character:FindFirstChild("Humanoid") then
    player.Character.Humanoid.WalkSpeed = 50
end

print("Speed Boost Loaded")`,
            loaded: false
        },
        {
            id: 'no-clip',
            name: 'No Clip',
            description: 'Disables collision detection for walls',
            code: `-- No Clip Script
local player = game.Players.LocalPlayer

if player.Character then
    for _, part in pairs(player.Character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = false
        end
    end
end

print("No Clip Loaded")`,
            loaded: false
        }
    ],
    aimbot: [
        {
            id: 'silent-aim',
            name: 'Silent Aim',
            description: 'Subtle aim assistance for targeting',
            code: `-- Silent Aim Script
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
            print("Aiming at: " .. target.Name)
        end
    end
end)

print("Silent Aim Loaded")`,
            loaded: false
        },
        {
            id: 'lock-on',
            name: 'Lock On',
            description: 'Direct targeting system for precise aiming',
            code: `-- Lock On Script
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
        print("Locked on to: " .. lockedTarget.Name)
    end
end)

lockOn()
print("Lock On Loaded")`,
            loaded: false
        }
    ],
    esp: [
        {
            id: 'box-esp',
            name: 'Box ESP',
            description: 'Shows boxes around players for visibility',
            code: `-- Box ESP Script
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

print("Box ESP Loaded")`,
            loaded: false
        },
        {
            id: 'name-esp',
            name: 'Name ESP',
            description: 'Displays player names above their heads',
            code: `-- Name ESP Script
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

print("Name ESP Loaded")`,
            loaded: false
        }
    ],
    movement: [
        {
            id: 'fly',
            name: 'Fly',
            description: 'Enables flight mode (Press F to toggle)',
            code: `-- Fly Script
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

print("Fly Script Loaded")`,
            loaded: false
        },
        {
            id: 'super-jump',
            name: 'Super Jump',
            description: 'Increases jump height significantly',
            code: `-- Super Jump Script
local player = game.Players.LocalPlayer

if player.Character and player.Character:FindFirstChild("Humanoid") then
    player.Character.Humanoid.JumpPower = 100
end

print("Super Jump Loaded")`,
            loaded: false
        }
    ],
    teleport: [
        {
            id: 'tp-to-player',
            name: 'TP to Player',
            description: 'Teleport to other players',
            code: `-- TP to Player Script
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

print("TP to Player Loaded")`,
            loaded: false
        },
        {
            id: 'tp-to-spawn',
            name: 'TP to Spawn',
            description: 'Teleport back to spawn point',
            code: `-- TP to Spawn Script
local player = game.Players.LocalPlayer

if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
    player.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
end

print("TP to Spawn Loaded")`,
            loaded: false
        }
    ],
    money: [
        {
            id: 'money-farm',
            name: 'Money Farm',
            description: 'Automated money collection system',
            code: `-- Money Farm Script
local player = game.Players.LocalPlayer

-- Placeholder money farming logic
for i = 1, 100 do
    wait(1)
    print("Farming money... " .. i .. "/100")
end

print("Money Farm Loaded")`,
            loaded: false
        },
        {
            id: 'auto-collect',
            name: 'Auto Collect',
            description: 'Automatically collect nearby items',
            code: `-- Auto Collect Script
local workspace = game.Workspace

-- Placeholder auto collect logic
for _, item in pairs(workspace:GetDescendants()) do
    if item.Name:find("Coin") or item.Name:find("Money") then
        print("Collecting: " .. item.Name)
    end
end

print("Auto Collect Loaded")`,
            loaded: false
        }
    ],
    admin: [
        {
            id: 'admin-commands',
            name: 'Admin Commands',
            description: 'Basic admin command system',
            code: `-- Admin Commands Script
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

print("Admin Commands Loaded")`,
            loaded: false
        },
        {
            id: 'server-control',
            name: 'Server Control',
            description: 'Advanced server manipulation tools',
            code: `-- Server Control Script
local player = game.Players.LocalPlayer

-- Placeholder server control logic
print("Server Control Loaded")
print("Note: This is a placeholder script")`,
            loaded: false
        }
    ]
};

// Application State
let currentCategory = 'general';
let selectedScript = null;
let settings = {
    theme: 'dark',
    animations: true,
    autoload: false,
    notifications: true
};

// DOM Elements
const elements = {
    navItems: document.querySelectorAll('.nav-item'),
    scriptsGrid: document.getElementById('scriptsGrid'),
    categoryTitle: document.getElementById('categoryTitle'),
    loadedCount: document.getElementById('loadedCount'),
    totalCount: document.getElementById('totalCount'),
    scriptModal: document.getElementById('scriptModal'),
    settingsModal: document.getElementById('settingsModal'),
    notificationContainer: document.getElementById('notificationContainer')
};

// Initialize Application
document.addEventListener('DOMContentLoaded', function() {
    initializeEventListeners();
    loadCategory('general');
    updateStatus();
    loadSettings();
});

// Event Listeners
function initializeEventListeners() {
    // Navigation
    elements.navItems.forEach(item => {
        item.addEventListener('click', function() {
            const category = this.dataset.category;
            loadCategory(category);
        });
    });

    // Modal Controls
    document.getElementById('closeModal').addEventListener('click', closeModal);
    document.getElementById('closeSettings').addEventListener('click', closeSettingsModal);
    
    // Settings
    document.getElementById('settingsBtn').addEventListener('click', openSettingsModal);
    document.getElementById('saveSettings').addEventListener('click', saveSettings);
    document.getElementById('resetSettings').addEventListener('click', resetSettings);
    
    // Theme Toggle
    document.getElementById('toggleTheme').addEventListener('click', toggleTheme);
    
    // Category Controls
    document.getElementById('loadAllBtn').addEventListener('click', loadAllScripts);
    document.getElementById('unloadAllBtn').addEventListener('click', unloadAllScripts);
    document.getElementById('refreshBtn').addEventListener('click', refreshScripts);
    
    // Modal Actions
    document.getElementById('loadScriptBtn').addEventListener('click', loadSelectedScript);
    document.getElementById('unloadScriptBtn').addEventListener('click', unloadSelectedScript);
    document.getElementById('copyScriptBtn').addEventListener('click', copyScriptCode);
    
    // Close modals on outside click
    elements.scriptModal.addEventListener('click', function(e) {
        if (e.target === this) closeModal();
    });
    
    elements.settingsModal.addEventListener('click', function(e) {
        if (e.target === this) closeSettingsModal();
    });
}

// Category Management
function loadCategory(category) {
    currentCategory = category;
    
    // Update navigation
    elements.navItems.forEach(item => {
        item.classList.remove('active');
        if (item.dataset.category === category) {
            item.classList.add('active');
        }
    });
    
    // Update title
    const titles = {
        general: 'General Scripts',
        aimbot: 'Aimbot Scripts',
        esp: 'ESP Scripts',
        movement: 'Movement Scripts',
        teleport: 'Teleport Scripts',
        money: 'Money Scripts',
        admin: 'Admin Scripts'
    };
    
    elements.categoryTitle.textContent = titles[category] || 'Scripts';
    
    // Load scripts
    renderScripts(category);
    updateStatus();
}

function renderScripts(category) {
    const scripts = scriptData[category] || [];
    elements.scriptsGrid.innerHTML = '';
    
    scripts.forEach(script => {
        const scriptCard = createScriptCard(script);
        elements.scriptsGrid.appendChild(scriptCard);
    });
}

function createScriptCard(script) {
    const card = document.createElement('div');
    card.className = `script-card ${script.loaded ? 'loaded' : ''}`;
    card.dataset.scriptId = script.id;
    
    card.innerHTML = `
        <div class="script-header">
            <div>
                <div class="script-title">${script.name}</div>
                <div class="script-category">${currentCategory}</div>
            </div>
            <div class="script-status ${script.loaded ? 'loaded' : 'unloaded'}">
                ${script.loaded ? 'Loaded' : 'Unloaded'}
            </div>
        </div>
        <div class="script-description">${script.description}</div>
        <div class="script-actions">
            <button class="btn btn-small btn-primary" onclick="toggleScript('${script.id}')">
                ${script.loaded ? 'Unload' : 'Load'}
            </button>
            <button class="btn btn-small btn-secondary" onclick="viewScript('${script.id}')">
                View
            </button>
        </div>
    `;
    
    return card;
}

// Script Management
function toggleScript(scriptId) {
    const script = findScript(scriptId);
    if (script) {
        script.loaded = !script.loaded;
        renderScripts(currentCategory);
        updateStatus();
        
        if (script.loaded) {
            showNotification(`Loaded ${script.name}`, 'success');
        } else {
            showNotification(`Unloaded ${script.name}`, 'info');
        }
    }
}

function loadSelectedScript() {
    if (selectedScript) {
        selectedScript.loaded = true;
        renderScripts(currentCategory);
        updateStatus();
        closeModal();
        showNotification(`Loaded ${selectedScript.name}`, 'success');
    }
}

function unloadSelectedScript() {
    if (selectedScript) {
        selectedScript.loaded = false;
        renderScripts(currentCategory);
        updateStatus();
        closeModal();
        showNotification(`Unloaded ${selectedScript.name}`, 'info');
    }
}

function loadAllScripts() {
    const scripts = scriptData[currentCategory] || [];
    scripts.forEach(script => {
        script.loaded = true;
    });
    renderScripts(currentCategory);
    updateStatus();
    showNotification('Loaded all scripts in this category', 'success');
}

function unloadAllScripts() {
    const scripts = scriptData[currentCategory] || [];
    scripts.forEach(script => {
        script.loaded = false;
    });
    renderScripts(currentCategory);
    updateStatus();
    showNotification('Unloaded all scripts in this category', 'info');
}

function refreshScripts() {
    renderScripts(currentCategory);
    showNotification('Scripts refreshed', 'info');
}

// Script Viewing
function viewScript(scriptId) {
    const script = findScript(scriptId);
    if (script) {
        selectedScript = script;
        
        document.getElementById('modalTitle').textContent = script.name;
        document.getElementById('scriptName').textContent = script.name;
        document.getElementById('scriptCategory').textContent = currentCategory;
        document.getElementById('scriptStatus').textContent = script.loaded ? 'Loaded' : 'Unloaded';
        document.getElementById('scriptStatus').className = script.loaded ? 'loaded' : 'unloaded';
        document.getElementById('scriptCode').textContent = script.code;
        
        elements.scriptModal.classList.add('active');
    }
}

function copyScriptCode() {
    if (selectedScript) {
        navigator.clipboard.writeText(selectedScript.code).then(() => {
            showNotification('Script code copied to clipboard', 'success');
        }).catch(() => {
            showNotification('Failed to copy script code', 'error');
        });
    }
}

// Modal Management
function closeModal() {
    elements.scriptModal.classList.remove('active');
    selectedScript = null;
}

function openSettingsModal() {
    elements.settingsModal.classList.add('active');
    updateSettingsUI();
}

function closeSettingsModal() {
    elements.settingsModal.classList.remove('active');
}

// Settings Management
function loadSettings() {
    const saved = localStorage.getItem('scriptHubSettings');
    if (saved) {
        settings = { ...settings, ...JSON.parse(saved) };
        applySettings();
    }
}

function saveSettings() {
    settings.theme = document.getElementById('themeSelect').value;
    settings.animations = document.getElementById('animationsToggle').checked;
    settings.autoload = document.getElementById('autoloadToggle').checked;
    settings.notifications = document.getElementById('notificationsToggle').checked;
    
    localStorage.setItem('scriptHubSettings', JSON.stringify(settings));
    applySettings();
    closeSettingsModal();
    showNotification('Settings saved successfully', 'success');
}

function resetSettings() {
    settings = {
        theme: 'dark',
        animations: true,
        autoload: false,
        notifications: true
    };
    
    localStorage.removeItem('scriptHubSettings');
    applySettings();
    updateSettingsUI();
    showNotification('Settings reset to default', 'info');
}

function updateSettingsUI() {
    document.getElementById('themeSelect').value = settings.theme;
    document.getElementById('animationsToggle').checked = settings.animations;
    document.getElementById('autoloadToggle').checked = settings.autoload;
    document.getElementById('notificationsToggle').checked = settings.notifications;
}

function applySettings() {
    // Apply theme
    document.body.className = settings.theme === 'dark' ? '' : `${settings.theme}-theme`;
    
    // Apply animations
    if (!settings.animations) {
        document.documentElement.style.setProperty('--transition', 'none');
    } else {
        document.documentElement.style.setProperty('--transition', 'all 0.3s cubic-bezier(0.4, 0, 0.2, 1)');
    }
}

function toggleTheme() {
    const themes = ['dark', 'light', 'neon'];
    const currentIndex = themes.indexOf(settings.theme);
    const nextIndex = (currentIndex + 1) % themes.length;
    settings.theme = themes[nextIndex];
    
    applySettings();
    updateSettingsUI();
    saveSettings();
}

// Utility Functions
function findScript(scriptId) {
    for (const category in scriptData) {
        const script = scriptData[category].find(s => s.id === scriptId);
        if (script) return script;
    }
    return null;
}

function updateStatus() {
    let loadedCount = 0;
    let totalCount = 0;
    
    for (const category in scriptData) {
        scriptData[category].forEach(script => {
            totalCount++;
            if (script.loaded) loadedCount++;
        });
    }
    
    elements.loadedCount.textContent = loadedCount;
    elements.totalCount.textContent = totalCount;
}

function showNotification(message, type = 'info') {
    if (!settings.notifications) return;
    
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    
    const icons = {
        success: 'fa-check-circle',
        error: 'fa-exclamation-circle',
        warning: 'fa-exclamation-triangle',
        info: 'fa-info-circle'
    };
    
    notification.innerHTML = `
        <i class="fas ${icons[type]}"></i>
        <span>${message}</span>
    `;
    
    elements.notificationContainer.appendChild(notification);
    
    setTimeout(() => {
        notification.style.animation = 'slideInRight 0.3s ease reverse';
        setTimeout(() => {
            notification.remove();
        }, 300);
    }, 3000);
}

// Keyboard Shortcuts
document.addEventListener('keydown', function(e) {
    // ESC to close modals
    if (e.key === 'Escape') {
        closeModal();
        closeSettingsModal();
    }
    
    // Ctrl+S to save settings
    if (e.ctrlKey && e.key === 's') {
        e.preventDefault();
        saveSettings();
    }
    
    // Ctrl+R to refresh scripts
    if (e.ctrlKey && e.key === 'r') {
        e.preventDefault();
        refreshScripts();
    }
});

// Auto-save settings periodically
setInterval(() => {
    localStorage.setItem('scriptHubSettings', JSON.stringify(settings));
}, 30000); // Save every 30 seconds
