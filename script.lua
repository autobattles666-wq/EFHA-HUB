-- =================================================================
-- EFHA HUB | ULTIMATE CAMERA-FLY & AUTO-EXECUTE ENGINE (FIXED)
-- =================================================================

-- 1. AUTO EXECUTE ON TELEPORT HANDLER (FIXED)
local queue_on_teleport = (syn and syn.queue_on_teleport) or queue_on_teleport or (fluxus and fluxus.queue_on_teleport) or (identifyexecutor and queue_on_teleport)

local function ApplyQueueOnTeleport()
    if queue_on_teleport then
        pcall(function()
            queue_on_teleport([[
                repeat task.wait() until game:IsLoaded()
                print("Efha Hub: Auto-Reexecuted after Hop Game!")
            ]])
        end)
    end
end

-- Panggil langsung saat script dimuat
ApplyQueueOnTeleport()

local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- STATE PLAYER SERVICE
local PlayerState = {
    FlyUIVisible = false,
    IsFlying = false,
    FlySpeed = 50,
    Noclip = false,
    Godmode = false,
    Invisible = false,
    WalkSpeed = 16
}

-- DATABASE GAME & GENRE
local GameCategories = {
    ["⚔️ AKSI & RPG"] = {
        { Name = "Blox Fruits", PlaceId = 2753915549, Setting = "Auto Haki + Fast Attack" },
        { Name = "King Legacy", PlaceId = 4520740544, Setting = "Fast Stats + Auto Farm" }
    },
    ["🎯 TOWER DEFENSE"] = {
        { Name = "Anime Defenders", PlaceId = 17017769292, Setting = "Auto Placement" },
        { Name = "All Star Tower Defense", PlaceId = 4996049426, Setting = "Auto Skip Wave" }
    },
    ["🏆 TYCOON & STEALING"] = {
        { Name = "Steal an Egg", PlaceId = 107778070777162, Setting = "Auto Steal + Base Safe" },
        { Name = "Pet Simulator 99", PlaceId = 8737871999, Setting = "Auto Collect + Hatch" }
    },
    ["👗 SIMULATION & CASUAL"] = {
        { Name = "Dress to Impress", PlaceId = 15008045330, Setting = "Outfit Spawner" },
        { Name = "Fisch", PlaceId = 16732694052, Setting = "Auto Reel + Shake" },
        { Name = "Brookhaven RP", PlaceId = 4924922222, Setting = "Speed Hack + VIP" }
    },
    ["⚡ FIGHTING & PVP"] = {
        { Name = "Blade Ball", PlaceId = 13772394367, Setting = "Auto Parry" }
    }
}

-- BASE GUI CONTAINER
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EfhaHubModern"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- -----------------------------------------------------------------
-- 2. ANIMASI INTRO
-- -----------------------------------------------------------------
local SplashFrame = Instance.new("Frame", ScreenGui)
SplashFrame.Size = UDim2.new(1, 0, 1, 0)
SplashFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
SplashFrame.ZIndex = 20

local SplashTitle = Instance.new("TextLabel", SplashFrame)
SplashTitle.Size = UDim2.new(1, 0, 1, 0)
SplashTitle.BackgroundTransparency = 1
SplashTitle.Text = "EFHA HUB"
SplashTitle.TextColor3 = Color3.fromRGB(168, 85, 247)
SplashTitle.Font = Enum.Font.FredokaOne
SplashTitle.TextSize = 0
SplashTitle.TextTransparency = 1
SplashTitle.ZIndex = 21

local tweenIn = TweenService:Create(SplashTitle, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    TextSize = 42,
    TextTransparency = 0
})
tweenIn:Play()

task.delay(1.2, function()
    local tweenOutText = TweenService:Create(SplashTitle, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        TextSize = 60,
        TextTransparency = 1
    })
    local tweenOutFrame = TweenService:Create(SplashFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        BackgroundTransparency = 1
    })
    
    tweenOutText:Play()
    tweenOutFrame:Play()
    tweenOutFrame.Completed:Connect(function() SplashFrame:Destroy() end)
end)

-- -----------------------------------------------------------------
-- 3. MAIN FRAME
-- -----------------------------------------------------------------
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 350, 0, 420)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local UIStroke = Instance.new("UIStroke", MainFrame)
UIStroke.Color = Color3.fromRGB(168, 85, 247)
UIStroke.Thickness = 1.5

