print("[ZukaHub -> Mercury] Starting migration...")

-- Step 1: Create the Main Window using Mercury
local Mercury = loadstring(game:HttpGet("https://raw.githubusercontent.com/deeeity/mercury-lib/master/src.lua"))()

-- FIX 1: Increased the window size to better accommodate a two-column layout.
local MainWindow = Mercury:create({
    Name = "Zuka Hub",
    Size = UDim2.fromOffset(750, 500), -- Increased from 600, 400
    Theme = Mercury.Themes.Dark,
    Link = "https://github.com/zukatech"
})

print("[ZukaHub -> Mercury] Main window created.")

-- Step 2: Create the Tabs
local CommandsTab = MainWindow:tab({ Name = "Commands", Icon = "rbxassetid://4483362458" })
local UtilityTab = MainWindow:tab({ Name = "Utilities", Icon = "rbxassetid://4483362458" })
local SettingsTab = MainWindow:tab({ Name = "Hub Settings", Icon = "rbxassetid://4483362458" })

print("[ZukaHub -> Mercury] Tabs created.")

-- Helper function to normalize URLs (no changes needed here)
local function normalizeUrl(url)
    if not url or type(url) ~= "string" then return url end
    if url:find("raw.githubusercontent.com") then return url end
    if url:find("github.com") then
        url = url:gsub("https://github.com/", "https://raw.githubusercontent.com/")
        url = url:gsub("/blob/", "/")
        url = url:gsub("/tree/", "/")
        url = url:gsub("/refs/heads/", "/")
        return url
    end
    if url:find("pastebin.com/") and not url:find("pastebin.com/raw/") then
        return url:gsub("pastebin.com/", "pastebin.com/raw/")
    end
    return url
end

-- Helper function to create buttons safely (no changes needed here)
local function safeButton(section, name, url, successMsg)
    section:button({
        Name = name,
        Callback = function()
            local finalUrl = normalizeUrl(url)
            MainWindow:set_status("Fetching " .. name .. "...")
            local fetchOk, src = pcall(function() return game:HttpGet(finalUrl) end)
            
            if not fetchOk or not src then
                MainWindow:set_status("Error fetching addon.")
                warn("Failed to fetch " .. tostring(name) .. " from " .. tostring(finalUrl))
                return
            end
            
            local func, loadErr = loadstring(src)
            if not func then
                MainWindow:set_status("Error loading addon.")
                warn("Failed to load string for " .. tostring(name) .. ": " .. tostring(loadErr))
                return
            end
            
            local ranOk, runErr = pcall(func)
            if ranOk then
                MainWindow:set_status(successMsg or (name .. " Loaded"))
                print(successMsg or (name .. " Loaded"))
            else
                MainWindow:set_status("Error running addon.")
                warn("Error running " .. tostring(name) .. ": " .. tostring(runErr))
            end
        end
    })
end

-- ============================================================================
-- === COMMANDS TAB (Now with Organized Sections) ===
-- ============================================================================
print("[ZukaHub -> Mercury] Populating Commands tab...")

-- FIX 2: Grouped commands into logical sections for better UI layout and user experience.
local AdminSection = CommandsTab:section({ Name = "Admin & Core" })
safeButton(AdminSection, "Infinite Yield +", "https://raw.githubusercontent.com/zukatechdevelopment-ux/luaprojectse3/refs/heads/main/zukainfiniteyield.lua", "IY Loaded")
safeButton(AdminSection, "Zukas Admin Commands", "https://raw.githubusercontent.com/zukatechdevelopment-ux/thingsandstuff/refs/heads/main/Admin.lua", "Admin Activated")
safeButton(AdminSection, "Dex +", "https://raw.githubusercontent.com/scriptlisenbe-stack/luaprojectse3/refs/heads/main/CustomDex.lua", "Dex Loaded")
safeButton(AdminSection, "S0ulz UI V4 +", "https://raw.githubusercontent.com/zukatechdevelopment-ux/luaprojectse3/refs/heads/main/s0ulzV4.lua", "Admin Activated")
safeButton(AdminSection, "XVC HUB +", "https://pastebin.com/raw/Piw5bqGq", "XVC Loaded")
safeButton(AdminSection, "Internal Executor", "https://raw.githubusercontent.com/InfernusScripts/VSCode/refs/heads/main/VSCode.lua", "GUI Loaded")

