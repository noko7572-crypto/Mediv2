-- ============================================================
-- [ CRIMINALITY PRO — By medi softs ]
-- ============================================================
-- Ключ: Medibytemno
-- ============================================================

local CoreGui = game:GetService("CoreGui")
local VALID_KEY = "Medibytemno"
local ScriptEnabled = false

local function CheckKey(InputKey)
    if InputKey == VALID_KEY then
        ScriptEnabled = true
        print("[By medi softs] Ключ принят!")
        return true
    else
        ScriptEnabled = false
        print("[By medi softs] Неверный ключ!")
        return false
    end
end

local function AddMediWatermark()
    pcall(function()
        local WatermarkGui = Instance.new("ScreenGui")
        WatermarkGui.Name = "MediWatermark"
        WatermarkGui.Parent = CoreGui
        WatermarkGui.ResetOnSpawn = false
        WatermarkGui.IgnoreGuiInset = true

        local WatermarkLabel = Instance.new("TextLabel")
        WatermarkLabel.Size = UDim2.new(1, 0, 0, 30)
        WatermarkLabel.Position = UDim2.new(0, 0, 1, -35)
        WatermarkLabel.BackgroundTransparency = 1
        WatermarkLabel.Text = "Medi | Criminality Pro"
        WatermarkLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
        WatermarkLabel.TextScaled = true
        WatermarkLabel.Font = Enum.Font.GothamBold
        WatermarkLabel.TextStrokeTransparency = 0.3
        WatermarkLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        WatermarkLabel.Parent = WatermarkGui

        local CornerLabel = Instance.new("TextLabel")
        CornerLabel.Size = UDim2.new(0, 150, 0, 20)
        CornerLabel.Position = UDim2.new(1, -160, 1, -25)
        CornerLabel.BackgroundTransparency = 1
        CornerLabel.Text = "Medi"
        CornerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        CornerLabel.TextScaled = true
        CornerLabel.Font = Enum.Font.GothamMedium
        CornerLabel.TextStrokeTransparency = 0.3
        CornerLabel.Parent = WatermarkGui
    end)
end

local function CreateKeyWindow()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MediSoftsKeyGUI"
    ScreenGui.Parent = CoreGui

    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 350, 0, 200)
    MainFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
    MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
    Title.BorderSizePixel = 0
    Title.Text = "CRIMINALITY PRO | Medi"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.Parent = MainFrame

    local Info = Instance.new("TextLabel")
    Info.Size = UDim2.new(1, -20, 0, 30)
    Info.Position = UDim2.new(0, 10, 0, 50)
    Info.BackgroundTransparency = 1
    Info.Text = "Введите ключ активации:"
    Info.TextColor3 = Color3.fromRGB(200, 200, 200)
    Info.TextScaled = true
    Info.Font = Enum.Font.GothamMedium
    Info.TextXAlignment = Enum.TextXAlignment.Left
    Info.Parent = MainFrame

    local KeyBox = Instance.new("TextBox")
    KeyBox.Size = UDim2.new(1, -20, 0, 35)
    KeyBox.Position = UDim2.new(0, 10, 0, 85)
    KeyBox.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    KeyBox.BorderSizePixel = 0
    KeyBox.Text = ""
    KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    KeyBox.TextScaled = true
    KeyBox.Font = Enum.Font.GothamMedium
    KeyBox.PlaceholderText = "Введите ключ..."
    KeyBox.ClearTextOnFocus = false
    KeyBox.Parent = MainFrame

    local ActivateBtn = Instance.new("TextButton")
    ActivateBtn.Size = UDim2.new(0, 120, 0, 35)
    ActivateBtn.Position = UDim2.new(0.5, -60, 0, 135)
    ActivateBtn.BackgroundColor3 = Color3.fromRGB(60, 200, 60)
    ActivateBtn.BorderSizePixel = 0
    ActivateBtn.Text = "Активировать"
    ActivateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ActivateBtn.TextScaled = true
    ActivateBtn.Font = Enum.Font.GothamBold
    ActivateBtn.Parent = MainFrame

    local ResultLabel = Instance.new("TextLabel")
    ResultLabel.Size = UDim2.new(1, -20, 0, 25)
    ResultLabel.Position = UDim2.new(0, 10, 0, 175)
    ResultLabel.BackgroundTransparency = 1
    ResultLabel.Text = ""
    ResultLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    ResultLabel.TextScaled = true
    ResultLabel.Font = Enum.Font.GothamMedium
    ResultLabel.Parent = MainFrame

    ActivateBtn.MouseButton1Click:Connect(function()
        if CheckKey(KeyBox.Text) then
            ResultLabel.Text = "✅ Ключ принят!"
            ResultLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
            wait(0.5)
            ScreenGui:Destroy()
            wait(0.1)
            ScriptEnabled = true
            Setup()
            wait(1)
            AddMediWatermark()
        else
            ResultLabel.Text = "❌ Неверный ключ!"
            ResultLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
            KeyBox.Text = ""
        end
    end)

    KeyBox.FocusLost:Connect(function(EnterPressed)
        if EnterPressed then
            ActivateBtn.MouseButton1Click:Fire()
        end
    end)
