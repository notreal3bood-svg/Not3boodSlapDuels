-- Not3bood - Slap Duels Script Hub [Admin Version]
-- Modern UI with smooth animations

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Configuration
local config = {
    speed = 16,
    jumpPower = 50,
    speedEnabled = false,
    jumpPowerEnabled = false,
    hitboxExpandEnabled = false
}

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Not3boodScriptHub"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Main Frame (Container)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 850, 0, 500)
mainFrame.Position = UDim2.new(0.5, -425, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

-- Add rounded corners
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

-- Add shadow effect
local shadow = Instance.new("ImageLabel")
shadow.Name = "Shadow"
shadow.Size = UDim2.new(1, 40, 1, 40)
shadow.Position = UDim2.new(0, -20, 0, -20)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxasset://textures/ui/InspectMenu/Shadow.png"
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.5
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(10, 10, 118, 118)
shadow.ZIndex = 0
shadow.Parent = mainFrame

-- Header
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
header.BorderSizePixel = 0
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 12)
headerCorner.Parent = header

-- Fix header corners (only top)
local headerFix = Instance.new("Frame")
headerFix.Size = UDim2.new(1, 0, 0, 12)
headerFix.Position = UDim2.new(0, 0, 1, -12)
headerFix.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
headerFix.BorderSizePixel = 0
headerFix.Parent = header

-- Title
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Not3bood - Slap Duels [🎉UPDATE]"
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- Minimize Button
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Name = "MinimizeBtn"
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -75, 0.5, -15)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Text = ""
minimizeBtn.AutoButtonColor = false
minimizeBtn.Parent = header

local minimizeBtnCorner = Instance.new("UICorner")
minimizeBtnCorner.CornerRadius = UDim.new(1, 0)
minimizeBtnCorner.Parent = minimizeBtn

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseBtn"
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0.5, -15)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
closeBtn.BorderSizePixel = 0
closeBtn.Text = ""
closeBtn.AutoButtonColor = false
closeBtn.Parent = header

local closeBtnCorner = Instance.new("UICorner")
closeBtnCorner.CornerRadius = UDim.new(1, 0)
closeBtnCorner.Parent = closeBtn

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 200, 1, -50)
sidebar.Position = UDim2.new(0, 0, 0, 50)
sidebar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
sidebar.BorderSizePixel = 0
sidebar.Parent = mainFrame

-- Player Info
local playerInfoFrame = Instance.new("Frame")
playerInfoFrame.Name = "PlayerInfo"
playerInfoFrame.Size = UDim2.new(1, 0, 0, 80)
playerInfoFrame.Position = UDim2.new(0, 0, 1, -80)
playerInfoFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
playerInfoFrame.BorderSizePixel = 0
playerInfoFrame.Parent = sidebar

-- Player Avatar
local playerAvatar = Instance.new("ImageLabel")
playerAvatar.Name = "Avatar"
playerAvatar.Size = UDim2.new(0, 50, 0, 50)
playerAvatar.Position = UDim2.new(0, 15, 0.5, -25)
playerAvatar.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
playerAvatar.BorderSizePixel = 0
playerAvatar.Image = Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
playerAvatar.Parent = playerInfoFrame

local avatarCorner = Instance.new("UICorner")
avatarCorner.CornerRadius = UDim.new(1, 0)
avatarCorner.Parent = playerAvatar

-- Player Name
local playerName = Instance.new("TextLabel")
playerName.Name = "PlayerName"
playerName.Size = UDim2.new(1, -80, 1, 0)
playerName.Position = UDim2.new(0, 75, 0, 0)
playerName.BackgroundTransparency = 1
playerName.Text = player.Name
playerName.Font = Enum.Font.GothamMedium
playerName.TextColor3 = Color3.fromRGB(255, 255, 255)
playerName.TextSize = 14
playerName.TextXAlignment = Enum.TextXAlignment.Left
playerName.TextYAlignment = Enum.TextYAlignment.Center
playerName.Parent = playerInfoFrame

-- Tab buttons container
local tabContainer = Instance.new("Frame")
tabContainer.Name = "TabContainer"
tabContainer.Size = UDim2.new(1, 0, 1, -80)
tabContainer.BackgroundTransparency = 1
tabContainer.Parent = sidebar

