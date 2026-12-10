-- =================================================================
-- 99 NIGHTS HUB | FULL SYSTEM EDITION V7 (PREMIUM DARK NEON UI)
-- อัปเดต V7:
-- 1. ระบบกินอาหารออโต้ (Auto Eat via RequestConsumeItem)
-- 2. ระบบสตั้นมอนสเตอร์อัตโนมัติระยะ 50 เมตร (ขาเดินอยู่กับที่ ขยับ/โจมตีไม่ได้)
-- 3. ระบบโหมดอมตะ (God Mode ป้องกันตาย + รีเลือดเต็มตลอดเวลา)
-- 4. รวมระบบเดิม V5 ครบถ้วน (เปิดกล่อง Auto, ดึงของตกพื้น, ตัดไม้ 100m, Kill Aura วงแดง)
-- =================================================================

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local CoreGui = game:GetService("CoreGui")
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local function getGuiParent()
    local ok, res = pcall(function()
        return gethui and gethui()
    end)
    if ok and res then return res end
    local okCore = pcall(function()
        local testF = Instance.new("Folder")
        testF.Parent = CoreGui
        testF:Destroy()
    end)
    if okCore then return CoreGui end
    return PlayerGui
end
local TargetGuiParent = getGuiParent()

-- ลบหน้าต่างเก่าและวงออร่าเก่าทั้งหมด
for _, old in ipairs(TargetGuiParent:GetChildren()) do
    if old.Name == "Custom99NightsGUI" or old.Name == "Hub99Nights" or old.Name == "99NightsModernHub" then
        old:Destroy()
    end
end
for _, oldPart in ipairs(workspace:GetChildren()) do
    if oldPart.Name == "KillAuraVisualRing" or oldPart.Name == "StunAuraVisualRing" then
        oldPart:Destroy()
    end
end

-- =================================================================
-- สร้าง ScreenGui หลัก (Modern Dark Glass & Neon UI)
-- =================================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Custom99NightsGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 10000
ScreenGui.Parent = TargetGuiParent

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 355, 0, 455)
MainFrame.Position = UDim2.new(0.5, -177, 0.12, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(70, 145, 255)
MainStroke.Thickness = 2
MainStroke.Transparency = 0.2
MainStroke.Parent = MainFrame

-- แถบหัวข้อด้านบน
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 46)
TopBar.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 12)
TopCorner.Parent = TopBar

local TopGradient = Instance.new("UIGradient")
TopGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 42, 68)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 22, 30))
})
TopGradient.Parent = TopBar

local AccentBadge = Instance.new("Frame")
AccentBadge.Size = UDim2.new(0, 4, 0, 24)
AccentBadge.Position = UDim2.new(0, 12, 0.5, -12)
AccentBadge.BackgroundColor3 = Color3.fromRGB(70, 150, 255)
AccentBadge.BorderSizePixel = 0
AccentBadge.Parent = TopBar

local BadgeCorner = Instance.new("UICorner")
BadgeCorner.CornerRadius = UDim.new(1, 0)
BadgeCorner.Parent = AccentBadge

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(0.75, 0, 0, 22)
TitleText.Position = UDim2.new(0, 24, 0, 5)
TitleText.BackgroundTransparency = 1
TitleText.Text = "99 NIGHTS | PREMIUM HUB"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 15
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TopBar

local SubTitleText = Instance.new("TextLabel")
SubTitleText.Size = UDim2.new(0.75, 0, 0, 14)
SubTitleText.Position = UDim2.new(0, 24, 0, 26)
SubTitleText.BackgroundTransparency = 1
SubTitleText.Text = "V7.0 • God Mode • Stun 50m • Auto Eat"
SubTitleText.TextColor3 = Color3.fromRGB(130, 175, 255)
SubTitleText.Font = Enum.Font.Gotham
SubTitleText.TextSize = 11
SubTitleText.TextXAlignment = Enum.TextXAlignment.Left
SubTitleText.Parent = TopBar

local ToggleMinBtn = Instance.new("TextButton")
ToggleMinBtn.Size = UDim2.new(0, 32, 0, 32)
ToggleMinBtn.Position = UDim2.new(1, -40, 0.5, -16)
ToggleMinBtn.BackgroundColor3 = Color3.fromRGB(225, 65, 75)
ToggleMinBtn.Text = "—"
ToggleMinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleMinBtn.Font = Enum.Font.GothamBold
ToggleMinBtn.TextSize = 14
ToggleMinBtn.Parent = TopBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 8)
MinCorner.Parent = ToggleMinBtn

-- ระบบลากหน้าต่างบนมือถือและคอม
local dragging = false
local dragInput, dragStart, startPos

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

TopBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- =================================================================
-- แถบสลับหน้า 4 แท็บ (ดึงของ / ตัด+ฆ่า / อมตะ+สตั้น+กิน / แคมป์ไฟ)
-- =================================================================
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(0.94, 0, 0, 38)
TabContainer.Position = UDim2.new(0.03, 0, 0, 54)
TabContainer.BackgroundColor3 = Color3.fromRGB(22, 25, 34)
TabContainer.BorderSizePixel = 0
TabContainer.Parent = MainFrame

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 9)
TabCorner.Parent = TabContainer

local TabStroke = Instance.new("UIStroke")
TabStroke.Color = Color3.fromRGB(45, 52, 70)
TabStroke.Thickness = 1
TabStroke.Parent = TabContainer

local BtnTabPull = Instance.new("TextButton")
BtnTabPull.Size = UDim2.new(0.24, 0, 0.82, 0)
BtnTabPull.Position = UDim2.new(0.01, 0, 0.09, 0)
BtnTabPull.BackgroundColor3 = Color3.fromRGB(55, 130, 245)
BtnTabPull.Text = "🧲 ดึงของ"
BtnTabPull.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnTabPull.Font = Enum.Font.GothamBold
BtnTabPull.TextSize = 12
BtnTabPull.Parent = TabContainer

local BtnTabPullC = Instance.new("UICorner")
BtnTabPullC.CornerRadius = UDim.new(0, 7)
BtnTabPullC.Parent = BtnTabPull

local BtnTabCombat = Instance.new("TextButton")
BtnTabCombat.Size = UDim2.new(0.24, 0, 0.82, 0)
BtnTabCombat.Position = UDim2.new(0.256, 0, 0.09, 0)
BtnTabCombat.BackgroundColor3 = Color3.fromRGB(34, 38, 50)
BtnTabCombat.Text = "⚔️ ตัด/ฆ่า"
BtnTabCombat.TextColor3 = Color3.fromRGB(175, 185, 205)
BtnTabCombat.Font = Enum.Font.GothamBold
BtnTabCombat.TextSize = 12
BtnTabCombat.Parent = TabContainer

local BtnTabCombatC = Instance.new("UICorner")
BtnTabCombatC.CornerRadius = UDim.new(0, 7)
BtnTabCombatC.Parent = BtnTabCombat

local BtnTabSurvival = Instance.new("TextButton")
BtnTabSurvival.Size = UDim2.new(0.245, 0, 0.82, 0)
BtnTabSurvival.Position = UDim2.new(0.502, 0, 0.09, 0)
BtnTabSurvival.BackgroundColor3 = Color3.fromRGB(34, 38, 50)
BtnTabSurvival.Text = "🛡️ อมตะ/สตั้น"
BtnTabSurvival.TextColor3 = Color3.fromRGB(175, 185, 205)
BtnTabSurvival.Font = Enum.Font.GothamBold
BtnTabSurvival.TextSize = 12
BtnTabSurvival.Parent = TabContainer

local BtnTabSurvC = Instance.new("UICorner")
BtnTabSurvC.CornerRadius = UDim.new(0, 7)
BtnTabSurvC.Parent = BtnTabSurvival

local BtnTabCamp = Instance.new("TextButton")
BtnTabCamp.Size = UDim2.new(0.238, 0, 0.82, 0)
BtnTabCamp.Position = UDim2.new(0.752, 0, 0.09, 0)
BtnTabCamp.BackgroundColor3 = Color3.fromRGB(34, 38, 50)
BtnTabCamp.Text = "🔥 แคมป์ไฟ"
BtnTabCamp.TextColor3 = Color3.fromRGB(175, 185, 205)
BtnTabCamp.Font = Enum.Font.GothamBold
BtnTabCamp.TextSize = 12
BtnTabCamp.Parent = TabContainer

local BtnTabCampC = Instance.new("UICorner")
BtnTabCampC.CornerRadius = UDim.new(0, 7)
BtnTabCampC.Parent = BtnTabCamp

-- พื้นที่หน้า 1: ดึงของ + เปิดกล่อง Auto
local PagePull = Instance.new("ScrollingFrame")
PagePull.Size = UDim2.new(0.94, 0, 1, -102)
PagePull.Position = UDim2.new(0.03, 0, 0, 98)
PagePull.BackgroundTransparency = 1
PagePull.ScrollBarThickness = 4
PagePull.ScrollBarImageColor3 = Color3.fromRGB(70, 145, 255)
PagePull.CanvasSize = UDim2.new(0, 0, 0, 750)
PagePull.Visible = true
PagePull.Parent = MainFrame

local ListLayoutPull = Instance.new("UIListLayout")
ListLayoutPull.Padding = UDim.new(0, 7)
ListLayoutPull.SortOrder = Enum.SortOrder.LayoutOrder
ListLayoutPull.Parent = PagePull

-- พื้นที่หน้า 2: ตัดไม้ 100 เมตร + Kill Aura วงสีแดง
local PageCombat = Instance.new("ScrollingFrame")
PageCombat.Size = UDim2.new(0.94, 0, 1, -102)
PageCombat.Position = UDim2.new(0.03, 0, 0, 98)
PageCombat.BackgroundTransparency = 1
PageCombat.ScrollBarThickness = 4
PageCombat.ScrollBarImageColor3 = Color3.fromRGB(235, 75, 85)
PageCombat.CanvasSize = UDim2.new(0, 0, 0, 440)
PageCombat.Visible = false
PageCombat.Parent = MainFrame

local ListLayoutCombat = Instance.new("UIListLayout")
ListLayoutCombat.Padding = UDim.new(0, 9)
ListLayoutCombat.SortOrder = Enum.SortOrder.LayoutOrder
ListLayoutCombat.Parent = PageCombat

