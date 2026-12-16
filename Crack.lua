--[[
============================================================
   ██████╗  █████╗ ██████╗ ██╗  ██╗██╗   ██╗███████╗
   ██╔══██╗██╔══██╗██╔══██╗██║ ██╔╝██║   ██║██╔════╝
   ██║  ██║███████║██████╔╝█████╔╝ ██║   ██║███████╗
   ██║  ██║██╔══██║██╔══██╗██╔═██╗ ██║   ██║╚════██║
   ██████╔╝██║  ██║██║  ██║██║  ██╗╚██████╔╝███████║
   ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝
              D A R K U S . L U A  v4.1
                Legends Battlegrounds
                 Owner: Arts of Vermillion
                 Key  : Darkuszrs2
============================================================
]]

repeat task.wait() until game:IsLoaded()

-- ═══════════════ AÇILIŞ ANİMASİYASI ═══════════════
local function intro()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "DarkusIntro"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 999
    ScreenGui.Parent = game:GetService("CoreGui")

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1,0,1,0)
    Frame.BackgroundColor3 = Color3.fromRGB(8,10,20)
    Frame.BackgroundTransparency = 0
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui

    local name = "Darkus.lua"
    local Text = Instance.new("TextLabel")
    Text.Size = UDim2.new(1,0,1,0)
    Text.BackgroundTransparency = 1
    Text.Font = Enum.Font.GothamBold
    Text.TextScaled = true
    Text.TextColor3 = Color3.fromRGB(0,200,255)
    Text.Text = ""
    Text.Parent = Frame

    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255,255,255)
    UIStroke.Thickness = 3
    UIStroke.Parent = Text

    local shown = ""
    for i = 1, #name do
        task.wait(0.12)
        shown = shown .. string.sub(name, i, i)
        Text.Text = shown
        Text.TextColor3 = Color3.fromRGB(0,200,255)
    end
    task.wait(0.4)
    Text.TextColor3 = Color3.fromRGB(255,80,200)
    task.wait(0.4)
    Text.Text = "🐱 DARKUS MENU 🐱"
    task.wait(0.7)

    for i=1,10 do
        Frame.BackgroundTransparency = i/10
        Text.TextTransparency = i/10
        UIStroke.Transparency = i/10
        task.wait(0.04)
    end
    ScreenGui:Destroy()
end
intro()

-- ═══════════════ KEY CHECK ═══════════════
local KEY = "Darkuszrs2"
local Services = game:GetService("CoreGui")
local player = game.Players.LocalPlayer

local keyInput = nil
local gui = Instance.new("ScreenGui")
gui.Name = "DarkusKeyGui"
gui.ResetOnSpawn = false
gui.Parent = Services

local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0,350,0,220)
keyFrame.Position = UDim2.new(0.5,-175,0.5,-110)
keyFrame.BackgroundColor3 = Color3.fromRGB(15,20,35)
keyFrame.BorderSizePixel = 0
keyFrame.Parent = gui
local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0,14)
keyCorner.Parent = keyFrame
local keyStroke = Instance.new("UIStroke")
keyStroke.Color = Color3.fromRGB(0,200,255)
keyStroke.Thickness = 2
keyStroke.Parent = keyFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "🐱 DARKUS KEY 🐱"
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(0,200,255)
title.Parent = keyFrame

local box = Instance.new("TextBox")
box.Size = UDim2.new(0.8,0,0,40)
box.Position = UDim2.new(0.1,0,0.3,0)
box.BackgroundColor3 = Color3.fromRGB(25,30,50)
box.Text = ""
box.PlaceholderText = "Key girin..."
box.TextColor3 = Color3.fromRGB(255,255,255)
box.Font = Enum.Font.Gotham
box.TextSize = 16
box.Parent = keyFrame
local bc = Instance.new("UICorner")
bc.CornerRadius = UDim.new(0,8)
bc.Parent = box

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0.8,0,0,40)
btn.Position = UDim2.new(0.1,0,0.65,0)
btn.BackgroundColor3 = Color3.fromRGB(0,180,255)
btn.Text = "Təsdiqlə"
btn.TextColor3 = Color3.fromRGB(255,255,255)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 16
btn.Parent = keyFrame
local btnc = Instance.new("UICorner")
btnc.CornerRadius = UDim.new(0,8)
btnc.Parent = btn

local ok = Instance.new("TextLabel")
ok.Size = UDim2.new(1,0,0,25)
ok.Position = UDim2.new(0,0,0.87,0)
ok.BackgroundTransparency = 1
ok.Text = ""
ok.TextColor3 = Color3.fromRGB(255,80,80)
ok.Font = Enum.Font.GothamBold
ok.TextSize = 14
ok.Parent = keyFrame

btn.MouseButton1Click:Connect(function()
    if box.Text == KEY then
        ok.TextColor3 = Color3.fromRGB(0,255,100)
        ok.Text = "Key Doğrudur!"
        task.wait(0.6)
        gui:Destroy()
        -- Burada key doğrulanınca menyu açılır
        loadMenu()
    else
        ok.Text = "Yanlış key! (Darkuszrs2)"
    end
end)

