-- MinimaHub - merged safe UI / client-visual build
-- Standard Roblox Luau APIs only.
-- This build intentionally excludes combat automation, targeting, player ESP,
-- exploit movement, bypasses, remote execution, and game-disruption features.

-- Safe for LocalScripts and for executors that call game:HttpGet:
-- every service is fetched with a fallback so nothing errors if one is missing.
local function svc(name)
    local ok, service = pcall(function()
        return game:GetService(name)
    end)
    if ok and service then
        return service
    end
    warn("[MinimaHub] Service unavailable: " .. tostring(name))
    return nil
end

local Players = svc("Players")
local RunService = svc("RunService")
local UserInputService = svc("UserInputService")
local Lighting = svc("Lighting")

if not (Players and RunService and UserInputService and Lighting) then
    warn("[MinimaHub] Required services missing. Aborting.")
    return
end

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    warn("[MinimaHub] LocalPlayer unavailable.")
    return
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 10)
if not PlayerGui then
    warn("[MinimaHub] PlayerGui unavailable.")
    return
end

local old = PlayerGui:FindFirstChild("MinimaHub")
if old then old:Destroy() end

local COLORS = {
    bg = Color3.fromRGB(17, 19, 25),
    panel = Color3.fromRGB(25, 28, 37),
    panel2 = Color3.fromRGB(32, 36, 47),
    accent = Color3.fromRGB(119, 96, 255),
    text = Color3.fromRGB(238, 240, 248),
    muted = Color3.fromRGB(157, 163, 180),
    line = Color3.fromRGB(54, 59, 74),
}

local gui = Instance.new("ScreenGui")
gui.Name = "MinimaHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 10
gui.Parent = PlayerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(720, 470)
main.Position = UDim2.new(0.5, -360, 0.5, -235)
main.BackgroundColor3 = COLORS.bg
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = COLORS.line
stroke.Thickness = 1
stroke.Parent = main

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = COLORS.panel
top.BorderSizePixel = 0
top.Parent = main
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(16, 0)
title.Size = UDim2.new(1, -70, 1, 0)
title.Font = Enum.Font.GothamBold
title.Text = "MINIMAHUB  /  CLIENT VISUALS"
title.TextColor3 = COLORS.text
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 30)
close.Position = UDim2.new(1, -44, 0, 9)
close.BackgroundColor3 = COLORS.panel2
close.Text = "×"
close.TextColor3 = COLORS.text
close.TextSize = 22
close.Font = Enum.Font.Gotham
close.BorderSizePixel = 0
close.Parent = top
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(0, 48)
sidebar.Size = UDim2.new(0, 170, 1, -48)
sidebar.BackgroundColor3 = COLORS.panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 6)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local sidePad = Instance.new("UIPadding")
sidePad.PaddingTop = UDim.new(0, 14)
sidePad.PaddingLeft = UDim.new(0, 10)
sidePad.PaddingRight = UDim.new(0, 10)
sidePad.Parent = sidebar

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(170, 48)
content.Size = UDim2.new(1, -170, 1, -48)
content.BackgroundTransparency = 1
content.Parent = main

local pageTitle = Instance.new("TextLabel")
pageTitle.BackgroundTransparency = 1
pageTitle.Position = UDim2.fromOffset(20, 15)
pageTitle.Size = UDim2.new(1, -40, 0, 30)
pageTitle.Font = Enum.Font.GothamBold
pageTitle.TextColor3 = COLORS.text
pageTitle.TextSize = 19
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Text = "Home"
pageTitle.Parent = content

local pageBody = Instance.new("ScrollingFrame")
pageBody.Position = UDim2.fromOffset(20, 55)
pageBody.Size = UDim2.new(1, -40, 1, -72)
pageBody.BackgroundTransparency = 1
pageBody.BorderSizePixel = 0
pageBody.ScrollBarThickness = 4
pageBody.ScrollBarImageColor3 = COLORS.accent
pageBody.CanvasSize = UDim2.new()
pageBody.AutomaticCanvasSize = Enum.AutomaticSize.Y
pageBody.Parent = content