local CombatSection = CommandsTab:section({ Name = "Combat" })
safeButton(CombatSection, "pAimbot", "https://raw.githubusercontent.com/zukatechdevelopment-ux/thingsandstuff/refs/heads/main/ZukasAimbot.lua", "Aimbot Started")
safeButton(CombatSection, "Chams (ESP)", "https://raw.githubusercontent.com/zukatech1/customluascripts/refs/heads/main/esp.lua", "ESP Loaded")
safeButton(CombatSection, "SUPER SWORD REACH +", "https://raw.githubusercontent.com/Paul512-max/-Universal-Sword-Script-/refs/heads/main/%F0%9F%93%8C%20Universal%20Sword%20Script%202", "Super Reach Loaded")
safeButton(CombatSection, "SWORD REACH +", "https://raw.githubusercontent.com/Anaszaxo555/Y/refs/heads/main/Y", "Reach Loaded")
safeButton(CombatSection, "Reach Modifier", "https://raw.githubusercontent.com/zukatechdevelopment-ux/luaprojectse3/refs/heads/main/Tool%20Modifier.lua", "Gui Loaded")
safeButton(CombatSection, "Blox Fruits Aura + Auto", "https://rawscripts.net/raw/Arise-Crossover-Speed-Hub-X-33730", "Blox Fruits")
safeButton(CombatSection, "Zombie Attack Auto", "https://raw.githubusercontent.com/evelynnscripts/Evelynn-Hub/refs/heads/main/zombie-attack.lua", "Hub Loaded")
safeButton(CombatSection, "Zombie Game Upd3", "https://raw.githubusercontent.com/osukfcdays/zlfucker/refs/heads/main/.luau", "Zombie GUI Started")

local MovementUtilSection = CommandsTab:section({ Name = "Movement & Utility" })
safeButton(MovementUtilSection, "Fly GUI", "https://raw.githubusercontent.com/396abc/Script/refs/heads/main/FlyR15.lua", "Fly GUI Started")
safeButton(MovementUtilSection, "Wall-Walking", "https://raw.githubusercontent.com/ltseverydayyou/uuuuuuu/main/WallWalk.lua", "Swag Started")
safeButton(MovementUtilSection, "Server Hopper", "https://raw.githubusercontent.com/Pnsdgsa/Script-kids/refs/heads/main/Advanced%20Server%20Hop.lua", "GUI Started..")
safeButton(MovementUtilSection, "Touch Fling GUI", "https://raw.githubusercontent.com/miso517/scirpt/refs/heads/main/main.lua", "Fling GUI Loaded")
safeButton(MovementUtilSection, "Universe Explorer", "https://raw.githubusercontent.com/ltseverydayyou/uuuuuuu/main/Universe%20Viewer", "Explorer Loaded")
safeButton(MovementUtilSection, "Script-Blox Search", "https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/ScriptSearcher", "Script Searcher Loaded")

local MiscSection = CommandsTab:section({ Name = "Misc" })
safeButton(MiscSection, "Player Auto Farmer", "https://raw.githubusercontent.com/zukatechdevelopment-ux/thingsandstuff/refs/heads/main/ragebot.lua", "UI Activated")
safeButton(MiscSection, "Pentesting Remotes", "https://raw.githubusercontent.com/scriptlisenbe-stack/luaprojectse3/refs/heads/main/RemoteEvent_Pentester_OP.txt", "Sigma Loaded")
safeButton(MiscSection, "Ketamine/Spy", "https://raw.githubusercontent.com/InfernusScripts/Ketamine/refs/heads/main/Ketamine.lua", "Cherry Activated")
safeButton(MiscSection, "Copy Console", "https://raw.githubusercontent.com/scriptlisenbe-stack/luaprojectse3/refs/heads/main/consolecopy.lua", "Loaded")

local AiBotsSection = CommandsTab:section({ Name = "AI & Bots" })
safeButton(AiBotsSection, "Working Chat Bypass", "https://raw.githubusercontent.com/shadow62x/catbypass/main/upfix", "Bypass Activated")
safeButton(AiBotsSection, "ShitTalkingBot AI V1", "https://raw.githubusercontent.com/zukatech1/customluascripts/refs/heads/main/Broken.lua", "Bot v1 Loaded")
safeButton(AiBotsSection, "ShitTalkingBot AI V2", "https://raw.githubusercontent.com/theogcheater2020-pixel/luaprojects2/refs/heads/main/chat.lua", "Bot v2 Loaded")


-- ============================================================================
-- === UTILITIES TAB ===
-- ============================================================================

local UtilitySection = UtilityTab:section({ Name = "Utilities" })

print("[ZukaHub -> Mercury] Populating Utilities tab...")
UtilitySection:button({
    Name = "Rejoin Game",
    Callback = function()
        MainWindow:set_status("Rejoining server...")
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, game.Players.LocalPlayer)
    end
})

UtilitySection:button({
    Name = "Exploit Creator",
    Callback = function()
        MainWindow:set_status("Loading Exploit Creator...")
        loadstring(game:HttpGet("https://e-vil.com/anbu/rem.lua"))()
    end
})

-- ============================================================================
-- === HUB SETTINGS TAB ===
-- ============================================================================

local SettingsSection = SettingsTab:section({ Name = "Hub Settings" })

print("[ZukaHub -> Mercury] Populating Hub Settings tab...")
SettingsSection:button({
    Name = "Exit Zuka Hub",
    Callback = function()
        MainWindow.core.AbsoluteObject:Destroy()
        getgenv().ZukaLuaHub = nil
        print("Zuka Hub (Mercury) unloaded and cleaned up.")
    end
})

print("We're so back.")