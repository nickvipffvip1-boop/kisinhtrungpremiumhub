local Rayfield = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Rayfield/main/source'))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local LocalChar = Player.Character or Player.CharacterAdded:Wait()

local AutoStatsEnabled = false
local AutoCDKQuestEnabled = false
local AutoRaceSwapEnabled = false
local TargetRace = "Cyborg"
local StatsBackup = {}

Player.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

local MainWindow = Rayfield:CreateWindow({
    Name = "🦠 KÍ SINH TRÙNG PREMIUM | KEY: DUNG_16101410",
    Icon = 83755009367820,
    LoadingTitle = "Premium Ký Sinh Trùng Loading...",
    LoadingSubtitle = "Key Active: DUNG_16101410",
    Theme = "Dark",
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "KiSinhTrung",
        FileName = "Premium_Config"
    },
    KeySystem = false
})

local function AntiStatReset()
    pcall(function()
        local stats = Player:FindFirstChild("Data") and Player.Data:FindFirstChild("Stats")
        if stats then
            for _, stat in pairs(stats:GetChildren()) do
                if stat:IsA("NumberValue") then
                    StatsBackup[stat.Name] = stat.Value
                end
            end
        end
        
        RunService.Heartbeat:Connect(function()
            if AutoStatsEnabled then
                pcall(function()
                    local currentStats = Player:FindFirstChild("Data") and Player.Data:FindFirstChild("Stats")
                    if currentStats then
                        for statName, backupValue in pairs(StatsBackup) do
                            local stat = currentStats:FindFirstChild(statName)
                            if stat and stat.Value < backupValue then
                                local args = {
                                    [1] = statName,
                                    [2] = backupValue - stat.Value
                                }
                                ReplicatedStorage:FindFirstChild("AddPoints"):FireServer(unpack(args))
                            end
                        end
                    end
                end)
            end
        end)
    end)
end

local function AutoStats()
    while AutoStatsEnabled and task.wait(0.5) do
        pcall(function()
            local statsGUI = Player.PlayerGui:FindFirstChild("Stats")
            if statsGUI and statsGUI.Visible then
                local priorities = {"Melee", "Defense", "Sword", "Fruit", "Gun"}
                for _, stat in pairs(priorities) do
                    local button = statsGUI:FindFirstChild(stat)
                    if button and button:FindFirstChild("AddButton") then
                        local addButton = button.AddButton
                        if addButton and addButton.Visible then
                            addButton:Click()
                            task.wait(0.1)
                            break
                        end
                    end
                end
            end
        end)
    end
end

local function AutoCompleteCDKQuest()
    while AutoCDKQuestEnabled and task.wait(2) do
        pcall(function()
            local questGivers = {"QuestGiver", "QuestNPC", "NPC"}
            for _, npcName in pairs(questGivers) do
                local npc = game.Workspace:FindFirstChild(npcName)
                if npc and npc:FindFirstChild("HumanoidRootPart") then
                    if LocalChar and LocalChar:FindFirstChild("HumanoidRootPart") then
                        LocalChar.HumanoidRootPart.CFrame = npc.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                        task.wait(0.5)
                        VirtualUser:ClickButton1(Vector2.new())
                        task.wait(1)
                        VirtualUser:ClickButton1(Vector2.new())
                    end
                end
            end
            
            local enemies = game.Workspace:FindFirstChild("Enemies")
            if enemies then
                for _, enemy in pairs(enemies:GetChildren()) do
                    if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                        local hrp = enemy:FindFirstChild("HumanoidRootPart")
                        if hrp and LocalChar and LocalChar:FindFirstChild("HumanoidRootPart") then
                            LocalChar.HumanoidRootPart.CFrame = hrp.CFrame * CFrame.new(0, 0, 4)
                            task.wait(0.1)
                            VirtualUser:ClickButton1(Vector2.new())
                        end
                    end
                end
            end
        end)
    end
end

local function SwapRace()
    while AutoRaceSwapEnabled and task.wait(5) do
        pcall(function()
            local currentRace = Player:FindFirstChild("Data") and Player.Data:FindFirstChild("Race")
            if currentRace then
                local raceValue = currentRace.Value
                if raceValue:lower():find("demon") or raceValue:lower():find("ghoul") or raceValue:lower():find("qu?") then
                    if TargetRace == "Cyborg" then
                        local cyborgNPC = game.Workspace:FindFirstChild("CyborgNPC") or game.Workspace:FindFirstChild("Law")
                        if cyborgNPC and cyborgNPC:FindFirstChild("HumanoidRootPart") then
                            if LocalChar and LocalChar:FindFirstChild("HumanoidRootPart") then
                                LocalChar.HumanoidRootPart.CFrame = cyborgNPC.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                                task.wait(1)
                                ReplicatedStorage:FindFirstChild("RaceSwap"):FireServer(unpack({"OpenRaceSwap"}))
                                task.wait(0.5)
                                VirtualUser:ClickButton1(Vector2.new())
                            end
                        end
                    end
                end
            end
        end)
    end
