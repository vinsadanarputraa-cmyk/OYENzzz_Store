-- ============================================================
-- OYENzzz STORE - RESTORED & FIXED VERSION (PART 1)
-- ============================================================

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
while not Players.LocalPlayer do task.wait(0.1) end
local LocalPlayer = Players.LocalPlayer

local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ProximityPromptService = game:GetService("ProximityPromptService")

-- ANTI AFK
task.spawn(function()
    pcall(function()
        if getconnections then
            for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
                if conn.Disable then conn:Disable()
                elseif conn.Disconnect then conn:Disconnect() end
            end
        end
    end)
end)

local isFarming = false
local settings = { batchAmount = 10, loopBatch = true, stopIfDead = true }

FarmState = {
    Bag = 0, Cycles = 0, MarshmallowMade = 0, Sold = 0,
    WaterLeft = 0, SugarLeft = 0, GelatinLeft = 0, MoneyMade = 0
}

local shopPos = Vector3.new(510.817, 4.581, 601.048)
local sellPos = shopPos
local ApartmentData = {
    { ID = 1, BuyPos = Vector3.new(1108.82, 10.11, 453.35), KitchenPos = Vector3.new(1142.81, 4.11, 449.94) },
    { ID = 2, BuyPos = Vector3.new(1108.79, 10.11, 424.20), KitchenPos = Vector3.new(1142.80, 4.14, 423.56) },
    { ID = 3, BuyPos = Vector3.new(1018.19, 10.11, 246.44), KitchenPos = Vector3.new(984.11, 4.11, 247.28) },
    { ID = 4, BuyPos = Vector3.new(1018.12, 10.11, 218.03), KitchenPos = Vector3.new(984.15, 4.11, 218.77) },
    { ID = 5, BuyPos = Vector3.new(927.72, 10.11, 72.27), KitchenPos = Vector3.new(926.84, 4.11, 38.49) }
}

local mBags = {
    "Marshmallow", "Marshmellow", "Large Marshmallow Bag", "Large Marshmellow Bag",
    "Medium Marshmallow Bag", "Medium Marshmellow Bag", "Small Marshmallow Bag", "Small Marshmellow Bag"
}

_G.OwnedKitchenPos = nil
local originalGravity = Workspace.Gravity

-- ==========================================
-- HELPER FUNCTIONS
-- ==========================================
local function checkDeathStatus()
    if settings.stopIfDead then
        local char = LocalPlayer.Character
        if not char then return false end
        local hum = char:FindFirstChild("Humanoid")
        if hum and hum.Health <= 0 then return true end
    end
    return false
end

local function countTool(nameOrList)
    local count = 0
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local function checkContainer(container)
        if not container then return end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") then
                if type(nameOrList) == "table" then
                    for _, name in ipairs(nameOrList) do if item.Name == name then count = count + 1 end end
                elseif item.Name == nameOrList then count = count + 1 end
            end
        end
    end
    checkContainer(char); checkContainer(backpack)
    return count
end

local function hasTool(toolName) return countTool(toolName) > 0 end

local function equipTool(toolName)
    local char = LocalPlayer.Character
    if not char then return false end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return false end
    if char:FindFirstChild(toolName) then return true end
    humanoid:UnequipTools(); task.wait(0.05)
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local targetTool = backpack and backpack:FindFirstChild(toolName)
    if targetTool then humanoid:EquipTool(targetTool); task.wait(0.1); return true end
    return false
end

-- ==========================================
-- TELEPORT & MOVEMENT
-- ==========================================
local modifiedParts = {}
local ghostConn = nil

local function startGhostMode()
    if ghostConn then return end
    modifiedParts = {}
    ghostConn = RunService.Heartbeat:Connect(function()
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local hrp = char.HumanoidRootPart
        for _, part in ipairs(hrp:GetTouchingParts()) do
            if part and part:IsA("BasePart") and not part:IsDescendantOf(char) then
                if not modifiedParts[part] then modifiedParts[part] = part.CanCollide end
                part.CanCollide = false
            end
        end
    end)
end

local function stopGhostMode()
    if ghostConn then ghostConn:Disconnect(); ghostConn = nil end
    for part, state in pairs(modifiedParts) do
        if part and part.Parent then part.CanCollide = state end
    end
    modifiedParts = {}
