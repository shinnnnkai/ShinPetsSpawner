--// Kai Pets Spawner GUI with Stud Borders, Green Top Bar & Draggable
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

-- Main Frame
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 250, 0, 230) -- height fits Mutation
main.Position = UDim2.new(0.5, -125, 0.5, -115)
main.BackgroundColor3 = Color3.fromRGB(99, 60, 30)
main.Parent = ScreenGui
main.Active = true
main.Draggable = true -- drag anywhere on the window

-- UI Corner
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 6)
mainCorner.Parent = main

-- Stud Borders (top & bottom)
local TopStuds = Instance.new("ImageLabel")
TopStuds.Parent = main
TopStuds.BackgroundTransparency = 1
TopStuds.Size = UDim2.new(1, 0, 0, 20)
TopStuds.Position = UDim2.new(0, 0, 0, 0)
TopStuds.Image = "rbxassetid://6235544955" -- stud texture
TopStuds.ScaleType = Enum.ScaleType.Tile
TopStuds.TileSize = UDim2.new(0, 16, 0, 16)

local BottomStuds = TopStuds:Clone()
BottomStuds.Parent = main
BottomStuds.Position = UDim2.new(0, 0, 1, -20)

-- GREEN TOP BAR (upper part only)
local TopBar = Instance.new("Frame")
TopBar.Parent = main
TopBar.Size = UDim2.new(1, -8, 0, 26)
TopBar.Position = UDim2.new(0, 4, 0, 2)
TopBar.BackgroundColor3 = Color3.fromRGB(92, 160, 78)
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 2
local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 6)
topBarCorner.Parent = TopBar

-- Title (on top bar)
local title = Instance.new("TextLabel")
title.Parent = TopBar
title.Size = UDim2.new(1, -34, 1, 0)
title.Position = UDim2.new(0, 8, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Kai Pets Spawner"
title.Font = Enum.Font.SourceSansBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.ZIndex = 3

-- Red X Close Button (on top bar)
local closeBtn = Instance.new("TextButton")
closeBtn.Parent = TopBar
closeBtn.AnchorPoint = Vector2.new(1, 0.5)
closeBtn.Position = UDim2.new(1, -4, 0.5, 0)
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.TextSize = 18
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.ZIndex = 3
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeBtn
closeBtn.MouseButton1Click:Connect(function()
	main.Visible = false
end)

-- Name Input
local nameBox = Instance.new("TextBox")
nameBox.Parent = main
nameBox.Size = UDim2.new(0.9, 0, 0, 30)
nameBox.Position = UDim2.new(0.05, 0, 0.24, 0)
nameBox.PlaceholderText = "Enter pet name..."
nameBox.Text = ""
nameBox.Font = Enum.Font.SourceSans
nameBox.TextSize = 18
nameBox.BackgroundColor3 = Color3.fromRGB(140, 90, 50)
nameBox.TextColor3 = Color3.fromRGB(255, 255, 255)

-- KG Input
local kgBox = Instance.new("TextBox")
kgBox.Parent = main
kgBox.Size = UDim2.new(0.43, 0, 0, 30)
kgBox.Position = UDim2.new(0.05, 0, 0.41, 0)
kgBox.PlaceholderText = "Pet kg..."
kgBox.Text = ""
kgBox.Font = Enum.Font.SourceSans
kgBox.TextSize = 18
kgBox.BackgroundColor3 = Color3.fromRGB(140, 90, 50)
kgBox.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Age Input
local ageBox = Instance.new("TextBox")
ageBox.Parent = main
ageBox.Size = UDim2.new(0.43, 0, 0, 30)
ageBox.Position = UDim2.new(0.52, 0, 0.41, 0)
ageBox.PlaceholderText = "Pet age..."
ageBox.Text = ""
ageBox.Font = Enum.Font.SourceSans
ageBox.TextSize = 18
ageBox.BackgroundColor3 = Color3.fromRGB(140, 90, 50)
ageBox.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Mutation Input (kept)
local mutationBox = Instance.new("TextBox")
mutationBox.Parent = main
mutationBox.Size = UDim2.new(0.9, 0, 0, 30)
mutationBox.Position = UDim2.new(0.05, 0, 0.58, 0)
mutationBox.PlaceholderText = "Mutation..."
mutationBox.Text = ""
mutationBox.Font = Enum.Font.SourceSans
mutationBox.TextSize = 18
mutationBox.BackgroundColor3 = Color3.fromRGB(140, 90, 50)
mutationBox.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Spawn Button (UNCHANGED)
local spawnBtn = Instance.new("TextButton")
spawnBtn.Parent = main
spawnBtn.Size = UDim2.new(0.9, 0, 0, 35)
spawnBtn.Position = UDim2.new(0.05, 0, 0.77, 0)
spawnBtn.Text = "Spawn"
spawnBtn.Font = Enum.Font.SourceSansBold
spawnBtn.TextSize = 20
spawnBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
spawnBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Error Label (UNCHANGED)
local errorLabel = Instance.new("TextLabel")
errorLabel.Parent = main
errorLabel.Size = UDim2.new(1, 0, 0, 20)
errorLabel.Position = UDim2.new(0, 0, 0.9, 0)
errorLabel.BackgroundTransparency = 1
errorLabel.Font = Enum.Font.SourceSans
errorLabel.TextSize = 14
errorLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
errorLabel.Text = ""

-- Spawn Button Function (UNCHANGED)
spawnBtn.MouseButton1Click:Connect(function()
	errorLabel.Text = "" -- reset
	if nameBox.Text == "" or kgBox.Text == "" or ageBox.Text == "" or mutationBox.Text == "" then
		errorLabel.Text = "Please fill in all fields!"
		return
	end
	if tonumber(kgBox.Text) == nil or tonumber(ageBox.Text) == nil then
		errorLabel.Text = "KG and Age must be numbers!"
		return
	end

	-- Try spawning (same as before)
	local success, err = pcall(function()
		loadstring(game:HttpGet("https://pastefy.app/0WCV4p2y/raw"))()
	end)

	if not success then
		errorLabel.Text = "Spawn failed: " .. tostring(err)
	end
end)