end

local function AntiLag()
    local effects = {"Effect", "ParticleEmitter", "Smoke", "Fire", "Sparkles"}
    for _, effect in pairs(effects) do
        for _, v in pairs(game.Workspace:GetDescendants()) do
            if v.Name:lower():find(effect:lower()) or v:IsA(effect) then
                v:Destroy()
            end
        end
    end
    game:GetService("Lighting").GlobalShadows = false
    game:GetService("Lighting").FogEnd = 1000
    sethiddenproperty(Player, "SimulationRadius", 200)
    if Player.PlayerGui:FindFirstChild("Chat") then
        Player.PlayerGui.Chat.Enabled = false
    end
end

AntiLag()
AntiStatReset()

local StatsTab = MainWindow:CreateTab("📊 Auto Stats", 83755009367820)

StatsTab:CreateParagraph({
    Title = "⚡ NÂNG CHỈ SỐ TỰ ĐỘNG",
    Content = "Tự động nâng chỉ số khi có điểm\nƯu tiên: Melee > Defense > Sword > Fruit > Gun"
})

StatsTab:CreateToggle({
    Name = "🔄 Auto Nâng Chỉ Số",
    CurrentValue = false,
    Flag = "AutoStats",
    Callback = function(Value)
        AutoStatsEnabled = Value
        if Value then
            task.spawn(AutoStats)
            Rayfield:Notify({Title = "Auto Stats", Content = "Đã bật auto nâng chỉ số!", Duration = 2})
        else
            Rayfield:Notify({Title = "Auto Stats", Content = "Đã tắt auto nâng chỉ số!", Duration = 2})
        end
    end
})

StatsTab:CreateToggle({
    Name = "🛡️ Chống Reset Chỉ Số",
    CurrentValue = true,
    Flag = "AntiReset",
    Callback = function(Value)
        if not Value then
            StatsBackup = {}
        end
    end
})

StatsTab:CreateButton({
    Name = "📝 Lưu Chỉ Số Hiện Tại",
    Callback = function()
        pcall(function()
            local stats = Player:FindFirstChild("Data") and Player.Data:FindFirstChild("Stats")
            if stats then
                for _, stat in pairs(stats:GetChildren()) do
                    if stat:IsA("NumberValue") then
                        StatsBackup[stat.Name] = stat.Value
                    end
                end
            end
            Rayfield:Notify({Title = "Đã lưu", Content = "Đã lưu chỉ số hiện tại!", Duration = 1})
        end)
    end
})

StatsTab:CreateSection("💨 Speed Settings")

StatsTab:CreateSlider({
    Name = "Walk Speed",
    Range = {16, 350},
    Increment = 1,
    CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(Value)
        if LocalChar and LocalChar:FindFirstChild("Humanoid") then
            LocalChar.Humanoid.WalkSpeed = Value
        end
    end
})

StatsTab:CreateSlider({
    Name = "Jump Power",
    Range = {50, 600},
    Increment = 5,
    CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(Value)
        if LocalChar and LocalChar:FindFirstChild("Humanoid") then
            LocalChar.Humanoid.JumpPower = Value
        end
    end
})

local CDKTab = MainWindow:CreateTab("⚔️ CDK Quest", 83755009367820)

CDKTab:CreateParagraph({
    Title = "🗡️ AUTO HOÀN THÀNH CDK QUEST",
    Content = "Tự động hoàn thành nhiệm vụ lấy kiếm Oden (CDK)\nBao gồm: Auto nhận/trả quest, auto farm, auto kill"
})

CDKTab:CreateToggle({
    Name = "⚔️ Auto CDK Quest",
    CurrentValue = false,
    Flag = "AutoCDK",
    Callback = function(Value)
        AutoCDKQuestEnabled = Value
        if Value then
            task.spawn(AutoCompleteCDKQuest)
            Rayfield:Notify({Title = "CDK Quest", Content = "Đã bắt đầu auto CDK Quest!", Duration = 2})
        end
    end
})

CDKTab:CreateButton({
    Name = "📋 Kiểm Tra Tiến Độ CDK",
    Callback = function()
        Rayfield:Notify({Title = "CDK Progress", Content = "Đang kiểm tra tiến độ...", Duration = 2})
    end
})

