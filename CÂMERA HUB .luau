--[[
    ╔══════════════════════════════════════════╗
    ║         CÂMERA HUB  —  Visual Premium    ║
    ║         Compatível com Delta X Android   ║
    ╚══════════════════════════════════════════╝
]]

local TweenService = game:GetService("TweenService")
local RunService   = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")  -- ADICIONADO

-- ══════════════════════════════════════════════
--  UTILIDADES
-- ══════════════════════════════════════════════
local function tween(obj, props, t, style, dir)
    style = style or Enum.EasingStyle.Quad
    dir   = dir   or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(t, style, dir), props):Play()
end

local function roundCorner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
    return c
end

local function stroke(parent, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or Color3.fromRGB(255,255,255)
    s.Thickness = thickness or 1.5
    s.Transparency = transparency or 0
    s.Parent = parent
    return s
end

local function gradient(parent, c0, c1, rotation)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new(c0, c1)
    g.Rotation = rotation or 0
    g.Parent = parent
    return g
end

local function label(parent, text, size, pos, color, font, zIndex)
    local l = Instance.new("TextLabel")
    l.Size = size
    l.Position = pos
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or Color3.fromRGB(255,255,255)
    l.TextScaled = true
    l.Font = font or Enum.Font.GothamBold
    l.ZIndex = zIndex or 5
    l.Parent = parent
    return l
end

-- ══════════════════════════════════════════════
--  ROOT GUI
-- ══════════════════════════════════════════════
local gui = Instance.new("ScreenGui")
gui.Name  = "CameraHubGUI"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = game:GetService("CoreGui")

-- ══════════════════════════════════════════════════════════════════
--  ░░ TELA 1 — SPLASH SCREEN ░░
-- ══════════════════════════════════════════════════════════════════
local splash = Instance.new("Frame")
splash.Size = UDim2.new(1, 0, 1, 0)
splash.BackgroundColor3 = Color3.fromRGB(4, 6, 14)
splash.BackgroundTransparency = 0.35
splash.ZIndex = 10
splash.Parent = gui
gradient(splash,
    Color3.fromRGB(4, 6, 20),
    Color3.fromRGB(10, 14, 36),
    135)

for i = 1, 40 do
    local star = Instance.new("Frame")
    star.Size = UDim2.new(0, math.random(1,3), 0, math.random(1,3))
    star.Position = UDim2.new(math.random()/1, 0, math.random()/1, 0)
    star.BackgroundColor3 = Color3.fromRGB(
        math.random(150,255),
        math.random(150,255),
        255)
    star.BackgroundTransparency = math.random(50,75)/100
    star.BorderSizePixel = 0
    star.ZIndex = 11
    roundCorner(star, 99)
    star.Parent = splash
end

local lineTop = Instance.new("Frame")
lineTop.Size = UDim2.new(0.7, 0, 0, 2)
lineTop.Position = UDim2.new(0.15, 0, 0.18, 0)
lineTop.BackgroundColor3 = Color3.fromRGB(60,140,255)
lineTop.BorderSizePixel = 0
lineTop.ZIndex = 12
lineTop.BackgroundTransparency = 0.3
roundCorner(lineTop, 99)
lineTop.Parent = splash

local lineBot = lineTop:Clone()
lineBot.Position = UDim2.new(0.15, 0, 0.82, 0)
lineBot.BackgroundColor3 = Color3.fromRGB(160, 80, 255)
lineBot.Parent = splash

local tagBoot = label(splash,
    "◈  SYSTEM BOOT  ◈",
    UDim2.new(0.6, 0, 0.06, 0),
    UDim2.new(0.2, 0, 0.10, 0),
    Color3.fromRGB(80, 160, 255),
    Enum.Font.Gotham, 12)
tagBoot.TextTransparency = 0.3

local titleMain = label(splash,
    "CÂMERA HUB",
    UDim2.new(0.85, 0, 0.18, 0),
    UDim2.new(0.075, 0, 0.28, 0),
    Color3.fromRGB(255,255,255),
    Enum.Font.GothamBold, 12)
titleMain.TextStrokeTransparency = 0.7
titleMain.TextStrokeColor3 = Color3.fromRGB(60,130,255)

local titleGlow = label(splash,
    "CÂMERA HUB",
    UDim2.new(0.85, 0, 0.18, 0),
    UDim2.new(0.075, 0, 0.28, 0),
    Color3.fromRGB(80,160,255),
    Enum.Font.GothamBold, 11)
titleGlow.TextTransparency = 0.65

local sep = Instance.new("Frame")
sep.Size = UDim2.new(0.5, 0, 0, 1)
sep.Position = UDim2.new(0.25, 0, 0.50, 0)
sep.BackgroundColor3 = Color3.fromRGB(80,140,255)
sep.BorderSizePixel = 0
sep.BackgroundTransparency = 0.5
sep.ZIndex = 12
sep.Parent = splash

local subTxt = label(splash,
    ">_  initializing camera modules...",
    UDim2.new(0.8, 0, 0.06, 0),
    UDim2.new(0.1, 0, 0.54, 0),
    Color3.fromRGB(100, 200, 120),
    Enum.Font.Code, 12)

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0.6, 0, 0, 6)
barBg.Position = UDim2.new(0.2, 0, 0.68, 0)
barBg.BackgroundColor3 = Color3.fromRGB(20,25,50)
barBg.BorderSizePixel = 0
barBg.ZIndex = 12
roundCorner(barBg, 99)
barBg.Parent = splash

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(60,140,255)
barFill.BorderSizePixel = 0
barFill.ZIndex = 13
roundCorner(barFill, 99)
gradient(barFill, Color3.fromRGB(60,140,255), Color3.fromRGB(140,80,255), 0)
barFill.Parent = barBg

local counter = label(splash,
    "5",
    UDim2.new(0.14, 0, 0.10, 0),
    UDim2.new(0.43, 0, 0.78, 0),
    Color3.fromRGB(255,255,255),
    Enum.Font.GothamBold, 12)