end

-- ============================================================
-- [ ОСНОВНОЙ КОД CRIMINALITY ]
-- ============================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local Config = {
    ESP = {Enabled = true, Boxes = true, Names = true, HealthBar = true, Distance = true, TeamCheck = true},
    Aimbot = {Enabled = true, Silent = true, FOV = 90, Smoothness = 0.3, Priority = "Distance"},
    Visuals = {Chams = true, Glow = false, Tracers = true, Hitbox = false},
    Misc = {AutoFarm = false, ItemSpawn = true, Fly = false, Speed = 16}
}

local function CreateGUI()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MediSoftsGUI"
    ScreenGui.Parent = CoreGui

    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 420, 0, 520)
    MainFrame.Position = UDim2.new(0.5, -210, 0.5, -260)
    MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    MainFrame.BackgroundTransparency = 0.05
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui

    local TitleBar = Instance.new("Frame")
    TitleBar.Size = UDim2.new(1, 0, 0, 38)
    TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
    TitleBar.BorderSizePixel = 0
    TitleBar.Parent = MainFrame

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Size = UDim2.new(1, -30, 1, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = "CRIMINALITY PRO | Medi"
    TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.TextScaled = true
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.Parent = TitleBar

    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 30, 1, 0)
    CloseBtn.Position = UDim2.new(1, -30, 0, 0)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
    CloseBtn.BorderSizePixel = 0
    CloseBtn.Text = "X"
    CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseBtn.TextScaled = true
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.Parent = TitleBar
    CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

    local TabFrame = Instance.new("Frame")
    TabFrame.Size = UDim2.new(1, 0, 0, 32)
    TabFrame.Position = UDim2.new(0, 0, 0, 38)
    TabFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 34)
    TabFrame.BorderSizePixel = 0
    TabFrame.Parent = MainFrame

    local ContentFrame = Instance.new("ScrollingFrame")
    ContentFrame.Size = UDim2.new(1, -12, 1, -105)
    ContentFrame.Position = UDim2.new(0, 6, 0, 75)
    ContentFrame.BackgroundTransparency = 1
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    ContentFrame.ScrollBarThickness = 6
    ContentFrame.Parent = MainFrame

    local function CreateTabButton(Name, X)
        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(0, 100, 1, 0)
        Btn.Position = UDim2.new(0, X, 0, 0)
        Btn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
        Btn.BorderSizePixel = 0
        Btn.Text = Name
        Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        Btn.TextScaled = true
        Btn.Font = Enum.Font.GothamMedium
        Btn.Parent = TabFrame
        return Btn
    end

    CreateTabButton("Aimbot", 0)
    CreateTabButton("ESP", 105)
    CreateTabButton("Visuals", 210)
    CreateTabButton("Misc", 315)

    local Footer = Instance.new("Frame")
    Footer.Size = UDim2.new(1, 0, 0, 28)
    Footer.Position = UDim2.new(0, 0, 1, -28)
    Footer.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
    Footer.BorderSizePixel = 0
    Footer.Parent = MainFrame

    local FooterLabel = Instance.new("TextLabel")
    FooterLabel.Size = UDim2.new(1, 0, 1, 0)
    FooterLabel.BackgroundTransparency = 1
    FooterLabel.Text = "Medi | github.com/medisofts | @medisofts"
    FooterLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    FooterLabel.TextScaled = true
    FooterLabel.Font = Enum.Font.GothamMedium
    FooterLabel.Parent = Footer

    local function CreateToggle(Parent, Y, Label, Default, Callback)
        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.new(1, -20, 0, 30)
        Frame.Position = UDim2.new(0, 10, 0, Y)
        Frame.BackgroundTransparency = 1
        Frame.Parent = Parent

        local LabelText = Instance.new("TextLabel")
        LabelText.Size = UDim2.new(0.7, 0, 1, 0)
        LabelText.BackgroundTransparency = 1
        LabelText.Text = Label
        LabelText.TextColor3 = Color3.fromRGB(220, 220, 220)
        LabelText.TextXAlignment = Enum.TextXAlignment.Left
        LabelText.TextScaled = true
        LabelText.Font = Enum.Font.GothamMedium
        LabelText.Parent = Frame

        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(0, 40, 1, -4)
        Btn.Position = UDim2.new(1, -42, 0, 2)
        Btn.BackgroundColor3 = Default and Color3.fromRGB(60, 200, 60) or Color3.fromRGB(60, 60, 60)
        Btn.BorderSizePixel = 0
        Btn.Text = Default and "ON" or "OFF"
        Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Btn.TextScaled = true
        Btn.Font = Enum.Font.GothamBold
        Btn.Parent = Frame

        local State = Default
        Btn.MouseButton1Click:Connect(function()
            State = not State
            Btn.BackgroundColor3 = State and Color3.fromRGB(60, 200, 60) or Color3.fromRGB(60, 60, 60)
            Btn.Text = State and "ON" or "OFF"
            if Callback then Callback(State) end
        end)

        return {Button = Btn, GetState = function() return State end}
    end

    local y = 10
    CreateToggle(ContentFrame, y, "Aimbot Enabled", Config.Aimbot.Enabled, function(s) Config.Aimbot.Enabled = s end)
    CreateToggle(ContentFrame, y + 35, "Silent Aim", Config.Aimbot.Silent, function(s) Config.Aimbot.Silent = s end)
    CreateToggle(ContentFrame, y + 70, "ESP Enabled", Config.ESP.Enabled, function(s) Config.ESP.Enabled = s end)
    CreateToggle(ContentFrame, y + 105, "Boxes", Config.ESP.Boxes, function(s) Config.ESP.Boxes = s end)
    CreateToggle(ContentFrame, y + 140, "Names", Config.ESP.Names, function(s) Config.ESP.Names = s end)
    CreateToggle(ContentFrame, y + 175, "Health Bar", Config.ESP.HealthBar, function(s) Config.ESP.HealthBar = s end)
    CreateToggle(ContentFrame, y + 210, "Chams", Config.Visuals.Chams, function(s) Config.Visuals.Chams = s end)
    CreateToggle(ContentFrame, y + 245, "Tracers", Config.Visuals.Tracers, function(s) Config.Visuals.Tracers = s end)
    CreateToggle(ContentFrame, y + 280, "Fly", Config.Misc.Fly, function(s) Config.Misc.Fly = s end)
    CreateToggle(ContentFrame, y + 315, "Item Spawn", Config.Misc.ItemSpawn, function(s) Config.Misc.ItemSpawn = s end)

    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, y + 350)
    print("[Medi] GUI создан!")
