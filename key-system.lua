-- =====================
--    KEY SYSTEM UI
-- =====================
local Players        = game:GetService("Players")
local TweenService   = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local INDIGO  = Color3.fromHex("#4f46e5")
local INDIGO2 = Color3.fromHex("#3730a3")
local WHITE   = Color3.new(1,1,1)
local VALID_KEY = "XULT-BETA-404"
local DISCORD   = "https://discord.gg/y64DwGS4Y7"

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "XultFreeKeySystem"
KeyGui.ResetOnSpawn = false
KeyGui.IgnoreGuiInset = true
KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
KeyGui.Parent = PlayerGui

-- Background dim
local Dim = Instance.new("Frame", KeyGui)
Dim.Size = UDim2.new(1,0,1,0)
Dim.BackgroundColor3 = Color3.new(0,0,0)
Dim.BackgroundTransparency = 0.45
Dim.BorderSizePixel = 0
Dim.ZIndex = 1

-- Tablet frame
local Tablet = Instance.new("Frame", KeyGui)
Tablet.Size = UDim2.new(0, 320, 0, 220)
Tablet.Position = UDim2.new(0.5, -160, 0.5, -110)
Tablet.BackgroundColor3 = INDIGO2
Tablet.BorderSizePixel = 0
Tablet.ZIndex = 2
local TC = Instance.new("UICorner", Tablet)
TC.CornerRadius = UDim.new(0, 18)
local TS = Instance.new("UIStroke", Tablet)
TS.Color = Color3.fromHex("#6366f1")
TS.Thickness = 2

-- Inner background (slightly lighter)
local Inner = Instance.new("Frame", Tablet)
Inner.Size = UDim2.new(1,-4,1,-4)
Inner.Position = UDim2.new(0,2,0,2)
Inner.BackgroundColor3 = Color3.fromHex("#1e1b4b")
Inner.BorderSizePixel = 0
Inner.ZIndex = 3
local IC = Instance.new("UICorner", Inner)
IC.CornerRadius = UDim.new(0, 16)

-- Title
local Title = Instance.new("TextLabel", Inner)
Title.Size = UDim2.new(1,0,0,40)
Title.Position = UDim2.new(0,0,0,12)
Title.BackgroundTransparency = 1
Title.Text = "xultware free keysystem"
Title.TextColor3 = WHITE
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.ZIndex = 4

-- Divider
local Div = Instance.new("Frame", Inner)
Div.Size = UDim2.new(0.8,0,0,1)
Div.Position = UDim2.new(0.1,0,0,52)
Div.BackgroundColor3 = Color3.fromHex("#6366f1")
Div.BackgroundTransparency = 0.3
Div.BorderSizePixel = 0
Div.ZIndex = 4

-- Key textbox
local KeyBox = Instance.new("TextBox", Inner)
KeyBox.Size = UDim2.new(0.8,0,0,38)
KeyBox.Position = UDim2.new(0.1,0,0,62)
KeyBox.BackgroundColor3 = Color3.fromHex("#312e81")
KeyBox.TextColor3 = WHITE
KeyBox.PlaceholderText = "Enter key..."
KeyBox.PlaceholderColor3 = Color3.fromHex("#a5b4fc")
KeyBox.Text = ""
KeyBox.TextScaled = true
KeyBox.Font = Enum.Font.GothamBold
KeyBox.ClearTextOnFocus = false
KeyBox.BorderSizePixel = 0
KeyBox.ZIndex = 4
local KBC = Instance.new("UICorner", KeyBox)
KBC.CornerRadius = UDim.new(0,8)
local KBS = Instance.new("UIStroke", KeyBox)
KBS.Color = INDIGO
KBS.Thickness = 1.5
Instance.new("UIPadding", KeyBox).PaddingLeft = UDim.new(0,8)

-- Status label
local StatusLabel = Instance.new("TextLabel", Inner)
StatusLabel.Size = UDim2.new(0.8,0,0,20)
StatusLabel.Position = UDim2.new(0.1,0,0,103)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = ""
StatusLabel.TextColor3 = Color3.fromRGB(248,113,113)
StatusLabel.TextScaled = true
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.ZIndex = 4

