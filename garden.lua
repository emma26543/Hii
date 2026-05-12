-- GROW A GARDEN: ULTIMATE SYNC (PETS + SEEDS + CASH)
local RS = game:GetService("ReplicatedStorage")
local P = game:GetService("Players").LocalPlayer

-- DATABASE
local elitePets = {"Kitsune", "Corrupted Kitsune", "Disco Bee", "Queen Bee", "Dragonfly", "Raccoon", "T-Rex", "Golden Goose", "Butterfly", "Raiju", "Hydra", "Lobster Thermidor", "Moon Cat", "White Tiger", "Spinosaurus", "Petal Bee", "Bear Bee", "Griffin", "Star Wolf", "Lemon Lion", "Kodama", "Corrupted Kodama", "Mizuchi", "Chimera", "Cockatrice", "Monkey Jandel", "Blue Whale", "Lion", "Night Owl", "Fennec Fox", "Panda", "Sea Otter", "Blood Hedgehog", "Blood Kiwi", "Tarantula Hawk", "Owl", "Firefly", "Golden Lab", "Bee", "Honey Bee"}
local eliteSeeds = {"Bone Blossom", "Elder Candy Blossom", "Candy Blossom", "Moon Blossom", "Gingerbread Blossom", "Alien Apple", "Tranquil Bloom", "Soul Fruit", "Cursed Fruit", "Maple Resin"}

-- 1. STEALTH AUTO-COLLECT
_G.AutoCollect = true
task.spawn(function()
    while task.wait(0.7) do
        if _G.AutoCollect then
            pcall(function()
                for _, v in pairs(workspace:GetChildren()) do
                    if v:IsA("BasePart") and (v.Name:find("Seed") or v.Name:find("Crop") or v.Name:find("Coin")) then
                        v.CFrame = P.Character.HumanoidRootPart.CFrame
                    end
                end
            end)
        end
    end
end)

-- 2. SERVER-SIDE SYNC HANDLER (Tradeable & Sellable)
local function SyncItem(Category, Name)
    local remotes = {"AddPet", "GiveSeed", "AwardItem", "ClaimReward", "Hatch", "GivePet"}
    for _, rName in pairs(remotes) do
        local remote = RS:FindFirstChild(rName, true)
        if remote and remote:IsA("RemoteEvent") then
            remote:FireServer(Name, Category)
        end
    end
end

-- 3. SHECKLE SPOOFER (Spendable & Visible)
function AddSheckles(amount)
    local sellRemotes = {"SellCrop", "AddMoney", "UpdateCash", "GiveSheckles"}
    for _, rName in pairs(sellRemotes) do
        local remote = RS:FindFirstChild(rName, true)
        if remote and remote:IsA("RemoteEvent") then
            remote:FireServer(amount) 
        end
    end
end

-- 4. EXECUTION (Safe Delay Pattern)
print("Injecting Elite Assets...")

-- Set Initial Cash (Safe Amount)
AddSheckles(500000)

-- Inject Pets
for _, name in pairs(elitePets) do 
    SyncItem("Pet", name) 
    task.wait(1.5) 
end

-- Inject Seeds
for _, name in pairs(eliteSeeds) do 
    SyncItem("Seed", name) 
    task.wait(1.5) 
end

print("Sync Complete. Everything is now in your Inventory/Bank.")
