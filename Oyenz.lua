-- FlowAuth LRM compatibility variables
LRM_IsUserPremium=false
LRM_LinkedDiscordID="\048"
LRM_ScriptName="\097\117\116\111\102\117\108\108\121"
LRM_TotalExecutions=0
LRM_SecondsLeft=math.huge
LRM_UserNote="\078\111\116\032\115\112\101\099\105\102\105\101\100"
LRM_ScriptVersion="\048\046\048\046\048\046\049"
LRM_ExecutionTrace="\102\097\049\095\122\120\120\071\079\072\052\086\056\052\052\049\103\120\121\099\056\054\073\053\120\055\053\107"
-- FlowAuth target internal
-- FlowAuth execution lease
do
local environment=(getgenv and getgenv())or _G
local previous=type(environment)=="table" and rawget(environment,"FlowAuth") or nil
if type(previous)=="table" and type(previous.Stop)=="function" then pcall(previous.Stop,previous) end
local active=true
local client={}
local keyedFeatureOrigin="\104\116\116\112\115\058\047\047\102\108\111\119\097\117\116\104\046\110\101\116"
local keyedFeatureGatewayOrigin="\104\116\116\112\115\058\047\047\102\108\111\119\097\117\116\104\046\110\101\116"
local keyedFeatureBusy={}
local function keyedFeatureHash(value)
if type(value)~="string" then return nil end
value=string.lower(value)
if #value~=32 or not string.match(value,"^[a-f0-9]+$") then return nil end
return value
end
function client:GetKeyLink(loaderHash)
loaderHash=keyedFeatureHash(loaderHash)
if not loaderHash then return nil,"invalid_loader_hash" end
return keyedFeatureGatewayOrigin.."/getkey?project_id="..loaderHash
end
function client:RequireKey(loaderHash,key)
if not active then return false,"client_stopped" end
loaderHash=keyedFeatureHash(loaderHash)
if not loaderHash then return false,"invalid_loader_hash" end
local gateway=keyedFeatureGatewayOrigin.."/getkey?project_id="..loaderHash
if type(key)~="string" then return false,"key_required",gateway end
key=string.gsub(key,"^%s*(.-)%s*$","%1")
if #key<1 or #key>512 or string.find(key,"%c") then return false,"invalid_key",gateway end
if keyedFeatureBusy[loaderHash] then return false,"feature_loading",gateway end
keyedFeatureBusy[loaderHash]=true
local url=keyedFeatureOrigin.."/v1/loaders/"..loaderHash..".lua"
local source=nil
for attempt=1,2 do
local ok,value=pcall(game.HttpGet,game,url)
if ok and type(value)=="string" and #value>0 and #value<=262144 and not string.find(string.lower(value),"<html",1,true) then source=value break end
if attempt==1 and type(task)=="table" and type(task.wait)=="function" then task.wait(.15) end
end
url=nil
if not source then keyedFeatureBusy[loaderHash]=nil key=nil return false,"loader_download_failed",gateway end
local compiler=loadstring
if type(compiler)~="function" then keyedFeatureBusy[loaderHash]=nil source=nil key=nil return false,"loadstring_unavailable",gateway end
local feature,compileError=compiler(source,"=FlowAuthKeyedFeature")
source=nil
if not feature then keyedFeatureBusy[loaderHash]=nil key=nil return false,"loader_compile_failed: "..tostring(compileError),gateway end
local callOk,featureResult=xpcall(function()return feature(key)end,function(value)return tostring(value)end)
key=nil
feature=nil
keyedFeatureBusy[loaderHash]=nil
if not callOk then return false,featureResult,gateway end
return true,featureResult,gateway
end
function client:Stop()
active=false
if type(environment)=="table" and rawget(environment,"FlowAuth")==self then
pcall(rawset,environment,"FlowAuth",nil)
end
end
if type(environment)=="table" then pcall(rawset,environment,"FlowAuth",client) end
end
-- FlowAuth payload
--@flowauth:fa1_zxxGOH4V8441gxyc86I5x75k
-- ============================================================
-- OYENzzz STORE - AUTO FULLY GACOR
-- ============================================================

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
while not Players.LocalPlayer do task.wait(0.1) end
local LocalPlayer = Players.LocalPlayer

-- ============================================================
-- BYPASS HYPHON
-- ============================================================
if not filtergc then
    filtergc = function(ftype, filters, returnSingle)
        local results = {}
        for _, obj in pairs(getgc(true)) do
            if type(obj) == "function" then
                local ok, info = pcall(debug.getinfo, obj)
                if ok and info then
                    local match = true
                    if filters.StartLine and info.linedefined ~= filters.StartLine then match = false end
                    if filters.Source and info.source ~= filters.Source then match = false end
                    if match then
                        if returnSingle then return obj end; table.insert(results, obj)
                    end
                end
            end
        end
        if returnSingle then return nil end; return results
    end
end
if not getnilinstances then getnilinstances = function() return {} end end
if not bit32 then bit32 = {} end
if not bit32.bxor then
    bit32.bxor = function(a, b)
        local result, bit = 0, 1
        while a > 0 or b > 0 do
            if (a % 2) ~= (b % 2) then result = result + bit end
            a, b, bit = math.floor(a / 2), math.floor(b / 2), bit * 2
        end
        return result
    end
end