local function makeButton(parent, text, xPos, color)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(0.37,0,0,36)
    btn.Position = xPos
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.TextColor3 = WHITE
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.ZIndex = 4
    btn.AutoButtonColor = false
    local bc = Instance.new("UICorner", btn)
    bc.CornerRadius = UDim.new(0,8)
    -- hover effect
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3=color:Lerp(Color3.new(1,1,1),0.12)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3=color}):Play()
    end)
    btn.MouseButton1Down:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.07), {BackgroundColor3=color:Lerp(Color3.new(0,0,0),0.15)}):Play()
    end)
    btn.MouseButton1Up:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.07), {BackgroundColor3=color}):Play()
    end)
    return btn
end

local GetKeyBtn  = makeButton(Inner, "Get Key",    UDim2.new(0.1,0,0,132), Color3.fromHex("#4338ca"))
local SubmitBtn  = makeButton(Inner, "Submit Key", UDim2.new(0.53,0,0,132), Color3.fromHex("#4f46e5"))

-- Hint text
local Hint = Instance.new("TextLabel", Inner)
Hint.Size = UDim2.new(0.9,0,0,20)
Hint.Position = UDim2.new(0.05,0,0,176)
Hint.BackgroundTransparency = 1
Hint.Text = "Key in discord: "..DISCORD
Hint.TextColor3 = Color3.fromHex("#a5b4fc")
Hint.TextScaled = true
Hint.Font = Enum.Font.Gotham
Hint.ZIndex = 4
Hint.TextTruncate = Enum.TextTruncate.AtEnd

-- =====================
--  KEY SYSTEM LOGIC
-- =====================
GetKeyBtn.MouseButton1Click:Connect(function()
    setclipboard(DISCORD)
    local orig = GetKeyBtn.Text
    GetKeyBtn.Text = "Copied!"
    task.delay(2, function() if GetKeyBtn and GetKeyBtn.Parent then GetKeyBtn.Text = orig end end)
end)

