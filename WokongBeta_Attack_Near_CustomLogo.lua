-- Wokong Beta — Blox Fruits Update 30 | Arceus X
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")
local player = Players.LocalPlayer

-- ==========================================
-- 1. CONFIG & TABS DATA
-- ==========================================
getgenv().Config = getgenv().Config or {
    ["Level Farm"]=false, ["Attack"]=false, ["Attack Only When Near"]=true, ["Auto Boss Quest"]=false, ["Farm Mastery"]=false, ["Kill Mob"]=false,
    ["Aura Farm"]=false, ["Bring Mob"]=true, ["Bring Mob Count"]=2,
    ["Auto Attack All Mob and Boss"]=false, ["Auto Stats"]=false,
    ["Farm Distance"]=300, ["Distance Farm Aura"]=300,
    ["Farm Weapon Mode"]="Rotate", ["Farm Attack Mode"]="All",
    ["Farm Tween Speed"]=250, ["Farm Offset Y"]=15,
    ["Farm Health Percent"]=25, ["Health %"]=40, ["% Health Player"]=40,
    ["Auto Click"]=true, ["Attack No Animation "]=true,
    ["Change WalkSpeed"]=false, ["Input WalkSpeed"]=200,
    ["Change JumpPower"]=false, ["Input JumpPower"]=200,
    ["Fly Height"]=100, ["Noclip"]=false,
    ["ESP Player"]=false, ["ESP Fruit"]=false, ["ESP Island"]=false, ["ESP Berry"]=false,
    ["Auto Aimbot"]=false, ["Auto Aimbot Gun"]=false,
    ["Kill Aura Only Raid And Volcano"]=false, ["Kill Aura With DragonStorm"]=false,
    ["Double Damage (Blox Fruit)"]=false,
    ["Auto Turn On Buso"]=true, ["Auto Turn On Observation"]=false,
    ["Auto Turn On V3"]=false, ["Auto Turn On V4"]=false,
    ["Auto Store Fruit"]=true, ["Drop Fruit When Inv Full"]=false,
    ["Teleport To Fruit"]=false, ["Teleport To Fruit Natural Only"]=false,
    ["Auto Awake Fruit"]=false, ["Instant Collect Fruit (RISK)"]=false,
    ["Auto Sea Event"]=false, ["Auto Fishing"]=false, ["Auto Chest"]=false,
    ["Auto Raid"]=false, ["Auto Multi Raid"]=false,
    ["Auto Start Leviathan"]=false, ["Auto Find Leviathan"]=false,
    ["Auto Attack Leviathan"]=false,
    ["Fly Boat"]=false, ["Value Speed Fly Boat"]=250,
    ["Speed Boat Auto Drive"]=300, ["Value Speed Boat"]=200,
    ["Protect Boat"]=false, ["Protect Height"]=200,
    ["Hop Server Region"]="Any", ["Time Hop Server"]=10,
    ["Webhook Find Leviathan"]=false, ["Webhook Store Fruit"]=false,
    ["Webhook Find Mirage"]=false, ["Webhook Find Prehistoric Island"]=false,
    ["Boost Fps"]=false, ["White Screen"]=false, ["Black Screen"]=false,
    ["UI Scale Percent"]=100,
    ["Auto Trial"]=false, ["Auto CDK"]=false, ["Auto Yama"]=false,
    ["Auto Tushita"]=false, ["Auto Saber"]=false, ["Auto Secret Quest"]=false,
    ["Auto Quest Dojo Trainer"]=false, ["Auto Pull Lever"]=false,
    ["Auto Finish Train Quest"]=false, ["Auto Finish Train Draco Quest"]=false,
    ["Auto Trial Draco"]=false, ["Fully Trial Draco"]=false,
    ["Auto Dark Blade V3"]=false, ["Auto Yoru Mini"]=false,
    ["Auto Yoru Mini (Hop Server)"]=false,
    ["Auto Buy Gear"]=false, ["Auto Buy Gear Draco"]=false,
    ["Auto Upgrade Race V2-V3"]=false, ["Auto Upgrade Race V2-V3 Draco"]=false,
    ["Auto Join Dungeon"]=false, ["Auto Pick Card Dungeon"]=false,
    ["Auto Attack Dungeon"]=false, ["Min Player Join Dungeon"]=2,
    ["Select Skills Gun"]={["Z"]=true,["X"]=true},
    ["Select Skills Sword"]={["Z"]=true,["X"]=true},
    ["Select Skills Melee"]={["X"]=true,["C"]=true,["Z"]=true},
    ["Select Skills Blox Fruit"]={["X"]=true,["C"]=true,["Z"]=true,["V"]=true,["F"]=true},
    ["Select Gear V4"]="Omega", ["Select Fishing Rod to Craft"]="Gold Rod",
}
-- Keep new farm settings available when an older Config table already exists.
getgenv().Config["Farm Weapon Mode"] = getgenv().Config["Farm Weapon Mode"] or "Rotate"
getgenv().Config["Farm Attack Mode"] = getgenv().Config["Farm Attack Mode"] or "All"
getgenv().Config["Farm Tween Speed"] = getgenv().Config["Farm Tween Speed"] or 250
getgenv().Config["Farm Offset Y"] = getgenv().Config["Farm Offset Y"] or 15
getgenv().Config["Auto Boss Quest"] = getgenv().Config["Auto Boss Quest"] or false

getgenv().WokongSys = getgenv().WokongSys or {
    WebhookURL="", PastebinURL="", GistURL="",
    AutoSaveInterval=60, CurrentSlot=1, MaxSlot=10,
    RainbowMode=true, FixLagMode=false, LogicEnabled=true
}

local TABS = {
    {name="Farm", keys={"Level Farm","Auto Boss Quest","Farm Mastery","Kill Mob","Aura Farm","Bring Mob","Auto Attack All Mob and Boss","Auto Stats","Farm Distance","Distance Farm Aura","Farm Health Percent"}},
    {name="Combat", keys={"Attack","Attack Only When Near","Auto Aimbot","Auto Aimbot Gun","Kill Aura Only Raid And Volcano","Double Damage (Blox Fruit)","Auto Turn On Buso","Auto Turn On Observation","Auto Turn On V3","Auto Turn On V4"}},
    {name="Player", keys={"Change WalkSpeed","Input WalkSpeed","Change JumpPower","Input JumpPower","Fly Height","Noclip","ESP Player","ESP Fruit","ESP Island","ESP Berry"}},
    {name="Event", keys={"Auto Sea Event","Auto Fishing","Auto Chest","Auto Raid","Auto Multi Raid","Auto Start Leviathan","Auto Find Leviathan","Auto Attack Leviathan"}},
    {name="Boat", keys={"Fly Boat","Value Speed Fly Boat","Speed Boat Auto Drive","Value Speed Boat","Protect Boat","Protect Height","Auto Repair Ur Ship"}},
    {name="Fruit", keys={"Auto Store Fruit","Drop Fruit When Inv Full","Teleport To Fruit","Teleport To Fruit Natural Only","Auto Awake Fruit","Instant Collect Fruit (RISK)","Teleport To Fruit [ Hop Server ]"}},
    {name="Quest", keys={"Auto Trial","Auto CDK","Auto Yama","Auto Tushita","Auto Saber","Auto Secret Quest","Auto Quest Dojo Trainer","Auto Pull Lever","Auto Finish Train Quest","Auto Finish Train Draco Quest","Auto Trial Draco","Fully Trial Draco","Auto Dark Blade V3"}},
    {name="Misc", keys={"Hop Server Region","Time Hop Server","Webhook Find Leviathan","Webhook Store Fruit","Boost Fps","White Screen","Black Screen","UI Scale Percent","Min Player Join Dungeon"}}
}