pcall(function()
    local gv = getgenv()
    local function tryFind(name, ln)
        local fn = filtergc("function", { StartLine = ln }, true)
        if type(fn) ~= "function" then fn = (type(fn) == "table" and #fn > 0 and fn[1]) or nil end
        if not fn then local all = filtergc("function", { StartLine = ln })
            if type(all) == "table" and #all > 0 then fn = all[1] end end
        if fn then gv[name] = fn end; return fn
    end
    gv.Hyphon_2102 = tryFind("Hyphon_2102", 2102)
    gv.Hyphon_2247 = tryFind("Hyphon_2247", 2247)
    gv.Hyphon_2846 = tryFind("Hyphon_2846", 2846)
    gv.Hyphon_fake_dec = tryFind("Hyphon_fake_dec", 1097)
    if gv.Hyphon_2102 then
        gv.Hyphon_Encode = debug.getupvalue(gv.Hyphon_2102, 1)
        gv.Hyphon_Decode = debug.getupvalue(gv.Hyphon_2102, 21)
    end
    gv.Hyphon_Script = nil
    pcall(function()
        for _, o in pairs(getnilinstances()) do
            if o:IsA("Script") and o.Name:len() == 32 then gv.Hyphon_Script = o; break end
        end
    end)
    if gv.Hyphon_2102 and gv.Hyphon_2247 and gv.Hyphon_2846 and gv.Hyphon_fake_dec then
        pcall(function()
            local HC = cloneref(game:GetService("MemoryStoreService")):FindFirstChild("Hyphon_Check")
            local RF = debug.getupvalue(gv.Hyphon_2247, 6)
            if HC then local o = hookfunction(HC.FireServer, function(s, ...) return o(s, ...) end) end
            if RF then local o = hookfunction(RF.InvokeServer, function(s, ...)
                local a = table.pack(...)
                if type(a[1]) == "table" and a[1][1] then gv.T1 = a[1][1]; gv.T2 = a[1][2]; gv.T3 = a[1][6]; gv.T4 = a[1][11] end
                return o(s, ...)
            end) end
        end)
        if bit32 and bit32.bxor and gv.Hyphon_Script and checkcaller and getcallingscript then
            pcall(function()
                local o = hookfunction(bit32.bxor, function(a, b)
                    if not checkcaller() and getcallingscript() == gv.Hyphon_Script then return task.wait(9e9) end
                    return o(a, b)
                end)
            end)
        end
    end
    pcall(function()
        for _, Object in pairs(getgc(true)) do
            if typeof(Object) == "table" and typeof(rawget(Object, "Homeless")) == "table" then
                if rawget(Object.Homeless, "MaxDistance") then Object.Homeless.MaxDistance = 9e9 end
            end
        end
    end)
end)
getgenv().HyphonReady = true
getgenv().Emulator_Set = true

-- ==========================================
-- SERVICES
-- ==========================================
pcall(function()
    LocalPlayer.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
end)

local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ProximityPromptService = game:GetService("ProximityPromptService")

local isFarming = false
local startFarmTime = 0

local settings = {
    batchAmount = 10,
    loopBatch = true,
    stopIfDead = true
}

-- ✅ FIX #1: tambah field Bag
FarmState = {
    Bag = 0,
    Cycles = 0,
    MarshmallowMade = 0,
    Sold = 0,
    WaterLeft = 0,
    SugarLeft = 0,
    GelatinLeft = 0,
    BatchProgress = 0,
    MoneyMade = 0,
}

local function FormatTime(Seconds)
    local hours = math.floor(Seconds / 3600)
    local minutes = math.floor((Seconds % 3600) / 60)
    local seconds = math.floor(Seconds % 60)
    return string.format("%02d:%02d:%02d", hours, minutes, seconds)
end

local function GetCommaValue(Number)
    local Formatted = tostring(Number)
    local Replaced
    while true do
        Formatted, Replaced = string.gsub(Formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
        if (Replaced == 0) then break end
    end
    return Formatted
end

local function FormatMoney(amount)
    if amount >= 1e6 then
        return string.format("%.1fM", amount / 1e6)
    elseif amount >= 1e3 then
        return string.format("%.1fK", amount / 1e3)
    else
        return tostring(math.floor(amount))
    end
end

-- ==========================================
-- FUNGSI FARMING
-- ==========================================

local function GetCurrentCashAmount()
    local best = 0

    pcall(function()
        local ls = LocalPlayer:FindFirstChild("leaderstats")
        if ls then
            local c = ls:FindFirstChild("Cash") or ls:FindFirstChild("Money") or ls:FindFirstChild("cash")
            if c then
                local v = tonumber(c.Value)
                if v and v > best then best = v end
            end
        end
    end)

    pcall(function()
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if not pg then return end

        -- ✅ FIX #5 + #6: parsing pintar (support K/M/B)
        local function tryParse(text)
            if type(text) ~= "string" then return 0 end
            if #text > 24 then return 0 end
            if text:find("[<>{}]") then return 0 end
            local suffix = text:match("([KkMmBb])%s*$")
            local cleaned = text:gsub("[^%d%.]", "")
            if #cleaned == 0 or #cleaned > 13 then return 0 end
            local num = tonumber(cleaned) or 0
            if suffix then
                local mult = ({K=1e3, M=1e6, B=1e9})[suffix:upper()] or 1
                num = num * mult
            end
            return math.floor(num)
        end

        local paths = {
            {"Main", "Money", "Amount"},
            {"Main", "Cash", "Amount"},
            {"HUD", "Money", "Amount"},
            {"HUD", "Cash", "Amount"},
            {"Money", "Amount"},
            {"Cash", "Amount"},
        }
        for _, path in ipairs(paths) do
            local obj = pg
            for _, name in ipairs(path) do
                obj = obj and obj:FindFirstChild(name)
            end
            if obj and obj:IsA("TextLabel") then
                local v = tryParse(obj.Text)
                if v > best then best = v end
            end
        end

        for _, gui in ipairs(pg:GetDescendants()) do
            if gui:IsA("TextLabel") and gui.Text and gui.Text:find("%$") then
                local v = tryParse(gui.Text)
                if v > best and v < 1e12 and #gui.Text <= 20 then
                    best = v
                end
            end
        end
    end)

    return best
end

local function getCash()
    return GetCurrentCashAmount()
end

local function GetCurrentCash()
    local n = GetCurrentCashAmount()
    if n > 0 then
        return "$" .. GetCommaValue(n)
    end
    return "N/A"
end

local startCashAmount = 0

local mBags = {
    "Marshmallow", "Marshmellow", "Large Marshmallow Bag", "Large Marshmellow Bag",
    "Medium Marshmallow Bag", "Medium Marshmellow Bag", "Small Marshmallow Bag", "Small Marshmellow Bag"
}

local shopPos = Vector3.new(510.817, 4.581, 601.048)
local sellPos = shopPos

local ApartmentData = {
    { ID = 1, BuyPos = Vector3.new(1108.82, 10.11, 453.35), DoorPos = Vector3.new(1115.17, 10.11, 456.57), KitchenPos = Vector3.new(1142.81, 4.11, 449.94) },
    { ID = 2, BuyPos = Vector3.new(1108.79, 10.11, 424.20), DoorPos = Vector3.new(1114.19, 10.11, 428.26), KitchenPos = Vector3.new(1142.80, 4.14, 423.56) },
    { ID = 3, BuyPos = Vector3.new(1018.19, 10.11, 246.44), DoorPos = Vector3.new(1012.79, 10.11, 242.32), KitchenPos = Vector3.new(984.11, 4.11, 247.28) },
    { ID = 4, BuyPos = Vector3.new(1018.12, 10.11, 218.03), DoorPos = Vector3.new(1012.66, 10.08, 213.73), KitchenPos = Vector3.new(984.15, 4.11, 218.77) },
    { ID = 5, BuyPos = Vector3.new(927.72, 10.11, 72.27), DoorPos = Vector3.new(931.79, 10.11, 67.12), KitchenPos = Vector3.new(926.84, 4.11, 38.49) },
    { ID = 6, BuyPos = Vector3.new(899.17, 10.11, 72.51), DoorPos = Vector3.new(902.99, 10.11, 67.16), KitchenPos = Vector3.new(898.65, 4.11, 38.53) },
    { ID = 7, BuyPos = Vector3.new(1197.11, 3.71, -237.50), DoorPos = Vector3.new(1199.14, 3.71, -243.04), KitchenPos = Vector3.new(1202.15, -2.29, -220.04) },
    { ID = 8, BuyPos = Vector3.new(1196.79, 3.71, -201.87), DoorPos = Vector3.new(1199.00, 3.71, -207.04), KitchenPos = Vector3.new(1202.14, -2.29, -180.56) },
    { ID = 9, BuyPos = Vector3.new(1185.65, 3.71, -207.83), DoorPos = Vector3.new(1183.52, 3.71, -202.90), KitchenPos = Vector3.new(1180.38, -2.29, -188.99) },
    { ID = 10, BuyPos = Vector3.new(1185.42, 3.71, -243.37), DoorPos = Vector3.new(1183.58, 3.71, -238.20), KitchenPos = Vector3.new(1180.41, -2.29, -227.24) }
}

_G.OwnedKitchenPos = nil
_G.OwnedDoorPos = nil
local originalGravity = Workspace.Gravity

task.spawn(function()
    pcall(function()
        if getconnections then
            for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
                if conn.Disable then conn:Disable()
                elseif conn.Disconnect then conn:Disconnect() end
            end
        else
            local vim = game:GetService("VirtualInputManager")
            LocalPlayer.Idled:Connect(function()
                vim:SendKeyEvent(true, Enum.KeyCode.F15, false, game)
                task.wait(0.05)
                vim:SendKeyEvent(false, Enum.KeyCode.F15, false, game)
            end)
        end
    end)
end)

local function makePromptInstant(prompt)
    if prompt:IsA("ProximityPrompt") then
        prompt.HoldDuration = 0
        prompt.RequiresLineOfSight = false
    end
end

for _, obj in ipairs(Workspace:GetDescendants()) do makePromptInstant(obj) end
Workspace.DescendantAdded:Connect(makePromptInstant)
ProximityPromptService.PromptShown:Connect(makePromptInstant)

local function countTool(nameOrList)
    local count = 0
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")

    local function checkContainer(container)
        if not container then return end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") then
                if type(nameOrList) == "table" then
                    for _, name in ipairs(nameOrList) do
                        if item.Name == name then count = count + 1 end
                    end
                elseif item.Name == nameOrList then
                    count = count + 1
                end
            end
        end
    end

    checkContainer(char)
    checkContainer(backpack)
    return count
end

local function hasTool(toolName) return countTool(toolName) > 0 end

local function equipTool(toolName)
    local char = LocalPlayer.Character
    if not char then return false end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return false end

    if char:FindFirstChild(toolName) then return true end
    humanoid:UnequipTools()
    task.wait(0.05)

    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local targetTool = backpack and backpack:FindFirstChild(toolName)

    if targetTool then
        humanoid:EquipTool(targetTool)
        task.wait(0.1)
        return true
    end
    return false
end

local UI_Target = (gethui and gethui()) or CoreGui or LocalPlayer:WaitForChild("PlayerGui")

-- ==========================================
-- FUNGSI TELEPORT & MOVEMENT
-- ==========================================

-- ✅ FIX #11: jangan false positive saat respawn
local function checkDeathStatus()
    if settings.stopIfDead then
        local char = LocalPlayer.Character
        if not char then
            task.wait(0.5)
            char = LocalPlayer.Character
            if not char then return false end
        end
        local hum = char:FindFirstChild("Humanoid")
        if hum and hum.Health <= 0 then return true end
    end
    return false
end

local modifiedParts = {}
local ghostConn = nil

local function startGhostMode()
    if ghostConn then return end
    modifiedParts = {}   -- ✅ FIX #3
    ghostConn = RunService.Heartbeat:Connect(function()
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end

        local hum = char:FindFirstChild("Humanoid")
        if hum and hum.Sit then return end

        local hrp = char.HumanoidRootPart

        local function processNoclipPart(part)
            if not part or not part:IsA("BasePart") or part:IsA("Terrain") then return end
            if part:IsDescendantOf(char) then return end

            if part:IsA("Seat") or part:IsA("VehicleSeat") or part.Name:lower():find("seat") then return end
            local model = part:FindFirstAncestorOfClass("Model")
            if model and (model:FindFirstChildOfClass("VehicleSeat", true) or model:FindFirstChildOfClass("Seat", true)) then
                return
            end

            if not modifiedParts[part] then
                modifiedParts[part] = { CanCollide = part.CanCollide, CanTouch = part.CanTouch }
            end
            part.CanCollide = false
            part.CanTouch = false
        end

        for _, part in ipairs(hrp:GetTouchingParts()) do
            processNoclipPart(part)
        end

        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {char}

        local checkDirs = {
            Vector3.new(0, -4, 0),
            hrp.CFrame.LookVector * 3.5,
            -hrp.CFrame.LookVector * 3.5,
            hrp.CFrame.RightVector * 3.5,
            -hrp.CFrame.RightVector * 3.5
        }
        for _, dir in ipairs(checkDirs) do
            local res = workspace:Raycast(hrp.Position, dir, params)
            if res and res.Instance then
                processNoclipPart(res.Instance)
            end
        end
    end)
end

local function stopGhostMode()
    if ghostConn then ghostConn:Disconnect(); ghostConn = nil end
    for part, state in pairs(modifiedParts) do
        if part and part.Parent then
            part.CanCollide = state.CanCollide
            part.CanTouch = state.CanTouch
        end
    end
    modifiedParts = {}
end

-- ✅ FIX #1 (baru): startP tidak dipakai
-- ✅ PATCH: discreteStepTP dipercepat (versi sedang)
local function discreteStepTP(_, endP)
    local stepDistance = 1.5   -- ✅ Langkah 1.5 stud
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return false end
    local hrp = char.HumanoidRootPart

    while isFarming do
        if checkDeathStatus() then return false end
        local dist = (endP - hrp.Position).Magnitude
        if dist <= stepDistance then
            hrp.CFrame = CFrame.new(endP)
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            return true
        else
            hrp.CFrame = CFrame.new(hrp.Position + ((endP - hrp.Position).Unit * stepDistance))
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end
        task.wait(0.07)   -- ✅ Jeda 0.07 detik
    end
    return false
end

-- ✅ FIX #2 + #10: guard Humanoid nil
local function blinkTeleport(targetPos, isUnderground)
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild('HumanoidRootPart')
    local humanoid = char:FindFirstChild('Humanoid')
    if not hrp or not humanoid then return end

    startGhostMode()
    humanoid.PlatformStand = true
    Workspace.Gravity = 0

    if isUnderground then
        local underY = -4
        discreteStepTP(hrp.Position, Vector3.new(hrp.Position.X, underY, hrp.Position.Z))
        discreteStepTP(hrp.Position, Vector3.new(targetPos.X, underY, targetPos.Z))
        discreteStepTP(hrp.Position, targetPos)
    else
        discreteStepTP(hrp.Position, targetPos)
    end

    Workspace.Gravity = originalGravity
    humanoid.PlatformStand = false

    stopGhostMode()
end

-- ✅ FIX #7: hapus BodyVelocity saat fallback
local function BypassTP(targetPos)
    local bv
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bv.Velocity = Vector3.new(0, 9e9, 0)
        bv.Parent = hrp
    end

    local newChar = nil
    local conn = LocalPlayer.CharacterAdded:Connect(function(c)
        newChar = c
    end)
    local t0 = os.clock()
    while not newChar and (os.clock() - t0) < 10 do
        if not isFarming then break end
        task.wait(0.1)
    end
    if conn then conn:Disconnect() end

    if newChar then
        local newHrp = newChar:WaitForChild("HumanoidRootPart", 10)
        if newHrp then
            task.wait(0.5)
            newHrp.CFrame = CFrame.new(targetPos)
        end
        task.wait(1.2)
    else
        if bv then bv:Destroy() end   -- ✅ FIX #7
        warn("[OYENzzz] BypassTP timeout, fallback teleport langsung")
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = CFrame.new(targetPos)
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end
        task.wait(0.3)
    end
end

-- ✅ FIX #8: hapus semua BodyVelocity liar
local function lockPosition(targetPos)
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")
    if not hrp or not humanoid then return end

    startGhostMode()

    Workspace.Gravity = 0
    humanoid.PlatformStand = true

    for _, child in ipairs(hrp:GetChildren()) do
        if child:IsA("BodyVelocity") then child:Destroy() end
    end

    local bv = Instance.new("BodyVelocity")
    bv.Name = "FarmLock"
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = Vector3.new(0, 0, 0)
    bv.Parent = hrp

    hrp.CFrame = CFrame.new(targetPos)
    hrp.AssemblyLinearVelocity = Vector3.new(0,0,0)
    hrp.Anchored = true
end

local function unlockPosition()
    Workspace.Gravity = originalGravity
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")

    if hrp then
        local bv = hrp:FindFirstChild("FarmLock")
        if bv then bv:Destroy() end
        hrp.Anchored = false
    end
    if humanoid then
        humanoid.PlatformStand = false
    end
    stopGhostMode()
end

-- ==========================================
-- FARMING LOGIC
-- ==========================================
local function matchPromptText(actionText, keyword)
    if not keyword then return true end
    local text = string.lower(actionText or "")
    keyword = string.lower(keyword)
    if keyword == "lock" and string.find(text, "unlock") then return false end
    return string.find(text, keyword) ~= nil
end

local function firePromptAt(pos, maxDist, keyword)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") and obj.Enabled then
            local pPos = obj.Parent and (obj.Parent:IsA("BasePart") and obj.Parent.Position or (obj.Parent:IsA("Attachment") and obj.Parent.WorldPosition))
            
            if pPos and (pos - pPos).Magnitude <= maxDist then
                local match = true
                if keyword then
                    match = matchPromptText(obj.ActionText, keyword)
                end
                
                -- ✅ FILTER PINTU: Jangan fire prompt pintu kalau keyword-nya BUKAN untuk pintu
                local actionLower = string.lower(obj.ActionText or "")
                local isDoorPrompt = string.find(actionLower, "lock") or string.find(actionLower, "unlock") or string.find(actionLower, "open") or string.find(actionLower, "close") or string.find(actionLower, "tutup") or string.find(actionLower, "kunci")
                
                -- Kalau ini prompt pintu, TAPI keyword yang dicari BUKAN untuk pintu, maka SKIP
                if isDoorPrompt and (keyword ~= "lock" and keyword ~= "unlock" and keyword ~= "open" and keyword ~= "close" and keyword ~= "tutup" and keyword ~= "kunci") then
                    match = false
                end

                if match then
                    pcall(function()
                        obj.RequiresLineOfSight = false
                        obj.HoldDuration = 0
                    end)
                    
                    if fireproximityprompt then
                        pcall(function() fireproximityprompt(obj, 0) end)
                    else
                        pcall(function()
                            obj:InputHoldBegin()
                            task.wait(0.05)
                            obj:InputHoldEnd()
                        end)
                    end
                    return true
                end
            end
        end
    end
    return false
end

local function checkPromptExistsAt(pos, maxDist, keyword)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") and obj.Enabled then
            local pPos = obj.Parent and (obj.Parent:IsA("BasePart") and obj.Parent.Position or (obj.Parent:IsA("Attachment") and obj.Parent.WorldPosition))
            if pPos and (pos - pPos).Magnitude <= maxDist then
                if matchPromptText(obj.ActionText, keyword) then
                    return true
                end
            end
        end
    end
    return false
end

local function secureDoor(doorPos)
    if not isFarming then return false end
    
    local maxAttempts = 3
    for i = 1, maxAttempts do
        if not isFarming then return false end
        
        -- 1. Kalau pintu sudah terkunci (muncul "Unlock"), berarti sukses.
        if checkPromptExistsAt(doorPos, 10, "unlock") then 
            print("[OYENzzz] Pintu sudah terkunci!")
            return true 
        end
        
        -- 2. PAKSA TUTUP PINTU DULU
        if checkPromptExistsAt(doorPos, 10, "close") then
            print("[OYENzzz] Menutup pintu...")
            firePromptAt(doorPos, 10, "close")
            task.wait(2.0) -- Tunggu animasi tutup selesai
        elseif checkPromptExistsAt(doorPos, 10, "tutup") then
            print("[OYENzzz] Menutup pintu...")
            firePromptAt(doorPos, 10, "tutup")
            task.wait(2.0)
        end
        
        -- 3. BARU KUNCI PINTU
        if checkPromptExistsAt(doorPos, 10, "lock") then
            print("[OYENzzz] Mengunci pintu...")
            firePromptAt(doorPos, 10, "lock")
            task.wait(2.0) -- Tunggu proses kunci selesai
        elseif checkPromptExistsAt(doorPos, 10, "kunci") then
            print("[OYENzzz] Mengunci pintu...")
            firePromptAt(doorPos, 10, "kunci")
            task.wait(2.0)
        end
    end
    
    -- Kalau gagal, tetap return true agar farming lanjut
    warn("[OYENzzz] Gagal kunci pintu sempurna, tapi lanjut farming.")
    return true 
end

_G.NoApartmentFull = false

-- ✅ FIX #6: cek hasil secureDoor
local function SetupApartment()
    local targetData = nil
    for _, data in ipairs(ApartmentData) do
        if not isFarming then return false end
        local isVacant = false
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("TextLabel") and string.find(string.upper(obj.Text), "VACANT") then
                local gui = obj:FindFirstAncestorOfClass("SurfaceGui") or obj:FindFirstAncestorOfClass("BillboardGui")
                local uiPart = gui and (gui.Adornee or gui.Parent)
                if uiPart and uiPart:IsA("BasePart") and (uiPart.Position - data.BuyPos).Magnitude <= 5 then
                    isVacant = true; break
                end
            end
        end
        if isVacant then targetData = data; break end
    end

    if targetData then
        _G.NoApartmentFull = false
        BypassTP(targetData.BuyPos)
        if not isFarming then return false end
        firePromptAt(targetData.BuyPos, 5, "purchase"); task.wait(1)
        _G.OwnedKitchenPos = targetData.KitchenPos
        _G.OwnedDoorPos = targetData.DoorPos
        blinkTeleport(targetData.DoorPos, false)
        task.wait(0.8)
        local secured = secureDoor(targetData.DoorPos)
        if not secured then
            warn("[OYENzzz] Gagal lock pintu apartment")
            _G.OwnedKitchenPos = nil
            _G.OwnedDoorPos = nil
            return false
        end
        return true
    else
        _G.NoApartmentFull = true
    end

    return false
end

local function robustBuy()
    local target = settings.batchAmount
    while isFarming do
        if checkDeathStatus() then return end
        local wCount = countTool({"Water", "Water23"})
        local sCount = countTool("Sugar Block Bag")
        local gCount = countTool("Gelatin")
        if wCount >= target and sCount >= target and gCount >= target then break end

        if not buffer or not buffer.create then
            warn("[OYENzzz] Executor tidak support buffer, tidak bisa buy")
            isFarming = false
            return
        end

        local rs = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if rs and rs:FindFirstChild("ReliableRemoteEvent") then
            local remote = rs.ReliableRemoteEvent
            if wCount < target then
                local buf = buffer.create(3)
                buffer.writeu8(buf, 0, 24); buffer.writeu8(buf, 1, 19); buffer.writeu8(buf, 2, 3)
                remote:FireServer(buf); task.wait(0.35)
            end
            if sCount < target then
                local buf = buffer.create(3)
                buffer.writeu8(buf, 0, 24); buffer.writeu8(buf, 1, 19); buffer.writeu8(buf, 2, 2)
                remote:FireServer(buf); task.wait(0.35)
            end
            if gCount < target then
                local buf = buffer.create(3)
                buffer.writeu8(buf, 0, 24); buffer.writeu8(buf, 1, 19); buffer.writeu8(buf, 2, 1)
                remote:FireServer(buf); task.wait(0.35)
            end
        end
        task.wait(0.4)
    end
end

-- ✅ FIX #4: target count tetap
local function robustPutIngredient(toolNameOrList, waitTimeAfter, keyword)
    if not isFarming then return false end
    local initialCount = countTool(toolNameOrList)
    if initialCount == 0 then return false end

    local attempts = 0
    local maxAttempts = 30
    local targetCount = initialCount - 1

    while isFarming and countTool(toolNameOrList) > targetCount and attempts < maxAttempts do
        if checkDeathStatus() then return false end
        if type(toolNameOrList) == "table" then
            for _, name in ipairs(toolNameOrList) do
                if countTool(name) > 0 then equipTool(name); break end
            end
        else
            equipTool(toolNameOrList)
        end
        task.wait(0.2)
        firePromptAt(_G.OwnedKitchenPos, 10, keyword)
        task.wait(1.5)   -- ✅ Jeda diperlama biar anti-cheat gak nge-kick
     
        attempts = attempts + 1
    end

    if countTool(toolNameOrList) <= targetCount then
        if waitTimeAfter and waitTimeAfter > 0 then
            local waitStart = os.clock()
            while isFarming and (os.clock() - waitStart) < waitTimeAfter do
                if checkDeathStatus() then return false end
                task.wait(0.5)
            end
        end
        return true
    end
    return false
end

local function CookAndPackRobust(currentBatchNum)
    if not isFarming then return end
    local wSuccess = robustPutIngredient({"Water", "Water23"}, 23, nil)
if not wSuccess then return end
robustPutIngredient("Sugar Block Bag", 0, nil)
robustPutIngredient("Gelatin", 47, nil)

    if not isFarming then return end

    local initialMarshmallows = countTool(mBags)
    local timeout = 0

    while isFarming and countTool(mBags) <= initialMarshmallows and timeout < 100 do
        if checkDeathStatus() then return end
        equipTool("Empty Bag")
        firePromptAt(_G.OwnedKitchenPos, 12, keyword)   -- ✅ 8 diganti 12
        task.wait(0.3)
        timeout = timeout + 1
    end

    -- ✅ FIX #1: sinkronkan Bag
    local made = countTool(mBags) - initialMarshmallows
    if made > 0 then
        FarmState.MarshmallowMade = FarmState.MarshmallowMade + made
        FarmState.Bag = FarmState.Bag + made
    end

    if isFarming and countTool({"Water", "Water23"}) > 0 then equipTool("Water") end
end

-- ✅ FIX #5: cek isFarming di awal for
local function sellAllBags()
    if not isFarming then return end

    for _, name in ipairs(mBags) do
        if not isFarming then break end
        while hasTool(name) and isFarming do
            if checkDeathStatus() then
                isFarming = false
                break
            end

            equipTool(name)
            task.wait(0.25)

            local char = LocalPlayer.Character

            if char and char:FindFirstChild(name) then
                firePromptAt(sellPos, 8)
                task.wait(0.4)
                FarmState.Sold = FarmState.Sold + 1
            else
                task.wait(0.2)
            end
        end
    end
    task.wait(0.4)
end

local function RunFarm()
    local isFirstRun = true
    while isFarming do
        if isFirstRun then
            BypassTP(shopPos)
            isFirstRun = false
        end

        robustBuy()
        if not isFarming then break end
        blinkTeleport(_G.OwnedKitchenPos, true)
        if not isFarming then break end

        lockPosition(_G.OwnedKitchenPos)

        local batchCounter = 1
        while isFarming and (countTool({"Water", "Water23"}) > 0 and countTool("Sugar Block Bag") > 0 and countTool("Gelatin") > 0) do
            if checkDeathStatus() then isFarming = false break end
            CookAndPackRobust(batchCounter)
            FarmState.Cycles = FarmState.Cycles + 1
            FarmState.BatchProgress = batchCounter
            batchCounter = batchCounter + 1
        end

        unlockPosition()

        if not isFarming then break end

        blinkTeleport(shopPos, true)
        lockPosition(shopPos)
        sellAllBags()
        unlockPosition()

        if not settings.loopBatch then break end
    end
    unlockPosition()
end
-- ============================================================
-- OYENzzz STORE UI - MODERN BLUE EDITION
-- ============================================================
if UI_Target:FindFirstChild("OYENzzzStoreUI") then
    UI_Target["OYENzzzStoreUI"]:Destroy()
end
if UI_Target:FindFirstChild("HideMenuBtn") then
    UI_Target["HideMenuBtn"]:Destroy()
end
if UI_Target:FindFirstChild("ShowMenuButton") then
    UI_Target["ShowMenuButton"]:Destroy()
end

local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local CFG = {
    W         = isMobile and 310 or 430,
    H         = isMobile and 300 or 340,
    TopH      = isMobile and 62 or 72,
    Pad       = isMobile and 14 or 20,
    TitleSize = isMobile and 18 or 23,
    SubSize   = isMobile and 9 or 10,
    BtnH      = isMobile and 42 or 50,
    BtnSize   = isMobile and 13 or 16,
    AvaSize   = isMobile and 34 or 42,
    StatusSize= isMobile and 9 or 11,
    KnobSz    = isMobile and 17 or 20,
}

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
ScreenGui.Name = "OYENzzzStoreUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = UI_Target

local Shadow = Instance.new("Frame")
Shadow.Name = "BlueShadow"
Shadow.BackgroundColor3 = Color3.fromRGB(50, 105, 170)
Shadow.BackgroundTransparency = 0.78
Shadow.BorderSizePixel = 0
Shadow.AnchorPoint = Vector2.new(0.5, 0.5)
Shadow.Position = UDim2.new(0.5, 0, 0.5, 7)
Shadow.Size = UDim2.new(0, CFG.W, 0, CFG.H)
Shadow.ZIndex = 0
Shadow.Parent = ScreenGui

local ShadowCorner = Instance.new("UICorner")
ShadowCorner.CornerRadius = UDim.new(0, 22)
ShadowCorner.Parent = Shadow

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.BackgroundColor3 = DARK_1
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 0, 0, 0)
MainFrame.ZIndex = 1
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 20)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = BROWN_1
MainStroke.Thickness = 1.8
MainStroke.Transparency = 0.22
MainStroke.Parent = MainFrame

