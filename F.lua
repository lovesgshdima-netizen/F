--[[
    Copi Avatar - ТЕСТОВАЯ ВЕРСИЯ
    Проверка каждой функции
--]]

local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")

print("✅ Скрипт запущен!")

-- ПЕРЕМЕННЫЕ
local flyActive = false
local infJumpActive = false
local noclipActive = false

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CopiGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player.PlayerGui

-- МЕНЮ
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 250, 0, 350)
mainFrame.Position = UDim2.new(0.5, -125, 0.5, -175)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 16)
frameCorner.Parent = mainFrame

-- ЗАГОЛОВОК
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 55)
title.BackgroundTransparency = 0.2
title.Text = "🎭 Copi Avatar"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 16)
titleCorner.Parent = title

-- ЗАКРЫТЬ
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 40, 0, 40)
closeBtn.Position = UDim2.new(1, -45, 0, 3)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = title
closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

-- ====== КНОПКИ ======
function createBtn(text, y, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 42)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.BackgroundColor3 = color or Color3.fromRGB(40, 40, 65)
    btn.BackgroundTransparency = 0.3
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.Parent = mainFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btn
    
    return btn
end

-- КНОПКИ
local flyBtn = createBtn("✈️ Полет", 55, Color3.fromRGB(200, 100, 30))
local jumpBtn = createBtn("🦘 Бесконечный прыжок", 107, Color3.fromRGB(30, 180, 80))
local noclipBtn = createBtn("🔓 Noclip", 159, Color3.fromRGB(30, 80, 180))
local copyBtn = createBtn("📋 Копировать скин", 211, Color3.fromRGB(150, 30, 150))
local resetBtn = createBtn("🔄 Свой скин", 263, Color3.fromRGB(200, 50, 50))

-- ====== КНОПКИ ДЛЯ ПОЛЕТА (ЭКРАН) ======
local flyForward = Instance.new("TextButton")
flyForward.Size = UDim2.new(0, 55, 0, 55)
flyForward.Position = UDim2.new(0.15, 0, 0.5, 0)
flyForward.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
flyForward.BackgroundTransparency = 0.2
flyForward.Text = "⬆"
flyForward.TextColor3 = Color3.fromRGB(255, 255, 255)
flyForward.TextScaled = true
flyForward.Font = Enum.Font.GothamBold
flyForward.Visible = false
flyForward.Parent = screenGui

local flyCorner = Instance.new("UICorner")
flyCorner.CornerRadius = UDim.new(1, 0)
flyCorner.Parent = flyForward

local flyBack = Instance.new("TextButton")
flyBack.Size = UDim2.new(0, 55, 0, 55)
flyBack.Position = UDim2.new(0.15, 0, 0.78, 0)
flyBack.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
flyBack.BackgroundTransparency = 0.2
flyBack.Text = "⬇"
flyBack.TextColor3 = Color3.fromRGB(255, 255, 255)
flyBack.TextScaled = true
flyBack.Font = Enum.Font.GothamBold
flyBack.Visible = false
flyBack.Parent = screenGui

local flyCorner2 = Instance.new("UICorner")
flyCorner2.CornerRadius = UDim.new(1, 0)
flyCorner2.Parent = flyBack

local flyLeft = Instance.new("TextButton")
flyLeft.Size = UDim2.new(0, 55, 0, 55)
flyLeft.Position = UDim2.new(0.02, 0, 0.64, 0)
flyLeft.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
flyLeft.BackgroundTransparency = 0.2
flyLeft.Text = "⬅"
flyLeft.TextColor3 = Color3.fromRGB(255, 255, 255)
flyLeft.TextScaled = true
flyLeft.Font = Enum.Font.GothamBold
flyLeft.Visible = false
flyLeft.Parent = screenGui

local flyCorner3 = Instance.new("UICorner")
flyCorner3.CornerRadius = UDim.new(1, 0)
flyCorner3.Parent = flyLeft

local flyRight = Instance.new("TextButton")
flyRight.Size = UDim2.new(0, 55, 0, 55)
flyRight.Position = UDim2.new(0.28, 0, 0.64, 0)
flyRight.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
flyRight.BackgroundTransparency = 0.2
flyRight.Text = "➡"
flyRight.TextColor3 = Color3.fromRGB(255, 255, 255)
flyRight.TextScaled = true
flyRight.Font = Enum.Font.GothamBold
flyRight.Visible = false
flyRight.Parent = screenGui

local flyCorner4 = Instance.new("UICorner")
flyCorner4.CornerRadius = UDim.new(1, 0)
flyCorner4.Parent = flyRight

local flyUp = Instance.new("TextButton")
flyUp.Size = UDim2.new(0, 60, 0, 60)
flyUp.Position = UDim2.new(0.8, 0, 0.5, 0)
flyUp.BackgroundColor3 = Color3.fromRGB(50, 200, 255)
flyUp.BackgroundTransparency = 0.2
flyUp.Text = "⬆"
flyUp.TextColor3 = Color3.fromRGB(255, 255, 255)
flyUp.TextScaled = true
flyUp.Font = Enum.Font.GothamBold
flyUp.Visible = false
flyUp.Parent = screenGui