-- ==========================================
-- 2. FIX LAG & RAINBOW
-- ==========================================
local FixLag = {}
function FixLag.enable()
    getgenv().WokongSys.FixLagMode = true
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 1
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") then v.Enabled = false end
        end
    end)
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
    end)
    pcall(function()
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") then obj.Enabled = false end
            if obj:IsA("BasePart") then obj.CastShadow = false end
        end
    end)
end
function FixLag.disable()
    getgenv().WokongSys.FixLagMode = false
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level07
        Lighting.GlobalShadows = true
    end)
end

local Rainbow = { objs = {} }
function Rainbow.register(obj, prop) table.insert(Rainbow.objs, {obj=obj, prop=prop or "TextColor3"}) end
task.spawn(function()
    local hue = 0
    while true do
        task.wait(0.08)
        if getgenv().WokongSys.RainbowMode then
            hue = (hue + 0.01) % 1
            local color = Color3.fromHSV(hue, 0.8, 1)
            for _, entry in ipairs(Rainbow.objs) do
                pcall(function()
                    if entry.obj and entry.obj.Parent then entry.obj[entry.prop] = color end
                end)
            end
        end
    end
end)

-- ==========================================
-- 3. LOGIC MODULES
-- ==========================================
local function getChar() return player.Character or player.CharacterAdded:Wait() end
local function getHRP() local c = getChar(); return c:FindFirstChild("HumanoidRootPart") end
local function getHum() local c = getChar(); return c:FindFirstChildOfClass("Humanoid") end
local function getLevel() local ok, l = pcall(function() return player.Data.Level.Value end); return ok and l or 1 end
local function getRemotes()
    local rs = ReplicatedStorage
    local direct = rs:FindFirstChild("CommF_")
    if direct and direct:IsA("RemoteFunction") then return direct end
    local folder = rs:FindFirstChild("Remotes")
    local nested = folder and folder:FindFirstChild("CommF_")
    if nested and nested:IsA("RemoteFunction") then return nested end
    return nil
end
local function teleportTo(pos) local hrp = getHRP(); if hrp then hrp.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0)) end end

local function getMobsInRadius(radius)
    local hrp = getHRP(); if not hrp then return {} end
    local list = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and obj ~= getChar() then
            local ok, pos = pcall(function() return obj:GetPivot().Position end)
            if ok and pos and (pos - hrp.Position).Magnitude <= radius then
                if not Players:GetPlayerFromCharacter(obj) then table.insert(list, obj) end
            end
        end
    end
    return list
end
local function attackMob(mob)
    local hrp = getHRP(); if not hrp or not mob then return end
    local ok, pos = pcall(function() return mob:GetPivot().Position end)
    if not ok then return end
    hrp.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0))
    local tool = getChar():FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    pcall(function()
        VirtualUser:Button1Down(Vector2.new(0.5, 0.5))
        task.wait(0.1)
        VirtualUser:Button1Up(Vector2.new(0.5, 0.5))
    end)
end

-- ==========================================
-- AUTO FARM LEVEL - THREE SEAS
-- Tween movement + rotating Melee/Sword/Gun + M1/skills
-- Quest progression data: regular leveling quests.
-- ==========================================

local Farm = {
    Running = false,
    CurrentTween = nil,
    LastQuestRequest = 0,
    LastSkillUse = 0,
    WeaponIndex = 0,
    CurrentTarget = nil,
    Status = "Idle"
}

