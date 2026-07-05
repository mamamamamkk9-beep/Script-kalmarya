-- ============================================
-- 🦑 SQUID GAME X HUB (Без ключа)
-- Версия: 2.0 (С защитой от ошибок)
-- ============================================

-- ОБРАБОТЧИК ОШИБОК
local function safeCall(func)
    local success, err = pcall(func)
    if not success then
        warn("❌ Ошибка: " .. tostring(err))
    end
    return success
end

safeCall(function()
    -- Ждём загрузки игры
    wait(5)
    print("🔄 Загрузка Squid Game X Hub...")
    
    -- ПОЛУЧАЕМ ИГРОКА
    local player = game.Players.LocalPlayer
    if not player then
        warn("❌ Игрок не найден!")
        return
    end
    
    -- ПОЛУЧАЕМ ПЕРСОНАЖА
    local character = player.Character
    if not character then
        character = player.CharacterAdded:Wait()
    end
    
    if not character then
        warn("❌ Персонаж не найден!")
        return
    end
    
    local humanoid = character:FindFirstChild("Humanoid")
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    
    if not humanoid or not rootPart then
        warn("❌ Humanoid или RootPart не найдены!")
        return
    end
    
    print("✅ Игрок загружен: " .. player.Name)
    
    -- === NOCLIP ===
    local noclipConnection = nil
    local noclipActive = false
    
    local function toggleNoclip(state)
        safeCall(function()
            if noclipConnection then
                noclipConnection:Disconnect()
                noclipConnection = nil
            end
            
            noclipActive = state
            
            if state then
                noclipConnection = game:GetService("RunService").Stepped:Connect(function()
                    safeCall(function()
                        if not character or not character.Parent then return end
                        for _, v in pairs(character:GetChildren()) do
                            if v:IsA("Part") or v:IsA("MeshPart") then
                                v.CanCollide = false
                            end
                        end
                    end)
                end)
                print("✅ Noclip включён")
            else
                safeCall(function()
                    if not character then return end
                    for _, v in pairs(character:GetChildren()) do
                        if v:IsA("Part") or v:IsA("MeshPart") then
                            v.CanCollide = true
                        end
                    end
                end)
                print("✅ Noclip выключён")
            end
        end)
    end
    
    -- === АВТО-ФУНКЦИИ ДЛЯ ИГР ===
    local autoFunctions = {}
    
    -- Red Light Green Light
    autoFunctions.RLGL = game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local rlgl = workspace:FindFirstChild("RedLightGreenLight")
            if rlgl and rlgl:IsA("Model") then
                local light = rlgl:FindFirstChild("Light")
                local finish = rlgl:FindFirstChild("Finish")
                if light and finish and light.Value == "Green" then
                    rootPart.CFrame = finish.CFrame
                end
            end
        end)
    end)
    
    -- Glass Bridge (подсветка)
    autoFunctions.GlassBridge = game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            local bridge = workspace:FindFirstChild("GlassBridge")
            if not bridge then bridge = workspace:FindFirstChild("Bridge") end
            if bridge and bridge:IsA("Model") then
                for _, glass in pairs(bridge:GetChildren()) do
                    if glass:IsA("Part") and glass.Name:lower():find("glass") then
                        local isSafe = glass:FindFirstChild("Safe") or not glass:FindFirstChild("Break")
                        if isSafe then
                            glass.BrickColor = BrickColor.new("Bright green")
                            glass.Material = Enum.Material.Neon
                        else
                            glass.BrickColor = BrickColor.new("Bright red")
                            glass.Material = Enum.Material.Neon
                        end
                    end
                end
            end
        end)
    end)
    
    -- Tug of War
    autoFunctions.TugOfWar = game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            local tug = workspace:FindFirstChild("TugOfWar")
            if tug and tug:IsA("Model") then
                local rope = tug:FindFirstChild("Rope")
                if rope then
                    rope:Destroy()
                    print("✅ Веревка удалена!")
                end
            end
        end)
    end)
    
    -- Dalgona
    autoFunctions.Dalgona = game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            local dalgona = workspace:FindFirstChild("Dalgona")
            if dalgona and dalgona:IsA("Model") then
                for _, v in pairs(dalgona:GetChildren()) do
                    if v:IsA("Part") and v.Name:lower():find("cookie") then
                        v:Destroy()
                    end
                end
            end
        end)
    end)
    
    -- Squid Game финиш
    autoFunctions.SquidGame = game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local final = workspace:FindFirstChild("SquidGame")
            if final and final:IsA("Model") then
                local finish = final:FindFirstChild("Finish")
                if finish and finish:IsA("BasePart") then
                    rootPart.CFrame = finish.CFrame
                end
            end
        end)
    end)
    
    -- Mingle
    autoFunctions.Mingle = game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local mingle = workspace:FindFirstChild("Mingle")
            if mingle and mingle:IsA("Model") then
                local door = mingle:FindFirstChild("Door")
                if door and door:IsA("BasePart") then
                    rootPart.CFrame = door.CFrame
                end
            end
        end)
    end)
    
    print("✅ Авто-функции запущены!")
    
    -- === СОЗДАНИЕ GUI ===
    local function createGUI()
        safeCall(function()
            if not player or not player.PlayerGui then
                warn("❌ PlayerGui не найден!")
                return
            end
            
            -- Удаляем старый GUI если есть
            local oldGui = player.PlayerGui:FindFirstChild("SquidGameHub")
            if oldGui then oldGui:Destroy() end
            
            local screenGui = Instance.new("ScreenGui")
            screenGui.Name = "SquidGameHub"
            screenGui.Parent = player.PlayerGui
            screenGui.ResetOnSpawn = false
            
            local frame = Instance.new("Frame")
            frame.Size = UDim2.new(0, 300, 0, 380)
            frame.Position = UDim2.new(0.5, -150, 0.5, -190)
            frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
            frame.BackgroundTransparency = 0.1
            frame.BorderSizePixel = 1
            frame.BorderColor3 = Color3.fromRGB(255, 200, 50)
            frame.Active = true
            frame.Draggable = true
            frame.Parent = screenGui
            
            -- Закругление (если поддерживается)
            pcall(function()
                frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
                local corners = Instance.new("UICorner")
                corners.CornerRadius = UDim.new(0, 10)
                corners.Parent = frame
            end)
            
            -- Заголовок
            local title = Instance.new("TextLabel")
            title.Size = UDim2.new(1, 0, 0, 50)
            title.Position = UDim2.new(0, 0, 0, 0)
            title.Text = "🦑 SQUID GAME X"
            title.TextColor3 = Color3.fromRGB(255, 200, 50)
            title.TextSize = 22
            title.TextScaled = true
            title.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
            title.BackgroundTransparency = 0.3
            title.Parent = frame
            
            -- Кнопка Noclip
            local btnNoclip = Instance.new("TextButton")
            btnNoclip.Size = UDim2.new(0.9, 0, 0, 45)
            btnNoclip.Position = UDim2.new(0.05, 0, 0.18, 0)
            btnNoclip.Text = "🔹 NOCLIP: ВЫКЛ"
            btnNoclip.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
            btnNoclip.TextColor3 = Color3.fromRGB(255, 255, 255)
            btnNoclip.TextSize = 16
            btnNoclip.Parent = frame
            
            pcall(function()
                local corners = Instance.new("UICorner")
                corners.CornerRadius = UDim.new(0, 6)
                corners.Parent = btnNoclip
            end)
            
            btnNoclip.MouseButton1Click:Connect(function()
                safeCall(function()
                    toggleNoclip(not noclipActive)
                    btnNoclip.Text = noclipActive and "🔹 NOCLIP: ВКЛ" or "🔹 NOCLIP: ВЫКЛ"
                end)
            end)
            
            -- Кнопка Speed
            local btnSpeed = Instance.new("TextButton")
            btnSpeed.Size = UDim2.new(0.9, 0, 0, 45)
            btnSpeed.Position = UDim2.new(0.05, 0, 0.42, 0)
            btnSpeed.Text = "⚡ SPEED x3"
            btnSpeed.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
            btnSpeed.TextColor3 = Color3.fromRGB(255, 255, 255)
            btnSpeed.TextSize = 16
            btnSpeed.Parent = frame
            
            pcall(function()
                local corners = Instance.new("UICorner")
                corners.CornerRadius = UDim.new(0, 6)
                corners.Parent = btnSpeed
            end)
            
            btnSpeed.MouseButton1Click:Connect(function()
                safeCall(function()
                    if humanoid then
                        humanoid.WalkSpeed = 48
                        print("✅ Скорость установлена: 48")
                    end
                end)
            end)
            
            -- Кнопка Reset Speed
            local btnReset = Instance.new("TextButton")
            btnReset.Size = UDim2.new(0.9, 0, 0, 45)
            btnReset.Position = UDim2.new(0.05, 0, 0.66, 0)
            btnReset.Text = "🔄 RESET SPEED"
            btnReset.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
            btnReset.TextColor3 = Color3.fromRGB(255, 255, 255)
            btnReset.TextSize = 16
            btnReset.Parent = frame
            
            pcall(function()
                local corners = Instance.new("UICorner")
                corners.CornerRadius = UDim.new(0, 6)
                corners.Parent = btnReset
            end)
            
            btnReset.MouseButton1Click:Connect(function()
                safeCall(function()
                    if humanoid then
                        humanoid.WalkSpeed = 16
                        print("✅ Скорость сброшена: 16")
                    end
                end)
            end)
            
            -- Статус
            local status = Instance.new("TextLabel")
            status.Size = UDim2.new(0.9, 0, 0, 30)
            status.Position = UDim2.new(0.05, 0, 0.88, 0)
            status.Text = "✅ Скрипт загружен"
            status.TextColor3 = Color3.fromRGB(100, 255, 100)
            status.TextSize = 14
            status.BackgroundTransparency = 1
            status.Parent = frame
            
            print("✅ GUI создан успешно!")
        end)
    end
    
    -- === ЗАПУСК GUI ===
    createGUI()
    
    -- Автовключение Noclip
    wait(1)
    toggleNoclip(true)
    
    -- Обновляем кнопку
    safeCall(function()
        local gui = player.PlayerGui:FindFirstChild("SquidGameHub")
        if gui then
            local btn = gui:FindFirstChild("Frame"):FindFirstChild("NOCLIP")
            if btn then
                btn.Text = "🔹 NOCLIP: ВКЛ"
            end
        end
    end)
    
    print("🎉 Squid Game X Hub успешно загружен!")
    print("📌 Если есть ошибки - они будут показаны в консоли")
end)