end

local function discreteStepTP(_, endP)
    local stepDistance = 1.5
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return false end
    local hrp = char.HumanoidRootPart
    while isFarming do
        if checkDeathStatus() then return false end
        local dist = (endP - hrp.Position).Magnitude
        if dist <= stepDistance then
            hrp.CFrame = CFrame.new(endP); return true
        else
            hrp.CFrame = CFrame.new(hrp.Position + ((endP - hrp.Position).Unit * stepDistance))
        end
        task.wait(0.07)
    end
    return false
end

local function blinkTeleport(targetPos, isUnderground)
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild('HumanoidRootPart')
    local humanoid = char:FindFirstChild('Humanoid')
    if not hrp or not humanoid then return end
    startGhostMode()
    humanoid.PlatformStand = true; Workspace.Gravity = 0
    if isUnderground then
        discreteStepTP(hrp.Position, Vector3.new(hrp.Position.X, -4, hrp.Position.Z))
        discreteStepTP(hrp.Position, Vector3.new(targetPos.X, -4, targetPos.Z))
    end
    discreteStepTP(hrp.Position, targetPos)
    Workspace.Gravity = originalGravity; humanoid.PlatformStand = false
    stopGhostMode()
end

local function BypassTP(targetPos)
    local bv
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        for _, part in pairs(char:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end
        bv = Instance.new("BodyVelocity"); bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bv.Velocity = Vector3.new(0, 9e9, 0); bv.Parent = char.HumanoidRootPart
    end
    local newChar = nil
    local conn = LocalPlayer.CharacterAdded:Connect(function(c) newChar = c end)
    local t0 = os.clock()
    while not newChar and (os.clock() - t0) < 10 do if not isFarming then break end; task.wait(0.1) end
    if conn then conn:Disconnect() end
    if newChar then
        local newHrp = newChar:WaitForChild("HumanoidRootPart", 10)
        if newHrp then
            task.wait(0.5); newHrp.CFrame = CFrame.new(targetPos)
            local cam = workspace.CurrentCamera
            if cam then cam.CameraType = Enum.CameraType.Custom; cam.CameraSubject = newChar:FindFirstChild("Humanoid") end
        end
        task.wait(1.2)
    else
        if bv then bv:Destroy() end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.CFrame = CFrame.new(targetPos); hrp.AssemblyLinearVelocity = Vector3.new(0,0,0) end
        task.wait(0.3)
    end
end

-- ==========================================
-- FARMING LOGIC
-- ==========================================
local function firePromptAt(pos, maxDist, keyword)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") and obj.Enabled then
            local pPos = obj.Parent and (obj.Parent:IsA("BasePart") and obj.Parent.Position or (obj.Parent:IsA("Attachment") and obj.Parent.WorldPosition))
            if pPos and (pos - pPos).Magnitude <= maxDist then
                local match = true
                if keyword then match = string.find(string.lower(obj.ActionText or ""), string.lower(keyword)) ~= nil end
                local txt = string.lower(obj.ActionText or "")
                if not keyword and (string.find(txt, "lock") or string.find(txt, "open")) then match = false end
                if match then
                    pcall(function() obj.RequiresLineOfSight = false; obj.HoldDuration = 0 end)
                    if fireproximityprompt then pcall(function() fireproximityprompt(obj, 0) end) end
                    pcall(function() obj:InputHoldBegin(); task.wait(0.1); obj:InputHoldEnd() end)
                    return true
                end
            end
        end
    end
    return false
end

local function SetupApartment()
    if _G.OwnedKitchenPos then blinkTeleport(_G.OwnedKitchenPos, false); return true end
    local targetData = nil
    for _, data in ipairs(ApartmentData) do
        if not isFarming then return false end
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("TextLabel") and string.find(string.upper(obj.Text), "VACANT") then
                local gui = obj:FindFirstAncestorOfClass("SurfaceGui") or obj:FindFirstAncestorOfClass("BillboardGui")
                local uiPart = gui and (gui.Adornee or gui.Parent)
                if uiPart and uiPart:IsA("BasePart") and (uiPart.Position - data.BuyPos).Magnitude <= 5 then targetData = data; break end
            end
        end
        if targetData then break end
    end
    if targetData then
        BypassTP(targetData.BuyPos)
        if not isFarming then return false end
        firePromptAt(targetData.BuyPos, 8, "purchase")
        task.wait(2.5)
        _G.OwnedKitchenPos = targetData.KitchenPos
        blinkTeleport(_G.OwnedKitchenPos, false)
        task.wait(1.0)
        return true
    end
    return false
end

local function robustBuy()
    local target = settings.batchAmount
    while isFarming do
        local w = countTool({"Water", "Water23"}); local s = countTool("Sugar Block Bag"); local g = countTool("Gelatin")
        if w >= target and s >= target and g >= target then break end
        if not buffer then isFarming = false; return end
        local rs = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if rs and rs:FindFirstChild("ReliableRemoteEvent") then
            local r = rs.ReliableRemoteEvent
            if w < target then local b = buffer.create(3); buffer.writeu8(b,0,24); buffer.writeu8(b,1,19); buffer.writeu8(b,2,3); r:FireServer(b); task.wait(0.4) end
            if s < target then local b = buffer.create(3); buffer.writeu8(b,0,24); buffer.writeu8(b,1,19); buffer.writeu8(b,2,2); r:FireServer(b); task.wait(0.4) end
            if g < target then local b = buffer.create(3); buffer.writeu8(b,0,24); buffer.writeu8(b,1,19); buffer.writeu8(b,2,1); r:FireServer(b); task.wait(0.4) end
        end
        task.wait(0.5)
    end
end

local function robustPutIngredient(toolList, waitAfter)
    if not isFarming then return false end
    local initialCount = countTool(toolList)
    if initialCount == 0 then return false end
    local targetCount = initialCount - 1
    local attempts = 0
    while isFarming and countTool(toolList) > targetCount and attempts < 20 do
        if checkDeathStatus() then return false end
        if type(toolList) == "table" then for _, n in ipairs(toolList) do if countTool(n) > 0 then equipTool(n); break end end
        else equipTool(toolList) end
        task.wait(0.4)
        firePromptAt(_G.OwnedKitchenPos, 12)
        task.wait(1.5)
        attempts = attempts + 1
    end
    if countTool(toolList) <= targetCount then
        local waitStart = os.clock()
        while isFarming and (os.clock() - waitStart) < waitAfter do task.wait(0.5) end
        return true
    end
    return false
end

local function sellAllBags()
    if not isFarming then return end
    for _, name in ipairs(mBags) do
        if not isFarming then break end
        while hasTool(name) and isFarming do
            equipTool(name); task.wait(0.3)
            firePromptAt(sellPos, 10)
            task.wait(0.4)
            FarmState.Sold = FarmState.Sold + 1
        end
    end
end

local function RunFarm()
    while isFarming do
        if not _G.OwnedKitchenPos then if not SetupApartment() then isFarming = false; break end end
        BypassTP(shopPos)
        robustBuy()
        blinkTeleport(_G.OwnedKitchenPos, false)
        while isFarming and (countTool({"Water", "Water23"}) > 0 and countTool("Sugar Block Bag") > 0 and countTool("Gelatin") > 0) do
            robustPutIngredient({"Water", "Water23"}, 23)
            robustPutIngredient("Sugar Block Bag", 0)
            robustPutIngredient("Gelatin", 47)
            local initMarsh = countTool(mBags); local timeout = 0
            while isFarming and countTool(mBags) <= initMarsh and timeout < 50 do
                equipTool("Empty Bag"); firePromptAt(_G.OwnedKitchenPos, 12); task.wait(0.4); timeout = timeout + 1
            end
            FarmState.Bag = FarmState.Bag + (countTool(mBags) - initMarsh)
            FarmState.Cycles = FarmState.Cycles + 1
        end
        blinkTeleport(sellPos, false)
        sellAllBags()
        task.wait(0.5)
    end
end

-- ============================================================
-- OYENzzz STORE UI - MODERN BLUE EDITION (PART 2)
-- ============================================================
local UI_Target = (gethui and gethui()) or CoreGui or LocalPlayer:WaitForChild("PlayerGui")
if UI_Target:FindFirstChild("OYENzzzStoreUI") then UI_Target["OYENzzzStoreUI"]:Destroy() end

local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local CFG = { W = isMobile and 310 or 430, H = isMobile and 300 or 340, TopH = isMobile and 62 or 72, Pad = isMobile and 14 or 20, TitleSize = isMobile and 18 or 23, SubSize = isMobile and 9 or 10, BtnH = isMobile and 42 or 50, BtnSize = isMobile and 13 or 16, AvaSize = isMobile and 34 or 42, StatusSize= isMobile and 9 or 11, KnobSz = isMobile and 17 or 20 }

local BROWN_1 = Color3.fromRGB(95, 165, 225)
local BROWN_2 = Color3.fromRGB(50, 105, 170)
local BROWN_3 = Color3.fromRGB(25, 60, 110)
local DARK_1  = Color3.fromRGB(7, 14, 25)
local DARK_2  = Color3.fromRGB(12, 22, 38)
local DARK_3  = Color3.fromRGB(18, 34, 55)
local TEXT_1  = Color3.fromRGB(220, 240, 255)
local TEXT_2  = Color3.fromRGB(135, 170, 205)
local LINE    = Color3.fromRGB(32, 65, 110)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OYENzzzStoreUI"; ScreenGui.ResetOnSpawn = false; ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; ScreenGui.IgnoreGuiInset = true; ScreenGui.Parent = UI_Target

local Shadow = Instance.new("Frame")
Shadow.Name = "BlueShadow"; Shadow.BackgroundColor3 = BROWN_2; Shadow.BackgroundTransparency = 0.78; Shadow.BorderSizePixel = 0; Shadow.AnchorPoint = Vector2.new(0.5, 0.5); Shadow.Position = UDim2.new(0.5, 0, 0.5, 7); Shadow.Size = UDim2.new(0, CFG.W, 0, CFG.H); Shadow.ZIndex = 0; Shadow.Parent = ScreenGui
Instance.new("UICorner", Shadow).CornerRadius = UDim.new(0, 22)

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"; MainFrame.BackgroundColor3 = DARK_1; MainFrame.BorderSizePixel = 0; MainFrame.ClipsDescendants = true; MainFrame.AnchorPoint = Vector2.new(0.5, 0.5); MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0); MainFrame.Size = UDim2.new(0, 0, 0, 0); MainFrame.ZIndex = 1; MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 20)
local MainStroke = Instance.new("UIStroke", MainFrame); MainStroke.Color = BROWN_1; MainStroke.Thickness = 1.8; MainStroke.Transparency = 0.22
local BgGrad = Instance.new("UIGradient", MainFrame); BgGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 20, 35)), ColorSequenceKeypoint.new(0.45, DARK_1), ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 12, 22))}); BgGrad.Rotation = 135

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"; TopBar.Size = UDim2.new(1, 0, 0, CFG.TopH); TopBar.BackgroundColor3 = DARK_2; TopBar.BorderSizePixel = 0; TopBar.ZIndex = 2; TopBar.Parent = MainFrame
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 20)
local TopFix = Instance.new("Frame", TopBar); TopFix.Size = UDim2.new(1, 0, 0, 20); TopFix.Position = UDim2.new(0, 0, 1, -20); TopFix.BackgroundColor3 = DARK_2; TopFix.BorderSizePixel = 0; TopFix.ZIndex = 2
local TopLine = Instance.new("Frame", TopBar); TopLine.Size = UDim2.new(1, -CFG.Pad * 2, 0, 1); TopLine.Position = UDim2.new(0, CFG.Pad, 1, -1); TopLine.BackgroundColor3 = BROWN_2; TopLine.BackgroundTransparency = 0.45; TopLine.BorderSizePixel = 0; TopLine.ZIndex = 3