local BgGrad = Instance.new("UIGradient")
BgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 20, 35)),
    ColorSequenceKeypoint.new(0.45, DARK_1),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 12, 22)),
})
BgGrad.Rotation = 135
BgGrad.Parent = MainFrame

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, CFG.TopH)
TopBar.BackgroundColor3 = DARK_2
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 2
TopBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 20)
TopCorner.Parent = TopBar

local TopFix = Instance.new("Frame")
TopFix.Size = UDim2.new(1, 0, 0, 20)
TopFix.Position = UDim2.new(0, 0, 1, -20)
TopFix.BackgroundColor3 = DARK_2
TopFix.BorderSizePixel = 0
TopFix.ZIndex = 2
TopFix.Parent = TopBar

local TopLine = Instance.new("Frame")
TopLine.Size = UDim2.new(1, -CFG.Pad * 2, 0, 1)
TopLine.Position = UDim2.new(0, CFG.Pad, 1, -1)
TopLine.BackgroundColor3 = BROWN_2
TopLine.BackgroundTransparency = 0.45
TopLine.BorderSizePixel = 0
TopLine.ZIndex = 3
TopLine.Parent = TopBar

local AvatarFrame = Instance.new("Frame")
AvatarFrame.Size = UDim2.new(0, CFG.AvaSize, 0, CFG.AvaSize)
AvatarFrame.Position = UDim2.new(0, CFG.Pad, 0, (CFG.TopH - CFG.AvaSize) / 2)
AvatarFrame.BackgroundColor3 = DARK_3
AvatarFrame.BorderSizePixel = 0
AvatarFrame.ZIndex = 4
AvatarFrame.Parent = TopBar