local steps = 5
for i = 1, steps do
    counter.Text = tostring(steps - i + 1)
    subTxt.TextTransparency = 0.3
    wait(0.1)
    subTxt.TextTransparency = 0
    tween(barFill, {Size = UDim2.new(i/steps, 0, 1, 0)}, 0.85,
        Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    wait(1)
end

counter.Text = "✓"
counter.TextColor3 = Color3.fromRGB(80, 220, 120)
subTxt.Text = ">_  all systems online."
wait(0.4)

tween(splash, {BackgroundTransparency = 1}, 0.6)
for _, c in ipairs(splash:GetDescendants()) do
    if c:IsA("TextLabel") then
        tween(c, {TextTransparency = 1}, 0.5)
    elseif c:IsA("Frame") then
        tween(c, {BackgroundTransparency = 1}, 0.5)
    end
end
wait(0.65)
splash:Destroy()

-- ══════════════════════════════════════════════════════════════════
--  ░░ TELA 2 — CÂMERA + PORTAL (5 segundos) ░░
-- ══════════════════════════════════════════════════════════════════
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(1, 0, 1, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(5, 7, 18)
mainFrame.BackgroundTransparency = 0.35
mainFrame.ZIndex = 8
mainFrame.Parent = gui
gradient(mainFrame,
    Color3.fromRGB(5, 7, 22),
    Color3.fromRGB(12, 8, 28),
    160)

for i = 1, 50 do
    local p = Instance.new("Frame")
    p.Size = UDim2.new(0, math.random(1,2), 0, math.random(1,2))
    p.Position = UDim2.new(math.random()/1, 0, math.random()/1, 0)
    p.BackgroundColor3 = Color3.fromRGB(200,210,255)
    p.BackgroundTransparency = math.random(50,75)/100
    p.BorderSizePixel = 0
    p.ZIndex = 9
    roundCorner(p, 99)
    p.Parent = mainFrame
end

local topTitle = label(mainFrame,
    "◈  CÂMERA HUB",
    UDim2.new(0.7, 0, 0.09, 0),
    UDim2.new(0.15, 0, 0.03, 0),
    Color3.fromRGB(255,255,255),
    Enum.Font.GothamBold, 10)
topTitle.TextXAlignment = Enum.TextXAlignment.Center

local topSub = label(mainFrame,
    "select a module below",
    UDim2.new(0.6, 0, 0.05, 0),
    UDim2.new(0.2, 0, 0.11, 0),
    Color3.fromRGB(100,140,200),
    Enum.Font.Gotham, 10)
topSub.TextXAlignment = Enum.TextXAlignment.Center

local tl = Instance.new("Frame")
tl.Size = UDim2.new(0.8, 0, 0, 1)
tl.Position = UDim2.new(0.1, 0, 0.165, 0)
tl.BackgroundColor3 = Color3.fromRGB(60,100,200)
tl.BackgroundTransparency = 0.6
tl.BorderSizePixel = 0
tl.ZIndex = 10
roundCorner(tl, 99)
tl.Parent = mainFrame

-- ══════════════════════════════════
--  CARD CÂMERA (esquerda)
-- ══════════════════════════════════
local camCard = Instance.new("Frame")
camCard.Size = UDim2.new(0.42, 0, 0.68, 0)
camCard.Position = UDim2.new(0.04, 0, 0.20, 0)
camCard.BackgroundColor3 = Color3.fromRGB(12, 18, 40)
camCard.ZIndex = 10
roundCorner(camCard, 18)
stroke(camCard, Color3.fromRGB(60, 130, 255), 1.5, 0.2)
camCard.Parent = mainFrame
gradient(camCard,
    Color3.fromRGB(14, 22, 52),
    Color3.fromRGB(8, 12, 28),
    145)

local camGlow = Instance.new("Frame")
camGlow.Size = UDim2.new(0.9, 0, 0.06, 0)
camGlow.Position = UDim2.new(0.05, 0, -0.01, 0)
camGlow.BackgroundColor3 = Color3.fromRGB(60, 140, 255)
camGlow.BackgroundTransparency = 0.5
camGlow.BorderSizePixel = 0
camGlow.ZIndex = 9
roundCorner(camGlow, 99)
camGlow.Parent = camCard

local camBody = Instance.new("Frame")
camBody.Size = UDim2.new(0.78, 0, 0.40, 0)
camBody.Position = UDim2.new(0.11, 0, 0.18, 0)
camBody.BackgroundColor3 = Color3.fromRGB(26, 30, 42)
camBody.ZIndex = 11
roundCorner(camBody, 10)
stroke(camBody, Color3.fromRGB(80, 120, 200), 1.2, 0.1)
camBody.Parent = camCard
gradient(camBody, Color3.fromRGB(35, 42, 65), Color3.fromRGB(18, 22, 38), 120)

local camRail = Instance.new("Frame")
camRail.Size = UDim2.new(1, 0, 0.22, 0)
camRail.Position = UDim2.new(0, 0, 0, 0)
camRail.BackgroundColor3 = Color3.fromRGB(40, 50, 80)
camRail.BorderSizePixel = 0
camRail.ZIndex = 12
roundCorner(camRail, 10)
camRail.Parent = camBody

local shutterBtn = Instance.new("Frame")
shutterBtn.Size = UDim2.new(0.14, 0, 0.55, 0)
shutterBtn.Position = UDim2.new(0.78, 0, 0.22, 0)
shutterBtn.BackgroundColor3 = Color3.fromRGB(50, 80, 160)
shutterBtn.ZIndex = 12
roundCorner(shutterBtn, 6)
shutterBtn.Parent = camBody

local modeBtn = Instance.new("Frame")
modeBtn.Size = UDim2.new(0.10, 0, 0.35, 0)
modeBtn.Position = UDim2.new(0.63, 0, 0.30, 0)
modeBtn.BackgroundColor3 = Color3.fromRGB(30, 40, 70)
modeBtn.ZIndex = 12
roundCorner(modeBtn, 4)
modeBtn.Parent = camBody

local flash = Instance.new("Frame")
flash.Size = UDim2.new(0.08, 0, 0.22, 0)
flash.Position = UDim2.new(0.08, 0, 0.08, 0)
flash.BackgroundColor3 = Color3.fromRGB(255, 240, 120)
flash.ZIndex = 13
roundCorner(flash, 99)
flash.Parent = camBody

local lensMount = Instance.new("Frame")
lensMount.Size = UDim2.new(0.50, 0, 0.85, 0)
lensMount.Position = UDim2.new(0.16, 0, 0.07, 0)
lensMount.BackgroundColor3 = Color3.fromRGB(15, 18, 30)
lensMount.ZIndex = 12
roundCorner(lensMount, 99)
stroke(lensMount, Color3.fromRGB(80, 120, 200), 2, 0)
lensMount.Parent = camBody

local lensOuter = Instance.new("Frame")
lensOuter.Size = UDim2.new(0.82, 0, 0.82, 0)
lensOuter.Position = UDim2.new(0.09, 0, 0.09, 0)
lensOuter.BackgroundColor3 = Color3.fromRGB(20, 25, 45)
lensOuter.ZIndex = 13
roundCorner(lensOuter, 99)
stroke(lensOuter, Color3.fromRGB(60, 100, 180), 1.5, 0.2)
lensOuter.Parent = lensMount

local lensGlass = Instance.new("Frame")
lensGlass.Size = UDim2.new(0.66, 0, 0.66, 0)
lensGlass.Position = UDim2.new(0.17, 0, 0.17, 0)
lensGlass.BackgroundColor3 = Color3.fromRGB(8, 16, 48)
lensGlass.ZIndex = 14
roundCorner(lensGlass, 99)
lensGlass.Parent = lensOuter
gradient(lensGlass,
    Color3.fromRGB(20, 60, 180),
    Color3.fromRGB(4, 10, 36),
    135)

local lensReflect1 = Instance.new("Frame")
lensReflect1.Size = UDim2.new(0.35, 0, 0.35, 0)
lensReflect1.Position = UDim2.new(0.10, 0, 0.10, 0)
lensReflect1.BackgroundColor3 = Color3.fromRGB(160, 200, 255)
lensReflect1.BackgroundTransparency = 0.4
lensReflect1.BorderSizePixel = 0
lensReflect1.ZIndex = 15
roundCorner(lensReflect1, 99)
lensReflect1.Parent = lensGlass

local lensReflect2 = Instance.new("Frame")
lensReflect2.Size = UDim2.new(0.15, 0, 0.15, 0)
lensReflect2.Position = UDim2.new(0.60, 0, 0.60, 0)
lensReflect2.BackgroundColor3 = Color3.fromRGB(200, 220, 255)
lensReflect2.BackgroundTransparency = 0.55
lensReflect2.BorderSizePixel = 0
lensReflect2.ZIndex = 15
roundCorner(lensReflect2, 99)
lensReflect2.Parent = lensGlass

local camStrap = Instance.new("Frame")
camStrap.Size = UDim2.new(0.08, 0, 0.18, 0)
camStrap.Position = UDim2.new(0.02, 0, 0.72, 0)
camStrap.BackgroundColor3 = Color3.fromRGB(60, 80, 130)
camStrap.ZIndex = 11
roundCorner(camStrap, 4)
camStrap.Parent = camCard

local tripodBase = Instance.new("Frame")
tripodBase.Size = UDim2.new(0.55, 0, 0.04, 0)
tripodBase.Position = UDim2.new(0.22, 0, 0.90, 0)
tripodBase.BackgroundColor3 = Color3.fromRGB(40, 50, 80)
tripodBase.ZIndex = 11
roundCorner(tripodBase, 4)
tripodBase.Parent = camCard

local tripodLeg1 = Instance.new("Frame")
tripodLeg1.Size = UDim2.new(0.04, 0, 0.22, 0)
tripodLeg1.Position = UDim2.new(0.24, 0, 0.70, 0)
tripodLeg1.BackgroundColor3 = Color3.fromRGB(35, 45, 75)
tripodLeg1.ZIndex = 10
roundCorner(tripodLeg1, 2)
tripodLeg1.Parent = camCard

local tripodLeg2 = tripodLeg1:Clone()
tripodLeg2.Position = UDim2.new(0.72, 0, 0.70, 0)
tripodLeg2.Parent = camCard

local tripodCenter = tripodLeg1:Clone()
tripodCenter.Position = UDim2.new(0.48, 0, 0.58, 0)
tripodCenter.Size = UDim2.new(0.04, 0, 0.32, 0)
tripodCenter.Parent = camCard

local camLabel = label(camCard,
    "CÂMERA HUB",
    UDim2.new(0.9, 0, 0.10, 0),
    UDim2.new(0.05, 0, 0.87, 0),
    Color3.fromRGB(80, 160, 255),
    Enum.Font.GothamBold, 11)
camLabel.TextXAlignment = Enum.TextXAlignment.Center
camLabel.TextStrokeColor3 = Color3.fromRGB(0,20,80)
camLabel.TextStrokeTransparency = 0.5

local camSub = label(camCard,
    "📷  camera module",
    UDim2.new(0.9, 0, 0.07, 0),
    UDim2.new(0.05, 0, 0.93, 0),
    Color3.fromRGB(80, 120, 180),
    Enum.Font.Gotham, 11)
camSub.TextXAlignment = Enum.TextXAlignment.Center

-- ══════════════════════════════════
--  CARD PORTAL (direita)
-- ══════════════════════════════════
local portalCard = Instance.new("Frame")
portalCard.Size = UDim2.new(0.42, 0, 0.68, 0)
portalCard.Position = UDim2.new(0.54, 0, 0.20, 0)
portalCard.BackgroundColor3 = Color3.fromRGB(18, 10, 36)
portalCard.ZIndex = 10
roundCorner(portalCard, 18)
stroke(portalCard, Color3.fromRGB(160, 80, 255), 1.5, 0.2)
portalCard.Parent = mainFrame
gradient(portalCard,
    Color3.fromRGB(22, 12, 48),
    Color3.fromRGB(10, 6, 24),
    145)

local portalGlow = Instance.new("Frame")
portalGlow.Size = UDim2.new(0.9, 0, 0.06, 0)
portalGlow.Position = UDim2.new(0.05, 0, -0.01, 0)
portalGlow.BackgroundColor3 = Color3.fromRGB(160, 80, 255)
portalGlow.BackgroundTransparency = 0.5
portalGlow.BorderSizePixel = 0
portalGlow.ZIndex = 9
roundCorner(portalGlow, 99)
portalGlow.Parent = portalCard

local portalOuter = Instance.new("Frame")
portalOuter.Size = UDim2.new(0.68, 0, 0.68, 0)
portalOuter.Position = UDim2.new(0.16, 0, 0.12, 0)
portalOuter.BackgroundColor3 = Color3.fromRGB(90, 20, 180)
portalOuter.ZIndex = 11
roundCorner(portalOuter, 999)
stroke(portalOuter, Color3.fromRGB(200, 100, 255), 2.5, 0)
portalOuter.Parent = portalCard
gradient(portalOuter,
    Color3.fromRGB(140, 40, 255),
    Color3.fromRGB(60, 10, 140),
    135)

local portalMid = Instance.new("Frame")
portalMid.Size = UDim2.new(0.80, 0, 0.80, 0)
portalMid.Position = UDim2.new(0.10, 0, 0.10, 0)
portalMid.BackgroundColor3 = Color3.fromRGB(30, 8, 70)
portalMid.ZIndex = 12
roundCorner(portalMid, 999)
stroke(portalMid, Color3.fromRGB(180, 90, 255), 2, 0.1)
portalMid.Parent = portalOuter
gradient(portalMid,
    Color3.fromRGB(20, 6, 55),
    Color3.fromRGB(60, 15, 120),
    200)

local portalInner = Instance.new("Frame")
portalInner.Size = UDim2.new(0.72, 0, 0.72, 0)
portalInner.Position = UDim2.new(0.14, 0, 0.14, 0)
portalInner.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
portalInner.ZIndex = 13
roundCorner(portalInner, 999)
portalInner.Parent = portalMid
gradient(portalInner,
    Color3.fromRGB(240, 160, 255),
    Color3.fromRGB(100, 30, 200),
    180)

local portalCore = Instance.new("Frame")
portalCore.Size = UDim2.new(0.50, 0, 0.50, 0)
portalCore.Position = UDim2.new(0.25, 0, 0.25, 0)
portalCore.BackgroundColor3 = Color3.fromRGB(255, 220, 255)
portalCore.ZIndex = 14
roundCorner(portalCore, 999)
portalCore.Parent = portalInner
gradient(portalCore,
    Color3.fromRGB(255, 255, 255),
    Color3.fromRGB(220, 160, 255),
    135)

for i = 1, 6 do
    local ray = Instance.new("Frame")
    local ang = (i-1) * 60
    local rx = 0.5 + math.cos(math.rad(ang)) * 0.48
    local ry = 0.5 + math.sin(math.rad(ang)) * 0.48
    ray.Size = UDim2.new(0.06, 0, 0.06, 0)
    ray.Position = UDim2.new(rx - 0.03, 0, ry - 0.03, 0)
    ray.BackgroundColor3 = Color3.fromRGB(200, 140, 255)
    ray.BackgroundTransparency = 0.3
    ray.BorderSizePixel = 0
    ray.ZIndex = 12
    roundCorner(ray, 99)
    ray.Parent = portalOuter
end

for i = 1, 8 do
    local particle = Instance.new("Frame")
    local ang = (i-1) * 45
    local px = 0.5 + math.cos(math.rad(ang)) * 0.56
    local py = 0.5 + math.sin(math.rad(ang)) * 0.56
    particle.Size = UDim2.new(0.04, 0, 0.04, 0)
    particle.Position = UDim2.new(px - 0.02, 0, py - 0.02, 0)
    particle.BackgroundColor3 = Color3.fromRGB(255, 180, 255)
    particle.BackgroundTransparency = 0.5
    particle.BorderSizePixel = 0
    particle.ZIndex = 12
    roundCorner(particle, 99)
    particle.Parent = portalOuter
end

local portalLabel = label(portalCard,
    "PORTAL HUB",
    UDim2.new(0.9, 0, 0.10, 0),
    UDim2.new(0.05, 0, 0.87, 0),
    Color3.fromRGB(180, 100, 255),
    Enum.Font.GothamBold, 11)
portalLabel.TextXAlignment = Enum.TextXAlignment.Center
portalLabel.TextStrokeColor3 = Color3.fromRGB(60, 0, 100)
portalLabel.TextStrokeTransparency = 0.5

local portalSub = label(portalCard,
    "🌀  portal module",
    UDim2.new(0.9, 0, 0.07, 0),
    UDim2.new(0.05, 0, 0.93, 0),
    Color3.fromRGB(140, 80, 200),
    Enum.Font.Gotham, 11)
portalSub.TextXAlignment = Enum.TextXAlignment.Center

local footer = label(mainFrame,
    "▸ tap to continue  •  delta x compatible",
    UDim2.new(0.9, 0, 0.05, 0),
    UDim2.new(0.05, 0, 0.92, 0),
    Color3.fromRGB(60, 80, 130),
    Enum.Font.Gotham, 9)
footer.TextXAlignment = Enum.TextXAlignment.Center

local startTime = tick()
local camAngle    = 0
local portalAngle = 0

local conn = RunService.Heartbeat:Connect(function(dt)
    local t = tick() - startTime
    camAngle    = camAngle    + dt * 38
    portalAngle = portalAngle + dt * 55

    local camSwing = math.sin(math.rad(camAngle)) * 0.022
    camBody.Position = UDim2.new(0.11 + camSwing, 0, 0.18, 0)
    lensMount.Rotation = math.sin(t * 0.8) * 3

    flash.BackgroundTransparency = 0.3 + math.abs(math.sin(t * 2.5)) * 0.5

    portalOuter.Rotation = t * 28
    portalMid.Rotation   = -(t * 18)
    portalInner.Rotation = t * 45

    local pulse = 0.85 + math.sin(t * 5) * 0.08
    portalCore.Size = UDim2.new(0.50 * pulse, 0, 0.50 * pulse, 0)
    portalCore.Position = UDim2.new(0.25 * (2 - pulse), 0, 0.25 * (2 - pulse), 0)

    portalInner.BackgroundTransparency = 0.05 + math.abs(math.sin(t * 3)) * 0.15

    camGlow.BackgroundTransparency    = 0.4 + math.abs(math.sin(t * 2))   * 0.4
    portalGlow.BackgroundTransparency = 0.4 + math.abs(math.sin(t * 2.5)) * 0.4

    local lb = math.abs(math.sin(t * 2.2))
    camLabel.TextColor3    = Color3.fromRGB(60 + lb*40, 140 + lb*30, 255)
    portalLabel.TextColor3 = Color3.fromRGB(160 + lb*40, 80 + lb*20, 255)
end)

wait(5)

conn:Disconnect()

tween(mainFrame, {BackgroundTransparency = 1}, 0.7, Enum.EasingStyle.Quart)
for _, c in ipairs(mainFrame:GetDescendants()) do
    if c:IsA("TextLabel") then
        tween(c, {TextTransparency = 1}, 0.6)
    elseif c:IsA("Frame") then
        tween(c, {BackgroundTransparency = 1}, 0.6)
    end
end
wait(0.75)

gui:Destroy()
print("✓ CÂMERA HUB — encerrado com sucesso.")

-- =============================================================================
-- ADIÇÕES PARA COMPATIBILIDADE PC (SOLARA) + NAVEGAÇÃO POR SETAS + F2 CRIAÇÃO
-- =============================================================================

-- 1. COMPATIBILIDADE COM PC (SOLARA)
local PlayersPC = game:GetService("Players")
local PlayerPC = PlayersPC.LocalPlayer
local MousePC = PlayerPC:GetMouse()

-- Variáveis para navegação por setas
local currentTabPC = nil
local currentIndexPC = 0
local selectedItemPC = nil
local itemsListPC = {}
local isNavigatingPC = false

-- 2. SISTEMA DE NAVEGAÇÃO POR SETAS (CIMA/BAIXO)
local function GetCurrentItemsPC()
    local items = {}
    if currentTabPC then
        for _, child in ipairs(currentTabPC:GetChildren()) do
            if child:IsA("Frame") or child:IsA("ScrollingFrame") then
                for _, btn in ipairs(child:GetChildren()) do
                    if btn:IsA("TextButton") or btn:IsA("ImageButton") then
                        table.insert(items, btn)
                    end
                end
            end
        end
    end
    return items
end

local function HighlightItemPC(item)
    if not item then return end
    
    -- Remove highlight de todos os botões
    if currentTabPC then
        for _, child in ipairs(currentTabPC:GetDescendants()) do
            if child:IsA("TextButton") or child:IsA("ImageButton") then
                child.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
            end
        end
    end
    
    -- Aplica highlight no selecionado
    item.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    print("[SETAS] Item selecionado: " .. (item.Name or "Sem nome"))
end

local function SelectNextPC()
    local items = GetCurrentItemsPC()
    if #items == 0 then return end
    
    if currentIndexPC < #items then
        currentIndexPC = currentIndexPC + 1
    else
        currentIndexPC = 1
    end
    
    selectedItemPC = items[currentIndexPC]
    HighlightItemPC(selectedItemPC)
end

local function SelectPrevPC()
    local items = GetCurrentItemsPC()
    if #items == 0 then return end
    
    if currentIndexPC > 1 then
        currentIndexPC = currentIndexPC - 1
    else
        currentIndexPC = #items
    end
    
    selectedItemPC = items[currentIndexPC]
    HighlightItemPC(selectedItemPC)
end

-- Detecta teclas de seta no Rayfield
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if not currentTabPC then return end
    
    if input.KeyCode == Enum.KeyCode.Down then
        SelectNextPC()
    elseif input.KeyCode == Enum.KeyCode.Up then
        SelectPrevPC()
    end
end)

-- 3. SISTEMA DE CRIAÇÃO COM F2 (CÂMERAS E PORTAIS)
local function CreateAtMousePositionPC(type)
    local mouse = MousePC
    if not mouse then return end
    
    local character = PlayerPC.Character
    if not character then return end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end
    
    -- Pega a posição do mouse no jogo
    local targetPosition = mouse.Hit.Position
    if not targetPosition then
        targetPosition = humanoidRootPart.Position + Vector3.new(0, 0, -10)
    end
    
    print("[F2] Criando " .. type .. " na posição: " .. tostring(targetPosition))
    
    if type == "camera" then
        -- Usa a função de criar avião já existente
        local reference = getPlayerReference()
        if reference then
            local head = reference:FindFirstChild("Head")
            if head then
                local cameraPart = criarAviao(targetPosition, tamanhoAtualCriacao)
                table.insert(cameras, cameraPart)
                cameraAtual = #cameras
                atualizarInfo()
                atualizarListaSelecionados()
                Rayfield:Notify({Title = "✅ Câmera Criada (F2)", Content = "Na posição do mouse!", Duration = 2})
                print("[F2] Câmera criada em: " .. tostring(targetPosition))
            end
        end
        
    elseif type == "portal" then
        -- Usa a função de criar portal já existente
        local reference = getPlayerReference()
        if reference then
            local olhando = reference.HumanoidRootPart.CFrame.LookVector
            criarPortal(targetPosition, olhando)
            print("[F2] Portal criado em: " .. tostring(targetPosition))
        end
    end
end

-- Detecta tecla F2 para criar na posição do mouse
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.F2 then
        -- Verifica se o mouse está sobre algum botão da interface
        local mousePos = UserInputService:GetMouseLocation()
        local foundButton = false
        local buttonType = nil
        
        -- Procura na interface do Rayfield
        for _, window in ipairs(game:GetService("CoreGui"):GetChildren()) do
            if window:IsA("ScreenGui") then
                for _, frame in ipairs(window:GetDescendants()) do
                    if (frame:IsA("TextButton") or frame:IsA("ImageButton")) and frame.Visible then
                        if frame.AbsolutePosition and frame.AbsoluteSize then
                            local isOver = mousePos.X >= frame.AbsolutePosition.X and 
                                          mousePos.X <= frame.AbsolutePosition.X + frame.AbsoluteSize.X and
                                          mousePos.Y >= frame.AbsolutePosition.Y and 
                                          mousePos.Y <= frame.AbsolutePosition.Y + frame.AbsoluteSize.Y
                            
                            if isOver then
                                -- Verifica se é botão de câmera ou portal
                                local text = frame.Text or ""
                                if text:find("Câmera") or text:find("Camera") or text:find("Avião") then
                                    buttonType = "camera"
                                elseif text:find("Portal") then
                                    buttonType = "portal"
                                end
                                foundButton = true
                                break
                            end
                        end
                    end
                end
                if foundButton then break end
            end
        end
        
        if foundButton and buttonType then
            CreateAtMousePositionPC(buttonType)
        elseif foundButton and not buttonType then
            print("[F2] Botão detectado mas não é de câmera ou portal")
        else
            print("[F2] Nenhum botão detectado sob o mouse")
        end
    end
end)

