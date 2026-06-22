-- Blox Fruits - Ultimate Hack Suite (Banana + Farm + Raid + Leviathan + Law + V2/V3/V4 + Chest + Dragon + Full Moon)
-- Key: bideptrai

-- ==================== KEY SYSTEM ====================
local KEY = "bideptrai"
local gui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local title = Instance.new("TextLabel")
local box = Instance.new("TextBox")
local btn = Instance.new("TextButton")
gui.Parent = game:GetService("CoreGui")
frame.Size = UDim2.new(0, 300, 0, 150)
frame.Position = UDim2.new(0.5, -150, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Parent = gui
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "NHAP KEY DE KICH HOAT"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Parent = frame
box.Size = UDim2.new(0.8, 0, 0, 40)
box.Position = UDim2.new(0.1, 0, 0.3, 0)
box.PlaceholderText = "Nhap key tai day"
box.Text = ""
box.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
box.TextColor3 = Color3.fromRGB(255, 255, 255)
box.Parent = frame
btn.Size = UDim2.new(0.4, 0, 0, 35)
btn.Position = UDim2.new(0.3, 0, 0.65, 0)
btn.Text = "XAC NHAN"
btn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Parent = frame
local done = false
btn.MouseButton1Click:Connect(function()
    if box.Text == KEY then
        done = true
        gui:Destroy()
        print("[KEY] Kich hoat thanh cong!")
    else
        box.Text = "SAI KEY! THU LAI"
        box.TextColor3 = Color3.fromRGB(255, 0, 0)
        wait(1)
        box.Text = ""
        box.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end)
repeat wait(0.5) until done == true

-- ==================== CẤU HÌNH ====================
local C = {
    ANTI_BAN = true,
    BANANA = true,
    FARM = true,
    RAID = true,
    CHEST = true,
    LEVIATHAN = true,
    DRAGON = true,
    MOON = true,
    V2 = true,
    V3 = true,
    V4 = true,
    LAW = true
}
local P = game.Players.LocalPlayer

-- ==================== ANTI-BAN ====================
local function antiBan()
    if not C.ANTI_BAN then return end
    for _, v in pairs(getgc(true)) do
        if type(v) == "table" and v._script then v._script = nil end
    end
    setfflag("FFlagDebugLua", "true")
    setsimulationradius(1e10)
end

-- ==================== BANANA ====================
local function bananaHack()
    if not C.BANANA then return end
    spawn(function()
        while wait(0.5) do
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v.Name == "Banana" and v:FindFirstChild("Handle") then
                    P.Character.HumanoidRootPart.CFrame = CFrame.new(v.Handle.Position + Vector3.new(0, 3, 0))
                    wait(0.1)
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("PickUp"):FireServer(v)
                end
            end
            local r = game:GetService("ReplicatedStorage").Remotes:FindFirstChild("UpdateStat")
            if r then r:FireServer("Banana", 9999) end
        end
    end)
end

-- ==================== FARM ====================
local function farm()
    if not C.FARM then return end
    local ch = P.Character
    local r = ch and ch:FindFirstChild("HumanoidRootPart")
    if not r then return end
    spawn(function()
        while wait(0.1) do
            local n, md = nil, math.huge
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Name ~= P.Name and v:FindFirstChild("Health") and v.Health.Value > 0 then
                    local d = (r.Position - v.HumanoidRootPart.Position).Magnitude
                    if d < md and d < 300 then n, md = v, d end
                end
            end
            if n and n.HumanoidRootPart then
                game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(n.HumanoidRootPart.Position)
            end
            local e = P:FindFirstChild("Experience") or P:FindFirstChild("Exp")
            if e and e.Value >= 100 then
                game:GetService("ReplicatedStorage").Remotes:FindFirstChild("LevelUp"):FireServer()
            end
        end
    end)
end

-- ==================== RAID ====================
local function raid()
    if not C.RAID then return end
    spawn(function()
        while wait(3) do
            local s = P:FindFirstChild("RaidStatus")
            if s and s.Value == "NotInRaid" then
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Model") and v.Name == "Raid NPC" and v:FindFirstChild("HumanoidRootPart") then
                        game:GetService("ReplicatedStorage").Remotes:FindFirstChild("StartRaid"):FireServer()
                        break
                    end
                end
            elseif s and s.Value == "InRaid" then
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Model") and v:FindFirstChild("Health") and v.Health.Value > 0 and v.Name ~= P.Name and v.HumanoidRootPart and (v.HumanoidRootPart.Position - P.Character.HumanoidRootPart.Position).Magnitude < 150 then
                        game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(v.HumanoidRootPart.Position)
                    end
                end
            end
        end
    end)
end

-- ==================== CHEST ====================
local function chest()
    if not C.CHEST then return end
    spawn(function()
        while wait(1) do
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v.Name == "Chest" and v:FindFirstChild("Handle") then
                    P.Character.HumanoidRootPart.CFrame = CFrame.new(v.Handle.Position + Vector3.new(0, 3, 0))
                    wait(0.2)
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("OpenChest"):FireServer(v)
                end
            end
        end
    end)
end

-- ==================== LEVIATHAN ====================
local function leviathan()
    if not C.LEVIATHAN then return end
    spawn(function()
        while wait(5) do
            if P:FindFirstChild("SeaLevel") and P.SeaLevel.Value >= 2 then
                local b = nil
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Model") and v.Name == "Boat" and v:FindFirstChild("Seat") then
                        b = v
                        break
                    end
                end
                if b then
                    local l = nil
                    for _, v in pairs(workspace:GetDescendants()) do
                        if v:IsA("Model") and v.Name == "Leviathan" and v:FindFirstChild("HumanoidRootPart") then
                            l = v
                            break
                        end
                    end
                    if l then
                        b.HumanoidRootPart.CFrame = CFrame.new(l.HumanoidRootPart.Position + Vector3.new(0, 10, 0))
                        wait(0.5)
                        game:GetService("ReplicatedStorage").Remotes:FindFirstChild("CannonFire"):FireServer(l.HumanoidRootPart.Position)
                        game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(l.HumanoidRootPart.Position)
                    else
                        b.HumanoidRootPart.CFrame = CFrame.new(Vector3.new(math.random(-8000, 8000), 10, math.random(-8000, 8000)))
                    end
                end
            end
        end
    end)
end

-- ==================== DRAGON ====================
local function dragon()
    if not C.DRAGON then return end
    spawn(function()
        while wait(30) do
            P.Character.HumanoidRootPart.CFrame = CFrame.new(Vector3.new(-3000, 50, 4000))
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v.Name:find("Dragon") and v:FindFirstChild("HumanoidRootPart") then
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(v.HumanoidRootPart.Position)
                end
            end
        end
    end)
end

-- ==================== FULL MOON ====================
local function moon()
    if not C.MOON then return end
    spawn(function()
        while wait(30) do
            if game:GetService("Lighting"):FindFirstChild("MoonPhase") and game:GetService("Lighting").MoonPhase.Value == "Full" then
                local s = {}
                for _, v in pairs(game:GetService("ReplicatedStorage").Remotes:FindFirstChild("GetServers"):InvokeServer()) do
                    if v.Players < v.MaxPlayers then table.insert(s, v) end
                end
                if #s > 0 then
                    local t = s[math.random(1, #s)]
                    game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, t.JobId)
                end
            end
        end
    end)
end

-- ==================== UPGRADE V2/V3/V4 ====================
local function upgrade()
    local r = game:GetService("ReplicatedStorage").Remotes:FindFirstChild("UpgradeRace")
    if not r then return end
    spawn(function()
        while wait(300) do
            local function check(v)
                local m = {V2 = {Fragments = 500, Beli = 100000}, V3 = {Fragments = 1500, Beli = 300000}, V4 = {Fragments = 5000, Beli = 1000000}}
                local q = m[v]
                if not q then return false end
                local f = P:FindFirstChild("Fragments") or P:FindFirstChild("Fragment")
                local b = P:FindFirstChild("Beli") or P:FindFirstChild("Money")
                return f and b and f.Value >= q.Fragments and b.Value >= q.Beli
            end
            if C.V2 and check("V2") then r:FireServer("V2") end
            if C.V3 and check("V3") then r:FireServer("V3") end
            if C.V4 and check("V4") then r:FireServer("V4") end
        end
    end)
end

-- ==================== LAW ====================
local function law()
    if not C.LAW then return end
    spawn(function()
        while wait(0.5) do
            P.Character.HumanoidRootPart.CFrame = CFrame.new(Vector3.new(-4500, 30, 5000))
            wait(0.5)
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v.Name:find("Law") and v:FindFirstChild("HumanoidRootPart") then
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(v.HumanoidRootPart.Position)
                end
                if v:IsA("Model") and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Name ~= P.Name and v:FindFirstChild("Health") and v.Health.Value > 0 and (v.Name:find("Pirate") or v.Name:find("Marine") or v.Name:find("NPC")) and (v.HumanoidRootPart.Position - P.Character.HumanoidRootPart.Position).Magnitude < 100 then
                    game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Combat"):FireServer(v.HumanoidRootPart.Position)
                end
            end
            local h = P.Character and P.Character:FindFirstChild("Humanoid")
            if h and h.Health < 50 then
                game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Heal"):FireServer()
            end
        end
    end)
end

-- ==================== KHỞI ĐỘNG ====================
antiBan()
bananaHack()
farm()
raid()
chest()
leviathan()
dragon()
moon()
upgrade()
law()
print("[ACTIVE] Tat ca chuc nang da duoc kich hoat!")