local AvaCorner = Instance.new("UICorner")
AvaCorner.CornerRadius = UDim.new(1, 0)
AvaCorner.Parent = AvatarFrame

local AvaStroke = Instance.new("UIStroke")
AvaStroke.Color = BROWN_1
AvaStroke.Thickness = 1.5
AvaStroke.Transparency = 0.18
AvaStroke.Parent = AvatarFrame

local AvatarImg = Instance.new("ImageLabel")
AvatarImg.Size = UDim2.new(1, 0, 1, 0)
AvatarImg.BackgroundTransparency = 1
AvatarImg.Image = ""
AvatarImg.ScaleType = Enum.ScaleType.Crop
AvatarImg.ZIndex = 5
AvatarImg.Parent = AvatarFrame

local AvaImgCorner = Instance.new("UICorner")
AvaImgCorner.CornerRadius = UDim.new(1, 0)
AvaImgCorner.Parent = AvatarImg

task.spawn(function()
    local success = false
    for attempt = 1, 5 do
        if success then break end
        local ok, url = pcall(function()
            return Players:GetUserThumbnailAsync(
                LocalPlayer.UserId,
                Enum.ThumbnailType.HeadShot,
                Enum.ThumbnailSize.Size100x100
            )
        end)
        if ok and url and url ~= "" then
            AvatarImg.Image = url
            success = true
        else
            task.wait(0.5 + attempt * 0.3)
        end
    end
    if not success then
        AvatarImg.Image = "rbxassetid://13278795384"
    end
end)