local bodyLayout = Instance.new("UIListLayout")
bodyLayout.Padding = UDim.new(0, 9)
bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
bodyLayout.Parent = pageBody

local function addText(text, color, height)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, height or 42)
    label.BackgroundColor3 = COLORS.panel
    label.BorderSizePixel = 0
    label.Font = Enum.Font.Gotham
    label.Text = text
    label.TextColor3 = color or COLORS.text
    label.TextSize = 13
    label.TextWrapped = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = pageBody
    Instance.new("UICorner", label).CornerRadius = UDim.new(0, 8)
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 12)
    pad.PaddingRight = UDim.new(0, 12)
    pad.Parent = label
    return label
end

local function clearPage(name)
    pageTitle.Text = name
    for _, child in ipairs(pageBody:GetChildren()) do
        if child ~= bodyLayout then child:Destroy() end
    end
end

local function makeButton(text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -4, 0, 38)
    button.BackgroundColor3 = COLORS.panel2
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamMedium
    button.Text = text
    button.TextColor3 = COLORS.text
    button.TextSize = 13
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.Parent = pageBody
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 12)
    pad.Parent = button
    button.MouseButton1Click:Connect(callback)
    return button
end

local function makeToggle(name, initial, callback)
    local enabled = initial == true
    local button = nil
    local function refresh()
        button.Text = name .. (enabled and "     [ON]" or "     [OFF]")
        button.BackgroundColor3 = enabled and Color3.fromRGB(54, 48, 91) or COLORS.panel2
    end
    button = makeButton("", function()
        enabled = not enabled
        refresh()
        callback(enabled)
    end)
    refresh()
    return function(value)
        enabled = value == true
        refresh()
        callback(enabled)
    end
end