-- พื้นที่หน้า 3: โหมดอมตะ + สตั้นมอน 50 เมตร + กินอาหารออโต้
local PageSurvival = Instance.new("ScrollingFrame")
PageSurvival.Size = UDim2.new(0.94, 0, 1, -102)
PageSurvival.Position = UDim2.new(0.03, 0, 0, 98)
PageSurvival.BackgroundTransparency = 1
PageSurvival.ScrollBarThickness = 4
PageSurvival.ScrollBarImageColor3 = Color3.fromRGB(75, 210, 140)
PageSurvival.CanvasSize = UDim2.new(0, 0, 0, 460)
PageSurvival.Visible = false
PageSurvival.Parent = MainFrame

local ListLayoutSurvival = Instance.new("UIListLayout")
ListLayoutSurvival.Padding = UDim.new(0, 9)
ListLayoutSurvival.SortOrder = Enum.SortOrder.LayoutOrder
ListLayoutSurvival.Parent = PageSurvival

-- พื้นที่หน้า 4: วาร์ปกองไฟ + เติมไฟ + โต๊ะคราฟ
local PageCamp = Instance.new("ScrollingFrame")
PageCamp.Size = UDim2.new(0.94, 0, 1, -102)
PageCamp.Position = UDim2.new(0.03, 0, 0, 98)
PageCamp.BackgroundTransparency = 1
PageCamp.ScrollBarThickness = 4
PageCamp.ScrollBarImageColor3 = Color3.fromRGB(240, 130, 40)
PageCamp.CanvasSize = UDim2.new(0, 0, 0, 390)
PageCamp.Visible = false
PageCamp.Parent = MainFrame

local ListLayoutCamp = Instance.new("UIListLayout")
ListLayoutCamp.Padding = UDim.new(0, 8)
ListLayoutCamp.SortOrder = Enum.SortOrder.LayoutOrder
ListLayoutCamp.Parent = PageCamp

local activeTabIdx = 1
local function switchTab(idx)
    activeTabIdx = idx
    PagePull.Visible = (idx == 1)
    PageCombat.Visible = (idx == 2)
    PageSurvival.Visible = (idx == 3)
    PageCamp.Visible = (idx == 4)

    BtnTabPull.BackgroundColor3 = (idx == 1) and Color3.fromRGB(55, 130, 245) or Color3.fromRGB(34, 38, 50)
    BtnTabPull.TextColor3 = (idx == 1) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(175, 185, 205)

    BtnTabCombat.BackgroundColor3 = (idx == 2) and Color3.fromRGB(220, 65, 75) or Color3.fromRGB(34, 38, 50)
    BtnTabCombat.TextColor3 = (idx == 2) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(175, 185, 205)

    BtnTabSurvival.BackgroundColor3 = (idx == 3) and Color3.fromRGB(45, 175, 115) or Color3.fromRGB(34, 38, 50)
    BtnTabSurvival.TextColor3 = (idx == 3) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(175, 185, 205)

    BtnTabCamp.BackgroundColor3 = (idx == 4) and Color3.fromRGB(235, 125, 35) or Color3.fromRGB(34, 38, 50)
    BtnTabCamp.TextColor3 = (idx == 4) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(175, 185, 205)
end

BtnTabPull.MouseButton1Click:Connect(function() switchTab(1) end)
BtnTabCombat.MouseButton1Click:Connect(function() switchTab(2) end)
BtnTabSurvival.MouseButton1Click:Connect(function() switchTab(3) end)
BtnTabCamp.MouseButton1Click:Connect(function() switchTab(4) end)

local minimized = false
ToggleMinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    TabContainer.Visible = not minimized
    if minimized then
        PagePull.Visible = false
        PageCombat.Visible = false
        PageSurvival.Visible = false
        PageCamp.Visible = false
        MainFrame.Size = UDim2.new(0, 355, 0, 46)
        ToggleMinBtn.Text = "+"
        ToggleMinBtn.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        switchTab(activeTabIdx)
        MainFrame.Size = UDim2.new(0, 355, 0, 455)
        ToggleMinBtn.Text = "—"
        ToggleMinBtn.BackgroundColor3 = Color3.fromRGB(225, 65, 75)
    end
end)

-- =================================================================
-- ฟังก์ชันกลาง: หาตำแหน่ง MainFire และ Scrapper
-- =================================================================
local function getCampPart(targetType)
    local map = workspace:FindFirstChild("Map")
    local camp = map and map:FindFirstChild("Campground")
    if not camp then return nil end

    local folder = camp:FindFirstChild(targetType)
    if not folder then return nil end

    local bestPart = nil
    for _, desc in ipairs(folder:GetDescendants()) do
        if desc:IsA("BasePart") and (desc:FindFirstChildOfClass("TouchTransmitter") or desc:FindFirstChildOfClass("ProximityPrompt")) then
            bestPart = desc
            break
        end
    end
    if bestPart then return bestPart end

    local children = folder:GetChildren()
    local targetObj = children[11]
    if targetObj then
        if targetObj:IsA("BasePart") then
            return targetObj
        elseif targetObj:IsA("Model") then
            return targetObj.PrimaryPart or targetObj:FindFirstChildWhichIsA("BasePart")
        end
    end

    if folder:IsA("BasePart") then return folder end
    return folder.PrimaryPart or folder:FindFirstChildWhichIsA("BasePart")
end

-- =================================================================
-- ฟังก์ชันกลาง: ดึงของตกพื้นจริง ไม่ลอยกลางอากาศ + กองไฟ/โต๊ะคราฟรับไอเทมปกติ
-- =================================================================
local function dropItemSafely(obj, targetCFrame, targetPart)
    local rayOrigin = targetCFrame.Position + Vector3.new(0, 4, 0)
    local rayDir = Vector3.new(0, -15, 0)
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    local ignoreList = {obj}
    if LocalPlayer.Character then table.insert(ignoreList, LocalPlayer.Character) end
    local itemsFolder = workspace:FindFirstChild("Items")
    if itemsFolder then table.insert(ignoreList, itemsFolder) end
    rayParams.FilterDescendantsInstances = ignoreList

    local finalPos = targetCFrame.Position
    if not targetPart then
        local rayResult = workspace:Raycast(rayOrigin, rayDir, rayParams)
        if rayResult then
            finalPos = rayResult.Position + Vector3.new(0, 0.6, 0)
        end
    else
        finalPos = targetPart.Position + Vector3.new(math.random(-8, 8)/10, 2.2, math.random(-8, 8)/10)
    end

    local finalCF = CFrame.new(finalPos) * (targetCFrame - targetCFrame.Position)

    local function activatePhysics(part)
        part.Anchored = false
        part.CanCollide = true
        part.Massless = false
        part.AssemblyLinearVelocity = Vector3.new(0, -18, 0)
        part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        pcall(function()
            part:SetNetworkOwner(LocalPlayer)
        end)
    end

    local mainPart = nil
    if obj:IsA("BasePart") then
        activatePhysics(obj)
        obj.CFrame = finalCF
        mainPart = obj
    elseif obj:IsA("Model") then
        local parts = obj:GetDescendants()
        for i = 1, #parts do
            if parts[i]:IsA("BasePart") then
                activatePhysics(parts[i])
                if not mainPart then mainPart = parts[i] end
            end
        end
        obj:PivotTo(finalCF)
        mainPart = obj.PrimaryPart or mainPart
    end

    if targetPart and mainPart and typeof(firetouchinterest) == "function" then
        task.spawn(function()
            pcall(function()
                firetouchinterest(mainPart, targetPart, 0)
                task.wait(0.05)
                firetouchinterest(mainPart, targetPart, 1)
            end)
        end)
    end

    return mainPart ~= nil
end

-- =================================================================
-- [หน้า 1] ระบบเปิดกล่อง Auto + ระบบดึงของ
-- =================================================================
local autoOpenChest = false

local ChestCard = Instance.new("Frame")
ChestCard.Size = UDim2.new(0.97, 0, 0, 92)
ChestCard.BackgroundColor3 = Color3.fromRGB(26, 30, 42)
ChestCard.BorderSizePixel = 0
ChestCard.LayoutOrder = -2
ChestCard.Parent = PagePull

local ChestCardC = Instance.new("UICorner")
ChestCardC.CornerRadius = UDim.new(0, 8)
ChestCardC.Parent = ChestCard

local ChestCardStroke = Instance.new("UIStroke")
ChestCardStroke.Color = Color3.fromRGB(235, 175, 45)
ChestCardStroke.Thickness = 1.2
ChestCardStroke.Parent = ChestCard

local OpenAllChestNowBtn = Instance.new("TextButton")
OpenAllChestNowBtn.Size = UDim2.new(0.94, 0, 0, 36)
OpenAllChestNowBtn.Position = UDim2.new(0.03, 0, 0, 8)
OpenAllChestNowBtn.BackgroundColor3 = Color3.fromRGB(220, 155, 30)
OpenAllChestNowBtn.Text = "⚡ เปิดกล่องทุกชนิดในแมพทีเดียว (Instant Open)"
OpenAllChestNowBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenAllChestNowBtn.Font = Enum.Font.GothamBold
OpenAllChestNowBtn.TextSize = 13
OpenAllChestNowBtn.Parent = ChestCard

local OpenNowC = Instance.new("UICorner")
OpenNowC.CornerRadius = UDim.new(0, 6)
OpenNowC.Parent = OpenAllChestNowBtn

local AutoChestToggleBtn = Instance.new("TextButton")
AutoChestToggleBtn.Size = UDim2.new(0.94, 0, 0, 36)
AutoChestToggleBtn.Position = UDim2.new(0.03, 0, 0, 48)
AutoChestToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 52, 68)
AutoChestToggleBtn.Text = "🔄 ออโต้เปิดกล่องทุกชนิด (0.1 วิ): ปิด (OFF)"
AutoChestToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoChestToggleBtn.Font = Enum.Font.GothamBold
AutoChestToggleBtn.TextSize = 13
AutoChestToggleBtn.Parent = ChestCard

local AutoChestC = Instance.new("UICorner")
AutoChestC.CornerRadius = UDim.new(0, 6)
AutoChestC.Parent = AutoChestToggleBtn