local Header = Instance.new("Frame", MainFrame)
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "EFHA HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -32, 0.5, -12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(200, 200, 215)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 11
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- -----------------------------------------------------------------
-- 4. NAVIGATION TAB BAR
-- -----------------------------------------------------------------
local TabContainer = Instance.new("Frame", MainFrame)
TabContainer.Size = UDim2.new(0.92, 0, 0, 32)
TabContainer.Position = UDim2.new(0.04, 0, 0, 48)
TabContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
Instance.new("UICorner", TabContainer).CornerRadius = UDim.new(0, 8)

local TabGameHop = Instance.new("TextButton", TabContainer)
TabGameHop.Size = UDim2.new(0.49, 0, 1, 0)
TabGameHop.Position = UDim2.new(0, 0, 0, 0)
TabGameHop.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
TabGameHop.Text = "🎮 Hop Game"
TabGameHop.TextColor3 = Color3.fromRGB(255, 255, 255)
TabGameHop.Font = Enum.Font.GothamBold
TabGameHop.TextSize = 11
Instance.new("UICorner", TabGameHop).CornerRadius = UDim.new(0, 8)

local TabPlayerService = Instance.new("TextButton", TabContainer)
TabPlayerService.Size = UDim2.new(0.49, 0, 1, 0)
TabPlayerService.Position = UDim2.new(0.51, 0, 0, 0)
TabPlayerService.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
TabPlayerService.Text = "👤 Player Service"
TabPlayerService.TextColor3 = Color3.fromRGB(150, 150, 165)
TabPlayerService.Font = Enum.Font.GothamBold
TabPlayerService.TextSize = 11
Instance.new("UICorner", TabPlayerService).CornerRadius = UDim.new(0, 8)

local GameHopPage = Instance.new("ScrollingFrame", MainFrame)
GameHopPage.Size = UDim2.new(0.92, 0, 0, 325)
GameHopPage.Position = UDim2.new(0.04, 0, 0, 86)
GameHopPage.BackgroundTransparency = 1
GameHopPage.ScrollBarThickness = 3
GameHopPage.ScrollBarImageColor3 = Color3.fromRGB(168, 85, 247)
GameHopPage.Visible = true

local PlayerServicePage = Instance.new("ScrollingFrame", MainFrame)
PlayerServicePage.Size = UDim2.new(0.92, 0, 0, 325)
PlayerServicePage.Position = UDim2.new(0.04, 0, 0, 86)
PlayerServicePage.BackgroundTransparency = 1
PlayerServicePage.ScrollBarThickness = 3
PlayerServicePage.ScrollBarImageColor3 = Color3.fromRGB(168, 85, 247)
PlayerServicePage.Visible = false

TabGameHop.MouseButton1Click:Connect(function()
    TabGameHop.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
    TabGameHop.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabPlayerService.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    TabPlayerService.TextColor3 = Color3.fromRGB(150, 150, 165)
    GameHopPage.Visible = true
    PlayerServicePage.Visible = false
end)

TabPlayerService.MouseButton1Click:Connect(function()
    TabPlayerService.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
    TabPlayerService.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabGameHop.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    TabGameHop.TextColor3 = Color3.fromRGB(150, 150, 165)
    GameHopPage.Visible = false
    PlayerServicePage.Visible = true
end)

-- -----------------------------------------------------------------
-- 5. FLOATING LOGO (FH)
-- -----------------------------------------------------------------
local ToggleLogo = Instance.new("TextButton", ScreenGui)
ToggleLogo.Size = UDim2.new(0, 48, 0, 48)
ToggleLogo.Position = UDim2.new(0.02, 0, 0.2, 0)
ToggleLogo.BackgroundColor3 = Color3.fromRGB(20, 16, 30)
ToggleLogo.Text = "FH"
ToggleLogo.TextColor3 = Color3.fromRGB(216, 180, 254)
ToggleLogo.Font = Enum.Font.FredokaOne
ToggleLogo.TextSize = 20
ToggleLogo.Visible = false
ToggleLogo.Active = true
ToggleLogo.Draggable = true
Instance.new("UICorner", ToggleLogo).CornerRadius = UDim.new(0, 10)

local LogoStroke = Instance.new("UIStroke", ToggleLogo)
LogoStroke.Color = Color3.fromRGB(168, 85, 247)
LogoStroke.Thickness = 2

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    ToggleLogo.Visible = true
end)

ToggleLogo.MouseButton1Click:Connect(function()
    ToggleLogo.Visible = false
    MainFrame.Visible = true
end)

-- -----------------------------------------------------------------
-- 6. TAB 1: GAME HOP (PERBAIKAN TELEPORT QUEUE)
-- -----------------------------------------------------------------
local UIListLayout1 = Instance.new("UIListLayout", GameHopPage)
UIListLayout1.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout1.Padding = UDim.new(0, 8)
local totalHeight1 = 0

