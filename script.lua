-- Squid Game X Auto Win + Noclip (Без ключа)
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- === NOCLIP ===
local function noclip(state)
    if state then
        game:GetService("RunService").Stepped:Connect(function()
            for _, v in pairs(character:GetChildren()) do
                if v:IsA("Part") then
                    v.CanCollide = false
                end
            end
        end)
    else
        for _, v in pairs(character:GetChildren()) do
            if v:IsA("Part") then
                v.CanCollide = true
            end
        end
    end
end

-- === RED LIGHT GREEN LIGHT ===
game:GetService("RunService").Stepped:Connect(function()
    local rlgl = workspace:FindFirstChild("RedLightGreenLight")
    if rlgl then
        local light = rlgl:FindFirstChild("Light")
        if light and light.Value == "Green" then
            local finish = rlgl:FindFirstChild("Finish")
            if finish then
                rootPart.CFrame = finish.CFrame
            end
        end
    end
end)

-- === GLASS BRIDGE (Подсветка правильного пути) ===
game:GetService("RunService").Stepped:Connect(function()
    local bridge = workspace:FindFirstChild("GlassBridge") or workspace:FindFirstChild("Bridge")
    if bridge then
        for _, glass in pairs(bridge:GetChildren()) do
            if glass:IsA("Part") and glass.Name == "Glass" then
                if glass:FindFirstChild("Safe") or not glass:FindFirstChild("Break") then
                    glass.BrickColor = BrickColor.new("Bright green")
                else
                    glass.BrickColor = BrickColor.new("Bright red")
                end
            end
        end
    end
end)

-- === TUG OF WAR (Авто победа) ===
game:GetService("RunService").Stepped:Connect(function()
    local tug = workspace:FindFirstChild("TugOfWar")
    if tug then
        local rope = tug:FindFirstChild("Rope")
        if rope then
            rope:Destroy()
        end
    end
end)

-- === DALGONA (Вырезаем идеально) ===
game:GetService("RunService").Stepped:Connect(function()
    local dalgona = workspace:FindFirstChild("Dalgona")
    if dalgona then
        for _, v in pairs(dalgona:GetChildren()) do
            if v:IsA("Part") and v.Name == "Cookie" then
                v:Destroy()
            end
        end
    end
end)

-- === SQUID GAME (Телепорт к финишу) ===
game:GetService("RunService").Stepped:Connect(function()
    local final = workspace:FindFirstChild("Finish") or workspace:FindFirstChild("SquidGame")
    if final and final:FindFirstChild("Finish") then
        rootPart.CFrame = final.Finish.CFrame
    end
end)

-- === MINGLE (Находим дверь) ===
game:GetService("RunService").Stepped:Connect(function()
    local mingle = workspace:FindFirstChild("Mingle")
    if mingle then
        local door = mingle:FindFirstChild("Door")
        if door then
            rootPart.CFrame = door.CFrame
        end
    end
end)

-- === GUI ===
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 300)
frame.Position = UDim2.new(0.5, -125, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BackgroundTransparency = 0.15
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "Squid Game X Hub"
title.TextColor3 = Color3.fromRGB(255, 200, 50)
title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
title.Parent = frame

-- Кнопка Noclip
local btnNoclip = Instance.new("TextButton")
btnNoclip.Size = UDim2.new(0.9, 0, 0, 40)
btnNoclip.Position = UDim2.new(0.05, 0, 0.2, 0)
btnNoclip.Text = "Noclip ON"
btnNoclip.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
btnNoclip.TextColor3 = Color3.fromRGB(255, 255, 255)
btnNoclip.Parent = frame

local noclipState = false
btnNoclip.MouseButton1Click:Connect(function()
    noclipState = not noclipState
    btnNoclip.Text = noclipState and "Noclip OFF" or "Noclip ON"
    noclip(noclipState)
end)

-- Кнопка Speed
local btnSpeed = Instance.new("TextButton")
btnSpeed.Size = UDim2.new(0.9, 0, 0, 40)
btnSpeed.Position = UDim2.new(0.05, 0, 0.45, 0)
btnSpeed.Text = "Speed x3"
btnSpeed.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
btnSpeed.TextColor3 = Color3.fromRGB(255, 255, 255)
btnSpeed.Parent = frame

btnSpeed.MouseButton1Click:Connect(function()
    humanoid.WalkSpeed = 48
end)

-- Кнопка Reset Speed
local btnReset = Instance.new("TextButton")
btnReset.Size = UDim2.new(0.9, 0, 0, 40)
btnReset.Position = UDim2.new(0.05, 0, 0.7, 0)
btnReset.Text = "Reset Speed"
btnReset.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
btnReset.TextColor3 = Color3.fromRGB(255, 255, 255)
btnReset.Parent = frame

btnReset.MouseButton1Click:Connect(function()
    humanoid.WalkSpeed = 16
end)

-- Автовключение Noclip при старте
wait(1)
noclip(true)
btnNoclip.Text = "Noclip OFF"

print("✅ Squid Game X Hub загружен!")