local function openAllChestsBurst()
    local remFolder = ReplicatedStorage:FindFirstChild("RemoteEvents")
    local openRemote = remFolder and remFolder:FindFirstChild("RequestOpenItemChest")
    local itemsFolder = workspace:FindFirstChild("Items")
    if not openRemote or not itemsFolder then return 0 end

    local openedCount = 0
    local allItems = itemsFolder:GetChildren()

    for i = 1, #allItems do
        local obj = allItems[i]
        local n = string.lower(obj.Name)
        if string.find(n, "chest") or string.find(n, "crate") or string.find(n, "box") or string.find(n, "safe") then
            openedCount = openedCount + 1
            task.spawn(function()
                pcall(function()
                    local args = { obj }
                    openRemote:FireServer(unpack(args))
                end)
            end)
        end
    end
    return openedCount
end

OpenAllChestNowBtn.MouseButton1Click:Connect(function()
    local count = openAllChestsBurst()
    OpenAllChestNowBtn.Text = "✅ สั่งเปิดกล่องทั้งหมดแล้ว: " .. tostring(count) .. " กล่อง!"
    OpenAllChestNowBtn.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    task.wait(1.2)
    OpenAllChestNowBtn.Text = "⚡ เปิดกล่องทุกชนิดในแมพทีเดียว (Instant Open)"
    OpenAllChestNowBtn.BackgroundColor3 = Color3.fromRGB(220, 155, 30)
end)

AutoChestToggleBtn.MouseButton1Click:Connect(function()
    autoOpenChest = not autoOpenChest
    if autoOpenChest then
        AutoChestToggleBtn.Text = "🟢 ออโต้เปิดกล่องทุกชนิด (0.1 วิ): เปิด (ON)"
        AutoChestToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        AutoChestToggleBtn.Text = "🔄 ออโต้เปิดกล่องทุกชนิด (0.1 วิ): ปิด (OFF)"
        AutoChestToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 52, 68)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        if autoOpenChest then
            pcall(openAllChestsBurst)
        end
    end
end)

local pullDestination = "Player"

local DestToggleBtn = Instance.new("TextButton")
DestToggleBtn.Size = UDim2.new(0.97, 0, 0, 38)
DestToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 115, 225)
DestToggleBtn.Text = "📍 จุดวางของ: ข้างหน้าตัวละคร (ตกพื้นจริง)"
DestToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DestToggleBtn.Font = Enum.Font.GothamBold
DestToggleBtn.TextSize = 13
DestToggleBtn.LayoutOrder = 0
DestToggleBtn.Parent = PagePull

local DestCorner = Instance.new("UICorner")
DestCorner.CornerRadius = UDim.new(0, 7)
DestCorner.Parent = DestToggleBtn

DestToggleBtn.MouseButton1Click:Connect(function()
    if pullDestination == "Player" then
        pullDestination = "Fire"
        DestToggleBtn.Text = "🔥 จุดวางของ: ตกใส่กองไฟ MainFire (เติมไฟทันที)"
        DestToggleBtn.BackgroundColor3 = Color3.fromRGB(225, 110, 30)
    elseif pullDestination == "Fire" then
        pullDestination = "Scrapper"
        DestToggleBtn.Text = "⚙️ จุดวางของ: ตกใส่โต๊ะคราฟ Scrapper (ย่อยทันที)"
        DestToggleBtn.BackgroundColor3 = Color3.fromRGB(135, 85, 205)
    else
        pullDestination = "Player"
        DestToggleBtn.Text = "📍 จุดวางของ: ข้างหน้าตัวละคร (ตกพื้นจริง)"
        DestToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 115, 225)
    end
end)

local function getDropTargetInfo()
    if pullDestination == "Fire" then
        local firePart = getCampPart("MainFire")
        if firePart then
            return firePart.CFrame * CFrame.new(0, 2.2, 0), firePart
        end
    elseif pullDestination == "Scrapper" then
        local scrapPart = getCampPart("Scrapper")
        if scrapPart then
            return scrapPart.CFrame * CFrame.new(0, 2.2, 0), scrapPart
        end
    end

    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        return hrp.CFrame * CFrame.new(0, 0, -5), nil
    end
    return nil, nil
end

local function hasKeyword(str, list)
    for i = 1, #list do
        if string.find(str, list[i]) then
            return true
        end
    end
    return false
end

local foodKeywords = {"food", "meat", "morsel", "steak", "ribs", "carrot", "corn", "pumpkin", "berry", "apple", "cake", "chili", "stew", "sandwich", "chowder", "soup", "pie", "candy", "jelly", "fish", "bread", "water", "cooked"}

local function matchItem(itemName, category)
    local name = string.lower(itemName)
    local isChest = hasKeyword(name, {"chest", "crate", "box", "safe"})

    if category == "Bandage" then
        return hasKeyword(name, {"bandage", "medkit", "med", "heal", "kit", "gauze", "splint", "pill", "syringe", "potion"})
    elseif category == "Gun" then
        return hasKeyword(name, {"gun", "rifle", "pistol", "revolver", "shotgun", "sniper", "smg", "ak", "m4", "glock", "ammo", "bullet", "shell", "mag", "crossbow", "bow", "arrow", "weapon"})
    elseif category == "GoodItems" then
        if hasKeyword(name, {"stick", "twig", "sapling", "log", "lug", "plank", "rock", "stone", "leaf"}) then
            return false
        end
        local goodKeywords = {
            "chest", "crate", "key", "card", "map", "compass", "radio", "flashlight", "lantern", "battery",
            "gun", "rifle", "pistol", "revolver", "shotgun", "ammo", "bullet", "shell", "sword", "spear", "chainsaw", "strong axe", "good axe",
            "bandage", "medkit", "med", "heal", "kit",
            "pelt", "fur", "hide", "wolf", "bear", "alpha", "deer", "rabbit", "diamond", "ruby", "gold", "gem", "crystal", "artifact", "relic", "trophy", "crown", "ring",
            "sack", "bag", "backpack", "armor", "helmet", "vest", "coat"
        }
        return hasKeyword(name, goodKeywords)
    elseif category == "Wood" then
        if hasKeyword(name, {"stick", "sapling", "twig"}) then return false end
        return hasKeyword(name, {"log", "lug", "wood", "plank"})
    elseif category == "Stick" then
        return hasKeyword(name, {"stick", "twig"})
    elseif category == "Scrap" then
        if isChest then return false end
        return hasKeyword(name, {"scrap", "metal", "iron", "bolt", "nut", "gear", "sheet", "can"})
    elseif category == "Bolt" then
        if isChest then return false end
        return hasKeyword(name, {"bolt", "nut", "screw", "gear"})
    elseif category == "Chest" then
        return isChest
    elseif category == "Food" then
        return hasKeyword(name, foodKeywords)
    elseif category == "Fuel" then
        return hasKeyword(name, {"coal", "fuel", "oil", "gas", "log", "stick"})
    end
    return false
end

local function doPull(category, button, origText, origColor)
    local itemsFolder = workspace:FindFirstChild("Items")
    local baseCF, targetPart = getDropTargetInfo()

    if not itemsFolder or not baseCF then
        button.Text = "❌ ไม่พบเป้าหมายหรือโฟลเดอร์ Items"
        task.wait(1.5)
        button.Text = origText
        return
    end

    local count = 0
    local allItems = itemsFolder:GetChildren()

    for i = 1, #allItems do
        local obj = allItems[i]
        if matchItem(obj.Name, category) then
            local rx = math.random(-22, 22) / 10
            local rz = math.random(-22, 22) / 10
            local cf = baseCF * CFrame.new(rx, 0, rz)
            if dropItemSafely(obj, cf, targetPart) then
                count = count + 1
            end
        end
    end

    button.Text = "✅ ดึงสำเร็จ: " .. tostring(count) .. " ชิ้น"
    button.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    task.wait(1.5)
    button.Text = origText
    button.BackgroundColor3 = origColor
end

local pullList = {
    {Id = "GoodItems", Text = "👑 ดึงของดีทั้งหมด (แรร์/กล่อง/กุญแจ/หนังสัตว์)", Color = Color3.fromRGB(210, 140, 25)},
    {Id = "Bandage",   Text = "🩹 ดึงผ้าพันแผล / ยาทั้งหมด (Bandage)",          Color = Color3.fromRGB(205, 55, 75)},
    {Id = "Gun",       Text = "🔫 ดึงปืน / กระสุนทั้งหมด (Gun/Ammo)",           Color = Color3.fromRGB(55, 85, 135)},
    {Id = "Chest",     Text = "🧰 ดึงเฉพาะกล่องสมบัติ (Chest)",                 Color = Color3.fromRGB(165, 115, 35)},
    {Id = "Wood",      Text = "🪵 ดึงเฉพาะไม้ท่อน (ไม่เอากิ่งไม้)",             Color = Color3.fromRGB(145, 90, 45)},
    {Id = "Stick",     Text = "🌿 ดึงเฉพาะกิ่งไม้ (Stick)",                    Color = Color3.fromRGB(105, 130, 60)},
    {Id = "Scrap",     Text = "🔩 ดึงเหล็กตกพื้น (ไม่เอากล่อง)",                Color = Color3.fromRGB(85, 100, 120)},
    {Id = "Bolt",      Text = "⚙️ ดึงเฉพาะน็อต / เฟือง (Bolt)",                Color = Color3.fromRGB(70, 85, 105)},
    {Id = "Food",      Text = "🍖 ดึงเฉพาะอาหาร (Food/Meat)",                  Color = Color3.fromRGB(50, 145, 75)},
    {Id = "Fuel",      Text = "🔥 ดึงเชื้อเพลิงทั้งหมด (ไม้/ถ่าน)",             Color = Color3.fromRGB(65, 70, 82)}
}

for i = 1, #pullList do
    local data = pullList[i]
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.97, 0, 0, 35)
    btn.BackgroundColor3 = data.Color
    btn.Text = data.Text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.LayoutOrder = i
    btn.Parent = PagePull

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = btn

    btn.MouseButton1Click:Connect(function()
        doPull(data.Id, btn, data.Text, data.Color)
    end)
end