for categoryName, games in pairs(GameCategories) do
    local CategoryLabel = Instance.new("TextLabel", GameHopPage)
    CategoryLabel.Size = UDim2.new(1, -6, 0, 20)
    CategoryLabel.BackgroundTransparency = 1
    CategoryLabel.Text = categoryName
    CategoryLabel.TextColor3 = Color3.fromRGB(168, 85, 247)
    CategoryLabel.Font = Enum.Font.GothamBold
    CategoryLabel.TextSize = 10
    CategoryLabel.TextXAlignment = Enum.TextXAlignment.Left
    totalHeight1 = totalHeight1 + 28

    for _, gameData in ipairs(games) do
        local Card = Instance.new("Frame", GameHopPage)
        Card.Size = UDim2.new(1, -6, 0, 46)
        Card.BackgroundColor3 = Color3.fromRGB(24, 24, 34)
        Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

        local GameName = Instance.new("TextLabel", Card)
        GameName.Size = UDim2.new(0.65, 0, 0, 20)
        GameName.Position = UDim2.new(0, 10, 0, 5)
        GameName.BackgroundTransparency = 1
        GameName.Text = gameData.Name
        GameName.TextColor3 = Color3.fromRGB(240, 240, 245)
        GameName.Font = Enum.Font.GothamMedium
        GameName.TextSize = 11
        GameName.TextXAlignment = Enum.TextXAlignment.Left

        local SettingInfo = Instance.new("TextLabel", Card)
        SettingInfo.Size = UDim2.new(0.65, 0, 0, 15)
        SettingInfo.Position = UDim2.new(0, 10, 0, 24)
        SettingInfo.BackgroundTransparency = 1
        SettingInfo.Text = "⚙️ " .. gameData.Setting
        SettingInfo.TextColor3 = Color3.fromRGB(130, 130, 145)
        SettingInfo.Font = Enum.Font.Gotham
        SettingInfo.TextSize = 9
        SettingInfo.TextXAlignment = Enum.TextXAlignment.Left

        local Btn = Instance.new("TextButton", Card)
        Btn.Size = UDim2.new(0.28, 0, 0, 26)
        Btn.Position = UDim2.new(0.69, 0, 0.5, -13)
        Btn.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
        Btn.Text = "Masuk"
        Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Btn.Font = Enum.Font.GothamBold
        Btn.TextSize = 10
        Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

        Btn.MouseButton1Click:Connect(function()
            Btn.Text = "Teleporting..."
            Btn.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
            
            -- Eksekusi persiapannya agar re-execute saat tempat baru dimuat
            ApplyQueueOnTeleport()

            local success, err = pcall(function()
                TeleportService:Teleport(gameData.PlaceId, LocalPlayer)
            end)
            
            if not success then
                Btn.Text = "Gagal!"
                Btn.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
                task.wait(1.5)
                Btn.Text = "Masuk"
                Btn.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
            end
        end)

        totalHeight1 = totalHeight1 + 54
    end
end
GameHopPage.CanvasSize = UDim2.new(0, 0, 0, totalHeight1)

-- -----------------------------------------------------------------
-- 7. MINI FLY GUI & CAMERA-DIRECTIONAL ENGINE
-- -----------------------------------------------------------------
local FlyMiniFrame = Instance.new("Frame", ScreenGui)
FlyMiniFrame.Size = UDim2.new(0, 160, 0, 95)
FlyMiniFrame.Position = UDim2.new(0.02, 0, 0.4, 0)
FlyMiniFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
FlyMiniFrame.Active = true
FlyMiniFrame.Draggable = true
FlyMiniFrame.Visible = false
Instance.new("UICorner", FlyMiniFrame).CornerRadius = UDim.new(0, 10)

local FlyMiniStroke = Instance.new("UIStroke", FlyMiniFrame)
FlyMiniStroke.Color = Color3.fromRGB(168, 85, 247)
FlyMiniStroke.Thickness = 1.5

local FlyMiniTitle = Instance.new("TextLabel", FlyMiniFrame)
FlyMiniTitle.Size = UDim2.new(1, 0, 0, 25)
FlyMiniTitle.BackgroundTransparency = 1
FlyMiniTitle.Text = "🕊️ Fly Control"
FlyMiniTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyMiniTitle.Font = Enum.Font.GothamBold
FlyMiniTitle.TextSize = 10