local flyCorner5 = Instance.new("UICorner")
flyCorner5.CornerRadius = UDim.new(1, 0)
flyCorner5.Parent = flyUp

local flyDown = Instance.new("TextButton")
flyDown.Size = UDim2.new(0, 60, 0, 60)
flyDown.Position = UDim2.new(0.8, 0, 0.78, 0)
flyDown.BackgroundColor3 = Color3.fromRGB(50, 200, 255)
flyDown.BackgroundTransparency = 0.2
flyDown.Text = "⬇"
flyDown.TextColor3 = Color3.fromRGB(255, 255, 255)
flyDown.TextScaled = true
flyDown.Font = Enum.Font.GothamBold
flyDown.Visible = false
flyDown.Parent = screenGui

local flyCorner6 = Instance.new("UICorner")
flyCorner6.CornerRadius = UDim.new(1, 0)
flyCorner6.Parent = flyDown

-- КНОПКА ПРЫЖКА
local jumpBtnPhone = Instance.new("TextButton")
jumpBtnPhone.Size = UDim2.new(0, 75, 0, 75)
jumpBtnPhone.Position = UDim2.new(0.85, 0, 0.15, 0)
jumpBtnPhone.BackgroundColor3 = Color3.fromRGB(50, 150, 255)
jumpBtnPhone.BackgroundTransparency = 0.2
jumpBtnPhone.Text = "⬆"
jumpBtnPhone.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpBtnPhone.TextScaled = true
jumpBtnPhone.Font = Enum.Font.GothamBold
jumpBtnPhone.Parent = screenGui

local jumpCorner = Instance.new("UICorner")
jumpCorner.CornerRadius = UDim.new(1, 0)
jumpCorner.Parent = jumpBtnPhone

jumpBtnPhone.MouseButton1Down:Connect(function()
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid:Jump()
    end
end)

-- ====== ФУНКЦИИ ======

-- ПОЛЕТ
flyBtn.MouseButton1Click:Connect(function()
    flyActive = not flyActive
    if flyActive then
        flyBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        flyBtn.Text = "✈️ ВКЛ"
        flyForward.Visible = true
        flyBack.Visible = true
        flyLeft.Visible = true
        flyRight.Visible = true
        flyUp.Visible = true
        flyDown.Visible = true
        print("✈️ Полет ВКЛЮЧЕН")
    else
        flyBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 30)
        flyBtn.Text = "✈️ Полет"
        flyForward.Visible = false
        flyBack.Visible = false
        flyLeft.Visible = false
        flyRight.Visible = false
        flyUp.Visible = false
        flyDown.Visible = false
        print("✈️ Полет ВЫКЛЮЧЕН")
    end
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.PlatformStand = flyActive
    end
end)

-- БЕСКОНЕЧНЫЙ ПРЫЖОК
jumpBtn.MouseButton1Click:Connect(function()
    infJumpActive = not infJumpActive
    if infJumpActive then
        jumpBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        jumpBtn.Text = "🦘 ВКЛ"
        print("🦘 Бесконечный прыжок ВКЛЮЧЕН")
    else
        jumpBtn.BackgroundColor3 = Color3.fromRGB(30, 180, 80)
        jumpBtn.Text = "🦘 Беск. прыжок"
        print("🦘 Бесконечный прыжок ВЫКЛЮЧЕН")
    end
end)

-- NOCLIP
noclipBtn.MouseButton1Click:Connect(function()
    noclipActive = not noclipActive
    if noclipActive then
        noclipBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        noclipBtn.Text = "🔓 ВКЛ"
        print("🔓 Noclip ВКЛЮЧЕН")
    else
        noclipBtn.BackgroundColor3 = Color3.fromRGB(30, 80, 180)
        noclipBtn.Text = "🔓 Noclip"
        print("🔓 Noclip ВЫКЛЮЧЕН")
    end
end)