end

local ESP = {}
local ESPObjects = {}

function ESP:CreateESP(Player)
    if not Player or Player == LocalPlayer then return end
    if Config.ESP.TeamCheck and Player.Team == LocalPlayer.Team then return end
    if not Config.ESP.Enabled then return end
    if not Player.Character then return end

    local Highlight = Instance.new("Highlight")
    Highlight.Parent = Player.Character
    Highlight.FillColor = Color3.fromRGB(255, 0, 0)
    Highlight.FillTransparency = 0.5
    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    Highlight.OutlineTransparency = 0.3

    local Head = Player.Character:FindFirstChild("Head")
    if Head then
        local Billboard = Instance.new("BillboardGui")
        Billboard.Parent = Head
        Billboard.Size = UDim2.new(0, 100, 0, 30)
        Billboard.StudsOffset = Vector3.new(0, 2, 0)

        local NameLabel = Instance.new("TextLabel")
        NameLabel.Parent = Billboard
        NameLabel.Size = UDim2.new(1, 0, 1, 0)
        NameLabel.BackgroundTransparency = 1
        local health = Player.Character.Humanoid.Health
        local maxHealth = Player.Character.Humanoid.MaxHealth
        NameLabel.Text = Player.Name .. " [" .. math.floor((health / maxHealth) * 100) .. "%]"
        NameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        NameLabel.TextStrokeTransparency = 0.5
        NameLabel.TextScaled = true
        NameLabel.Font = Enum.Font.GothamBold

        ESPObjects[Player] = {Highlight = Highlight, Billboard = Billboard, NameLabel = NameLabel}
    else
        ESPObjects[Player] = {Highlight = Highlight}
    end