local AvatarFrame = Instance.new("Frame", TopBar)
AvatarFrame.Size = UDim2.new(0, CFG.AvaSize, 0, CFG.AvaSize); AvatarFrame.Position = UDim2.new(0, CFG.Pad, 0, (CFG.TopH - CFG.AvaSize) / 2); AvatarFrame.BackgroundColor3 = DARK_3; AvatarFrame.BorderSizePixel = 0; AvatarFrame.ZIndex = 4
Instance.new("UICorner", AvatarFrame).CornerRadius = UDim.new(1, 0)
local AvaStroke = Instance.new("UIStroke", AvatarFrame); AvaStroke.Color = BROWN_1; AvaStroke.Thickness = 1.5; AvaStroke.Transparency = 0.18
local AvatarImg = Instance.new("ImageLabel", AvatarFrame); AvatarImg.Size = UDim2.new(1, 0, 1, 0); AvatarImg.BackgroundTransparency = 1; AvatarImg.ScaleType = Enum.ScaleType.Crop; AvatarImg.ZIndex = 5
Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)

task.spawn(function()
    local ok, url = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end)
    if ok and url then AvatarImg.Image = url else AvatarImg.Image = "rbxassetid://13278795384" end
end)

local titleX = CFG.Pad + CFG.AvaSize + 11
local TitleLabel = Instance.new("TextLabel", TopBar)
TitleLabel.Size = UDim2.new(0, 190, 0, 27); TitleLabel.Position = UDim2.new(0, titleX, 0, isMobile and 8 or 10); TitleLabel.BackgroundTransparency = 1; TitleLabel.Text = "OYENzzz Store"; TitleLabel.Font = Enum.Font.GothamBlack; TitleLabel.TextSize = CFG.TitleSize; TitleLabel.TextColor3 = TEXT_1; TitleLabel.TextXAlignment = Enum.TextXAlignment.Left; TitleLabel.ZIndex = 4
local TitleGrad = Instance.new("UIGradient", TitleLabel); TitleGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, BROWN_1), ColorSequenceKeypoint.new(0.5, BROWN_2), ColorSequenceKeypoint.new(1, BROWN_3)})

