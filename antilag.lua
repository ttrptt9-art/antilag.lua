-- Antilag by Ravi (hanya tampilan di perangkat sendiri)
-- Grafis kembali normal setelah keluar lalu masuk lagi.

local KUNCI = 1376426331

local function acak(t)
	local n = 5381
	for i = 1, #t do
		n = (n * 33 + string.byte(t, i)) % 4294967296
	end
	return n
end

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

local parent = (gethui and gethui()) or player:WaitForChild("PlayerGui")
local lama = parent:FindFirstChild("AntilagRavi")
if lama then lama:Destroy() end

local function buat(kelas, props, induk)
	local o = Instance.new(kelas)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = induk
	return o
end

local function sudut(o, r)
	buat("UICorner", {CornerRadius = UDim.new(0, r or 8)}, o)
end

local gui = buat("ScreenGui", {Name = "AntilagRavi", ResetOnSpawn = false}, parent)

local panel = buat("Frame", {
	Size = UDim2.fromOffset(280, 210), Position = UDim2.new(0.5, -140, 0.5, -105),
	BackgroundColor3 = Color3.fromRGB(16, 26, 46), ClipsDescendants = true,
	Active = true, Draggable = true,
}, gui)
sudut(panel, 14)
buat("UIStroke", {Color = Color3.fromRGB(58, 86, 130), Thickness = 2}, panel)

-- Salju turun
local function salju()
	local s = math.random(3, 7)
	local x = math.random()
	local f = buat("Frame", {
		Size = UDim2.fromOffset(s, s), Position = UDim2.new(x, 0, 0, -10),
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
	}, panel)
	sudut(f, 10)
	local t = TweenService:Create(f, TweenInfo.new(math.random(30, 60) / 10, Enum.EasingStyle.Linear),
		{Position = UDim2.new(x + math.random(-10, 10) / 100, 0, 1, 10)})
	t.Completed:Connect(function() f:Destroy() end)
	t:Play()
end

task.spawn(function()
	while gui.Parent do
		if panel.Visible then salju() end
		task.wait(0.15)
	end
end)

local function teks(kelas, isi, y, tinggi)
	local o = buat(kelas, {
		Size = UDim2.new(1, -30, 0, tinggi), Position = UDim2.fromOffset(15, y),
		Text = isi, Font = Enum.Font.GothamBold, TextSize = 14,
		TextColor3 = Color3.new(1, 1, 1), BackgroundColor3 = Color3.fromRGB(34, 56, 92),
		ZIndex = 2,
	}, panel)
	sudut(o)
	return o
end

teks("TextLabel", "❄ ANTILAG BY RAVI ❄", 10, 34)

local kotak = teks("TextBox", "", 62, 38)
kotak.PlaceholderText = "Masukkan password"
kotak.ClearTextOnFocus = false
local masuk = teks("TextButton", "MASUK", 110, 38)
local status = teks("TextLabel", "Dibuat oleh Ravi", 165, 30)
status.BackgroundTransparency = 1

-- Antilag
local aktif = false