-- 4. INICIALIZAÇÃO DAS FUNÇÕES ADICIONADAS
print("[PC] Sistema compatível com Solara ativado!")
print("[PC] Use SETAS ↑↓ para navegar nos botões")
print("[PC] Passe o mouse sobre um botão e pressione F2 para criar")

-- =============================================================================
-- FIM DAS ADIÇÕES - O RESTO DO SCRIPT PERMANECE IGUAL
-- =============================================================================

--// RAYFIELD
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
	Name = "Sistema Completo",
	LoadingTitle = "Camera Hub",
	LoadingSubtitle = "Rayfield",
	Theme = "Dark"
})

--// SECTIONS
local SectionGuras = Window:CreateTab("Guras", 4483362458)
local SectionCameras = Window:CreateTab("📸 Câmeras", 4483362458)
local SectionPortais = Window:CreateTab("🌀 Portais", 4483362458)
local SectionControles = Window:CreateTab("⚙️ Controles", 4483362458)

-- Armazena a tab atual para navegação
currentTabPC = Window

--// SERVIÇOS
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local cam = workspace.CurrentCamera

--// VARIÁVEIS CÂMERAS (DO SCRIPT DE AVIÕES)
local cameras = {}
local cameraAtual = 1
local vendoCamera = false
local camerasSelecionadasDeletar = {}
local tamanhoAtualCriacao = 1
local avioesInvisiveis = false

--// VARIÁVEIS PORTAIS
local portalAtivo = false
local modoClique = false
local formatoPortal = "Cilindro"
local portaisAtivos = {}
local paresPortais = {}
local numerosDisponiveis = {}
local maiorNumero = 0
local teleportCooldown = {}
local mouse = player:GetMouse()

--// VARIÁVEIS DE SELEÇÃO E EDIÇÃO
local portaisSelecionados = {}

--// TABELA PARA ARMAZENAR O LADO DE APARIÇÃO DE CADA PORTAL
local ladosAparicaoPorPortal = {}

