
--========================================
--       RAVI ANTILAG ULTIMATE V2
--             CREATOR: RAVI
--========================================

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- PASSWORD ENCODED
local PASSWORD = string.char(
 114,97,118,105,103,97,110,116,101,110,103
)

local gui = Instance.new("ScreenGui")
gui.Name = "RAVI_ANTILAG"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- LOGIN PANEL
local login = Instance.new("Frame")
login.Size = UDim2.fromOffset(280,180)
login.Position = UDim2.new(.5,-140,.5,-90)
login.BackgroundColor3 = Color3.fromRGB(5,15,38)
login.Parent = gui

Instance.new("UICorner",login).CornerRadius =
 UDim.new(0,14)

local border = Instance.new("UIStroke",login)
border.Color = Color3.fromRGB(0,140,255)
border.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,45)
title.BackgroundTransparency = 1
title.Text = "RAVI ANTILAG"
title.TextColor3 = Color3.fromRGB(70,170,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.Parent = login

local pass = Instance.new("TextBox")
pass.Size = UDim2.new(1,-30,0,40)
pass.Position = UDim2.fromOffset(15,55)
pass.PlaceholderText = "Enter Password"
pass.Text = ""
pass.ClearTextOnFocus = false
pass.TextColor3 = Color3.new(1,1,1)
pass.BackgroundColor3 = Color3.fromRGB(12,35,65)
pass.Parent = login

local enter = Instance.new("TextButton")
enter.Size = UDim2.new(1,-30,0,35)
enter.Position = UDim2.fromOffset(15,110)
enter.Text = "LOGIN"
enter.TextColor3 = Color3.new(1,1,1)
enter.BackgroundColor3 = Color3.fromRGB(0,100,200)
enter.Parent = login

local message = Instance.new("TextLabel")
message.Size = UDim2.new(1,0,0,25)
message.Position = UDim2.fromOffset(0,145)
message.BackgroundTransparency = 1
message.TextColor3 = Color3.fromRGB(100,200,255)
message.Text = "CREATOR: RAVI"
message.Parent = login

-- MAIN UI
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280,320)
frame.Position = UDim2.new(.5,-140,.5,-160)
frame.BackgroundColor3 = Color3.fromRGB(5,15,38)
frame.Visible = false
frame.Parent = gui

Instance.new("UICorner",frame).CornerRadius =
 UDim.new(0,14)

local stroke = Instance.new("UIStroke",frame)
stroke.Color = Color3.fromRGB(0,140,255)
stroke.Thickness = 2

local heading = Instance.new("TextLabel")
heading.Size = UDim2.new(1,-50,0,40)
heading.Position = UDim2.fromOffset(10,5)
heading.BackgroundTransparency = 1
heading.Text = "RAVI ANTILAG ULTIMATE"
heading.TextColor3 = Color3.fromRGB(80,180,255)
heading.TextSize = 15
heading.Font = Enum.Font.GothamBold
heading.Parent = frame

-- BUTTON CREATOR
local function makeButton(name,y)
 local b = Instance.new("TextButton")
 b.Size = UDim2.new(1,-30,0,38)
 b.Position = UDim2.fromOffset(15,y)
 b.BackgroundColor3 = Color3.fromRGB(10,55,110)
 b.TextColor3 = Color3.new(1,1,1)
 b.Text = name
 b.TextSize = 14
 b.Font = Enum.Font.GothamBold
 b.Parent = frame
 Instance.new("UICorner",b).CornerRadius =
  UDim.new(0,8)
 return b
end

local fps = makeButton("BOOST FPS",65)
local effects = makeButton("REDUCE EFFECTS",110)
local shadows = makeButton("REDUCE SHADOWS",155)
local restore = makeButton("RESTORE GRAPHICS",200)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1,-20,0,35)
status.Position = UDim2.fromOffset(10,255)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(100,200,255)
status.Text = "CREATOR: RAVI"
status.Parent = frame

-- HIDE / SHOW
local hide = Instance.new("TextButton")
hide.Size = UDim2.fromOffset(35,30)
hide.Position = UDim2.new(1,-40,0,8)
hide.Text = "—"
hide.Parent = frame

local show = Instance.new("TextButton")
show.Size = UDim2.fromOffset(65,35)
show.Position = UDim2.new(1,-75,0,100)
show.Text = "SHOW"
show.Visible = false
show.Parent = gui

hide.MouseButton1Click:Connect(function()
 frame.Visible = false
 show.Visible = true
end)

show.MouseButton1Click:Connect(function()
 frame.Visible = true
 show.Visible = false
end)

-- LOGIN CHECK
enter.MouseButton1Click:Connect(function()
 if pass.Text == PASSWORD then
  login.Visible = false
  frame.Visible = true
  message.Text = "LOGIN SUCCESS!"
 else
  message.Text = "PASSWORD SALAH!"
  pass.Text = ""
 end
end)

-- FPS OPTIMIZATION
fps.MouseButton1Click:Connect(function()
 settings().Rendering.QualityLevel =
  Enum.QualityLevel.Level01
 status.Text = "FPS BOOST ACTIVATED"
end)

-- EFFECT OPTIMIZATION
effects.MouseButton1Click:Connect(function()
 for _,v in ipairs(workspace:GetDescendants()) do
  if v:IsA("ParticleEmitter")
   or v:IsA("Trail")
   or v:IsA("Beam") then
   v.Enabled = false
  end
 end
 status.Text = "EFFECTS REDUCED"
end)

-- SHADOW OPTIMIZATION
shadows.MouseButton1Click:Connect(function()
 Lighting.GlobalShadows = false
 status.Text = "SHADOWS REDUCED"
end)

-- RESTORE
restore.MouseButton1Click:Connect(function()
 Lighting.GlobalShadows = true
 status.Text = "SHADOWS RESTORED"
end)

-- SNOW EFFECT
local snow = {}

for i = 1,45 do
 local flake = Instance.new("TextLabel")
 flake.Size = UDim2.fromOffset(12,12)
 flake.BackgroundTransparency = 1
 flake.Text = "❄"
 flake.TextColor3 = Color3.fromRGB(150,210,255)
 flake.TextSize = 12
 flake.Position = UDim2.new(
  math.random(),0,math.random(),0
 )
 flake.Parent = frame
 table.insert(snow,flake)
end

local connection
connection = RunService.RenderStepped:Connect(function(dt)
 if not gui.Parent then
  connection:Disconnect()
  return
 end

 for _,flake in ipairs(snow) do
  local p = flake.Position
  local y = p.Y.Scale + dt * .12

  if y > 1 then
   y = 0
  end

  flake.Position = UDim2.new(
   p.X.Scale,0,y,0
  )
 end
end)

print("RAVI ANTILAG ULTIMATE LOADED")
