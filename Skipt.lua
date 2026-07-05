-- ============================================
-- 🦑 SQUID GAME X HUB (Без ключа) v3.0
-- МЕНЬШЕ МЕНЮ + АВТО-ВИН ВО ВСЕХ ИГРАХ
-- ============================================

local function safeCall(func)
    local success, err = pcall(func)
    if not success then
        warn("❌ Ошибка: " .. tostring(err))
    end
    return success
end

safeCall(function()
    wait(4)
    print("🔄 Загрузка Squid Game X Hub v3.0...")
    
    local player = game.Players.LocalPlayer
    if not player then return end
    
    local character = player.Character or player.CharacterAdded:Wait()
    if not character then return end
    
    local humanoid = character:FindFirstChild("Humanoid")
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not rootPart then return end
    
    print("✅ Игрок: " .. player.Name)
    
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
            else
                safeCall(function()
                    if not character then return end
                    for _, v in pairs(character:GetChildren()) do
                        if v:IsA("Part") or v:IsA("MeshPart") then
                            v.CanCollide = true
                        end
                    end
                end)
            end
        end)
    end
    
    -- === АВТО-ВИН ДЛЯ ВСЕХ ИГР ===
    -- 1. RED LIGHT GREEN LIGHT
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local rlgl = workspace:FindFirstChild("RedLightGreenLight")
            if rlgl then
                local light = rlgl:FindFirstChild("Light")
                local finish = rlgl:FindFirstChild("Finish")
                if light and finish and light.Value == "Green" then
                    rootPart.CFrame = finish.CFrame
                end
            end
        end)
    end)
    
    -- 2. GLASS BRIDGE (подсветка)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            local bridge = workspace:FindFirstChild("GlassBridge")
            if not bridge then bridge = workspace:FindFirstChild("Bridge") end
            if bridge then
                for _, glass in pairs(bridge:GetChildren()) do
                    if glass:IsA("Part") and (glass.Name:lower():find("glass") or glass.Name:lower():find("tile")) then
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
    
    -- 3. GLASS BRIDGE (авто-ходьба)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local bridge = workspace:FindFirstChild("GlassBridge")
            if not bridge then bridge = workspace:FindFirstChild("Bridge") end
            if bridge then
                for _, glass in pairs(bridge:GetChildren()) do
                    if glass:IsA("Part") and glass:FindFirstChild("Safe") and not glass:FindFirstChild("Break") then
                        if (glass.Position - rootPart.Position).Magnitude < 20 then
                            rootPart.CFrame = CFrame.new(glass.Position.X, glass.Position.Y + 3, glass.Position.Z)
                        end
                    end
                end
            end
        end)
    end)
    
    -- 4. TUG OF WAR (удаление верёвки)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            local tug = workspace:FindFirstChild("TugOfWar")
            if tug then
                local rope = tug:FindFirstChild("Rope")
                if rope then rope:Destroy() end
                local line = tug:FindFirstChild("Line")
                if line then line:Destroy() end
            end
        end)
    end)
    
    -- 5. DALGONA (удаление печенья)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            local dalgona = workspace:FindFirstChild("Dalgona")
            if dalgona then
                for _, v in pairs(dalgona:GetChildren()) do
                    if v:IsA("Part") and (v.Name:lower():find("cookie") or v.Name:lower():find("dalgona")) then
                        v:Destroy()
                    end
                end
            end
        end)
    end)
    
    -- 6. SQUID GAME (финиш)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local final = workspace:FindFirstChild("SquidGame")
            if final then
                local finish = final:FindFirstChild("Finish")
                if finish then rootPart.CFrame = finish.CFrame end
            end
        end)
    end)
    
    -- 7. MINGLE (дверь)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local mingle = workspace:FindFirstChild("Mingle")
            if mingle then
                local door = mingle:FindFirstChild("Door")
                if door then rootPart.CFrame = door.CFrame end
            end
        end)
    end)
    
    -- 8. MARBLES (телепорт к финишу)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local marbles = workspace:FindFirstChild("Marbles")
            if marbles then
                local finish = marbles:FindFirstChild("Finish")
                if finish then rootPart.CFrame = finish.CFrame end
            end
        end)
    end)
    
    -- 9. WAR (телепорт)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local war = workspace:FindFirstChild("War")
            if war then
                local finish = war:FindFirstChild("Finish")
                if finish then rootPart.CFrame = finish.CFrame end
            end
        end)
    end)
    
    -- 10. HOPSCOTCH (авто-проход)
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local hopscotch = workspace:FindFirstChild("Hopscotch")
            if hopscotch then
                local tiles = hopscotch:GetChildren()
                local nearest = nil
                local dist = math.huge
                for _, tile in pairs(tiles) do
                    if tile:IsA("Part") and tile.Name:lower():find("tile") then
                        local d = (tile.Position - rootPart.Position).Magnitude
                        if d < dist and d < 15 then
                            dist = d
                            nearest = tile
                        end
                    end
                end
                if nearest then
                    rootPart.CFrame = CFrame.new(nearest.Position.X, nearest.Position.Y + 3, nearest.Position.Z)
                end
            end
        end)
    end)
    
    -- 11. FINAL GAME
    game:GetService("RunService").Stepped:Connect(function()
        safeCall(function()
            if not rootPart or not rootPart.Parent then return end
            local final = workspace:FindFirstChild("FinalGame")
            if final then
                local finish = final:FindFirstChild("Finish")
                if finish then rootPart.CFrame = finish.CFrame end
            end
        end)
    end)
    
    print("✅ Авто-вин для ВСЕХ игр запущен!")
    
    -- === МЕНЬШЕ МЕНЮ ===
    local function createGUI()
        safeCall(function()
            if not player or not player.PlayerGui then return end
            
            local oldGui = player.PlayerGui:FindFirstChild("SquidGameHub")
            if oldGui then oldGui:Destroy() end
            
            local screenGui = Instance.new("ScreenGui")
            screenGui.Name = "SquidGameHub"
            screenGui.Parent = player.PlayerGui
            screenGui.ResetOnSpawn = false
            
            -- МЕНЬШЕЕ МЕНЮ (200x270)
            local frame = Instance.new("Frame")
            frame.Size = UDim2.new(0, 200, 0, 270)
            frame.Position = UDim2.new(0.5, -100, 0.5, -135)
            frame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
            frame.BackgroundTransparency = 0.15
            frame.BorderSizePixel = 1
            frame.BorderColor3 = Color3.fromRGB(255, 200, 50)
            frame.Active = true
            frame.Draggable = true
            frame.Parent = screenGui
            
            pcall(function()
                local corners = Instance.new("UICorner")
                corners.CornerRadius = UDim.new(0, 8)
                corners.Parent = frame
            end)
            
            -- Заголовок (меньше)
            local title = Instance.new("TextLabel")
            title.Size = UDim2.new(1, 0, 0, 35)
            title.Position = UDim2.new(0, 0, 0, 0)
            title.Text = "🦑 HUB"
            title.TextColor3 = Color3.fromRGB(255, 200, 50)
            title.TextSize = 18
            title.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
            title.BackgroundTransparency = 0.3
            title.Parent = frame
            
            -- Noclip (меньше)
            local btnNoclip = Instance.new("TextButton")
            btnNoclip.Size = UDim2.new(0.9, 0, 0, 35)
            btnNoclip.Position = UDim2.new(0.05, 0, 0.2, 0)
            btnNoclip.Text = "🔹 NOCLIP: ВЫКЛ"
            btnNoclip.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
            btnNoclip.TextColor3 = Color3.fromRGB(255, 255, 255)
            btnNoclip.TextSize = 13
            btnNoclip.Parent = frame
            
            pcall(function()
                local corners = Instance.new("UICorner")
                corners.CornerRadius = UDim.new(0, 5)
                corners.Parent = btnNoclip
            end)
            
            btnNoclip.MouseButton1Click:Connect(function()
                safeCall(function()
                    toggleNoclip(not noclipActive)
                    btnNoclip.Text = noclipActive and "🔹 NOCLIP: ВКЛ" or "🔹 NOCLIP: ВЫКЛ"
                end)
            end)
            
            -- Speed (меньше)
            local btnSpeed = Instance.new("TextButton")
            btnSpeed.Size = UDim2.new(0.9, 0, 0, 35)
            btnSpeed.Position = UDim2.new(0.05, 0, 0.45, 0)
            btnSpeed.Text = "⚡ SPEED x3"
            btnSpeed.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
            btnSpeed.TextColor3 = Color3.fromRGB(255, 255, 255)
            btnSpeed.TextSize = 13
            btnSpeed.Parent = frame
            
            pcall(function()
                local corners = Instance.new("UICorner")
                corners.CornerRadius = UDim.new(0, 5)
                corners.Parent = btnSpeed
            end)
            
            btnSpeed.MouseButton1Click:Connect(function()
                safeCall(function()
                    if humanoid then
                        humanoid.WalkSpeed = 48
                    end
                end)
            end)
            
            -- Reset Speed (меньше)
            local btnReset = Instance.new("TextButton")
            btnReset.Size = UDim2.new(0.9, 0, 0, 35)
            btnReset.Position = UDim2.new(0.05, 0, 0.7, 0)
            btnReset.Text = "🔄 RESET"
            btnReset.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
            btnReset.TextColor3 = Color3.fromRGB(255, 255, 255)
            btnReset.TextSize = 13
            btnReset.Parent = frame
            
            pcall(function()
                local corners = Instance.new("UICorner")
                corners.CornerRadius = UDim.new(0, 5)
                corners.Parent = btnReset
            end)
            
            btnReset.MouseButton1Click:Connect(function()
                safeCall(function()
                    if humanoid then
                        humanoid.WalkSpeed = 16
                    end
                end)
            end)
            
            -- Статус (меньше)
            local status = Instance.new("TextLabel")
            status.Size = UDim2.new(0.9, 0, 0, 20)
            status.Position = UDim2.new(0.05, 0, 0.88, 0)
            status.Text = "✅ Загружен"
            status.TextColor3 = Color3.fromRGB(100, 255, 100)
            status.TextSize = 11
            status.BackgroundTransparency = 1
            status.Parent = frame
            
            print("✅ Меню создано!")
        end)
    end
    
    createGUI()
    
    wait(1)
    toggleNoclip(true)
    
    safeCall(function()
        local gui = player.PlayerGui:FindFirstChild("SquidGameHub")
        if gui then
            local btn = gui:FindFirstChild("Frame"):FindFirstChild("NOCLIP")
            if btn then
                btn.Text = "🔹 NOCLIP: ВКЛ"
            end
        end
    end)
    
    print("🎉 Squid Game X Hub v3.0 загружен!")
    print("📌 Авто-вин для ВСЕХ игр включён!")
end)