--// AJUSTES DOS PORTAIS
local alturaPortalClique = 3
local tempoTeleporteCooldown = 1
local tamanhoPortal = 6
local distanciaAparicao = 3
local transparenciaPortal = 0.3
local rotacaoPortal = 0
local distanciaDeteccaoPortal = 15
local distanciaCriacaoPortal = 4

--// VARIÁVEIS DE CONTROLE DO SCRIPT
local scriptAtivado = true
local function salvarEstadoScript()
	writefile("estado_script.txt", tostring(scriptAtivado))
end
local function carregarEstadoScript()
	if isfile("estado_script.txt") then
		local estado = readfile("estado_script.txt")
		return estado == "true"
	end
	return true
end
scriptAtivado = carregarEstadoScript()

local function gerarCores()
	local hue = math.random(0, 360)
	local cor1 = Color3.fromHSV(hue / 360, 0.8, 1)
	local cor2 = Color3.fromHSV(hue / 360, 0.5, 1)
	return cor1, cor2
end

local function obterProximoNumero()
	if #numerosDisponiveis > 0 then
		table.sort(numerosDisponiveis)
		return table.remove(numerosDisponiveis, 1)
	else
		maiorNumero = maiorNumero + 1
		return maiorNumero
	end
end

local function liberarNumero(numero)
	table.insert(numerosDisponiveis, numero)
end

--// ==================== PARTE DAS CÂMERAS (SCRIPT DE AVIÕES) ====================

--// FUNÇÃO PARA ALTERNAR VISIBILIDADE DOS AVIÕES
local function alternarVisibilidadeAvioes(visivel)
	for _, cameraPart in ipairs(cameras) do
		if cameraPart and cameraPart.Parent then
			local model = cameraPart.Parent
			for _, parte in ipairs(model:GetChildren()) do
				if parte:IsA("Part") then
					parte.Transparency = visivel and 0 or 1
				end
			end
		end
	end
end

--// FUNÇÃO PARA OBTER REFERÊNCIA DO JOGADOR (COMPATÍVEL COM INVISIBLE FE)
local function getPlayerReference()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        return char
    end
    
    for _, child in ipairs(workspace:GetChildren()) do
        if child:IsA("Model") and child.Name == player.Name then
            if child:FindFirstChild("HumanoidRootPart") then
                return child
            end
        end
    end
    
    for _, humanoid in ipairs(workspace:GetChildren()) do
        if humanoid:IsA("Humanoid") and humanoid.Parent and humanoid.Parent.Name == player.Name then
            if humanoid.Parent:FindFirstChild("HumanoidRootPart") then
                return humanoid.Parent
            end
        end
    end
    
    return nil
end

--// FUNÇÃO PARA ATUALIZAR SELECIONADOS NA LISTA
local function atualizarListaSelecionados()
	local texto = "📷 Câmeras Criadas: "
	if #cameras == 0 then
		texto = texto .. "Nenhuma"
	else
		local lista = {}
		for i = 1, #cameras do
			local selecionado = false
			for _, s in ipairs(camerasSelecionadasDeletar) do
				if s == i then selecionado = true break end
			end
			if selecionado then
				table.insert(lista, "[" .. i .. "]✓")
			else
				table.insert(lista, i)
			end
		end
		texto = texto .. table.concat(lista, ", ")
	end
	camerasCriadasLabel:Set(texto)
end