local CustomInput = Instance.new("TextBox")
CustomInput.Size = UDim2.new(0.97, 0, 0, 35)
CustomInput.BackgroundColor3 = Color3.fromRGB(30, 34, 46)
CustomInput.PlaceholderText = "พิมพ์ชื่อของ เช่น Pelt, Key, Rifle, Bandage"
CustomInput.Text = ""
CustomInput.TextColor3 = Color3.fromRGB(255, 255, 255)
CustomInput.Font = Enum.Font.Gotham
CustomInput.TextSize = 13
CustomInput.LayoutOrder = 99
CustomInput.Parent = PagePull

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 7)
InputCorner.Parent = CustomInput

local CustomGoBtn = Instance.new("TextButton")
CustomGoBtn.Size = UDim2.new(0.97, 0, 0, 36)
CustomGoBtn.BackgroundColor3 = Color3.fromRGB(125, 75, 195)
CustomGoBtn.Text = "🎯 ดึงตามชื่อที่พิมพ์ด้านบน"
CustomGoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CustomGoBtn.Font = Enum.Font.GothamBold
CustomGoBtn.TextSize = 13
CustomGoBtn.LayoutOrder = 100
CustomGoBtn.Parent = PagePull

local GoCorner = Instance.new("UICorner")
GoCorner.CornerRadius = UDim.new(0, 7)
GoCorner.Parent = CustomGoBtn

CustomGoBtn.MouseButton1Click:Connect(function()
    local kw = string.lower(CustomInput.Text)
    if kw == "" then return end
    local itemsFolder = workspace:FindFirstChild("Items")
    local baseCF, targetPart = getDropTargetInfo()
    if not itemsFolder or not baseCF then return end

    local count = 0
    local allItems = itemsFolder:GetChildren()
    for i = 1, #allItems do
        local obj = allItems[i]
        if string.find(string.lower(obj.Name), kw) then
            local cf = baseCF * CFrame.new(math.random(-20, 20)/10, 0, math.random(-20, 20)/10)
            if dropItemSafely(obj, cf, targetPart) then
                count = count + 1
            end
        end
    end
    CustomGoBtn.Text = "✅ ดึงสำเร็จ: " .. tostring(count) .. " ชิ้น"
    task.wait(1.5)
    CustomGoBtn.Text = "🎯 ดึงตามชื่อที่พิมพ์ด้านบน"
end)

-- =================================================================
-- [หน้า 2] ระบบตัดไม้ 100 เมตร + KILL AURA พร้อมวงแหวนสีแดงขยายตามระยะ
-- =================================================================
local isChopping = false
local chopRange = 350
local isKillAura = false
local killRange = 350
local actionDelay = 0.1

local AuraRing = Instance.new("Part")
AuraRing.Name = "KillAuraVisualRing"
AuraRing.Shape = Enum.PartType.Cylinder
AuraRing.Anchored = true
AuraRing.CanCollide = false
AuraRing.CanQuery = false
AuraRing.CanTouch = false
AuraRing.CastShadow = false
AuraRing.Material = Enum.Material.Neon
AuraRing.Color = Color3.fromRGB(255, 35, 45)
AuraRing.Transparency = 1
AuraRing.Size = Vector3.new(0.15, killRange * 2, killRange * 2)
AuraRing.Parent = workspace

local KillCard = Instance.new("Frame")
KillCard.Size = UDim2.new(0.97, 0, 0, 168)
KillCard.BackgroundColor3 = Color3.fromRGB(30, 24, 30)
KillCard.BorderSizePixel = 0
KillCard.LayoutOrder = 1
KillCard.Parent = PageCombat

local KillCardC = Instance.new("UICorner")
KillCardC.CornerRadius = UDim.new(0, 9)
KillCardC.Parent = KillCard

local KillCardStroke = Instance.new("UIStroke")
KillCardStroke.Color = Color3.fromRGB(220, 60, 70)
KillCardStroke.Thickness = 1.2
KillCardStroke.Parent = KillCard

local KillBtn = Instance.new("TextButton")
KillBtn.Size = UDim2.new(0.92, 0, 0, 42)
KillBtn.Position = UDim2.new(0.04, 0, 0, 10)
KillBtn.BackgroundColor3 = Color3.fromRGB(210, 55, 65)
KillBtn.Text = "⚔️ Kill Aura + วงออร่าแดง: ปิด (OFF)"
KillBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KillBtn.Font = Enum.Font.GothamBold
KillBtn.TextSize = 14
KillBtn.Parent = KillCard

local KillBtnC = Instance.new("UICorner")
KillBtnC.CornerRadius = UDim.new(0, 7)
KillBtnC.Parent = KillBtn

local KillStatusLabel = Instance.new("TextLabel")
KillStatusLabel.Size = UDim2.new(0.92, 0, 0, 22)
KillStatusLabel.Position = UDim2.new(0.04, 0, 0, 58)
KillStatusLabel.BackgroundTransparency = 1
KillStatusLabel.Text = "🐾 เป้าหมายรอบตัว: รอเปิดใช้งาน (ไม่ตี Player)"
KillStatusLabel.TextColor3 = Color3.fromRGB(255, 185, 185)
KillStatusLabel.Font = Enum.Font.GothamBold
KillStatusLabel.TextSize = 12
KillStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
KillStatusLabel.Parent = KillCard

local KillRangeBtn = Instance.new("TextButton")
KillRangeBtn.Size = UDim2.new(0.92, 0, 0, 35)
KillRangeBtn.Position = UDim2.new(0.04, 0, 0, 86)
KillRangeBtn.BackgroundColor3 = Color3.fromRGB(58, 42, 52)
KillRangeBtn.Text = "🔴 ระยะวงออร่า: 100 เมตร (กดขยาย/ย่อวง)"
KillRangeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KillRangeBtn.Font = Enum.Font.GothamBold
KillRangeBtn.TextSize = 13
KillRangeBtn.Parent = KillCard

local KillRangeC = Instance.new("UICorner")
KillRangeC.CornerRadius = UDim.new(0, 7)
KillRangeC.Parent = KillRangeBtn

local KillNote = Instance.new("TextLabel")
KillNote.Size = UDim2.new(0.92, 0, 0, 22)
KillNote.Position = UDim2.new(0.04, 0, 0, 128)
KillNote.BackgroundTransparency = 1
KillNote.Text = "⚡ วงสีแดงรอบตัวจะขยาย-หดตามระยะที่เลือกอัตโนมัติ"
KillNote.TextColor3 = Color3.fromRGB(185, 185, 200)
KillNote.Font = Enum.Font.Gotham
KillNote.TextSize = 11
KillNote.TextXAlignment = Enum.TextXAlignment.Left
KillNote.Parent = KillCard

local kRangeStep = 1
KillRangeBtn.MouseButton1Click:Connect(function()
    kRangeStep = kRangeStep + 1
    if kRangeStep > 4 then kRangeStep = 1 end
    if kRangeStep == 1 then
        killRange = 350
        KillRangeBtn.Text = "🔴 ระยะวงออร่า: 100 เมตร (กดขยาย/ย่อวง)"
    elseif kRangeStep == 2 then
        killRange = 175
        KillRangeBtn.Text = "🔴 ระยะวงออร่า: 50 เมตร (กดขยาย/ย่อวง)"
    elseif kRangeStep == 3 then
        killRange = 70
        KillRangeBtn.Text = "🔴 ระยะวงออร่า: 20 เมตร (กดขยาย/ย่อวง)"
    else
        killRange = 700
        KillRangeBtn.Text = "🔴 ระยะวงออร่า: 200 เมตร (ทั้งโซน)"
    end
end)

KillBtn.MouseButton1Click:Connect(function()
    isKillAura = not isKillAura
    if isKillAura then
        KillBtn.Text = "🟢 Kill Aura + วงออร่าแดง: เปิด (ON)"
        KillBtn.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        KillBtn.Text = "⚔️ Kill Aura + วงออร่าแดง: ปิด (OFF)"
        KillBtn.BackgroundColor3 = Color3.fromRGB(210, 55, 65)
        KillStatusLabel.Text = "🐾 เป้าหมายรอบตัว: ปิดการทำงาน"
    end
end)

local ChopCard = Instance.new("Frame")
ChopCard.Size = UDim2.new(0.97, 0, 0, 215)
ChopCard.BackgroundColor3 = Color3.fromRGB(24, 30, 38)
ChopCard.BorderSizePixel = 0
ChopCard.LayoutOrder = 2
ChopCard.Parent = PageCombat

local ChopCardC = Instance.new("UICorner")
ChopCardC.CornerRadius = UDim.new(0, 9)
ChopCardC.Parent = ChopCard

local ChopCardStroke = Instance.new("UIStroke")
ChopCardStroke.Color = Color3.fromRGB(65, 175, 110)
ChopCardStroke.Thickness = 1.2
ChopCardStroke.Parent = ChopCard

local ChopBtn = Instance.new("TextButton")
ChopBtn.Size = UDim2.new(0.92, 0, 0, 42)
ChopBtn.Position = UDim2.new(0.04, 0, 0, 10)
ChopBtn.BackgroundColor3 = Color3.fromRGB(210, 60, 65)
ChopBtn.Text = "🪓 ระบบตัดไม้อัตโนมัติ: ปิด (OFF)"
ChopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ChopBtn.Font = Enum.Font.GothamBold
ChopBtn.TextSize = 14
ChopBtn.Parent = ChopCard

local ChopBtnCorner = Instance.new("UICorner")
ChopBtnCorner.CornerRadius = UDim.new(0, 7)
ChopBtnCorner.Parent = ChopBtn

local AxeInfo = Instance.new("TextLabel")
AxeInfo.Size = UDim2.new(0.92, 0, 0, 20)
AxeInfo.Position = UDim2.new(0.04, 0, 0, 58)
AxeInfo.BackgroundTransparency = 1
AxeInfo.Text = "🪓 อาวุธ/ขวาน: รอตรวจสอบ..."
AxeInfo.TextColor3 = Color3.fromRGB(130, 205, 255)
AxeInfo.Font = Enum.Font.GothamBold
AxeInfo.TextSize = 12
AxeInfo.TextXAlignment = Enum.TextXAlignment.Left
AxeInfo.Parent = ChopCard

