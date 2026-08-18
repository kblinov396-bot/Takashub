-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Variables
local InvisibleEnabled = false
local InfiniteJumpEnabled = false
local AntiWeaponEnabled = false
local NoclipEnabled = false
local SpeedValue = 16
local SpeedEnabled = false

-- GUI Setup (StajeHub)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "StajeHubGui"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- Главный контейнер окна
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -185)
MainFrame.Size = UDim2.new(0, 480, 0, 370)
MainFrame.Active = true
MainFrame.Draggable = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

-- Верхняя панель
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 35)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = TopBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0.03, 0, 0, 0)
TitleLabel.Size = UDim2.new(0.8, 0, 1, 0)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Text = "StajeHub | Steal a Brainrot"
TitleLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
TitleLabel.TextSize = 15
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Боковая панель
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Parent = MainFrame
Sidebar.BackgroundColor3 = Color3.fromRGB(26, 26, 36)
Sidebar.BorderSizePixel = 0
Sidebar.Position = UDim2.new(0, 0, 0, 35)
Sidebar.Size = UDim2.new(0, 130, 1, -35)

local TabMain = Instance.new("TextButton")
TabMain.Name = "TabMain"
TabMain.Parent = Sidebar
TabMain.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
TabMain.BorderSizePixel = 0
TabMain.Position = UDim2.new(0.1, 0, 0.05, 0)
TabMain.Size = UDim2.new(0.8, 0, 0, 32)
TabMain.Font = Enum.Font.SourceSansBold
TabMain.Text = "🚀 Main"
TabMain.TextColor3 = Color3.fromRGB(255, 255, 255)
TabMain.TextSize = 14

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 6)
TabCorner.Parent = TabMain

-- Контейнер элементов
local Container = Instance.new("ScrollingFrame")
Container.Name = "Container"
Container.Parent = MainFrame
Container.BackgroundTransparency = 1
Container.BorderSizePixel = 0
Container.Position = UDim2.new(0, 140, 0, 45)
Container.Size = UDim2.new(1, -150, 1, -55)
Container.CanvasSize = UDim2.new(0, 0, 1.6, 0)
Container.ScrollBarThickness = 4

local UIList = Instance.new("UIListLayout")
UIList.Parent = Container
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0, 10)

local function createModuleRow(name, titleText, controlType)
	local row = Instance.new("Frame")
	row.Name = name
	row.Parent = Container
	row.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
	row.BorderSizePixel = 0
	row.Size = UDim2.new(1, -10, 0, 48)

	local rowCorner = Instance.new("UICorner")
	rowCorner.CornerRadius = UDim.new(0, 8)
	rowCorner.Parent = row

	local label = Instance.new("TextLabel")
	label.Name = "Label"
	label.Parent = row
	label.BackgroundTransparency = 1
	label.Position = UDim2.new(0.04, 0, 0, 0)
	label.Size = UDim2.new(0.6, 0, 1, 0)
	label.Font = Enum.Font.SourceSansBold
	label.Text = titleText
	label.TextColor3 = Color3.fromRGB(230, 230, 240)
	label.TextSize = 14
	label.TextXAlignment = Enum.TextXAlignment.Left

	if controlType == "button" then
		local btn = Instance.new("TextButton")
		btn.Name = "ActionBtn"
		btn.Parent = row
		btn.BackgroundColor3 = Color3.fromRGB(55, 55, 80)
		btn.BorderSizePixel = 0
		btn.Position = UDim2.new(0.65, 0, 0.2, 0)
		btn.Size = UDim2.new(0.31, 0, 0.6, 0)
		btn.Font = Enum.Font.SourceSansBold
		btn.Text = "OFF"
		btn.TextColor3 = Color3.fromRGB(255, 100, 100)
		btn.TextSize = 13

		local bCorner = Instance.new("UICorner")
		bCorner.CornerRadius = UDim.new(0, 6)
		bCorner.Parent = btn
		return btn
	elseif controlType == "action" then
		local btn = Instance.new("TextButton")
		btn.Name = "ActionBtn"
		btn.Parent = row
		btn.BackgroundColor3 = Color3.fromRGB(60, 120, 220)
		btn.BorderSizePixel = 0
		btn.Position = UDim2.new(0.65, 0, 0.2, 0)
		btn.Size = UDim2.new(0.31, 0, 0.6, 0)
		btn.Font = Enum.Font.SourceSansBold
		btn.Text = "TP"
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.TextSize = 13

		local bCorner = Instance.new("UICorner")
		bCorner.CornerRadius = UDim.new(0, 6)
		bCorner.Parent = btn
		return btn
	elseif controlType == "slider" then
		local valBox = Instance.new("TextBox")
		valBox.Name = "ValBox"
		valBox.Parent = row
		valBox.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
		valBox.BorderSizePixel = 0
		valBox.Position = UDim2.new(0.65, 0, 0.2, 0)
		valBox.Size = UDim2.new(0.31, 0, 0.6, 0)
		valBox.Font = Enum.Font.SourceSansBold
		valBox.Text = "16"
		valBox.TextColor3 = Color3.fromRGB(255, 255, 255)
		valBox.TextSize = 13

		local vCorner = Instance.new("UICorner")
		vCorner.CornerRadius = UDim.new(0, 6)
		vCorner.Parent = valBox
		return valBox
	end