local infoLabel = SectionCameras:CreateLabel("Câmera: 0 / 0")
local function atualizarInfo()
	infoLabel:Set("Câmera: " .. cameraAtual .. " / " .. #cameras)
end

local camerasCriadasLabel = SectionCameras:CreateLabel("📷 Câmeras Criadas: Nenhuma")

--// FUNÇÃO PROCESSAR SELEÇÃO DE MÚLTIPLAS CÂMERAS (COM ALL)
local function processarSelecaoCameras(texto)
	local selecionados = {}
	local textoUpper = string.upper(texto)
	
	if textoUpper == "ALL" then
		for i = 1, #cameras do
			table.insert(selecionados, i)
		end
	else
		for numero in string.gmatch(texto, "[^%s]+") do
			local num = tonumber(numero)
			if num and num >= 1 and num <= #cameras then
				table.insert(selecionados, num)
			end
		end
	end
	
	local unico = {}
	for _, v in ipairs(selecionados) do
		if not unico[v] then
			unico[v] = true
		end
	end
	
	local resultado = {}
	for k, _ in pairs(unico) do
		table.insert(resultado, k)
	end
	table.sort(resultado)
	
	return resultado
end

--// FUNÇÃO PARA REDIMENSIONAR AVIÃO
local function redimensionarAviao(cameraPart, novaEscala)
	if not cameraPart or not cameraPart.Parent then return end
	local model = cameraPart.Parent
	if not model:IsA("Model") then return end
	
	local escalaAntiga = model:GetAttribute("Escala") or 1
	local fator = novaEscala / escalaAntiga
	
	for _, parte in ipairs(model:GetChildren()) do
		if parte:IsA("Part") then
			parte.Size = parte.Size * fator
			local posRelativa = parte.CFrame.Position - cameraPart.CFrame.Position
			parte.CFrame = CFrame.new(cameraPart.CFrame.Position + (posRelativa * fator)) * (parte.CFrame - parte.CFrame.Position)
		end
	end
	
	model:SetAttribute("Escala", novaEscala)
end

--// FUNÇÃO CRIAR AVIÃO
local function criarAviao(position, tamanho)
	local escala = tamanho or 1
	
	local model = Instance.new("Model")
	model.Name = "Camera3D"
	model.Parent = workspace

	local corpo = Instance.new("Part")
	corpo.Size = Vector3.new(2 * escala, 0.8 * escala, 3 * escala)
	corpo.Material = Enum.Material.SmoothPlastic
	corpo.Color = Color3.fromRGB(245, 245, 245)
	corpo.Anchored = true
	corpo.CanCollide = false
	corpo.CFrame = CFrame.new(position)
	corpo.Parent = model

	local asa = Instance.new("Part")
	asa.Size = Vector3.new(4 * escala, 0.2 * escala, 1.5 * escala)
	asa.Material = Enum.Material.SmoothPlastic
	asa.Color = Color3.fromRGB(245, 245, 245)
	asa.Anchored = true
	asa.CanCollide = false
	asa.CFrame = corpo.CFrame * CFrame.new(0, 0.1 * escala, 0)
	asa.Parent = model

	local cauda = Instance.new("Part")
	cauda.Size = Vector3.new(0.4 * escala, 1 * escala, 1.2 * escala)
	cauda.Material = Enum.Material.SmoothPlastic
	cauda.Color = Color3.fromRGB(245, 245, 245)
	cauda.Anchored = true
	cauda.CanCollide = false
	cauda.CFrame = corpo.CFrame * CFrame.new(0, 0.6 * escala, -1.4 * escala)
	cauda.Parent = model

	local turbina = Instance.new("Part")
	turbina.Shape = Enum.PartType.Cylinder
	turbina.Size = Vector3.new(0.7 * escala, 0.7 * escala, 1 * escala)
	turbina.Material = Enum.Material.Metal
	turbina.Color = Color3.fromRGB(150, 150, 155)
	turbina.Anchored = true
	turbina.CanCollide = false
	turbina.CFrame = asa.CFrame * CFrame.new(0, -0.2 * escala, 0.5 * escala)
	turbina.Parent = model

	local cockpit = Instance.new("Part")
	cockpit.Shape = Enum.PartType.Cylinder
	cockpit.Size = Vector3.new(1 * escala, 0.6 * escala, 1 * escala)
	cockpit.Material = Enum.Material.Glass
	cockpit.Color = Color3.fromRGB(100, 150, 200)
	cockpit.Transparency = 0.3
	cockpit.Anchored = true
	cockpit.CanCollide = false
	cockpit.CFrame = corpo.CFrame * CFrame.new(0, 0.2 * escala, 1.2 * escala)
	cockpit.Parent = model

	model:SetAttribute("Escala", escala)
	model.PrimaryPart = corpo
	
	if avioesInvisiveis then
		for _, parte in ipairs(model:GetChildren()) do
			if parte:IsA("Part") then
				parte.Transparency = 1
			end
		end
	end
	
	return corpo
end

player.CharacterAdded:Connect(function(char)
	wait(0.5)
	if vendoCamera and #cameras > 0 then
		cam.CameraType = Enum.CameraType.Custom
		cam.CameraSubject = cameras[cameraAtual]
	end
end)

workspace.DescendantAdded:Connect(function(descendant)
	if descendant:IsA("Humanoid") and descendant.Parent and descendant.Parent.Name == player.Name then
		wait(0.5)
		if vendoCamera and #cameras > 0 then
			cam.CameraType = Enum.CameraType.Custom
			cam.CameraSubject = cameras[cameraAtual]
		end
	end
end)

--// BOTÃO CRIAR AVIÃO
SectionGuras:CreateButton({
	Name = "✈️ Criar Avião",
	Callback = function()
		local reference = getPlayerReference()
		if not reference then 
			Rayfield:Notify({Title = "Erro", Content = "Não foi possível localizar o personagem", Duration = 3})
			return 
		end
		local head = reference:FindFirstChild("Head")
		if not head then
			for _, part in ipairs(reference:GetChildren()) do
				if part:IsA("Part") and part.Name == "Head" then
					head = part
					break
				end
			end
		end
		if not head then
			Rayfield:Notify({Title = "Erro", Content = "Cabeça não encontrada", Duration = 3})
			return
		end
		local cameraPart = criarAviao(head.CFrame.Position + Vector3.new(0, 2.5, -4), tamanhoAtualCriacao)
		table.insert(cameras, cameraPart)
		cameraAtual = #cameras
		atualizarInfo()
		atualizarListaSelecionados()
		Rayfield:Notify({Title = "✅ Avião Criado", Content = "Avião #" .. cameraAtual .. " (tamanho " .. tamanhoAtualCriacao .. "x)", Duration = 3})
	end
})

SectionCameras:CreateLabel("━━━━━━━━━━━━━━━━━━━━")

--// SLIDER PARA DEFINIR TAMANHO DAS PRÓXIMAS CRIAÇÕES
local sliderTamanhoCriacao = SectionCameras:CreateSlider({
	Name = "📏 Tamanho dos Próximos Aviões",
	Range = {0.5, 3},
	Increment = 0.05,
	Suffix = "x",
	CurrentValue = 1,
	Callback = function(value)
		tamanhoAtualCriacao = value
	end
})

SectionCameras:CreateLabel("━━━━━━━━━━━━━━━━━━━━")

--// TOGGLE INVISIBILIDADE DOS AVIÕES
SectionCameras:CreateToggle({
	Name = "👻 Modo Invisível (ON/OFF)",
	CurrentValue = false,
	Callback = function(value)
		avioesInvisiveis = value
		alternarVisibilidadeAvioes(not value)
		if value then
			Rayfield:Notify({Title = "Modo Invisível", Content = "Todos os aviões estão invisíveis!", Duration = 2})
		else
			Rayfield:Notify({Title = "Modo Visível", Content = "Todos os aviões estão visíveis!", Duration = 2})
		end
	end
})

SectionCameras:CreateLabel("━━━━━━━━━━━━━━━━━━━━")

--// INPUT SELECIONAR AVIÃO PARA VER
local inputNumeroCamera = SectionCameras:CreateInput({
	Name = "🔢 Digite o número da câmera",
	PlaceholderText = "Ex: 1, 2, 3...",
	RemoveTextAfterFocusLost = false,
	Width = 600,
	Height = 40,
	Callback = function(texto)
		local num = tonumber(texto)
		if num and num >= 1 and num <= #cameras then
			cameraAtual = num
			atualizarInfo()
			if vendoCamera then
				cam.CameraSubject = cameras[cameraAtual]
			end
			Rayfield:Notify({Title = "Câmera Selecionada", Content = "Câmera #" .. cameraAtual, Duration = 2})
		else
			Rayfield:Notify({Title = "Erro", Content = "Número inválido! Total: " .. #cameras .. " câmeras", Duration = 2})
		end
	end
})

--// TOGGLE VISÃO
local toggleVisaoCamera = SectionCameras:CreateToggle({
	Name = "👁️ Ativar Visão da Câmera",
	CurrentValue = false,
	Callback = function(value)
		if #cameras == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Nenhuma câmera criada", Duration = 3})
			toggleVisaoCamera:Set(false)
			return
		end
		vendoCamera = value
		if vendoCamera then
			cam.CameraType = Enum.CameraType.Custom
			cam.CameraSubject = cameras[cameraAtual]
		else
			cam.CameraType = Enum.CameraType.Custom
			local reference = getPlayerReference()
			if reference then
				local humanoid = reference:FindFirstChildOfClass("Humanoid")
				if humanoid then
					cam.CameraSubject = humanoid
				end
			end
		end
	end
})

SectionCameras:CreateLabel("━━━━━━━━━━━━━━━━━━━━")

--// INPUT SELECIONAR MÚLTIPLAS CÂMERAS PARA DELETAR
local inputSelecionarDeletar = SectionCameras:CreateInput({
	Name = "🎯 Selecionar câmeras (ex: 1 2 3 ou ALL)",
	PlaceholderText = "Digite: 1 2 3 4 5 ou ALL",
	RemoveTextAfterFocusLost = false,
	Width = 600,
	Height = 40,
	Callback = function(texto)
		if texto == "" then return end
		camerasSelecionadasDeletar = processarSelecaoCameras(texto)
		if #camerasSelecionadasDeletar > 0 then
			local msg = ""
			for i, num in ipairs(camerasSelecionadasDeletar) do
				if i <= 5 then
					msg = msg .. num .. " "
				end
			end
			if #camerasSelecionadasDeletar > 5 then msg = msg .. "e mais " .. (#camerasSelecionadasDeletar - 5) .. "..." end
			Rayfield:Notify({Title = "Câmeras Selecionadas", Content = #camerasSelecionadasDeletar .. " câmera(s): " .. msg, Duration = 2})
		else
			Rayfield:Notify({Title = "Aviso", Content = "Nenhuma câmera válida! Total: " .. #cameras, Duration = 2})
		end
		atualizarListaSelecionados()
	end
})

--// SLIDER AJUSTAR TAMANHO DAS CÂMERAS SELECIONADAS
local sliderTamanhoMultiplo = SectionCameras:CreateSlider({
	Name = "📏 Ajustar Tamanho das Câmeras Selecionadas",
	Range = {0.5, 3},
	Increment = 0.05,
	Suffix = "x",
	CurrentValue = 1,
	Callback = function(value)
		if #camerasSelecionadasDeletar == 0 then
			return
		end
		for _, num in ipairs(camerasSelecionadasDeletar) do
			if cameras[num] then
				redimensionarAviao(cameras[num], value)
			end
		end
		Rayfield:Notify({Title = "📏 Tamanho Ajustado", Content = "Para " .. #camerasSelecionadasDeletar .. " câmera(s): " .. value .. "x", Duration = 1})
	end
})

--// BOTÃO DELETAR CÂMERAS SELECIONADAS
SectionCameras:CreateButton({
	Name = "🗑️ DELETAR Câmeras Selecionadas",
	Callback = function()
		if #camerasSelecionadasDeletar == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione as câmeras primeiro!", Duration = 2})
			return
		end
		
		local removidos = {}
		table.sort(camerasSelecionadasDeletar, function(a,b) return a > b end)
		
		for _, num in ipairs(camerasSelecionadasDeletar) do
			if cameras[num] and cameras[num].Parent then
				table.insert(removidos, num)
				cameras[num].Parent:Destroy()
				table.remove(cameras, num)
			end
		end
		
		if cameraAtual > #cameras then cameraAtual = math.max(1, #cameras) end
		camerasSelecionadasDeletar = {}
		
		if vendoCamera then
			if #cameras > 0 then
				cam.CameraSubject = cameras[cameraAtual]
			else
				vendoCamera = false
				toggleVisaoCamera:Set(false)
				cam.CameraType = Enum.CameraType.Custom
				local reference = getPlayerReference()
				if reference then
					local humanoid = reference:FindFirstChildOfClass("Humanoid")
					if humanoid then cam.CameraSubject = humanoid end
				end
			end
		end
		
		atualizarInfo()
		atualizarListaSelecionados()
		Rayfield:Notify({Title = "🗑️ Câmeras Deletadas", Content = #removidos .. " câmera(s) removida(s)!", Duration = 2})
	end
})

--// BOTÃO DELETAR CÂMERA ATUAL
SectionCameras:CreateButton({
	Name = "🗑️ Deletar Câmera Atual",
	Callback = function()
		if #cameras == 0 then return end
		local numDeletado = cameraAtual
		local cameraPart = cameras[cameraAtual]
		if cameraPart and cameraPart.Parent then cameraPart.Parent:Destroy() end
		table.remove(cameras, cameraAtual)
		if cameraAtual > #cameras then cameraAtual = math.max(1, #cameras) end
		atualizarInfo()
		atualizarListaSelecionados()
		if #cameras == 0 then
			vendoCamera = false
			toggleVisaoCamera:Set(false)
			cam.CameraType = Enum.CameraType.Custom
			local reference = getPlayerReference()
			if reference then
				local humanoid = reference:FindFirstChildOfClass("Humanoid")
				if humanoid then cam.CameraSubject = humanoid end
			end
		end
		Rayfield:Notify({Title = "Avião Deletado", Content = "Avião #" .. numDeletado .. " removido", Duration = 2})
	end
})

SectionCameras:CreateLabel("━━━━━━━━━━━━━━━━━━━━")
SectionCameras:CreateLabel("📝 TEXTO PERSONALIZADO")

--// INPUT TEXTO PARA CÂMERA
local inputTextoCamera = SectionCameras:CreateInput({
	Name = "✏️ Digite o texto para a câmera",
	PlaceholderText = "Ex: Câmera Principal, Entrada...",
	RemoveTextAfterFocusLost = false,
	Width = 600,
	Height = 40,
	Callback = function(texto) end
})

local camerasSelecionadasParaTexto = {}

--// FUNÇÃO PARA PROCESSAR TEXTO (COM SUPORTE A ALL)
local function processarNumerosCamera(texto)
	local selecionados = {}
	local textoUpper = string.upper(texto)
	
	if textoUpper == "ALL" then
		for i = 1, #cameras do
			table.insert(selecionados, i)
		end
	else
		for parte in string.gmatch(texto, "[^%s]+") do
			local num = tonumber(parte)
			if num and num >= 1 and num <= #cameras then 
				table.insert(selecionados, num) 
			end
		end
	end
	
	local unico = {}
	for _, v in ipairs(selecionados) do
		if not unico[v] then
			unico[v] = true
		end
	end
	
	local resultado = {}
	for k, _ in pairs(unico) do
		table.insert(resultado, k)
	end
	table.sort(resultado)
	
	return resultado
end

--// INPUT SELECIONAR CÂMERAS PARA TEXTO
local inputSelecionarCamerasTexto = SectionCameras:CreateInput({
	Name = "🎯 Selecionar Câmeras para texto (ex: 1 2 3 ou ALL)",
	PlaceholderText = "Digite: 1 2 3 ou ALL",
	RemoveTextAfterFocusLost = false,
	Width = 600,
	Height = 40,
	Callback = function(texto)
		if texto == "" then return end
		camerasSelecionadasParaTexto = processarNumerosCamera(texto)
		if #camerasSelecionadasParaTexto > 0 then
			local msg = ""
			for i, num in ipairs(camerasSelecionadasParaTexto) do
				if i <= 5 then
					msg = msg .. num .. " "
				end
			end
			if #camerasSelecionadasParaTexto > 5 then msg = msg .. "e mais " .. (#camerasSelecionadasParaTexto - 5) .. "..." end
			Rayfield:Notify({Title = "Câmeras Selecionadas", Content = #camerasSelecionadasParaTexto .. " câmera(s): " .. msg, Duration = 2})
		else
			Rayfield:Notify({Title = "Aviso", Content = "Nenhuma câmera válida! Total: " .. #cameras, Duration = 2})
		end
	end
})

local textosCamerasAtivos = {}

SectionCameras:CreateButton({
	Name = "📌 APLICAR TEXTO nas Câmeras Selecionadas",
	Callback = function()
		local texto = inputTextoCamera.CurrentValue or ""
		if #camerasSelecionadasParaTexto == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione as câmeras primeiro! Use 1 2 3 ou ALL", Duration = 3})
			return
		end
		if texto == "" then
			Rayfield:Notify({Title = "Aviso", Content = "Digite um texto primeiro!", Duration = 2})
			return
		end
		for _, numCamera in ipairs(camerasSelecionadasParaTexto) do
			if textosCamerasAtivos[numCamera] then
				textosCamerasAtivos[numCamera]:Destroy()
				textosCamerasAtivos[numCamera] = nil
			end
		end
		for _, numCamera in ipairs(camerasSelecionadasParaTexto) do
			local cameraPart = cameras[numCamera]
			if cameraPart and cameraPart.Parent then
				local billboard = cameraPart:FindFirstChild("BillboardGui")
				if not billboard then
					billboard = Instance.new("BillboardGui")
					billboard.Size = UDim2.new(0, 200, 0, 50)
					billboard.Adornee = cameraPart
					billboard.AlwaysOnTop = true
					billboard.StudsOffset = Vector3.new(0, 2, 0)
					billboard.Parent = cameraPart
				end
				for _, child in ipairs(billboard:GetChildren()) do child:Destroy() end
				local container = Instance.new("Frame")
				container.Size = UDim2.new(1, 0, 1, 0)
				container.BackgroundTransparency = 1
				container.Parent = billboard
				local textoNumero = Instance.new("TextLabel")
				textoNumero.Size = UDim2.new(1, 0, 0.4, 0)
				textoNumero.Position = UDim2.new(0, 0, 0, 0)
				textoNumero.BackgroundTransparency = 1
				textoNumero.Text = "✈️ #" .. numCamera
				textoNumero.Font = Enum.Font.GothamBold
				textoNumero.TextSize = 16
				textoNumero.TextColor3 = Color3.fromRGB(255, 255, 255)
				textoNumero.TextStrokeTransparency = 0
				textoNumero.TextStrokeColor3 = Color3.new(0, 0, 0)
				textoNumero.Parent = container
				local textoPersonalizado = Instance.new("TextLabel")
				textoPersonalizado.Size = UDim2.new(1, 0, 0.6, 0)
				textoPersonalizado.Position = UDim2.new(0, 0, 0.35, 0)
				textoPersonalizado.BackgroundTransparency = 1
				textoPersonalizado.Text = texto
				textoPersonalizado.Font = Enum.Font.Gotham
				textoPersonalizado.TextSize = 18
				textoPersonalizado.TextColor3 = Color3.fromRGB(255, 255, 200)
				textoPersonalizado.TextStrokeTransparency = 0.3
				textoPersonalizado.TextStrokeColor3 = Color3.new(0, 0, 0)
				textoPersonalizado.Parent = container
				textosCamerasAtivos[numCamera] = billboard
			end
		end
		Rayfield:Notify({Title = "Texto Aplicado", Content = "Texto adicionado em " .. #camerasSelecionadasParaTexto .. " câmera(s)!", Duration = 2})
	end
})

SectionCameras:CreateButton({
	Name = "🗑️ REMOVER TEXTO das Câmeras Selecionadas",
	Callback = function()
		if #camerasSelecionadasParaTexto == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione as câmeras primeiro!", Duration = 2})
			return
		end
		local removidos = 0
		for _, numCamera in ipairs(camerasSelecionadasParaTexto) do
			if textosCamerasAtivos[numCamera] then
				textosCamerasAtivos[numCamera]:Destroy()
				textosCamerasAtivos[numCamera] = nil
				removidos = removidos + 1
			end
		end
		Rayfield:Notify({Title = "Textos Removidos", Content = removidos .. " texto(s) removido(s)!", Duration = 2})
	end
})

--// ==================== FIM DA PARTE DAS CÂMERAS ====================

--// ==================== PARTE DOS PORTAIS ====================

--// FUNÇÃO PARA PROCESSAR NÚMEROS COM ESPAÇOS (IGUAL AOS AVIÕES)
local function processarNumerosPortais(texto)
	local selecionados = {}
	local textoUpper = string.upper(texto)
	
	if textoUpper == "ALL" then
		for num, _ in pairs(portaisAtivos) do
			table.insert(selecionados, num)
		end
	else
		for numero in string.gmatch(texto, "[^%s]+") do
			local num = tonumber(numero)
			if num and portaisAtivos[num] then
				table.insert(selecionados, num)
			end
		end
	end
	
	local unico = {}
	for _, v in ipairs(selecionados) do
		if not unico[v] then
			unico[v] = true
		end
	end
	
	local resultado = {}
	for k, _ in pairs(unico) do
		table.insert(resultado, k)
	end
	table.sort(resultado)
	
	return resultado
end

--// FUNÇÃO TELEPORTE (AGORA USA O LADO DE CADA PORTAL)
local function teleportarJogador(dePortal, paraPortal, portalDestinoNumero)
	if not scriptAtivado then return end
	
	local reference = getPlayerReference()
	if not reference or not reference:FindFirstChild("HumanoidRootPart") then return end
	
	local playerName = player.Name
	local agora = tick()
	
	if teleportCooldown[playerName] and (agora - teleportCooldown[playerName]) < tempoTeleporteCooldown then
		return
	end
	
	teleportCooldown[playerName] = agora
	
	-- PEGA O LADO DE APARIÇÃO DO PORTAL DE DESTINO
	local lado = ladosAparicaoPorPortal[portalDestinoNumero] or "Frente"
	
	local novaPosicao
	if lado == "Frente" then
		novaPosicao = paraPortal.CFrame * CFrame.new(0, 0, -distanciaAparicao)
	elseif lado == "Trás" then
		novaPosicao = paraPortal.CFrame * CFrame.new(0, 0, distanciaAparicao)
	elseif lado == "Esquerda" then
		novaPosicao = paraPortal.CFrame * CFrame.new(-distanciaAparicao, 0, 0)
	elseif lado == "Direita" then
		novaPosicao = paraPortal.CFrame * CFrame.new(distanciaAparicao, 0, 0)
	elseif lado == "Cima" then
		novaPosicao = paraPortal.CFrame * CFrame.new(0, distanciaAparicao, 0)
	elseif lado == "Baixo" then
		novaPosicao = paraPortal.CFrame * CFrame.new(0, -distanciaAparicao, 0)
	end
	
	-- Mantém a rotação original do jogador
	local rotacaoJogador = reference.HumanoidRootPart.CFrame - reference.HumanoidRootPart.CFrame.Position
	novaPosicao = CFrame.new(novaPosicao.Position) * rotacaoJogador
	
	reference:SetPrimaryPartCFrame(novaPosicao)
end

--// FUNÇÃO CRIAR PORTAL
local function criarPortal(posicao, olhandoPara)
	if not getPlayerReference() then return end
	local numeroPortal = obterProximoNumero()
	local numeroPar = (numeroPortal % 2 == 1) and numeroPortal + 1 or numeroPortal - 1
	local indicePar = math.ceil(numeroPortal / 2)
	
	if not paresPortais[indicePar] then
		local cor1, cor2 = gerarCores()
		paresPortais[indicePar] = {cor1 = cor1, cor2 = cor2}
	end
	
	local cor = (numeroPortal % 2 == 1) and paresPortais[indicePar].cor1 or paresPortais[indicePar].cor2
	local portal = Instance.new("Part")
	portal.Name = "Portal_" .. numeroPortal
	portal.Anchored = true
	portal.CanCollide = false
	portal.Material = Enum.Material.Neon
	portal.Color = cor
	portal.Transparency = transparenciaPortal
	
	-- DEFINE O LADO PADRÃO DO PORTAL COMO "Frente"
	ladosAparicaoPorPortal[numeroPortal] = "Frente"
	
	local cframe = CFrame.new(posicao, posicao + olhandoPara) * CFrame.Angles(0, math.rad(rotacaoPortal), 0)
	
	if formatoPortal == "Cilindro" then
		portal.Shape = Enum.PartType.Cylinder
		portal.Size = Vector3.new(0.5, tamanhoPortal, tamanhoPortal)
		portal.CFrame = cframe * CFrame.Angles(0, math.rad(90), 0)
	elseif formatoPortal == "Esfera" then
		portal.Shape = Enum.PartType.Ball
		portal.Size = Vector3.new(tamanhoPortal, tamanhoPortal, tamanhoPortal)
		portal.CFrame = cframe
	elseif formatoPortal == "Retângulo" then
		portal.Shape = Enum.PartType.Block
		portal.Size = Vector3.new(0.5, tamanhoPortal * 1.3, tamanhoPortal * 0.8)
		portal.CFrame = cframe * CFrame.Angles(0, math.rad(90), 0)
	elseif formatoPortal == "Quadrado" then
		portal.Shape = Enum.PartType.Block
		portal.Size = Vector3.new(0.5, tamanhoPortal, tamanhoPortal)
		portal.CFrame = cframe * CFrame.Angles(0, math.rad(90), 0)
	elseif formatoPortal == "Triângulo" then
		portal.Shape = Enum.PartType.Block
		portal.Size = Vector3.new(0.5, tamanhoPortal, tamanhoPortal)
		portal.CFrame = cframe * CFrame.Angles(0, math.rad(90), 0)
		
		local wedge1 = Instance.new("WedgePart")
		wedge1.Size = Vector3.new(0.5, tamanhoPortal * 0.5, tamanhoPortal)
		wedge1.Material = Enum.Material.Neon
		wedge1.Color = cor
		wedge1.Transparency = transparenciaPortal
		wedge1.Anchored = true
		wedge1.CanCollide = false
		wedge1.CFrame = portal.CFrame * CFrame.new(0, tamanhoPortal * 0.25, 0) * CFrame.Angles(0, 0, math.rad(180))
		wedge1.Parent = portal
	end
	
	portal.Parent = workspace
	
	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 100, 0, 100)
	billboard.Adornee = portal
	billboard.AlwaysOnTop = true
	billboard.Parent = portal
	
	local textoNumero = Instance.new("TextLabel")
	textoNumero.Size = UDim2.new(1, 0, 1, 0)
	textoNumero.BackgroundTransparency = 1
	textoNumero.Text = tostring(numeroPortal)
	textoNumero.Font = Enum.Font.GothamBold
	textoNumero.TextSize = 70
	textoNumero.TextColor3 = Color3.new(1, 1, 1)
	textoNumero.TextStrokeTransparency = 0
	textoNumero.TextStrokeColor3 = Color3.new(0, 0, 0)
	textoNumero.Parent = billboard
	
	portaisAtivos[numeroPortal] = portal
	atualizarListaPortais()
	
	Rayfield:Notify({Title = "Portal #" .. numeroPortal .. " Criado", Content = "Teleporta para Portal #" .. numeroPar, Duration = 2})
end

local function atualizarAlturaPortaisSelecionados(novaAltura)
	for _, numero in ipairs(portaisSelecionados) do
		local portal = portaisAtivos[numero]
		if portal and portal.Parent then
			portal.Position = Vector3.new(portal.Position.X, portal.Position.Y + novaAltura, portal.Position.Z)
		end
	end
end

local function atualizarTamanhoPortaisSelecionados(novoTamanho)
	for _, numero in ipairs(portaisSelecionados) do
		local portal = portaisAtivos[numero]
		if portal and portal.Parent then
			if portal.Shape == Enum.PartType.Cylinder then
				portal.Size = Vector3.new(0.5, novoTamanho, novoTamanho)
			elseif portal.Shape == Enum.PartType.Ball then
				portal.Size = Vector3.new(novoTamanho, novoTamanho, novoTamanho)
			elseif portal.Shape == Enum.PartType.Block then
				if portal.Size.Y > portal.Size.Z then
					portal.Size = Vector3.new(0.5, novoTamanho * 1.3, novoTamanho * 0.8)
				else
					portal.Size = Vector3.new(0.5, novoTamanho, novoTamanho)
				end
			end
			for _, child in ipairs(portal:GetChildren()) do
				if child:IsA("WedgePart") then
					child.Size = Vector3.new(0.5, novoTamanho * 0.5, novoTamanho)
					child.CFrame = portal.CFrame * CFrame.new(0, novoTamanho * 0.25, 0) * CFrame.Angles(0, 0, math.rad(180))
				end
			end
		end
	end
end

local function atualizarTransparenciaPortaisSelecionados(novaTransparencia)
	for _, numero in ipairs(portaisSelecionados) do
		local portal = portaisAtivos[numero]
		if portal and portal.Parent then
			portal.Transparency = novaTransparencia
			for _, child in ipairs(portal:GetChildren()) do
				if child:IsA("WedgePart") then child.Transparency = novaTransparencia end
			end
		end
	end
end

local function atualizarRotacaoPortaisSelecionados(novaRotacao)
	for _, numero in ipairs(portaisSelecionados) do
		local portal = portaisAtivos[numero]
		if portal and portal.Parent then
			local posAtual = portal.Position
			local novoCFrame = CFrame.new(posAtual) * CFrame.Angles(0, math.rad(novaRotacao), 0)
			if portal.Shape == Enum.PartType.Cylinder then
				portal.CFrame = novoCFrame * CFrame.Angles(0, math.rad(90), 0)
			else
				portal.CFrame = novoCFrame
			end
		end
	end
end

--// FUNÇÃO PARA ATUALIZAR LADO DE APARIÇÃO DOS PORTAIS SELECIONADOS
local function atualizarLadoAparicaoPortaisSelecionados(novoLado)
	for _, numero in ipairs(portaisSelecionados) do
		if portaisAtivos[numero] then
			ladosAparicaoPorPortal[numero] = novoLado
		end
	end
end

--// LISTA DE PORTAIS (MOSTRA TODOS AUTOMATICAMENTE)
local portaisCriadosLabel = SectionPortais:CreateLabel("🌀 Portais Criados:")
local portaisListaLabel = SectionPortais:CreateLabel("Nenhum portal criado")

local function atualizarListaPortais()
	local texto = "🌀 Portais Criados: "
	if next(portaisAtivos) == nil then
		texto = texto .. "Nenhum"
	else
		local numeros = {}
		for num in pairs(portaisAtivos) do
			table.insert(numeros, num)
		end
		table.sort(numeros)
		
		local lista = {}
		for i, num in ipairs(numeros) do
			table.insert(lista, num)
		end
		texto = texto .. table.concat(lista, " ")
	end
	portaisListaLabel:Set(texto)
end

SectionPortais:CreateLabel("━━━━━━━━━━━━━━━━━━━━")
SectionPortais:CreateLabel("🎯 SELEÇÃO DE PORTAIS")

--// INPUT SELECIONAR PORTAIS (COM ESPAÇOS - IGUAL AVIÕES)
local inputSelecionarPortais = SectionPortais:CreateInput({
	Name = "Selecionar Portais (ex: 1 2 3 ou ALL)",
	PlaceholderText = "Digite: 1 2 3 4 5 ou ALL",
	RemoveTextAfterFocusLost = false,
	Width = 600,
	Height = 40,
	Callback = function(texto)
		if texto == "" then return end
		portaisSelecionados = processarNumerosPortais(texto)
		if #portaisSelecionados > 0 then
			local msg = ""
			for i, num in ipairs(portaisSelecionados) do
				if i <= 5 then
					msg = msg .. num .. " "
				end
			end
			if #portaisSelecionados > 5 then msg = msg .. "e mais " .. (#portaisSelecionados - 5) .. "..." end
			Rayfield:Notify({Title = "Portais Selecionados", Content = #portaisSelecionados .. " portal(is): " .. msg, Duration = 2})
		else
			Rayfield:Notify({Title = "Aviso", Content = "Nenhum portal válido!", Duration = 2})
		end
		atualizarListaPortais()
	end
})

SectionPortais:CreateLabel("━━━━━━━━━━━━━━━━━━━━")
SectionPortais:CreateLabel("🔧 EDITAR PORTAIS SELECIONADOS")

SectionPortais:CreateSlider({
	Name = "📡 Distância de Detecção (Selecionados)",
	Range = {1, 50},
	Increment = 1,
	Suffix = " studs",
	CurrentValue = 15,
	Callback = function(val)
		if #portaisSelecionados == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione portais primeiro!", Duration = 2})
			return
		end
		distanciaDeteccaoPortal = val
		Rayfield:Notify({Title = "Distância Ajustada", Content = "Detecção: " .. val .. " studs para portais selecionados", Duration = 1.5})
	end
})

SectionPortais:CreateSlider({
	Name = "⬆️ Altura (Selecionados)",
	Range = {-10, 20},
	Increment = 0.5,
	Suffix = " studs",
	CurrentValue = 0,
	Callback = function(val)
		if #portaisSelecionados == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione portais primeiro!", Duration = 2})
			return
		end
		atualizarAlturaPortaisSelecionados(val - alturaPortalClique)
		alturaPortalClique = val
	end
})

SectionPortais:CreateSlider({
	Name = "📏 Tamanho (Selecionados)",
	Range = {2, 20},
	Increment = 0.5,
	Suffix = " studs",
	CurrentValue = 6,
	Callback = function(val)
		if #portaisSelecionados == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione portais primeiro!", Duration = 2})
			return
		end
		tamanhoPortal = val
		atualizarTamanhoPortaisSelecionados(val)
	end
})

SectionPortais:CreateSlider({
	Name = "👻 Transparência (Selecionados)",
	Range = {0, 1},
	Increment = 0.05,
	Suffix = "",
	CurrentValue = 0.3,
	Callback = function(val)
		if #portaisSelecionados == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione portais primeiro!", Duration = 2})
			return
		end
		transparenciaPortal = val
		atualizarTransparenciaPortaisSelecionados(val)
	end
})

SectionPortais:CreateSlider({
	Name = "🔄 Rotação (Selecionados)",
	Range = {0, 360},
	Increment = 5,
	Suffix = "°",
	CurrentValue = 0,
	Callback = function(val)
		if #portaisSelecionados == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione portais primeiro!", Duration = 2})
			return
		end
		rotacaoPortal = val
		atualizarRotacaoPortaisSelecionados(val)
	end
})

--// TEXTO PERSONALIZADO NOS PORTAIS
SectionPortais:CreateLabel("━━━━━━━━━━━━━━━━━━━━")
SectionPortais:CreateLabel("📝 TEXTO PERSONALIZADO")

--// INPUT TEXTO PARA PORTAL
local inputTextoPortal = SectionPortais:CreateInput({
	Name = "✏️ Digite o texto para o portal",
	PlaceholderText = "Ex: Entrada, Saída, Cuidado...",
	RemoveTextAfterFocusLost = false,
	Width = 600,
	Height = 40,
	Callback = function(texto) end
})

SectionPortais:CreateButton({
	Name = "📌 APLICAR TEXTO nos Portais Selecionados",
	Callback = function()
		local texto = inputTextoPortal.CurrentValue or ""
		if #portaisSelecionados == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione portais primeiro!", Duration = 2})
			return
		end
		if texto == "" then
			Rayfield:Notify({Title = "Aviso", Content = "Digite um texto primeiro!", Duration = 2})
			return
		end
		
		for _, numero in ipairs(portaisSelecionados) do
			local portal = portaisAtivos[numero]
			if portal and portal.Parent then
				local billboard = portal:FindFirstChild("BillboardGui")
				if not billboard then
					billboard = Instance.new("BillboardGui")
					billboard.Size = UDim2.new(0, 150, 0, 150)
					billboard.Adornee = portal
					billboard.AlwaysOnTop = true
					billboard.Parent = portal
				end
				
				for _, child in ipairs(billboard:GetChildren()) do
					child:Destroy()
				end
				
				local container = Instance.new("Frame")
				container.Size = UDim2.new(1, 0, 1, 0)
				container.BackgroundTransparency = 1
				container.Parent = billboard
				
				local textoNumero = Instance.new("TextLabel")
				textoNumero.Size = UDim2.new(1, 0, 0.5, 0)
				textoNumero.Position = UDim2.new(0, 0, 0, 0)
				textoNumero.BackgroundTransparency = 1
				textoNumero.Text = tostring(numero)
				textoNumero.Font = Enum.Font.GothamBold
				textoNumero.TextSize = 70
				textoNumero.TextColor3 = Color3.new(1, 1, 1)
				textoNumero.TextStrokeTransparency = 0
				textoNumero.TextStrokeColor3 = Color3.new(0, 0, 0)
				textoNumero.Parent = container
				
				local textoPersonalizado = Instance.new("TextLabel")
				textoPersonalizado.Size = UDim2.new(1, 0, 0.4, 0)
				textoPersonalizado.Position = UDim2.new(0, 0, 0.60, 0)
				textoPersonalizado.BackgroundTransparency = 1
				textoPersonalizado.Text = texto
				textoPersonalizado.Font = Enum.Font.Gotham
				textoPersonalizado.TextSize = 30
				textoPersonalizado.TextColor3 = Color3.fromRGB(255, 255, 200)
				textoPersonalizado.TextStrokeTransparency = 0.3
				textoPersonalizado.TextStrokeColor3 = Color3.new(0, 0, 0)
				textoPersonalizado.Parent = container
			end
		end
		
		Rayfield:Notify({Title = "Texto Aplicado", Content = "Texto adicionado abaixo do número em " .. #portaisSelecionados .. " portal(is)", Duration = 2})
	end
})

SectionPortais:CreateSlider({
	Name = "📍 Distância de aparição do portal",
	Range = {1, 20},
	Increment = 0.5,
	Suffix = " studs",
	CurrentValue = 4,
	Callback = function(val)
		distanciaCriacaoPortal = val
		Rayfield:Notify({Title = "Distância Ajustada", Content = "Portais serão criados a " .. val .. " studs à frente", Duration = 1.5})
	end
})

SectionPortais:CreateSlider({
	Name = "📍 Distância de Aparição (Teleporte)",
	Range = {1, 15},
	Increment = 0.5,
	Suffix = " studs",
	CurrentValue = 3,
	Callback = function(val)
		distanciaAparicao = val
		Rayfield:Notify({Title = "Distância Ajustada", Content = "Aparecerá a " .. val .. " studs", Duration = 1.5})
	end
})

--// DROPDOWN LADO DE APARIÇÃO (AGORA SÓ MEXE NOS PORTAIS SELECIONADOS!)
SectionPortais:CreateDropdown({
	Name = "🧭 Lado de Aparição (Selecionados)",
	Options = {"Esquerda", "Direita", "Frente", "Trás", "Cima", "Baixo"},
	CurrentOption = {"Esquerda"},
	MultipleOptions = false,
	Callback = function(option)
		if #portaisSelecionados == 0 then
			Rayfield:Notify({Title = "Aviso", Content = "Selecione os portais primeiro!", Duration = 2})
			return
		end
		
		local opcaoSelecionada = option[1]
		local ladoReal
		
		if opcaoSelecionada == "Esquerda" then
			ladoReal = "Frente"
		elseif opcaoSelecionada == "Direita" then
			ladoReal = "Trás"
		elseif opcaoSelecionada == "Frente" then
			ladoReal = "Esquerda"
		elseif opcaoSelecionada == "Trás" then
			ladoReal = "Direita"
		else
			ladoReal = opcaoSelecionada
		end
		
		-- SÓ MUDAR O LADO DOS PORTAIS SELECIONADOS
		atualizarLadoAparicaoPortaisSelecionados(ladoReal)
		
		Rayfield:Notify({Title = "Lado Alterado", Content = "Aparição: " .. opcaoSelecionada .. " para " .. #portaisSelecionados .. " portal(is)", Duration = 2})
	end
})

SectionPortais:CreateSlider({
	Name = "⏱️ Cooldown de Teleporte",
	Range = {0, 10},
	Increment = 0.5,
	Suffix = " seg",
	CurrentValue = 1,
	Callback = function(val)
		tempoTeleporteCooldown = val
		Rayfield:Notify({Title = "Cooldown Ajustado", Content = val .. " segundos entre teleportes", Duration = 1.5})
	end
})

SectionPortais:CreateLabel("━━━━━━━━━━━━━━━━━━━━")
SectionPortais:CreateLabel("➕ CRIAR NOVOS PORTAIS")

SectionPortais:CreateToggle({
	Name = "🎯 Portal na Frente (distância ajustável)",
	CurrentValue = false,
	Callback = function(value)
		portalAtivo = value
		if value then modoClique = false end
	end
})

SectionPortais:CreateToggle({
	Name = "🖱️ Portal no Clique",
	CurrentValue = false,
	Callback = function(value)
		modoClique = value
		if value then portalAtivo = false end
	end
})

SectionPortais:CreateSlider({
	Name = "⬆️ Altura do Portal (Modo Clique)",
	Range = {0, 20},
	Increment = 0.5,
	Suffix = " studs",
	CurrentValue = 3,
	Callback = function(val)
		alturaPortalClique = val
		Rayfield:Notify({Title = "Altura Ajustada", Content = "Portal será criado a " .. val .. " studs do chão", Duration = 1.5})
	end
})

SectionPortais:CreateDropdown({
	Name = "🔷 Formato do Portal",
	Options = {"Cilindro", "Esfera", "Retângulo", "Quadrado", "Triângulo"},
	CurrentOption = {"Cilindro"},
	MultipleOptions = false,
	Callback = function(option)
		formatoPortal = option[1]
		Rayfield:Notify({Title = "Formato Alterado", Content = "Portal: " .. formatoPortal, Duration = 2})
	end
})

SectionPortais:CreateLabel("━━━━━━━━━━━━━━━━━━━━")
SectionPortais:CreateLabel("🗑️ DELETAR PORTAIS")

--// INPUT DELETAR PORTAIS (COM ESPAÇOS)
local inputDeletarPortais = SectionPortais:CreateInput({
	Name = "Digite os números (ex: 1 2 3 5)",
	PlaceholderText = "1 2 3 5 ou ALL",
	RemoveTextAfterFocusLost = false,
	Width = 600,
	Height = 40,
	Callback = function(texto) end
})

SectionPortais:CreateButton({
	Name = "🗑️ DELETAR Portais Selecionados",
	Callback = function()
		local texto = inputDeletarPortais.CurrentValue or ""
		if texto == "" then
			Rayfield:Notify({Title = "Erro", Content = "Digite os números dos portais!", Duration = 3})
			return
		end
		local portaisDeletados = 0
		local numerosParaDeletar = processarNumerosPortais(texto)
		for _, num in ipairs(numerosParaDeletar) do
			if portaisAtivos[num] then
				portaisAtivos[num]:Destroy()
				portaisAtivos[num] = nil
				ladosAparicaoPorPortal[num] = nil
				liberarNumero(num)
				portaisDeletados = portaisDeletados + 1
			end
		end
		
		portaisSelecionados = {}
		atualizarListaPortais()
		
		if portaisDeletados > 0 then
			Rayfield:Notify({Title = "Portais Deletados", Content = portaisDeletados .. " portal(is) removido(s)!", Duration = 3})
		else
			Rayfield:Notify({Title = "Aviso", Content = "Nenhum portal encontrado", Duration = 3})
		end
	end
})

SectionPortais:CreateButton({
	Name = "🗑️ DELETAR Todos os Portais",
	Callback = function()
		for _, portal in pairs(portaisAtivos) do portal:Destroy() end
		portaisAtivos = {}
		paresPortais = {}
		numerosDisponiveis = {}
		maiorNumero = 0
		teleportCooldown = {}
		portaisSelecionados = {}
		ladosAparicaoPorPortal = {}
		atualizarListaPortais()
		Rayfield:Notify({Title = "Portais", Content = "Todos os portais deletados!", Duration = 3})
	end
})

SectionPortais:CreateLabel("Info: 1↔2 | 3↔4 | 5↔6 | 7↔8...")

--// ABA CONTROLES
SectionControles:CreateLabel("⚙️ GERENCIAMENTO DO SCRIPT")

SectionControles:CreateToggle({
	Name = "✅ Script Ativado",
	CurrentValue = scriptAtivado,
	Callback = function(value)
		scriptAtivado = value
		salvarEstadoScript()
		if value then
			Rayfield:Notify({Title = "Script Ativado", Content = "O script foi reativado!", Duration = 3})
		else
			Rayfield:Notify({Title = "Script Desativado", Content = "O script foi desativado temporariamente.", Duration = 3})
		end
	end
})

SectionControles:CreateButton({
	Name = "🔄 Resetar Cooldown dos Portais",
	Callback = function()
		teleportCooldown = {}
		Rayfield:Notify({Title = "✅ Cooldown Resetado", Content = "Agora os portais devem funcionar novamente!", Duration = 3})
	end
})

SectionControles:CreateButton({
	Name = "🔄 Trocar de Servidor",
	Callback = function()
		Rayfield:Notify({Title = "Trocando de Servidor", Content = "Procurando novo servidor...", Duration = 3})
		salvarEstadoScript()
		
		local PlaceId = game.PlaceId
		local HttpService = game:GetService("HttpService")
		local serversUrl = "https://games.roblox.com/v1/games/" .. PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
		
		local function encontrarServidor(cursor)
			local url = serversUrl
			if cursor then url = url .. "&cursor=" .. cursor end
			local success, result = pcall(function()
				return game:HttpGet(url)
			end)
			if success then return HttpService:JSONDecode(result) end
			return nil
		end
		
		local servidorEncontrado = nil
		local proximoCursor = nil
		
		repeat
			local dados = encontrarServidor(proximoCursor)
			if dados and dados.data then
				for _, servidor in pairs(dados.data) do
					if servidor.playing < servidor.maxPlayers and servidor.id ~= game.JobId then
						servidorEncontrado = servidor
						break
					end
				end
				proximoCursor = dados.nextPageCursor
			else
				break
			end
		until servidorEncontrado or not proximoCursor
		
		if servidorEncontrado then
			TeleportService:TeleportToPlaceInstance(PlaceId, servidorEncontrado.id, player)
		else
			Rayfield:Notify({Title = "Erro", Content = "Nenhum servidor disponível encontrado", Duration = 3})
		end
	end
})

SectionControles:CreateLabel("━━━━━━━━━━━━━━━━━━━━")
SectionControles:CreateLabel("ℹ️ INFO")
SectionControles:CreateLabel("O script será reativado automaticamente")
SectionControles:CreateLabel("após trocar de servidor")

--// EVENTOS DO MOUSE
mouse.Button1Down:Connect(function()
	if not scriptAtivado then return end
	local reference = getPlayerReference()
	if not reference then return end
	local hrp = reference:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	if portalAtivo then
		local posicao = (hrp.CFrame * CFrame.new(0, 0, -distanciaCriacaoPortal)).Position
		local olhando = hrp.CFrame.LookVector
		criarPortal(posicao, olhando)
	elseif modoClique then
		local posicaoBase = mouse.Hit.Position
		local posicaoFinal = Vector3.new(posicaoBase.X, posicaoBase.Y + alturaPortalClique, posicaoBase.Z)
		local olhando = hrp.CFrame.LookVector
		criarPortal(posicaoFinal, olhando)
	end
end)

--// RENDERIZAÇÃO (CÂMERAS)
RunService.RenderStepped:Connect(function()
	if vendoCamera and #cameras > 0 then
		if cam.CameraSubject ~= cameras[cameraAtual] then
			cam.CameraSubject = cameras[cameraAtual]
		end
	end
end)

--// DETECÇÃO DE PORTAIS
RunService.Heartbeat:Connect(function()
	if not scriptAtivado then return end
	
	local reference = getPlayerReference()
	if not reference then return end
	
	local hrp = reference:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	
	local playerPos = hrp.Position
	
	for numeroPortal, portal in pairs(portaisAtivos) do
		if portal and portal.Parent then
			local distancia = (portal.Position - playerPos).Magnitude
			local distanciaUsar = distanciaDeteccaoPortal
			
			local portalSelecionado = false
			for _, numSelecionado in ipairs(portaisSelecionados) do
				if numSelecionado == numeroPortal then
					portalSelecionado = true
					break
				end
			end
			
			if not portalSelecionado then
				distanciaUsar = 3
			end
			
			if distancia <= distanciaUsar then
				local numeroPar = (numeroPortal % 2 == 1) and numeroPortal + 1 or numeroPortal - 1
				local portalDestino = portaisAtivos[numeroPar]
				if portalDestino and portalDestino.Parent then
					teleportarJogador(portal, portalDestino, numeroPar)
				end
			end
		else
			portaisAtivos[numeroPortal] = nil
		end
	end
end)

--// ATUALIZAÇÃO PERIÓDICA
spawn(function()
	while true do
		wait(1)
		atualizarListaPortais()
		atualizarListaSelecionados()
		atualizarInfo()
	end
end)

--// INICIALIZAÇÃO
atualizarListaPortais()
atualizarListaSelecionados()
atualizarInfo()

if scriptAtivado then
	Rayfield:Notify({Title = "✅ Script Carregado", Content = "Sistema Completo ativado! (Compatível com INVISIBLE FE)", Duration = 3})
else
	Rayfield:Notify({Title = "⚠️ Script Carregado (Desativado)", Content = "Ative o script na aba Controles", Duration = 3})
end

print("=========================================")
print("✅ SISTEMA COMPLETO CARREGADO!")
print("✈️ CORREÇÃO: Aviões agora são criados virados para frente!")
print("👻 COMPATÍVEL COM INVISIBLE FE!")
print("✈️ Aviões com seleção múltipla e redimensionamento")
print("🌀 Portais com seleção por ESPAÇOS (1 2 3 4 5)")
print("🎯 Teleporte corrigido (cooldown por timestamp)")
print("📝 Texto personalizado para aviões e portais")
print("📍 Distância de aparição do portal ajustável")
print("🟩 Portais quadrados funcionam igual os redondos!")
print("📋 Lista de portais IGUAL à dos aviões!")
print("👻 Botão ON/OFF para deixar aviões invisíveis!")
print("🔤 Caixas de texto aumentadas!")
print("=========================================")
print("")
print("[PC] ✅ COMPATIBILIDADE COM SOLARA ATIVADA!")
print("[PC] Use SETAS ↑↓ para navegar nos botões")
print("[PC] Passe o mouse sobre um botão e pressione F2 para criar")
print("=========================================")