local SubLabel = Instance.new("TextLabel", TopBar)
SubLabel.Size = UDim2.new(0, 210, 0, 15); SubLabel.Position = UDim2.new(0, titleX, 0, isMobile and 34 or 39); SubLabel.BackgroundTransparency = 1; SubLabel.Text = "AUTO FULLY FARM  •  BLUE EDITION"; SubLabel.Font = Enum.Font.GothamMedium; SubLabel.TextSize = CFG.SubSize; SubLabel.TextColor3 = TEXT_2; SubLabel.TextXAlignment = Enum.TextXAlignment.Left; SubLabel.ZIndex = 4

local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.Size = UDim2.new(0, 34, 0, 34); MinBtn.Position = UDim2.new(1, -(CFG.Pad + 34), 0, (CFG.TopH - 34) / 2); MinBtn.BackgroundColor3 = Color3.fromRGB(16, 30, 50); MinBtn.BorderSizePixel = 0; MinBtn.Text = "−"; MinBtn.Font = Enum.Font.GothamBlack; MinBtn.TextSize = 20; MinBtn.TextColor3 = BROWN_1; MinBtn.AutoButtonColor = false; MinBtn.ZIndex = 6
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 10)
local MinStroke = Instance.new("UIStroke", MinBtn); MinStroke.Color = BROWN_2; MinStroke.Thickness = 1; MinStroke.Transparency = 0.35