local tabLayout = Instance.new("UIListLayout")
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Padding = UDim.new(0, 5)
tabLayout.Parent = tabContainer

-- Content Frame
local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, -200, 1, -50)
contentFrame.Position = UDim2.new(0, 200, 0, 50)
contentFrame.BackgroundTransparency = 1
contentFrame.BorderSizePixel = 0
contentFrame.Parent = mainFrame

-- Function to create tab button
local function createTabButton(name, order)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Name = name .. "Tab"
    tabBtn.Size = UDim2.new(1, -20, 0, 45)
    tabBtn.Position = UDim2.new(0, 10, 0, 0)
    tabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    tabBtn.BorderSizePixel = 0
    tabBtn.Text = name
    tabBtn.Font = Enum.Font.GothamBold
    tabBtn.TextColor3 = Color3.fromRGB(180, 180, 190)
    tabBtn.TextSize = 14
    tabBtn.AutoButtonColor = false
    tabBtn.LayoutOrder = order
    tabBtn.Parent = tabContainer
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = tabBtn
    
    return tabBtn
end

-- Function to create tab content
local function createTabContent(name)
    local content = Instance.new("ScrollingFrame")
    content.Name = name .. "Content"
    content.Size = UDim2.new(1, -40, 1, -40)
    content.Position = UDim2.new(0, 20, 0, 20)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 4
    content.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 110)
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.Visible = false
    content.Parent = contentFrame
    
    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 15)
    layout.Parent = content
    
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        content.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
    end)
    
    return content
end

-- Create tabs
local mainTab = createTabButton("Main", 1)
local miscTab = createTabButton("Misc", 2)

-- Create tab contents
local mainContent = createTabContent("Main")
local miscContent = createTabContent("Misc")

-- Show main tab by default
mainContent.Visible = true
mainTab.BackgroundColor3 = Color3.fromRGB(70, 130, 255)
mainTab.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Tab switching logic
local currentTab = mainTab
local currentContent = mainContent

local function switchTab(tabBtn, content)
    if currentTab == tabBtn then return end
    
    -- Animate old tab
    TweenService:Create(currentTab, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(30, 30, 35),
        TextColor3 = Color3.fromRGB(180, 180, 190)
    }):Play()
    
    -- Animate new tab
    TweenService:Create(tabBtn, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(70, 130, 255),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }):Play()
    
    -- Switch content
    currentContent.Visible = false
    content.Visible = true
    
    currentTab = tabBtn
    currentContent = content
end

mainTab.MouseButton1Click:Connect(function()
    switchTab(mainTab, mainContent)
end)

miscTab.MouseButton1Click:Connect(function()
    switchTab(miscTab, miscContent)
end)

-- Function to create click button
local function createClickButton(parent, text, callback, color)
    local btnFrame = Instance.new("Frame")
    btnFrame.Size = UDim2.new(1, 0, 0, 50)
    btnFrame.BackgroundColor3 = color or Color3.fromRGB(30, 30, 35)
    btnFrame.BorderSizePixel = 0
    btnFrame.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btnFrame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = text
    btn.Font = Enum.Font.GothamMedium
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.Parent = btnFrame
    
    btn.MouseButton1Click:Connect(callback)
    
    -- Hover effect
    local baseColor = color or Color3.fromRGB(30, 30, 35)
    local hoverColor = Color3.fromRGB(
        math.min(baseColor.R * 255 + 20, 255),
        math.min(baseColor.G * 255 + 20, 255),
        math.min(baseColor.B * 255 + 20, 255)
    )
    
    btn.MouseEnter:Connect(function()
        TweenService:Create(btnFrame, TweenInfo.new(0.2), {
            BackgroundColor3 = hoverColor
        }):Play()
    end)
    
    btn.MouseLeave:Connect(function()
        TweenService:Create(btnFrame, TweenInfo.new(0.2), {
            BackgroundColor3 = baseColor
        }):Play()
    end)
    
    return btnFrame
end