local TreeInfo = Instance.new("TextLabel")
TreeInfo.Size = UDim2.new(0.92, 0, 0, 20)
TreeInfo.Position = UDim2.new(0.04, 0, 0, 80)
TreeInfo.BackgroundTransparency = 1
TreeInfo.Text = "🎯 เป้าหมายต้นไม้: รอเปิดใช้งาน"
TreeInfo.TextColor3 = Color3.fromRGB(235, 235, 245)
TreeInfo.Font = Enum.Font.Gotham
TreeInfo.TextSize = 12
TreeInfo.TextXAlignment = Enum.TextXAlignment.Left
TreeInfo.Parent = ChopCard

local HpBarFrame = Instance.new("Frame")
HpBarFrame.Size = UDim2.new(0.92, 0, 0, 28)
HpBarFrame.Position = UDim2.new(0.04, 0, 0, 106)
HpBarFrame.BackgroundColor3 = Color3.fromRGB(40, 46, 58)
HpBarFrame.BorderSizePixel = 0
HpBarFrame.Parent = ChopCard

local HpBarCorner = Instance.new("UICorner")
HpBarCorner.CornerRadius = UDim.new(0, 6)
HpBarCorner.Parent = HpBarFrame

local HpFillBar = Instance.new("Frame")
HpFillBar.Size = UDim2.new(0, 0, 1, 0)
HpFillBar.BackgroundColor3 = Color3.fromRGB(50, 195, 95)
HpFillBar.BorderSizePixel = 0
HpFillBar.Parent = HpBarFrame

local HpFillCorner = Instance.new("UICorner")
HpFillCorner.CornerRadius = UDim.new(0, 6)
HpFillCorner.Parent = HpFillBar

local HpLabel = Instance.new("TextLabel")
HpLabel.Size = UDim2.new(1, 0, 1, 0)
HpLabel.BackgroundTransparency = 1
HpLabel.Text = "0 / 0"
HpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
HpLabel.Font = Enum.Font.GothamBold
HpLabel.TextSize = 12
HpLabel.ZIndex = 2
HpLabel.Parent = HpBarFrame

local RangeSwitchBtn = Instance.new("TextButton")
RangeSwitchBtn.Size = UDim2.new(0.92, 0, 0, 35)
RangeSwitchBtn.Position = UDim2.new(0.04, 0, 0, 144)
RangeSwitchBtn.BackgroundColor3 = Color3.fromRGB(48, 56, 74)
RangeSwitchBtn.Text = "📏 ระยะตัดไม้: 100 เมตร (กดเปลี่ยนระยะ)"
RangeSwitchBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RangeSwitchBtn.Font = Enum.Font.GothamBold
RangeSwitchBtn.TextSize = 13
RangeSwitchBtn.Parent = ChopCard

local RangeCorner = Instance.new("UICorner")
RangeCorner.CornerRadius = UDim.new(0, 7)
RangeCorner.Parent = RangeSwitchBtn

local rangeStep = 1
RangeSwitchBtn.MouseButton1Click:Connect(function()
    rangeStep = rangeStep + 1
    if rangeStep > 3 then rangeStep = 1 end
    if rangeStep == 1 then
        chopRange = 350
        RangeSwitchBtn.Text = "📏 ระยะตัดไม้: 100 เมตร (กดเปลี่ยนระยะ)"
    elseif rangeStep == 2 then
        chopRange = 175
        RangeSwitchBtn.Text = "📏 ระยะตัดไม้: 50 เมตร (กดเปลี่ยนระยะ)"
    else
        chopRange = 70
        RangeSwitchBtn.Text = "📏 ระยะตัดไม้: 20 เมตร (กดเปลี่ยนระยะ)"
    end
end)

ChopBtn.MouseButton1Click:Connect(function()
    isChopping = not isChopping
    if isChopping then
        ChopBtn.Text = "🟢 ระบบตัดไม้อัตโนมัติ: เปิด (ON)"
        ChopBtn.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        ChopBtn.Text = "🪓 ระบบตัดไม้อัตโนมัติ: ปิด (OFF)"
        ChopBtn.BackgroundColor3 = Color3.fromRGB(210, 60, 65)
        TreeInfo.Text = "🎯 เป้าหมายต้นไม้: ปิดการทำงาน"
        HpFillBar.Size = UDim2.new(0, 0, 1, 0)
        HpLabel.Text = "0 / 0"
    end
end)

-- =================================================================
-- [หน้า 3] ระบบโหมดอมตะ + สตั้นมอนสเตอร์ 50 เมตร + กินอาหารออโต้
-- =================================================================
local isGodMode = false
local isAutoStun = false
local stunRange = 175 -- 50 เมตร (175 Studs)
local isAutoEat = false
local frozenMobData = {} -- เก็บข้อมูลมอนสเตอร์ที่ถูกสตั้นเพื่อคืนค่าเมื่อปิดระบบ

-- วงแหวนสีฟ้า/ม่วงแสดงระยะสตั้น 50 เมตรเมื่อเปิด Auto Stun
local StunRing = Instance.new("Part")
StunRing.Name = "StunAuraVisualRing"
StunRing.Shape = Enum.PartType.Cylinder
StunRing.Anchored = true
StunRing.CanCollide = false
StunRing.CanQuery = false
StunRing.CanTouch = false
StunRing.CastShadow = false
StunRing.Material = Enum.Material.Neon
StunRing.Color = Color3.fromRGB(0, 210, 255)
StunRing.Transparency = 1
StunRing.Size = Vector3.new(0.12, stunRange * 2, stunRange * 2)
StunRing.Parent = workspace

-- การ์ดที่ 1: โหมดอมตะ (God Mode)
local GodCard = Instance.new("Frame")
GodCard.Size = UDim2.new(0.97, 0, 0, 112)
GodCard.BackgroundColor3 = Color3.fromRGB(32, 28, 18)
GodCard.BorderSizePixel = 0
GodCard.LayoutOrder = 1
GodCard.Parent = PageSurvival

local GodCardC = Instance.new("UICorner")
GodCardC.CornerRadius = UDim.new(0, 9)
GodCardC.Parent = GodCard

local GodCardStroke = Instance.new("UIStroke")
GodCardStroke.Color = Color3.fromRGB(245, 190, 50)
GodCardStroke.Thickness = 1.3
GodCardStroke.Parent = GodCard

local GodBtn = Instance.new("TextButton")
GodBtn.Size = UDim2.new(0.92, 0, 0, 44)
GodBtn.Position = UDim2.new(0.04, 0, 0, 10)
GodBtn.BackgroundColor3 = Color3.fromRGB(205, 145, 25)
GodBtn.Text = "🛡️ โหมดอมตะ (God Mode): ปิด (OFF)"
GodBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GodBtn.Font = Enum.Font.GothamBold
GodBtn.TextSize = 14
GodBtn.Parent = GodCard

local GodBtnC = Instance.new("UICorner")
GodBtnC.CornerRadius = UDim.new(0, 7)
GodBtnC.Parent = GodBtn

local GodStatusLabel = Instance.new("TextLabel")
GodStatusLabel.Size = UDim2.new(0.92, 0, 0, 42)
GodStatusLabel.Position = UDim2.new(0.04, 0, 0, 60)
GodStatusLabel.BackgroundTransparency = 1
GodStatusLabel.Text = "✨ ป้องกันสถานะตาย + เติมเลือดเต็ม 100% ตลอดเวลา\nและปิดการชนดาเมจจากมอนสเตอร์อัตโนมัติ"
GodStatusLabel.TextColor3 = Color3.fromRGB(245, 220, 155)
GodStatusLabel.Font = Enum.Font.Gotham
GodStatusLabel.TextSize = 11
GodStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
GodStatusLabel.TextWrapped = true
GodStatusLabel.Parent = GodCard

GodBtn.MouseButton1Click:Connect(function()
    isGodMode = not isGodMode
    if isGodMode then
        GodBtn.Text = "👑 โหมดอมตะ (God Mode): เปิดทำงาน (ON)"
        GodBtn.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        GodBtn.Text = "🛡️ โหมดอมตะ (God Mode): ปิด (OFF)"
        GodBtn.BackgroundColor3 = Color3.fromRGB(205, 145, 25)
        -- คืนค่าการชนของตัวละคร
        local char = LocalPlayer.Character
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.CanTouch = true
                end
            end
        end
    end
end)

-- การ์ดที่ 2: สตั้นมอนสเตอร์อัตโนมัติระยะ 50 เมตร (ขาเดินอยู่กับที่ ขยับ/โจมตีไม่ได้)
local StunCard = Instance.new("Frame")
StunCard.Size = UDim2.new(0.97, 0, 0, 132)
StunCard.BackgroundColor3 = Color3.fromRGB(18, 28, 38)
StunCard.BorderSizePixel = 0
StunCard.LayoutOrder = 2
StunCard.Parent = PageSurvival

local StunCardC = Instance.new("UICorner")
StunCardC.CornerRadius = UDim.new(0, 9)
StunCardC.Parent = StunCard

local StunCardStroke = Instance.new("UIStroke")
StunCardStroke.Color = Color3.fromRGB(0, 195, 245)
StunCardStroke.Thickness = 1.3
StunCardStroke.Parent = StunCard

local StunBtn = Instance.new("TextButton")
StunBtn.Size = UDim2.new(0.92, 0, 0, 44)
StunBtn.Position = UDim2.new(0.04, 0, 0, 10)
StunBtn.BackgroundColor3 = Color3.fromRGB(35, 125, 185)
StunBtn.Text = "❄️ สตั้นมอนระยะ 50 เมตร: ปิด (OFF)"
StunBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StunBtn.Font = Enum.Font.GothamBold
StunBtn.TextSize = 14
StunBtn.Parent = StunCard

local StunBtnC = Instance.new("UICorner")
StunBtnC.CornerRadius = UDim.new(0, 7)
StunBtnC.Parent = StunBtn

local StunStatusLabel = Instance.new("TextLabel")
StunStatusLabel.Size = UDim2.new(0.92, 0, 0, 22)
StunStatusLabel.Position = UDim2.new(0.04, 0, 0, 60)
StunStatusLabel.BackgroundTransparency = 1
StunStatusLabel.Text = "🧊 สถานะ: รอเปิดใช้งาน (ระยะตรวจจับ 50 เมตร)"
StunStatusLabel.TextColor3 = Color3.fromRGB(150, 230, 255)
StunStatusLabel.Font = Enum.Font.GothamBold
StunStatusLabel.TextSize = 12
StunStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StunStatusLabel.Parent = StunCard

