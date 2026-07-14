-- ============================================
-- Ryzen Ultra Admin Panel v1.0 (Lua)
-- Работает в любой игре с доступом к консоли/скриптам
-- ============================================

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

-- === БЕССМЕРТИЕ (ядро) ===
local function immortality()
    while true do
        wait(0.1)
        if humanoid.Health <= 0 then
            humanoid.Health = humanoid.MaxHealth
        end
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        humanoid.BreakJointsOnDeath = false
        -- Защита от килл-зон
        for _, part in ipairs(char:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
                part.Material = Enum.Material.Neon
            end
        end
    end
end

-- === МЕГА-ФУНКЦИИ ===

-- 1. Телепорт в точку
local function teleport(pos)
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then
        root.CFrame = CFrame.new(pos)
    end
end

-- 2. Лупить любого игрока
local function slap(target)
    local tchar = target.Character
    if tchar then
        local root = tchar:FindFirstChild("HumanoidRootPart")
        if root then
            root.Velocity = Vector3.new(0, 150, 0) -- подкинуть
        end
    end
end

-- 3. Дать всем деньги (пример для игры с валютой)
local function giveAllMoney(amount)
    for _, plr in ipairs(game.Players:GetPlayers()) do
        local leaderstats = plr:FindFirstChild("leaderstats")
        if leaderstats then
            local cash = leaderstats:FindFirstChild("Cash") or leaderstats:FindFirstChild("Money")
            if cash then
                cash.Value = cash.Value + amount
            end
        end
    end
end

-- 4. Взрыв вокруг себя
local function nuke()
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then
        local explosion = Instance.new("Explosion")
        explosion.Position = root.Position
        explosion.BlastRadius = 50
        explosion.BlastPressure = 500000
        explosion.ExplosionType = Enum.ExplosionType.Craters
        explosion.Parent = game.Workspace
    end
end

-- 5. Бесконечные прыжки
local function infiniteJump()
    local UIS = game:GetService("UserInputService")
    UIS.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.Space then
            humanoid.JumpPower = 100
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
end

-- 6. Полная невидимость
local function invisibility()
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA("BasePart") then
            part.Transparency = 1
        end
    end
end

-- 7. Скорость света
local function speedBoost(mult)
    humanoid.WalkSpeed = humanoid.WalkSpeed * mult
end

-- === АДМИН-ПАНЕЛЬ (GUI) ===
local function createUI()
    local screen = Instance.new("ScreenGui")
    screen.Parent = player.PlayerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 400)
    frame.Position = UDim2.new(0, 10, 0, 10)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    frame.BackgroundTransparency = 0.1
    frame.Active = true
    frame.Draggable = true
    frame.Parent = screen

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Text = "⚡ RYZEN ADMIN ⚡"
    title.TextColor3 = Color3.fromRGB(255, 200, 100)
    title.BackgroundTransparency = 1
    title.Parent = frame

    local buttons = {
        {"🛡️ Бессмертие", "immortality"},
        {"💥 Ядерный взрыв", "nuke"},
        {"💰 Всем деньги +999", "giveAllMoney(999)"},
        {"👻 Невидимость", "invisibility"},
        {"🚀 Суперскорость x5", "speedBoost(5)"},
        {"🔄 Телепорт в центр", 'teleport(Vector3.new(0, 50, 0))'},
        {"✋ Ударить игрока", "slap(game.Players:GetPlayers()[2])"},
    }

    local y = 40
    for _, btnData in ipairs(buttons) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0.9, 0, 0, 35)
        btn.Position = UDim2.new(0.05, 0, 0, y)
        btn.Text = btnData[1]
        btn.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Parent = frame

        btn.MouseButton1Click:Connect(function()
            local func = loadstring("return " .. btnData[2])()
            if type(func) == "function" then
                func()
            end
        end)
        y = y + 45
    end
end

-- === ЗАПУСК ===
coroutine.wrap(immortality)()
infiniteJump()
createUI()

print("[Ryzen] Админ-панель загружена. Бессмертие активно.")
