-- =================================================================
-- EFHA HUB | FULLSCREEN INTRO (faqih LUA) + AUTO EXECUTE & HOP SERVER
-- =================================================================

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 10)

if PlayerGui:FindFirstChild("FaqihhHubModern") then
    PlayerGui.FaqihhHubModern:Destroy()
end

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

-- API Deteksi Kompatibilitas Auto Execute Multi-Eksekutor
local get_queue = queue_on_teleport 
    or (syn and syn.queue_on_teleport) 
    or (fluxus and fluxus.queue_on_teleport) 
    or queueonteleport

-- CONFIG MANAGER & SYSTEM STATE
local ConfigFile = "EFHA_HUB_Config.json"

local PlayerState = {
    FlyUIVisible = false,
    IsFlying = false,
    FlySpeed = 50,
    Noclip = false,
    Godmode = false,
    Invisible = false,
    WalkSpeedEnabled = false,
    WalkSpeed = 50,
    TargetPlayerCount = 2,
    AutoExecuteOnHop = true,
    RawScriptURL = "" -- Tempelkan Link Raw Script GitHub di sini jika ada
}

local function SaveConfigData()
    if writefile then
        local dataToSave = {
            FlySpeed = PlayerState.FlySpeed,
            Noclip = PlayerState.Noclip,
            Godmode = PlayerState.Godmode,
            Invisible = PlayerState.Invisible,
            WalkSpeedEnabled = PlayerState.WalkSpeedEnabled,
            WalkSpeed = PlayerState.WalkSpeed,
            TargetPlayerCount = PlayerState.TargetPlayerCount,
            AutoExecuteOnHop = PlayerState.AutoExecuteOnHop,
            RawScriptURL = PlayerState.RawScriptURL
        }
        pcall(function()
            writefile(ConfigFile, HttpService:JSONEncode(dataToSave))
        end)
    end
end

local function LoadConfigData()
    if readfile and isfile and isfile(ConfigFile) then
        pcall(function()
            local decoded = HttpService:JSONDecode(readfile(ConfigFile))
            if decoded then
                for k, v in pairs(decoded) do
                    PlayerState[k] = v
                end
            end
        end)
    end
end

LoadConfigData()

-- SISTEM AUTO EXECUTE HANDLER
local function ApplyAutoExecute()
    if PlayerState.AutoExecuteOnHop and get_queue then
        SaveConfigData()
        
        local execScript = ""
        if PlayerState.RawScriptURL ~= "" then
            execScript = string.format([[
                repeat task.wait() until game:IsLoaded()
                task.wait(1)
                loadstring(game:HttpGet("%s"))()
            ]], PlayerState.RawScriptURL)
        else
            execScript = [[
                repeat task.wait() until game:IsLoaded()
                task.wait(1)
                if isfile and isfile("EFHA_HUB_Config.json") then
                    print("[EFHA HUB] Auto-reloaded successfully!")
                end
            ]]
        end

        pcall(function()
            get_queue(execScript)
        end)
    end
end

-- BASE GUI CONTAINER
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FaqihhHubModern"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- -----------------------------------------------------------------
-- ANIMASI INTRO FULLSCREEN: MUNCUL DARI BAWAH & MEMUDAR BAWAH KE ATAS
-- -----------------------------------------------------------------
local FullscreenIntro = Instance.new("Frame", ScreenGui)
FullscreenIntro.Name = "FullscreenIntro"
FullscreenIntro.Size = UDim2.new(1, 0, 1, 0)
FullscreenIntro.Position = UDim2.new(0, 0, 1, 0) -- Berada di bawah layar awal
FullscreenIntro.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
FullscreenIntro.BorderSizePixel = 0
FullscreenIntro.ZIndex = 100

-- Gradient untuk efek memudar (fade out) dari bawah ke atas
local FrameGradient = Instance.new("UIGradient", FullscreenIntro)
FrameGradient.Rotation = 90 -- Arah tegak lurus (bawah ke atas)
FrameGradient.Offset = Vector2.new(0, 0)
FrameGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(1, 0)
})