local StunNoteLabel = Instance.new("TextLabel")
StunNoteLabel.Size = UDim2.new(0.92, 0, 0, 36)
StunNoteLabel.Position = UDim2.new(0.04, 0, 0, 84)
StunNoteLabel.BackgroundTransparency = 1
StunNoteLabel.Text = "🔒 ตรึงตำแหน่งมอนที่เข้ามาใน 50m (ขามันยังเดินอยู่กับที่\nแต่ขยับไปไหนไม่ได้และทำดาเมจเราไม่ได้เลย)"
StunNoteLabel.TextColor3 = Color3.fromRGB(185, 205, 220)
StunNoteLabel.Font = Enum.Font.Gotham
StunNoteLabel.TextSize = 11
StunNoteLabel.TextXAlignment = Enum.TextXAlignment.Left
StunNoteLabel.TextWrapped = true
StunNoteLabel.Parent = StunCard

local function releaseAllStunnedMobs()
    for mob, savedCF in pairs(frozenMobData) do
        if mob and mob.Parent then
            local root = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChildWhichIsA("BasePart")
            if root then
                root.Anchored = false
            end
            for _, p in ipairs(mob:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.CanTouch = true
                end
            end
        end
    end
    frozenMobData = {}
end

StunBtn.MouseButton1Click:Connect(function()
    isAutoStun = not isAutoStun
    if isAutoStun then
        StunBtn.Text = "🟢 สตั้นมอนระยะ 50 เมตร: เปิดทำงาน (ON)"
        StunBtn.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        StunBtn.Text = "❄️ สตั้นมอนระยะ 50 เมตร: ปิด (OFF)"
        StunBtn.BackgroundColor3 = Color3.fromRGB(35, 125, 185)
        StunStatusLabel.Text = "🧊 สถานะ: ปิดการทำงาน (ปลดล็อกมอนทั้งหมด)"
        releaseAllStunnedMobs()
    end
end)

-- การ์ดที่ 3: ระบบกินอาหารออโต้ (RequestConsumeItem)
local EatCard = Instance.new("Frame")
EatCard.Size = UDim2.new(0.97, 0, 0, 152)
EatCard.BackgroundColor3 = Color3.fromRGB(22, 34, 26)
EatCard.BorderSizePixel = 0
EatCard.LayoutOrder = 3
EatCard.Parent = PageSurvival

local EatCardC = Instance.new("UICorner")
EatCardC.CornerRadius = UDim.new(0, 9)
EatCardC.Parent = EatCard

local EatCardStroke = Instance.new("UIStroke")
EatCardStroke.Color = Color3.fromRGB(65, 200, 105)
EatCardStroke.Thickness = 1.3
EatCardStroke.Parent = EatCard

local AutoEatToggleBtn = Instance.new("TextButton")
AutoEatToggleBtn.Size = UDim2.new(0.92, 0, 0, 42)
AutoEatToggleBtn.Position = UDim2.new(0.04, 0, 0, 10)
AutoEatToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 135, 75)
AutoEatToggleBtn.Text = "🍖 ระบบกินอาหารออโต้: ปิด (OFF)"
AutoEatToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoEatToggleBtn.Font = Enum.Font.GothamBold
AutoEatToggleBtn.TextSize = 14
AutoEatToggleBtn.Parent = EatCard

local AutoEatBtnC = Instance.new("UICorner")
AutoEatBtnC.CornerRadius = UDim.new(0, 7)
AutoEatBtnC.Parent = AutoEatToggleBtn

local EatNowBtn = Instance.new("TextButton")
EatNowBtn.Size = UDim2.new(0.92, 0, 0, 36)
EatNowBtn.Position = UDim2.new(0.04, 0, 0, 58)
EatNowBtn.BackgroundColor3 = Color3.fromRGB(65, 165, 95)
EatNowBtn.Text = "⚡ กดกินอาหารที่มีทันที 1 ชิ้น (Instant Eat)"
EatNowBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EatNowBtn.Font = Enum.Font.GothamBold
EatNowBtn.TextSize = 13
EatNowBtn.Parent = EatCard

local EatNowC = Instance.new("UICorner")
EatNowC.CornerRadius = UDim.new(0, 7)
EatNowC.Parent = EatNowBtn

local EatStatusLabel = Instance.new("TextLabel")
EatStatusLabel.Size = UDim2.new(0.92, 0, 0, 40)
EatStatusLabel.Position = UDim2.new(0.04, 0, 0, 100)
EatStatusLabel.BackgroundTransparency = 1
EatStatusLabel.Text = "🍽️ สถานะ: ตรวจจับอาหารในกระเป๋าและรอบตัว\nใช้คำสั่ง RequestConsumeItem กินให้อัตโนมัติ"
EatStatusLabel.TextColor3 = Color3.fromRGB(180, 235, 195)
EatStatusLabel.Font = Enum.Font.Gotham
EatStatusLabel.TextSize = 11
EatStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
EatStatusLabel.TextWrapped = true
EatStatusLabel.Parent = EatCard

local function consumeOneFood()
    local remFolder = ReplicatedStorage:FindFirstChild("RemoteEvents")
    local consumeRemote = remFolder and remFolder:FindFirstChild("RequestConsumeItem")
    if not consumeRemote then return false, "ไม่พบ Remote" end

    -- 1. ค้นหาอาหารใน Inventory ก่อน
    local inv = LocalPlayer:FindFirstChild("Inventory")
    if inv then
        for _, item in ipairs(inv:GetChildren()) do
            if hasKeyword(string.lower(item.Name), foodKeywords) then
                pcall(function()
                    local args = { item }
                    consumeRemote:InvokeServer(unpack(args))
                end)
                return true, item.Name
            end
        end
    end

    -- 2. ค้นหาอาหารที่ถือใน Character
    local char = LocalPlayer.Character
    if char then
        for _, item in ipairs(char:GetChildren()) do
            if (item:IsA("Tool") or item:IsA("Model")) and hasKeyword(string.lower(item.Name), foodKeywords) then
                pcall(function()
                    local args = { item }
                    consumeRemote:InvokeServer(unpack(args))
                end)
                return true, item.Name
            end
        end
    end

    -- 3. ค้นหาอาหารใน workspace.Items (ดึงมาใกล้ตัวแล้วส่งกินทันที)
    local itemsFolder = workspace:FindFirstChild("Items")
    if itemsFolder then
        for _, item in ipairs(itemsFolder:GetChildren()) do
            if hasKeyword(string.lower(item.Name), foodKeywords) then
                pcall(function()
                    local args = { item }
                    consumeRemote:InvokeServer(unpack(args))
                end)
                return true, item.Name
            end
        end
    end

    return false, "ไม่พบอาหาร"
end

EatNowBtn.MouseButton1Click:Connect(function()
    local ok, info = consumeOneFood()
    if ok then
        EatStatusLabel.Text = "✅ กินสำเร็จ: " .. tostring(info)
    else
        EatStatusLabel.Text = "⚠️ " .. tostring(info)
    end
end)

AutoEatToggleBtn.MouseButton1Click:Connect(function()
    isAutoEat = not isAutoEat
    if isAutoEat then
        AutoEatToggleBtn.Text = "🟢 ระบบกินอาหารออโต้: เปิดทำงาน (ON)"
        AutoEatToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        AutoEatToggleBtn.Text = "🍖 ระบบกินอาหารออโต้: ปิด (OFF)"
        AutoEatToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 135, 75)
        EatStatusLabel.Text = "🍽️ สถานะ: ปิดการทำงาน"
    end
end)

-- ลูป Auto Eat ทำงานต่อเนื่อง
task.spawn(function()
    while true do
        task.wait(0.8)
        if isAutoEat then
            pcall(function()
                -- เช็กค่าความหิว/เลือด ถ้าต่ำกว่าเต็มหรือกินต่อเนื่อง
                local hungerVal = LocalPlayer:GetAttribute("Hunger") or LocalPlayer:GetAttribute("Food")
                local char = LocalPlayer.Character
                local hum = char and char:FindFirstChildWhichIsA("Humanoid")
                local needFood = true

                if type(hungerVal) == "number" and hungerVal >= 95 and hum and hum.Health >= hum.MaxHealth then
                    needFood = false
                end

                if needFood then
                    local ok, foodName = consumeOneFood()
                    if ok then
                        EatStatusLabel.Text = "🍖 กำลังกินอัตโนมัติ: " .. tostring(foodName)
                    else
                        EatStatusLabel.Text = "🔍 กำลังรออาหารในแมพ/กระเป๋า..."
                    end
                else
                    EatStatusLabel.Text = "😋 อิ่มและเลือดเต็มแล้ว (รอหิวจะกินต่อทันที)"
                end
            end)
        end
    end
end)