-- Function to create toggle with label
local function createToggle(parent, labelText, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 50)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -80, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.Font = Enum.Font.GothamMedium
    label.TextColor3 = Color3.fromRGB(220, 220, 230)
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Name = "Toggle"
    toggleBtn.Size = UDim2.new(0, 50, 0, 28)
    toggleBtn.Position = UDim2.new(1, -60, 0.5, -14)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Text = ""
    toggleBtn.AutoButtonColor = false
    toggleBtn.Parent = frame
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggleBtn
    
    local toggleIndicator = Instance.new("Frame")
    toggleIndicator.Name = "Indicator"
    toggleIndicator.Size = UDim2.new(0, 22, 0, 22)
    toggleIndicator.Position = UDim2.new(0, 3, 0.5, -11)
    toggleIndicator.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    toggleIndicator.BorderSizePixel = 0
    toggleIndicator.Parent = toggleBtn
    
    local indicatorCorner = Instance.new("UICorner")
    indicatorCorner.CornerRadius = UDim.new(1, 0)
    indicatorCorner.Parent = toggleIndicator
    
    local enabled = false
    
    toggleBtn.MouseButton1Click:Connect(function()
        enabled = not enabled
        
        if enabled then
            TweenService:Create(toggleBtn, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(70, 130, 255)
            }):Play()
            TweenService:Create(toggleIndicator, TweenInfo.new(0.2), {
                Position = UDim2.new(1, -25, 0.5, -11),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            }):Play()
        else
            TweenService:Create(toggleBtn, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(50, 50, 60)
            }):Play()
            TweenService:Create(toggleIndicator, TweenInfo.new(0.2), {
                Position = UDim2.new(0, 3, 0.5, -11),
                BackgroundColor3 = Color3.fromRGB(255, 60, 60)
            }):Play()
        end
        
        callback(enabled)
    end)
    
    return frame, toggleBtn
end

-- Function to create input field with toggle
local function createInputToggle(parent, labelText, placeholder, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 100)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -80, 0, 30)
    label.Position = UDim2.new(0, 15, 0, 10)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.Font = Enum.Font.GothamMedium
    label.TextColor3 = Color3.fromRGB(220, 220, 230)
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Name = "Toggle"
    toggleBtn.Size = UDim2.new(0, 50, 0, 28)
    toggleBtn.Position = UDim2.new(1, -60, 0, 11)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Text = ""
    toggleBtn.AutoButtonColor = false
    toggleBtn.Parent = frame
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggleBtn
    
    local toggleIndicator = Instance.new("Frame")
    toggleIndicator.Name = "Indicator"
    toggleIndicator.Size = UDim2.new(0, 22, 0, 22)
    toggleIndicator.Position = UDim2.new(0, 3, 0.5, -11)
    toggleIndicator.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    toggleIndicator.BorderSizePixel = 0
    toggleIndicator.Parent = toggleBtn
    
    local indicatorCorner = Instance.new("UICorner")
    indicatorCorner.CornerRadius = UDim.new(1, 0)
    indicatorCorner.Parent = toggleIndicator
    
    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(1, -30, 0, 40)
    textBox.Position = UDim2.new(0, 15, 0, 50)
    textBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    textBox.BorderSizePixel = 0
    textBox.Text = ""
    textBox.PlaceholderText = placeholder
    textBox.Font = Enum.Font.Gotham
    textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
    textBox.TextSize = 13
    textBox.Parent = frame
    
    local textBoxCorner = Instance.new("UICorner")
    textBoxCorner.CornerRadius = UDim.new(0, 6)
    textBoxCorner.Parent = textBox
    
    local enabled = false
    
    toggleBtn.MouseButton1Click:Connect(function()
        enabled = not enabled
        
        if enabled then
            TweenService:Create(toggleBtn, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(70, 130, 255)
            }):Play()
            TweenService:Create(toggleIndicator, TweenInfo.new(0.2), {
                Position = UDim2.new(1, -25, 0.5, -11),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            }):Play()
        else
            TweenService:Create(toggleBtn, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(50, 50, 60)
            }):Play()
            TweenService:Create(toggleIndicator, TweenInfo.new(0.2), {
                Position = UDim2.new(0, 3, 0.5, -11),
                BackgroundColor3 = Color3.fromRGB(255, 60, 60)
            }):Play()
        end
        
        callback(enabled, textBox.Text)
    end)
    
    return frame, textBox, toggleBtn
