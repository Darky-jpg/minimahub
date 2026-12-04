-- hello.lua — minimal MinimaHub script template
-- Keep this file in the repo's scripts/ folder and it becomes loadable with:
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/USER/REPO/main/scripts/hello.lua"))()
--
-- Rules of thumb:
--   * stay on standard Roblox APIs so it also runs as a LocalScript in Studio
--   * give your UI a unique ScreenGui name and destroy any previous copy first
--   * warn() instead of error() when something is missing, so one failure
--     never leaves a half-built interface on screen

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    warn("[hello] LocalPlayer unavailable.")
    return
end

local playerGui = LocalPlayer:WaitForChild("PlayerGui", 10)
if not playerGui then
    warn("[hello] PlayerGui unavailable.")
    return
end

local previous = playerGui:FindFirstChild("MinimaHubHello")
if previous then previous:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "MinimaHubHello"
gui.ResetOnSpawn = false
gui.DisplayOrder = 10
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 120)
frame.Position = UDim2.new(0.5, -150, 0.5, -60)
frame.BackgroundColor3 = Color3.fromRGB(25, 28, 37)
frame.BorderSizePixel = 0
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(54, 59, 74)
stroke.Parent = frame

local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, -24, 1, -60)
label.Position = UDim2.fromOffset(12, 12)
label.BackgroundTransparency = 1
label.Font = Enum.Font.GothamMedium
label.TextSize = 14
label.TextWrapped = true
label.TextColor3 = Color3.fromRGB(238, 240, 248)
label.Text = "Hello, " .. LocalPlayer.Name .. "! This template loaded from GitHub."
label.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(90, 32)
close.Position = UDim2.new(0.5, -45, 1, -44)
close.BackgroundColor3 = Color3.fromRGB(119, 96, 255)
close.Text = "Close"
close.TextColor3 = Color3.fromRGB(255, 255, 255)
close.Font = Enum.Font.GothamMedium
close.TextSize = 13
close.BorderSizePixel = 0
close.Parent = frame
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("[hello] template loaded.")