local ContentFrame = Instance.new("Frame", MainFrame)
ContentFrame.Size = UDim2.new(1, 0, 1, -CFG.TopH); ContentFrame.Position = UDim2.new(0, 0, 0, CFG.TopH); ContentFrame.BackgroundTransparency = 1; ContentFrame.ZIndex = 2

local SectionLabel = Instance.new("TextLabel", ContentFrame)
SectionLabel.Size = UDim2.new(1, -CFG.Pad * 2, 0, 18); SectionLabel.Position = UDim2.new(0, CFG.Pad, 0, 13); SectionLabel.BackgroundTransparency = 1; SectionLabel.Text = "FARM CONTROL"; SectionLabel.Font = Enum.Font.GothamBlack; SectionLabel.TextSize = isMobile and 10 or 11; SectionLabel.TextColor3 = BROWN_1; SectionLabel.TextXAlignment = Enum.TextXAlignment.Left; SectionLabel.ZIndex = 3
local SectionLine = Instance.new("Frame", ContentFrame); SectionLine.Size = UDim2.new(1, -CFG.Pad * 2, 0, 1); SectionLine.Position = UDim2.new(0, CFG.Pad, 0, 36); SectionLine.BackgroundColor3 = LINE; SectionLine.BorderSizePixel = 0; SectionLine.ZIndex = 3