-- КОПИРОВАНИЕ СКИНА
copyBtn.MouseButton1Click:Connect(function()
    print("📋 Открываем список игроков...")
    
    local listFrame = Instance.new("Frame")
    listFrame.Size = UDim2.new(0.85, 0, 0.5, 0)
    listFrame.Position = UDim2.new(0.075, 0, 0.25, 0)
    listFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
    listFrame.BackgroundTransparency = 0.2
    listFrame.Parent = mainFrame
    
    local listCorner = Instance.new("UICorner")
    listCorner.CornerRadius = UDim.new(0, 12)
    listCorner.Parent = listFrame
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 1, 0)
    scroll.BackgroundTransparency = 1
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.ScrollBarThickness = 4
    scroll.Parent = listFrame
    
    local y = 5
    local count = 0
    for _, plr in ipairs(game.Players:GetPlayers()) do
        if plr ~= player then
            count = count + 1
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(0.95, 0, 0, 35)
            btn.Position = UDim2.new(0.025, 0, 0, y)
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 65)
            btn.BackgroundTransparency = 0.3
            btn.Text = "👤 " .. plr.Name
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.TextScaled = true
            btn.Font = Enum.Font.GothamMedium
            btn.Parent = scroll
            
            local btnCorner = Instance.new("UICorner")
            btnCorner.CornerRadius = UDim.new(0, 8)
            btnCorner.Parent = btn
            
            btn.MouseButton1Click:Connect(function()
                print("📋 Копируем скин игрока: " .. plr.Name)
                if plr.Character then
                    local pos = Vector3.new(0, 5, 0)
                    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        pos = player.Character.HumanoidRootPart.Position
                    end
                    
                    local newChar = plr.Character:Clone()
                    newChar.Parent = workspace
                    
                    if newChar:FindFirstChild("HumanoidRootPart") then
                        newChar.HumanoidRootPart.CFrame = CFrame.new(pos)
                    end
                    
                    if player.Character then
                        player.Character:BreakJoints()
                    end
                    
                    player.Character = newChar
                    listFrame:Destroy()
                    mainFrame.Visible = false
                    print("✅ Скин скопирован!")
                else
                    print("❌ У игрока нет персонажа")
                end
            end)
            y = y + 42
        end
    end
    scroll.CanvasSize = UDim2.new(0, 0, 0, y + 10)
    
    if count == 0 then
        local noPlayers = Instance.new("TextLabel")
        noPlayers.Size = UDim2.new(1, 0, 1, 0)
        noPlayers.BackgroundTransparency = 1
        noPlayers.Text = "Нет других игроков"
        noPlayers.TextColor3 = Color3.fromRGB(255, 255, 255)
        noPlayers.TextScaled = true
        noPlayers.Font = Enum.Font.GothamMedium
        noPlayers.Parent = listFrame
    end
end)

-- СБРОС СКИНА
resetBtn.MouseButton1Click:Connect(function()
    print("🔄 Возвращаем свой скин...")
    local pos = Vector3.new(0, 5, 0)
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        pos = player.Character.HumanoidRootPart.Position
    end
    player:LoadCharacter()
    wait(0.5)
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = CFrame.new(pos)
    end
    mainFrame.Visible = false
    print("✅ Свой скин возвращен!")
end)

-- ====== ОСНОВНОЙ ЦИКЛ ======
local flyDir = Vector3.new(0, 0, 0)

-- Управление полетом
flyForward.MouseButton1Down:Connect(function() flyDir = flyDir + Vector3.new(0, 0, -1) end)
flyForward.MouseButton1Up:Connect(function() flyDir = flyDir - Vector3.new(0, 0, -1) end)

flyBack.MouseButton1Down:Connect(function() flyDir = flyDir + Vector3.new(0, 0, 1) end)
flyBack.MouseButton1Up:Connect(function() flyDir = flyDir - Vector3.new(0, 0, 1) end)

flyLeft.MouseButton1Down:Connect(function() flyDir = flyDir + Vector3.new(-1, 0, 0) end)
flyLeft.MouseButton1Up:Connect(function() flyDir = flyDir - Vector3.new(-1, 0, 0) end)

flyRight.MouseButton1Down:Connect(function() flyDir = flyDir + Vector3.new(1, 0, 0) end)
flyRight.MouseButton1Up:Connect(function() flyDir = flyDir - Vector3.new(1, 0, 0) end)

flyUp.MouseButton1Down:Connect(function() flyDir = flyDir + Vector3.new(0, 1, 0) end)
flyUp.MouseButton1Up:Connect(function() flyDir = flyDir - Vector3.new(0, 1, 0) end)

flyDown.MouseButton1Down:Connect(function() flyDir = flyDir + Vector3.new(0, -1, 0) end)
flyDown.MouseButton1Up:Connect(function() flyDir = flyDir - Vector3.new(0, -1, 0) end)

-- ГЛАВНЫЙ ЦИКЛ
RunService.RenderStepped:Connect(function()
    local char = player.Character
    if not char then return end
    
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not hrp or not hum then return end
    
    -- ПОЛЕТ
    if flyActive then
        hum.PlatformStand = true
        if flyDir.Magnitude > 0 then
            local move = hrp.CFrame:VectorToWorldSpace(flyDir)
            hrp.Velocity = move * 50
        else
            hrp.Velocity = Vector3.new(0, 0, 0)
        end
    else
        hum.PlatformStand = false
    end
    
    -- NOCLIP
    if noclipActive then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
    
    -- БЕСКОНЕЧНЫЙ ПРЫЖОК
    if infJumpActive then
        if hum:GetState() == Enum.HumanoidStateType.Jumping then
            hum.JumpPower = 70
        end
    end
end)

print("✅ Все функции загружены!")
print("Нажми 🎭 для открытия меню")