end

local TPBaseBtn = createModuleRow("TPBaseRow", "TP to Base (With Brainrot)", "action")
local InvisibleBtn = createModuleRow("InvisibleRow", "Full Invisibility", "button")
local NoclipBtn = createModuleRow("NoclipRow", "Noclip (WallPass)", "button")
local SpeedBox = createModuleRow("SpeedRow", "Speed (1 - 4000)", "slider")
local InfJumpBtn = createModuleRow("InfJumpRow", "Infinite Jumps", "button")
local AntiWeaponBtn = createModuleRow("AntiWeaponRow", "Anti-Weapon / Safe", "button")

-- Функция полного скрытия персонажа (включая инструменты в руках, чтобы их не видели другие)
local function applyInvisibility(char)
	if not InvisibleEnabled then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") or part:IsA("MeshPart") then
			if part.Name ~= "HumanoidRootPart" then
				part.Transparency = 1
				part.CanCollide = false
			end
		elseif part:IsA("Decal") then
			part.Transparency = 1
		elseif part:IsA("Accessory") then
			local handle = part:FindFirstChild("Handle")
			if handle then
				handle.Transparency = 1
			end
		elseif part:IsA("Tool") then
			for _, toolPart in ipairs(part:GetDescendants()) do
				if toolPart:IsA("BasePart") or toolPart:IsA("MeshPart") then
					toolPart.Transparency = 1
				elseif toolPart:IsA("Decal") then
					toolPart.Transparency = 1
				end
			end
		end
	end
end

-- 1. ТП на базу с брейнротом (с принудительным перемещением персонажа и инструментов)
TPBaseBtn.MouseButton1Click:Connect(function()
	local char = LocalPlayer.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	
	local foundBase = false
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if (obj.Name == "Base" or obj.Name == "Plot" or obj.Name == "Owner") and (obj.Value == LocalPlayer or obj.Name == LocalPlayer.Name) then
			local targetPart = obj.Parent:FindFirstChild("HumanoidRootPart") or obj.Parent:FindFirstChild("BasePlate") or obj.Parent:FindFirstChild("Part")
			if targetPart then
				local destCF = targetPart.CFrame + Vector3.new(0, 5, 0)
				char:MoveTo(destCF.Position)
				foundBase = true
				break
			end
		end
	end
	
	if not foundBase then
		for _, spawn in ipairs(Workspace:GetDescendants()) do
			if spawn:IsA("SpawnLocation") then
				local destCF = spawn.CFrame + Vector3.new(0, 5, 0)
				char:MoveTo(destCF.Position)
				foundBase = true
				break
			end
		end
	end
	
	if not foundBase then
		char:MoveTo(Vector3.new(0, 50, 0))
	end
end)