local CashCard = Instance.new("Frame", ContentFrame)
CashCard.Size = UDim2.new(1, -CFG.Pad * 2, 0, 40); CashCard.Position = UDim2.new(0, CFG.Pad, 0, 50); CashCard.BackgroundColor3 = Color3.fromRGB(10, 19, 32); CashCard.BorderSizePixel = 0; CashCard.ZIndex = 3
Instance.new("UICorner", CashCard).CornerRadius = UDim.new(0, 10)
local CashStroke = Instance.new("UIStroke", CashCard); CashStroke.Color = BROWN_2; CashStroke.Transparency = 0.55; CashStroke.Thickness = 1

local CashLabel = Instance.new("TextLabel", CashCard)
CashLabel.Size = UDim2.new(1, -28, 1, 0); CashLabel.Position = UDim2.new(0, 21, 0, 0); CashLabel.BackgroundTransparency = 1; CashLabel.Text = "Cash: $0"; CashLabel.Font = Enum.Font.GothamBlack; CashLabel.TextSize = isMobile and 13 or 15; CashLabel.TextColor3 = Color3.fromRGB(120, 205, 245); CashLabel.TextXAlignment = Enum.TextXAlignment.Left; CashLabel.ZIndex = 4

local StatsCard = Instance.new("Frame", ContentFrame)
StatsCard.Size = UDim2.new(1, -CFG.Pad * 2, 0, 55); StatsCard.Position = UDim2.new(0, CFG.Pad, 0, 100); StatsCard.BackgroundColor3 = Color3.fromRGB(9, 18, 30); StatsCard.BorderSizePixel = 0; StatsCard.ZIndex = 3
Instance.new("UICorner", StatsCard).CornerRadius = UDim.new(0, 10)
local StatsStroke = Instance.new("UIStroke", StatsCard); StatsStroke.Color = LINE; StatsStroke.Transparency = 0.25; StatsStroke.Thickness = 1

local StatsTitle = Instance.new("TextLabel", StatsCard); StatsTitle.Size = UDim2.new(1, -20, 0, 14); StatsTitle.Position = UDim2.new(0, 10, 0, 6); StatsTitle.BackgroundTransparency = 1; StatsTitle.Text = "LIVE FARM STATS"; StatsTitle.Font = Enum.Font.GothamBold; StatsTitle.TextSize = 8; StatsTitle.TextColor3 = BROWN_1; StatsTitle.TextXAlignment = Enum.TextXAlignment.Left; StatsTitle.ZIndex = 4
local FarmStatsLabel = Instance.new("TextLabel", StatsCard); FarmStatsLabel.Size = UDim2.new(1, -20, 0, 15); FarmStatsLabel.Position = UDim2.new(0, 10, 0, 20); FarmStatsLabel.BackgroundTransparency = 1; FarmStatsLabel.Text = "bag: 0 | proses: 0 | terjual: 0"; FarmStatsLabel.Font = Enum.Font.GothamBold; FarmStatsLabel.TextSize = isMobile and 7 or 8; FarmStatsLabel.TextColor3 = TEXT_1; FarmStatsLabel.TextXAlignment = Enum.TextXAlignment.Left; FarmStatsLabel.ZIndex = 4
local FarmStatsLabel2 = Instance.new("TextLabel", StatsCard); FarmStatsLabel2.Size = UDim2.new(1, -20, 0, 14); FarmStatsLabel2.Position = UDim2.new(0, 10, 0, 35); FarmStatsLabel2.BackgroundTransparency = 1; FarmStatsLabel2.Text = "Water: 0 | Sugar: 0 | Gelatin: 0"; FarmStatsLabel2.Font = Enum.Font.Gotham; FarmStatsLabel2.TextSize = isMobile and 7 or 8; FarmStatsLabel2.TextColor3 = TEXT_2; FarmStatsLabel2.TextXAlignment = Enum.TextXAlignment.Left; FarmStatsLabel2.ZIndex = 4