local titleX = CFG.Pad + CFG.AvaSize + 11

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 190, 0, 27)
TitleLabel.Position = UDim2.new(0, titleX, 0, isMobile and 8 or 10)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "OYENzzz Store"
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.TextSize = CFG.TitleSize
TitleLabel.TextColor3 = TEXT_1
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 4
TitleLabel.Parent = TopBar

local TitleGrad = Instance.new("UIGradient")
TitleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, BROWN_1),
    ColorSequenceKeypoint.new(0.5, BROWN_2),
    ColorSequenceKeypoint.new(1, BROWN_3),
})
TitleGrad.Parent = TitleLabel

local SubLabel = Instance.new("TextLabel")
SubLabel.Size = UDim2.new(0, 210, 0, 15)
SubLabel.Position = UDim2.new(0, titleX, 0, isMobile and 34 or 39)
SubLabel.BackgroundTransparency = 1
SubLabel.Text = "AUTO FULLY FARM  •  BLUE EDITION"
SubLabel.Font = Enum.Font.GothamMedium
SubLabel.TextSize = CFG.SubSize
SubLabel.TextColor3 = TEXT_2
SubLabel.TextXAlignment = Enum.TextXAlignment.Left
SubLabel.ZIndex = 4
SubLabel.Parent = TopBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 34, 0, 34)
MinBtn.Position = UDim2.new(1, -(CFG.Pad + 34), 0, (CFG.TopH - 34) / 2)
MinBtn.BackgroundColor3 = Color3.fromRGB(16, 30, 50)
MinBtn.BorderSizePixel = 0
MinBtn.Text = "−"
MinBtn.Font = Enum.Font.GothamBlack
MinBtn.TextSize = 20
MinBtn.TextColor3 = BROWN_1
MinBtn.AutoButtonColor = false
MinBtn.ZIndex = 6
MinBtn.Parent = TopBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 10)
MinCorner.Parent = MinBtn

local MinStroke = Instance.new("UIStroke")
MinStroke.Color = BROWN_2
MinStroke.Thickness = 1
MinStroke.Transparency = 0.35
MinStroke.Parent = MinBtn

MinBtn.MouseEnter:Connect(function()
    TweenService:Create(MinBtn, TweenInfo.new(0.12), {
        BackgroundColor3 = BROWN_2,
        TextColor3 = Color3.fromRGB(255,255,255)
    }):Play()
end)

MinBtn.MouseLeave:Connect(function()
    TweenService:Create(MinBtn, TweenInfo.new(0.12), {
        BackgroundColor3 = Color3.fromRGB(16,30,50),
        TextColor3 = BROWN_1
    }):Play()
end)

local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, 0, 1, -CFG.TopH)
ContentFrame.Position = UDim2.new(0, 0, 0, CFG.TopH)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ZIndex = 2
ContentFrame.Parent = MainFrame

local SectionLabel = Instance.new("TextLabel")
SectionLabel.Size = UDim2.new(1, -CFG.Pad * 2, 0, 18)
SectionLabel.Position = UDim2.new(0, CFG.Pad, 0, 13)
SectionLabel.BackgroundTransparency = 1
SectionLabel.Text = "FARM CONTROL"
SectionLabel.Font = Enum.Font.GothamBlack
SectionLabel.TextSize = isMobile and 10 or 11
SectionLabel.TextColor3 = BROWN_1
SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
SectionLabel.ZIndex = 3
SectionLabel.Parent = ContentFrame