-- Quest rows use the game's StartQuest quest-id and stage.
-- Boss quests are intentionally skipped in this leveling route.
local QUEST_GUIDE = {
    -- SEA 1
    {0,    "First",  "BanditQuest1",       1, "Bandit"},
    {0,    "First",  "MarineQuest",        1, "Trainee"},
    {10,   "First",  "JungleQuest",        1, "Monkey"},
    {15,   "First",  "JungleQuest",        2, "Gorilla"},
    {30,   "First",  "BuggyQuest1",        1, "Pirate"},
    {40,   "First",  "BuggyQuest1",        2, "Brute"},
    {60,   "First",  "DesertQuest",        1, "Desert Bandit"},
    {75,   "First",  "DesertQuest",        2, "Desert Officer"},
    {90,   "First",  "SnowQuest",          1, "Snow Bandit"},
    {100,  "First",  "SnowQuest",          2, "Snowman"},
    {120,  "First",  "MarineQuest2",       1, "Chief Petty Officer"},
    {150,  "First",  "SkyQuest",           1, "Sky Bandit"},
    {175,  "First",  "SkyQuest",           2, "Dark Master"},
    {190,  "First",  "PrisonerQuest",      1, "Prisoner"},
    {210,  "First",  "PrisonerQuest",      2, "Dangerous Prisoner"},
    {250,  "First",  "ColosseumQuest",     1, "Toga Warrior"},
    {275,  "First",  "ColosseumQuest",     2, "Gladiator"},
    {300,  "First",  "MagmaQuest",         1, "Military Soldier"},
    {325,  "First",  "MagmaQuest",         2, "Military Spy"},
    {375,  "First",  "FishmanQuest",       1, "Fishman Warrior"},
    {400,  "First",  "FishmanQuest",       2, "Fishman Commando"},
    {450,  "First",  "SkyExp1Quest",       1, "God's Guard"},
    {475,  "First",  "SkyExp1Quest",       2, "Shanda"},
    {525,  "First",  "SkyExp2Quest",       1, "Royal Squad"},
    {550,  "First",  "SkyExp2Quest",       2, "Royal Soldier"},
    {625,  "First",  "FountainQuest",      1, "Galley Pirate"},
    {650,  "First",  "FountainQuest",      2, "Galley Captain"},

    -- SEA 2
    {700,  "Second", "Area1Quest",         1, "Raider"},
    {725,  "Second", "Area1Quest",         2, "Mercenary"},
    {775,  "Second", "Area2Quest",         1, "Swan Pirate"},
    {800,  "Second", "Area2Quest",         2, "Factory Staff"},
    {875,  "Second", "MarineQuest3",       1, "Marine Lieutenant"},
    {900,  "Second", "MarineQuest3",       2, "Marine Captain"},
    {950,  "Second", "ZombieQuest",        1, "Zombie"},
    {975,  "Second", "ZombieQuest",        2, "Vampire"},
    {1000, "Second", "SnowMountainQuest",  1, "Snow Trooper"},
    {1050, "Second", "SnowMountainQuest",  2, "Winter Warrior"},
    {1100, "Second", "IceSideQuest",       1, "Lab Subordinate"},
    {1125, "Second", "IceSideQuest",       2, "Horned Warrior"},
    {1175, "Second", "FireSideQuest",      1, "Magma Ninja"},
    {1200, "Second", "FireSideQuest",      2, "Lava Pirate"},
    {1250, "Second", "ShipQuest1",         1, "Ship Deckhand"},
    {1275, "Second", "ShipQuest1",         2, "Ship Engineer"},
    {1300, "Second", "ShipQuest2",         1, "Ship Steward"},
    {1325, "Second", "ShipQuest2",         2, "Ship Officer"},
    {1350, "Second", "FrostQuest",         1, "Arctic Warrior"},
    {1375, "Second", "FrostQuest",         2, "Snow Lurker"},
    {1425, "Second", "ForgottenQuest",     1, "Sea Soldier"},
    {1450, "Second", "ForgottenQuest",     2, "Water Fighter"},

    -- SEA 3
    {1500, "Third",  "PiratePortQuest",    1, "Pirate Millionaire"},
    {1525, "Third",  "PiratePortQuest",    2, "Pistol Billionaire"},
    {1575, "Third",  "DragonCrewQuest",    1, "Dragon Crew Warrior"},
    {1600, "Third",  "DragonCrewQuest",    2, "Dragon Crew Archer"},
    {1625, "Third",  "VenomCrewQuest",     1, "Hydra Enforcer"},
    {1650, "Third",  "VenomCrewQuest",     2, "Venomous Assailant"},
    {1700, "Third",  "MarineTreeIsland",   1, "Marine Commodore"},
    {1725, "Third",  "MarineTreeIsland",   2, "Marine Rear Admiral"},
    {1775, "Third",  "DeepForestIsland3",  1, "Fishman Raider"},
    {1800, "Third",  "DeepForestIsland3",  2, "Fishman Captain"},
    {1825, "Third",  "DeepForestIsland",   1, "Forest Pirate"},
    {1850, "Third",  "DeepForestIsland",   2, "Mythological Pirate"},
    {1900, "Third",  "DeepForestIsland2",  1, "Jungle Pirate"},
    {1925, "Third",  "DeepForestIsland2",  2, "Musketeer Pirate"},
    {1975, "Third",  "HauntedQuest1",      1, "Reborn Skeleton"},
    {2000, "Third",  "HauntedQuest1",      2, "Living Zombie"},
    {2025, "Third",  "HauntedQuest2",      1, "Demonic Soul"},
    {2050, "Third",  "HauntedQuest2",      2, "Possessed Mummy"},
    {2075, "Third",  "NutsIslandQuest",    1, "Peanut Scout"},
    {2100, "Third",  "NutsIslandQuest",    2, "Peanut President"},
    {2125, "Third",  "IceCreamIslandQuest",1, "Ice Cream Chef"},
    {2150, "Third",  "IceCreamIslandQuest",2, "Ice Cream Commander"},
    {2200, "Third",  "CakeQuest1",         1, "Cookie Crafter"},
    {2225, "Third",  "CakeQuest1",         2, "Cake Guard"},
    {2250, "Third",  "CakeQuest2",         1, "Baking Staff"},
    {2275, "Third",  "CakeQuest2",         2, "Head Baker"},
    {2300, "Third",  "ChocQuest1",         1, "Cocoa Warrior"},
    {2325, "Third",  "ChocQuest1",         2, "Chocolate Bar Battler"},
    {2350, "Third",  "ChocQuest2",         1, "Sweet Thief"},
    {2375, "Third",  "ChocQuest2",         2, "Candy Rebel"},
    {2400, "Third",  "CandyQuest1",        1, "Candy Pirate"},
    {2425, "Third",  "CandyQuest1",        2, "Snow Demon"},
    {2450, "Third",  "TikiQuest1",          1, "Isle Outlaw"},
    {2475, "Third",  "TikiQuest1",          2, "Island Boy"},
    {2500, "Third",  "TikiQuest2",          1, "Sun-kissed Warrior"},
    {2525, "Third",  "TikiQuest2",          2, "Isle Champion"},
    {2550, "Third",  "TikiQuest3",          1, "Serpent Hunter"},
    {2575, "Third",  "TikiQuest3",          2, "Skull Slayer"}
}

local function getSeaName()
    local place = game.PlaceId
    if place == 2753915549 then return "First" end
    if place == 4442272183 then return "Second" end
    if place == 7449423635 then return "Third" end

    local level = getLevel()
    if level >= 1500 then return "Third" end
    if level >= 700 then return "Second" end
    return "First"
end

local function getQuestForLevel()
    local sea = getSeaName()
    local level = getLevel()

    if sea == "First" and level < 10 then
        local teamName = player.Team and player.Team.Name or ""
        local starterTarget = string.find(string.lower(teamName), "marine", 1, true) and "Trainee" or "Bandit"
        for _, row in ipairs(QUEST_GUIDE) do
            if row[2] == "First" and row[5] == starterTarget then return row end
        end
    end

    if sea == "Third" and level > 2800 then
        return nil -- Hidden levels 2800+ require Island Secrets, not ordinary quest farming.
    end

    local selected = nil
    for _, row in ipairs(QUEST_GUIDE) do
        if row[2] == sea and level >= row[1] then
            selected = row
        end
    end

    -- Submerged Island is an optional late-game route requiring a separate unlock.
    -- Until the player has entered it, the Tiki Outpost Skull Slayer quest remains
    -- a valid fallback for levels 2600-2799.
    return selected
end

local function getQuestRemote()
    return getRemotes()
end

local function isQuestVisible()
    local pg = player:FindFirstChild("PlayerGui")
    local main = pg and pg:FindFirstChild("Main")
    local quest = main and main:FindFirstChild("Quest")
    return quest and quest.Visible == true
end