local ActionBtn = Instance.new("TextButton", ContentFrame)
ActionBtn.Size = UDim2.new(1, -CFG.Pad * 2, 0, CFG.BtnH); ActionBtn.Position = UDim2.new(0, CFG.Pad, 0, 165); ActionBtn.BackgroundColor3 = BROWN_2; ActionBtn.BorderSizePixel = 0; ActionBtn.Text = "START FARM"; ActionBtn.Font = Enum.Font.GothamBlack; ActionBtn.TextSize = CFG.BtnSize; ActionBtn.TextColor3 = Color3.fromRGB(255,255,255); ActionBtn.AutoButtonColor = false; ActionBtn.ZIndex = 4
Instance.new("UICorner", ActionBtn).CornerRadius = UDim.new(0, 12)
local bGrad = Instance.new("UIGradient", ActionBtn); bGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, BROWN_1), ColorSequenceKeypoint.new(0.5, BROWN_2), ColorSequenceKeypoint.new(1, BROWN_3)}); bGrad.Rotation = 135

local StatusLabel = Instance.new("TextLabel", ContentFrame)
StatusLabel.Size = UDim2.new(1, -(CFG.Pad + 18), 0, 17); StatusLabel.Position = UDim2.new(0, CFG.Pad + 16, 0, 165 + CFG.BtnH + 7); StatusLabel.BackgroundTransparency = 1; StatusLabel.Text = "Idle | ready to run"; StatusLabel.Font = Enum.Font.GothamMedium; StatusLabel.TextSize = CFG.StatusSize; StatusLabel.TextColor3 = TEXT_2; StatusLabel.TextXAlignment = Enum.TextXAlignment.Left; StatusLabel.ZIndex = 4
local StatusDot = Instance.new("Frame", ContentFrame)
StatusDot.Size = UDim2.new(0, 8, 0, 8); StatusDot.Position = UDim2.new(0, CFG.Pad, 0, 165 + CFG.BtnH + 11); StatusDot.BackgroundColor3 = Color3.fromRGB(55, 80, 110); StatusDot.BorderSizePixel = 0; StatusDot.ZIndex = 4
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

local VerLabel = Instance.new("TextLabel", ContentFrame)
VerLabel.Size = UDim2.new(0, 120, 0, 13); VerLabel.Position = UDim2.new(1, -(CFG.Pad + 120), 1, -15); VerLabel.BackgroundTransparency = 1; VerLabel.Text = "OYENzzz • BLUE UI"; VerLabel.Font = Enum.Font.GothamBold; VerLabel.TextSize = 8; VerLabel.TextColor3 = Color3.fromRGB(55, 95, 140); VerLabel.TextXAlignment = Enum.TextXAlignment.Right; VerLabel.ZIndex = 4

-- FLOATING CAT 🐱
local MENU_BTN_POS = UDim2.new(0, 16, 1, isMobile and -92 or -82)
local MENU_BTN_SIZE = isMobile and UDim2.new(0, 54, 0, 54) or UDim2.new(0, 58, 0, 58)

local HideMenuBtn = Instance.new("TextButton", UI_Target)
HideMenuBtn.Name = "HideMenuBtn"; HideMenuBtn.Size = MENU_BTN_SIZE; HideMenuBtn.Position = MENU_BTN_POS; HideMenuBtn.BackgroundColor3 = DARK_3; HideMenuBtn.BorderSizePixel = 0; HideMenuBtn.Text = "🐱"; HideMenuBtn.Font = Enum.Font.GothamBlack; HideMenuBtn.TextSize = isMobile and 25 or 28; HideMenuBtn.TextColor3 = Color3.fromRGB(255,255,255); HideMenuBtn.AutoButtonColor = false; HideMenuBtn.ZIndex = 50
Instance.new("UICorner", HideMenuBtn).CornerRadius = UDim.new(1, 0)
local HideStroke = Instance.new("UIStroke", HideMenuBtn); HideStroke.Color = BROWN_1; HideStroke.Thickness = 2; HideStroke.Transparency = 0.18
local HideGrad = Instance.new("UIGradient", HideMenuBtn); HideGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, BROWN_1), ColorSequenceKeypoint.new(0.5, BROWN_2), ColorSequenceKeypoint.new(1, BROWN_3)}); HideGrad.Rotation = 135

