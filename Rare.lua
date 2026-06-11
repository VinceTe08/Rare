local lp = game.Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

for _, v in ipairs(char:GetChildren()) do
    if v.Name == "RareAura" then v:Destroy() end
end

local function CS(kps)
    local out = {}
    for _, k in ipairs(kps) do
        table.insert(out, ColorSequenceKeypoint.new(k[1], Color3.new(k[2],k[3],k[4])))
    end
    return ColorSequence.new(out)
end

local function NS(kps)
    local out = {}
    for _, k in ipairs(kps) do
        table.insert(out, NumberSequenceKeypoint.new(k[1],k[2],k[3] or 0))
    end
    return NumberSequence.new(out)
end

local eDirs = {
    [0]=Enum.NormalId.Top,[1]=Enum.NormalId.Bottom,
    [2]=Enum.NormalId.Front,[3]=Enum.NormalId.Back,
    [4]=Enum.NormalId.Left,[5]=Enum.NormalId.Right
}

local function PE(parent, p)
    local pe = Instance.new("ParticleEmitter")
    pe.Texture=p.tex; pe.Color=CS(p.color); pe.Size=NS(p.size)
    pe.Transparency=NS(p.trans); pe.Speed=NumberRange.new(p.sp[1],p.sp[2])
    pe.Lifetime=NumberRange.new(p.li[1],p.li[2]); pe.Rate=p.rate
    pe.SpreadAngle=Vector2.new(p.spr[1],p.spr[2])
    pe.Rotation=NumberRange.new(p.rot[1],p.rot[2])
    pe.RotSpeed=NumberRange.new(p.rs[1],p.rs[2])
    pe.LightEmission=p.le or 1; pe.LightInfluence=p.li2 or 0
    pe.EmissionDirection=eDirs[p.ed or 0]
    pe.Enabled=p.en~=false; pe.Parent=parent
end

local aura = Instance.new("Model")
aura.Name = "RareAura"
aura.Parent = char

local torso = Instance.new("Part")
torso.Name = "Torso"
torso.Size = Vector3.new(4,1,2)
torso.Transparency = 1
torso.CanCollide = false
torso.Anchored = false
torso.CFrame = hrp.CFrame
torso.Parent = aura

local weld = Instance.new("WeldConstraint")
weld.Part0 = hrp
weld.Part1 = torso
weld.Parent = torso

local blue = {{0,0.431373,0.733333,1},{1,0.431373,0.733333,1}}
local blue2 = {{0,0.258824,0.741176,1},{1,0.258824,0.741176,1}}

-- Rare1 attachment (0,0,0) - spinning ring glow
local att1 = Instance.new("Attachment")
att1.Name = "Rare1"
att1.CFrame = CFrame.new(0,0,0)
att1.Parent = torso

PE(att1, {
    tex="rbxassetid://7216847656",
    color=blue,
    size={{0,4,0},{1,4,0}},
    trans={{0,1,0},{0.497375,0.7625,0},{1,1,0}},
    sp={0,0}, li={1,1}, rate=20, spr={0,0},
    rot={-360,360}, rs={180,180}, le=1, ed=0
})

local light = Instance.new("PointLight")
light.Brightness = 0.5
light.Range = 8
light.Color = Color3.new(0.364706, 0.482353, 1)
light.Parent = att1

-- Rare2 attachment (0,-1.5,0) - orbs and stars
local att2 = Instance.new("Attachment")
att2.Name = "Rare2"
att2.CFrame = CFrame.new(0,-1.5,0)
att2.Parent = torso

-- orb (disabled by default like original)
PE(att2, {
    tex="rbxassetid://14735002879",
    color=blue2,
    size={{0,0.75,0.25},{1,0.75,0.25}},
    trans={{0,1,0},{0.5,0.13125,0},{0.843832,0.55625,0},{1,1,0}},
    sp={2,3}, li={2,2}, rate=20, spr={360,360},
    rot={-360,360}, rs={-140,140}, le=1, ed=0, en=false
})

-- stars (disabled by default like original)
PE(att2, {
    tex="rbxassetid://9563725604",
    color=blue2,
    size={{0,0,0},{0.1,0.3,0},{0.531394,0.625,0.175},{1,0,0}},
    trans={{0,1,0},{0.5,0.13125,0},{0.828084,0.4,0},{1,1,0}},
    sp={2,3}, li={3,3}, rate=5, spr={360,360},
    rot={-360,360}, rs={-140,140}, le=1, ed=0, en=false
})

-- Billboard
local bb = Instance.new("BillboardGui")
bb.Size = UDim2.new(4,0,1,0)
bb.StudsOffset = Vector3.new(0,3,0)
bb.Parent = torso

local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(1,0,1,0)
lbl.BackgroundTransparency = 1
lbl.Text = "1 kill"
lbl.TextColor3 = Color3.new(0.431373,0.733333,1)
lbl.TextScaled = true
lbl.Font = Enum.Font.GothamBold
lbl.TextStrokeTransparency = 0.5
lbl.Parent = bb

print("Rare aura loaded!")