local function makeSlider(name, minValue, maxValue, initial, callback)
    local value = math.clamp(initial, minValue, maxValue)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -4, 0, 58)
    holder.BackgroundColor3 = COLORS.panel
    holder.BorderSizePixel = 0
    holder.Parent = pageBody
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(12, 4)
    label.Size = UDim2.new(1, -24, 0, 22)
    label.Font = Enum.Font.GothamMedium
    label.TextColor3 = COLORS.text
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder

    local bar = Instance.new("TextButton")
    bar.Position = UDim2.fromOffset(12, 34)
    bar.Size = UDim2.new(1, -24, 0, 12)
    bar.BackgroundColor3 = COLORS.panel2
    bar.Text = ""
    bar.AutoButtonColor = false
    bar.BorderSizePixel = 0
    bar.Parent = holder
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = COLORS.accent
    fill.BorderSizePixel = 0
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function setFromX(x)
        local alpha = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        value = minValue + (maxValue - minValue) * alpha
        value = math.floor(value * 100 + 0.5) / 100
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        label.Text = name .. ": " .. tostring(value)
        callback(value)
    end
    bar.MouseButton1Down:Connect(function(x) dragging = true; setFromX(x) end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            setFromX(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    local alpha = (value - minValue) / (maxValue - minValue)
    fill.Size = UDim2.new(alpha, 0, 1, 0)
    label.Text = name .. ": " .. tostring(value)
end

-- Keep original Lighting values so the user can restore them at any time.
local originalLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogStart = Lighting.FogStart,
    FogEnd = Lighting.FogEnd,
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    ColorShift_Top = Lighting.ColorShift_Top,
    ColorShift_Bottom = Lighting.ColorShift_Bottom,
}
local ownedEffect = Lighting:FindFirstChild("MinimaHubColorCorrection")
if ownedEffect then ownedEffect:Destroy() end
local colorEffect = Instance.new("ColorCorrectionEffect")
colorEffect.Name = "MinimaHubColorCorrection"
colorEffect.Enabled = false
colorEffect.Parent = Lighting

local function restoreLighting()
    for property, value in pairs(originalLighting) do
        pcall(function() Lighting[property] = value end)
    end
    colorEffect.Enabled = false
end

local function applyPreset(preset)
    if preset == "Off" then
        restoreLighting()
    elseif preset == "Night" then
        Lighting.ClockTime = 0
        Lighting.Brightness = 1.5
        Lighting.Ambient = Color3.fromRGB(85, 92, 130)
        Lighting.OutdoorAmbient = Color3.fromRGB(65, 70, 105)
        colorEffect.Enabled = true
        colorEffect.TintColor = Color3.fromRGB(185, 195, 255)
        colorEffect.Contrast = 0.08
        colorEffect.Saturation = -0.08
    elseif preset == "Sunset" then
        Lighting.ClockTime = 17.8
        Lighting.Brightness = 2
        Lighting.Ambient = Color3.fromRGB(145, 95, 85)
        Lighting.OutdoorAmbient = Color3.fromRGB(120, 80, 75)
        colorEffect.Enabled = true
        colorEffect.TintColor = Color3.fromRGB(255, 215, 190)
        colorEffect.Contrast = 0.06
        colorEffect.Saturation = 0.12
    elseif preset == "Cold" then
        Lighting.Ambient = Color3.fromRGB(100, 125, 155)
        Lighting.OutdoorAmbient = Color3.fromRGB(90, 115, 150)
        colorEffect.Enabled = true
        colorEffect.TintColor = Color3.fromRGB(190, 220, 255)
        colorEffect.Contrast = 0.04
        colorEffect.Saturation = -0.12
    elseif preset == "Monochrome" then
        colorEffect.Enabled = true
        colorEffect.TintColor = Color3.fromRGB(235, 235, 245)
        colorEffect.Contrast = 0.18
        colorEffect.Saturation = -1
    end
end

local function showHome()
    clearPage("Home")
    addText("MinimaHub v1.2 is loaded. Choose a section from the left.", COLORS.muted, 44)
    addText("Merged from the supplied source: safe interface and local visual settings only.", COLORS.muted, 48)
    addText("Place ID: " .. tostring(game.PlaceId))
    addText("Experience: " .. tostring(game.Name))
    addText("Players in server: " .. tostring(#Players:GetPlayers()))
    addText("Local player: " .. LocalPlayer.Name)
end

local function showVisuals()
    clearPage("Client Visuals")
    addText("These options change only your local client presentation. They do not reveal or target other players.", COLORS.muted, 52)

    addText("Lighting presets", COLORS.text, 30)
    for _, preset in ipairs({"Off", "Night", "Sunset", "Cold", "Monochrome"}) do
        makeButton("Apply " .. preset, function() applyPreset(preset) end)
    end

    addText("Custom color correction", COLORS.text, 30)
    makeToggle("Enable color correction", false, function(on)
        colorEffect.Enabled = on
    end)
    makeSlider("Contrast", -1, 1, 0, function(v)
        colorEffect.Contrast = v
    end)
    makeSlider("Saturation", -1, 1, 0, function(v)
        colorEffect.Saturation = v
    end)
    makeSlider("Brightness", -1, 1, 0, function(v)
        colorEffect.Brightness = v
    end)

    makeButton("Restore original lighting", restoreLighting)
    addText("Excluded from this merge: player ESP/markers, aim and trigger systems, kill automation, wallbang, bypasses, speed/fly/noclip exploits, and remote script loaders.", COLORS.muted, 70)
end

local function showPrisonLife()
    clearPage("Prison Life")
    addText("Verified source game: Prison Life", COLORS.text, 30)
    addText("The supplied script identifies its main window as “ludowig.cc | Prison Life”. No other game-specific script module was clearly identified in that source.", COLORS.muted, 58)

    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local teamName = LocalPlayer.Team and LocalPlayer.Team.Name or "No team"
    local equippedTool = character and character:FindFirstChildOfClass("Tool")
    local stateName = "Unavailable"
    if humanoid then
        local ok, state = pcall(function() return humanoid:GetState() end)
        if ok and state then stateName = state.Name end
    end
    addText("Your team: " .. teamName)
    addText("Health: " .. (humanoid and (math.floor(humanoid.Health) .. " / " .. math.floor(humanoid.MaxHealth)) or "Character unavailable"))
    addText("Equipped tool: " .. (equippedTool and equippedTool.Name or "None"))
    addText("Character state: " .. stateName)

    makeButton("Refresh Prison Life info", showPrisonLife)
    addText("Combat cheats, remote-event abuse, player targeting, wallbang, bypasses, and movement exploits were not ported. This tab contains local status information only.", COLORS.muted, 78)
end

local function showPlayerInfo()
    clearPage("Player & Server Info")
    addText("Player list (reopen this tab to refresh):", COLORS.muted, 36)
    local list = Players:GetPlayers()
    table.sort(list, function(a, b) return a.Name:lower() < b.Name:lower() end)
    for _, player in ipairs(list) do
        local teamName = player.Team and player.Team.Name or "No team"
        addText(player.Name .. "  |  Display: " .. player.DisplayName .. "  |  Team: " .. teamName, COLORS.text, 38)
    end
    addText("Information only; no tracking, targeting, or automated actions.", COLORS.muted, 40)
end

local function showDiagnostics()
    clearPage("Diagnostics")
    addText("Client diagnostics", COLORS.muted, 34)
    addText("Place ID: " .. tostring(game.PlaceId))
    addText("Job ID: " .. tostring(game.JobId))
    addText("Players: " .. tostring(#Players:GetPlayers()))
    addText("Client: " .. (RunService:IsClient() and "Client" or "Server"))
    addText("UI runtime: standard Roblox GUI APIs")
    addText("Remote source loading: disabled")
end

local gamePages = {
    "Operation One",
    "Murder Mystery 2",
    "Prison Life",
    "SCP Retro Breach",
    "Ghoul RE",
    "Other Games",
}

local gameDescriptions = {
    ["Operation One"] = "Operation One game section. This tab is restored from the original MinimaHub navigation.",
    ["Murder Mystery 2"] = "Murder Mystery 2 game section. This tab is restored from the original MinimaHub navigation.",
    ["SCP Retro Breach"] = "SCP Retro Breach game section. This tab is restored from the original MinimaHub navigation.",
    ["Ghoul RE"] = "Ghoul RE game section. This tab is restored from the original MinimaHub navigation.",
    ["Other Games"] = "Additional game-specific sections can be added here when their source modules are identified.",
}

local function showGamePage(name)
    clearPage(name)
    addText(gameDescriptions[name] or (name .. " game section."), COLORS.muted, 58)
    addText("Current experience: " .. tostring(game.Name), COLORS.text, 34)
    addText("Current Place ID: " .. tostring(game.PlaceId), COLORS.text, 34)
    addText("This tab is a navigation section. Its game-specific feature module has not yet been connected.", COLORS.muted, 58)
    makeButton("Refresh game information", function() showGamePage(name) end)
end

local pages = {"Home"}
for _, name in ipairs(gamePages) do
    table.insert(pages, name)
end
table.insert(pages, "Client Visuals")
table.insert(pages, "Player Info")
table.insert(pages, "Diagnostics")

local function openTab(name)
    if name == "Home" then
        showHome()
    elseif name == "Prison Life" then
        showPrisonLife()
    elseif name == "Client Visuals" then
        showVisuals()
    elseif name == "Player Info" then
        showPlayerInfo()
    elseif name == "Diagnostics" then
        showDiagnostics()
    else
        showGamePage(name)
    end
end

for index, name in ipairs(pages) do
    local button = Instance.new("TextButton")
    button.LayoutOrder = index
    button.Size = UDim2.new(1, 0, 0, 36)
    button.BackgroundColor3 = COLORS.panel2
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamMedium
    button.Text = name
    button.TextColor3 = COLORS.text
    button.TextSize = 12
    button.Parent = sidebar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
    button.MouseButton1Click:Connect(function() openTab(name) end)
end

-- Window dragging.
do
    local dragging, dragStart, startPos
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local function cleanup()
    restoreLighting()
    if colorEffect and colorEffect.Parent then colorEffect:Destroy() end
    if gui and gui.Parent then gui:Destroy() end
end

close.MouseButton1Click:Connect(cleanup)
showHome()
print("[MinimaHub] Safe merged UI loaded.")