local IntroText = Instance.new("TextLabel", FullscreenIntro)
IntroText.Size = UDim2.new(1, 0, 0, 100)
IntroText.Position = UDim2.new(0, 0, 0.5, -50)
IntroText.BackgroundTransparency = 1
IntroText.Text = "faqih LUA"
IntroText.TextColor3 = Color3.fromRGB(168, 85, 247)
IntroText.TextTransparency = 0
IntroText.Font = Enum.Font.FredokaOne
IntroText.TextSize = 48
IntroText.ZIndex = 101

local IntroSubtext = Instance.new("TextLabel", FullscreenIntro)
IntroSubtext.Size = UDim2.new(1, 0, 0, 30)
IntroSubtext.Position = UDim2.new(0, 0, 0.5, 20)
IntroSubtext.BackgroundTransparency = 1
IntroSubtext.Text = "EFHA HUB LOADED"
IntroSubtext.TextColor3 = Color3.fromRGB(200, 200, 220)
IntroSubtext.TextTransparency = 0
IntroSubtext.Font = Enum.Font.GothamBold
IntroSubtext.TextSize = 12
IntroSubtext.ZIndex = 101

task.spawn(function()
    local slideInInfo = TweenInfo.new(0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local fadeOutInfo = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    
    -- 1. MUNCUL DARI BAWAH: Naik dari bawah menutupi seluruh layar (Y: 1 -> 0)
    local tweenSlideIn = TweenService:Create(FullscreenIntro, slideInInfo, {
        Position = UDim2.new(0, 0, 0, 0)
    })
    tweenSlideIn:Play()
    tweenSlideIn.Completed:Wait()

    -- 2. WAKTU TUNGGU: Tahan layar beberapa saat
    task.wait(1.5)

    -- 3. MEMUDAR DARI BAWAH KE ATAS:
    -- Gradien bergeser ke atas untuk sapuan fade out background dari bawah
    TweenService:Create(FrameGradient, fadeOutInfo, {
        Offset = Vector2.new(0, -1)
    }):Play()
    
    -- Teks ikut memudar perlahan
    TweenService:Create(IntroText, fadeOutInfo, { TextTransparency = 1 }):Play()
    local tweenTextFade = TweenService:Create(IntroSubtext, fadeOutInfo, { TextTransparency = 1 })
    tweenTextFade:Play()
    tweenTextFade.Completed:Wait()

    -- Hapus intro dari memori setelah selesai
    FullscreenIntro:Destroy()
end)

-- -----------------------------------------------------------------
-- MAIN FRAME & INTERFACE
-- -----------------------------------------------------------------
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 360, 0, 410)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -205)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local UIStroke = Instance.new("UIStroke", MainFrame)
UIStroke.Color = Color3.fromRGB(168, 85, 247)
UIStroke.Thickness = 1.5

-- Header
local Header = Instance.new("Frame", MainFrame)
Header.Size = UDim2.new(1, 0, 0, 40)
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

-- TAB CONTAINER
local TabContainer = Instance.new("Frame", MainFrame)
TabContainer.Size = UDim2.new(0.92, 0, 0, 38)
TabContainer.Position = UDim2.new(0.04, 0, 0, 48)
TabContainer.BackgroundTransparency = 1

local ServerHopTabBtn = Instance.new("TextButton", TabContainer)
ServerHopTabBtn.Size = UDim2.new(0.48, 0, 1, 0)
ServerHopTabBtn.Position = UDim2.new(0, 0, 0, 0)
ServerHopTabBtn.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
ServerHopTabBtn.Text = "🌐 Server Hop"
ServerHopTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ServerHopTabBtn.Font = Enum.Font.GothamBold
ServerHopTabBtn.TextSize = 11
Instance.new("UICorner", ServerHopTabBtn).CornerRadius = UDim.new(0, 8)

local PlayerServiceTabBtn = Instance.new("TextButton", TabContainer)
PlayerServiceTabBtn.Size = UDim2.new(0.48, 0, 1, 0)
PlayerServiceTabBtn.Position = UDim2.new(0.52, 0, 0, 0)
PlayerServiceTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
PlayerServiceTabBtn.Text = "👤 Player Service"
PlayerServiceTabBtn.TextColor3 = Color3.fromRGB(160, 160, 175)
PlayerServiceTabBtn.Font = Enum.Font.GothamBold
PlayerServiceTabBtn.TextSize = 11
Instance.new("UICorner", PlayerServiceTabBtn).CornerRadius = UDim.new(0, 8)