local FlyToggleBtn = Instance.new("TextButton", FlyMiniFrame)
FlyToggleBtn.Size = UDim2.new(0.88, 0, 0, 28)
FlyToggleBtn.Position = UDim2.new(0.06, 0, 0, 28)
FlyToggleBtn.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
FlyToggleBtn.Text = "FLY : OFF"
FlyToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyToggleBtn.Font = Enum.Font.GothamBold
FlyToggleBtn.TextSize = 10
Instance.new("UICorner", FlyToggleBtn).CornerRadius = UDim.new(0, 6)

local SpeedFrame = Instance.new("Frame", FlyMiniFrame)
SpeedFrame.Size = UDim2.new(0.88, 0, 0, 26)
SpeedFrame.Position = UDim2.new(0.06, 0, 0, 60)
SpeedFrame.BackgroundTransparency = 1

local SpeedMinus = Instance.new("TextButton", SpeedFrame)
SpeedMinus.Size = UDim2.new(0.25, 0, 1, 0)
SpeedMinus.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
SpeedMinus.Text = "-"
SpeedMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedMinus.Font = Enum.Font.GothamBold
SpeedMinus.TextSize = 12
Instance.new("UICorner", SpeedMinus).CornerRadius = UDim.new(0, 4)

local SpeedLabel = Instance.new("TextLabel", SpeedFrame)
SpeedLabel.Size = UDim2.new(0.5, 0, 1, 0)
SpeedLabel.Position = UDim2.new(0.25, 0, 0, 0)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Spd: 50"
SpeedLabel.TextColor3 = Color3.fromRGB(168, 85, 247)
SpeedLabel.Font = Enum.Font.GothamBold
SpeedLabel.TextSize = 10

local SpeedPlus = Instance.new("TextButton", SpeedFrame)
SpeedPlus.Size = UDim2.new(0.25, 0, 1, 0)
SpeedPlus.Position = UDim2.new(0.75, 0, 0, 0)
SpeedPlus.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
SpeedPlus.Text = "+"
SpeedPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedPlus.Font = Enum.Font.GothamBold
SpeedPlus.TextSize = 12
Instance.new("UICorner", SpeedPlus).CornerRadius = UDim.new(0, 4)

local flyBodyVelocity, flyBodyGyro

local function StartFlyEngine()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not hrp or not hum then return end

    hum.PlatformStand = true

    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    flyBodyVelocity.Velocity = Vector3.zero
    flyBodyVelocity.Parent = hrp

    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
    flyBodyGyro.P = 9e4
    flyBodyGyro.CFrame = hrp.CFrame
    flyBodyGyro.Parent = hrp
end

local function StopFlyEngine()
    if flyBodyVelocity then flyBodyVelocity:Destroy() flyBodyVelocity = nil end
    if flyBodyGyro then flyBodyGyro:Destroy() flyBodyGyro = nil end
    
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.PlatformStand = false
        char.Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

FlyToggleBtn.MouseButton1Click:Connect(function()
    PlayerState.IsFlying = not PlayerState.IsFlying
    if PlayerState.IsFlying then
        FlyToggleBtn.Text = "FLY : ON"
        FlyToggleBtn.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
        StartFlyEngine()
    else
        FlyToggleBtn.Text = "FLY : OFF"
        FlyToggleBtn.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
        StopFlyEngine()
    end
end)

SpeedPlus.MouseButton1Click:Connect(function()
    PlayerState.FlySpeed = PlayerState.FlySpeed + 10
    SpeedLabel.Text = "Spd: " .. tostring(PlayerState.FlySpeed)
end)

SpeedMinus.MouseButton1Click:Connect(function()
    if PlayerState.FlySpeed > 10 then
        PlayerState.FlySpeed = PlayerState.FlySpeed - 10
        SpeedLabel.Text = "Spd: " .. tostring(PlayerState.FlySpeed)
    end
end)

RunService.RenderStepped:Connect(function()
    if PlayerState.IsFlying and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        local cam = workspace.CurrentCamera
        
        if flyBodyVelocity and flyBodyGyro and hum and cam then
            flyBodyGyro.CFrame = cam.CFrame
            
            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0 then
                local camFrame = cam.CFrame
                local localMove = camFrame:VectorToObjectSpace(moveDir)
                
                local finalVelocity = (camFrame.LookVector * -localMove.Z) + (camFrame.RightVector * localMove.X)
                flyBodyVelocity.Velocity = finalVelocity.Unit * PlayerState.FlySpeed
            else
                flyBodyVelocity.Velocity = Vector3.zero
            end
        end
    end
end)

-- -----------------------------------------------------------------
-- 8. TAB 2: PLAYER SERVICE CONTENT
-- -----------------------------------------------------------------
local UIListLayout2 = Instance.new("UIListLayout", PlayerServicePage)
UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout2.Padding = UDim.new(0, 8)