local function questTextContains(target)
    local pg = player:FindFirstChild("PlayerGui")
    local main = pg and pg:FindFirstChild("Main")
    local quest = main and main:FindFirstChild("Quest")
    if not quest then return false end

    for _, obj in ipairs(quest:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if string.find(string.lower(obj.Text), string.lower(target), 1, true) then
                return true
            end
        end
    end
    return false
end

local function findQuestMob(targetName)
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end

    local hrp = getHRP()
    local best, bestDistance = nil, math.huge

    for _, mob in ipairs(enemies:GetChildren()) do
        if mob:IsA("Model") and string.find(string.lower(mob.Name), string.lower(targetName), 1, true) then
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local root = mob:FindFirstChild("HumanoidRootPart")
            if hum and root and hum.Health > 0 then
                local distance = hrp and (root.Position - hrp.Position).Magnitude or 0
                if distance < bestDistance then
                    best, bestDistance = mob, distance
                end
            end
        end
    end

    return best
end


-- World-boss rotation: these are boss targets, not StartQuest missions.
-- The script hunts a boss only when it is currently spawned and its level gate is met.
local BOSS_GUIDE = {
    {200,  "First",  "Saber Expert"},
    {220,  "First",  "Warden"},
    {230,  "First",  "Chief Warden"},
    {240,  "First",  "Swan"},
    {350,  "First",  "Magma Admiral"},
    {425,  "First",  "Fishman Lord"},
    {500,  "First",  "Wysper"},
    {575,  "First",  "Thunder God"},
    {675,  "First",  "Cyborg"},
    {700,  "Second", "Diamond"},
    {750,  "Second", "Jeremy"},
    {850,  "Second", "Fajita"},
    {1000, "Second", "Don Swan"},
    {1150, "Second", "Smoke Admiral"},
    {1400, "Second", "Awakened Ice Admiral"},
    {1475, "Second", "Tide Keeper"},
    {1550, "Third",  "Stone"},
    {1675, "Third",  "Island Empress"},
    {1750, "Third",  "Kilo Admiral"},
    {1875, "Third",  "Captain Elephant"},
    {1950, "Third",  "Beautiful Pirate"},
    {2175, "Third",  "Cake Queen"}
}

local function findEligibleBoss()
    local sea, level = getSeaName(), getLevel()
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end

    -- Prefer the highest-level boss the player currently qualifies for.
    local eligible = {}
    for _, row in ipairs(BOSS_GUIDE) do
        if row[2] == sea and level >= row[1] then
            table.insert(eligible, row[3])
        end
    end

    local hrp = getHRP()
    local best, bestDistance = nil, math.huge
    for _, bossName in ipairs(eligible) do
        for _, mob in ipairs(enemies:GetChildren()) do
            if mob:IsA("Model") and mob.Name == bossName then
                local hum = mob:FindFirstChildOfClass("Humanoid")
                local root = mob:FindFirstChild("HumanoidRootPart")
                if hum and root and hum.Health > 0 then
                    local distance = hrp and (root.Position - hrp.Position).Magnitude or 0
                    if distance < bestDistance then
                        best, bestDistance = mob, distance
                    end
                end
            end
        end
    end
    return best
end

local function tweenTo(targetCFrame)
    local root = getHRP()
    if not root then return false end

    if Farm.CurrentTween then
        pcall(function() Farm.CurrentTween:Cancel() end)
        Farm.CurrentTween = nil
    end

    local distance = (root.Position - targetCFrame.Position).Magnitude
    if distance < 8 then return true end

    local speed = math.max(50, tonumber(getgenv().Config["Farm Tween Speed"]) or 250)
    local duration = math.clamp(distance / speed, 0.15, 12)

    local tween = TweenService:Create(
        root,
        TweenInfo.new(duration, Enum.EasingStyle.Linear),
        {CFrame = targetCFrame}
    )

    Farm.CurrentTween = tween
    tween:Play()
    local started = os.clock()

    while tween.PlaybackState == Enum.PlaybackState.Playing
        and (getgenv().Config["Level Farm"] or getgenv().Config["Attack"])
        and getgenv().WokongSys.LogicEnabled
        and os.clock() - started < duration + 1 do
        task.wait(0.05)
    end

    return true
end

local function requestQuest(quest)
    if not quest then return false end
    if os.clock() - Farm.LastQuestRequest < 3 then return false end

    local remote = getQuestRemote()
    if not remote then
        Farm.Status = "CommF_ remote not found"
        return false
    end

    Farm.LastQuestRequest = os.clock()
    Farm.Status = "Changing quest: " .. quest[5]

    -- If another mission is active, abandon it before requesting the level quest.
    if isQuestVisible() then
        pcall(function() remote:InvokeServer("AbandonQuest") end)
        task.wait(0.2)
    end

    local ok, result = pcall(function()
        return remote:InvokeServer("StartQuest", quest[3], quest[4])
    end)

    if not ok then
        Farm.Status = "Quest remote error"
        return false
    end

    task.wait(0.25)
    return result ~= false
end

local function getWeaponTools()
    local character = getChar()
    local backpack = player:FindFirstChild("Backpack")
    local found = {}

    for _, category in ipairs({"Melee", "Sword", "Gun"}) do
        local toolFound = nil

        for _, container in ipairs({character, backpack}) do
            if container then
                for _, tool in ipairs(container:GetChildren()) do
                    if tool:IsA("Tool") and tool.ToolTip == category then
                        toolFound = tool
                        break
                    end
                end
            end
            if toolFound then break end
        end

        if toolFound then
            found[category] = toolFound
        end
    end

    return found
end

local function equipFarmWeapon(category)
    local tools = getWeaponTools()
    local tool = tools[category]
    local humanoid = getHum()

    if not tool or not humanoid then return nil end

    if tool.Parent ~= getChar() then
        pcall(function() humanoid:EquipTool(tool) end)
        task.wait(0.15)
    end

    if tool.Parent == getChar() then return tool end
    return nil
end

local function useFarmSkills(category)
    if getgenv().Config["Farm Attack Mode"] ~= "All" then return end
    if os.clock() - Farm.LastSkillUse < 1.2 then return end

    local selected = getgenv().Config["Select Skills " .. category]
    if type(selected) ~= "table" then return end

    Farm.LastSkillUse = os.clock()

    for _, key in ipairs({"Z", "X", "C", "V", "F"}) do
        if selected[key] then
            local keyCode = Enum.KeyCode[key]
            if keyCode then
                pcall(function()
                    VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
                    task.wait(0.08)
                    VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
                end)
                task.wait(0.12)
            end
        end
    end
end

local function attackWithCategory(mob, category)
    local mobRoot = mob and mob:FindFirstChild("HumanoidRootPart")
    local mobHum = mob and mob:FindFirstChildOfClass("Humanoid")
    if not mobRoot or not mobHum or mobHum.Health <= 0 then return end

    local offsetY = tonumber(getgenv().Config["Farm Offset Y"]) or 15
    local root = getHRP()
    if not root then return end

    local goal = mobRoot.CFrame * CFrame.new(0, offsetY, 0)
    if (root.Position - goal.Position).Magnitude > 12 then
        tweenTo(goal)
    end

    local tool = equipFarmWeapon(category)
    if not tool then
        Farm.Status = "No " .. category .. " weapon equipped"
        return
    end

    -- Aim the camera toward the selected NPC before M1/shot activation.
    pcall(function()
        local camera = Workspace.CurrentCamera
        if camera then
            camera.CFrame = CFrame.lookAt(camera.CFrame.Position, mobRoot.Position)
        end
    end)

    if getgenv().Config["Farm Attack Mode"] == "All"
        or getgenv().Config["Farm Attack Mode"] == "M1" then
        pcall(function() tool:Activate() end)
    end

    useFarmSkills(category)
end

-- Bring nearby NPCs belonging to the current quest close to the selected target.
-- This is a client-side convenience only; the game server may reject NPC movement.
local function bringQuestMobs(target)
    if not getgenv().Config["Bring Mob"] or not target then return 0 end
    local enemies = Workspace:FindFirstChild("Enemies")
    local anchorRoot = target:FindFirstChild("HumanoidRootPart")
    local playerRoot = getHRP()
    if not enemies or not anchorRoot or not playerRoot then return 0 end

    local maxBring = math.clamp(tonumber(getgenv().Config["Bring Mob Count"]) or 2, 1, 12)
    local radius = math.clamp(tonumber(getgenv().Config["Farm Distance"]) or 300, 50, 1200)
    local brought = 0

    for _, npc in ipairs(enemies:GetChildren()) do
        if brought >= maxBring then break end
        if npc ~= target and npc:IsA("Model")
            and string.find(string.lower(npc.Name), string.lower(target.Name), 1, true) then
            local hum = npc:FindFirstChildOfClass("Humanoid")
            local root = npc:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and root
                and (root.Position - playerRoot.Position).Magnitude <= radius then
                brought = brought + 1
                local slot = brought - 1
                local offset = CFrame.new((slot % 3) * 4, 0, math.floor(slot / 3) * 4)
                pcall(function()
                    root.CFrame = anchorRoot.CFrame * offset
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.AssemblyAngularVelocity = Vector3.zero
                end)
            end
        end
    end
    return brought
end

local function attackTarget(mob)
    if getgenv().Config["Bring Mob"] then
        bringQuestMobs(mob)
    end
    local mode = getgenv().Config["Farm Weapon Mode"] or "Rotate"
    local categories = {"Melee", "Sword", "Gun"}

    if mode ~= "Rotate" then
        categories = {mode}
    end

    for _, category in ipairs(categories) do
        if not getgenv().Config["Level Farm"] then break end

        local hum = mob and mob:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then break end

        attackWithCategory(mob, category)
        task.wait(0.18)
    end
end

function Farm.start()
    if Farm.Running then return end
    Farm.Running = true

    task.spawn(function()
        while Farm.Running do
            if not getgenv().Config["Level Farm"] or not getgenv().WokongSys.LogicEnabled then
                Farm.Status = "Paused"
                if Farm.CurrentTween then
                    pcall(function() Farm.CurrentTween:Cancel() end)
                    Farm.CurrentTween = nil
                end
                task.wait(0.5)
            else
                -- Boss hunt is interleaved with the normal quest route.
                -- Every four normal target defeats, try one currently spawned eligible boss.
                if getgenv().Config["Auto Boss Quest"] and Farm.BossDue then
                    local boss = findEligibleBoss()
                    if boss then
                        Farm.CurrentTarget = boss
                        Farm.LastBossName = boss.Name
                        Farm.Status = "Boss rotation: " .. boss.Name
                        attackTarget(boss)
                        local bossHum = boss:FindFirstChildOfClass("Humanoid")
                        if not bossHum or bossHum.Health <= 0 then
                            Farm.BossDue = false
                        else
                            task.wait(0.5)
                        end
                    else
                        Farm.Status = "Boss rotation: waiting for eligible boss"
                        -- Do not block leveling when no eligible boss is spawned.
                        Farm.BossDue = false
                        task.wait(0.25)
                    end
                else
                    local quest = getQuestForLevel()

                    if not quest then
                        Farm.Status = "No quest data for this Sea/Level"
                        task.wait(1)
                    elseif not isQuestVisible() or not questTextContains(quest[5]) then
                        requestQuest(quest)
                        task.wait(1)
                    else
                        -- Count the previous quest target after it dies.
                        -- findQuestMob() only returns living enemies, so checking
                        -- after the search would miss the kill and never trigger BossDue.
                        local previousTarget = Farm.CurrentTarget
                        if previousTarget and previousTarget.Name
                            and string.find(string.lower(previousTarget.Name), string.lower(quest[5]), 1, true) then
                            local previousHum = previousTarget:FindFirstChildOfClass("Humanoid")
                            if previousHum and previousHum.Health <= 0 then
                                Farm.NormalKills = Farm.NormalKills + 1
                                Farm.CurrentTarget = nil
                                if getgenv().Config["Auto Boss Quest"] and Farm.NormalKills >= 4 then
                                    Farm.NormalKills = 0
                                    Farm.BossDue = true
                                end
                            end
                        end

                        local mob = findQuestMob(quest[5])

                        if mob then
                            Farm.CurrentTarget = mob
                            Farm.Status = "Farming " .. quest[5]
                            attackTarget(mob)

                        else
                            Farm.Status = "Waiting for " .. quest[5]
                            task.wait(0.7)
                        end
                    end
                end
            end
        end
    end)
end

function Farm.stop()
    Farm.Running = false
    Farm.Status = "Stopped"
    if Farm.CurrentTween then
        pcall(function() Farm.CurrentTween:Cancel() end)
        Farm.CurrentTween = nil
    end
end

function Farm.startAura()
    RunService.Heartbeat:Connect(function()
        if not getgenv().Config["Aura Farm"] then return end
        for _, mob in ipairs(getMobsInRadius(getgenv().Config["Distance Farm Aura"] or 300)) do
            attackMob(mob)
        end
    end)
end

getgenv().WokongAutoFarm = Farm

-- Standalone Attack toggle: attacks the nearest living NPC with Melee, Sword and Gun.
-- It runs independently from Level Farm and never selects player characters.
local AttackController = { Running = true, Target = nil, WeaponIndex = 0 }
local function findNearestAttackMob()
    local enemies = Workspace:FindFirstChild("Enemies")
    local root = getHRP()
    if not enemies or not root then return nil end
    local nearest, nearestDistance = nil, math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        if mob:IsA("Model") then
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local mobRoot = mob:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and mobRoot then
                local distance = (mobRoot.Position - root.Position).Magnitude
                if distance < nearestDistance then
                    nearest, nearestDistance = mob, distance
                end
            end
        end
    end
    return nearest
end

task.spawn(function()
    local categories = {"Melee", "Sword", "Gun"}
    while AttackController.Running do
        if getgenv().Config["Attack"] and getgenv().WokongSys.LogicEnabled
            and not getgenv().Config["Level Farm"] then
            local target = findNearestAttackMob()
            AttackController.Target = target
            if target then
                local hum = target:FindFirstChildOfClass("Humanoid")
                local mobRoot = target:FindFirstChild("HumanoidRootPart")
                local playerRoot = getHRP()
                if hum and hum.Health > 0 and mobRoot and playerRoot then
                    local offsetY = tonumber(getgenv().Config["Farm Offset Y"]) or 15
                    local attackPosition = (mobRoot.CFrame * CFrame.new(0, offsetY, 0)).Position
                    local distanceToAttackPosition = (playerRoot.Position - attackPosition).Magnitude
                    if getgenv().Config["Attack Only When Near"] and distanceToAttackPosition > 18 then
                        -- Approach first; do not activate weapons until within attack range.
                        tweenTo(CFrame.new(attackPosition))
                        task.wait(0.25)
                    else
                        local category = categories[AttackController.WeaponIndex + 1]
                        attackWithCategory(target, category)
                        AttackController.WeaponIndex = (AttackController.WeaponIndex + 1) % #categories
                        task.wait(0.2)
                    end
                else
                    task.wait(0.25)
                end
            else
                task.wait(0.4)
            end
        else
            task.wait(0.25)
        end
    end
end)

local Combat = { Target = nil, FOV = 300, Smoothness = 0.15, Part = "Head", Predict = true }
local function isValidTarget(plr)
    if not plr or plr == player then return false end
    local char = plr.Character; if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    if not char:FindFirstChild("HumanoidRootPart") then return false end
    if player.Team and plr.Team == player.Team then return false end
    return true
end
function Combat.startAimbot()
    RunService.RenderStepped:Connect(function()
        if not getgenv().Config["Auto Aimbot"] then Combat.Target = nil; return end
        local cam = Workspace.CurrentCamera; local center = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
        local best, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if isValidTarget(plr) then
                local char = plr.Character
                local part = char:FindFirstChild(Combat.Part) or char:FindFirstChild("HumanoidRootPart")
                if part then
                    local sp, onScreen = cam:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d < bestDist and d <= Combat.FOV then best, bestDist = plr, d end
                    end
                end
            end
        end
        Combat.Target = best
        if Combat.Target then
            local part = Combat.Target.Character:FindFirstChild(Combat.Part) or Combat.Target.Character:FindFirstChild("HumanoidRootPart")
            if part then
                local vel = part.AssemblyLinearVelocity or Vector3.new()
                local travel = (part.Position - getHRP().Position).Magnitude / 1000
                local goal = CFrame.new(cam.CFrame.Position, part.Position + (vel * travel))
                cam.CFrame = cam.CFrame:Lerp(goal, 1 - Combat.Smoothness)
                local tool = getChar():FindFirstChildOfClass("Tool")
                if tool then pcall(function() tool:Activate() end) end
            end
        end
    end)
end
function Combat.startKillAura()
    RunService.Heartbeat:Connect(function()
        if not getgenv().Config["Kill Aura Only Raid And Volcano"] then return end
        for _, mob in ipairs(getMobsInRadius(150)) do attackMob(mob) end
    end)
end

local PlayerMod = {}
function PlayerMod.start()
    RunService.Heartbeat:Connect(function()
        local hum = getHum(); if not hum then return end
        if getgenv().Config["Change WalkSpeed"] then hum.WalkSpeed = getgenv().Config["Input WalkSpeed"] or 200 end
        if getgenv().Config["Change JumpPower"] then hum.JumpPower = getgenv().Config["Input JumpPower"] or 200 end
        if getgenv().Config["Noclip"] then
            for _, part in ipairs(getChar():GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end
        end
        if getgenv().Config["Auto Turn On Buso"] then
            local rs = getRemotes(); if rs then pcall(function() rs:InvokeServer("Buso") end) end
        end
    end)
end

local ESPMod = { boxes = {} }
function ESPMod.start()
    RunService.Heartbeat:Connect(function()
        if getgenv().Config["ESP Player"] then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp and not ESPMod.boxes[p.Name] then
                        local box = Instance.new("BoxHandleAdornment")
                        box.Size = Vector3.new(4,6,4); box.Adornee = hrp; box.AlwaysOnTop = true; box.ZIndex = 5
                        box.Transparency = 0.5; box.Color3 = Color3.fromRGB(255,60,60); box.Parent = hrp
                        ESPMod.boxes[p.Name] = box
                    end
                end
            end
        else
            for name, box in pairs(ESPMod.boxes) do if box then box:Destroy() end; ESPMod.boxes[name] = nil end
        end
    end)
end

-- Chạy logic ngầm
Farm.start(); Farm.startAura(); Combat.startAimbot(); Combat.startKillAura(); PlayerMod.start(); ESPMod.start()
-- ==========================================
-- 4. LOGIC EVENT / BOAT / FRUIT
-- ==========================================
local Event = {}
function Event.startSea()
    task.spawn(function()
        while getgenv().Config["Auto Sea Event"] do
            local hrp = getHRP(); if not hrp then task.wait(1); continue end
            local best, bestDist = nil, math.huge
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") and (obj.Name:find("Sea Beast") or obj.Name:find("Terrorshark") or obj.Name:find("Leviathan")) then
                    local ok, pos = pcall(function() return obj:GetPivot().Position end)
                    if ok then local d = (pos - hrp.Position).Magnitude; if d < bestDist then best, bestDist = obj, d end end
                end
            end
            if best then attackMob(best) else task.wait(1) end
            task.wait(0.2)
        end
    end)
end
function Event.startChest()
    task.spawn(function()
        while getgenv().Config["Auto Chest"] do
            local hrp = getHRP(); if not hrp then task.wait(1); continue end
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") and obj.Name:find("Chest") then
                    local ok, pos = pcall(function() return obj:GetPivot().Position end)
                    if ok and (pos - hrp.Position).Magnitude < 500 then
                        teleportTo(pos); task.wait(0.3)
                        local prompt = obj:FindFirstChildOfClass("ProximityPrompt", true)
                        if prompt then prompt:InputHoldBegin(); task.wait(0.2); prompt:InputHoldEnd() end
                    end
                end
            end
            task.wait(1)
        end
    end)
end

local Boat = {}
local function getCurrentBoat()
    local hum = getHum(); if not hum then return nil end
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("VehicleSeat") and obj.Occupant == hum then return obj.Parent end
    end
    return nil
end
function Boat.startFly()
    RunService.Heartbeat:Connect(function()
        if not getgenv().Config["Fly Boat"] then return end
        local boat = getCurrentBoat(); if not boat then return end
        local primary = boat.PrimaryPart or boat:FindFirstChildWhichIsA("BasePart"); if not primary then return end
        primary.CFrame = CFrame.new(primary.Position.X, getgenv().Config["Fly Height"] or 100, primary.Position.Z)
        primary.Velocity = Vector3.new(0,0,0)
    end)
end
function Boat.startSpeed()
    RunService.Heartbeat:Connect(function()
        local boat = getCurrentBoat(); if not boat then return end
        local primary = boat.PrimaryPart or boat:FindFirstChildWhichIsA("BasePart"); if not primary then return end
        if getgenv().Config["Speed Boat Auto Drive"] then
            local hum = getHum()
            if hum and hum.SeatPart then
                local bv = primary:FindFirstChild("BodyVelocity") or Instance.new("BodyVelocity", primary)
                bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bv.Velocity = hum.SeatPart.CFrame.LookVector * (getgenv().Config["Speed Boat Auto Drive"] or 300)
            end
        end
    end)
end

local Fruit = {}
local NATURAL_FRUITS = {"Rocket","Spin","Chop","Spring","Bomb","Smoke","Spike","Flame","Falcon","Ice","Sand","Dark","Diamond","Light","Rubber","Barrier","Magma","Door","Quake","Buddha","Love","Spider","Sound","Phoenix","Portal","Rumble","Pain","Blizzard","Gravity","Mammoth","T-Rex","Dough","Shadow","Venom","Control","Spirit","Dragon","Leopard","Kitsune","Yeti","Gas","Snow"}
local function getAllFruits()
    local list = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if (obj:IsA("Tool") and obj:FindFirstChild("Handle")) or obj:IsA("Model") then
            if obj.Name:find("Fruit") or obj.Name:find("fruit") then table.insert(list, obj) end
        end
    end
    return list
end
function Fruit.startTeleport()
    task.spawn(function()
        while getgenv().Config["Teleport To Fruit"] or getgenv().Config["Teleport To Fruit Natural Only"] do
            local hrp = getHRP(); if not hrp then task.wait(1); continue end
            local best, bestDist = nil, math.huge
            for _, f in ipairs(getAllFruits()) do
                local pos = nil
                if f:IsA("Tool") and f:FindFirstChild("Handle") then pos = f.Handle.Position
                elseif f:IsA("Model") then local ok, p = pcall(function() return f:GetPivot().Position end); if ok then pos = p end end
                if pos then
                    local d = (pos - hrp.Position).Magnitude
                    if d < bestDist then best, bestDist = f, d end
                end
            end
            if best then
                local pos = (best:IsA("Tool") and best.Handle.Position) or (best:IsA("Model") and best:GetPivot().Position)
                if pos then teleportTo(pos); task.wait(0.5) end
                local prompt = best:FindFirstChildOfClass("ProximityPrompt", true)
                if prompt then prompt:InputHoldBegin(); task.wait(0.2); prompt:InputHoldEnd() end
            end
            task.wait(1)
        end
    end)
end
function Fruit.startStore()
    task.spawn(function()
        while getgenv().Config["Auto Store Fruit"] do
            local rs = getRemotes()
            if rs then
                local has = false
                for _, t in ipairs(getChar():GetChildren()) do if t:IsA("Tool") and t.Name:find("Fruit") then has = true; break end end
                if has then pcall(function() rs:InvokeServer("StoreFruit", "Inventory") end) end
            end
            task.wait(5)
        end
    end)
end

-- Chạy logic ngầm 2
Event.startSea(); Event.startChest(); Boat.startFly(); Boat.startSpeed(); Fruit.startTeleport(); Fruit.startStore()
-- ==========================================
-- 5. UI SYSTEM (GIAO DIỆN & LOGO)
-- ==========================================
local WokongGUI = Instance.new("ScreenGui")
WokongGUI.Name = "WokongBeta"; WokongGUI.ResetOnSpawn = false; WokongGUI.Parent = player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 600, 0, 480); Main.Position = UDim2.new(0.5, -300, 0.5, -240)
Main.BackgroundColor3 = Color3.fromRGB(13, 10, 15); Main.BorderSizePixel = 0; Main.Active = true; Main.Draggable = true; Main.Parent = WokongGUI
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local mStroke = Instance.new("UIStroke", Main); mStroke.Thickness = 2; mStroke.Color = Color3.fromRGB(220,35,45)

-- LOGO (Roblox Image ID: 130179761525736)
local Logo = Instance.new("ImageButton")
Logo.Size = UDim2.new(0, 44, 0, 44); Logo.Position = UDim2.new(0, 8, 0, 6)
Logo.BackgroundColor3 = Color3.fromRGB(125, 12, 24)
Logo.Image = "rbxassetid://130179761525736"
Logo.ScaleType = Enum.ScaleType.Crop; Logo.AutoButtonColor = true; Logo.Active = true; Logo.Parent = Main
Instance.new("UICorner", Logo).CornerRadius = UDim.new(1, 0) -- Bo tròn logo
local innerLogoStroke = Instance.new("UIStroke", Logo); innerLogoStroke.Thickness = 1.5; innerLogoStroke.Color = Color3.fromRGB(255, 65, 75)

-- Floating logo button: tap to reopen the menu after minimizing.
local LogoButton = Instance.new("ImageButton")
LogoButton.Name = "WokongOpenButton"
LogoButton.Size = UDim2.new(0, 54, 0, 54)
LogoButton.Position = UDim2.new(0, 18, 0.45, 0)
LogoButton.BackgroundColor3 = Color3.fromRGB(13, 10, 15)
LogoButton.Image = "rbxassetid://130179761525736"
LogoButton.ScaleType = Enum.ScaleType.Crop
LogoButton.Visible = false
LogoButton.Active = true
LogoButton.AutoButtonColor = true
LogoButton.ZIndex = 20
LogoButton.Parent = WokongGUI
Instance.new("UICorner", LogoButton).CornerRadius = UDim.new(1, 0)
local logoStroke = Instance.new("UIStroke", LogoButton)
logoStroke.Thickness = 2
logoStroke.Color = Color3.fromRGB(220, 35, 45)
-- Static red logo ring for consistent WOKONG branding.

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -260, 0, 36); Title.Position = UDim2.new(0, 60, 0, 6)
Title.BackgroundTransparency = 1; Title.Text = "  WOKONG BETA  |  Blox U30"
Title.TextColor3 = Color3.fromRGB(255, 70, 75); Title.Font = Enum.Font.GothamBold; Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left; Title.Parent = Main
-- Keep the WOKONG title in the red/black brand palette.