-- =================================================================
-- ลูป RenderStepped: อัปเดตวงออร่าสีแดง + วงสตั้นฟ้า + โหมดอมตะ + สตั้นมอน 50 เมตร
-- =================================================================
RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildWhichIsA("Humanoid")

    -- 1. วงออร่าสีแดง (Kill Aura)
    if isKillAura and hrp then
        AuraRing.Transparency = 0.78
        local diameter = killRange * 2
        AuraRing.Size = Vector3.new(0.12, diameter, diameter)
        AuraRing.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 2.8, hrp.Position.Z) * CFrame.Angles(0, 0, math.rad(90))
    else
        AuraRing.Transparency = 1
    end

    -- 2. วงออร่าสีฟ้า (Stun 50 เมตร)
    if isAutoStun and hrp then
        StunRing.Transparency = 0.82
        local stunDia = stunRange * 2
        StunRing.Size = Vector3.new(0.10, stunDia, stunDia)
        StunRing.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 2.85, hrp.Position.Z) * CFrame.Angles(0, 0, math.rad(90))
    else
        StunRing.Transparency = 1
    end

    -- 3. ระบบโหมดอมตะ (God Mode)
    if isGodMode and char and hum then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            if hum.Health < hum.MaxHealth then
                hum.Health = hum.MaxHealth
            end
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.CanTouch then
                    part.CanTouch = false
                end
            end
        end)
    end

    -- 4. ระบบสตั้นมอนสเตอร์ในระยะ 50 เมตร (ขามันเดินอยู่กับที่ แต่ขยับไปไหนและทำร้ายเราไม่ได้)
    if isAutoStun and hrp then
        pcall(function()
            local charFolder = workspace:FindFirstChild("Characters")
            if not charFolder then return end

            local stunnedCount = 0
            local entities = charFolder:GetChildren()

            for i = 1, #entities do
                local mob = entities[i]
                if mob ~= char and not Players:GetPlayerFromCharacter(mob) then
                    local mobRoot = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChildWhichIsA("BasePart")
                    local mobHum = mob:FindFirstChildWhichIsA("Humanoid")

                    if mobRoot and (not mobHum or mobHum.Health > 0) then
                        local dist = (hrp.Position - mobRoot.Position).Magnitude
                        if dist <= stunRange then
                            stunnedCount = stunnedCount + 1
                            -- บันทึกตำแหน่งแรกที่โดนสตั้น
                            if not frozenMobData[mob] then
                                frozenMobData[mob] = mobRoot.CFrame
                            end

                            -- ตรึงเฉพาะ HumanoidRootPart ให้อยู่กับที่และหันหน้ามาทางเรา
                            -- ส่วนขาและแขนไม่ถูก Anchor ทำให้แอนิเมชันขาเดินยังทำงานอยู่กับที่!
                            mobRoot.Anchored = true
                            local lookPos = Vector3.new(hrp.Position.X, mobRoot.Position.Y, hrp.Position.Z)
                            local lockedPos = frozenMobData[mob].Position
                            mobRoot.CFrame = CFrame.lookAt(lockedPos, lookPos)
                            mobRoot.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                            mobRoot.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

                            -- ปิดการสัมผัสโจมตีของมอนสเตอร์ตัวนั้นทั้งหมด
                            for _, part in ipairs(mob:GetDescendants()) do
                                if part:IsA("BasePart") then
                                    if part ~= mobRoot then
                                        part.Anchored = false
                                    end
                                    part.CanTouch = false
                                end
                            end
                        else
                            -- ถ้าอยู่นอกระยะ 50 เมตร ให้คืนค่าปกติ
                            if frozenMobData[mob] then
                                mobRoot.Anchored = false
                                for _, part in ipairs(mob:GetDescendants()) do
                                    if part:IsA("BasePart") then
                                        part.CanTouch = true
                                    end
                                end
                                frozenMobData[mob] = nil
                            end
                        end
                    end
                end
            end

            if stunnedCount > 0 then
                StunStatusLabel.Text = "❄️ กำลังสตั้นแช่แข็งมอน: " .. tostring(stunnedCount) .. " ตัว (ขยับไม่ได้!)"
            else
                StunStatusLabel.Text = "🧊 สแกนหามอนสเตอร์ในระยะ 50 เมตร..."
            end
        end)
    end
end)

-- =================================================================
-- [หน้า 4] ระบบวาร์ปกองไฟ + เติมเชื้อไฟ + ใส่โต๊ะคราฟอัตโนมัติ
-- =================================================================
local autoFeedFire = false
local autoFeedScrapper = false

local WarpFireBtn = Instance.new("TextButton")
WarpFireBtn.Size = UDim2.new(0.97, 0, 0, 44)
WarpFireBtn.BackgroundColor3 = Color3.fromRGB(230, 115, 30)
WarpFireBtn.Text = "🔥 วาร์ปกลับกองไฟทันที (MainFire)"
WarpFireBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
WarpFireBtn.Font = Enum.Font.GothamBold
WarpFireBtn.TextSize = 14
WarpFireBtn.LayoutOrder = 1
WarpFireBtn.Parent = PageCamp

local WarpC = Instance.new("UICorner")
WarpC.CornerRadius = UDim.new(0, 8)
WarpC.Parent = WarpFireBtn

WarpFireBtn.MouseButton1Click:Connect(function()
    local firePart = getCampPart("MainFire")
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")

    if firePart and hrp then
        hrp.CFrame = firePart.CFrame * CFrame.new(0, 4, 4)
        WarpFireBtn.Text = "✅ วาร์ปถึงกองไฟแล้ว!"
        task.wait(1.2)
        WarpFireBtn.Text = "🔥 วาร์ปกลับกองไฟทันที (MainFire)"
    else
        WarpFireBtn.Text = "❌ ไม่พบตำแหน่งกองไฟ MainFire"
        task.wait(1.5)
        WarpFireBtn.Text = "🔥 วาร์ปกลับกองไฟทันที (MainFire)"
    end
end)

local InstantFireBtn = Instance.new("TextButton")
InstantFireBtn.Size = UDim2.new(0.97, 0, 0, 40)
InstantFireBtn.BackgroundColor3 = Color3.fromRGB(185, 85, 35)
InstantFireBtn.Text = "🪵 ดึงไม้/ถ่านทั้งหมด ใส่กองไฟทันที (เติมไฟปกติ)"
InstantFireBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
InstantFireBtn.Font = Enum.Font.GothamBold
InstantFireBtn.TextSize = 13
InstantFireBtn.LayoutOrder = 2
InstantFireBtn.Parent = PageCamp

local InstFireC = Instance.new("UICorner")
InstFireC.CornerRadius = UDim.new(0, 7)
InstFireC.Parent = InstantFireBtn

InstantFireBtn.MouseButton1Click:Connect(function()
    local firePart = getCampPart("MainFire")
    local itemsFolder = workspace:FindFirstChild("Items")
    if not firePart or not itemsFolder then return end

    local count = 0
    local list = itemsFolder:GetChildren()
    for i = 1, #list do
        local obj = list[i]
        if matchItem(obj.Name, "Fuel") then
            local cf = firePart.CFrame * CFrame.new(0, 2.2, 0)
            if dropItemSafely(obj, cf, firePart) then count = count + 1 end
        end
    end
    InstantFireBtn.Text = "✅ เติมเชื้อเพลิงลงกองไฟ: " .. tostring(count) .. " ชิ้น"
    task.wait(1.5)
    InstantFireBtn.Text = "🪵 ดึงไม้/ถ่านทั้งหมด ใส่กองไฟทันที (เติมไฟปกติ)"
end)

local AutoFireToggle = Instance.new("TextButton")
AutoFireToggle.Size = UDim2.new(0.97, 0, 0, 40)
AutoFireToggle.BackgroundColor3 = Color3.fromRGB(48, 54, 68)
AutoFireToggle.Text = "🔄 ออโต้ดูดเชื้อเพลิงใส่กองไฟ: ปิด (OFF)"
AutoFireToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoFireToggle.Font = Enum.Font.GothamBold
AutoFireToggle.TextSize = 13
AutoFireToggle.LayoutOrder = 3
AutoFireToggle.Parent = PageCamp

local AutoFireC = Instance.new("UICorner")
AutoFireC.CornerRadius = UDim.new(0, 7)
AutoFireC.Parent = AutoFireToggle

AutoFireToggle.MouseButton1Click:Connect(function()
    autoFeedFire = not autoFeedFire
    if autoFeedFire then
        AutoFireToggle.Text = "🟢 ออโต้ดูดเชื้อเพลิงใส่กองไฟ: เปิด (ON)"
        AutoFireToggle.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        AutoFireToggle.Text = "🔄 ออโต้ดูดเชื้อเพลิงใส่กองไฟ: ปิด (OFF)"
        AutoFireToggle.BackgroundColor3 = Color3.fromRGB(48, 54, 68)
    end
end)

local InstantScrapBtn = Instance.new("TextButton")
InstantScrapBtn.Size = UDim2.new(0.97, 0, 0, 40)
InstantScrapBtn.BackgroundColor3 = Color3.fromRGB(115, 75, 185)
InstantScrapBtn.Text = "⚙️ ดึงเหล็ก/น็อตทั้งหมด ใส่โต๊ะคราฟทันที"
InstantScrapBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
InstantScrapBtn.Font = Enum.Font.GothamBold
InstantScrapBtn.TextSize = 13
InstantScrapBtn.LayoutOrder = 4
InstantScrapBtn.Parent = PageCamp

local InstScrapC = Instance.new("UICorner")
InstScrapC.CornerRadius = UDim.new(0, 7)
InstScrapC.Parent = InstantScrapBtn

InstantScrapBtn.MouseButton1Click:Connect(function()
    local scrapPart = getCampPart("Scrapper")
    local itemsFolder = workspace:FindFirstChild("Items")
    if not scrapPart or not itemsFolder then return end

    local count = 0
    local list = itemsFolder:GetChildren()
    for i = 1, #list do
        local obj = list[i]
        if matchItem(obj.Name, "Scrap") then
            local cf = scrapPart.CFrame * CFrame.new(0, 2.2, 0)
            if dropItemSafely(obj, cf, scrapPart) then count = count + 1 end
        end
    end
    InstantScrapBtn.Text = "✅ ส่งเข้าโต๊ะคราฟแล้ว: " .. tostring(count) .. " ชิ้น"
    task.wait(1.5)
    InstantScrapBtn.Text = "⚙️ ดึงเหล็ก/น็อตทั้งหมด ใส่โต๊ะคราฟทันที"
end)

local AutoScrapToggle = Instance.new("TextButton")
AutoScrapToggle.Size = UDim2.new(0.97, 0, 0, 40)
AutoScrapToggle.BackgroundColor3 = Color3.fromRGB(48, 54, 68)
AutoScrapToggle.Text = "🔄 ออโต้ดูดเหล็กใส่โต๊ะคราฟ: ปิด (OFF)"
AutoScrapToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoScrapToggle.Font = Enum.Font.GothamBold
AutoScrapToggle.TextSize = 13
AutoScrapToggle.LayoutOrder = 5
AutoScrapToggle.Parent = PageCamp

local AutoScrapC = Instance.new("UICorner")
AutoScrapC.CornerRadius = UDim.new(0, 7)
AutoScrapC.Parent = AutoScrapToggle

AutoScrapToggle.MouseButton1Click:Connect(function()
    autoFeedScrapper = not autoFeedScrapper
    if autoFeedScrapper then
        AutoScrapToggle.Text = "🟢 ออโต้ดูดเหล็กใส่โต๊ะคราฟ: เปิด (ON)"
        AutoScrapToggle.BackgroundColor3 = Color3.fromRGB(45, 180, 95)
    else
        AutoScrapToggle.Text = "🔄 ออโต้ดูดเหล็กใส่โต๊ะคราฟ: ปิด (OFF)"
        AutoScrapToggle.BackgroundColor3 = Color3.fromRGB(48, 54, 68)
    end
end)