end

function ESP:UpdateESP()
    for Player, Objects in pairs(ESPObjects) do
        if Player and Player.Character and Player.Character:FindFirstChild("Humanoid") then
            local health = Player.Character.Humanoid.Health
            local maxHealth = Player.Character.Humanoid.MaxHealth
            local percent = math.floor((health / maxHealth) * 100)
            if Objects.NameLabel then
                Objects.NameLabel.Text = Player.Name .. " [" .. percent .. "%]"
                if percent < 25 then
                    Objects.NameLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                elseif percent < 50 then
                    Objects.NameLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
                else
                    Objects.NameLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
                end
            end
        else
            self:RemoveESP(Player)
        end
    end
end

function ESP:RemoveESP(Player)
    if ESPObjects[Player] then
        if ESPObjects[Player].Highlight then ESPObjects[Player].Highlight:Destroy() end
        if ESPObjects[Player].Billboard then ESPObjects[Player].Billboard:Destroy() end
        ESPObjects[Player] = nil
    end
end

local Aimbot = {}

function Aimbot:GetClosestPlayer()
    local closest = nil
    local closestDist = Config.Aimbot.FOV

    for _, Player in pairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character and Player.Character:FindFirstChild("Humanoid") then
            if Config.ESP.TeamCheck and Player.Team == LocalPlayer.Team then continue end
            if Player.Character.Humanoid.Health <= 0 then continue end

            local Head = Player.Character:FindFirstChild("Head")
            if not Head then continue end

            local ScreenPos, OnScreen = Camera:WorldToViewportPoint(Head.Position)
            if not OnScreen then continue end

            local Dist = (Vector2.new(ScreenPos.X, ScreenPos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
            if Dist < closestDist then
                closestDist = Dist
                closest = {Player = Player, Head = Head, Dist = Dist}
            end
        end
    end

    return closest
end

function Aimbot:SilentAim()
    if not Config.Aimbot.Enabled then return end

    local Target = self:GetClosestPlayer()
    if not Target then return end

    local HeadPos = Target.Head.Position
    local Direction = (HeadPos - Camera.CFrame.Position).Unit
    local NewCFrame = CFrame.lookAt(Camera.CFrame.Position, Camera.CFrame.Position + Direction)

    if Config.Aimbot.Smoothness > 0 then
        Camera.CFrame = Camera.CFrame:Lerp(NewCFrame, Config.Aimbot.Smoothness)
    else
        Camera.CFrame = NewCFrame
    end
end

local Visuals = {}

function Visuals:CreateChams(Player)
    if not Player or Player == LocalPlayer then return end
    if not Config.Visuals.Chams then return end

    local Character = Player.Character
    if not Character then return end

    for _, Part in pairs(Character:GetChildren()) do
        if Part:IsA("BasePart") then
            local Cham = Instance.new("BoxHandleAdornment")
            Cham.Parent = Part
            Cham.Size = Part.Size
            Cham.CFrame = Part.CFrame
            Cham.Color3 = Color3.fromRGB(0, 255, 0)
            Cham.Transparency = 0.5
            Cham.ZIndex = 10
            Cham.AlwaysOnTop = true

            Part:SetAttribute("Cham_" .. Player.Name, Cham)
        end
    end
end

function Visuals:UpdateChams()
    for _, Player in pairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character then
            self:CreateChams(Player)
        end
    end
end

function Visuals:RemoveChams(Player)
    if not Player or not Player.Character then return end
    for _, Part in pairs(Player.Character:GetChildren()) do
        if Part:IsA("BasePart") then
            local Cham = Part:GetAttribute("Cham_" .. Player.Name)
            if Cham then
                Cham:Destroy()
                Part:SetAttribute("Cham_" .. Player.Name, nil)
            end
        end
    end
end

local Misc = {}

function Misc:SpawnItem(ItemName, Count)
    if not Config.Misc.ItemSpawn then return end
    warn("[Medi] Item spawn: " .. ItemName .. " x" .. (Count or 1))
end

function Misc:ToggleFly()
    Config.Misc.Fly = not Config.Misc.Fly
    if Config.Misc.Fly then
        LocalPlayer.Character.Humanoid.PlatformStand = true
    else
        LocalPlayer.Character.Humanoid.PlatformStand = false
    end
end

function Misc:SetSpeed(Speed)
    Config.Misc.Speed = Speed
    LocalPlayer.Character.Humanoid.WalkSpeed = Speed
end

function Setup()
    if not ScriptEnabled then
        print("[Medi] Скрипт не активирован!")
        return
    end

    print("========================================")
    print("  CRIMINALITY PRO — By medi softs")
    print("  Ключ активирован!")
    print("========================================")
    print("F = Fly, X = Aimbot, V = ESP")

    CreateGUI()

    for _, Player in pairs(Players:GetPlayers()) do
        ESP:CreateESP(Player)
    end

    Players.PlayerAdded:Connect(function(Player)
        Player.CharacterAdded:Connect(function()
            wait(0.5)
            ESP:CreateESP(Player)
            Visuals:CreateChams(Player)
        end)
    end)

    Players.PlayerRemoving:Connect(function(Player)
        ESP:RemoveESP(Player)
        Visuals:RemoveChams(Player)
    end)

    RunService.RenderStepped:Connect(function()
        ESP:UpdateESP()
        Aimbot:SilentAim()
        Visuals:UpdateChams()
    end)

    UserInputService.InputBegan:Connect(function(Input, GameProcessed)
        if GameProcessed then return end
        if Input.KeyCode == Enum.KeyCode.F then
            Misc:ToggleFly()
        elseif Input.KeyCode == Enum.KeyCode.X then
            Config.Aimbot.Enabled = not Config.Aimbot.Enabled
            print("[Medi] Aimbot: " .. tostring(Config.Aimbot.Enabled))
        elseif Input.KeyCode == Enum.KeyCode.V then
            Config.ESP.Enabled = not Config.ESP.Enabled
            print("[Medi] ESP: " .. tostring(Config.ESP.Enabled))
        end
    end)
end

CreateKeyWindow()