local function ringankan(o)
	pcall(function()
		if player.Character and o:IsDescendantOf(player.Character) then return end
		if o:IsA("Accessory") or o:IsA("Shirt") or o:IsA("Pants") or o:IsA("ShirtGraphic") then
			o:Destroy() -- aksesori dan baju pemain lain
		elseif o:IsA("Highlight") then
			o.Enabled = false
		elseif o:IsA("BasePart") then
			-- sembunyikan hiasan kecil yang bisa ditembus
			if not o.CanCollide and o.Size.Magnitude < 3 and o.Name ~= "Handle"
				and not o.Parent:FindFirstChildOfClass("Humanoid")
				and not o:FindFirstChildOfClass("ProximityPrompt")
				and not o:FindFirstChildOfClass("ClickDetector")
				and not o:FindFirstChildOfClass("TouchTransmitter") then
				o.Transparency = 1
			end
			o.CastShadow = false
			o.Reflectance = 0
			o.Material = Enum.Material.SmoothPlastic
			if o:IsA("MeshPart") then o.TextureID = "" end
		elseif o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") or o:IsA("Smoke")
			or o:IsA("Fire") or o:IsA("Sparkles") or o:IsA("PostEffect") then
			o.Enabled = false
		elseif o:IsA("Decal") or o:IsA("Texture") then
			o.Transparency = 1
		elseif o:IsA("SurfaceAppearance") or o:IsA("Clouds") then
			o:Destroy()
		elseif o:IsA("SpecialMesh") then
			o.TextureId = ""
		elseif o:IsA("PointLight") or o:IsA("SpotLight") or o:IsA("SurfaceLight") then
			o.Enabled = false
		elseif o:IsA("Explosion") then
			o.Visible = false
		elseif o:IsA("SurfaceGui") or o:IsA("BillboardGui") then
			o.Enabled = false -- papan tulisan dan nama di map
		elseif o:IsA("Animator") then
			-- hentikan animasi NPC (bukan pemain)
			local model = o:FindFirstAncestorOfClass("Model")
			if model and not Players:GetPlayerFromCharacter(model) then
				for _, t in ipairs(o:GetPlayingAnimationTracks()) do t:Stop(0) end
			end
		elseif o:IsA("Sky") then
			o:Destroy()
		elseif o:IsA("Atmosphere") then
			o.Density = 0
		end
	end)
end

local function antilag()
	pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
	pcall(function()
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 1e9
		Lighting.EnvironmentDiffuseScale = 0
		Lighting.EnvironmentSpecularScale = 0
	end)
	pcall(function()
		local t = workspace.Terrain
		t.WaterWaveSize, t.WaterWaveSpeed, t.WaterReflectance = 0, 0, 0
	end)
	pcall(function() sethiddenproperty(workspace.Terrain, "Decoration", false) end)
	pcall(function() setfpscap(999) end)
	workspace.DescendantAdded:Connect(ringankan)
	Lighting.DescendantAdded:Connect(ringankan)
	for _, induk in ipairs({Lighting, workspace}) do
		for i, o in ipairs(induk:GetDescendants()) do
			ringankan(o)
			if i % 500 == 0 then task.wait() end
		end
	end
end

local terbuka = false
masuk.Activated:Connect(function()
	if not terbuka then
		if acak(kotak.Text) ~= KUNCI then
			status.Text = "Password salah!"
			return
		end
		terbuka = true
		kotak.Visible = false
		masuk.Text = "AKTIFKAN ANTILAG"
		status.Text = "Selamat datang!"
	elseif not aktif then
		aktif = true
		masuk.Text = "MEMPROSES..."
		antilag()
		masuk.Text = "ANTILAG AKTIF ✔"
		local frame, waktu = 0, os.clock()
		RunService.RenderStepped:Connect(function()
			frame += 1
			if os.clock() - waktu >= 1 then
				status.Text = "FPS: " .. frame .. " | by Ravi"
				frame, waktu = 0, os.clock()
			end
		end)
	end
end)

-- Tombol buka/tutup menu
local tombol = buat("TextButton", {
	Size = UDim2.fromOffset(42, 42), Position = UDim2.new(0, 10, 0.35, 0),
	Text = "❄", TextSize = 24, TextColor3 = Color3.new(1, 1, 1),
	BackgroundColor3 = Color3.fromRGB(34, 56, 92),
}, gui)
sudut(tombol, 21)
local UIS = game:GetService("UserInputService")
local tekan, awal, posisiAwal, digeser

tombol.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
		tekan, awal, posisiAwal, digeser = i, i.Position, tombol.Position, false
	end
end)

UIS.InputChanged:Connect(function(i)
	if not tekan then return end
	if i == tekan or (tekan.UserInputType == Enum.UserInputType.MouseButton1
		and i.UserInputType == Enum.UserInputType.MouseMovement) then
		local d = i.Position - awal
		if d.Magnitude > 8 then digeser = true end
		if digeser then
			tombol.Position = UDim2.new(posisiAwal.X.Scale, posisiAwal.X.Offset + d.X,
				posisiAwal.Y.Scale, posisiAwal.Y.Offset + d.Y)
		end
	end
end)

UIS.InputEnded:Connect(function(i)
	if i == tekan then
		tekan = nil
		if not digeser then panel.Visible = not panel.Visible end
	end
end)