local SectionLine = Instance.new("Frame")
SectionLine.Size = UDim2.new(1, -CFG.Pad * 2, 0, 1)
SectionLine.Position = UDim2.new(0, CFG.Pad, 0, 36)
SectionLine.BackgroundColor3 = LINE
SectionLine.BorderSizePixel = 0
SectionLine.ZIndex = 3
SectionLine.Parent = ContentFrame

local BuyLabel = Instance.new("TextLabel")
BuyLabel.Size = UDim2.new(0.6, 0, 0, 18)
BuyLabel.Position = UDim2.new(0, CFG.Pad, 0, 47)
BuyLabel.BackgroundTransparency = 1
BuyLabel.Text = "BUY AMOUNT"
BuyLabel.Font = Enum.Font.GothamBold
BuyLabel.TextSize = 9
BuyLabel.TextColor3 = TEXT_2
BuyLabel.TextXAlignment = Enum.TextXAlignment.Left
BuyLabel.ZIndex = 3
BuyLabel.Parent = ContentFrame

local BuyValueLabel = Instance.new("TextLabel")
BuyValueLabel.Size = UDim2.new(0, 48, 0, 20)
BuyValueLabel.Position = UDim2.new(1, -(CFG.Pad + 48), 0, 45)
BuyValueLabel.BackgroundColor3 = Color3.fromRGB(15, 28, 48)
BuyValueLabel.BorderSizePixel = 0
BuyValueLabel.Text = tostring(settings.batchAmount)
BuyValueLabel.Font = Enum.Font.GothamBlack
BuyValueLabel.TextSize = 11
BuyValueLabel.TextColor3 = BROWN_1
BuyValueLabel.TextXAlignment = Enum.TextXAlignment.Center
BuyValueLabel.ZIndex = 4
BuyValueLabel.Parent = ContentFrame

local BuyValueCorner = Instance.new("UICorner")
BuyValueCorner.CornerRadius = UDim.new(0, 7)
BuyValueCorner.Parent = BuyValueLabel

local SliderTrack = Instance.new("Frame")
SliderTrack.Size = UDim2.new(1, -CFG.Pad * 2, 0, 7)
SliderTrack.Position = UDim2.new(0, CFG.Pad, 0, 76)
SliderTrack.BackgroundColor3 = Color3.fromRGB(12, 24, 42)
SliderTrack.BorderSizePixel = 0
SliderTrack.ZIndex = 3
SliderTrack.Parent = ContentFrame

local TrackCorner = Instance.new("UICorner")
TrackCorner.CornerRadius = UDim.new(1, 0)
TrackCorner.Parent = SliderTrack

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(0, 0, 1, 0)
SliderFill.BackgroundColor3 = BROWN_2
SliderFill.BorderSizePixel = 0
SliderFill.ZIndex = 4
SliderFill.Parent = SliderTrack

local FillCorner = Instance.new("UICorner")
FillCorner.CornerRadius = UDim.new(1, 0)
FillCorner.Parent = SliderFill

local FillGrad = Instance.new("UIGradient")
FillGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, BROWN_1),
    ColorSequenceKeypoint.new(0.55, BROWN_2),
    ColorSequenceKeypoint.new(1, BROWN_3),
})
FillGrad.Parent = SliderFill

local SliderKnob = Instance.new("Frame")
SliderKnob.Size = UDim2.new(0, CFG.KnobSz, 0, CFG.KnobSz)
SliderKnob.AnchorPoint = Vector2.new(0.5, 0.5)
SliderKnob.Position = UDim2.new(0, 0, 0.5, 0)
SliderKnob.BackgroundColor3 = Color3.fromRGB(220, 240, 255)
SliderKnob.BorderSizePixel = 0
SliderKnob.ZIndex = 6
SliderKnob.Parent = SliderTrack

local KnobCorner = Instance.new("UICorner")
KnobCorner.CornerRadius = UDim.new(1, 0)
KnobCorner.Parent = SliderKnob

local KnobStroke = Instance.new("UIStroke")
KnobStroke.Color = BROWN_2
KnobStroke.Thickness = 2
KnobStroke.Parent = SliderKnob

local sliderDragging = false

local function setBuy(val)
    val = math.clamp(math.round(val), 1, 50)
    settings.batchAmount = val
    BuyValueLabel.Text = tostring(val)
    local pct = (val - 1) / 49
    SliderFill.Size = UDim2.new(pct, 0, 1, 0)
    SliderKnob.Position = UDim2.new(pct, 0, 0.5, 0)
end

setBuy(settings.batchAmount)

SliderTrack.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        sliderDragging = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        sliderDragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if sliderDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local trackPos = SliderTrack.AbsolutePosition.X
        local trackSize = SliderTrack.AbsoluteSize.X
        if trackSize > 0 then
            local relX = math.clamp(input.Position.X - trackPos, 0, trackSize)
            setBuy(math.round(1 + (relX / trackSize) * 49))
        end
    end
end)

local CashCard = Instance.new("Frame")
CashCard.Size = UDim2.new(1, -CFG.Pad * 2, 0, 40)
CashCard.Position = UDim2.new(0, CFG.Pad, 0, 95)
CashCard.BackgroundColor3 = Color3.fromRGB(10, 19, 32)
CashCard.BorderSizePixel = 0
CashCard.ZIndex = 3
CashCard.Parent = ContentFrame

local CashCorner = Instance.new("UICorner")
CashCorner.CornerRadius = UDim.new(0, 10)
CashCorner.Parent = CashCard

local CashStroke = Instance.new("UIStroke")
CashStroke.Color = Color3.fromRGB(50, 105, 170)
CashStroke.Transparency = 0.55
CashStroke.Thickness = 1
CashStroke.Parent = CashCard

local CashAccent = Instance.new("Frame")
CashAccent.Size = UDim2.new(0, 4, 1, -12)
CashAccent.Position = UDim2.new(0, 7, 0, 6)
CashAccent.BackgroundColor3 = Color3.fromRGB(100, 200, 240)
CashAccent.BorderSizePixel = 0
CashAccent.ZIndex = 4
CashAccent.Parent = CashCard

local CashAccentCorner = Instance.new("UICorner")
CashAccentCorner.CornerRadius = UDim.new(1, 0)
CashAccentCorner.Parent = CashAccent

local CashLabel = Instance.new("TextLabel")
CashLabel.Size = UDim2.new(1, -28, 1, 0)
CashLabel.Position = UDim2.new(0, 21, 0, 0)
CashLabel.BackgroundTransparency = 1
CashLabel.Text = "Cash: $0"
CashLabel.Font = Enum.Font.GothamBlack
CashLabel.TextSize = isMobile and 13 or 15
CashLabel.TextColor3 = Color3.fromRGB(120, 205, 245)
CashLabel.TextXAlignment = Enum.TextXAlignment.Left
CashLabel.ZIndex = 4
CashLabel.Parent = CashCard

local StatsCard = Instance.new("Frame")
StatsCard.Size = UDim2.new(1, -CFG.Pad * 2, 0, 55)
StatsCard.Position = UDim2.new(0, CFG.Pad, 0, 142)
StatsCard.BackgroundColor3 = Color3.fromRGB(9, 18, 30)
StatsCard.BorderSizePixel = 0
StatsCard.ZIndex = 3
StatsCard.Parent = ContentFrame

local StatsCorner = Instance.new("UICorner")
StatsCorner.CornerRadius = UDim.new(0, 10)
StatsCorner.Parent = StatsCard

local StatsStroke = Instance.new("UIStroke")
StatsStroke.Color = LINE
StatsStroke.Transparency = 0.25
StatsStroke.Thickness = 1
StatsStroke.Parent = StatsCard

local StatsTitle = Instance.new("TextLabel")
StatsTitle.Size = UDim2.new(1, -20, 0, 14)
StatsTitle.Position = UDim2.new(0, 10, 0, 6)
StatsTitle.BackgroundTransparency = 1
StatsTitle.Text = "LIVE FARM STATS"
StatsTitle.Font = Enum.Font.GothamBold
StatsTitle.TextSize = 8
StatsTitle.TextColor3 = BROWN_1
StatsTitle.TextXAlignment = Enum.TextXAlignment.Left
StatsTitle.ZIndex = 4
StatsTitle.Parent = StatsCard