-- Search Box
local Search = Instance.new("TextBox")
Search.Size = UDim2.new(0, 170, 0, 24); Search.Position = UDim2.new(0, 280, 0, 12)
Search.BackgroundColor3 = Color3.fromRGB(42, 24, 30); Search.PlaceholderText = "🔍 Tìm key..."
Search.TextColor3 = Color3.fromRGB(255,255,255); Search.PlaceholderColor3 = Color3.fromRGB(150,150,160)
Search.Font = Enum.Font.Gotham; Search.TextSize = 11; Search.Parent = Main
Instance.new("UICorner", Search).CornerRadius = UDim.new(0, 5)

-- Top Buttons
local function makeTopBtn(txt, x, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 26, 0, 26); b.Position = UDim2.new(1, x, 0, 12)
    b.BackgroundColor3 = color; b.Text = txt; b.TextColor3 = Color3.fromRGB(255,255,255)
    b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.Parent = Main
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end
local SaveBtn = makeTopBtn("💾", -128, Color3.fromRGB(60, 140, 200))
local LoadBtn = makeTopBtn("📂", -96, Color3.fromRGB(200, 160, 60))
local HookBtn = makeTopBtn("☁️", -64, Color3.fromRGB(140, 90, 200))
local MinBtn  = makeTopBtn("−", -32, Color3.fromRGB(200, 60, 60))

