--[[
    VUZEDY X BLUE v1.1
    Safe mobile GUI starter for YOUR OWN Roblox experience.

    Install:
      1. Open Roblox Studio.
      2. Add a LocalScript to StarterPlayer > StarterPlayerScripts.
      3. Paste this file's contents into the LocalScript.

    This is not an executor script and does not modify other players,
    access private game data, or download remote code.
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Avoid creating duplicate copies after respawn/re-execution.
local existing = playerGui:FindFirstChild("VUZEDY_X_BLUE")
if existing then
    existing:Destroy()
end

local COLORS = {
    background = Color3.fromRGB(13, 22, 40),
    panel = Color3.fromRGB(21, 36, 61),
    blue = Color3.fromRGB(38, 112, 205),
    blueHover = Color3.fromRGB(55, 133, 226),
    text = Color3.fromRGB(240, 246, 255),
    muted = Color3.fromRGB(160, 185, 215),
    green = Color3.fromRGB(75, 190, 130),
    red = Color3.fromRGB(205, 85, 95),
}

local gui = Instance.new("ScreenGui")
gui.Name = "VUZEDY_X_BLUE"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(320, 370)
main.Position = UDim2.new(0.5, -160, 0.5, -185)
main.BackgroundColor3 = COLORS.background
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = COLORS.blue
mainStroke.Thickness = 1.5
mainStroke.Transparency = 0.15
mainStroke.Parent = main

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 58)
header.BackgroundColor3 = COLORS.panel
header.BorderSizePixel = 0
header.Parent = main

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 14)
headerCorner.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -72, 1, 0)
title.Position = UDim2.fromOffset(16, 0)
title.BackgroundTransparency = 1
title.Text = "VUZEDY X"
title.TextColor3 = COLORS.text
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -32, 0, 18)
subtitle.Position = UDim2.fromOffset(16, 38)
subtitle.BackgroundTransparency = 1
subtitle.Text = "BLUE EDITION  •  v1.1"
subtitle.TextColor3 = COLORS.muted
subtitle.TextSize = 10
subtitle.Font = Enum.Font.Gotham
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(34, 34)
closeButton.Position = UDim2.new(1, -46, 0, 12)
closeButton.BackgroundColor3 = COLORS.red
closeButton.Text = "×"
closeButton.TextColor3 = COLORS.text
closeButton.TextSize = 24
closeButton.Font = Enum.Font.GothamBold
closeButton.AutoButtonColor = true
closeButton.Parent = header

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 9)
closeCorner.Parent = closeButton

local body = Instance.new("Frame")
body.Name = "Body"
body.Size = UDim2.new(1, -24, 1, -76)
body.Position = UDim2.fromOffset(12, 68)
body.BackgroundTransparency = 1
body.Parent = main

local function makeLabel(text, y, height, color, size, bold)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, height)
    label.Position = UDim2.fromOffset(0, y)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = color or COLORS.text
    label.TextSize = size or 14
    label.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextWrapped = true
    label.Parent = body
    return label
end

local function makeButton(text, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 40)
    button.Position = UDim2.fromOffset(0, y)
    button.BackgroundColor3 = COLORS.blue
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = COLORS.text
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = true
    button.Parent = body

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 9)
    corner.Parent = button

    button.Activated:Connect(callback)
    return button
end

makeLabel("Welcome, " .. player.DisplayName, 0, 22, COLORS.text, 15, true)
makeLabel("This starter menu is for your own Roblox experience.", 24, 34, COLORS.muted, 11, false)

-- Save the current lighting settings so the user can restore them.
local originalLighting = {
    GlobalShadows = Lighting.GlobalShadows,
    FogEnd = Lighting.FogEnd,
    EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
}

local boostEnabled = false

local boostButton = makeButton("FPS / GRAPHICS BOOST: OFF", 72, function()
    boostEnabled = not boostEnabled

    if boostEnabled then
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        boostButton.Text = "FPS / GRAPHICS BOOST: ON"
        boostButton.BackgroundColor3 = COLORS.green
    else
        Lighting.GlobalShadows = originalLighting.GlobalShadows
        Lighting.FogEnd = originalLighting.FogEnd
        Lighting.EnvironmentDiffuseScale = originalLighting.EnvironmentDiffuseScale
        Lighting.EnvironmentSpecularScale = originalLighting.EnvironmentSpecularScale
        boostButton.Text = "FPS / GRAPHICS BOOST: OFF"
        boostButton.BackgroundColor3 = COLORS.blue
    end
end)

makeButton("RESTORE GRAPHICS", 120, function()
    boostEnabled = false
    Lighting.GlobalShadows = originalLighting.GlobalShadows
    Lighting.FogEnd = originalLighting.FogEnd
    Lighting.EnvironmentDiffuseScale = originalLighting.EnvironmentDiffuseScale
    Lighting.EnvironmentSpecularScale = originalLighting.EnvironmentSpecularScale
    boostButton.Text = "FPS / GRAPHICS BOOST: OFF"
    boostButton.BackgroundColor3 = COLORS.blue
end)

makeLabel("GAME MODULES", 174, 22, COLORS.text, 13, true)
makeLabel("MM2 • MMV • Blox Fruits • Brookhaven • Rivals", 198, 28, COLORS.muted, 10, false)
makeLabel("Game-specific features must be added by the developer of that experience. This menu does not provide cheats or executor exploits.", 232, 58, COLORS.muted, 10, false)

local status = makeLabel("Status: Ready", 296, 20, COLORS.green, 11, true)

-- Small floating reopen button.
local reopen = Instance.new("TextButton")
reopen.Name = "ReopenButton"
reopen.Size = UDim2.fromOffset(54, 54)
reopen.Position = UDim2.new(0, 16, 0.55, 0)
reopen.BackgroundColor3 = COLORS.blue
reopen.Text = "VX"
reopen.TextColor3 = COLORS.text
reopen.TextSize = 18
reopen.Font = Enum.Font.GothamBold
reopen.Visible = false
reopen.Parent = gui

local reopenCorner = Instance.new("UICorner")
reopenCorner.CornerRadius = UDim.new(1, 0)
reopenCorner.Parent = reopen

closeButton.Activated:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)

reopen.Activated:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

-- Drag the window with mouse or touch, using the header as the handle.
local dragging = false
local dragInput
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

-- Keep the window usable on smaller phone screens.
local function fitToScreen()
    local camera = workspace.CurrentCamera
    if not camera then
        return
    end

    local viewport = camera.ViewportSize
    local maxWidth = math.max(260, viewport.X - 24)
    local maxHeight = math.max(300, viewport.Y - 48)

    main.Size = UDim2.fromOffset(
        math.min(320, maxWidth),
        math.min(370, maxHeight)
    )
    main.Position = UDim2.new(0.5, -main.Size.X.Offset / 2, 0.5, -main.Size.Y.Offset / 2)
end

fitToScreen()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitToScreen)
end

status.Text = "Status: Ready • Local GUI only"