local FarmStatsLabel = Instance.new("TextLabel")
FarmStatsLabel.Size = UDim2.new(1, -20, 0, 15)
FarmStatsLabel.Position = UDim2.new(0, 10, 0, 20)
FarmStatsLabel.BackgroundTransparency = 1
FarmStatsLabel.Text = "Cycle: 0  |  Made: 0  |  Sold: 0"
FarmStatsLabel.Font = Enum.Font.GothamBold
FarmStatsLabel.TextSize = isMobile and 7 or 8
FarmStatsLabel.TextColor3 = TEXT_1
FarmStatsLabel.TextXAlignment = Enum.TextXAlignment.Left
FarmStatsLabel.ZIndex = 4
FarmStatsLabel.Parent = StatsCard

local FarmStatsLabel2 = Instance.new("TextLabel")
FarmStatsLabel2.Size = UDim2.new(1, -20, 0, 14)
FarmStatsLabel2.Position = UDim2.new(0, 10, 0, 35)
FarmStatsLabel2.BackgroundTransparency = 1
FarmStatsLabel2.Text = "Water: 0  |  Sugar: 0  |  Gelatin: 0"
FarmStatsLabel2.Font = Enum.Font.Gotham
FarmStatsLabel2.TextSize = isMobile and 7 or 8
FarmStatsLabel2.TextColor3 = TEXT_2
FarmStatsLabel2.TextXAlignment = Enum.TextXAlignment.Left
FarmStatsLabel2.ZIndex = 4
FarmStatsLabel2.Parent = StatsCard

local function makeGradientButton(parent, text, posY)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -CFG.Pad * 2, 0, CFG.BtnH)
    btn.Position = UDim2.new(0, CFG.Pad, 0, posY)
    btn.BackgroundColor3 = BROWN_2
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.Font = Enum.Font.GothamBlack
    btn.TextSize = CFG.BtnSize
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.AutoButtonColor = false
    btn.ZIndex = 4
    btn.Parent = parent

    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 12)
    bCorner.Parent = btn

    local bGrad = Instance.new("UIGradient")
    bGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, BROWN_1),
        ColorSequenceKeypoint.new(0.5, BROWN_2),
        ColorSequenceKeypoint.new(1, BROWN_3),
    })
    bGrad.Rotation = 135
    bGrad.Parent = btn

    local bStroke = Instance.new("UIStroke")
    bStroke.Color = BROWN_1
    bStroke.Thickness = 1.2
    bStroke.Transparency = 0.35
    bStroke.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {
            Size = UDim2.new(1, -CFG.Pad * 2 + 6, 0, CFG.BtnH + 2)
        }):Play()
        bGrad.Rotation = 165
    end)

    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {
            Size = UDim2.new(1, -CFG.Pad * 2, 0, CFG.BtnH)
        }):Play()
        bGrad.Rotation = 135
    end)

    btn.MouseButton1Down:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.08), {
            Size = UDim2.new(1, -CFG.Pad * 2 - 4, 0, CFG.BtnH - 2)
        }):Play()
    end)

    btn.MouseButton1Up:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1, Enum.EasingStyle.Back), {
            Size = UDim2.new(1, -CFG.Pad * 2, 0, CFG.BtnH)
        }):Play()
    end)

    return btn, bGrad
end

local ActionBtn, ActionBtnGrad = makeGradientButton(ContentFrame, "START FARM", 208)

local pulseTween
local function startPulse()
    if pulseTween then
        pcall(function() pulseTween:Cancel() end)
        pulseTween = nil
    end
    pulseTween = TweenService:Create(
        ActionBtnGrad,
        TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        { Rotation = 180 }
    )
    pulseTween:Play()
end

local function stopPulse()
    if pulseTween then
        pcall(function() pulseTween:Cancel() end)
        pulseTween = nil
    end
    ActionBtnGrad.Rotation = 135
end

local statusYpos = 208 + CFG.BtnH + 7

local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, 8, 0, 8)
StatusDot.Position = UDim2.new(0, CFG.Pad, 0, statusYpos + 4)
StatusDot.BackgroundColor3 = Color3.fromRGB(55, 80, 110)
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 4
StatusDot.Parent = ContentFrame

local DotCorner = Instance.new("UICorner")
DotCorner.CornerRadius = UDim.new(1, 0)
DotCorner.Parent = StatusDot

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -(CFG.Pad + 18), 0, 17)
StatusLabel.Position = UDim2.new(0, CFG.Pad + 16, 0, statusYpos)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Idle | ready to run"
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.TextSize = CFG.StatusSize
StatusLabel.TextColor3 = TEXT_2
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.ZIndex = 4
StatusLabel.Parent = ContentFrame

local VerLabel = Instance.new("TextLabel")
VerLabel.Size = UDim2.new(0, 120, 0, 13)
VerLabel.Position = UDim2.new(1, -(CFG.Pad + 120), 1, -15)
VerLabel.BackgroundTransparency = 1
VerLabel.Text = "OYENzzz • BLUE UI"
VerLabel.Font = Enum.Font.GothamBold
VerLabel.TextSize = 8
VerLabel.TextColor3 = Color3.fromRGB(55, 95, 140)
VerLabel.TextXAlignment = Enum.TextXAlignment.Right
VerLabel.ZIndex = 4
VerLabel.Parent = ContentFrame

-- FLOATING CAT 🐱
local MENU_BTN_POS = UDim2.new(0, 16, 1, isMobile and -92 or -82)
local MENU_BTN_SIZE = isMobile and UDim2.new(0, 54, 0, 54) or UDim2.new(0, 58, 0, 58)

local HideMenuBtn = Instance.new("TextButton")
HideMenuBtn.Name = "HideMenuBtn"
HideMenuBtn.Size = MENU_BTN_SIZE
HideMenuBtn.Position = MENU_BTN_POS
HideMenuBtn.BackgroundColor3 = DARK_3
HideMenuBtn.BorderSizePixel = 0
HideMenuBtn.Text = "🐱"
HideMenuBtn.Font = Enum.Font.GothamBlack
HideMenuBtn.TextSize = isMobile and 25 or 28
HideMenuBtn.TextColor3 = Color3.fromRGB(255,255,255)
HideMenuBtn.AutoButtonColor = false
HideMenuBtn.ZIndex = 50
HideMenuBtn.Parent = UI_Target

local HideCorner = Instance.new("UICorner")
HideCorner.CornerRadius = UDim.new(1, 0)
HideCorner.Parent = HideMenuBtn

local HideStroke = Instance.new("UIStroke")
HideStroke.Color = BROWN_1
HideStroke.Thickness = 2
HideStroke.Transparency = 0.18
HideStroke.Parent = HideMenuBtn

local HideGrad = Instance.new("UIGradient")
HideGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, BROWN_1),
    ColorSequenceKeypoint.new(0.5, BROWN_2),
    ColorSequenceKeypoint.new(1, BROWN_3),
})
HideGrad.Rotation = 135
HideGrad.Parent = HideMenuBtn

local ShowMenuButton = Instance.new("TextButton")
ShowMenuButton.Name = "ShowMenuButton"
ShowMenuButton.Size = MENU_BTN_SIZE
ShowMenuButton.Position = MENU_BTN_POS
ShowMenuButton.BackgroundColor3 = BROWN_2
ShowMenuButton.BorderSizePixel = 0
ShowMenuButton.Text = "🐱"
ShowMenuButton.Font = Enum.Font.GothamBlack
ShowMenuButton.TextSize = isMobile and 25 or 28
ShowMenuButton.TextColor3 = Color3.fromRGB(255,255,255)
ShowMenuButton.AutoButtonColor = false
ShowMenuButton.Visible = false
ShowMenuButton.ZIndex = 50
ShowMenuButton.Parent = UI_Target

local ShowCorner = Instance.new("UICorner")
ShowCorner.CornerRadius = UDim.new(1, 0)
ShowCorner.Parent = ShowMenuButton

local ShowStroke = Instance.new("UIStroke")
ShowStroke.Color = Color3.fromRGB(180, 220, 255)
ShowStroke.Thickness = 2
ShowStroke.Transparency = 0.15
ShowStroke.Parent = ShowMenuButton

local ShowGrad = Instance.new("UIGradient")
ShowGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, BROWN_1),
    ColorSequenceKeypoint.new(0.5, BROWN_2),
    ColorSequenceKeypoint.new(1, BROWN_3),
})
ShowGrad.Rotation = 135
ShowGrad.Parent = ShowMenuButton

local HOVER_SIZE = isMobile and UDim2.new(0, 62, 0, 62) or UDim2.new(0, 66, 0, 66)
local SHRINK_SIZE = isMobile and UDim2.new(0, 43, 0, 43) or UDim2.new(0, 46, 0, 46)