-- Tab Bar (Thanh chứa các Tab)
local TabBar = Instance.new("ScrollingFrame")
TabBar.Size = UDim2.new(1, 0, 0, 32); TabBar.Position = UDim2.new(0, 0, 0, 54)
TabBar.BackgroundColor3 = Color3.fromRGB(24, 12, 17); TabBar.BorderSizePixel = 0
TabBar.ScrollBarThickness = 0; TabBar.CanvasSize = UDim2.new(0,0,0,0); TabBar.Parent = Main
local tl = Instance.new("UIListLayout", TabBar); tl.FillDirection = Enum.FillDirection.Horizontal; tl.Padding = UDim.new(0, 4)
local tpc = Instance.new("UIPadding", TabBar); tpc.PaddingLeft = UDim.new(0, 5)

-- Content (Khu vực chứa các nút bật/tắt)
local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -10, 1, -190); Content.Position = UDim2.new(0, 5, 0, 150)
Content.BackgroundTransparency = 1; Content.ScrollBarThickness = 4; Content.CanvasSize = UDim2.new(0, 0, 0, 0); Content.Parent = Main
local cl = Instance.new("UIListLayout", Content); cl.Padding = UDim.new(0, 4)

-- Status
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -10, 0, 22); Status.Position = UDim2.new(0, 5, 1, -26)
Status.BackgroundColor3 = Color3.fromRGB(30, 30, 42); Status.Text = "  Status: Loading..."
Status.TextColor3 = Color3.fromRGB(180, 220, 180); Status.Font = Enum.Font.Gotham; Status.TextSize = 11
Status.TextXAlignment = Enum.TextXAlignment.Left; Status.Parent = Main
Instance.new("UICorner", Status).CornerRadius = UDim.new(0, 5); Rainbow.register(Status, "TextColor3")