-- ═══════════════ MENYU ═══════════════
function loadMenu()
    local menu = Instance.new("ScreenGui")
    menu.Name = "DarkusMenu"
    menu.ResetOnSpawn = false
    menu.Parent = Services

    -- Pişik formasında əsas frame
    local main = Instance.new("Frame")
    main.Size = UDim2.new(0,420,0,520)
    main.Position = UDim2.new(0.5,-210,0.5,-260)
    main.BackgroundColor3 = Color3.fromRGB(10,15,25)
    main.BorderSizePixel = 0
    main.Parent = menu
    local mc = Instance.new("UICorner")
    mc.CornerRadius = UDim.new(0,18)
    mc.Parent = main
    local ms = Instance.new("UIStroke")
    ms.Color = Color3.fromRGB(0,200,255)
    ms.Thickness = 3
    ms.Parent = main

    -- Pişik qulaqları
    local earL = Instance.new("Frame")
    earL.Size = UDim2.new(0,60,0,60)
    earL.Position = UDim2.new(0,30,0,-30)
    earL.BackgroundColor3 = Color3.fromRGB(10,15,25)
    earL.Rotation = 45
    earL.Parent = main
    local eLc = Instance.new("UICorner")
    eLc.CornerRadius = UDim.new(0,10)
    eLc.Parent = earL
    local eLs = Instance.new("UIStroke")
    eLs.Color = Color3.fromRGB(0,200,255)
    eLs.Thickness = 3
    eLs.Parent = earL

    local earR = earL:Clone()
    earR.Position = UDim2.new(1,-90,0,-30)
    earR.Parent = main

    -- Pişik üzü
    local face = Instance.new("TextLabel")
    face.Size = UDim2.new(1,0,0,60)
    face.Position = UDim2.new(0,0,0,5)
    face.BackgroundTransparency = 1
    face.Text = "🐱  D A R K U S  M E N U  🐱"
    face.Font = Enum.Font.GothamBlack
    face.TextSize = 22
    face.TextColor3 = Color3.fromRGB(0,220,255)
    face.Parent = main

    -- Bağlama düyməsi
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0,30,0,30)
    closeBtn.Position = UDim2.new(1,-40,0,10)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255,60,60)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 16
    closeBtn.Parent = main
    local cbc = Instance.new("UICorner")
    cbc.CornerRadius = UDim.new(0,8)
    cbc.Parent = closeBtn
    closeBtn.MouseButton1Click:Connect(function()
        main.Visible = false
    end)

    -- Açma düyməsi
    local openBtn = Instance.new("TextButton")
    openBtn.Size = UDim2.new(0,80,0,80)
    openBtn.Position = UDim2.new(0,20,0.5,-40)
    openBtn.BackgroundColor3 = Color3.fromRGB(0,150,220)
    openBtn.Text = "🐱"
    openBtn.TextSize = 40
    openBtn.Font = Enum.Font.GothamBold
    openBtn.TextColor3 = Color3.fromRGB(255,255,255)
    openBtn.Visible = false
    openBtn.Parent = menu
    local obc = Instance.new("UICorner")
    obc.CornerRadius = UDim.new(1,0)
    obc.Parent = openBtn
    openBtn.MouseButton1Click:Connect(function()
        main.Visible = true
        openBtn.Visible = false
    end)

    -- Tablar
    local tabBar = Instance.new("Frame")
    tabBar.Size = UDim2.new(1,-20,0,40)
    tabBar.Position = UDim2.new(0,10,0,70)
    tabBar.BackgroundColor3 = Color3.fromRGB(18,25,40)
    tabBar.BackgroundTransparency = 0.3
    tabBar.Parent = main
    local tbc = Instance.new("UICorner")
    tbc.CornerRadius = UDim.new(0,10)
    tbc.Parent = tabBar

    local tabLayout = Instance.new("UIListLayout")
    tabLayout.FillDirection = Enum.FillDirection.Horizontal
    tabLayout.Padding = UDim.new(0,5)
    tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tabLayout.Parent = tabBar

    -- Scroll
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1,-20,0,380)
    scroll.Position = UDim2.new(0,10,0,115)
    scroll.BackgroundColor3 = Color3.fromRGB(15,22,35)
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 6
    scroll.ScrollBarImageColor3 = Color3.fromRGB(0,200,255)
    scroll.CanvasSize = UDim2.new(0,0,0,0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.Parent = main
    local scc = Instance.new("UICorner")
    scc.CornerRadius = UDim.new(0,12)
    scc.Parent = scroll

    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0,8)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Parent = scroll
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0,10)
    pad.PaddingLeft = UDim.new(0,10)
    pad.PaddingRight = UDim.new(0,10)
    pad.PaddingBottom = UDim.new(0,10)
    pad.Parent = scroll

    -- 30 hile və kateqoriyaları
    local categories = {
        ["🎯 Aim"] = {
            {"Aimbot", function(v) print("Aimbot:", v) end},
            {"AimLock", function(v) print("AimLock:", v) end},
            {"Silent Aim", function(v) print("SilentAim:", v) end},
            {"Camera Lock", function(v) print("CamLock:", v) end},
            {"FOV Genişləndir", function(v) print("FOV:", v) end},
            {"Aim Smooth", function(v) print("Smooth:", v) end},
        },
        ["✨ Visual"] = {
            {"Player ESP", function(v) print("ESP:", v) end},
            {"Box ESP", function(v) print("BoxESP:", v) end},
            {"Skeleton ESP", function(v) print("SkelESP:", v) end},
            {"Health Bar", function(v) print("HP:", v) end},
            {"Tracers", function(v) print("Tracers:", v) end},
            {"Distance Info", function(v) print("Dist:", v) end},
        },
        ["⚡ Movement"] = {
            {"Speed Hack", function(v) print("Speed:", v) end},
            {"Jump Power", function(v) print("Jump:", v) end},
            {"Fly", function(v) print("Fly:", v) end},
            {"No Clip", function(v) print("NoClip:", v) end},
            {"Infinite Stamina", function(v) print("Stamina:", v) end},
            {"Fast Teleport", function(v) print("Teleport:", v) end},
        },
        ["🔥 Combat"] = {
            {"Kill Aura", function(v) print("KillAura:", v) end},
            {"Rapid Fire", function(v) print("RapidFire:", v) end},
            {"Auto Heal", function(v) print("Heal:", v) end},
            {"Damage Boost", function(v) print("Dmg:", v) end},
            {"Auto Parry", function(v) print("Parry:", v) end},
            {"Hitbox Expand", function(v) print("Hitbox:", v) end},
        },
        ["🎮 Misc"] = {
            {"Auto Farm", function(v) print("Farm:", v) end},
            {"Anti AFK", function(v) print("AntiAFK:", v) end},
            {"Auto Redeem", function(v) print("Redeem:", v) end},
            {"Server Hop", function(v) print("Hop:", v) end},
            {"Auto Rejoin", function(v) print("Rejoin:", v) end},
            {"Chat Spam", function(v) print("Spam:", v) end},
        },
    }

    -- Tab yarat
    local function showCategory(name)
        for _,c in ipairs(scroll:GetChildren()) do
            if c:IsA("Frame") then c:Destroy() end
        end
        for _,item in ipairs(categories[name]) do
            local toggle = Instance.new("Frame")
            toggle.Size = UDim2.new(1,-5,0,45)
            toggle.BackgroundColor3 = Color3.fromRGB(22,30,48)
            toggle.BorderSizePixel = 0
            toggle.Parent = scroll
            local tc = Instance.new("UICorner")
            tc.CornerRadius = UDim.new(0,10)
            tc.Parent = toggle

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1,-80,1,0)
            lbl.Position = UDim2.new(0,15,0,0)
            lbl.BackgroundTransparency = 1
            lbl.Text = item[1]
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 15
            lbl.TextColor3 = Color3.fromRGB(230,240,255)
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = toggle

            local switch = Instance.new("TextButton")
            switch.Size = UDim2.new(0,55,0,28)
            switch.Position = UDim2.new(1,-70,0.5,-14)
            switch.BackgroundColor3 = Color3.fromRGB(60,70,90)
            switch.Text = "OFF"
            switch.TextColor3 = Color3.fromRGB(255,255,255)
            switch.Font = Enum.Font.GothamBold
            switch.TextSize = 12
            switch.Parent = toggle
            local swc = Instance.new("UICorner")
            swc.CornerRadius = UDim.new(0,8)
            swc.Parent = switch

            local state = false
            switch.MouseButton1Click:Connect(function()
                state = not state
                switch.Text = state and "ON" or "OFF"
                switch.BackgroundColor3 = state and Color3.fromRGB(0,200,120) or Color3.fromRGB(60,70,90)
                item[2](state)
            end)
        end
        scroll.CanvasPosition = Vector2.new(0,0)
    end

    for catName, _ in pairs(categories) do
        local tab = Instance.new("TextButton")
        tab.Size = UDim2.new(0,75,0,34)
        tab.BackgroundColor3 = Color3.fromRGB(30,42,66)
        tab.Text = catName
        tab.TextColor3 = Color3.fromRGB(200,230,255)
        tab.Font = Enum.Font.GothamBold
        tab.TextSize = 11
        tab.Parent = tabBar
        local tc = Instance.new("UICorner")
        tc.CornerRadius = UDim.new(0,8)
        tc.Parent = tab
        tab.MouseButton1Click:Connect(function()
            for _,t in ipairs(tabBar:GetChildren()) do
                if t:IsA("TextButton") then
                    t.BackgroundColor3 = Color3.fromRGB(30,42,66)
                end
            end
            tab.BackgroundColor3 = Color3.fromRGB(0,160,220)
            showCategory(catName)
        end)
    end

    -- İlk kateqoriya açılsın
    showCategory("🎯 Aim")
end