local function tweenBtn(btn, props, time, style, dir)
    return TweenService:Create(
        btn,
        TweenInfo.new(time or 0.18, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out),
        props
    )
end

HideMenuBtn.MouseEnter:Connect(function()
    tweenBtn(HideMenuBtn, {
        Size = HOVER_SIZE,
        BackgroundColor3 = BROWN_2
    }, 0.15):Play()
    tweenBtn(HideStroke, {Thickness = 2.6, Transparency = 0.03}, 0.15):Play()
end)

HideMenuBtn.MouseLeave:Connect(function()
    tweenBtn(HideMenuBtn, {
        Size = MENU_BTN_SIZE,
        BackgroundColor3 = DARK_3
    }, 0.18):Play()
    tweenBtn(HideStroke, {Thickness = 2, Transparency = 0.18}, 0.18):Play()
end)

ShowMenuButton.MouseEnter:Connect(function()
    tweenBtn(ShowMenuButton, {Size = HOVER_SIZE}, 0.15):Play()
    tweenBtn(ShowStroke, {Thickness = 2.7, Transparency = 0.02}, 0.15):Play()
end)

ShowMenuButton.MouseLeave:Connect(function()
    tweenBtn(ShowMenuButton, {Size = MENU_BTN_SIZE}, 0.18):Play()
    tweenBtn(ShowStroke, {Thickness = 2, Transparency = 0.15}, 0.18):Play()
end)

local showPulseTween
local function startShowPulse()
    if showPulseTween then pcall(function() showPulseTween:Cancel() end) end
    showPulseTween = TweenService:Create(
        ShowStroke,
        TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        {Transparency = 0.6, Thickness = 3}
    )
    showPulseTween:Play()
end

local function stopShowPulse()
    if showPulseTween then
        pcall(function() showPulseTween:Cancel() end)
        showPulseTween = nil
    end
    ShowStroke.Transparency = 0.15
    ShowStroke.Thickness = 2
end

local function animateHide()
    local tw = tweenBtn(HideMenuBtn, {
        Size = SHRINK_SIZE,
        BackgroundTransparency = 0.45
    }, 0.16, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    tw:Play()
    tw.Completed:Wait()

    HideMenuBtn.Visible = false
    HideMenuBtn.BackgroundTransparency = 0
    HideMenuBtn.Size = MENU_BTN_SIZE

    ScreenGui.Enabled = false

    ShowMenuButton.Size = SHRINK_SIZE
    ShowMenuButton.BackgroundTransparency = 0.35
    ShowMenuButton.Visible = true
    tweenBtn(ShowMenuButton, {
        Size = MENU_BTN_SIZE,
        BackgroundTransparency = 0
    }, 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
    startShowPulse()
end

local function animateShow()
    stopShowPulse()

    local tw = tweenBtn(ShowMenuButton, {
        Size = SHRINK_SIZE,
        BackgroundTransparency = 0.35
    }, 0.16, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    tw:Play()
    tw.Completed:Wait()

    ShowMenuButton.Visible = false
    ShowMenuButton.BackgroundTransparency = 0
    ShowMenuButton.Size = MENU_BTN_SIZE

    ScreenGui.Enabled = true

    HideMenuBtn.Size = SHRINK_SIZE
    HideMenuBtn.BackgroundTransparency = 0.35
    HideMenuBtn.Visible = true
    tweenBtn(HideMenuBtn, {
        Size = MENU_BTN_SIZE,
        BackgroundTransparency = 0
    }, 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
end

-- ✅ FIX #8: guard klik cepat
local uiAnimating = false

HideMenuBtn.MouseButton1Click:Connect(function()
    if uiAnimating then return end
    uiAnimating = true
    task.spawn(function()
        animateHide()
        uiAnimating = false
    end)
end)

ShowMenuButton.MouseButton1Click:Connect(function()
    if uiAnimating then return end
    uiAnimating = true
    task.spawn(function()
        animateShow()
        uiAnimating = false
    end)
end)

ActionBtn.MouseButton1Click:Connect(function()
    if isFarming then
        isFarming = false
        ActionBtn.Text = "START FARM"
        StatusDot.BackgroundColor3 = Color3.fromRGB(55, 80, 110)
        StatusDot.BackgroundTransparency = 0
        StatusLabel.Text = "Idle | ready to run"
        StatusLabel.TextColor3 = TEXT_2
        stopPulse()
    else
        isFarming = true
        startFarmTime = os.clock()
        startCashAmount = GetCurrentCashAmount()
        FarmState.MoneyMade = 0
        ActionBtn.Text = "STOP FARM"
        StatusDot.BackgroundColor3 = BROWN_2
        StatusLabel.Text = "Running | South Bronx active"
        StatusLabel.TextColor3 = BROWN_1
        startPulse()

        task.spawn(function()
            while isFarming do
                TweenService:Create(StatusDot,
                    TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
                    {BackgroundTransparency = 0.6}
                ):Play()
                task.wait(0.5)
                TweenService:Create(StatusDot,
                    TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
                    {BackgroundTransparency = 0}
                ):Play()
                task.wait(0.5)
            end
        end)

        task.spawn(function()
            if not _G.OwnedKitchenPos then
                local success = SetupApartment()
                if not success then
                    isFarming = false
                    ActionBtn.Text = "START FARM"
                    StatusDot.BackgroundColor3 = Color3.fromRGB(55, 80, 110)
                    StatusLabel.Text = "No vacant apartment!"
                    StatusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
                    stopPulse()
                    return
                end
            end
            if isFarming then RunFarm() end
        end)
    end
end)

local minimized = false
local fullSize = UDim2.new(0, CFG.W, 0, CFG.H)
local miniSize = UDim2.new(0, CFG.W, 0, CFG.TopH)

Shadow.Size = fullSize
Shadow.Position = UDim2.new(0.5, 0, 0.5, 7)

task.spawn(function()
    while ScreenGui.Parent do
        Shadow.Size = MainFrame.Size
        Shadow.Position = UDim2.new(
            MainFrame.Position.X.Scale,
            MainFrame.Position.X.Offset,
            MainFrame.Position.Y.Scale,
            MainFrame.Position.Y.Offset + 7
        )
        task.wait(0.03)
    end
end)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    local tw = TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    if minimized then
        MinBtn.Text = "+"
        TweenService:Create(MainFrame, tw, {Size = miniSize}):Play()
    else
        MinBtn.Text = "−"
        TweenService:Create(MainFrame, tw, {Size = fullSize}):Play()
    end
end)

local draggingUI = false
local dragStart, startPos

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingUI = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingUI = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingUI and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

TweenService:Create(
    MainFrame,
    TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {Size = fullSize}
):Play()

task.spawn(function()
    while true do
        if not MainFrame.Parent then break end
        TweenService:Create(
            MainStroke,
            TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Transparency = 0.68}
        ):Play()
        task.wait(1.5)
        TweenService:Create(
            MainStroke,
            TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Transparency = 0.16}
        ):Play()
        task.wait(1.5)
    end
end)

-- UPDATE UI LOOP
task.spawn(function()
    while true do
        pcall(function()
            local cash = getCash()
            local w = countTool({"Water", "Water23"})
            local s = countTool("Sugar Block Bag")
            local g = countTool("Gelatin")
            FarmState.WaterLeft = w
            FarmState.SugarLeft = s
            FarmState.GelatinLeft = g

            if isFarming then
                if startCashAmount <= 0 then
                    startCashAmount = cash
                end
                local realMade = cash - startCashAmount
                if realMade >= 0 then
                    FarmState.MoneyMade = realMade
                end
            end

            CashLabel.Text = "Cash: $" .. FormatMoney(cash)
            FarmStatsLabel.Text = string.format(
                "bag: %d  |  proses: %d  |  terjual: %d",
                FarmState.Bag,
                FarmState.MarshmallowMade,
                FarmState.Sold
            )
            FarmStatsLabel2.Text = string.format(
                "Water: %d  |  Sugar: %d  |  Gelatin: %d",
                w, s, g
            )
        end)
        task.wait(0.5)
    end
end)

-- LOADING SOUND
local loadedSound = Instance.new("Sound")
loadedSound.SoundId = "rbxassetid://3769434519"
loadedSound.Volume = 0.0
loadedSound.Parent = workspace
loadedSound:Play()
game:GetService("Debris"):AddItem(loadedSound, 8)

print("🔵 OYENzzz Store loaded. Blue Edition aktif. 🐱")
