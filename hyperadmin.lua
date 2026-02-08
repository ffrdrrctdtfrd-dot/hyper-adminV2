--==================================================
-- CONFIG INICIAL (MUDE AQUI SE QUISER)
-- Dark | Purple | Light
--==================================================
local CURRENT_THEME = "Dark"

--==================================================
-- LOAD WINDUI
--==================================================
local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
))()

--==================================================
-- SERVICES
--==================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local lp = Players.LocalPlayer

--==================================================
-- WINDOW
--==================================================
local Window = WindUI:CreateWindow({
    Title = "Hyper Admin",
    Author = lp.Name,
    Icon = "shield",
    Folder = "HyperAdmin",
    Theme = CURRENT_THEME
})

--==================================================
-- TABS
--==================================================
local BasicTab  = Window:Tab({Title="Basic",  Icon="user"})
local AdminTab  = Window:Tab({Title="Admin",  Icon="crown"})
local FunTab    = Window:Tab({Title="Fun",    Icon="zap"})
local MusicTab  = Window:Tab({Title="Music",  Icon="music"})
local SkyTab    = Window:Tab({Title="Sky",    Icon="cloud"})
local ConfigTab = Window:Tab({Title="Config", Icon="settings"})

--==================================================
-- BASIC
--==================================================
local flying = false
local noclip = false

BasicTab:Slider({
    Title="WalkSpeed",
    Value={Min=0,Max=300,Default=16},
    Callback=function(v)
        local h = lp.Character and lp.Character:FindFirstChild("Humanoid")
        if h then h.WalkSpeed = v end
    end
})

BasicTab:Slider({
    Title="JumpPower",
    Value={Min=0,Max=300,Default=50},
    Callback=function(v)
        local h = lp.Character and lp.Character:FindFirstChild("Humanoid")
        if h then h.JumpPower = v end
    end
})

BasicTab:Toggle({
    Title="Fly",
    Default=false,
    Callback=function(state)
        flying = state
        local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        if state then
            local bv = Instance.new("BodyVelocity",hrp)
            bv.Name="Fly"
            bv.MaxForce=Vector3.new(9e9,9e9,9e9)
            RunService.RenderStepped:Connect(function()
                if bv.Parent and flying then
                    bv.Velocity = workspace.CurrentCamera.CFrame.LookVector*80
                end
            end)
        else
            if hrp:FindFirstChild("Fly") then hrp.Fly:Destroy() end
        end
    end
})