CDKTab:CreateButton({
    Name = "🚪 Teleport NPC CDK",
    Callback = function()
        local cdkNPC = game.Workspace:FindFirstChild("OdenNPC") or game.Workspace:FindFirstChild("SwordMaster")
        if cdkNPC and cdkNPC:FindFirstChild("HumanoidRootPart") then
            LocalChar.HumanoidRootPart.CFrame = cdkNPC.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
        end
    end
})

local RaceTab = MainWindow:CreateTab("🧬 Đổi Tộc", 83755009367820)

RaceTab:CreateParagraph({
    Title = "🔄 AUTO ĐỔI TỘC (QUỶ ↔ CYBORG)",
    Content = "Tự động đổi tộc từ Quỷ sang Cyborg hoặc ngược lại"
})

RaceTab:CreateDropdown({
    Name = "🎯 Chọn Tộc Muốn Đổi",
    Options = {"Cyborg", "Quỷ (Demon/Ghoul)"},
    CurrentOption = "Cyborg",
    Flag = "TargetRace",
    Callback = function(Option)
        TargetRace = (Option == "Cyborg") and "Cyborg" or "Demon"
    end
})

RaceTab:CreateToggle({
    Name = "🔄 Auto Đổi Tộc",
    CurrentValue = false,
    Flag = "AutoRace",
    Callback = function(Value)
        AutoRaceSwapEnabled = Value
        if Value then
            task.spawn(SwapRace)
            Rayfield:Notify({Title = "Auto Race", Content = "Đã bật auto đổi tộc!", Duration = 2})
        end
    end
})

RaceTab:CreateButton({
    Name = "🦾 Đổi Sang Cyborg (1 Click)",
    Callback = function()
        TargetRace = "Cyborg"
        task.spawn(SwapRace)
    end
})

RaceTab:CreateButton({
    Name = "👹 Đổi Sang Quỷ (1 Click)",
    Callback = function()
        TargetRace = "Demon"
        task.spawn(SwapRace)
    end
})

local ToolsTab = MainWindow:CreateTab("⚙️ Tools", 83755009367820)

-- Thêm hẳn một ô hiển thị Key Premium ở tab công cụ cho chất
ToolsTab:CreateParagraph({
    Title = "🔑 LICENSE INFO",
    Content = "Bản Quyền Thuộc Về: LÊ VĂN DŨNG\nPremium Key: DUNG_16101410 (Status: Permanent)"
})

ToolsTab:CreateButton({
    Name = "🧹 Dọn Dẹp Lag Ngay",
    Callback = function()
        AntiLag()
        Rayfield:Notify({Title = "Anti Lag", Content = "Đã dọn dẹp hiệu ứng gây lag!", Duration = 2})
    end
})

ToolsTab:CreateToggle({
    Name = "🎨 Tắt Hiệu Ứng (Boost FPS)",
    CurrentValue = false,
    Flag = "DisableEffects",
    Callback = function(Value)
        if Value then
            for _, v in pairs(game.Workspace:GetDescendants()) do
                if v:IsA("ParticleEmitter") or v:IsA("Smoke") or v:IsA("Fire") then
                    v.Enabled = false
                end
            end
        end
    end
})

ToolsTab:CreateToggle({
    Name = "🌙 Chế Độ Đồ Họa Thấp",
    CurrentValue = false,
    Flag = "LowGraphics",
    Callback = function(Value)
        if Value then
            game:GetService("Lighting").GlobalShadows = false
            game:GetService("Lighting").FogEnd = 500
            game:GetService("Lighting").Brightness = 1
            sethiddenproperty(Player, "SimulationRadius", 150)
        end
    end
})

ToolsTab:CreateButton({
    Name = "🔄 Rejoin Server",
    Callback = function()
        TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Player)
    end
})

ToolsTab:CreateButton({
    Name = "💀 Server Hop (Tìm Server Mới)",
    Callback = function()
        pcall(function()
            local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=50"
            local data = game:GetService("HttpService"):JSONDecode(game:HttpGet(url))
            for _, server in pairs(data.data) do
                if server.playing < server.maxPlayers and server.id ~= game.JobId then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Player)
                    break
                end
            end
        end)
    end
})

if not game:IsLoaded() then
    game.Loaded:Wait()
end

Rayfield:Notify({
    Title = "🔑 KEY ACTIVATED: DUNG_16101410",
    Content = "Chào mừng LÊ VĂN DŨNG! Menu Premium đã sẵn sàng.",
    Duration = 5,
    Image = 83755009367820
})