-- FLOATING LOGO (FH TOGGLE)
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

-- MINI FLY CONTROL PANEL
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
SpeedLabel.Text = "Spd: " .. tostring(PlayerState.FlySpeed)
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
    SaveConfigData()
end)

SpeedMinus.MouseButton1Click:Connect(function()
    if PlayerState.FlySpeed > 10 then
        PlayerState.FlySpeed = PlayerState.FlySpeed - 10
        SpeedLabel.Text = "Spd: " .. tostring(PlayerState.FlySpeed)
        SaveConfigData()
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

-- PAGES CONTAINER
local PlayerServicePage = Instance.new("ScrollingFrame", MainFrame)
PlayerServicePage.Size = UDim2.new(0.92, 0, 0, 300)
PlayerServicePage.Position = UDim2.new(0.04, 0, 0, 95)
PlayerServicePage.BackgroundTransparency = 1
PlayerServicePage.ScrollBarThickness = 3
PlayerServicePage.ScrollBarImageColor3 = Color3.fromRGB(168, 85, 247)
PlayerServicePage.Visible = false

local UIListLayout = Instance.new("UIListLayout", PlayerServicePage)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)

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
        SaveConfigData()
    end)
    return Card
end

local function CreateSpeedControl(parent, name, defaultSpeed, callbackToggle, callbackSpeed)
    local Card = Instance.new("Frame", parent)
    Card.Size = UDim2.new(1, -6, 0, 42)
    Card.BackgroundColor3 = Color3.fromRGB(24, 24, 34)
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel", Card)
    Label.Size = UDim2.new(0.45, 0, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(240, 240, 245)
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local Box = Instance.new("TextBox", Card)
    Box.Size = UDim2.new(0.2, 0, 0, 24)
    Box.Position = UDim2.new(0.48, 0, 0.5, -12)
    Box.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    Box.Text = tostring(defaultSpeed)
    Box.TextColor3 = Color3.fromRGB(168, 85, 247)
    Box.Font = Enum.Font.GothamBold
    Box.TextSize = 11
    Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 6)

    local Btn = Instance.new("TextButton", Card)
    Btn.Size = UDim2.new(0.24, 0, 0, 24)
    Btn.Position = UDim2.new(0.73, 0, 0.5, -12)
    Btn.BackgroundColor3 = PlayerState.WalkSpeedEnabled and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(45, 45, 60)
    Btn.Text = PlayerState.WalkSpeedEnabled and "ON" or "OFF"
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 10
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    local state = PlayerState.WalkSpeedEnabled
    Btn.MouseButton1Click:Connect(function()
        state = not state
        Btn.Text = state and "ON" or "OFF"
        Btn.BackgroundColor3 = state and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(45, 45, 60)
        callbackToggle(state)
        SaveConfigData()
    end)

    Box.FocusLost:Connect(function()
        local val = tonumber(Box.Text)
        if val then 
            callbackSpeed(val)
            SaveConfigData()
        else 
            Box.Text = tostring(defaultSpeed) 
        end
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

CreateSpeedControl(PlayerServicePage, "👟 Kecepatan Berjalan", PlayerState.WalkSpeed, 
    function(enabled)
        PlayerState.WalkSpeedEnabled = enabled
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = enabled and PlayerState.WalkSpeed or 16
        end
    end,
    function(speedVal)
        PlayerState.WalkSpeed = speedVal
        if PlayerState.WalkSpeedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = speedVal
        end
    end
)

CreateToggle(PlayerServicePage, "🧱 Noclip (Tembus Tembok)", PlayerState.Noclip, function(v) PlayerState.Noclip = v end)
CreateToggle(PlayerServicePage, "🛡️ Godmode (Anti Mati)", PlayerState.Godmode, function(v) PlayerState.Godmode = v end)
CreateToggle(PlayerServicePage, "👻 Invisible (Tidak Kelihatan)", PlayerState.Invisible, function(v)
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

-- PAGE 2: SERVER HOP PAGE
local ServerHopPage = Instance.new("ScrollingFrame", MainFrame)
ServerHopPage.Size = UDim2.new(0.92, 0, 0, 300)
ServerHopPage.Position = UDim2.new(0.04, 0, 0, 95)
ServerHopPage.BackgroundTransparency = 1
ServerHopPage.ScrollBarThickness = 3
ServerHopPage.ScrollBarImageColor3 = Color3.fromRGB(168, 85, 247)
ServerHopPage.Visible = true

local UIListLayout2 = Instance.new("UIListLayout", ServerHopPage)
UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout2.Padding = UDim.new(0, 8)

local HopCard = Instance.new("Frame", ServerHopPage)
HopCard.Size = UDim2.new(1, -6, 0, 160)
HopCard.BackgroundColor3 = Color3.fromRGB(24, 24, 34)
Instance.new("UICorner", HopCard).CornerRadius = UDim.new(0, 10)

local InputFrame = Instance.new("Frame", HopCard)
InputFrame.Size = UDim2.new(0.9, 0, 0, 28)
InputFrame.Position = UDim2.new(0.05, 0, 0.08, 0)
InputFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
Instance.new("UICorner", InputFrame).CornerRadius = UDim.new(0, 6)

local InputLabel = Instance.new("TextLabel", InputFrame)
InputLabel.Size = UDim2.new(0.7, 0, 1, 0)
InputLabel.Position = UDim2.new(0.05, 0, 0, 0)
InputLabel.BackgroundTransparency = 1
InputLabel.Text = "Target Maks Player:"
InputLabel.TextColor3 = Color3.fromRGB(200, 200, 215)
InputLabel.Font = Enum.Font.GothamMedium
InputLabel.TextSize = 10
InputLabel.TextXAlignment = Enum.TextXAlignment.Left

local InputBox = Instance.new("TextBox", InputFrame)
InputBox.Size = UDim2.new(0.2, 0, 0, 20)
InputBox.Position = UDim2.new(0.75, 0, 0.5, -10)
InputBox.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
InputBox.Text = tostring(PlayerState.TargetPlayerCount)
InputBox.TextColor3 = Color3.fromRGB(168, 85, 247)
InputBox.Font = Enum.Font.GothamBold
InputBox.TextSize = 10
Instance.new("UICorner", InputBox).CornerRadius = UDim.new(0, 4)

local HopStatusLabel = Instance.new("TextLabel", HopCard)
HopStatusLabel.Size = UDim2.new(0.9, 0, 0, 25)
HopStatusLabel.Position = UDim2.new(0.05, 0, 0.28, 0)
HopStatusLabel.BackgroundTransparency = 1
HopStatusLabel.Text = "Status: Ready"
HopStatusLabel.TextColor3 = Color3.fromRGB(170, 170, 185)
HopStatusLabel.Font = Enum.Font.Gotham
HopStatusLabel.TextSize = 10

local HopButton = Instance.new("TextButton", HopCard)
HopButton.Size = UDim2.new(0.9, 0, 0, 36)
HopButton.Position = UDim2.new(0.05, 0, 0.46, 0)
HopButton.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
HopButton.Text = "⚡ CARI SERVER (" .. tostring(PlayerState.TargetPlayerCount) .. " PLAYER)"
HopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
HopButton.Font = Enum.Font.GothamBold
HopButton.TextSize = 11
Instance.new("UICorner", HopButton).CornerRadius = UDim.new(0, 8)

local RejoinBtn = Instance.new("TextButton", HopCard)
RejoinBtn.Size = UDim2.new(0.9, 0, 0, 28)
RejoinBtn.Position = UDim2.new(0.05, 0, 0.73, 0)
RejoinBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
RejoinBtn.Text = "🔄 Rejoin Server Ini"
RejoinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RejoinBtn.Font = Enum.Font.GothamMedium
RejoinBtn.TextSize = 10
Instance.new("UICorner", RejoinBtn).CornerRadius = UDim.new(0, 6)

InputBox.FocusLost:Connect(function()
    local val = tonumber(InputBox.Text)
    if val and val > 0 then
        PlayerState.TargetPlayerCount = val
        SaveConfigData()
    else
        InputBox.Text = tostring(PlayerState.TargetPlayerCount)
    end
end)

InputBox:GetPropertyChangedSignal("Text"):Connect(function()
    local val = tonumber(InputBox.Text)
    if val then
        HopButton.Text = "⚡ CARI SERVER (" .. tostring(val) .. " PLAYER)"
    end
end)

CreateToggle(ServerHopPage, "⚡ Auto Execute (On Hop)", PlayerState.AutoExecuteOnHop, function(v)
    PlayerState.AutoExecuteOnHop = v
    SaveConfigData()
end)

ServerHopPage.CanvasSize = UDim2.new(0, 0, 0, 280)

-- TAB SWITCH
PlayerServiceTabBtn.MouseButton1Click:Connect(function()
    PlayerServicePage.Visible = true
    ServerHopPage.Visible = false
    PlayerServiceTabBtn.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
    PlayerServiceTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ServerHopTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    ServerHopTabBtn.TextColor3 = Color3.fromRGB(160, 160, 175)
end)

ServerHopTabBtn.MouseButton1Click:Connect(function()
    PlayerServicePage.Visible = false
    ServerHopPage.Visible = true
    ServerHopTabBtn.BackgroundColor3 = Color3.fromRGB(168, 85, 247)
    ServerHopTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    PlayerServiceTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    PlayerServiceTabBtn.TextColor3 = Color3.fromRGB(160, 160, 175)
end)

-- LOGIKA SERVER HOP
local function HopToTargetServer()
    local targetNum = PlayerState.TargetPlayerCount
    HopStatusLabel.Text = "Status: Memindai server..."
    
    task.spawn(function()
        local placeId = game.PlaceId
        local currentJobId = game.JobId
        local cursor = ""
        local matchedServer = nil
        local backupServer = nil
        local pageCount = 0

        while pageCount < 8 do
            pageCount = pageCount + 1
            local url = "https://games.roblox.com/v1/games/" .. tostring(placeId) .. "/servers/Public?sortOrder=Asc&limit=100"
            if cursor ~= "" then
                url = url .. "&cursor=" .. cursor
            end

            local success, response = pcall(function()
                return game:HttpGet(url)
            end)

            if success and response then
                local data = HttpService:JSONDecode(response)
                if data and data.data then
                    for _, server in ipairs(data.data) do
                        if server.id ~= currentJobId and server.playing > 0 then
                            if server.playing == targetNum then
                                matchedServer = server
                                break
                            elseif server.playing <= targetNum and not backupServer then
                                backupServer = server
                            end
                        end
                    end
                    if matchedServer then break end
                    if data.nextPageCursor then cursor = data.nextPageCursor else break end
                else
                    break
                end
            else
                break
            end
            task.wait(0.1)
        end

        local finalTarget = matchedServer or backupServer

        if finalTarget then
            HopStatusLabel.Text = "Teleporting..."
            ApplyAutoExecute()
            TeleportService:TeleportToPlaceInstance(placeId, finalTarget.id, LocalPlayer)
        else
            HopStatusLabel.Text = "Tidak ditemukan server yang cocok."
        end
    end)
end

HopButton.MouseButton1Click:Connect(HopToTargetServer)

RejoinBtn.MouseButton1Click:Connect(function()
    HopStatusLabel.Text = "Rejoining..."
    ApplyAutoExecute()
    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)

-- STEPPED SERVICES
RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end

    if PlayerState.Godmode then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")

        if hum then
            hum.MaxHealth = 1e6
            hum.Health = 1e6
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            
            if hrp and hrp.Position.Y < (workspace.FallenPartsDestroyHeight + 50) then
                hrp.Velocity = Vector3.zero
                hrp.CFrame = hrp.CFrame + Vector3.new(0, 100, 0)
            end
        end

        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanTouch = false end
        end
    else
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanTouch = true end
        end
    end

    if PlayerState.Noclip then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end

    local targetSpeed = PlayerState.WalkSpeedEnabled and PlayerState.WalkSpeed or 16
    if char:FindFirstChild("Humanoid") and char.Humanoid.WalkSpeed ~= targetSpeed then
        char.Humanoid.WalkSpeed = targetSpeed
    end
end)