local ShowMenuButton = Instance.new("TextButton", UI_Target)
ShowMenuButton.Name = "ShowMenuButton"; ShowMenuButton.Size = MENU_BTN_SIZE; ShowMenuButton.Position = MENU_BTN_POS; ShowMenuButton.BackgroundColor3 = BROWN_2; ShowMenuButton.BorderSizePixel = 0; ShowMenuButton.Text = "🐱"; ShowMenuButton.Font = Enum.Font.GothamBlack; ShowMenuButton.TextSize = isMobile and 25 or 28; ShowMenuButton.TextColor3 = Color3.fromRGB(255,255,255); ShowMenuButton.AutoButtonColor = false; ShowMenuButton.Visible = false; ShowMenuButton.ZIndex = 50
Instance.new("UICorner", ShowMenuButton).CornerRadius = UDim.new(1, 0)
local ShowStroke = Instance.new("UIStroke", ShowMenuButton); ShowStroke.Color = Color3.fromRGB(180, 220, 255); ShowStroke.Thickness = 2; ShowStroke.Transparency = 0.15
local ShowGrad = Instance.new("UIGradient", ShowMenuButton); ShowGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, BROWN_1), ColorSequenceKeypoint.new(0.5, BROWN_2), ColorSequenceKeypoint.new(1, BROWN_3)}); ShowGrad.Rotation = 135

local uiAnimating = false
local function animateHide()
    uiAnimating = true
    HideMenuBtn.Visible = false; ScreenGui.Enabled = false
    ShowMenuButton.Visible = true; uiAnimating = false
end
local function animateShow()
    uiAnimating = true
    ShowMenuButton.Visible = false; ScreenGui.Enabled = true
    HideMenuBtn.Visible = true; uiAnimating = false
end

HideMenuBtn.MouseButton1Click:Connect(function() if not uiAnimating then task.spawn(animateHide) end end)
ShowMenuButton.MouseButton1Click:Connect(function() if not uiAnimating then task.spawn(animateShow) end end)

local minimized = false
local fullSize = UDim2.new(0, CFG.W, 0, CFG.H); local miniSize = UDim2.new(0, CFG.W, 0, CFG.TopH)
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    local tw = TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    if minimized then MinBtn.Text = "+"; TweenService:Create(MainFrame, tw, {Size = miniSize}):Play()
    else MinBtn.Text = "−"; TweenService:Create(MainFrame, tw, {Size = fullSize}):Play() end
end)

local draggingUI = false; local dragStart, startPos
TopBar.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then draggingUI = true; dragStart = input.Position; startPos = MainFrame.Position end end)
UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then draggingUI = false end end)
UserInputService.InputChanged:Connect(function(input) if draggingUI and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then local delta = input.Position - dragStart; MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y) end end)

TweenService:Create(MainFrame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = fullSize}):Play()

ActionBtn.MouseButton1Click:Connect(function()
    if isFarming then
        isFarming = false; ActionBtn.Text = "START FARM"; StatusDot.BackgroundColor3 = Color3.fromRGB(55, 80, 110); StatusLabel.Text = "Idle | ready to run"; StatusLabel.TextColor3 = TEXT_2
    else
        isFarming = true; ActionBtn.Text = "STOP FARM"; StatusDot.BackgroundColor3 = BROWN_2; StatusLabel.Text = "Running..."; StatusLabel.TextColor3 = BROWN_1
        task.spawn(RunFarm)
    end
end)

task.spawn(function()
    while true do
        pcall(function()
            local w = countTool({"Water", "Water23"}); local s = countTool("Sugar Block Bag"); local g = countTool("Gelatin")
            FarmStatsLabel.Text = string.format("bag: %d  |  proses: %d  |  terjual: %d", FarmState.Bag, FarmState.MarshmallowMade, FarmState.Sold)
            FarmStatsLabel2.Text = string.format("Water: %d  |  Sugar: %d  |  Gelatin: %d", w, s, g)
        end)
        task.wait(0.5)
    end
end)

print("🔵 OYENzzz Store Restored & Fixed. Blue Edition aktif. 🐱")