RunService.Stepped:Connect(function()
    if noclip and lp.Character then
        for _,v in pairs(lp.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide=false end
        end
    end
end)

BasicTab:Toggle({
    Title="Noclip",
    Default=false,
    Callback=function(v) noclip=v end
})

BasicTab:Button({
    Title="Fling (Você)",
    Callback=function()
        local hrp=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.Velocity=Vector3.new(9999,9999,9999)
            hrp.RotVelocity=Vector3.new(9999,9999,9999)
        end
    end
})

--==================================================
-- ADMIN
--==================================================
local adminTarget=""

AdminTab:Input({
    Title="Nome do Jogador",
    Placeholder="Player",
    Callback=function(v) adminTarget=v end
})

local function getTarget()
    return Players:FindFirstChild(adminTarget) or lp
end

AdminTab:Button({
    Title="Gigante",
    Callback=function()
        local c=getTarget().Character
        if not c then return end
        for _,v in pairs(c:GetDescendants()) do
            if v:IsA("BasePart") then v.Size*=3 end
        end
    end
})

AdminTab:Button({
    Title="Mini Player",
    Callback=function()
        local c=getTarget().Character
        if not c then return end
        for _,v in pairs(c:GetDescendants()) do
            if v:IsA("BasePart") then v.Size*=0.4 end
        end
    end
})

AdminTab:Button({
    Title="Explodir Cabeça",
    Callback=function()
        local c=getTarget().Character
        if c and c:FindFirstChild("Head") then
            local ex=Instance.new("Explosion",workspace)
            ex.Position=c.Head.Position
            ex.BlastRadius=5
            ex.BlastPressure=0
            c.Head:Destroy()
        end
    end
})

AdminTab:Button({
    Title="Explodir Jogador",
    Callback=function()
        local c=getTarget().Character
        if c and c:FindFirstChild("HumanoidRootPart") then
            local ex=Instance.new("Explosion",workspace)
            ex.Position=c.HumanoidRootPart.Position
            ex.BlastRadius=25
            ex.BlastPressure=0
        end
    end
})

AdminTab:Button({
    Title="Puxar Todos",
    Callback=function()
        local hrp=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _,p in pairs(Players:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                p.Character.HumanoidRootPart.CFrame = hrp.CFrame * CFrame.new(math.random(-6,6),0,math.random(-6,6))
            end
        end
    end
})

AdminTab:Toggle({
    Title="Spin Infinito",
    Default=false,
    Callback=function(state)
        local c=getTarget().Character
        if not c then return end
        local hrp=c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        if state then
            local bav=Instance.new("BodyAngularVelocity",hrp)
            bav.Name="Spin"
            bav.AngularVelocity=Vector3.new(0,30,0)
            bav.MaxTorque=Vector3.new(0,math.huge,0)
        else
            if hrp:FindFirstChild("Spin") then hrp.Spin:Destroy() end
        end
    end
})

AdminTab:Toggle({
    Title="Rainbow Player",
    Default=false,
    Callback=function(state)
        task.spawn(function()
            while state and lp.Character do
                for _,v in pairs(lp.Character:GetDescendants()) do
                    if v:IsA("BasePart") then
                        v.Color = Color3.fromHSV(tick()%5/5,1,1)
                    end
                end
                task.wait(0.1)
            end
        end)
    end
})

--==================================================
-- FUN
--==================================================
local funTarget=""

FunTab:Input({
    Title="Nome do Jogador",
    Placeholder="Player",
    Callback=function(v) funTarget=v end
})

FunTab:Button({
    Title="Fling Jogador",
    Callback=function()
        local t=Players:FindFirstChild(funTarget)
        if t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") then
            local hrp=t.Character.HumanoidRootPart
            hrp.Velocity=Vector3.new(9999,9999,9999)
            hrp.RotVelocity=Vector3.new(9999,9999,9999)
        end
    end
})

FunTab:Button({
    Title="Enviar para Nárnia",
    Callback=function()
        local t=Players:FindFirstChild(funTarget)
        if t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") then
            t.Character.HumanoidRootPart.CFrame=CFrame.new(0,500,0)
        end
    end
})

--==================================================
-- MUSIC
--==================================================
local sound=Instance.new("Sound",workspace)

MusicTab:Input({
    Title="Music ID",
    Placeholder="rbxassetid",
    Callback=function(id)
        sound.SoundId="rbxassetid://"..id
    end
})

MusicTab:Button({Title="Play",Callback=function() sound.Looped=true sound:Play() end})
MusicTab:Button({Title="Stop",Callback=function() sound:Stop() end})

--==================================================
-- SKY
--==================================================
SkyTab:Button({
    Title="Clone no Céu",
    Callback=function()
        local c=lp.Character
        if not c then return end
        local clone=c:Clone()
        clone.Parent=workspace
        for _,v in pairs(clone:GetDescendants()) do
            if v:IsA("Script") or v:IsA("LocalScript") then v:Destroy() end
        end
        local hrp=clone:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.Anchored=true
            hrp.CFrame=CFrame.new(0,500,0)
        end
    end
})

--==================================================
-- CONFIG
--==================================================
ConfigTab:Section({Title="Tema do Painel"})

ConfigTab:Button({
    Title="Tema Preto",
    Callback=function()
        WindUI:Notify({
            Title="Config",
            Content="Use Theme = Dark e reexecute o script",
            Duration=4
        })
    end
})

ConfigTab:Button({
    Title="Tema Roxo",
    Callback=function()
        WindUI:Notify({
            Title="Config",
            Content="Use Theme = Purple e reexecute o script",
            Duration=4
        })
    end
})

ConfigTab:Button({
    Title="Tema Branco (Abas Pretas)",
    Callback=function()
        WindUI:Notify({
            Title="Config",
            Content="Use Theme = Light (fundo branco, abas pretas)",
            Duration=4
        })
    end
})