-- Fix Lag + Rainbow Buttons
local FixLagBtn = Instance.new("TextButton")
FixLagBtn.Size = UDim2.new(0, 80, 0, 24); FixLagBtn.Position = UDim2.new(0, 8, 0, 94)
FixLagBtn.BackgroundColor3 = Color3.fromRGB(60, 160, 100); FixLagBtn.Text = "🚀 Fix Lag: OFF"
FixLagBtn.TextColor3 = Color3.fromRGB(255,255,255); FixLagBtn.Font = Enum.Font.GothamBold; FixLagBtn.TextSize = 10; FixLagBtn.Parent = Main
Instance.new("UICorner", FixLagBtn).CornerRadius = UDim.new(0, 5)
FixLagBtn.MouseButton1Click:Connect(function()
    if getgenv().WokongSys.FixLagMode then FixLag.disable(); FixLagBtn.Text = "🚀 Fix Lag: OFF"; FixLagBtn.BackgroundColor3 = Color3.fromRGB(60, 160, 100)
    else FixLag.enable(); FixLagBtn.Text = "🚀 Fix Lag: ON"; FixLagBtn.BackgroundColor3 = Color3.fromRGB(200, 80, 80) end
end)

local RainbowBtn = Instance.new("TextButton")
RainbowBtn.Size = UDim2.new(0, 100, 0, 24); RainbowBtn.Position = UDim2.new(0, 92, 0, 94)
RainbowBtn.BackgroundColor3 = Color3.fromRGB(140, 90, 200); RainbowBtn.Text = "🌈 Rainbow: ON"
RainbowBtn.TextColor3 = Color3.fromRGB(255,255,255); RainbowBtn.Font = Enum.Font.GothamBold; RainbowBtn.TextSize = 10; RainbowBtn.Parent = Main
Instance.new("UICorner", RainbowBtn).CornerRadius = UDim.new(0, 5); Rainbow.register(RainbowBtn, "BackgroundColor3")
RainbowBtn.MouseButton1Click:Connect(function()
    getgenv().WokongSys.RainbowMode = not getgenv().WokongSys.RainbowMode
    RainbowBtn.Text = "🌈 Rainbow: " .. (getgenv().WokongSys.RainbowMode and "ON" or "OFF")
end)