local function loadXultwareFree()
    -- Animate out
    TweenService:Create(Tablet, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0,320,0,0),
        Position = UDim2.new(0.5,-160,0.5,0),
    }):Play()
    TweenService:Create(Dim, TweenInfo.new(0.35), {BackgroundTransparency=1}):Play()
    task.wait(0.4)
    KeyGui:Destroy()

    -- =====================
    --    XULTWARE FREE
    -- =====================
    local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()
    local RunService      = game:GetService("RunService")
    local Workspace       = game:GetService("Workspace")
    local VIM             = game:GetService("VirtualInputManager")

    local Camera = workspace.CurrentCamera
    local INDIGOC = Color3.fromHex("#4f46e5")

    local magson=false; local magsrange=1; local magTypeValue="Blatant"
    local magsdelayon=false; local magsdelay=0; local showhitboxon=false
    local hitboxes={}; local lmgg=0; local magmode="FTI"; local magnetColor=INDIGOC
    local speedEnabled=false; local speedValue=0.5; local speedLoop=nil
    local jumpoweron=false; local jumpboost=50; local jpMode="Legit"; local isJumping=false
    local antiAFKOn=false; local antiAFKConn=nil

    local function getEffectiveRange()
        return magTypeValue=="Blatant" and magsrange*2 or magsrange
    end
    local function getHitboxDisplaySize() return magsrange end
    local function getJumpBoostValue()
        local e=jumpboost-50; return jpMode=="Blatant" and e*3 or e
    end

    local function hitboxx(oid)
        if not oid or hitboxes[oid] or not magson or not showhitboxon then return end
        local holder=oid:FindFirstAncestorOfClass("Model")
        if holder and Players:GetPlayerFromCharacter(holder) then return end
        local d=getHitboxDisplaySize()
        local h=Instance.new("Part")
        h.Name="Hitbox"; h.Size=Vector3.new(d,d,d); h.Anchored=true; h.CanCollide=false
        h.Transparency=0.2; h.Material=Enum.Material.ForceField; h.Color=magnetColor
        h.CastShadow=false; h.CFrame=oid.CFrame; h.Shape=Enum.PartType.Ball; h.Parent=oid
        hitboxes[oid]={part=h}
        local conn; conn=RunService.Heartbeat:Connect(function()
            if not oid or not oid.Parent or not magson or not showhitboxon then
                if h then h:Destroy() end; if conn then conn:Disconnect() end
                hitboxes[oid]=nil; return
            end
            local hm=oid:FindFirstAncestorOfClass("Model")
            if hm and Players:GetPlayerFromCharacter(hm) then
                if h then h:Destroy() end; if conn then conn:Disconnect() end
                hitboxes[oid]=nil; return
            end
            local nd=getHitboxDisplaySize()
            h.CFrame=oid.CFrame; h.Size=Vector3.new(nd,nd,nd); h.Color=magnetColor
        end)
    end

    local function fitbalsize()
        local d=getHitboxDisplaySize()
        for oid,data in pairs(hitboxes) do
            if data and data.part then data.part.Size=Vector3.new(d,d,d); data.part.Color=magnetColor
            else if data and data.part then data.part:Destroy() end; hitboxes[oid]=nil end
        end
    end

    local function removeHitboxes()
        for _,f in pairs(hitboxes) do if f.part then f.part:Destroy() end end; hitboxes={}
    end

    local function footballhitbox()
        if not magson then return end
        for _,child in pairs(Workspace:GetChildren()) do
            if child.Name:lower():match("football") and child:IsA("BasePart") then hitboxx(child) end
        end
    end

    local function getfutbal()
        local character=Player.Character
        if not (character and character:FindFirstChild("HumanoidRootPart")) then return nil end
        local pp=character.HumanoidRootPart.Position; local closest,mindist=nil,math.huge
        local eff=getEffectiveRange()
        for _,child in pairs(Workspace:GetChildren()) do
            if child.Name:lower():match("football") and child:IsA("BasePart") then
                local dist=(child.Position-pp).Magnitude
                if dist<mindist and dist<=eff then closest,mindist=child,dist end
            end
        end; return closest
    end

    local function catchBall(ball)
        if not ball then return nil end
        local character=Player.Character; if not character then return end
        local cl=character:FindFirstChild("CatchLeft"); local cr=character:FindFirstChild("CatchRight")
        local closest,mindist=nil,math.huge; local bp=ball.Position; local eff=getEffectiveRange()
        if cl and cl:IsA("BasePart") then
            local d=(cl.Position-bp).Magnitude; if d<mindist and d<=eff then closest,mindist=cl,d end
        end
        if cr and cr:IsA("BasePart") then
            local d=(cr.Position-bp).Magnitude; if d<mindist and d<=eff then closest,mindist=cr,d end
        end; return closest
    end

    local function startMovementSystem()
        if not speedLoop then
            speedLoop=RunService.Heartbeat:Connect(function()
                if not speedEnabled then return end
                local character=Player.Character; if not character then return end
                local hum=character:FindFirstChild("Humanoid"); if not hum then return end
                hum.WalkSpeed=16+speedValue*16
            end)
        end
    end

    local function stopMovementSystem()
        if speedLoop then speedLoop:Disconnect(); speedLoop=nil end
        local char=Player.Character
        if char then local h=char:FindFirstChild("Humanoid"); if h then h.WalkSpeed=16 end end
    end

    local function whenmoving(character)
        if not character then return end
        local humanoid=character:WaitForChild("Humanoid")
        local hrp=character:WaitForChild("HumanoidRootPart")
        humanoid.StateChanged:Connect(function(_,newstate)
            if newstate==Enum.HumanoidStateType.Jumping and jumpoweron and not isJumping then
                isJumping=true; task.wait(0.05)
                local boost=getJumpBoostValue()
                if boost>0 and hrp then
                    hrp.AssemblyLinearVelocity=hrp.AssemblyLinearVelocity+Vector3.new(0,boost,0)
                end; task.wait(0.3); isJumping=false
            end
        end)
    end

    local function startAntiAFK()
        antiAFKConn=RunService.Heartbeat:Connect(function()
            if not antiAFKOn then return end
            pcall(function() VIM:SendKeyEvent(true,Enum.KeyCode.Space,false,game) end)
            pcall(function() VIM:SendKeyEvent(false,Enum.KeyCode.Space,false,game) end)
        end)
    end
    local function stopAntiAFK()
        if antiAFKConn then antiAFKConn:Disconnect(); antiAFKConn=nil end
    end

    -- ===================== WIND UI =====================
    local Window=WindUI:CreateWindow({
        Title="XULTWARE (free for brokies)", Author="by @xultware on discord",
        Folder="XultWareFree", Icon="paint-bucket", Theme="Indigo",
        Acrylic=true, Transparent=true,
        Size=UDim2.fromOffset(620,420), MinSize=Vector2.new(520,320), MaxSize=Vector2.new(800,520),
        ToggleKey=Enum.KeyCode.RightControl, Resizable=true, AutoScale=true,
        NewElements=true, HideSearchBar=false, ScrollBarEnabled=false, SideBarWidth=200,
        Topbar={Height=44,ButtonsType="Default"},
        OpenButton={Title="XultWare Free",Icon="zap",CornerRadius=UDim.new(1,0),StrokeThickness=3,
            Enabled=true,Draggable=true,OnlyMobile=true,Scale=1,
            Color=ColorSequence.new(Color3.fromHex("#000000"),Color3.fromHex("#000000"))},
        User={Enabled=true,Anonymous=false,Callback=function() end},
    })
    WindUI:SetTheme("Indigo")

    -- Catching Tab
    local CatchingTab=Window:Tab({Title="Catching",Icon="hand"})
    CatchingTab:Section({Title="Magnetism"})
    CatchingTab:Toggle({Title="Mags",Value=false,Callback=function(v)
        magson=v; if not v then removeHitboxes() elseif showhitboxon then footballhitbox() end
    end})
    CatchingTab:Slider({Title="Mags Range",Value={Min=1,Max=25,Default=1},Callback=function(v)
        magsrange=v; if magson and showhitboxon then fitbalsize() end
    end})
    CatchingTab:Dropdown({Title="Mags Delay",Values={"0","0.5","1"},Value="0",
        Callback=function(val) magsdelay=tonumber(val) or 0; magsdelayon=magsdelay>0 end})
    CatchingTab:Dropdown({Title="Mag Type",Values={"Blatant","Legit"},Value="Blatant",
        Callback=function(val) magTypeValue=val; if magson and showhitboxon then fitbalsize() end end})
    CatchingTab:Dropdown({Title="Mag Mode",Values={"FTI","CFrame"},Value="FTI",
        Callback=function(val) magmode=val end})
    CatchingTab:Toggle({Title="Show Hitbox",Value=false,Callback=function(v)
        showhitboxon=v; if not v then removeHitboxes() elseif magson then footballhitbox() end
    end})
    CatchingTab:Colorpicker({Title="Magnet Color",Default=INDIGOC,Callback=function(c)
        magnetColor=c; for _,d in pairs(hitboxes) do if d and d.part then d.part.Color=magnetColor end end
    end})

    -- Physics Tab
    local PhysicsTab=Window:Tab({Title="Physics",Icon="zap"})
    PhysicsTab:Section({Title="Speed"})
    PhysicsTab:Toggle({Title="CFrame Speed",Value=false,Callback=function(v)
        speedEnabled=v; if v then startMovementSystem() else stopMovementSystem() end
    end})
    PhysicsTab:Slider({Title="Speed Value",Value={Min=0,Max=2,Default=0.5},Callback=function(v) speedValue=v end})
    PhysicsTab:Section({Title="Jump Power"})
    PhysicsTab:Toggle({Title="Jump Power",Value=false,Callback=function(v) jumpoweron=v end})
    PhysicsTab:Dropdown({Title="JP Mode",Values={"Legit","Blatant"},Value="Legit",
        Callback=function(val) jpMode=val end})
    PhysicsTab:Slider({Title="Jump Boost",Value={Min=50,Max=65,Default=50},Callback=function(v) jumpboost=v end})
    PhysicsTab:Section({Title="Anti AFK"})
    PhysicsTab:Toggle({Title="Anti AFK",Value=false,Callback=function(v)
        antiAFKOn=v; if v then startAntiAFK() else stopAntiAFK() end
    end})

    -- Settings Tab
    local ThemeTab=Window:Tab({Title="Settings",Icon="settings"})
    ThemeTab:Section({Title="UI"})
    ThemeTab:Dropdown({
        Title="Theme",
        Values=(function()
            local names={}; for name in pairs(WindUI:GetThemes()) do table.insert(names,name) end
            table.sort(names); return names
        end)(),
        Value="Indigo",Callback=function(sel) WindUI:SetTheme(sel) end,
    })
    ThemeTab:Toggle({Title="Acrylic",Value=true,Callback=function()
        WindUI:ToggleAcrylic(not WindUI.Window.Acrylic)
    end})
    ThemeTab:Toggle({Title="Transparent",Value=WindUI:GetTransparency(),Callback=function(s)
        Window:ToggleTransparency(s)
    end})
    ThemeTab:Keybind({Title="Toggle UI Key",Value=Enum.KeyCode.RightControl,Callback=function(v)
        Window:SetToggleKey((typeof(v)=="EnumItem") and v or Enum.KeyCode[v])
    end})
    ThemeTab:Section({Title="Danger"})
    ThemeTab:Button({Title="Destroy UI",Callback=function()
        magson=false; speedEnabled=false; jumpoweron=false; antiAFKOn=false; showhitboxon=false
        removeHitboxes(); stopMovementSystem(); stopAntiAFK()
        Window:Destroy()
    end})

    -- Main loop: magnets
    RunService.Heartbeat:Connect(function()
        if not magson then return end
        local cnp=tick()
        if magsdelayon and (cnp-lmgg)<magsdelay then return end
        local ball=getfutbal()
        if ball then
            local cp=catchBall(ball)
            if cp then
                if magmode=="CFrame" then pcall(function() ball.CFrame=cp.CFrame end)
                else
                    pcall(function() firetouchinterest(cp,ball,0) end)
                    task.wait()
                    pcall(function() firetouchinterest(cp,ball,1) end)
                end
            end
        end
        if magsdelayon then lmgg=cnp end
    end)

    Workspace.ChildAdded:Connect(function(child)
        if child.Name:lower():match("football") and magson and showhitboxon and child:IsA("BasePart") then hitboxx(child) end
    end)

    if Player.Character then whenmoving(Player.Character) end
    Player.CharacterAdded:Connect(function(char) whenmoving(char) end)

    WindUI:Notify({Title="XultWare Free",Content="Welcome! Key accepted."})
    WindUI:SetNotificationLower(true)