end

-- Main Tab Content
createClickButton(mainContent, "Instant Win Blue (Click)", function()
    local character = player.Character
    if character then
        local endPart = workspace:FindFirstChild("EndPart", true)
        if endPart then
            character:SetPrimaryPartCFrame(endPart.CFrame)
        else
            warn("EndPart not found in workspace")
        end
    end
end, Color3.fromRGB(70, 130, 255))

createClickButton(mainContent, "Instant Win Red (Click)", function()
    local character = player.Character
    if character then
        local startPart = workspace:FindFirstChild("StartPart", true)
        if startPart then
            character:SetPrimaryPartCFrame(startPart.CFrame)
        else
            warn("StartPart not found in workspace")
        end
    end
end, Color3.fromRGB(255, 60, 60))

createToggle(mainContent, "Hitbox Expand", function(enabled)
    config.hitboxExpandEnabled = enabled
end)

-- Misc Tab Content
local speedFrame, speedTextBox, speedToggle = createInputToggle(miscContent, "Speed", "Type The Speed Here", function(enabled, value)
    config.speedEnabled = enabled
    local num = tonumber(value)
    if num then
        config.speed = num
    end
end)

local jumpFrame, jumpTextBox, jumpToggle = createInputToggle(miscContent, "Jump Power", "Type The Jump Power Here", function(enabled, value)
    config.jumpPowerEnabled = enabled
    local num = tonumber(value)
    if num then
        config.jumpPower = num
    end
end)

-- Hitbox Expander Loop
spawn(function()
    while wait(0.5) do
        if config.hitboxExpandEnabled then
            for _, otherPlayer in pairs(Players:GetPlayers()) do
                if otherPlayer ~= player and otherPlayer.Character then
                    local hrp = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp.Size = Vector3.new(10, 10, 10)
                        hrp.Transparency = 0.6
                        hrp.CanCollide = false
                    end
                end
            end
        else
            -- Reset hitboxes when disabled
            for _, otherPlayer in pairs(Players:GetPlayers()) do
                if otherPlayer ~= player and otherPlayer.Character then
                    local hrp = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp.Size = Vector3.new(2, 2, 1)
                        hrp.Transparency = 1
                        hrp.CanCollide = false
                    end
                end
            end
        end
    end
end)

-- Speed & Jump Power Loop
spawn(function()
    while wait(0.5) do
        if player.Character then
            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                if config.speedEnabled then
                    humanoid.WalkSpeed = config.speed
                else
                    humanoid.WalkSpeed = 16 -- Reset to default
                end
                if config.jumpPowerEnabled then
                    humanoid.JumpPower = config.jumpPower
                else
                    humanoid.JumpPower = 50 -- Reset to default
                end
            end
        end
    end
end)

-- Minimize functionality
local isMinimized = false
local originalSize = mainFrame.Size
local minimizedSize = UDim2.new(0, 300, 0, 50)

minimizeBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    
    if isMinimized then
        -- Hide content and sidebar
        sidebar.Visible = false
        contentFrame.Visible = false
        
        -- Animate to minimized size
        TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = minimizedSize
        }):Play()
    else
        -- Animate back to full size
        TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = originalSize
        }):Play()
        
        -- Show content and sidebar after animation
        wait(0.15)
        sidebar.Visible = true
        contentFrame.Visible = true
    end
end)

-- Close functionality
closeBtn.MouseButton1Click:Connect(function()
    TweenService:Create(mainFrame, TweenInfo.new(0.2), {
        Size = UDim2.new(0, 0, 0, 0)
    }):Play()
    wait(0.2)
    screenGui:Destroy()
end)

-- Dragging functionality
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Intro animation
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)

wait(0.1)

TweenService:Create(mainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = originalSize,
    Position = UDim2.new(0.5, -425, 0.5, -250)
}):Play()

print("Not3bood Script Hub loaded successfully!")