-- ==========================================
-- HÀM RENDER (VẼ NÚT BẬT TẮT)
-- ==========================================
local currentTab = "Farm"
local searchText = ""
local function clearContent() for _, c in ipairs(Content:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end end

local function createToggle(key, value)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -10, 0, 26); row.BackgroundColor3 = Color3.fromRGB(29, 17, 23); row.Parent = Content
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -70, 1, 0); label.Position = UDim2.new(0, 8, 0, 0); label.BackgroundTransparency = 1
    label.Text = key; label.TextColor3 = Color3.fromRGB(220, 220, 230); label.Font = Enum.Font.Gotham
    label.TextSize = 12; label.TextXAlignment = Enum.TextXAlignment.Left; label.Parent = row
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 52, 0, 20); btn.Position = UDim2.new(1, -58, 0.5, -10)
    btn.BackgroundColor3 = value and Color3.fromRGB(175, 35, 48) or Color3.fromRGB(65, 35, 43)
    btn.Text = value and "ON" or "OFF"; btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold; btn.TextSize = 11; btn.Parent = row
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    
    btn.MouseButton1Click:Connect(function()
        getgenv().Config[key] = not getgenv().Config[key]
        local v = getgenv().Config[key]
        btn.Text = v and "ON" or "OFF"
        btn.BackgroundColor3 = v and Color3.fromRGB(175, 35, 48) or Color3.fromRGB(65, 35, 43)
        updateStatus()
    end)
end

local function renderTab(tabName)
    clearContent()
    local keysToShow = {}
    if searchText ~= "" then
        for key in pairs(getgenv().Config) do if string.find(string.lower(key), string.lower(searchText)) then table.insert(keysToShow, key) end end
    else
        for _, t in ipairs(TABS) do if t.name == tabName then keysToShow = t.keys; break end end
    end
    for _, key in ipairs(keysToShow) do
        local val = getgenv().Config[key]
        if type(val) == "boolean" then createToggle(key, val) end
    end
    Content.CanvasSize = UDim2.new(0, 0, 0, cl.AbsoluteContentSize.Y + 10)
end

-- Tạo Nút Tab
local tabButtons = {}
for _, t in ipairs(TABS) do
    local tb = Instance.new("TextButton")
    tb.Size = UDim2.new(0, 65, 1, -4); tb.BackgroundColor3 = Color3.fromRGB(42, 24, 30)
    tb.Text = t.name; tb.TextColor3 = Color3.fromRGB(220, 220, 230); tb.Font = Enum.Font.GothamBold
    tb.TextSize = 11; tb.Parent = TabBar
    Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 5)
    
    tb.MouseButton1Click:Connect(function()
        for _, b in ipairs(tabButtons) do b.BackgroundColor3 = Color3.fromRGB(42, 24, 30) end
        tb.BackgroundColor3 = Color3.fromRGB(190, 28, 42)
        currentTab = t.name; searchText = ""; Search.Text = ""
        renderTab(currentTab)
    end)
    table.insert(tabButtons, tb)
end
tabButtons[1].BackgroundColor3 = Color3.fromRGB(190, 28, 42)
TabBar.CanvasSize = UDim2.new(0, tl.AbsoluteContentSize.X + 10, 0, 0)

-- Search Box Event
Search:GetPropertyChangedSignal("Text"):Connect(function()
    searchText = Search.Text
    renderTab(currentTab)
end)

-- Update Status
function updateStatus()
    local lvl = getLevel()
    local onCount = 0
    for k, v in pairs(getgenv().Config) do if type(v) == "boolean" and v then onCount = onCount + 1 end end
    Status.Text = string.format("  Lv.%d | Slot %d/%d | Bật %d | Farm: %s | Attack: %s | Lag: %s | Rainbow: %s",
        lvl, tonumber(getgenv().WokongSys.CurrentSlot) or 1, tonumber(getgenv().WokongSys.MaxSlot) or 10, onCount,
        (Farm and Farm.Status or "Idle"), getgenv().Config["Attack"] and "ON" or "OFF",
        getgenv().WokongSys.FixLagMode and "ON" or "OFF", getgenv().WokongSys.RainbowMode and "ON" or "OFF")
end
task.spawn(function() while true do task.wait(2); updateStatus() end end)

-- Minimize / restore through the floating logo (works with mouse and touch).
local minimized = false
local function setMenuVisible(visible)
    minimized = not visible
    Main.Visible = visible
    LogoButton.Visible = not visible
end
MinBtn.Activated:Connect(function()
    setMenuVisible(false)
end)
LogoButton.Activated:Connect(function()
    setMenuVisible(true)
end)
-- The logo inside the open panel also acts as a close/minimize button.
Logo.Activated:Connect(function()
    setMenuVisible(false)
end)

renderTab(currentTab)
updateStatus()
print("[wokongbeta] Red/black UI + standalone Melee/Sword/Gun Attack ready. Custom WOKONG logo asset ID: 130179761525736.")