end

-- Animate tablet in
Tablet.Size = UDim2.new(0,320,0,0)
Tablet.Position = UDim2.new(0.5,-160,0.5,0)
task.wait(0.05)
TweenService:Create(Tablet, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0,320,0,220),
    Position = UDim2.new(0.5,-160,0.5,-110),
}):Play()

SubmitBtn.MouseButton1Click:Connect(function()
    local key = KeyBox.Text:match("^%s*(.-)%s*$")
    if key == VALID_KEY then
        StatusLabel.Text = "✓ Key accepted!"
        StatusLabel.TextColor3 = Color3.fromRGB(74,222,128)
        task.wait(0.6)
        loadXultwareFree()
    else
        StatusLabel.Text = 'Invalid key. Key in discord: '..DISCORD
        StatusLabel.TextColor3 = Color3.fromRGB(248,113,113)
        TweenService:Create(KeyBox, TweenInfo.new(0.06), {BackgroundColor3=Color3.fromHex("#4c0519")}):Play()
        task.wait(0.4)
        TweenService:Create(KeyBox, TweenInfo.new(0.15), {BackgroundColor3=Color3.fromHex("#312e81")}):Play()
    end
end)

-- Also allow pressing Enter to submit
KeyBox:GetPropertyChangedSignal("Text"):Connect(function() StatusLabel.Text="" end)
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode==Enum.KeyCode.Return and KeyBox:IsFocused() then
        SubmitBtn.MouseButton1Click:Fire()
    end
end)