-- =================================================================
-- ลูปทำงานเบื้องหลัง: 1. Auto Feed กองไฟ & โต๊ะคราฟ
-- =================================================================
task.spawn(function()
    while true do
        task.wait(1.0)
        pcall(function()
            local itemsFolder = workspace:FindFirstChild("Items")
            if not itemsFolder then return end

            if autoFeedFire then
                local firePart = getCampPart("MainFire")
                if firePart then
                    local list = itemsFolder:GetChildren()
                    for i = 1, #list do
                        local obj = list[i]
                        if matchItem(obj.Name, "Fuel") then
                            local part = obj:IsA("BasePart") and obj or (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart"))
                            if part and (part.Position - firePart.Position).Magnitude > 6 then
                                dropItemSafely(obj, firePart.CFrame * CFrame.new(0, 2.2, 0), firePart)
                            end
                        end
                    end
                end
            end

            if autoFeedScrapper then
                local scrapPart = getCampPart("Scrapper")
                if scrapPart then
                    local list = itemsFolder:GetChildren()
                    for i = 1, #list do
                        local obj = list[i]
                        if matchItem(obj.Name, "Scrap") then
                            local part = obj:IsA("BasePart") and obj or (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart"))
                            if part and (part.Position - scrapPart.Position).Magnitude > 6 then
                                dropItemSafely(obj, scrapPart.CFrame * CFrame.new(0, 2.2, 0), scrapPart)
                            end
                        end
                    end
                end
            end
        end)
    end
end)

-- =================================================================
-- ฟังก์ชันหาอาวุธ/ขวานที่ดีที่สุด
-- =================================================================
local function getBestWeapon()
    local inv = LocalPlayer:FindFirstChild("Inventory")
    if inv then
        local items = inv:GetChildren()
        for i = 1, #items do
            local n = string.lower(items[i].Name)
            if string.find(n, "axe") or string.find(n, "saw") or string.find(n, "sword") or string.find(n, "spear") or string.find(n, "knife") then
                return items[i]
            end
        end
    end
    local char = LocalPlayer.Character
    if char then
        local items = char:GetChildren()
        for i = 1, #items do
            if items[i]:IsA("Tool") then
                local n = string.lower(items[i].Name)
                if string.find(n, "axe") or string.find(n, "saw") or string.find(n, "sword") or string.find(n, "spear") then
                    return items[i]
                end
            end
        end
    end
    return nil
end

-- =================================================================
-- ลูปทำงานเบื้องหลัง: 2. KILL AURA โจมตีสัตว์/มอนสเตอร์ทุกตัว 0.1 วิ
-- =================================================================
task.spawn(function()
    while true do
        task.wait(actionDelay)
        if isKillAura then
            pcall(function()
                local remFolder = ReplicatedStorage:FindFirstChild("RemoteEvents")
                local remote = remFolder and remFolder:FindFirstChild("ToolDamageObject")
                local charFolder = workspace:FindFirstChild("Characters")
                local myChar = LocalPlayer.Character
                local hrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
                local weapon = getBestWeapon()

                if not remote or not charFolder or not hrp or not weapon then
                    KillStatusLabel.Text = "⚠️ รอเข้าแมพ หรือ ตรวจสอบอาวุธในกระเป๋า"
                    return
                end

                local targetsHit = 0
                local entities = charFolder:GetChildren()

                for i = 1, #entities do
                    local mob = entities[i]
                    if mob ~= myChar and not Players:GetPlayerFromCharacter(mob) then
                        local mobRoot = mob:FindFirstChild("HumanoidRootPart") or mob:FindFirstChildWhichIsA("BasePart")
                        local mobHum = mob:FindFirstChildWhichIsA("Humanoid")

                        if mobRoot and (not mobHum or mobHum.Health > 0) then
                            local dist = (hrp.Position - mobRoot.Position).Magnitude
                            if dist <= killRange then
                                targetsHit = targetsHit + 1
                                local hitId = tostring(math.random(1, 99)) .. "_" .. tostring(math.random(1000000000, 9999999999))
                                local hitCF = mobRoot.CFrame

                                local args = {
                                    mob,
                                    weapon,
                                    hitId,
                                    hitCF,
                                    false
                                }

                                task.spawn(function()
                                    pcall(function()
                                        remote:InvokeServer(unpack(args))
                                    end)
                                end)
                            end
                        end
                    end
                end

                if targetsHit > 0 then
                    KillStatusLabel.Text = "🔥 กำลังโจมตีพร้อมกัน: " .. tostring(targetsHit) .. " ตัว!"
                else
                    KillStatusLabel.Text = "🐾 กำลังสแกนหาสัตว์/มอนสเตอร์ในวงสีแดง..."
                end
            end)
        end
    end
end)

-- =================================================================
-- ลูปทำงานเบื้องหลัง: 3. ระบบตัดไม้ (ระยะสูงสุด 100 เมตร + หลอดเลือด)
-- =================================================================
local function getTreeHP(tree)
    if not tree or not tree.Parent then return 0, 0, false end
    local hpAttr = tree:GetAttribute("Health") or tree:GetAttribute("HP")
    local maxAttr = tree:GetAttribute("MaxHealth") or tree:GetAttribute("MaxHP")
    if type(hpAttr) == "number" then
        return hpAttr, (type(maxAttr) == "number" and maxAttr or hpAttr), true
    end
    local hpObj = tree:FindFirstChild("Health", true) or tree:FindFirstChild("HP", true)
    if hpObj and (hpObj:IsA("NumberValue") or hpObj:IsA("IntValue")) then
        local maxObj = tree:FindFirstChild("MaxHealth", true) or tree:FindFirstChild("MaxHP", true)
        local m = (maxObj and (maxObj:IsA("NumberValue") or maxObj:IsA("IntValue"))) and maxObj.Value or hpObj.Value
        return hpObj.Value, m, true
    end
    return -1, -1, false
end

local function getClosestTree(hrp)
    local map = workspace:FindFirstChild("Map")
    local foliage = map and map:FindFirstChild("Foliage")
    if not foliage then return nil end

    local closest = nil
    local minDist = chopRange
    local list = foliage:GetChildren()

    for i = 1, #list do
        local t = list[i]
        local tName = string.lower(t.Name)
        if string.find(tName, "tree") or string.find(tName, "pine") or string.find(tName, "oak") then
            local part = t:IsA("BasePart") and t or (t.PrimaryPart or t:FindFirstChildWhichIsA("BasePart"))
            if part then
                local d = (hrp.Position - part.Position).Magnitude
                local hp, _, hasHp = getTreeHP(t)
                if d <= minDist and (not hasHp or hp > 0) then
                    minDist = d
                    closest = t
                end
            end
        end
    end
    return closest
end

task.spawn(function()
    local lockedTree = nil
    local maxHpRecorded = 100
    local swingCount = 0

    while true do
        task.wait(actionDelay)
        if isChopping then
            pcall(function()
                local remFolder = ReplicatedStorage:FindFirstChild("RemoteEvents")
                local remote = remFolder and remFolder:FindFirstChild("ToolDamageObject")
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local axe = getBestWeapon()

                if axe then
                    AxeInfo.Text = "🪓 อาวุธ/ขวาน: " .. axe.Name
                else
                    AxeInfo.Text = "🪓 อาวุธ/ขวาน: ไม่พบในกระเป๋า"
                end

                if not remote or not hrp or not axe then return end

                if lockedTree then
                    local part = lockedTree:IsA("BasePart") and lockedTree or (lockedTree.PrimaryPart or lockedTree:FindFirstChildWhichIsA("BasePart"))
                    local hp, _, hasHp = getTreeHP(lockedTree)
                    if not lockedTree.Parent or not part or (hasHp and hp <= 0) or (hrp.Position - part.Position).Magnitude > chopRange then
                        lockedTree = nil
                        swingCount = 0
                    end
                end

                if not lockedTree then
                    lockedTree = getClosestTree(hrp)
                    swingCount = 0
                    if lockedTree then
                        local hp, maxHp, hasHp = getTreeHP(lockedTree)
                        maxHpRecorded = (hasHp and maxHp > 0) and maxHp or 100
                    end
                end

                if lockedTree then
                    local part = lockedTree:IsA("BasePart") and lockedTree or (lockedTree.PrimaryPart or lockedTree:FindFirstChildWhichIsA("BasePart"))
                    local hp, maxHp, hasHp = getTreeHP(lockedTree)
                    swingCount = swingCount + 1

                    TreeInfo.Text = "🎯 เป้าหมายต้นไม้: " .. lockedTree.Name
                    if hasHp then
                        if maxHp > maxHpRecorded then maxHpRecorded = maxHp end
                        local pct = math.clamp(hp / math.max(maxHpRecorded, 1), 0, 1)
                        HpFillBar.Size = UDim2.new(pct, 0, 1, 0)
                        HpLabel.Text = tostring(math.floor(hp)) .. " / " .. tostring(math.floor(maxHpRecorded))
                    else
                        local pct = math.clamp(1 - ((swingCount % 15) / 15), 0.1, 1)
                        HpFillBar.Size = UDim2.new(pct, 0, 1, 0)
                        HpLabel.Text = "กำลังฟัน (" .. tostring(swingCount) .. " ครั้ง)"
                    end

                    local pos = part and part.Position or hrp.Position
                    local cf = CFrame.lookAt(hrp.Position, Vector3.new(pos.X, hrp.Position.Y, pos.Z)) * CFrame.new(0, 0, -2)
                    local id = tostring(math.random(10, 99)) .. "_" .. tostring(math.random(1000000000, 9999999999))

                    local args = {
                        lockedTree,
                        axe,
                        id,
                        cf,
                        false
                    }

                    task.spawn(function()
                        pcall(function()
                            remote:InvokeServer(unpack(args))
                        end)
                    end)
                else
                    TreeInfo.Text = "🌲 กำลังหาต้นไม้ในระยะ 100 เมตร..."
                    HpFillBar.Size = UDim2.new(0, 0, 1, 0)
                    HpLabel.Text = "0 / 0"
                end
            end)
        end
    end
end)