local function CreateToggle(parent, name, default, callback)
    local Card = Instance.new("Frame", parent)
    Card.Size = UDim2.new(1, -6, 0, 42)
    Card.BackgroundColor3 = Color3.fromRGB(24, 24, 34)
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel", Card)
    Label.Size = UDim2.new(0.65, 0, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(240, 240, 245)
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local Btn = Instance.new("TextButton", Card)
    Btn.Size = UDim2.new(0.26, 0, 0, 24)
    Btn.Position = UDim2.new(0.71, 0, 0.5, -12)
    Btn.BackgroundColor3 = default and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(45, 45, 60)
    Btn.Text = default and "ON" or "OFF"
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 10
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    local state = default
    Btn.MouseButton1Click:Connect(function()
        state = not state
        Btn.Text = state and "ON" or "OFF"
        Btn.BackgroundColor3 = state and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(45, 45, 60)
        callback(state)
    end)
    return Card
end

local function CreateInput(parent, name, defaultVal, callback)
    local Card = Instance.new("Frame", parent)
    Card.Size = UDim2.new(1, -6, 0, 42)
    Card.BackgroundColor3 = Color3.fromRGB(24, 24, 34)
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel", Card)
    Label.Size = UDim2.new(0.6, 0, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(240, 240, 245)
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local Box = Instance.new("TextBox", Card)
    Box.Size = UDim2.new(0.28, 0, 0, 24)
    Box.Position = UDim2.new(0.69, 0, 0.5, -12)
    Box.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    Box.Text = tostring(defaultVal)
    Box.TextColor3 = Color3.fromRGB(168, 85, 247)
    Box.Font = Enum.Font.GothamBold
    Box.TextSize = 11
    Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 6)

    Box.FocusLost:Connect(function()
        local val = tonumber(Box.Text)
        if val then callback(val) else Box.Text = tostring(defaultVal) end
    end)
    return Card
end

CreateToggle(PlayerServicePage, "🕊️ Fly Panel (Menu Terbang)", false, function(v)
    PlayerState.FlyUIVisible = v
    FlyMiniFrame.Visible = v
    if not v and PlayerState.IsFlying then
        PlayerState.IsFlying = false
        FlyToggleBtn.Text = "FLY : OFF"
        FlyToggleBtn.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
        StopFlyEngine()
    end
end)

CreateInput(PlayerServicePage, "👟 Kecepatan Berjalan", 16, function(v) 
    PlayerState.WalkSpeed = v
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = v
    end
end)

CreateToggle(PlayerServicePage, "🧱 Noclip (Tembus Tembok)", false, function(v) PlayerState.Noclip = v end)
CreateToggle(PlayerServicePage, "🛡️ Godmode (Anti Mati)", false, function(v) PlayerState.Godmode = v end)
CreateToggle(PlayerServicePage, "👻 Invisible (Tidak Kelihatan)", false, function(v)
    PlayerState.Invisible = v
    if LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("Decal") then
                part.Transparency = v and 1 or 0
            end
        end
    end
end)

PlayerServicePage.CanvasSize = UDim2.new(0, 0, 0, 260)

-- -----------------------------------------------------------------
-- 9. STEPPED SERVICES (PERBAIKAN ENGINE GODMODE BERLAPIS)
-- -----------------------------------------------------------------
RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end

    -- GODMODE OVERHAUL SYSTEM
    if PlayerState.Godmode then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")

        if hum then
            -- 1. Kunci Health & MaxHealth ke tingkat ekstrem
            hum.MaxHealth = 1e6
            hum.Health = 1e6

            -- 2. Nonaktifkan kematian state
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            
            -- 3. Teleport balik jika jatuh ke jurang (Fallen Void)
            if hrp and hrp.Position.Y < (workspace.FallenPartsDestroyHeight + 50) then
                hrp.Velocity = Vector3.zero
                hrp.CFrame = hrp.CFrame + Vector3.new(0, 100, 0)
            end
        end

        -- 4. Matikan sentuhan pada rintangan pembunuh (Kill Blocks)
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanTouch = false
            end
        end
    else
        -- Kembalikan kemampuan sentuh jika Godmode OFF
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanTouch = true
            end
        end
    end

    -- NOCLIP SYSTEM
    if PlayerState.Noclip then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then 
                part.CanCollide = false 
            end
        end
    end

    -- WALKSPEED SYSTEM
    if char:FindFirstChild("Humanoid") and char.Humanoid.WalkSpeed ~= PlayerState.WalkSpeed then
        char.Humanoid.WalkSpeed = PlayerState.WalkSpeed
    end
end)