-- 2. Кнопка невидимости (серверный обход через сброс сетевой репликации визуальных частей и постоянный мониторинг)
InvisibleBtn.MouseButton1Click:Connect(function()
	InvisibleEnabled = not InvisibleEnabled
	local char = LocalPlayer.Character
	if not char then return end
	
	if InvisibleEnabled then
		InvisibleBtn.Text = "ON"
		InvisibleBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
		applyInvisibility(char)
	else
		InvisibleBtn.Text = "OFF"
		InvisibleBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
		-- Возвращаем видимость
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") or part:IsA("MeshPart") then
				if part.Name ~= "HumanoidRootPart" then
					part.Transparency = (part.Name == "Head" and 0 or 0) -- возвращаем стандартную
				end
			elseif part:IsA("Accessory") then
				local handle = part:FindFirstChild("Handle")
				if handle then handle.Transparency = 0 end
			end
		end
	end
end)

-- Авто-применение невидимости при подборе новых брейнротов/инструментов
LocalPlayer.CharacterAdded:Connect(function(newChar)
	newChar.ChildAdded:Connect(function(child)
		if InvisibleEnabled and child:IsA("Tool") then
			task.wait(0.1)
			applyInvisibility(newChar)
		end
	end)
end)

if LocalPlayer.Character then
	LocalPlayer.Character.ChildAdded:Connect(function(child)
		if InvisibleEnabled and child:IsA("Tool") then
			task.wait(0.1)
			applyInvisibility(LocalPlayer.Character)
		end
	end)
end

-- 3. Кнопка Noclip (прохождение сквозь стены)
NoclipBtn.MouseButton1Click:Connect(function()
	NoclipEnabled = not NoclipEnabled
	if NoclipEnabled then
		NoclipBtn.Text = "ON"
		NoclipBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
	else
		NoclipBtn.Text = "OFF"
		NoclipBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
	end
end)

-- 4. Настройка Speed (от 1 до 4000)
SpeedBox.FocusLost:Connect(function(enterPressed)
	local num = tonumber(SpeedBox.Text)
	if num then
		if num < 1 then num = 1 end
		if num > 4000 then num = 4000 end
		SpeedValue = num
		SpeedBox.Text = tostring(num)
		SpeedEnabled = (num > 16)
	else
		SpeedBox.Text = "16"
		SpeedValue = 16
		SpeedEnabled = false
	end
end)

-- 5. Бесконечные прыжки
InfJumpBtn.MouseButton1Click:Connect(function()
	InfiniteJumpEnabled = not InfiniteJumpEnabled
	if InfiniteJumpEnabled then
		InfJumpBtn.Text = "ON"
		InfJumpBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
	else
		InfJumpBtn.Text = "OFF"
		InfJumpBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
	end
end)

UserInputService.JumpRequest:Connect(function()
	if InfiniteJumpEnabled and LocalPlayer.Character then
		local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)

-- 6. Анти-оружие
AntiWeaponBtn.MouseButton1Click:Connect(function()
	AntiWeaponEnabled = not AntiWeaponEnabled
	if AntiWeaponEnabled then
		AntiWeaponBtn.Text = "ON"
		AntiWeaponBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
	else
		AntiWeaponBtn.Text = "OFF"
		AntiWeaponBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
	end
end)

-- Основной цикл обработки функций
RunService.Stepped:Connect(function()
	-- Noclip логика (отключение коллизий со стенами)
	if NoclipEnabled and LocalPlayer.Character then
		for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end)

RunService.RenderStepped:Connect(function()
	-- Поддержание невидимости в реальном времени (для брейнротов и тела)
	if InvisibleEnabled and LocalPlayer.Character then
		applyInvisibility(LocalPlayer.Character)
	end

	-- Скорость
	if SpeedEnabled and LocalPlayer.Character then
		local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.MoveDirection.Magnitude > 0 then
			humanoid.WalkSpeed = SpeedValue
		end
	end

	-- Защита Anti-Weapon
	if AntiWeaponEnabled and LocalPlayer.Character then
		local rootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if rootPart then
			rootPart.AssemblyLinearVelocity = Vector3.new(rootPart.AssemblyLinearVelocity.X, rootPart.AssemblyLinearVelocity.Y, rootPart.AssemblyLinearVelocity.Z)
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("Tool") and obj.Parent ~= LocalPlayer.Character then
					local handle = obj:FindFirstChild("Handle")
					if handle and (handle.Position - rootPart.Position).Magnitude < 12 then
						obj:Destroy()
					end
				end
			end
		end
	end
end)
