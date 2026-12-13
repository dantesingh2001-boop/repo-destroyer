-- FlowAuth LRM compatibility variables
-- FlowAuth console: normal
LRM_IsUserPremium=false
LRM_KeyTier="keyless"
LRM_LinkedDiscordID="\048"
LRM_ScriptName="\052\107\116\032\119\101\108\100"
LRM_TotalExecutions=0
LRM_SecondsLeft=math.huge
LRM_UserNote="\078\111\116\032\115\112\101\099\105\102\105\101\100"
LRM_ScriptVersion="\048\046\048\046\048\046\052\053"
LRM_ExecutionTrace="\102\097\049\095\048\051\110\067\103\083\065\117\081\112\074\121\107\112\119\084\075\050\098\112\079\075\048\097"
do local _={3547972225,539902610,1922210835,728164664,44314,1415213143} end
-- FlowAuth target internal
-- FlowAuth payload
--@flowauth:fa1_03nCgSAuQpJykpwTK2bpOK0a
print("[4kt] file loaded")
-- language: Lua, file: 4kt_hub.lua, target: Roblox executor
-- 4kt welder · script by 4kt · v12.2 "headtags fixed · strict speed pack"

local P    = game:GetService("Players")
local RS   = game:GetService("RunService")
local UIS  = game:GetService("UserInputService")
local TW   = game:GetService("TweenService")
local WS   = game:GetService("Workspace")
local HS   = game:GetService("HttpService")
local RPS  = game:GetService("ReplicatedStorage")
local TC   = game:GetService("TextChatService")
local SS   = game:GetService("SoundService")
local LG   = game:GetService("Lighting")
local LP   = P.LocalPlayer
local CH   = LP.Character -- never yield forever on character
local PG   = nil
pcall(function()
    PG = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 3)
end)
print("[4kt Welder] boot...")

-- ANIM COPY ENGINE (embedded · Coco extract · no standalone GUI)
;(function()
    local __4ktAnimCopySrc = "<!-- animcopy engine: full source in PART 2 (animcopy_engine.lua), payload lines 40-2073 -->"
    local okLoad, fnOrErr = pcall(loadstring, __4ktAnimCopySrc)
    if okLoad and type(fnOrErr) == "function" then
        local okRun, errRun = pcall(fnOrErr)
        if not okRun then
            warn("[4kt AnimCopy] run failed:", errRun)
            print("[4kt AnimCopy] run failed:", tostring(errRun))
        end
    else
        warn("[4kt AnimCopy] loadstring failed:", fnOrErr)
        print("[4kt AnimCopy] loadstring failed:", tostring(fnOrErr))
    end
end)()

-- THEME
local C = {
    -- Riyon V1 obsidian palette (preserved)
    glassBg      = Color3.fromRGB(8, 8, 8),
    glassTint    = Color3.fromRGB(6, 6, 8),
    glassTile    = Color3.fromRGB(14, 14, 14),
    glassInput   = Color3.fromRGB(24, 24, 24),
    surface      = Color3.fromRGB(20, 20, 20),
    surfaceHover = Color3.fromRGB(28, 28, 28),
    accent       = Color3.fromRGB(248, 248, 255),
    accentDim    = Color3.fromRGB(180, 180, 185),
    accentSoft   = Color3.fromRGB(90, 90, 100),
    danger       = Color3.fromRGB(230, 70, 70),
    warn         = Color3.fromRGB(240, 180, 60),
    good         = Color3.fromRGB(80, 220, 140),
    text         = Color3.fromRGB(220, 220, 228),
    text2        = Color3.fromRGB(150, 150, 165),
    text3        = Color3.fromRGB(100, 100, 115),
    stroke       = Color3.fromRGB(35, 35, 45),
}
C.panel=C.glassBg; C.panel2=C.glassBg; C.panel3=C.glassTile; C.input=C.glassInput
C.stroke2=C.accent; C.neon=C.accent; C.gd=C.good; C.bd=C.danger; C.wn=C.warn
C.tx=C.text; C.tx2=C.text2; C.tx3=C.text3; C.accentD=C.accentDim; C.accentS=C.accentSoft

local G = {
    -- premium dark glass
    panelTransparency=0.03, tileTransparency=0.1, inputTransparency=0.06,
    accentTransparency=0.05, borderTransparency=0.35, rowTransparency=0.5,
    radiusPanel=18, radiusTile=12, radiusInput=9,
}

local SID = "rbxassetid://6895079853"
local IS_MOBILE = UIS.TouchEnabled and not UIS.KeyboardEnabled
if _G.__4ktAntiVoid == nil then _G.__4ktAntiVoid = false end
pcall(function() if _G.__4ktAntiVoid == true then WS.FallenPartsDestroyHeight = -math.huge end end)

local retintPanel = nil
local applyMobileFit = nil

local function safeFont(name, fallback)
    fallback = fallback or Enum.Font.GothamMedium
    local ok, f = pcall(function() return Enum.Font[name] end)
    if ok and f then return f end
    return fallback
end

-- FontFace for live text (Enum.Font alone often won't override reanim labels)
local function fontFaceFrom(fontEnum, nameHints)
    if type(nameHints) == "table" then
        for _, n in ipairs(nameHints) do
            local ok, ff = pcall(function()
                return Font.fromName(n, Enum.FontWeight.Bold)
            end)
            if ok and ff then return ff end
            local ok2, ff2 = pcall(function()
                return Font.fromName(n, Enum.FontWeight.Regular)
            end)
            if ok2 and ff2 then return ff2 end
        end
    end
    local ok3, ff3 = pcall(function() return Font.fromEnum(fontEnum or Enum.Font.GothamMedium) end)
    if ok3 and ff3 then return ff3 end
    return Font.fromEnum(Enum.Font.GothamMedium)
end

local function applyTextFont(inst, fontEnum, face)
    if not inst then return end
    pcall(function() inst.Font = fontEnum end)
    if face then
        pcall(function() inst.FontFace = face end)
    else
        pcall(function() inst.FontFace = Font.fromEnum(fontEnum) end)
    end
end

-- SHADERS
local SHADERS = {
    -- full surface + accent themes (bg matches buttons)
    Neon     = { accent=Color3.fromRGB(248,248,255), accentD=Color3.fromRGB(180,180,190), accentS=Color3.fromRGB(100,100,110),
                 glassBg=Color3.fromRGB(18, 18, 22), glassTile=Color3.fromRGB(30, 30, 34), glassInput=Color3.fromRGB(40, 40, 44),
                 glassTint=Color3.fromRGB(12, 12, 16), stroke=Color3.fromRGB(55,55,65), text=Color3.fromRGB(235,235,240),
                 text2=Color3.fromRGB(160,165,180), text3=Color3.fromRGB(110,115,130), wash=Color3.fromRGB(200,200,220), font=safeFont("GothamBold"), symbol="✦" },
    Default  = { accent=Color3.fromRGB(200,210,255), accentD=Color3.fromRGB(140,150,190), accentS=Color3.fromRGB(80,85,120),
                 glassBg=Color3.fromRGB(14, 16, 28), glassTile=Color3.fromRGB(26, 28, 40), glassInput=Color3.fromRGB(36, 38, 50),
                 glassTint=Color3.fromRGB(8, 10, 22), stroke=Color3.fromRGB(48,52,70), text=Color3.fromRGB(220,225,240),
                 text2=Color3.fromRGB(150,160,185), text3=Color3.fromRGB(100,110,135), wash=Color3.fromRGB(100,120,180), font=safeFont("BuilderSans"), symbol="◈" },
    Void     = { accent=Color3.fromRGB(190,160,255), accentD=Color3.fromRGB(130,100,190), accentS=Color3.fromRGB(70,55,110),
                 glassBg=Color3.fromRGB(22, 14, 32), glassTile=Color3.fromRGB(34, 26, 44), glassInput=Color3.fromRGB(44, 36, 54),
                 glassTint=Color3.fromRGB(16, 8, 26), stroke=Color3.fromRGB(60,48,80), text=Color3.fromRGB(230,220,245),
                 text2=Color3.fromRGB(160,145,190), text3=Color3.fromRGB(110,100,140), wash=Color3.fromRGB(120,80,180), font=safeFont("GothamBlack"), symbol="☽" },
    Crimson  = { accent=Color3.fromRGB(255,120,130), accentD=Color3.fromRGB(180,70,80), accentS=Color3.fromRGB(100,40,50),
                 glassBg=Color3.fromRGB(28, 10, 12), glassTile=Color3.fromRGB(40, 22, 24), glassInput=Color3.fromRGB(50, 32, 34),
                 glassTint=Color3.fromRGB(22, 4, 6), stroke=Color3.fromRGB(70,40,42), text=Color3.fromRGB(245,220,220),
                 text2=Color3.fromRGB(190,140,145), text3=Color3.fromRGB(140,100,105), wash=Color3.fromRGB(160,50,55), font=safeFont("Antique"), symbol="♥" },
    ["4kt"]  = { accent=Color3.fromRGB(220,120,190), accentD=Color3.fromRGB(160,70,130), accentS=Color3.fromRGB(90,40,75),
                 glassBg=Color3.fromRGB(26, 12, 24), glassTile=Color3.fromRGB(38, 24, 36), glassInput=Color3.fromRGB(48, 34, 46),
                 glassTint=Color3.fromRGB(20, 6, 18), stroke=Color3.fromRGB(70,42,62), text=Color3.fromRGB(245,225,240),
                 text2=Color3.fromRGB(185,145,175), text3=Color3.fromRGB(130,100,125), wash=Color3.fromRGB(140,50,110), font=safeFont("GothamBlack"), symbol="●" },
    Ocean    = { accent=Color3.fromRGB(100,200,255), accentD=Color3.fromRGB(60,140,200), accentS=Color3.fromRGB(40,90,130),
                 glassBg=Color3.fromRGB(8, 22, 32), glassTile=Color3.fromRGB(20, 34, 44), glassInput=Color3.fromRGB(30, 44, 54),
                 glassTint=Color3.fromRGB(2, 16, 26), stroke=Color3.fromRGB(40,60,80), text=Color3.fromRGB(220,235,245),
                 text2=Color3.fromRGB(140,175,195), text3=Color3.fromRGB(95,125,145), wash=Color3.fromRGB(40,120,180), font=safeFont("Highway"), symbol="≈" },
    Emerald  = { accent=Color3.fromRGB(90,230,170), accentD=Color3.fromRGB(50,170,120), accentS=Color3.fromRGB(30,100,70),
                 glassBg=Color3.fromRGB(8, 26, 18), glassTile=Color3.fromRGB(20, 38, 30), glassInput=Color3.fromRGB(30, 48, 40),
                 glassTint=Color3.fromRGB(2, 20, 12), stroke=Color3.fromRGB(40,70,55), text=Color3.fromRGB(220,245,230),
                 text2=Color3.fromRGB(140,190,165), text3=Color3.fromRGB(95,140,120), wash=Color3.fromRGB(40,140,100), font=safeFont("DenkOne"), symbol="♣" },
    Amber    = { accent=Color3.fromRGB(255,190,90), accentD=Color3.fromRGB(200,140,50), accentS=Color3.fromRGB(120,80,30),
                 glassBg=Color3.fromRGB(28, 20, 8), glassTile=Color3.fromRGB(40, 32, 20), glassInput=Color3.fromRGB(50, 42, 30),
                 glassTint=Color3.fromRGB(22, 14, 2), stroke=Color3.fromRGB(70,58,35), text=Color3.fromRGB(245,235,210),
                 text2=Color3.fromRGB(190,170,130), text3=Color3.fromRGB(140,125,95), wash=Color3.fromRGB(180,120,40), font=safeFont("Bodoni"), symbol="◆" },
    Rose     = { accent=Color3.fromRGB(255,140,170), accentD=Color3.fromRGB(200,90,120), accentS=Color3.fromRGB(120,50,70),
                 glassBg=Color3.fromRGB(28, 12, 18), glassTile=Color3.fromRGB(40, 24, 30), glassInput=Color3.fromRGB(50, 34, 40),
                 glassTint=Color3.fromRGB(22, 6, 12), stroke=Color3.fromRGB(75,45,55), text=Color3.fromRGB(245,225,230),
                 text2=Color3.fromRGB(195,150,165), text3=Color3.fromRGB(145,110,120), wash=Color3.fromRGB(180,70,100), font=safeFont("Fondamento"), symbol="❀" },
    Ice      = { accent=Color3.fromRGB(180,230,255), accentD=Color3.fromRGB(120,180,220), accentS=Color3.fromRGB(70,120,150),
                 glassBg=Color3.fromRGB(12, 22, 30), glassTile=Color3.fromRGB(24, 34, 42), glassInput=Color3.fromRGB(34, 44, 52),
                 glassTint=Color3.fromRGB(6, 16, 24), stroke=Color3.fromRGB(50,70,85), text=Color3.fromRGB(225,240,250),
                 text2=Color3.fromRGB(155,185,205), text3=Color3.fromRGB(110,140,160), wash=Color3.fromRGB(100,170,210), font=safeFont("JosefinSans"), symbol="❄" },
    Sunset   = { accent=Color3.fromRGB(255,140,90), accentD=Color3.fromRGB(210,90,50), accentS=Color3.fromRGB(130,55,30),
                 glassBg=Color3.fromRGB(30, 14, 8), glassTile=Color3.fromRGB(42, 26, 20), glassInput=Color3.fromRGB(52, 36, 30),
                 glassTint=Color3.fromRGB(24, 8, 2), stroke=Color3.fromRGB(75,48,38), text=Color3.fromRGB(245,228,215),
                 text2=Color3.fromRGB(195,155,130), text3=Color3.fromRGB(145,115,95), wash=Color3.fromRGB(200,90,50), font=safeFont("Fantasy"), symbol="☀" },
    Toxic    = { accent=Color3.fromRGB(170,255,80), accentD=Color3.fromRGB(110,190,40), accentS=Color3.fromRGB(60,110,25),
                 glassBg=Color3.fromRGB(12, 28, 10), glassTile=Color3.fromRGB(24, 40, 22), glassInput=Color3.fromRGB(34, 50, 32),
                 glassTint=Color3.fromRGB(6, 22, 4), stroke=Color3.fromRGB(50,75,40), text=Color3.fromRGB(230,250,215),
                 text2=Color3.fromRGB(160,200,130), text3=Color3.fromRGB(115,150,95), wash=Color3.fromRGB(100,180,40), font=safeFont("Code"), symbol="☢" },
    Midnight = { accent=Color3.fromRGB(120,140,255), accentD=Color3.fromRGB(70,90,190), accentS=Color3.fromRGB(40,50,120),
                 glassBg=Color3.fromRGB(10, 12, 30), glassTile=Color3.fromRGB(22, 24, 42), glassInput=Color3.fromRGB(32, 34, 52),
                 glassTint=Color3.fromRGB(4, 6, 24), stroke=Color3.fromRGB(40,45,80), text=Color3.fromRGB(220,225,250),
                 text2=Color3.fromRGB(140,150,200), text3=Color3.fromRGB(95,105,150), wash=Color3.fromRGB(60,70,160), font=safeFont("SciFi"), symbol="★" },
    Gold     = { accent=Color3.fromRGB(255,215,120), accentD=Color3.fromRGB(200,160,70), accentS=Color3.fromRGB(120,95,40),
                 glassBg=Color3.fromRGB(28, 24, 10), glassTile=Color3.fromRGB(40, 36, 22), glassInput=Color3.fromRGB(50, 46, 32),
                 glassTint=Color3.fromRGB(22, 18, 4), stroke=Color3.fromRGB(70,62,40), text=Color3.fromRGB(245,240,215),
                 text2=Color3.fromRGB(190,180,140), text3=Color3.fromRGB(140,130,100), wash=Color3.fromRGB(180,150,60), font=safeFont("Highway"), symbol="♛" },
    Sakura   = { accent=Color3.fromRGB(255,170,200), accentD=Color3.fromRGB(210,110,150), accentS=Color3.fromRGB(130,70,95),
                 glassBg=Color3.fromRGB(28, 14, 22), glassTile=Color3.fromRGB(40, 26, 34), glassInput=Color3.fromRGB(50, 36, 44),
                 glassTint=Color3.fromRGB(22, 8, 16), stroke=Color3.fromRGB(75,50,62), text=Color3.fromRGB(250,230,240),
                 text2=Color3.fromRGB(200,155,175), text3=Color3.fromRGB(150,115,135), wash=Color3.fromRGB(200,100,140), font=safeFont("IndieFlower"), symbol="✿" },
    Matrix   = { accent=Color3.fromRGB(80,255,120), accentD=Color3.fromRGB(40,180,80), accentS=Color3.fromRGB(25,100,50),
                 glassBg=Color3.fromRGB(4, 18, 8), glassTile=Color3.fromRGB(16, 30, 20), glassInput=Color3.fromRGB(26, 40, 30),
                 glassTint=Color3.fromRGB(0, 12, 2), stroke=Color3.fromRGB(30,60,40), text=Color3.fromRGB(200,255,210),
                 text2=Color3.fromRGB(120,190,140), text3=Color3.fromRGB(80,140,100), wash=Color3.fromRGB(30,160,70), font=safeFont("RobotoMono"), symbol="⌘" },
    -- anime / style packs
    Cyberpunk= { accent=Color3.fromRGB(0,255,220), accentD=Color3.fromRGB(255,40,180), accentS=Color3.fromRGB(80,20,120),
                 glassBg=Color3.fromRGB(8,4,18), glassTile=Color3.fromRGB(18,8,32), glassInput=Color3.fromRGB(28,12,48),
                 glassTint=Color3.fromRGB(4,2,12), stroke=Color3.fromRGB(80,30,110), text=Color3.fromRGB(220,255,250),
                 text2=Color3.fromRGB(160,200,220), text3=Color3.fromRGB(110,140,170), wash=Color3.fromRGB(255,40,180), font=safeFont("SciFi"), symbol="⬡" },
    DBZ      = { accent=Color3.fromRGB(255,160,40), accentD=Color3.fromRGB(255,90,20), accentS=Color3.fromRGB(180,50,10),
                 glassBg=Color3.fromRGB(18,10,4), glassTile=Color3.fromRGB(32,18,8), glassInput=Color3.fromRGB(48,26,12),
                 glassTint=Color3.fromRGB(12,6,2), stroke=Color3.fromRGB(90,50,20), text=Color3.fromRGB(255,240,210),
                 text2=Color3.fromRGB(220,170,100), text3=Color3.fromRGB(160,120,70), wash=Color3.fromRGB(255,120,30), font=safeFont("GothamBlack"), symbol="★" },
    Bleach   = { accent=Color3.fromRGB(220,40,40), accentD=Color3.fromRGB(160,20,20), accentS=Color3.fromRGB(90,10,10),
                 glassBg=Color3.fromRGB(6,6,8), glassTile=Color3.fromRGB(16,14,16), glassInput=Color3.fromRGB(28,22,24),
                 glassTint=Color3.fromRGB(2,2,4), stroke=Color3.fromRGB(70,30,30), text=Color3.fromRGB(240,235,235),
                 text2=Color3.fromRGB(180,150,150), text3=Color3.fromRGB(120,100,100), wash=Color3.fromRGB(180,20,20), font=safeFont("Antique"), symbol="斬" },
    Naruto   = { accent=Color3.fromRGB(255,120,30), accentD=Color3.fromRGB(40,120,220), accentS=Color3.fromRGB(20,70,140),
                 glassBg=Color3.fromRGB(14,10,6), glassTile=Color3.fromRGB(28,18,10), glassInput=Color3.fromRGB(40,26,14),
                 glassTint=Color3.fromRGB(8,6,3), stroke=Color3.fromRGB(80,50,25), text=Color3.fromRGB(255,245,220),
                 text2=Color3.fromRGB(210,160,90), text3=Color3.fromRGB(150,110,60), wash=Color3.fromRGB(50,110,200), font=safeFont("Cartoon"), symbol="忍" },
    Aether   = { accent=Color3.fromRGB(180,220,255), accentD=Color3.fromRGB(140,170,255), accentS=Color3.fromRGB(80,100,180),
                 glassBg=Color3.fromRGB(10,12,22), glassTile=Color3.fromRGB(18,22,40), glassInput=Color3.fromRGB(28,34,58),
                 glassTint=Color3.fromRGB(6,8,16), stroke=Color3.fromRGB(50,60,100), text=Color3.fromRGB(230,240,255),
                 text2=Color3.fromRGB(160,180,220), text3=Color3.fromRGB(110,130,170), wash=Color3.fromRGB(120,160,255), font=safeFont("Fondamento"), symbol="✧" },
    Doom     = { accent=Color3.fromRGB(255, 70, 20), accentD=Color3.fromRGB(180, 30, 10), accentS=Color3.fromRGB(90, 15, 5),
                 glassBg=Color3.fromRGB(12, 6, 4), glassTile=Color3.fromRGB(28, 12, 8), glassInput=Color3.fromRGB(42, 18, 12),
                 glassTint=Color3.fromRGB(6, 2, 1), stroke=Color3.fromRGB(90, 35, 20), text=Color3.fromRGB(255, 230, 210),
                 text2=Color3.fromRGB(210, 120, 70), text3=Color3.fromRGB(140, 80, 50), wash=Color3.fromRGB(255, 40, 0), font=safeFont("GothamBlack"), symbol="☠" },
}
local THEME_ORDER = {
    "Neon","Default","Void","Crimson","4kt","Ocean","Emerald","Amber",
    "Rose","Ice","Sunset","Toxic","Midnight","Gold","Sakura","Matrix",
    "Cyberpunk","DBZ","Bleach","Naruto","Aether","Doom",
}
-- preferred Font.fromName candidates (Roblox has no licensed anime typefaces;
-- these are the closest bold/stylized faces available at runtime)
local THEME_FACE_HINTS = {
    Cyberpunk = {"Orbitron", "Rajdhani", "RobotoMono", "Oswald"},
    DBZ       = {"Bangers", "LuckiestGuy", "PermanentMarker", "Oswald"},
    Bleach    = {"Cinzel", "CinzelDecorative", "PlayfairDisplay", "Antique"},
    Naruto    = {"PermanentMarker", "Bangers", "ComicNeueAngular", "Cartoon"},
    Matrix    = {"RobotoMono", "SourceCodePro", "Code"},
    Toxic     = {"RobotoMono", "SourceCodePro"},
    Midnight  = {"Orbitron", "Rajdhani", "SciFi"},
    Gold      = {"Cinzel", "PlayfairDisplay"},
    Sakura    = {"GreatVibes", "DancingScript", "Fondamento"},
    Aether    = {"Cinzel", "Philosopher", "Fondamento"},
    Doom      = {"Oswald", "Bangers", "PermanentMarker", "GothamBlack"},
}
local currentThemeName = "Neon"
local currentFontFace = nil
local themedElements = {}
local function registerThemed(i,k) table.insert(themedElements,{inst=i,key=k}) end
local function applyShader(name)
    local s=SHADERS[name]; if not s then return end
    currentThemeName = name
    for k,v in pairs(s) do
        if type(v) == "userdata" or typeof(v) == "Color3" then
            C[k] = v
        end
    end
    C.accentD = s.accentD or C.accentDim
    C.accentS = s.accentS or C.accentSoft
    C.accentDim = C.accentD
    C.accentSoft = C.accentS
    C.stroke2 = C.accent
    C.neon = C.accent
    C.panel = C.glassBg
    C.panel2 = C.glassBg
    C.panel3 = C.glassTile
    C.input = C.glassInput
    C.tx = C.text; C.tx2 = C.text2; C.tx3 = C.text3
    if s.font then C.font = s.font end
    currentFontFace = fontFaceFrom(C.font or Enum.Font.GothamMedium, THEME_FACE_HINTS[name])
    C.fontFace = currentFontFace
    if type(_G.__4ktHeadtagTheme) == "function" then pcall(_G.__4ktHeadtagTheme) end
    for _,e in ipairs(themedElements) do
        local inst=e.inst
        if inst and inst.Parent then
            local col=C[e.key]
            if col then
                if inst:IsA("UIStroke") then inst.Color=col
                elseif inst:IsA("TextLabel") or inst:IsA("TextButton") then
                    -- don't override selected dark-ink buttons
                    if not (inst:IsA("TextButton") and inst.TextColor3.R < 0.2) then
                        inst.TextColor3=col
                    end
                else inst.BackgroundColor3=col; if inst.SetAttribute then inst:SetAttribute("baseColor",col) end end
            end
        end
    end
    if retintPanel then pcall(retintPanel) end
    if type(_G.__4ktRetintReanim) == "function" then pcall(_G.__4ktRetintReanim) end
end

-- UI POLLER
local UIPollers={}
local function registerUIPoller(fn) table.insert(UIPollers,fn) end
task.spawn(function() while task.wait(1) do for i=1,#UIPollers do pcall(UIPollers[i]) end end end)

-- HELPERS + SMOOTH ANIMATION LAYER
local ANIM = {
    fast   = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    snappy = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    soft   = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    open   = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    close  = TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
    press  = TweenInfo.new(0.1,  Enum.EasingStyle.Quad,  Enum.EasingDirection.Out),
    page   = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    spring = TweenInfo.new(0.48, Enum.EasingStyle.Back,  Enum.EasingDirection.Out),
    page   = TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    pulse  = TweenInfo.new(1.15, Enum.EasingStyle.Sine,  Enum.EasingDirection.InOut, -1, true),
}

local function animTween(inst, info, props)
    if not inst or not inst.Parent then return nil end
    local tw = TW:Create(inst, info or ANIM.snappy, props)
    tw:Play()
    return tw
end

local function ensureUIScale(inst)
    local s = inst:FindFirstChildOfClass("UIScale")
    if not s then
        s = Instance.new("UIScale")
        s.Scale = 1
        s.Parent = inst
    end
    return s
end

local function animPress(inst)
    if not inst then return end
    local s = ensureUIScale(inst)
    animTween(s, ANIM.press, { Scale = 0.92 })
    task.delay(0.08, function()
        if s and s.Parent then animTween(s, ANIM.spring, { Scale = 1 }) end
    end)
end

local function animPopIn(inst, delaySec)
    if not inst then return end
    local s = ensureUIScale(inst)
    s.Scale = 0.8
    local baseT = nil
    pcall(function()
        if inst:IsA("GuiObject") then
            baseT = inst.BackgroundTransparency
            inst.BackgroundTransparency = math.min(1, (baseT or 0.2) + 0.35)
        end
    end)
    task.delay(delaySec or 0, function()
        if not inst or not inst.Parent then return end
        animTween(s, ANIM.spring, { Scale = 1 })
        if baseT ~= nil then
            animTween(inst, ANIM.soft, { BackgroundTransparency = baseT })
        end
    end)
end

local function corner(p,r) local u=Instance.new("UICorner"); u.CornerRadius=UDim.new(0,r or G.radiusInput); u.Parent=p; return u end
local function stroke(p,c,t,tr)
    local s=Instance.new("UIStroke"); s.Color=c or C.stroke; s.Thickness=t or 1
    s.Transparency=tr or G.borderTransparency; s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; s.Parent=p; return s
end
local function pad(p,l,t,r,b)
    local u=Instance.new("UIPadding"); u.PaddingLeft=UDim.new(0,l or 0); u.PaddingTop=UDim.new(0,t or 0)
    u.PaddingRight=UDim.new(0,r or 0); u.PaddingBottom=UDim.new(0,b or 0); u.Parent=p; return u
end
local function L(p,t,sz,col)
    local x = Instance.new("TextLabel")
    x.BackgroundTransparency = 1
    x.Text = t or ""
    x.TextColor3 = col or C.text
    x.Font = Enum.Font.GothamMedium
    x.TextSize = sz or 12
    x.TextXAlignment = Enum.TextXAlignment.Left
    x.TextYAlignment = Enum.TextYAlignment.Center
    x.TextTruncate = Enum.TextTruncate.AtEnd
    x.Parent = p
    return x
end
local function glassTile(p,trans)
    local f = Instance.new("Frame")
    f.BackgroundColor3 = C.glassTile
    f.BackgroundTransparency = trans or G.tileTransparency
    f.BorderSizePixel = 0
    f.ClipsDescendants = true
    -- micro fade-in when created
    task.defer(function()
        if f and f.Parent then
            local target = trans or G.tileTransparency
            f.BackgroundTransparency = math.min(1, target + 0.25)
            animTween(f, ANIM.soft, { BackgroundTransparency = target })
        end
    end)
    f.Parent = p
    corner(f, G.radiusTile)
    stroke(f, C.stroke, 1.3, 0.28)
    -- luminous top sheen
    local sheen = Instance.new("Frame")
    sheen.Name = "4ktSheen"
    sheen.Size = UDim2.new(1, 0, 0.5, 0)
    sheen.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    sheen.BackgroundTransparency = 0.92
    sheen.BorderSizePixel = 0
    sheen.ZIndex = 1
    sheen.Parent = f
    corner(sheen, G.radiusTile)
    local sg = Instance.new("UIGradient")
    sg.Rotation = 95
    sg.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(1, C.accent),
    }
    sg.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 0.25),
        NumberSequenceKeypoint.new(0.55, 0.75),
        NumberSequenceKeypoint.new(1, 1),
    }
    sg.Parent = sheen
    -- hairline highlight
    local edge = Instance.new("Frame")
    edge.Name = "4ktEdge"
    edge.Size = UDim2.new(1, -4, 0, 1)
    edge.Position = UDim2.fromOffset(2, 1)
    edge.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    edge.BackgroundTransparency = 0.88
    edge.BorderSizePixel = 0
    edge.ZIndex = 2
    edge.Parent = f
    return f
end
local function BTN(p,t,accent)
    local b = Instance.new("TextButton")
    b.Name = "4ktBtn"
    b.AutoButtonColor = false
    b.BackgroundColor3 = accent and C.accent or C.glassInput
    b.BackgroundTransparency = accent and G.accentTransparency or G.inputTransparency
    b.BorderSizePixel = 0
    b.Text = t or ""
    b.TextColor3 = accent and Color3.fromRGB(8,8,12) or C.text
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 12
    b.Parent = p
    corner(b, G.radiusInput)
    stroke(b, accent and C.accent or C.stroke, 1.1, accent and 0.25 or 0.42)
    return b
end
local function B(p,ph)
    local b=Instance.new("TextBox"); b.BackgroundColor3=C.glassInput; b.BackgroundTransparency=G.inputTransparency
    b.PlaceholderText=ph; b.Text=""; b.TextColor3=C.text; b.PlaceholderColor3=C.text3
    b.Font=Enum.Font.GothamMedium; b.TextSize=11; b.BorderSizePixel=0; b.ClearTextOnFocus=false
    b.TextXAlignment=Enum.TextXAlignment.Left; b.Parent=p
    corner(b,G.radiusInput); stroke(b,C.stroke,1,G.rowTransparency); pad(b,10,0,10,0); return b
end
local function hov(b)
    if not b then return end
    local sc = ensureUIScale(b)
    b.MouseEnter:Connect(function()
        if b:GetAttribute("4ktToggleOn") then return end
        animTween(sc, ANIM.fast, { Scale = 1.04 })
        if b.BackgroundColor3 == C.accent then return end
        animTween(b, ANIM.fast, { BackgroundTransparency = math.max(0, (b.BackgroundTransparency or 0.2) - 0.1) })
        local st = b:FindFirstChildOfClass("UIStroke")
        if st then animTween(st, ANIM.fast, { Transparency = 0.18 }) end
    end)
    b.MouseLeave:Connect(function()
        animTween(sc, ANIM.snappy, { Scale = 1 })
        if b:GetAttribute("4ktToggleOn") or b.BackgroundColor3 == C.accent then return end
        animTween(b, ANIM.snappy, { BackgroundTransparency = G.inputTransparency })
        local st = b:FindFirstChildOfClass("UIStroke")
        if st then animTween(st, ANIM.snappy, { Transparency = 0.45 }) end
    end)
end
local function setToggle(b,on)
    if not b then return end
    pcall(function() b:SetAttribute("4ktToggleOn", on == true) end)
    local sc = ensureUIScale(b)
    if on then
        animTween(sc, ANIM.snappy, { Scale = 1.06 })
        task.delay(0.12, function()
            if sc and sc.Parent then animTween(sc, ANIM.spring, { Scale = 1 }) end
        end)
        animTween(b, ANIM.snappy, {
            BackgroundColor3 = C.accent,
            BackgroundTransparency = 0.06,
            TextColor3 = Color3.fromRGB(8, 8, 12),
        })
        local st = b:FindFirstChildOfClass("UIStroke")
        if st then animTween(st, ANIM.snappy, { Color = C.accent, Transparency = 0.15 }) end
    else
        animTween(sc, ANIM.snappy, { Scale = 1 })
        animTween(b, ANIM.snappy, {
            BackgroundColor3 = C.glassInput,
            BackgroundTransparency = G.inputTransparency,
            TextColor3 = C.text2,
        })
        local st = b:FindFirstChildOfClass("UIStroke")
        if st then animTween(st, ANIM.snappy, { Color = C.stroke, Transparency = 0.45 }) end
    end
    pcall(function()
        local font = C.font or Enum.Font.GothamMedium
        b.Font = font
        if C.fontFace then b.FontFace = C.fontFace end
    end)
end
local function onClick(b,fn)
    local last=0
    local function fire()
        local now=tick()
        if now-last < 0.12 then return end
        last = now
        animPress(b)
        if fn then pcall(fn) end
    end
    -- Activated is reliable on mobile (single tap); MouseButton1Click alone often needs 2 taps
    if b:IsA("GuiButton") then
        b.Active = true
        b.Activated:Connect(fire)
    else
        b.MouseButton1Click:Connect(fire)
    end
end

-- SOUND
local function mkSnd(v,p) local s=Instance.new("Sound"); s.SoundId=SID; s.Volume=v; s.PlaybackSpeed=p; s.Parent=SS; return s end
local SND = {
    hover=mkSnd(.06,1.4), click=mkSnd(.12,1.8), on=mkSnd(.16,2.2), off=mkSnd(.14,.9),
    success=mkSnd(.2,2.6), error=mkSnd(.16,.6), tab=mkSnd(.1,1.6), open=mkSnd(.14,1.3),
    close=mkSnd(.14,.8), load=mkSnd(.08,1.1),
}
local function play(s) if s and not s.IsPlaying then s:Play() end end

-- PLAYER LOOKUP
local function getPlayer(query, speaker)
    query=tostring(query or ""); if query=="" then return {} end
    local out={}
    for _,p in ipairs(P:GetPlayers()) do if string.lower(p.Name)==string.lower(query) then table.insert(out,p.Name) end end
    if #out==0 then for _,p in ipairs(P:GetPlayers()) do if string.lower(p.Name):sub(1,#query)==string.lower(query) then table.insert(out,p.Name) end end end
    if #out==0 then for _,p in ipairs(P:GetPlayers()) do if string.lower(p.Name):find(string.lower(query),1,true) then table.insert(out,p.Name) end end end
    if #out==0 then for _,p in ipairs(P:GetPlayers()) do if string.lower(p.DisplayName)==string.lower(query) then table.insert(out,p.Name) end end end
    if #out==0 and query:lower()=="me" and speaker then table.insert(out, speaker.Name) end
    if #out==0 and query:lower()=="all" then for _,p in ipairs(P:GetPlayers()) do if p~=speaker then table.insert(out,p.Name) end end end
    return out
end
local function r15(player)
    local c=player and player.Character; if not c then return false end
    local h=c:FindFirstChildOfClass("Humanoid")
    return h and h.RigType==Enum.HumanoidRigType.R15 or false
end

-- ANIMATE-KILL
local AnimateWasDisabled = false

local function stopDefaultTracks(c)
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local animator = hum:FindFirstChildOfClass("Animator")
    if animator then
        local ok, tracks = pcall(function() return animator:GetPlayingAnimationTracks() end)
        if ok and tracks then
            for _, t in ipairs(tracks) do
                pcall(function() t:Stop(0) end)
                pcall(function() t:Destroy() end)
            end
        end
    end
    local ok2, tracks2 = pcall(function() return hum:GetPlayingAnimationTracks() end)
    if ok2 and tracks2 then
        for _, t in ipairs(tracks2) do
            pcall(function() t:Stop(0) end)
            pcall(function() t:Destroy() end)
        end
    end
end

local function killAnimate(c)
    if not c then return end
    local animate = c:FindFirstChild("Animate")
    if animate and not animate.Disabled then
        animate.Disabled = true
        AnimateWasDisabled = true
    end
    stopDefaultTracks(c)
end

local function restoreAnimate(c)
    if not AnimateWasDisabled then return end
    if c then
        local animate = c:FindFirstChild("Animate")
        if animate then animate.Disabled = false end
    end
    AnimateWasDisabled = false
end

-- ANIMATION LOADER
local ANIM_VERIFY_TIME = 0.15
local ANIM_MAX_ATTEMPTS = 2

local function forcePhysicsState(hum)
    if not hum then return end
    pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Physics, true) end)
    pcall(function() hum:ChangeState(Enum.HumanoidStateType.Physics) end)
end

local function tryPlayOnce(Animator, animId, hum, skipPhysics, priority)
    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://" .. tostring(animId)

    local okLoad, track = pcall(function() return Animator:LoadAnimation(anim) end)
    if not okLoad or not track then
        anim:Destroy()
        return nil, nil, false
    end

    local pri = priority or Enum.AnimationPriority.Action4
    pcall(function() track.Priority = pri end)
    pcall(function() track.Looped = true end)
    pcall(function() track:AdjustSpeed(1) end)
    if not skipPhysics then forcePhysicsState(hum) end

    local okPlay = pcall(function() track:Play(0.1) end)
    if not okPlay then
        pcall(function() track:Stop(0) end)
        pcall(function() track:Destroy() end)
        return nil, nil, false
    end

    local started = tick()
    while tick() - started < ANIM_VERIFY_TIME do
        local isPlaying = false
        pcall(function() isPlaying = track.IsPlaying end)
        if isPlaying then return track, anim, true end
        task.wait(0.02)
    end

    if hum then
        local ok2, track2 = pcall(function() return hum:LoadAnimation(anim) end)
        if ok2 and track2 then
            pcall(function() track2.Priority = pri end)
            pcall(function() track2.Looped = true end)
            pcall(function() track2:Play(0.1) end)
            local s2 = tick()
            while tick() - s2 < 0.15 do
                local ip = false
                pcall(function() ip = track2.IsPlaying end)
                if ip then
                    pcall(function() track:Stop(0) end)
                    pcall(function() track:Destroy() end)
                    return track2, anim, true
                end
                task.wait(0.02)
            end
            pcall(function() track2:Stop(0) end)
            pcall(function() track2:Destroy() end)
        end
    end

    pcall(function() track:Stop(0) end)
    pcall(function() track:Destroy() end)
    return nil, nil, false
end

local function loadPlayableAnim(Animator, animId, fallbacks, hum, skipPhysics, priority)
    if not Animator or not animId then return nil, nil end
    local cands = { animId }
    for _, f in ipairs(fallbacks or {}) do table.insert(cands, f) end
    for _, id in ipairs(cands) do
        for attempt = 1, ANIM_MAX_ATTEMPTS do
            local track, anim, ok = tryPlayOnce(Animator, id, hum, skipPhysics, priority)
            if ok then return track, anim end
            if anim then pcall(function() anim:Destroy() end) end
            if attempt < ANIM_MAX_ATTEMPTS then task.wait(0.04) end
        end
    end
    return nil, nil
end

-- WELD DRIVER — OMNIPRESENT ANYWHERE-WELD (Void-Proof · Invis/Reanim · Stream-Piercer)
local CurrentWeld = nil
local OriginalFPDH = WS.FallenPartsDestroyHeight
if OriginalFPDH ~= OriginalFPDH then OriginalFPDH = -500 end
local sethiddenproperty = sethiddenproperty or set_hidden_property or set_hidden_prop
local WeldInstanceHandleNew = nil
pcall(function()
    if InstanceHandle and type(InstanceHandle.new) == "function" then
        WeldInstanceHandleNew = InstanceHandle.new
    end
end)

local WeldIntent = { active=false, presetKey=nil, target=nil }
local StopGeneration = 0
_G.__4ktAutoReweld = nil

-- live Y offsets (Settings sliders write here; weld loop reads every frame)
local WeldOffsetY = {
    facebang=0, backshots=0, headsit=0, kiss=0, backpack=0,
    headpat=0, propose=0, lawl=0, hug=0, chootlelo=0,
}

-- Server-wide position cache so unstreamed / far / secret-room / void targets are always tracked
local WeldLocationCache = {}
local WeldSweepCache = { pts = {}, builtAt = 0 }

local function isValidAnyCF(cf)
    if not cf then return false end
    local p = cf.Position
    if p.X ~= p.X or p.Y ~= p.Y or p.Z ~= p.Z then return false end
    if p.Magnitude > 1e7 then return false end
    return true
end

local function isLocalOwnedWeldModel(m)
    if not m then return true end
    if LP and m == LP.Character then return true end
    local n = m.Name
    if n == "CocaReanimation" or n == "AngoorReanimation" or n == "CocoVanishGhost" or n == "ReanimationClone" then
        return true
    end
    if _G._AngoorZenApi then
        if type(_G._AngoorZenApi.get_real_character) == "function" then
            local ok, rc = pcall(_G._AngoorZenApi.get_real_character)
            if ok and rc == m then return true end
        end
        if type(_G._AngoorZenApi.get_clone) == "function" then
            local ok, cc = pcall(_G._AngoorZenApi.get_clone)
            if ok and cc == m then return true end
        end
    end
    return false
end

local function findTargetReanimRig(plr)
    if not plr or plr == LP then return nil end
    local tName = plr.Name
    local tDisp = plr.DisplayName or tName
    local names = {
        tName .. "_Reanim", tName .. "Reanim", tName .. "_Fake",
        tName .. "Clone", tName .. "Rig", tName .. "_Clone",
        tName .. " Dummy", tName .. "_Ghost",
        tDisp .. "_Fake", tDisp .. "_Clone",
    }
    for _, cn in ipairs(names) do
        local m = WS:FindFirstChild(cn) or (WS.CurrentCamera and WS.CurrentCamera:FindFirstChild(cn))
        if m and m:IsA("Model") and not isLocalOwnedWeldModel(m) then
            local ref = m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso") or m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            if ref and ref:IsA("BasePart") and isValidAnyCF(ref.CFrame) then
                return m
            end
        end
    end
    local direct = WS:FindFirstChild(tName)
    if direct and direct:IsA("Model") and not isLocalOwnedWeldModel(direct) and direct ~= plr.Character then
        local ref = direct:FindFirstChild("UpperTorso") or direct:FindFirstChild("Torso") or direct:FindFirstChild("Head") or direct:FindFirstChild("HumanoidRootPart") or direct.PrimaryPart
        if ref and ref:IsA("BasePart") and isValidAnyCF(ref.CFrame) then
            return direct
        end
    end
    for _, fName in ipairs({ "Characters", "Players", "Entities", "Live", "Units", "Ingame", "Chars" }) do
        local f = WS:FindFirstChild(fName)
        local found = f and f:FindFirstChild(tName)
        if found and found:IsA("Model") and not isLocalOwnedWeldModel(found) and found ~= plr.Character then
            local ref = found:FindFirstChild("UpperTorso") or found:FindFirstChild("Torso") or found:FindFirstChild("Head") or found:FindFirstChild("HumanoidRootPart") or found.PrimaryPart
            if ref and ref:IsA("BasePart") and isValidAnyCF(ref.CFrame) then
                return found
            end
        end
    end
    return nil
end

local function pickTargetRef(tchar, mode)
    if not tchar then return nil end
    local hrp   = tchar:FindFirstChild("HumanoidRootPart")
    local upper = tchar:FindFirstChild("UpperTorso") or tchar:FindFirstChild("Torso")
    local lower = tchar:FindFirstChild("LowerTorso")
    local head  = tchar:FindFirstChild("Head") or tchar:FindFirstChild("head", true)

    -- weld targets always use the HRP when it is valid
    if mode == "root" and hrp and hrp:IsA("BasePart") and isValidAnyCF(hrp.CFrame) then
        return hrp
    end

    -- Detect invis / reanim / HRP-desync tricks (HRP dumped far from visible torso/head)
    if hrp and hrp:IsA("BasePart") and isValidAnyCF(hrp.CFrame) then
        if upper and upper:IsA("BasePart") and isValidAnyCF(upper.CFrame) then
            if (hrp.Position - upper.Position).Magnitude > 25 then
                return upper
            end
        elseif head and head:IsA("BasePart") and isValidAnyCF(head.CFrame) then
            if (hrp.Position - head.Position).Magnitude > 25 then
                return head
            end
        end
        return hrp
    end

    -- Fallback chain: works even when HRP is destroyed, invisible, seated, or reanimated
    local order = (mode == "head")
        and { head, upper, lower, tchar.PrimaryPart }
        or  { upper, lower, head, tchar.PrimaryPart }
    for _, p in ipairs(order) do
        if p and p:IsA("BasePart") and p.Parent and isValidAnyCF(p.CFrame) then
            return p
        end
    end

    local hum = tchar:FindFirstChildOfClass("Humanoid")
    if hum and hum.SeatPart and hum.SeatPart:IsA("BasePart") and isValidAnyCF(hum.SeatPart.CFrame) then
        return hum.SeatPart
    end

    for _, d in ipairs(tchar:GetDescendants()) do
        if d:IsA("BasePart") and d.Parent and isValidAnyCF(d.CFrame) then
            return d
        end
    end
    return nil
end

local function findWeldTargetCharAndPart(plr, mode)
    if not plr or plr.Parent ~= P then return nil, nil end
    -- 1. Check live Character
    local ch = plr.Character
    if ch and ch.Parent then
        local part = pickTargetRef(ch, mode)
        if part and part.Parent then
            -- Also check if a separate reanim rig is active while original character is dead/still
            local hum = ch:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health <= 0 then
                local rig = findTargetReanimRig(plr)
                if rig then
                    local rPart = pickTargetRef(rig, mode)
                    if rPart and rPart.Parent then return rig, rPart end
                end
            end
            return ch, part
        end
    end
    -- 2. Check reanim / clone / fake rig anywhere in workspace
    local rig = findTargetReanimRig(plr)
    if rig and rig.Parent then
        local rPart = pickTargetRef(rig, mode)
        if rPart and rPart.Parent then
            return rig, rPart
        end
    end
    return ch, nil
end

local function getBestWeldTargetCF(plr, mode)
    if not plr or plr.Parent ~= P then return nil, nil end
    local ch, part = findWeldTargetCharAndPart(plr, mode)
    if part and part.Parent and isValidAnyCF(part.CFrame) then
        WeldLocationCache[plr.UserId] = { cf = part.CFrame, t = tick(), live = true }
        return part.CFrame, part
    end
    if ch and ch.Parent then
        local okP, pCF = pcall(function() return ch:GetPivot() end)
        if okP and isValidAnyCF(pCF) and pCF.Position.Magnitude > 0.5 then
            WeldLocationCache[plr.UserId] = { cf = pCF, t = tick(), live = false }
            return pCF, nil
        end
        local okW, wCF = pcall(function() return ch.WorldPivot end)
        if okW and isValidAnyCF(wCF) and wCF.Position.Magnitude > 0.5 then
            WeldLocationCache[plr.UserId] = { cf = wCF, t = tick(), live = false }
            return wCF, nil
        end
    end
    local cached = WeldLocationCache[plr.UserId]
    if cached and isValidAnyCF(cached.cf) then
        return cached.cf, nil
    end
    return nil, nil
end

local function getWeldSweepPoints()
    local now = tick()
    if #WeldSweepCache.pts > 0 and (now - WeldSweepCache.builtAt) < 8 then
        return WeldSweepCache.pts
    end
    WeldSweepCache.builtAt = now
    local pts = {}
    -- Include other streamed players as high-value anchors
    for _, op in ipairs(P:GetPlayers()) do
        if op ~= LP and op.Character then
            local pr = op.Character:FindFirstChild("HumanoidRootPart") or op.Character:FindFirstChildWhichIsA("BasePart")
            if pr and isValidAnyCF(pr.CFrame) then
                pts[#pts + 1] = pr.CFrame
            end
        end
    end
    pcall(function()
        for _, obj in ipairs(WS:GetDescendants()) do
            if obj:IsA("SpawnLocation") or obj:IsA("Seat") or obj:IsA("VehicleSeat") then
                if isValidAnyCF(obj.CFrame) then
                    pts[#pts + 1] = obj.CFrame
                end
            end
        end
    end)
    for _, child in ipairs(WS:GetChildren()) do
        if child:IsA("Model") and child ~= LP.Character and not P:GetPlayerFromCharacter(child) then
            local okP, pCF = pcall(function() return child:GetPivot() end)
            if okP and isValidAnyCF(pCF) and pCF.Position.Magnitude > 10 then
                pts[#pts + 1] = pCF
            end
        elseif child:IsA("BasePart") and child.Position.Magnitude > 40 and isValidAnyCF(child.CFrame) then
            pts[#pts + 1] = child.CFrame
        end
    end
    WeldSweepCache.pts = pts
    return pts
end

-- Background server-wide player position tracker (keeps WeldLocationCache hot)
do
    local lastCacheT = 0
    RS.Heartbeat:Connect(function()
        local now = os.clock()
        if now - lastCacheT < 0.2 then return end
        lastCacheT = now
        for _, p in ipairs(P:GetPlayers()) do
            if p ~= LP then
                pcall(getBestWeldTargetCF, p, "torso")
            end
        end
    end)
end

local function breakWeldSeatsAndJoints(char, hum)
    if not char then return end
    hum = hum or char:FindFirstChildOfClass("Humanoid")
    pcall(function()
        if hum then
            local sp = hum.SeatPart
            if sp and sp:IsA("BasePart") then
                for _, ch in ipairs(sp:GetChildren()) do
                    if ch:IsA("JointInstance") or ch:IsA("WeldConstraint") or ch.Name == "SeatWeld" then
                        pcall(function() ch:Destroy() end)
                    end
                end
            end
            if hum.Sit then hum.Sit = false end
        end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("SeatWeld") or d.Name == "SeatWeld" then
                pcall(function() d:Destroy() end)
            elseif d:IsA("BasePart") then
                local okJ, joints = pcall(function() return d:GetJoints() end)
                if okJ and joints then
                    for _, j in ipairs(joints) do
                        if j:IsA("JointInstance") or j:IsA("WeldConstraint") then
                            local p0, p1 = j.Part0, j.Part1
                            local m0 = p0 and p0:IsDescendantOf(char)
                            local m1 = p1 and p1:IsDescendantOf(char)
                            local other = m0 and p1 or p0
                            if ((m0 and p1 and not m1) or (m1 and p0 and not m0)) and not partInOtherCharacter(other) then
                                pcall(function() j:Destroy() end)
                            end
                        end
                    end
                end
            end
        end
    end)
end

local function syncLocalReanimForWeld(attachCF, excludePart)
    local tNow = os.clock()
    local wake = Vector3.new(0, 25.05, 0) + Vector3.new(math.sin(tNow * 30) * 0.02, 0, math.cos(tNow * 30) * 0.02)
    local zApi = _G._AngoorZenApi
    if zApi and type(zApi.is_reanimated) == "function" and type(zApi.get_real_character) == "function" then
        local okR, isR = pcall(zApi.is_reanimated)
        if okR and isR then
            local okC, rc = pcall(zApi.get_real_character)
            local rr = okC and rc and rc:FindFirstChild("HumanoidRootPart")
            if rr and rr ~= excludePart and rr.Parent then
                rr.Anchored = false
                rr.CanCollide = false
                rr.CFrame = attachCF
                rr.AssemblyLinearVelocity = wake
                rr.AssemblyAngularVelocity = Vector3.zero
            end
            if type(zApi.sync_now) == "function" then pcall(zApi.sync_now, true) end
        end
    end
end

local function intentStillValid(myGen)
    return WeldIntent.active and StopGeneration==myGen and WeldIntent.presetKey~=nil
end

local function getWeldTargetAlive()
    if not WeldIntent.active or not WeldIntent.target then return false end
    local tgtPlr = nil
    if typeof(WeldIntent.target)=="Instance" and WeldIntent.target:IsA("Player") then
        tgtPlr = WeldIntent.target
    elseif WeldIntent.target ~= nil then
        tgtPlr = P:FindFirstChild(tostring(WeldIntent.target))
    end
    if not tgtPlr or tgtPlr.Parent ~= P then return false end
    -- Return true whenever target is in server (even if unstreamed, invisible, or reanimated)
    return true
end

local function WeldTo(TargetPart, Offset, Speaker, AnimationId, Osc, AnimFallbacks, TargetPlayer, RefMode)
    local Character = Speaker.Character; if not Character then return nil end
    local Root = Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChildWhichIsA("BasePart")
    local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
    if not Root or not Humanoid then return nil end

    pcall(function() WS.FallenPartsDestroyHeight = -math.huge end)
    pcall(function() Humanoid.PlatformStand = true end)
    pcall(function() Humanoid.AutoRotate = false end)
    breakWeldSeatsAndJoints(Character, Humanoid)
    forcePhysicsState(Humanoid)
    killAnimate(Character)
    task.wait(0.04)

    local AnimTrack, AnimInstance = nil, nil
    local animAttempts = 0

    local function ensureAnim(force)
        if not AnimationId then return end
        if AnimTrack and not force then
            local ip = false; pcall(function() ip = AnimTrack.IsPlaying end)
            if ip then return end
        end
        animAttempts += 1
        if not force and animAttempts % 12 ~= 0 and AnimTrack then return end

        local Animator = Character:FindFirstChildWhichIsA("Animator", true)
        if not Animator and Humanoid then Animator = Instance.new("Animator"); Animator.Parent = Humanoid end
        if not Animator then return end

        if AnimInstance and AnimInstance.Parent ~= nil then
            local ok, track = pcall(function() return Animator:LoadAnimation(AnimInstance) end)
            if ok and track then
                pcall(function() track.Priority = Enum.AnimationPriority.Action4 end)
                pcall(function() track.Looped = true end)
                forcePhysicsState(Humanoid)
                pcall(function() track:Play(0.1) end)
                local started = tick()
                while tick() - started < ANIM_VERIFY_TIME do
                    local ip = false; pcall(function() ip = track.IsPlaying end)
                    if ip then AnimTrack = track; return end
                    task.wait(0.02)
                end
                pcall(function() track:Stop(0) end); pcall(function() track:Destroy() end)
            end
        end
        local track, anim = loadPlayableAnim(Animator, AnimationId, AnimFallbacks, Humanoid)
        if track then AnimTrack = track; AnimInstance = anim end
    end
    ensureAnim(true)

    local cachedParts = {}
    for _, v in ipairs(Character:GetDescendants()) do
        if v:IsA("BasePart") then
            cachedParts[#cachedParts + 1] = v
            v.CanCollide = false
            v.CanTouch = false
            v.CanQuery = false
            v.Massless = true
            v.Anchored = false
        end
    end

    local Weld = { destroyed = false, targetPlayer = TargetPlayer, lastLockCF = nil }
    local hbConn, stepConn, descConn = nil, nil, nil
    local clock = 0
    local lastStreamReq = 0
    local sweepIdx = 0
    local lastSweepHop = 0
    local activeTargetPart = TargetPart
    local renderTagPre  = "4ktOmniWeldPre_"  .. tostring(math.random(100000, 999999))
    local renderTagPost = "4ktOmniWeldPost_" .. tostring(math.random(100000, 999999))

    local function computeLocalOffset()
        local dy = 0
        if WeldIntent.presetKey and WeldOffsetY[WeldIntent.presetKey] then
            dy = WeldOffsetY[WeldIntent.presetKey] or 0
        end
        local baseOff = (dy ~= 0) and (CFrame.new(0, dy, 0) * Offset) or Offset
        if Osc and Osc.period and Osc.period > 0 then
            local phase = (math.sin(clock * (2 * math.pi) / Osc.period) + 1) * 0.5
            return baseOff * CFrame.new(0, 0, -Osc.distance * phase)
        end
        return baseOff
    end

    local function applyLockCFrame(destCF, tPart, matchVel)
        if not destCF or not isValidAnyCF(destCF) then return end
        Weld.lastLockCF = destCF
        Root.Anchored = false
        Root.CFrame = destCF
        local vel = Vector3.zero
        if matchVel and tPart and tPart.Parent then
            local okV, tv = pcall(function() return tPart.AssemblyLinearVelocity end)
            if okV and typeof(tv) == "Vector3" and tv.Magnitude < 300 then
                vel = tv * 0.75
            end
        end
        Root.AssemblyLinearVelocity = vel + Vector3.new(0, math.sin(clock * 24) * 0.02, 0)
        Root.AssemblyAngularVelocity = Vector3.zero
        syncLocalReanimForWeld(destCF, Root)
        if tPart and tPart.Parent then
            pcall(function() LP.ReplicationFocus = tPart end)
            if sethiddenproperty then
                pcall(function()
                    sethiddenproperty(Root, "PhysicsRepRootPart", tPart)
                    if WeldInstanceHandleNew then
                        sethiddenproperty(Root, "PhysicsRepRootRef", WeldInstanceHandleNew(tPart))
                    end
                    sethiddenproperty(Root, "NetworkIsSleeping", false)
                end)
            end
        end
    end

    local function resolveAndStep(dt)
        if Weld.destroyed then return end
        if not Character or not Character.Parent or Character ~= LP.Character then
            if Weld.Destroy then Weld:Destroy() end
            return
        end
        if dt then clock = clock + dt end

        -- Keep anti-void bulletproof while welded anywhere (even inside void)
        pcall(function()
            if WS.FallenPartsDestroyHeight ~= -math.huge then
                WS.FallenPartsDestroyHeight = -math.huge
            end
        end)

        -- Dynamically resolve live target part (handles invis, reanim, respawn, stream-in)
        local livePart = nil
        if TargetPlayer and TargetPlayer.Parent == P then
            local _, p = findWeldTargetCharAndPart(TargetPlayer, RefMode or "root")
            if p and p.Parent and isValidAnyCF(p.CFrame) then
                livePart = p
                activeTargetPart = p
                WeldLocationCache[TargetPlayer.UserId] = { cf = p.CFrame, t = tick(), live = true }
            end
        elseif activeTargetPart and activeTargetPart.Parent and isValidAnyCF(activeTargetPart.CFrame) then
            livePart = activeTargetPart
        end

        local locOff = computeLocalOffset()

        if livePart then
            applyLockCFrame(livePart.CFrame * locOff, livePart, true)
            return
        end

        -- Target is currently unstreamed, far away, or mid-respawn: NEVER drop into void or detach!
        if TargetPlayer and TargetPlayer.Parent == P then
            local now = tick()
            local knownCF = getBestWeldTargetCF(TargetPlayer, RefMode or "root")
            if knownCF and isValidAnyCF(knownCF) then
                if now - lastStreamReq > 0.25 then
                    lastStreamReq = now
                    task.spawn(function()
                        pcall(function() LP:RequestStreamAroundAsync(knownCF.Position, 1.5) end)
                    end)
                end
                applyLockCFrame(knownCF * locOff, nil, false)
            else
                -- Sweep map anchors non-blockingly to pierce StreamingEnabled anywhere in the server
                if now - lastSweepHop > 0.12 then
                    lastSweepHop = now
                    local pts = getWeldSweepPoints()
                    if #pts > 0 then
                        sweepIdx = (sweepIdx % #pts) + 1
                        local hopCF = pts[sweepIdx] + Vector3.new(0, 4, 0)
                        task.spawn(function()
                            pcall(function() LP:RequestStreamAroundAsync(hopCF.Position, 1.0) end)
                        end)
                        applyLockCFrame(hopCF, nil, false)
                    elseif Weld.lastLockCF then
                        applyLockCFrame(Weld.lastLockCF, nil, false)
                    end
                elseif Weld.lastLockCF then
                    applyLockCFrame(Weld.lastLockCF, nil, false)
                end
            end
        elseif Weld.lastLockCF then
            applyLockCFrame(Weld.lastLockCF, nil, false)
        end
    end

    descConn = Character.DescendantAdded:Connect(function(v)
        if Weld.destroyed then return end
        if v:IsA("BasePart") then
            cachedParts[#cachedParts + 1] = v
            v.CanCollide = false; v.CanTouch = false; v.CanQuery = false; v.Massless = true; v.Anchored = false
        elseif v:IsA("SeatWeld") or v.Name == "SeatWeld" then
            pcall(function() v:Destroy() end)
        end
    end)

    -- Immediate Frame-0 lock
    resolveAndStep(0)

    -- Pass 1: RenderStepped (Pre-Cam + Post-Character) for zero visual jitter
    pcall(function()
        RS:BindToRenderStep(renderTagPre,  Enum.RenderPriority.Camera.Value - 1,    function() resolveAndStep(nil) end)
        RS:BindToRenderStep(renderTagPost, Enum.RenderPriority.Character.Value + 1, function() resolveAndStep(nil) end)
    end)

    -- Pass 2: Stepped — phase noclip + seat breaker + physics lock
    stepConn = RS.Stepped:Connect(function()
        if Weld.destroyed then return end
        for i = 1, #cachedParts do
            local p = cachedParts[i]
            if p and p.Parent then
                if p.CanCollide then p.CanCollide = false end
                if p.CanTouch then p.CanTouch = false end
                if p.CanQuery then p.CanQuery = false end
                if not p.Massless then p.Massless = true end
                if p.Anchored then p.Anchored = false end
            end
        end
        if Humanoid and Humanoid.Sit then pcall(function() Humanoid.Sit = false end) end
        if Weld.lastLockCF and Root and Root.Parent then
            Root.CFrame = Weld.lastLockCF
        end
    end)

    -- Pass 3: Heartbeat — omnipresent tracker + animation lock
    hbConn = RS.Heartbeat:Connect(function(dt)
        if Weld.destroyed then return end
        if not Character or not Character.Parent or Character ~= LP.Character then
            if Weld.Destroy then Weld:Destroy() end
            return
        end
        local animate = Character:FindFirstChild("Animate")
        if animate and not animate.Disabled then
            animate.Disabled = true
            AnimateWasDisabled = true
        end
        resolveAndStep(dt)
        pcall(function() ensureAnim(false) end)
        pcall(function() if not Humanoid.PlatformStand then Humanoid.PlatformStand = true end end)
    end)

    function Weld:Destroy()
        if self.destroyed then return end
        self.destroyed = true
        pcall(function() RS:UnbindFromRenderStep(renderTagPre) end)
        pcall(function() RS:UnbindFromRenderStep(renderTagPost) end)
        if hbConn   then pcall(function() hbConn:Disconnect() end);   hbConn = nil end
        if stepConn then pcall(function() stepConn:Disconnect() end); stepConn = nil end
        if descConn then pcall(function() descConn:Disconnect() end); descConn = nil end
        if AnimTrack then pcall(function() AnimTrack:Stop(0.2) end);  AnimTrack = nil end
        pcall(function() LP.ReplicationFocus = nil end)
        if Root and Root.Parent then
            if sethiddenproperty then
                pcall(function() sethiddenproperty(Root, "PhysicsRepRootPart", nil) end)
                pcall(function() sethiddenproperty(Root, "PhysicsRepRootRef", nil) end)
            end
            Root.Anchored = false
            Root.AssemblyLinearVelocity = Vector3.zero
            Root.AssemblyAngularVelocity = Vector3.zero
        end
        local c = Speaker.Character
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.Massless = false
                    p.CanTouch = true
                    p.CanQuery = true
                    if p.Name == "HumanoidRootPart" or p.Name == "Torso" or p.Name == "UpperTorso" or p.Name == "LowerTorso" or p.Name == "Head" then
                        p.CanCollide = true
                    end
                end
            end
            local h = c:FindFirstChildOfClass("Humanoid")
            if h then
                pcall(function() h.PlatformStand = false end)
                pcall(function() h.Sit = false end)
                pcall(function() h.AutoRotate = true end)
            end
        end
        restoreAnimate(c or LP.Character)
        if not _G.__4ktAntiVoid then
            pcall(function() WS.FallenPartsDestroyHeight = OriginalFPDH end)
        end
    end
    return Weld
end

local function unweld()
    if CurrentWeld then pcall(function() CurrentWeld:Destroy() end); CurrentWeld = nil end
    if AnimateWasDisabled and LP.Character then
        pcall(function() restoreAnimate(LP.Character) end)
    end
    -- If unwelding while in deep void, safely return character before restoring FPDH
    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if r and r.Position.Y < -250 then
        local base = WS:FindFirstChild("Baseplate")
        local sp = WS:FindFirstChildWhichIsA("SpawnLocation", true)
        local safe = lastSafeCF
            or (base and CFrame.new(base.Position + Vector3.new(0, 6, 0)))
            or (sp and (sp.CFrame + Vector3.new(0, 4, 0)))
            or CFrame.new(0, 35, 0)
        r.CFrame = safe
        r.AssemblyLinearVelocity = Vector3.zero
        r.AssemblyAngularVelocity = Vector3.zero
    end
    if not _G.__4ktAntiVoid then
        pcall(function() WS.FallenPartsDestroyHeight = OriginalFPDH end)
    end
end

-- TARGET RESOLVER (Omnipresent · Anywhere in Server)
local function resolvePlayer(target, speaker)
    if typeof(target)=="Instance" and target:IsA("Player") then
        if target.Parent==P and target~=speaker then return target end; return nil
    end
    local results=getPlayer(tostring(target or ""), speaker)
    for _,v in ipairs(results) do local cand=P:FindFirstChild(v); if cand and cand~=speaker then return cand end end
    return nil
end

local function weldToTarget(target, speaker, offset, animId, osc, refMode, animFallbacks, callerGen)
    local TPlayer = resolvePlayer(target, speaker)
    if not TPlayer then return false, nil end
    -- Even if target is currently unstreamed, invisible, reanimated, or far across the server,
    -- start the Omnipresent Weld immediately so it pierces streaming and locks on anywhere!
    local _, TRoot = findWeldTargetCharAndPart(TPlayer, refMode or "root")
    task.spawn(function()
        pcall(function() WS.FallenPartsDestroyHeight = -math.huge end)
        local w = WeldTo(TRoot, offset, speaker, animId, osc, animFallbacks, TPlayer, refMode or "root")
        if callerGen and callerGen ~= StopGeneration then
            if w then pcall(function() w:Destroy() end) end
            return
        end
        local old = CurrentWeld
        CurrentWeld = w
        if old and old ~= w then pcall(function() old:Destroy() end) end
    end)
    return true, TPlayer
end

-- ANTI VOID / ANTI KILL / ANTI GAMEPLAY PAUSED / ANTI AFK
local avOn, avCharAddedConn, avCharConns, avHealthConns = false, nil, {}, {}
local function avForceAlive(h)
    if not h or not h.Parent then return end
    pcall(function()
        if h.MaxHealth<=0 then h.MaxHealth=100 end
        if h.Health<h.MaxHealth then h.Health=h.MaxHealth end
        if h.PlatformStand then h.PlatformStand=false end
        if h.Sit then h.Sit=false end
    end)
end
local function avHookHumanoid(h)
    if not h or not h.Parent then return end
    pcall(function() h:SetStateEnabled(Enum.HumanoidStateType.Dead,false) end)
    pcall(function() h:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false) end)
    pcall(function() h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false) end)
    table.insert(avHealthConns, h.HealthChanged:Connect(function(hp) if avOn and hp<h.MaxHealth then task.defer(function() avForceAlive(h) end) end end))
    table.insert(avHealthConns, h.Died:Connect(function() if avOn then task.wait(0.02); avForceAlive(h) end end))
end
local function avHookChar(c)
    if not c then return end; avCharConns={}; avHealthConns={}
    local hum=c:FindFirstChildOfClass("Humanoid"); if hum then avHookHumanoid(hum) end
    table.insert(avCharConns, c.ChildAdded:Connect(function(ch) if ch:IsA("Humanoid") then avHookHumanoid(ch) end end))
end
local function avUnhookChar()
    for _,c in ipairs(avCharConns) do pcall(function() c:Disconnect() end) end
    for _,c in ipairs(avHealthConns) do pcall(function() c:Disconnect() end) end
    avCharConns={}; avHealthConns={}
end
local function avStart()
    if avOn then return end
    _G.__4ktAntiVoid = true
    avOn=true
    pcall(function() WS.FallenPartsDestroyHeight = -math.huge end)
    avHookChar(LP.Character)
    avCharAddedConn = LP.CharacterAdded:Connect(function(c)
        if not avOn then return end; task.wait(0.3); avUnhookChar(); avHookChar(c)
        pcall(function() WS.FallenPartsDestroyHeight = -math.huge end)
    end)
end
local function avStop()
    if not avOn then return end
    avOn=false
    _G.__4ktAntiVoid = false
    if avCharAddedConn then avCharAddedConn:Disconnect(); avCharAddedConn=nil end
    avUnhookChar()
end

local akOn, akCharConn = false, nil
local function akApply(char)
    if not char then return end
    for _,p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") then
            if p.CanTouch then p.CanTouch=false end
            if p.CanQuery then p.CanQuery=false end
            if not p.CanCollide then p.CanCollide=true end
        end
    end
end
local function akStart()
    if akOn then return end; akOn=true
    pcall(function() WS.FallenPartsDestroyHeight = -math.huge end)
    akApply(LP.Character)
    if akCharConn then akCharConn:Disconnect() end
    akCharConn = LP.CharacterAdded:Connect(function(c) if not akOn then return end; task.wait(0.4); akApply(c) end)
end
local function akStop()
    if not akOn then return end; akOn=false
    if akCharConn then akCharConn:Disconnect(); akCharConn=nil end
end

local agpOn = false
local networkPaused
local function agpKill()
    local COREGUI = game:GetService("CoreGui")
    pcall(function() if networkPaused then networkPaused:Disconnect() end end)
    pcall(function()
        networkPaused = COREGUI.RobloxGui.ChildAdded:Connect(function(obj)
            if agpOn and obj.Name=="CoreScripts/NetworkPause" then
                pcall(function() obj:Destroy() end)
            end
        end)
    end)
    pcall(function()
        if agpOn and COREGUI.RobloxGui:FindFirstChild("CoreScripts/NetworkPause") then
            COREGUI.RobloxGui["CoreScripts/NetworkPause"]:Destroy()
        end
    end)
end
local function agpStart()
    if agpOn then return end
    agpOn = true
    agpKill()
end
local function agpStop()
    if not agpOn then return end
    agpOn = false
    pcall(function() if networkPaused then networkPaused:Disconnect() end end)
    networkPaused = nil
end

-- anti gameplay paused is always on
agpStart()

local aafkStart, aafkStop, asStart, asStop
local aafkOn, asOn = false, false
;(function()
local antiAfkCon
aafkStart = function()
    if aafkOn then return end
    aafkOn = true
    pcall(function()
        if getconnections then
            for _,c in getconnections(LP.Idled) do
                pcall(function() c:Disable() end)
                pcall(function() c:Disconnect() end)
            end
        end
        if antiAfkCon then pcall(function() antiAfkCon:Disconnect() end) end
        antiAfkCon = LP.Idled:Connect(function()
            if not aafkOn then return end
            local VIM=Instance.new("VirtualInputManager")
            VIM:SendMouseButtonEvent(0,0,0,true,game,0)
            VIM:SendMouseButtonEvent(0,0,0,false,game,0)
            VIM:Destroy()
        end)
    end)
end
aafkStop = function()
    if not aafkOn then return end
    aafkOn = false
    if antiAfkCon then pcall(function() antiAfkCon:Disconnect() end); antiAfkCon=nil end
end

-- Anti Sit
local asCharConn, asHbConn
local function asApply(char)
    if not char then return end
    local h = char:FindFirstChildOfClass("Humanoid")
    if not h then return end
    pcall(function()
        if h.Sit then h.Sit = false end
        if h.SeatPart then
            local sp = h.SeatPart
            for _, j in ipairs(sp:GetChildren()) do
                if j:IsA("Weld") or j.Name == "SeatWeld" then pcall(function() j:Destroy() end) end
            end
        end
        h:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        local st = h:GetState()
        if st == Enum.HumanoidStateType.Seated then
            h:ChangeState(Enum.HumanoidStateType.GettingUp)
            h:ChangeState(Enum.HumanoidStateType.Running)
        end
    end)
end
asStart = function()
    if asOn then return end
    asOn = true
    asApply(LP.Character)
    if asCharConn then pcall(function() asCharConn:Disconnect() end) end
    asCharConn = LP.CharacterAdded:Connect(function(c)
        if not asOn then return end
        task.wait(0.25)
        asApply(c)
    end)
    if asHbConn then pcall(function() asHbConn:Disconnect() end) end
    asHbConn = RS.Heartbeat:Connect(function()
        if not asOn then return end
        local c = LP.Character
        if not c then return end
        local h = c:FindFirstChildOfClass("Humanoid")
        if h and (h.Sit or h.SeatPart) then asApply(c) end
    end)
end
asStop = function()
    if not asOn then return end
    asOn = false
    if asCharConn then pcall(function() asCharConn:Disconnect() end); asCharConn=nil end
    if asHbConn then pcall(function() asHbConn:Disconnect() end); asHbConn=nil end
    local c = LP.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if h then pcall(function() h:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end) end
end
end)()

-- expose for Anti UI
_G.__4ktAnti = {
    voidStart = function()
        _G.__4ktAntiVoid = true
        avStart()
        pcall(function() WS.FallenPartsDestroyHeight = -math.huge end)
    end,
    voidStop = function()
        _G.__4ktAntiVoid = false
        avStop()
        pcall(function()
            if WS.FallenPartsDestroyHeight == -math.huge then
                WS.FallenPartsDestroyHeight = -500
            end
        end)
    end,
    voidOn = function() return avOn == true and _G.__4ktAntiVoid == true end,
    killStart = akStart,
    killStop = akStop,
    killOn = function() return akOn end,
    gpStart = agpStart,
    gpStop = agpStop,
    gpOn = function() return agpOn end,
    afkStart = aafkStart,
    afkStop = aafkStop,
    afkOn = function() return aafkOn end,
    sitStart = asStart,
    sitStop = asStop,
    sitOn = function() return asOn end,
}

-- FPS + PING
local fps_val, ping_val = 60, 0
local fps_acc, fps_frames = 0, 0
registerUIPoller(function() pcall(function() ping_val = math.floor(LP:GetNetworkPing()*1000+0.5) end) end)

-- HOTKEYS
local HOTKEYS = {}
local function keyName(k)
    if not k then return "—" end
    local n = k.Name; if #n==1 then return n end
    return (n:gsub("KeyCode%.",""):gsub("MouseButton","M"))
end
UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    for _,h in pairs(HOTKEYS) do if h.key and input.KeyCode==h.key and h.fn then pcall(h.fn) end end
end)

-- STATE
local sel, selId, selName = nil, nil, nil
local selDisplay = nil
local tgtJoinState = nil
local wsOn=false; local wsVal=16
local DEFAULT_WALKSPEED = 16
local activeWeldMode = "facebang"
local lastSafeCF = nil
local csOn=false; local csMode="roast"; local csTgt=""; local csMsg=""; local csSym="AT"; local csEmoji="RANDOM"; local csIdx=1; local csCnt=0; local csMtd="-"
local csCh=nil; local csLg=nil; local csGen=0
local panelSizeUser = nil

-- WELD PRESETS
local WELD_PRESETS = {
    facebang  = { offset=CFrame.new(0,2.5,-3.8)*CFrame.Angles(0,math.rad(180),0),
                  anim15=85194549268064, anim6=85194549268064, animFallbacks={4555808220, 109168916859109},
                  osc={distance=2.9, period=0.22}, refMode="root" },
    backshots = { offset=CFrame.new(0,0,3.2),
                  anim15=85194549268064, anim6=85194549268064, animFallbacks={4555808220, 109168916859109},
                  osc={distance=2.9, period=0.22}, refMode="root" },
    headsit   = { offset=CFrame.new(0,3,0), anim15=2506281703, anim6=2506281703, animFallbacks={2510238627,507768375,180426354}, osc=nil, refMode="root" },
    kiss      = { offset=CFrame.new(0,0,-1.1)*CFrame.Angles(0,math.rad(180),0), anim15=81124524945738, anim6=81124524945738, animFallbacks={3576686446,3019619673,15849372443}, osc=nil, refMode="root" },
    backpack  = { offset=CFrame.new(0,0,1.05)*CFrame.Angles(0,math.rad(180),0), anim15=2506281703, anim6=2506281703, animFallbacks={2510238627,507768375,180426354}, osc=nil, refMode="root" },
    headpat   = { offset=CFrame.new(0,0,-1.9)*CFrame.Angles(0,math.rad(180),0),
                  anim15=114313599861536, anim6=114313599861536, animFallbacks={},
                  osc=nil, refMode="root" },
    propose   = { offset=CFrame.new(0,0,-3.5)*CFrame.Angles(0,math.rad(180),0),
                  anim15=107416091886634, anim6=107416091886634, animFallbacks={132376545587908, 70639053125611},
                  osc=nil, refMode="root" },
    lawl      = { offset=CFrame.new(0,0,-3.2)*CFrame.Angles(0,math.rad(180),0),
                  anim15=98316145061745, anim6=98316145061745, animFallbacks={},
                  osc=nil, refMode="root" },
    hug       = { offset=CFrame.new(0,0,-1.4)*CFrame.Angles(0,math.rad(180),0),
                  anim15=95247520541805, anim6=95247520541805, animFallbacks={},
                  osc=nil, refMode="root" },
    chootlelo = { offset=CFrame.new(0,0,-1.6),
                  anim15=81480655904728, anim6=81480655904728, animFallbacks={},
                  osc=nil, refMode="root" },
}

local function resolvePresetOffset(presetKey, preset)
    local base = preset.offset
    local dy = WeldOffsetY[presetKey] or 0
    if not dy or dy == 0 then return base end
    return CFrame.new(0, dy, 0) * base
end

-- APPLY / SWITCH / STOP
local function applyWeldPreset(presetKey, target, callerGen)
    local preset = WELD_PRESETS[presetKey]; if not preset then return false end
    if callerGen and callerGen ~= StopGeneration then return false end
    local myGen = StopGeneration
    local anim = r15(LP) and preset.anim15 or preset.anim6
    -- pass base offset only; Y from WeldOffsetY is applied live each frame in WeldTo
    local ok, tplayer = weldToTarget(target, LP, preset.offset, anim, preset.osc, preset.refMode, preset.animFallbacks, myGen)
    if ok then
        if callerGen and callerGen ~= StopGeneration then pcall(function() unweld() end); return false end
        activeWeldMode = presetKey; WeldIntent.active = true; WeldIntent.presetKey = presetKey; WeldIntent.target = tplayer or target
        avStart(); akStart(); return true
    end
    return false
end

local function switchWeld(presetKey, target) return applyWeldPreset(presetKey, target) end

local function stopWeld()
    StopGeneration = StopGeneration + 1
    WeldIntent.active = false; WeldIntent.presetKey = nil; WeldIntent.target = nil
    unweld(); avStop(); akStop()
    pcall(function() WS.FallenPartsDestroyHeight = OriginalFPDH end)
    local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if h then
        if h.PlatformStand then h.PlatformStand=false end
        if h.Sit then h.Sit=false end
        pcall(function() h:ChangeState(Enum.HumanoidStateType.Running) end)
    end
    local killedGen = StopGeneration
    task.defer(function()
        if StopGeneration == killedGen and not WeldIntent.active and CurrentWeld then
            pcall(function() CurrentWeld:Destroy() end); CurrentWeld = nil
        end
    end)
end

-- CLICK TARGET TOOL (equip in inventory · click player to weld · unequip to stop)
_G.__4ktStopWeld = stopWeld
_G.__4ktSwitchWeld = switchWeld
local ClickToolPreset = "facebang"
local ClickToolInstance = nil
local ClickToolOwnedByUs = false
local CLICK_TOOL_NAME = "4kt Click Weld"

local CLICK_PRESET_ORDER = {
    "facebang","backshots","headsit","kiss","backpack",
    "headpat","propose","lawl","hug","chootlelo",
}
local CLICK_PRESET_LABEL = {
    facebang="Face Bang", backshots="Backshots", headsit="Headsit",
    kiss="Kiss", backpack="Backpack", headpat="Headpat",
    propose="Propose", lawl="Lawl", hug="Hug", chootlelo="Choot Lelo",
}

local function playerFromPart(part)
    if not part then return nil end
    local cur = part
    while cur and cur ~= workspace do
        local plr = P:GetPlayerFromCharacter(cur)
        if plr then return plr end
        cur = cur.Parent
    end
    return nil
end

local function destroyClickTool()
    if ClickToolInstance then
        pcall(function() ClickToolInstance:Destroy() end)
        ClickToolInstance = nil
    end
    -- also clear strays with same name
    for _, bag in ipairs({ LP:FindFirstChild("Backpack"), LP.Character }) do
        if bag then
            local t = bag:FindFirstChild(CLICK_TOOL_NAME)
            if t then pcall(function() t:Destroy() end) end
        end
    end
end

local function wireClickTool(tool)
    ClickToolInstance = tool
    tool.RequiresHandle = false
    tool.CanBeDropped = false
    tool.ManualActivationOnly = false

    -- keep walk/run alive: never disable Animate (that causes the slide)
    local suppressConn = nil
    tool.Equipped:Connect(function()
        local char = LP.Character
        if not char then return end

        pcall(function()
            local animate = char:FindFirstChild("Animate")
            if animate then
                for _, folderName in ipairs({"toolnone", "toolslash", "toollunge", "tooljab"}) do
                    local folder = animate:FindFirstChild(folderName)
                    if folder then
                        for _, child in ipairs(folder:GetDescendants()) do
                            if child:IsA("Animation") then
                                child:SetAttribute("4ktPrevAnimId", child.AnimationId)
                                child.AnimationId = ""
                            end
                        end
                    end
                end
            end
        end)

        if suppressConn then pcall(function() suppressConn:Disconnect() end) end
        suppressConn = RS.Heartbeat:Connect(function()
            if not tool.Parent or tool.Parent ~= LP.Character then return end
            local c = LP.Character
            if not c then return end
            local hum = c:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            local animator = hum:FindFirstChildOfClass("Animator")
            if not animator then return end
            pcall(function()
                for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
                    local n = string.lower(track.Name or "")
                    if n:find("tool", 1, true) then
                        track:Stop(0)
                    end
                end
            end)
        end)
    end)

    tool.Unequipped:Connect(function()
        if suppressConn then pcall(function() suppressConn:Disconnect() end); suppressConn = nil end
        local char = LP.Character
        if char then
            pcall(function()
                local animate = char:FindFirstChild("Animate")
                if animate then
                    for _, child in ipairs(animate:GetDescendants()) do
                        if child:IsA("Animation") then
                            local prev = child:GetAttribute("4ktPrevAnimId")
                            if prev and prev ~= "" then
                                child.AnimationId = prev
                                child:SetAttribute("4ktPrevAnimId", nil)
                            end
                        end
                    end
                end
            end)
        end
        -- unequip = stop weld
        pcall(stopWeld)
        _G.__4ktAutoReweld = nil
    end)

    tool.Activated:Connect(function()
        if not tool.Parent or tool.Parent ~= LP.Character then return end
        local mouse = LP:GetMouse()
        local targetPart = mouse and mouse.Target
        local hitPlr = playerFromPart(targetPart)
        if not hitPlr then
            -- fallback ray from camera
            local cam = workspace.CurrentCamera
            if cam and mouse then
                local unit = mouse.UnitRay
                local params = RaycastParams.new()
                params.FilterType = Enum.RaycastFilterType.Exclude
                params.FilterDescendantsInstances = { LP.Character }
                local hit = workspace:Raycast(unit.Origin, unit.Direction * 500, params)
                if hit then hitPlr = playerFromPart(hit.Instance) end
            end
        end
        if not hitPlr or hitPlr == LP then return end
        local preset = ClickToolPreset
        if not WELD_PRESETS[preset] then preset = "facebang" end
        local myGen = StopGeneration
        local ok
        if CurrentWeld then
            ok = switchWeld(preset, hitPlr)
        else
            ok = applyWeldPreset(preset, hitPlr, myGen)
        end
        if ok then
            activeWeldMode = preset
        end
    end)
end

local function giveClickTool()
    destroyClickTool()
    local tool = Instance.new("Tool")
    tool.Name = CLICK_TOOL_NAME
    tool.ToolTip = "Click a player to weld · Unequip to stop · Preset: " .. (CLICK_PRESET_LABEL[ClickToolPreset] or ClickToolPreset)
    tool.RequiresHandle = false
    tool.CanBeDropped = false
    tool.TextureId = ""

    -- invisible 0-size grip so nothing shows in hand
    local handle = Instance.new("Part")
    handle.Name = "Handle"
    handle.Size = Vector3.new(0.05, 0.05, 0.05)
    handle.Transparency = 1
    handle.CanCollide = false
    handle.Massless = true
    handle.Anchored = false
    handle.Parent = tool

    wireClickTool(tool)

    local bag = LP:FindFirstChild("Backpack") or LP:WaitForChild("Backpack", 5)
    if bag then
        tool.Parent = bag
    else
        tool.Parent = LP
    end
    ClickToolOwnedByUs = true
    return tool
end

_G.__4ktGiveClickTool = giveClickTool
_G.__4ktSetClickToolPreset = function(key)
    if WELD_PRESETS[key] then
        ClickToolPreset = key
        if ClickToolInstance then
            ClickToolInstance.ToolTip = "Click a player to weld · Unequip to stop · Preset: " .. (CLICK_PRESET_LABEL[key] or key)
        end
        return true
    end
    return false
end
_G.__4ktGetClickToolPreset = function() return ClickToolPreset end

-- PROXIMITY WATCHER
local function isTargetOnBaseplate(tplayer)
    -- Anywhere in server: as long as player is in game, allow omnipresent weld attach
    return tplayer ~= nil and tplayer.Parent == P
end

task.spawn(function()
    while true do
        task.wait(WeldIntent.active and not CurrentWeld and 0.1 or 0.3)
        if WeldIntent.active and WeldIntent.presetKey then
            local myChar = LP.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            if myRoot and not CurrentWeld then
                local target = WeldIntent.target
                if target then
                    local myGen = StopGeneration
                    local tplayer = nil
                    if typeof(target)=="Instance" and target:IsA("Player") then
                        if target.Parent==P then tplayer = target end
                    else
                        local results = getPlayer(tostring(target), LP)
                        for _,n in ipairs(results) do local c=P:FindFirstChild(n); if c then tplayer=c; break end end
                    end
                    if tplayer and isTargetOnBaseplate(tplayer) then
                        if intentStillValid(myGen) then
                            local ok = applyWeldPreset(WeldIntent.presetKey, tplayer, myGen)
                            if not ok then
                                task.wait(0.15)
                                if intentStillValid(myGen) and tplayer.Character and not CurrentWeld then
                                    applyWeldPreset(WeldIntent.presetKey, tplayer, myGen)
                                end
                            end
                            if StopGeneration ~= myGen and not WeldIntent.active then pcall(function() unweld() end) end
                        end
                    end
                end
            end
        end
    end
end)

-- MASTER HEARTBEAT
local ACC_SAFETY, ACC_AV, ACC_AK, ACC_AGP = 0,0,0,0
local lastRootPos, lastRootCheckT, flingSnapCooldown = nil, 0, 0
local FLING_VEL_THRESHOLD, FLING_DELTA_THRESHOLD, FLING_CHECK_INTERVAL = 500, 25, 0.05

_G.__4ktAdminBypassUntil = 0
_G.__4ktResetSafety = function(newCF, bypassSeconds)
    local now = tick()
    if typeof(newCF) == "CFrame" then
        lastRootPos = newCF.Position
        lastSafeCF = newCF
    else
        lastRootPos = nil
    end
    lastRootCheckT = now
    local dur = tonumber(bypassSeconds) or 1.2
    flingSnapCooldown = math.max(flingSnapCooldown, now + dur)
    _G.__4ktAdminBypassUntil = math.max(_G.__4ktAdminBypassUntil or 0, now + dur)
end

RS.Heartbeat:Connect(function(dt)
    do
        local c=LP.Character
        local r=c and c:FindFirstChild("HumanoidRootPart")
        local h=c and c:FindFirstChildOfClass("Humanoid")
        if r and h then
            local now=tick()
            if now - lastRootCheckT >= FLING_CHECK_INTERVAL then
                local pos=r.Position
                local velMag=r.AssemblyLinearVelocity.Magnitude
                local deltaMag=lastRootPos and (pos-lastRootPos).Magnitude or 0
                local triggered = velMag>FLING_VEL_THRESHOLD or deltaMag>FLING_DELTA_THRESHOLD
                local animCopyOn = (_G["4ktAnimCopy"] and _G["4ktAnimCopy"].active) == true
                local adminBypass = now < (_G.__4ktAdminBypassUntil or 0)
                -- never fling-snap while welded / intent active / anim copy / admin command
                if triggered and now > flingSnapCooldown and not adminBypass and not animCopyOn and not CurrentWeld and not WeldIntent.active and not getWeldTargetAlive() and _G.__4ktFlyActive ~= true and _G.__4ktFlingActive ~= true then
                    flingSnapCooldown = now + 0.4
                    local base=WS:FindFirstChild("Baseplate")
                    local snap = lastSafeCF or (base and CFrame.new(base.Position+Vector3.new(0,6,0))) or CFrame.new(0,100,0)
                    r.CFrame = snap; r.AssemblyLinearVelocity=Vector3.zero; r.AssemblyAngularVelocity=Vector3.zero
                    if h.Health < h.MaxHealth then h.Health = h.MaxHealth end
                    if h.PlatformStand then h.PlatformStand=false end
                    if h.Sit then h.Sit=false end
                end
                lastRootPos = pos; lastRootCheckT = now
            end
        else lastRootPos = nil end
    end

    fps_acc = fps_acc + dt; fps_frames = fps_frames + 1
    if fps_acc >= 1.0 then fps_val = math.floor(fps_frames/fps_acc+0.5); fps_acc, fps_frames = 0, 0 end

    if avOn then ACC_AV = ACC_AV + dt; if ACC_AV >= 0.25 then ACC_AV = 0; pcall(function()
        if _G.__4ktAntiVoid == true and WS.FallenPartsDestroyHeight ~= -math.huge then WS.FallenPartsDestroyHeight = -math.huge end
        local c=LP.Character; if not c then return end
        local h=c:FindFirstChildOfClass("Humanoid"); if not h then return end
        if h.Health < h.MaxHealth then h.Health = h.MaxHealth end
    end) end end
    if akOn then ACC_AK = ACC_AK + dt; if ACC_AK >= 0.25 then ACC_AK = 0; pcall(function()
        if _G.__4ktAntiVoid == true and WS.FallenPartsDestroyHeight ~= -math.huge then WS.FallenPartsDestroyHeight = -math.huge end
        local c=LP.Character; if not c then return end
        if c.Parent ~= WS then c.Parent = WS end
        for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then
            if p.CanTouch then p.CanTouch=false end
            if p.CanQuery then p.CanQuery=false end
            if not p.CanCollide then p.CanCollide=true end
        end end
    end) end end
    if agpOn then ACC_AGP = ACC_AGP + dt; if ACC_AGP >= 0.25 then ACC_AGP = 0; agpKill() end end

    ACC_SAFETY = ACC_SAFETY + dt; if ACC_SAFETY < 0.1 then return end; ACC_SAFETY = 0
    local c = LP.Character; if not c then return end
    local r = c:FindFirstChild("HumanoidRootPart"); local h = c:FindFirstChildOfClass("Humanoid")
    if not r or not h then return end
    -- 4kt weld anti-void (FPDH) stays active via av/ak; this block only recovers when NOT following a weld target
    local followingVoid = CurrentWeld or WeldIntent.active or getWeldTargetAlive()
        or ((_G["4ktAnimCopy"] and _G["4ktAnimCopy"].active) == true)
        or (tick() < (_G.__4ktAdminBypassUntil or 0))
    if followingVoid or _G.__4ktFlyActive == true or _G.__4ktFlingActive == true then
        -- allow secret void / mic-up trails; keep FPDH deep via avStart
        if wsOn and h.WalkSpeed ~= wsVal then h.WalkSpeed = wsVal end
        return
    end
    local inVoid = (r.Position.Y < -350)
    if not inVoid then
        local base = WS:FindFirstChild("Baseplate")
        if base and r.Position.Y < (base.Position.Y - 200) and r.Position.Y < -350 then inVoid = true end
    end
    if inVoid then
        local base = WS:FindFirstChild("Baseplate")
        local snap = lastSafeCF or (base and CFrame.new(base.Position+Vector3.new(0,6,0))) or CFrame.new(0,100,0)
        r.CFrame = snap; r.AssemblyLinearVelocity=Vector3.zero; r.AssemblyAngularVelocity=Vector3.zero
        h.Health = h.MaxHealth
        if h.PlatformStand then h.PlatformStand=false end
        if h.Sit then h.Sit=false end
        return
    end
    if wsOn then if h.WalkSpeed ~= wsVal then h.WalkSpeed = wsVal end
    else if h.WalkSpeed ~= DEFAULT_WALKSPEED then h.WalkSpeed = DEFAULT_WALKSPEED end end
    if h.FloorMaterial ~= Enum.Material.Air then lastSafeCF = r.CFrame end
    local shouldTP = false
    if lastSafeCF and (r.Position-lastSafeCF.Position).Magnitude > 1000 then shouldTP = true end
    if shouldTP then
        local base = WS:FindFirstChild("Baseplate")
        local target = lastSafeCF or (base and CFrame.new(base.Position+Vector3.new(0,6,0))) or CFrame.new(0,100,0)
        r.CFrame = target; r.AssemblyLinearVelocity=Vector3.zero; r.AssemblyAngularVelocity=Vector3.zero
        h.Health = h.MaxHealth
        if h.PlatformStand then h.PlatformStand=false end
        if h.Sit then h.Sit=false end
    end
end)

LP.CharacterAdded:Connect(function(c)
    CH = c; task.wait(0.6)
    if CurrentWeld then pcall(function() CurrentWeld:Destroy() end); CurrentWeld = nil end
    if not _G.__4ktAntiVoid then
        pcall(function() WS.FallenPartsDestroyHeight = OriginalFPDH end)
    end
    pcall(function()
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then
            if h.PlatformStand then h.PlatformStand=false end
            if h.Sit then h.Sit=false end
            h.WalkSpeed = wsOn and wsVal or DEFAULT_WALKSPEED
        end
    end)
    lastRootPos = nil; lastSafeCF = nil
    if WeldIntent.active and WeldIntent.presetKey and WeldIntent.target then
        local myGen = StopGeneration
        task.defer(function()
            if not intentStillValid(myGen) then return end
            applyWeldPreset(WeldIntent.presetKey, WeldIntent.target, myGen)
        end)
    end
end)

-- CHAT SPAMMER
local CS_D=5; local CS_M=200; local CS_CL=" BETA BOL BUNDBAZZ CLAN ON TOP"; local CS_R=" TMKX MAI "
local CS_W={"NOOB","ROOKIE","AMATEUR","TRAINEE","BEGINNER","SLOWPOKE","SLEEPY","CLUMSY","DORK","NERD","GEEK","DWEEB","SQUISHY","WOBBLY","FUZZY","SPARKLY","GIGGLY","WIGGLY","SNAIL","TURTLE","PANDA","SLOTH","MOOSE","HAMSTER","PUPPY","KITTEN","DUCKLING","PENGUIN","NARWHAL","PLATYPUS","CAPYBARA","ALPACA","RACCOON","SQUIRREL","OTTER","BEAVER","HEDGEHOG","MEERKAT","FERRET","BUNNY","CHIPMUNK","PUFFIN","TOUCAN","FLAMINGO","MANATEE","WALRUS","PELICAN","SEAGULL","PIGEON","SPARROW","ROBIN","FINCH","WREN","MAGPIE","CROW","RAVEN","STARLING","SWALLOW","MARTIN","SWIFT","DOVE","QUAIL","PHEASANT","TURKEY","DUCK","CHICKEN","ROOSTER","PARROT","MACAW","COCKATOO","BUDGIE","CANARY"}
local CS_S={RANDOM={"@","#","$","%","^","&","*","!","?","~","+","=","-","_",".",",",":",";","|","/","\\","<",">","[","]","{","}","(",")"},AT={"@"},HASH={"#"},DOLLAR={"$"},PERCENT={"%"},STAR={"*"},EXCLAMATION={"!"},QUESTION={"?"},DOT={"."},TILDE={"~"},BRACKETS={"[","]","{","}","(",")","<",">"},SPECIAL={"@","#","$","%","&","*","!"},MIXED={"@","#","$","%","&","*","!","?"}}
local CS_K={"RANDOM","AT","HASH","DOLLAR","PERCENT","STAR","EXCLAMATION","QUESTION","DOT","TILDE","BRACKETS","SPECIAL","MIXED"}
local CS_L={RANDOM="Random",AT="@",HASH="#",DOLLAR="$",PERCENT="%",STAR="*",EXCLAMATION="!",QUESTION="?",DOT=".",TILDE="~",BRACKETS="Brackets",SPECIAL="Special",MIXED="Mixed"}
local CS_E={"🔥","😂","💀","🗿","😭","😎","🤡","👻","👀","💯","🚨","😍","⚡","💔","🗣️","🧠","🤖","🥶","😈","🤣","💥","✨","🙏","😱"}
local CS_EMOJI_S={
    NONE={},
    RANDOM=CS_E,
    LAUGH={"😂","🤣","😂"},
    SKULL={"💀","☠️","💀"},
    FIRE={"🔥","🔥","🔥"},
    PARTY={"🎉","✨","🥳","🥳"},
    CRY={"😭","😭","😭"},
    MIXED={"🔥","😂","💀","✨","💯","😎"},
}
local CS_EMOJI_K={"NONE","RANDOM","LAUGH","SKULL","FIRE","PARTY","CRY","MIXED"}
local CS_EMOJI_L={NONE="None",RANDOM="Random",LAUGH="😂 Laugh",SKULL="💀 Skull",FIRE="🔥 Fire",PARTY="🎉 Party",CRY="😭 Cry",MIXED="Mixed"}

local function gC()
    if TC.ChatVersion ~= Enum.ChatVersion.TextChatService then return nil end
    local ok,res=pcall(function()
        local c=TC:FindFirstChild("TextChannels"); if not c then return nil end
        return c:FindFirstChild("RBXGeneral") or c:GetChildren()[1]
    end)
    return ok and res or nil
end
local function gL()
    local ok,res=pcall(function()
        local d=RPS:FindFirstChild("DefaultChatSystemChatEvents")
        if d and d:FindFirstChild("SayMessageRequest") then return d.SayMessageRequest end
    end)
    return ok and res or nil
end
local function snd2(tx)
    if #tx>CS_M then tx=tx:sub(1,CS_M) end
    if TC.ChatVersion==Enum.ChatVersion.TextChatService then
        if not csCh or not csCh.Parent then csCh=gC() end
        if csCh then local ok=pcall(function() csCh:SendAsync(tx) end); if ok then csMtd="TextChat"; return true end end
    end
    if not csLg then csLg=gL() end
    if csLg then local ok=pcall(function() csLg:FireServer(tx,"All") end); if ok then csMtd="Legacy"; return true end end
    return false
end
local function gS()
    local s=CS_S[csSym] or CS_S.RANDOM
    if csSym=="RANDOM" then local x=s[csIdx]; csIdx=csIdx+1; if csIdx>#s then csIdx=1 end; return x end
    return s[math.random(1,#s)]
end
-- build a symbol block of exact length. single-char sets rep one char;
-- multi-char sets (RANDOM/MIXED/BRACKETS/SPECIAL) mix so filter is less likely to strip the run
local function buildSymBlock(n)
    if n <= 0 then return "" end
    local set = CS_S[csSym] or CS_S.RANDOM
    if #set == 1 then
        return set[1]:rep(n)
    end
    -- RANDOM advances the cycle index so successive messages keep walking the set
    if csSym == "RANDOM" then
        local out = table.create(n)
        for i = 1, n do
            out[i] = gS()
        end
        return table.concat(out)
    end
    local out = table.create(n)
    for i = 1, n do
        out[i] = set[math.random(1, #set)]
    end
    return table.concat(out)
end
local function resolveTargetDisplay()
    if sel then
        local ok,dn=pcall(function() return sel.DisplayName end); if ok and dn and dn~="" then return dn end
        local ok2,nm=pcall(function() return sel.Name end); if ok2 and nm and nm~="" then return nm end
    end
    if selDisplay and selDisplay~="" then return selDisplay end
    if selName and selName~="" then return selName end
    if csTgt and csTgt~="" then return (tostring(csTgt):gsub("^%s*@+%s*","")) end
    return nil
end
local function pickEmojis()
    local set = CS_EMOJI_S[csEmoji] or CS_EMOJI_S.RANDOM
    if not set or #set == 0 or csEmoji == "NONE" then return "" end
    if csEmoji == "RANDOM" and math.random() > 0.85 then return "" end
    local count = math.random(1, math.min(3, #set))
    local out = ""
    for i = 1, count do
        out = out .. set[math.random(1, #set)]
    end
    return out
end
local function bld()
    local c=""
    if csMode=="clan" then c=(csTgt..CS_CL):upper()
    elseif csMode=="message" then c=csMsg:upper()
    else
        -- roast: typed name first (same as clan), then fallback
        local raw = csTgt
        if raw==nil or raw=="" then raw = resolveTargetDisplay() end
        if raw==nil or raw=="" then raw = "everyone" end
        raw = tostring(raw):gsub("^%s*@+%s*","")
        c=("@"..raw.." "..CS_R..CS_W[math.random(1,#CS_W)]):upper()
    end
    local emojiSuffix = pickEmojis()
    -- layout Kai asked for:
    --   line 1  symbols
    --   line 2  clan / message / roast text
    --   line 3  emojis
    local MIN_SYM = 16
    local MAX_SYM = 80
    local nl = 2  -- two newlines between the three blocks
    local budget = CS_M - #emojiSuffix - nl
    local maxContent = math.max(8, budget - MIN_SYM)
    if #c > maxContent then
        c = c:sub(1, maxContent)
    end
    local symCount = math.clamp(budget - #c, MIN_SYM, MAX_SYM)
    local symLine = buildSymBlock(symCount)
    local out = symLine .. "\n" .. c .. "\n" .. emojiSuffix
    if #out > CS_M then
        local room = CS_M - #c - #emojiSuffix - nl
        if room < 0 then room = 0 end
        symLine = buildSymBlock(math.min(symCount, room))
        if #symLine > room then symLine = symLine:sub(1, room) end
        out = symLine .. "\n" .. c .. "\n" .. emojiSuffix
        if #out > CS_M then
            out = out:sub(1, CS_M)
        end
    end
    return out
end

-- FLY (superman) — mobile-safe
-- why mobile got stuck:
--   * PlatformStand=true disables the default touch move handler on many
--     Android/iOS clients, so ControlModule:GetMoveVector() froze at its last
--     value and BodyVelocity kept shoving the character into a wall.
--   * the gyro was re-aimed at the camera every RenderStepped frame, which
--     fought the mobile camera drag.
-- fix:
--   * keep PlatformStand=false on touch so the thumbstick pipeline stays live.
--   * read MoveDirection (physical) and GetMoveVector (control) every frame,
--     fall back to neither — do NOT layer a third "held keys" path on mobile.
--   * gyro only follows yaw (heading), not pitch — no camera lock.
--   * zero BodyVelocity when input is idle so the char doesn't drift.
local FLY = {
    active      = false,
    speed       = 120,
    conns       = {},
    gyro        = nil,
    vel         = nil,
    animTrack   = nil,
    animInst    = nil,
    fwdPose     = false,
    held        = {forward=0,backward=0,left=0,right=0},
    wasAnimate  = false,
    controlMod  = nil,
}
_G.sflySpeed = FLY.speed

;(function()
local FLY_ANIM_REST    = 10714347256
local FLY_ANIM_FORWARD = 10714177846

local function flyGetControl()
    if FLY.controlMod then return FLY.controlMod end
    pcall(function()
        local pscripts = LP:FindFirstChild("PlayerScripts")
        if not pscripts then return end
        local mod = pscripts:FindFirstChild("PlayerModule")
        if not mod then return end
        local ctrl = mod:FindFirstChild("ControlModule")
        if ctrl then FLY.controlMod = require(ctrl) end
        if not FLY.controlMod then
            local ok, PM = pcall(require, mod)
            if ok and type(PM)=="table" then
                if type(PM.GetControls)=="function" then FLY.controlMod = PM:GetControls()
                elseif PM.ControlModule then FLY.controlMod = PM.ControlModule end
            end
        end
    end)
    return FLY.controlMod
end

local function flyReadInput()
    local fwd, str, vert = 0, 0, 0
    -- prefer control module vector (works with thumbstick + keyboard both)
    local cm = flyGetControl()
    if cm and typeof(cm.GetMoveVector)=="function" then
        local ok, mv = pcall(function() return cm:GetMoveVector() end)
        if ok and typeof(mv)=="Vector3" and mv.Magnitude>0.05 then
            fwd = -mv.Z; str = mv.X
        end
    end
    -- physical fallback (mobile thumbstick sets this even without control module)
    if math.abs(fwd)<0.05 and math.abs(str)<0.05 then
        local ch = LP.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if hum and hum.MoveDirection.Magnitude>0.05 then
            local cam = WS.CurrentCamera
            if cam then
                local lv = cam.CFrame.LookVector
                local rv = cam.CFrame.RightVector
                local l2 = Vector3.new(lv.X,0,lv.Z)
                local r2 = Vector3.new(rv.X,0,rv.Z)
                if l2.Magnitude>0.001 and r2.Magnitude>0.001 then
                    fwd = hum.MoveDirection:Dot(l2.Unit)
                    str = hum.MoveDirection:Dot(r2.Unit)
                end
            end
        end
    end
    -- desktop held-key fallback only; do not use on mobile or we double-shoot
    if not IS_MOBILE and math.abs(fwd)<0.05 and math.abs(str)<0.05 then
        fwd  = FLY.held.forward - FLY.held.backward
        str  = FLY.held.right   - FLY.held.left
    end
    local jumpHeld = false
    pcall(function() jumpHeld = UIS:IsKeyDown(Enum.KeyCode.Space) end)
    if not jumpHeld and not (vert>0.1) then
        local downHeld = false
        pcall(function()
            downHeld = UIS:IsKeyDown(Enum.KeyCode.LeftShift)
                    or UIS:IsKeyDown(Enum.KeyCode.LeftControl)
        end)
        if downHeld then vert = -1 end
    else
        vert = 1
    end
    return fwd, str, vert
end

local function flyPlayAnim(animId, tpos)
    local ch = LP.Character; if not ch then return end
    local hum = ch:FindFirstChildOfClass("Humanoid"); if not hum then return end
    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then animator = Instance.new("Animator"); animator.Parent = hum end
    if FLY.animTrack then pcall(function() FLY.animTrack:Stop(0) end) end
    if FLY.animInst  then pcall(function() FLY.animInst:Destroy() end) end
    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://" .. tostring(animId)
    FLY.animInst = anim
    local ok, track = pcall(function() return animator:LoadAnimation(anim) end)
    if not ok or not track then return end
    pcall(function() track.Priority = Enum.AnimationPriority.Action4 end)
    pcall(function() track.Looped = true end)
    pcall(function() track:Play(0.1) end)
    pcall(function() track.TimePosition = tpos or 0; track:AdjustSpeed(0) end)
    FLY.animTrack = track
end

local function flyStopAnim()
    if FLY.animTrack then pcall(function() FLY.animTrack:Stop(0) end); FLY.animTrack=nil end
    if FLY.animInst  then pcall(function() FLY.animInst:Destroy() end); FLY.animInst=nil end
    FLY.fwdPose = false
end

local flyGravityOriginal = WS.Gravity

function _G.start4ktFly()
    if FLY.active then return end
    local ch = LP.Character; if not ch then return end
    local hum = ch:FindFirstChildOfClass("Humanoid")
    local root = ch:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end

    FLY.active = true
    _G.__4ktFlyActive = true
    flyGravityOriginal = WS.Gravity

    -- skip the "jump first" prelude on mobile — it desyncs the touch control module
    if not IS_MOBILE then
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
        task.wait(0.1)
        if not FLY.active then return end
    end

    pcall(function() WS.Gravity = 0 end)
    -- mobile: keep PlatformStand false so the thumbstick pipeline keeps working
    pcall(function() hum.PlatformStand = not IS_MOBILE end)
    pcall(function() hum.AutoRotate = false end)

    local animate = ch:FindFirstChild("Animate")
    if animate and not animate.Disabled then
        animate.Disabled = true
        FLY.wasAnimate = true
    end
    stopDefaultTracks(ch)

    flyPlayAnim(FLY_ANIM_REST, 4)

    local oldGyro = root:FindFirstChild("4ktFlyGyro");   if oldGyro then oldGyro:Destroy() end
    local oldVel  = root:FindFirstChild("4ktFlyVelocity"); if oldVel then oldVel:Destroy() end

    local gyro = Instance.new("BodyGyro")
    gyro.Name = "4ktFlyGyro"
    gyro.P = 90000
    gyro.MaxTorque = Vector3.new(9e9,9e9,9e9)
    gyro.CFrame = root.CFrame
    gyro.Parent = root
    FLY.gyro = gyro

    local vel = Instance.new("BodyVelocity")
    vel.Name = "4ktFlyVelocity"
    vel.MaxForce = Vector3.new(9e9,9e9,9e9)
    vel.Velocity = Vector3.zero
    vel.Parent = root
    FLY.vel = vel

    local smooth = Vector3.zero
    local yawGoal = root.CFrame

    local renderConn = RS.RenderStepped:Connect(function()
        if not FLY.active then return end
        local cam = WS.CurrentCamera
        local croot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not cam or not croot or not FLY.vel or not FLY.gyro then return end
        if not FLY.vel.Parent or not FLY.gyro.Parent then return end

        local fwd, str, vert = flyReadInput()
        local dir = cam.CFrame.LookVector*fwd + cam.CFrame.RightVector*str
        if vert ~= 0 then dir = dir + Vector3.new(0, vert, 0) end

        if fwd > 0.15 then
            if not FLY.fwdPose then FLY.fwdPose = true; flyPlayAnim(FLY_ANIM_FORWARD, 4.65) end
        elseif FLY.fwdPose then
            FLY.fwdPose = false; flyPlayAnim(FLY_ANIM_REST, 4)
        end

        local target
        if dir.Magnitude > 0.05 then
            target = dir.Unit * (tonumber(_G.sflySpeed) or 120)
        else
            -- idle: hold still, zero vertical drift
            target = Vector3.zero
        end
        smooth = smooth:Lerp(target, 0.25)
        FLY.vel.Velocity = smooth

        -- mobile: keep movement pipeline alive by zeroing PlatformStand every frame
        if IS_MOBILE then
            local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then hum.PlatformStand = false end
        end

        -- orientation:
        --   moving  → full 90° superman: head along path, body horizontal (ref pose)
        --   idle    → upright, yaw follows camera
        local orient
        if smooth.Magnitude > 4 then
            local headDir = smooth.Unit
            -- right axis stable against world up (or camera right if climbing/diving straight)
            local worldUp = Vector3.new(0, 1, 0)
            local right = headDir:Cross(worldUp)
            if right.Magnitude < 0.08 then
                right = headDir:Cross(cam.CFrame.RightVector)
            end
            if right.Magnitude < 1e-4 then
                right = Vector3.new(1, 0, 0)
            end
            right = right.Unit
            -- fromMatrix(pos, right, up): Up = head → head points along flight (90° body)
            -- Look ends up belly-toward-ground when flying level
            orient = CFrame.fromMatrix(croot.Position, right, headDir)
        else
            local look = cam.CFrame.LookVector
            local flat = Vector3.new(look.X, 0, look.Z)
            if flat.Magnitude > 0.001 then
                orient = CFrame.lookAt(croot.Position, croot.Position + flat.Unit)
            else
                orient = CFrame.new(croot.Position) * (croot.CFrame - croot.CFrame.Position)
            end
        end
        yawGoal = orient
        FLY.gyro.CFrame = FLY.gyro.CFrame:Lerp(yawGoal, 0.28)
    end)
    table.insert(FLY.conns, renderConn)

    local jumpConn = UIS.JumpRequest:Connect(function() end)
    table.insert(FLY.conns, jumpConn)

    -- key handlers only matter on desktop; harmless on mobile
    local keyBegan = UIS.InputBegan:Connect(function(i, gpe)
        if gpe or not FLY.active then return end
        local k = i.KeyCode
        if k==Enum.KeyCode.W then FLY.held.forward=1
        elseif k==Enum.KeyCode.S then FLY.held.backward=1
        elseif k==Enum.KeyCode.A then FLY.held.left=1
        elseif k==Enum.KeyCode.D then FLY.held.right=1 end
    end)
    table.insert(FLY.conns, keyBegan)

    local keyEnded = UIS.InputEnded:Connect(function(i)
        local k = i.KeyCode
        if k==Enum.KeyCode.W then FLY.held.forward=0
        elseif k==Enum.KeyCode.S then FLY.held.backward=0
        elseif k==Enum.KeyCode.A then FLY.held.left=0
        elseif k==Enum.KeyCode.D then FLY.held.right=0 end
    end)
    table.insert(FLY.conns, keyEnded)
end

function _G.stop4ktFly()
    if not FLY.active then return end
    FLY.active = false
    _G.__4ktFlyActive = false
    -- landing hits a velocity spike and the saved ground spot is far behind: hold the safety checks for a few seconds
    pcall(function() _G.__4ktResetSafety(nil, 3.0) end)

    pcall(function() WS.Gravity = flyGravityOriginal end)

    local ch = LP.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    local root = ch and ch:FindFirstChild("HumanoidRootPart")

    -- kill movers first so nothing fights the restore
    if root then
        local g = root:FindFirstChild("4ktFlyGyro"); if g then g:Destroy() end
        local v = root:FindFirstChild("4ktFlyVelocity"); if v then v:Destroy() end
        pcall(function()
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end)
    end
    FLY.gyro, FLY.vel = nil, nil

    flyStopAnim()

    for _,c in ipairs(FLY.conns) do pcall(function() c:Disconnect() end) end
    FLY.conns = {}

    -- restore rotation + stance so shiftlock / camera-follow works again
    -- AutoRotate was left false and is what kills mobile shiftlock after fly
    if hum then
        pcall(function()
            hum.PlatformStand = false
            hum.Sit = false
            hum.AutoRotate = true
        end)
    end

    if FLY.wasAnimate and ch then
        local animate = ch:FindFirstChild("Animate")
        if animate then animate.Disabled = false end
        FLY.wasAnimate = false
    end

    FLY.held = {forward=0,backward=0,left=0,right=0}
    FLY.fwdPose = false
    FLY.controlMod = nil  -- force re-resolve next fly so control module is fresh

    if hum then
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
        task.defer(function()
            if not hum or not hum.Parent then return end
            pcall(function()
                hum.AutoRotate = true
                hum.PlatformStand = false
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end)
            -- one-frame nudge: align yaw to camera so shiftlock doesn't start facing wrong
            if IS_MOBILE and root and root.Parent then
                local cam = WS.CurrentCamera
                if cam then
                    local look = cam.CFrame.LookVector
                    local flat = Vector3.new(look.X, 0, look.Z)
                    if flat.Magnitude > 0.001 then
                        local pos = root.Position
                        pcall(function()
                            root.CFrame = CFrame.lookAt(pos, pos + flat.Unit)
                        end)
                    end
                end
            end
        end)
    end
end

function _G.toggle4ktFly()
    if FLY.active then _G.stop4ktFly() else _G.start4ktFly() end
end
end)()

-- ONE CLICK LOUD (Mic Up) — shared apply
local OCL_PRESET = {
    -- Mic Up LOUD v3.1 (from loud capture, incl. WetLevel)
    { name="chorus", props={ {"Rate",0}, {"Mix",1}, {"Depth",1} } },
    { name="distortion", props={ {"Level",1} } },
    { name="equalier", props={ {"LowGain",10}, {"MidGain",10}, {"HighGain",10}, {"MidRange",{min=20000,max=20000}} } },
    { name="flter", props={ {"FilterType",0}, {"Gain",30}, {"Q",0.1} } },
    { name="reverb", props={
        {"DecayTime",0.1}, {"Density",1}, {"DecayRatio",1}, {"Diffusion",0},
        {"DryLevel",20}, {"WetLevel",20},
        {"EarlyDelayTime",0}, {"HighCutFrequency",20000},
        {"LateDelayTime",0.1}, {"LowShelfFrequency",20000}, {"LowShelfGain",12},
        {"ReferenceFrequency",20000},
    }},
}
local function oclApply()
    local addEv = RPS:FindFirstChild("event_effect_add")
    local propEv = RPS:FindFirstChild("event_effect_property")
    if not addEv or not propEv then
        return false, "remotes missing (Mic Up only)"
    end
    local applied = {}
    for _, fx in ipairs(OCL_PRESET) do
        local okAdd = pcall(function() addEv:FireServer(fx.name) end)
        if not okAdd then
            table.insert(applied, fx.name..":add_fail")
        else
            task.wait(0.05)
            local okAll = true
            for _, p in ipairs(fx.props) do
                local ok = pcall(function() propEv:FireServer(fx.name, p[1], p[2]) end)
                if not ok then okAll = false end
                task.wait(0.02)
            end
            table.insert(applied, fx.name..(okAll and ":ok" or ":partial"))
        end
        task.wait(0.06)
    end
    return true, table.concat(applied, ", ")
end
_G.__4ktOclApply = oclApply

LP.CharacterAdded:Connect(function()
    if FLY.active then _G.stop4ktFly() end
end)

-- ZEN REANIMATIONS HUB (embedded, core untouched, scoped for register limit)
;(function()
--[[
================================================================================
  CHUNK 5: ZEN REANIMATIONS HUB, CUSTOM KEYFRAME PLAYER, STATE ANIMATIONS,
           BANG REANIM LOCK, SPEED CONTROLLER, LIMB HIDER & KEYBINDS
  Deobfuscated & Reconstructed from Tesla Deo (root.73.124 .. root.75)
  100% Validated Executable Roblox Luau Script (Standalone + Hub-Embeddable)
================================================================================
]]

local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local RunService       = game:GetService("RunService")
local HttpService      = game:GetService("HttpService")
local Players          = game:GetService("Players")
local LocalPlayer      = Players.LocalPlayer

-- Optional host hooks when running alongside Chunks 1-4 (with safe standalone fallbacks)
local function safeRestoreCollisions()
    if type(_G.restoreCollisions) == "function" then
        pcall(_G.restoreCollisions)
    end
end

local function safeStopAntiFling()
    if type(_G.stopAntiFling) == "function" then
        pcall(_G.stopAntiFling)
    end
end

local function safeResetVelocityHooks()
    if type(_G.resetVelocityHooks) == "function" then
        pcall(_G.resetVelocityHooks)
    end
end

local function safeSyncPhysicsStep(myRoot, targetRoot)
    if type(_G.syncBangPhysics) == "function" then
        pcall(_G.syncBangPhysics, myRoot, targetRoot)
    elseif myRoot and myRoot.Parent then
        for _, part in ipairs(myRoot.Parent:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end

-- MAIN BUILDER: buildAngoorReanimTab(hostContainer)
-- Exact reconstruction of root.73.124 and all 84 child closures (root.73.124.0 .. 84)
local buildAngoorReanimTab
buildAngoorReanimTab = function(hostContainer)
    _G.buildAngoorReanimTab = buildAngoorReanimTab

    -- If executed standalone without a parent container, create a draggable ScreenGui host window
    local createdStandaloneGui = false
    if not hostContainer then
        local guiParent = nil
        pcall(function() guiParent = (gethui and gethui()) or CoreGui end)
        if not guiParent then
            guiParent = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
        end
        if not guiParent then return end

        local existingGui = guiParent:FindFirstChild("AngoorZenReanimStandalone")
        if existingGui then
            existingGui:Destroy()
        end

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "AngoorZenReanimStandalone"
        screenGui.ResetOnSpawn = false
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.Parent = guiParent

        local standaloneHost = Instance.new("Frame")
        standaloneHost.Name = "ZenStandaloneHost"
        standaloneHost.Size = UDim2.new(0, 380, 0, 460)
        standaloneHost.Position = UDim2.new(0.5, -190, 0.5, -230)
        standaloneHost.BackgroundTransparency = 1
        standaloneHost.Parent = screenGui

        hostContainer = standaloneHost
        createdStandaloneGui = true
    end

    -- Theme palette (root.73.124 @ PC 87..314)
    local Theme = {
        bg           = C.glassBg,
        bgCard       = C.glassTile,
        surface      = C.glassTile,
        surfaceHover = C.glassInput,
        input        = C.glassInput,
        accent       = C.accent,
        accentDim    = C.accentDim or C.accentD or C.accent,
        accentGlow   = C.accent,
        danger       = C.danger,
        dangerDim    = Color3.fromRGB(160, 50, 50),
        dangerHover  = Color3.fromRGB(50, 20, 20),
        success      = C.good or C.gd,
        warning      = C.warn or C.wn,
        text         = C.text,
        textMuted    = C.text2,
        textDim      = C.text3,
        divider      = C.stroke,
        border       = C.stroke,
        green        = C.good or Color3.fromRGB(80, 220, 140),
        font         = C.font or Enum.Font.GothamMedium,
    }
    local function pullThemeFromHub()
        Theme.bg = C.glassBg
        Theme.bgCard = C.glassTile
        Theme.surface = C.glassTile
        Theme.surfaceHover = C.glassInput
        Theme.input = C.glassInput
        Theme.accent = C.accent
        Theme.accentDim = C.accentDim or C.accent
        Theme.accentGlow = C.accent
        Theme.text = C.text
        Theme.textMuted = C.text2
        Theme.textDim = C.text3
        Theme.divider = C.stroke
        Theme.border = C.stroke
        Theme.font = C.font or Enum.Font.GothamMedium
        Theme.success = C.good
        Theme.green = C.good
        Theme.warning = C.warn
        Theme.danger = C.danger
    end
    local function retintReanimEmbed()
        pullThemeFromHub()
        local embed = _G.__4ktReanimEmbed
        if not (embed and embed.Parent) then
            embed = nil
            pcall(function()
                if hostContainer then embed = hostContainer:FindFirstChild("ZenReanimEmbed") end
            end)
        end
        if not embed then
            pcall(function()
                local pg = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
                if pg then
                    for _,d in ipairs(pg:GetDescendants()) do
                        if d.Name == "ZenReanimEmbed" then embed = d; break end
                    end
                end
            end)
        end
        if not embed then
            pcall(function()
                local cg = game:GetService("CoreGui")
                for _,d in ipairs(cg:GetDescendants()) do
                    if d.Name == "ZenReanimEmbed" then embed = d; break end
                end
            end)
        end
        if not embed then return end
        _G.__4ktReanimEmbed = embed
        local font = C.font or Theme.font or Enum.Font.GothamMedium
        local face = currentFontFace or C.fontFace or fontFaceFrom(font, THEME_FACE_HINTS[currentThemeName])
        Theme.font = font
        pcall(function()
            embed.BackgroundColor3 = Theme.bg
            local st = embed:FindFirstChildOfClass("UIStroke")
            if st then st.Color = Theme.accent end
        end)
        for _,d in ipairs(embed:GetDescendants()) do
            pcall(function()
                if d:IsA("TextBox") then
                    d.BackgroundColor3 = Theme.input
                    d.TextColor3 = Theme.text
                    d.PlaceholderColor3 = Theme.textMuted
                    applyTextFont(d, font, face)
                elseif d:IsA("TextButton") then
                    local selected = d.TextColor3.R < 0.2 and d.BackgroundTransparency < 0.25
                    if selected then
                        d.BackgroundColor3 = Theme.accent
                        d.TextColor3 = Color3.fromRGB(8,8,12)
                    else
                        if d.BackgroundTransparency <= 0.35 then
                            d.BackgroundColor3 = Theme.surface
                        end
                        if d.TextColor3.R > 0.5 then d.TextColor3 = Theme.text
                        elseif d.TextColor3.R > 0.3 then d.TextColor3 = Theme.textMuted end
                    end
                    applyTextFont(d, font, face)
                    local s = d:FindFirstChildOfClass("UIStroke")
                    if s then s.Color = selected and Theme.accent or Theme.border end
                elseif d:IsA("TextLabel") then
                    local tc = d.TextColor3
                    if tc.R > 0.7 then d.TextColor3 = Theme.text
                    elseif tc.R > 0.4 then d.TextColor3 = Theme.textMuted
                    elseif tc.R > 0.25 then d.TextColor3 = Theme.textDim end
                    applyTextFont(d, font, face)
                elseif d:IsA("Frame") or d:IsA("ScrollingFrame") then
                    if d:IsA("ScrollingFrame") then d.ScrollBarImageColor3 = Theme.accent end
                    local bc = d.BackgroundColor3
                    if d.BackgroundTransparency <= 0.3 and bc.R < 0.3 and bc.G < 0.3 then
                        d.BackgroundColor3 = Theme.bgCard
                    end
                    local s = d:FindFirstChildOfClass("UIStroke")
                    if s and s.Thickness <= 2 then s.Color = Theme.border end
                end
            end)
        end
    end
    _G.__4ktRetintReanim = retintReanimEmbed

    -- Helper root.73.124.0: Add UICorner
    local function addCorner(inst, radiusOffset)
        local corner = Instance.new("UICorner", inst)
        corner.CornerRadius = UDim.new(0, radiusOffset or 8)
        return corner
    end

    -- Helper root.73.124.1: Add UIStroke
    local function addStroke(inst, color, thickness, transparency)
        local stroke = Instance.new("UIStroke", inst)
        stroke.Color = color or Theme.accent
        stroke.Thickness = thickness or 1
        stroke.Transparency = transparency or 0.6
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        return stroke
    end

    -- Helper root.73.124.2: Play Tween
    local function playTween(inst, props, duration, easingStyle, easingDir)
        local info = TweenInfo.new(
            duration or 0.2,
            easingStyle or Enum.EasingStyle.Quad,
            easingDir or Enum.EasingDirection.Out
        )
        local tw = TweenService:Create(inst, info, props)
        tw:Play()
        return tw
    end

    -- Helper root.73.124.3: Load Reanimation Module (Local cache -> Backup GitHub -> Primary GitHub -> Safe Fallback)
    local function loadReanimModule()
        if type(isfile) == "function" and type(readfile) == "function" then
            local okFile, exists = pcall(isfile, "angoorreanim_module.lua")
            if okFile and exists then
                local okRead, content = pcall(readfile, "angoorreanim_module.lua")
                if okRead and type(content) == "string" and #content > 50 then
                    local fn = loadstring(content)
                    if fn then
                        local okRun, api = pcall(fn)
                        if okRun and type(api) == "table" then
                            return api
                        end
                    end
                end
            end
        end

        local urls = {
            "https://raw.githubusercontent.com/teslapapa50-source/Module/refs/heads/main/Module",
            "https://raw.githubusercontent.com/horizen-rblx/reanimsource/main/module.lua",
        }
        for _, url in ipairs(urls) do
            local okHttp, src = pcall(function()
                return game:HttpGet(url)
            end)
            if okHttp and type(src) == "string" and #src > 50 then
                local fn = loadstring(src)
                if fn then
                    if type(writefile) == "function" then
                        pcall(writefile, "angoorreanim_module.lua", src)
                    end
                    local okRun, api = pcall(fn)
                    if okRun and type(api) == "table" then
                        return api
                    end
                end
            end
        end

        -- Safe fallback API table so UI never crashes if offline or module host is unreachable
        local fallbackReanimated = false
        local playListeners = {}
        local stopListeners = {}
        local currentSpeed = 1.0
        return {
            _isFallback = true,
            is_reanimated = function()
                return fallbackReanimated
            end,
            reanimate = function(state)
                if state == nil then
                    fallbackReanimated = not fallbackReanimated
                else
                    fallbackReanimated = (state == true)
                end
                return true
            end,
            play_animation = function(animPath, spd)
                currentSpeed = spd or currentSpeed
                for _, cb in ipairs(playListeners) do
                    pcall(cb, animPath)
                end
                return true
            end,
            stop_animation = function()
                for _, cb in ipairs(stopListeners) do
                    pcall(cb)
                end
                return true
            end,
            preload_animation = function(_) end,
            set_animation_speed = function(spd)
                currentSpeed = spd or 1.0
            end,
            on_animation_play = function(cb)
                if type(cb) == "function" then
                    table.insert(playListeners, cb)
                end
            end,
            on_animation_stop = function(cb)
                if type(cb) == "function" then
                    table.insert(stopListeners, cb)
                end
            end,
            get_clone = function()
                return LocalPlayer and LocalPlayer.Character
            end,
            get_real_character = function()
                return LocalPlayer and LocalPlayer.Character
            end,
        }
    end

    local zenApi = _G._AngoorZenApi
    if zenApi and type(zenApi.reanimate) ~= "function" then
        _G._AngoorZenApi = nil
        zenApi = nil
    end
    if not zenApi then
        local okMod, modRes = pcall(loadReanimModule)
        if okMod and type(modRes) == "table" then
            zenApi = modRes
            _G._AngoorZenApi = zenApi
        else
            warn("Zen Reanimations: Failed to load module.lua. Error: " .. tostring(modRes))
            return
        end
    end

    -- Animation Repository & Cache Configuration (root.73.124 @ PC 8295..8365)
    local allAnimations = type(_G._AngoorZenAnims) == "table" and _G._AngoorZenAnims or {}
    local GITHUB_TREE_URL  = "https://api.github.com/repos/teslapapa50-source/Animations/git/trees/main?recursive=1"
    local RAW_ANIMS_BASE   = "https://raw.githubusercontent.com/teslapapa50-source/Animations/main/"
    local ANIMS_CACHE_FILE = "angoorreanim_anims.json"
    local CONFIG_FILE      = "angoorreanim.json"

    -- Forward declarations for UI refresh functions
    local populateList
    local updateNowPlayingUI
    local refreshBindsTab
    local syncLimbsUIFromState
    local stopBang

    -- Helper root.73.124.4: Build URL-encoded raw GitHub animation URL
    local function buildRawAnimUrl(relPath)
        local s = tostring(relPath or "")
        local encoded = s:gsub("([^%w%-%._~/])", function(ch)
            return string.format("%%%02X", string.byte(ch))
        end)
        return RAW_ANIMS_BASE .. encoded
    end

    -- Helper root.73.124.5: Sort animations alphabetically & store in _G._AngoorZenAnims
    local function setSortedAnimations(list)
        if type(list) ~= "table" then return end
        table.sort(list, function(a, b)
            local na = tostring(a and a.name or ""):lower()
            local nb = tostring(b and b.name or ""):lower()
            return na < nb
        end)
        allAnimations = list
        _G._AngoorZenAnims = list
    end

    -- Helper root.73.124.6: Parse cached animations JSON string
    local function loadCachedAnimsJson(jsonStr)
        if type(jsonStr) ~= "string" or #jsonStr < 5 then
            return false
        end
        if jsonStr:sub(1, 3) == "\239\187\191" then
            jsonStr = jsonStr:sub(4)
        end
        local ok, decoded = pcall(function()
            return HttpService:JSONDecode(jsonStr)
        end)
        if not ok or type(decoded) ~= "table" then
            return false
        end
        local parsed = {}
        for _, item in ipairs(decoded) do
            if type(item) == "table" and item.name and item.path then
                table.insert(parsed, {
                    name     = item.name,
                    path     = item.path,
                    category = item.category or "Reanims",
                    isCustom = (item.isCustom == true),
                })
            end
        end
        if #parsed == 0 then
            return false
        end
        setSortedAnimations(parsed)
        return true
    end

    -- Helper root.73.124.7: Parse GitHub Git Tree API JSON response
    local function parseGitHubTreeJson(jsonStr)
        if type(jsonStr) ~= "string" or #jsonStr < 10 then
            return nil
        end
        local ok, decoded = pcall(function()
            return HttpService:JSONDecode(jsonStr)
        end)
        if not ok or type(decoded) ~= "table" or type(decoded.tree) ~= "table" then
            return nil
        end
        local list = {}
        for _, entry in ipairs(decoded.tree) do
            if type(entry) == "table" and entry.type == "blob" and entry.path then
                local p = tostring(entry.path)
                local lowerP = p:lower()
                if not p:find("/") and (lowerP:sub(-4) == ".lua" or lowerP:sub(-5) == ".luau") then
                    local cleanName = p:gsub("%.luau$", ""):gsub("%.lua$", "")
                    if cleanName ~= "" then
                        table.insert(list, {
                            name     = cleanName,
                            path     = buildRawAnimUrl(p),
                            category = "Reanims",
                        })
                    end
                end
            end
        end
        if #list == 0 then
            return nil
        end
        return list
    end

    -- Persistent User Config State (root.73.124 @ PC 7968..8003)
    local savedConfig = {
        favs        = {},
        binds       = {},
        states      = {},
        speed       = 1,
        speedBinds  = {},
        customAnims = {},
        hiddenLimbs = {},
    }

    -- Helper root.73.124.8: Merge customAnims from savedConfig into allAnimations
    local function mergeSavedCustomAnims()
        if not savedConfig or not savedConfig.customAnims then return end
        local existing = {}
        for _, item in ipairs(allAnimations) do
            if item and item.name then
                existing[tostring(item.name)] = true
            end
        end
        for _, custom in ipairs(savedConfig.customAnims) do
            if custom and custom.name and not existing[custom.name] then
                table.insert(allAnimations, {
                    name     = custom.name,
                    path     = custom.script,
                    category = "Custom",
                    isCustom = true,
                })
                existing[custom.name] = true
            end
        end
        setSortedAnimations(allAnimations)
    end

    -- Helper root.73.124.9: Save non-custom Reanims list to angoorreanim_anims.json
    local function saveAnimsCacheToFile()
        if type(writefile) ~= "function" then return end
        local toSave = {}
        for _, item in ipairs(allAnimations) do
            if not item.isCustom then
                table.insert(toSave, {
                    name     = item.name,
                    path     = item.path,
                    category = item.category or "Reanims",
                })
            end
        end
        pcall(function()
            writefile(ANIMS_CACHE_FILE, HttpService:JSONEncode(toSave))
        end)
    end

    -- Helper root.73.124.10: Fetch animations tree from GitHub in background
    local function fetchGitHubAnimationsAsync()
        local ok, res = pcall(function()
            return game:HttpGet(GITHUB_TREE_URL)
        end)
        if not ok or type(res) ~= "string" then
            warn("[ANGOOR] Animations repo scan failed: " .. tostring(res))
            return
        end
        local parsed = parseGitHubTreeJson(res)
        if not parsed then
            warn("[ANGOOR] Animations repo tree empty/invalid")
            return
        end
        setSortedAnimations(parsed)
        mergeSavedCustomAnims()
        saveAnimsCacheToFile()
        if type(populateList) == "function" then
            pcall(populateList)
        end
        print("[ANGOOR] loaded " .. tostring(#allAnimations) .. " animations from GitHub Animations repo")
    end

    -- Load cached animations & launch background GitHub refresh
    if #allAnimations == 0 then
        if type(isfile) == "function" and type(readfile) == "function" then
            local okExists, exists = pcall(isfile, ANIMS_CACHE_FILE)
            if okExists and exists then
                local okRead, rawJson = pcall(readfile, ANIMS_CACHE_FILE)
                if okRead then
                    loadCachedAnimsJson(rawJson)
                end
            end
        end
        task.spawn(fetchGitHubAnimationsAsync)
    end

    -- Helper root.73.124.11: Load user config from angoorreanim.json
    if type(isfile) == "function" and type(readfile) == "function" then
        local okExists, exists = pcall(isfile, CONFIG_FILE)
        if okExists and exists then
            pcall(function()
                local raw = readfile(CONFIG_FILE)
                local decoded = HttpService:JSONDecode(raw)
                if type(decoded) == "table" then
                    if type(decoded.favs) == "table" then savedConfig.favs = decoded.favs end
                    if type(decoded.binds) == "table" then savedConfig.binds = decoded.binds end
                    if type(decoded.states) == "table" then savedConfig.states = decoded.states end
                    if decoded.speed then savedConfig.speed = tonumber(decoded.speed) or 1 end
                    if type(decoded.speedBinds) == "table" then savedConfig.speedBinds = decoded.speedBinds end
                    if type(decoded.customAnims) == "table" then savedConfig.customAnims = decoded.customAnims end
                    if type(decoded.hiddenLimbs) == "table" then savedConfig.hiddenLimbs = decoded.hiddenLimbs end
                end
            end)
        end
    end

    if type(_G.hiddenBodyParts) ~= "table" then
        _G.hiddenBodyParts = {}
    end
    if type(savedConfig.hiddenLimbs) == "table" then
        for partName, isHidden in pairs(savedConfig.hiddenLimbs) do
            if isHidden then
                _G.hiddenBodyParts[partName] = true
            end
        end
    end

    if type(savedConfig.customAnims) == "table" and #savedConfig.customAnims > 0 then
        mergeSavedCustomAnims()
    end

    -- Helper root.73.124.13: Global refresh hook _G._AngoorZenRefreshList
    _G._AngoorZenRefreshList = function()
        mergeSavedCustomAnims()
        if type(populateList) == "function" then
            pcall(populateList)
        end
    end

    -- Helper root.73.124.14: Save user config to angoorreanim.json
    local function saveConfig()
        if type(writefile) ~= "function" then return end
        pcall(function()
            writefile(CONFIG_FILE, HttpService:JSONEncode(savedConfig))
        end)
    end

    -- Helper root.73.124.15: Preload up to 12 favorite animations in background
    task.spawn(function()
        task.wait(2)
        if not zenApi or type(zenApi.preload_animation) ~= "function" then return end
        local favs = savedConfig.favs or {}
        local count = 0
        for favName, isFav in pairs(favs) do
            if isFav then
                if count >= 12 then break end
                for _, item in ipairs(allAnimations) do
                    if item.name == favName and type(item.path) == "string" and item.path:sub(1, 4) == "http" then
                        pcall(zenApi.preload_animation, item.path)
                        count = count + 1
                        task.wait(0.35)
                        break
                    end
                end
            end
        end
    end)

    -- Playback & Tab State Variables
    local currentSpeed    = tonumber(savedConfig.speed) or 1
    local nowPlayingName  = nil
    local isPlayingManual = false
    local activeSubTab    = "Fun"
    local listShowCount   = 100

    -- If ZenReanimEmbed already exists in hostContainer, just make it visible
    local existingEmbed = hostContainer:FindFirstChild("ZenReanimEmbed")
    if existingEmbed then
        existingEmbed.Visible = true
        return
    end

    -- UI CONSTRUCTION: ZenReanimEmbed (root.73.124 @ PC 5261..6610)
    local embedFrame = Instance.new("Frame")
    embedFrame.Name = "ZenReanimEmbed"
    _G.__4ktReanimEmbed = embedFrame
    embedFrame.Size = UDim2.fromScale(1, 1)
    embedFrame.Position = UDim2.new(0, 0, 0, 0)
    embedFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    embedFrame.BorderSizePixel = 0
    embedFrame.ClipsDescendants = true
    embedFrame.Parent = hostContainer
    addCorner(embedFrame, 14)

    local bgGrad = Instance.new("UIGradient", embedFrame)
    bgGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 24, 24)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 8, 8)),
    })
    bgGrad.Rotation = 90

    local mainStroke = addStroke(embedFrame, Theme.accent, 1.5, 0)
    local strokeGrad = Instance.new("UIGradient", mainStroke)
    strokeGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.6),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(0.8, 0.6),
        NumberSequenceKeypoint.new(1, 1),
    })
    strokeGrad.Rotation = 45

    -- Header Bar
    local headerBar = Instance.new("Frame")
    headerBar.Size = UDim2.new(1, 0, 0, 44)
    headerBar.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
    headerBar.BorderSizePixel = 0
    headerBar.ZIndex = 20
    headerBar.Parent = embedFrame
    addCorner(headerBar, 14)

    local headerDivider = Instance.new("Frame")
    headerDivider.Size = UDim2.new(1, 0, 0, 1)
    headerDivider.Position = UDim2.new(0, 0, 1, -1)
    headerDivider.BackgroundColor3 = Theme.divider
    headerDivider.BorderSizePixel = 0
    headerDivider.ZIndex = 20
    headerDivider.Parent = headerBar

    local reanimHeaderTitle = Instance.new("TextLabel")
    reanimHeaderTitle.Size = UDim2.new(0, 160, 0, 26)
    reanimHeaderTitle.Position = UDim2.new(0, 12, 0.5, -13)
    reanimHeaderTitle.BackgroundTransparency = 1
    reanimHeaderTitle.Text = "Reanim"
    reanimHeaderTitle.TextColor3 = Theme.text
    reanimHeaderTitle.Font = Enum.Font.GothamBlack
    reanimHeaderTitle.TextSize = 13
    reanimHeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
    reanimHeaderTitle.ZIndex = 21
    reanimHeaderTitle.Parent = headerBar

    local reanimToggleBtn = Instance.new("TextButton")
    reanimToggleBtn.Size = UDim2.new(0, 118, 0, 26)
    reanimToggleBtn.Position = UDim2.new(1, -128, 0.5, -13)
    reanimToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    reanimToggleBtn.Text = "Enable Reanim"
    reanimToggleBtn.TextColor3 = Theme.text
    reanimToggleBtn.Font = Enum.Font.GothamBold
    reanimToggleBtn.TextSize = 10
    reanimToggleBtn.ZIndex = 21
    reanimToggleBtn.Parent = headerBar
    addCorner(reanimToggleBtn, 100)
    local reanimBtnStroke = addStroke(reanimToggleBtn, Theme.border, 1, 0.2)

    -- Closure root.73.124.17: Update Enable/Disable Reanim button appearance
    local function updateReanimBtnVisual()
        if not zenApi then
            reanimToggleBtn.Text = "Module missing"
            return
        end
        local isReanim = false
        pcall(function()
            isReanim = zenApi.is_reanimated()
        end)
        if isReanim then
            reanimToggleBtn.Text = "Disable Reanim"
            reanimToggleBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
            reanimToggleBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            reanimBtnStroke.Color = Color3.fromRGB(160, 160, 160)
            reanimBtnStroke.Transparency = 0.2
        else
            reanimToggleBtn.Text = "Enable Reanim"
            reanimToggleBtn.TextColor3 = Theme.text
            reanimToggleBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
            reanimBtnStroke.Color = Theme.border
            reanimBtnStroke.Transparency = 0.4
        end
    end

    -- Closure root.73.124.18: Toggle Reanimation on click
    reanimToggleBtn.MouseButton1Click:Connect(function()
        if not zenApi or type(zenApi.reanimate) ~= "function" then
            pcall(function()
                zenApi = loadReanimModule()
                _G._AngoorZenApi = zenApi
            end)
            if not zenApi or type(zenApi.reanimate) ~= "function" then
                reanimToggleBtn.Text = "Module missing"
                warn("Zen Reanimations: module API not loaded")
                return
            end
        end
        local currentlyReanimated = false
        pcall(function()
            currentlyReanimated = zenApi.is_reanimated()
        end)
        local targetState = not currentlyReanimated
        reanimToggleBtn.Text = targetState and "Reanimating..." or "Disabling..."
        reanimToggleBtn.TextColor3 = Theme.textMuted
        task.spawn(function()
            if not targetState and type(stopBang) == "function" then
                pcall(stopBang)
            end
            local okCall, errMsg = pcall(function()
                return zenApi.reanimate(targetState)
            end)
            if not okCall then
                warn("Zen Reanimations crash:", errMsg)
                reanimToggleBtn.Text = "Reanim error"
                task.wait(1.2)
                updateReanimBtnVisual()
                return
            end
            if type(errMsg) == "string" and errMsg ~= "Already reanimated." and errMsg ~= "" then
                warn("Zen Reanimations:", errMsg)
            end
            updateReanimBtnVisual()
            if not targetState then
                isPlayingManual = false
                if type(updateNowPlayingUI) == "function" then
                    pcall(updateNowPlayingUI, nil)
                end
                if type(stopBang) == "function" then
                    pcall(stopBang)
                end
            end
        end)
    end)

    -- Body Container
    local bodyContainer = Instance.new("Frame")
    bodyContainer.Name = "BodyContainer"
    bodyContainer.Size = UDim2.new(1, 0, 1, -48)
    bodyContainer.Position = UDim2.new(0, 0, 0, 48)
    bodyContainer.BackgroundTransparency = 1
    bodyContainer.ClipsDescendants = true
    bodyContainer.Parent = embedFrame

    local stateAssignModal = nil
    local addCustomModal   = nil

    -- Closure root.73.124.20 & 21: drag ONLY in standalone window — never when hosted inside 4kt
    -- (dragging embedFrame inside the panel made the reanim page "get lost")
    if createdStandaloneGui then
        local draggingHeader = false
        local dragStartPos   = nil
        local frameStartPos  = nil
        local dragTarget     = hostContainer

        headerBar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                draggingHeader = true
                dragStartPos = input.Position
                frameStartPos = dragTarget.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        draggingHeader = false
                    end
                end)
            end
        end)

        headerBar.InputChanged:Connect(function(input)
            if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and draggingHeader and dragStartPos and frameStartPos then
                local delta = input.Position - dragStartPos
                dragTarget.Position = UDim2.new(
                    frameStartPos.X.Scale,
                    frameStartPos.X.Offset + delta.X,
                    frameStartPos.Y.Scale,
                    frameStartPos.Y.Offset + delta.Y
                )
            end
        end)
    else
        -- pinned inside host: force fill + no offset so scrollers stay stable
        embedFrame.Position = UDim2.new(0, 0, 0, 0)
        embedFrame.Size = UDim2.fromScale(1, 1)
        embedFrame.AnchorPoint = Vector2.new(0, 0)
    end

    -- SUB-TAB BAR: Fun, Bang, Favs, Custom, Binds, States, Speed, Limbs
    local SUB_TABS = { "Fun", "Bang", "Favs", "Binds", "Speed", "Limbs" }
    local subTabButtons = {}
    local switchSubTab

    local subTabBar = Instance.new("Frame")
    subTabBar.Name = "SubTabBar"
    subTabBar.Size = UDim2.new(1, -20, 0, 34)
    subTabBar.Position = UDim2.new(0, 10, 0, 8)
    subTabBar.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
    subTabBar.BackgroundTransparency = 0.2
    subTabBar.BorderSizePixel = 0
    subTabBar.ClipsDescendants = true
    subTabBar.Parent = bodyContainer
    addCorner(subTabBar, 100)

    local tabBarStroke = addStroke(subTabBar, Theme.accent, 1.2, 0)
    local tabBarStrokeGrad = Instance.new("UIGradient", tabBarStroke)
    tabBarStrokeGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.4, 1),
        NumberSequenceKeypoint.new(0.5, 0.2),
        NumberSequenceKeypoint.new(0.6, 1),
        NumberSequenceKeypoint.new(1, 1),
    })
    tabBarStrokeGrad.Rotation = 0

    -- Closure root.73.124.22: Rotating shimmer on SubTabBar stroke
    task.spawn(function()
        local tw = TweenService:Create(
            tabBarStrokeGrad,
            TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
            { Rotation = 360 }
        )
        tw:Play()
    end)

    local tabBarBgGrad = Instance.new("UIGradient", subTabBar)
    tabBarBgGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(36, 36, 44)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 18, 22)),
    })
    tabBarBgGrad.Rotation = 45

    local tabScroll = Instance.new("ScrollingFrame")
    tabScroll.Size = UDim2.new(1, -8, 1, -6)
    tabScroll.Position = UDim2.new(0, 4, 0, 3)
    tabScroll.BackgroundTransparency = 1
    tabScroll.BorderSizePixel = 0
    tabScroll.ScrollBarThickness = 3
    tabScroll.ScrollBarImageColor3 = Theme.accent
    tabScroll.ScrollBarImageTransparency = 0.3
    tabScroll.ScrollingDirection = Enum.ScrollingDirection.X
    tabScroll.ElasticBehavior = Enum.ElasticBehavior.Always
    tabScroll.ScrollingEnabled = true
    pcall(function()
        tabScroll.AutomaticCanvasSize = Enum.AutomaticSize.None
    end)
    tabScroll.Parent = subTabBar

    local tabListLayout = Instance.new("UIListLayout")
    tabListLayout.FillDirection = Enum.FillDirection.Horizontal
    tabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    tabListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    tabListLayout.Padding = UDim.new(0, 6)
    tabListLayout.Parent = tabScroll

    -- Closure root.73.124.24: Update horizontal tab scroll canvas width
    local function updateTabBarCanvasSize()
        local totalW = 0
        for _, child in ipairs(tabScroll:GetChildren()) do
            if child:IsA("TextButton") then
                totalW = totalW + child.AbsoluteSize.X + tabListLayout.Padding.Offset
            end
        end
        local minW = math.max(totalW + 12, (#SUB_TABS * 64) + 20)
        tabScroll.CanvasSize = UDim2.new(0, minW, 0, 0)
    end

    for idx, tabName in ipairs(SUB_TABS) do
        local tb = Instance.new("TextButton")
        tb.Size = UDim2.new(0, 58, 1, 0)
        tb.BackgroundColor3 = (idx == 1) and Theme.accent or Color3.fromRGB(30, 30, 35)
        tb.BackgroundTransparency = (idx == 1) and 0 or 0.5
        tb.Text = tabName
        tb.TextColor3 = (idx == 1) and Color3.fromRGB(8, 8, 10) or Theme.textMuted
        tb.Font = (idx == 1) and Enum.Font.GothamBold or Enum.Font.GothamMedium
        tb.TextSize = 10
        tb.AutoButtonColor = false
        tb.Parent = tabScroll
        addCorner(tb, 100)

        subTabButtons[tabName] = { btn = tb }

        local function onTabClick()
            if type(switchSubTab) == "function" then
                switchSubTab(tabName)
            end
        end
        tb.MouseButton1Click:Connect(onTabClick)
    end

    task.defer(function()
        task.wait()
        updateTabBarCanvasSize()
        task.wait(0.1)
        updateTabBarCanvasSize()
    end)

    tabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        tabScroll.CanvasSize = UDim2.new(0, math.max(tabListLayout.AbsoluteContentSize.X + 16, 1), 0, 0)
    end)

    -- BOTTOM NOW-PLAYING BAR (root.73.124 @ PC 8572..9076)
    local nowPlayingBar = Instance.new("Frame")
    nowPlayingBar.Size = UDim2.new(1, -20, 0, 32)
    nowPlayingBar.Position = UDim2.new(0, 10, 1, -40)
    nowPlayingBar.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
    nowPlayingBar.BorderSizePixel = 0
    nowPlayingBar.ZIndex = 15
    nowPlayingBar.Parent = bodyContainer
    addCorner(nowPlayingBar, 100)
    addStroke(nowPlayingBar, Theme.border, 1, 0.4)

    local statusDot = Instance.new("Frame")
    statusDot.Size = UDim2.new(0, 7, 0, 7)
    statusDot.Position = UDim2.new(0, 12, 0.5, -3.5)
    statusDot.BackgroundColor3 = Theme.textMuted
    statusDot.BorderSizePixel = 0
    statusDot.ZIndex = 16
    statusDot.Parent = nowPlayingBar
    addCorner(statusDot, 4)

    local nowPlayingLbl = Instance.new("TextLabel")
    nowPlayingLbl.Size = UDim2.new(1, -68, 1, 0)
    nowPlayingLbl.Position = UDim2.new(0, 28, 0, 0)
    nowPlayingLbl.BackgroundTransparency = 1
    nowPlayingLbl.Text = "No animation playing"
    nowPlayingLbl.TextColor3 = Theme.textMuted
    nowPlayingLbl.Font = Enum.Font.GothamMedium
    nowPlayingLbl.TextSize = 10.5
    nowPlayingLbl.TextXAlignment = Enum.TextXAlignment.Left
    nowPlayingLbl.TextTruncate = Enum.TextTruncate.AtEnd
    nowPlayingLbl.ZIndex = 16
    nowPlayingLbl.Parent = nowPlayingBar

    local stopAnimBtn = Instance.new("TextButton")
    stopAnimBtn.Size = UDim2.new(0, 22, 0, 22)
    stopAnimBtn.Position = UDim2.new(1, -28, 0.5, -11)
    stopAnimBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
    stopAnimBtn.Text = ""
    stopAnimBtn.ZIndex = 16
    stopAnimBtn.Parent = nowPlayingBar
    addCorner(stopAnimBtn, 11)
    local stopBtnStroke = addStroke(stopAnimBtn, Theme.divider, 1, 0.3)

    local stopSquareIcon = Instance.new("Frame")
    stopSquareIcon.Size = UDim2.new(0, 8, 0, 8)
    stopSquareIcon.Position = UDim2.new(0.5, -4, 0.5, -4)
    stopSquareIcon.BackgroundColor3 = Theme.textMuted
    stopSquareIcon.BorderSizePixel = 0
    stopSquareIcon.ZIndex = 17
    stopSquareIcon.Parent = stopAnimBtn
    addCorner(stopSquareIcon, 2)

    -- Closure root.73.124.29: Update Now Playing status bar
    updateNowPlayingUI = function(animTitle)
        nowPlayingName = animTitle
        if animTitle and animTitle ~= "" then
            local cleanTitle = tostring(animTitle):gsub("%.lua$", "")
            nowPlayingLbl.Text = "▶  " .. cleanTitle
            nowPlayingLbl.TextColor3 = Theme.text
            statusDot.BackgroundColor3 = Theme.green
            stopSquareIcon.BackgroundColor3 = Color3.fromRGB(255, 90, 90)
            playTween(stopAnimBtn, { BackgroundColor3 = Color3.fromRGB(35, 20, 20) }, 0.2)
            playTween(stopBtnStroke, { Color = Color3.fromRGB(160, 50, 50), Transparency = 0.2 }, 0.2)
        else
            nowPlayingLbl.Text = "No animation playing"
            nowPlayingLbl.TextColor3 = Theme.textMuted
            statusDot.BackgroundColor3 = Theme.textMuted
            stopSquareIcon.BackgroundColor3 = Theme.textMuted
            playTween(stopAnimBtn, { BackgroundColor3 = Color3.fromRGB(24, 24, 24) }, 0.2)
            playTween(stopBtnStroke, { Color = Theme.divider, Transparency = 0.5 }, 0.2)
        end
    end

    -- Closure root.73.124.30: Stop currently playing animation
    stopAnimBtn.MouseButton1Click:Connect(function()
        isPlayingManual = false
        if zenApi and type(zenApi.stop_animation) == "function" then
            pcall(zenApi.stop_animation)
        end
        updateNowPlayingUI(nil)
    end)

    -- Closure root.73.124.31 & 32: Hook module play/stop callbacks
    if zenApi and type(zenApi.on_animation_play) == "function" then
        zenApi.on_animation_play(function(playedPath)
            local matchedName = nil
            for _, item in ipairs(allAnimations) do
                if item.path == playedPath then
                    matchedName = item.name
                    break
                end
            end
            updateNowPlayingUI(matchedName or "Playing Animation")
        end)
    end
    if zenApi and type(zenApi.on_animation_stop) == "function" then
        zenApi.on_animation_stop(function()
            updateNowPlayingUI(nil)
        end)
    end

    -- CONTENT PAGES CONTAINER (root.73.124 @ PC 9083..11284)
    local pagesHolder = Instance.new("Frame")
    pagesHolder.Size = UDim2.new(1, -20, 1, -94)
    pagesHolder.Position = UDim2.new(0, 10, 0, 48)
    pagesHolder.BackgroundTransparency = 1
    pagesHolder.Parent = bodyContainer

    -- 1. FUN / FAVS / CUSTOM LIST PAGE
    local listPage = Instance.new("Frame")
    listPage.Size = UDim2.new(1, 0, 1, 0)
    listPage.BackgroundTransparency = 1
    listPage.Visible = true
    listPage.Parent = pagesHolder

    local searchBox = Instance.new("TextBox")
    searchBox.Size = UDim2.new(1, -96, 0, 30)
    searchBox.Position = UDim2.new(0, 0, 0, 0)
    searchBox.BackgroundColor3 = Theme.input
    searchBox.PlaceholderText = "Search animations..."
    searchBox.PlaceholderColor3 = Theme.textMuted
    searchBox.Text = ""
    searchBox.TextColor3 = Theme.text
    searchBox.Font = Enum.Font.GothamMedium
    searchBox.TextSize = 10.5
    searchBox.TextXAlignment = Enum.TextXAlignment.Left
    searchBox.ClearTextOnFocus = false
    searchBox.Parent = listPage
    addCorner(searchBox, 100)
    addStroke(searchBox, Theme.divider, 1, 0.2)

    local searchPad = Instance.new("UIPadding")
    searchPad.PaddingLeft = UDim.new(0, 12)
    searchPad.PaddingRight = UDim.new(0, 10)
    searchPad.Parent = searchBox

    local addCustomOpenBtn = Instance.new("TextButton")
    addCustomOpenBtn.Size = UDim2.new(0, 90, 0, 30)
    addCustomOpenBtn.Position = UDim2.new(1, -90, 0, 0)
    addCustomOpenBtn.BackgroundColor3 = Theme.surface
    addCustomOpenBtn.Text = "+ Add Custom"
    addCustomOpenBtn.TextColor3 = Theme.accent
    addCustomOpenBtn.Font = Enum.Font.GothamBold
    addCustomOpenBtn.TextSize = 9.5
    addCustomOpenBtn.Parent = listPage
    addCorner(addCustomOpenBtn, 100)
    addStroke(addCustomOpenBtn, Theme.border, 1, 0.3)

    local animListScroll = Instance.new("ScrollingFrame")
    animListScroll.Size = UDim2.new(1, 0, 1, -38)
    animListScroll.Position = UDim2.new(0, 0, 0, 38)
    animListScroll.BackgroundTransparency = 1
    animListScroll.BorderSizePixel = 0
    animListScroll.ScrollBarThickness = 3
    animListScroll.ScrollBarImageColor3 = Theme.accent
    animListScroll.ScrollBarImageTransparency = 0.6
    animListScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    animListScroll.Parent = listPage

    local animListLayout = Instance.new("UIListLayout")
    animListLayout.Padding = UDim.new(0, 4)
    animListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    animListLayout.Parent = animListScroll

    local emptyFavsLabel = Instance.new("TextLabel")
    emptyFavsLabel.Size = UDim2.new(1, 0, 0, 60)
    emptyFavsLabel.Position = UDim2.new(0, 0, 0.3, 0)
    emptyFavsLabel.BackgroundTransparency = 1
    emptyFavsLabel.Text = "No favorite animations yet.\nClick the star icon (★) on any animation in the Reanims tab!"
    emptyFavsLabel.TextColor3 = Theme.textMuted
    emptyFavsLabel.Font = Enum.Font.GothamMedium
    emptyFavsLabel.TextSize = 11
    emptyFavsLabel.Visible = false
    emptyFavsLabel.Parent = listPage

    local emptyCustomLabel = Instance.new("TextLabel")
    emptyCustomLabel.Size = UDim2.new(1, 0, 0, 60)
    emptyCustomLabel.Position = UDim2.new(0, 0, 0.3, 0)
    emptyCustomLabel.BackgroundTransparency = 1
    emptyCustomLabel.Text = "No custom animations added yet.\nClick [+ Add Custom] above to paste and import animations!"
    emptyCustomLabel.TextColor3 = Theme.textMuted
    emptyCustomLabel.Font = Enum.Font.GothamMedium
    emptyCustomLabel.TextSize = 11
    emptyCustomLabel.Visible = false
    emptyCustomLabel.Parent = listPage

    -- 2. BINDS PAGE
    local bindsPage = Instance.new("ScrollingFrame")
    bindsPage.Size = UDim2.new(1, 0, 1, 0)
    bindsPage.BackgroundTransparency = 1
    bindsPage.BorderSizePixel = 0
    bindsPage.ScrollBarThickness = 3
    bindsPage.ScrollBarImageColor3 = Theme.accent
    bindsPage.ScrollBarImageTransparency = 0.6
    bindsPage.Visible = false
    bindsPage.Parent = pagesHolder

    local bindsLayout = Instance.new("UIListLayout")
    bindsLayout.Padding = UDim.new(0, 6)
    bindsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    bindsLayout.Parent = bindsPage

    local bindsHintLabel = Instance.new("TextLabel")
    bindsHintLabel.Size = UDim2.new(1, 0, 0, 20)
    bindsHintLabel.BackgroundTransparency = 1
    bindsHintLabel.Text = "Click key button to rebind  |  Click [X] to unbind"
    bindsHintLabel.TextColor3 = Theme.textMuted
    bindsHintLabel.Font = Enum.Font.GothamMedium
    bindsHintLabel.TextSize = 10
    bindsHintLabel.TextXAlignment = Enum.TextXAlignment.Left
    bindsHintLabel.Parent = bindsPage

    local emptyBindsLabel = Instance.new("TextLabel")
    emptyBindsLabel.Size = UDim2.new(1, 0, 0, 60)
    emptyBindsLabel.BackgroundTransparency = 1
    emptyBindsLabel.Text = "No keybinds assigned yet.\nIn the Reanims tab, click [+] next to any animation to bind a key!"
    emptyBindsLabel.TextColor3 = Theme.textMuted
    emptyBindsLabel.Font = Enum.Font.GothamMedium
    emptyBindsLabel.TextSize = 11
    emptyBindsLabel.Visible = false
    emptyBindsLabel.Parent = bindsPage

    -- 3. SPEED PAGE
    local speedPage = Instance.new("ScrollingFrame")
    speedPage.Size = UDim2.new(1, 0, 1, 0)
    speedPage.BackgroundTransparency = 1
    speedPage.BorderSizePixel = 0
    speedPage.ScrollBarThickness = 3
    speedPage.ScrollBarImageColor3 = Theme.accent
    speedPage.ScrollBarImageTransparency = 0.6
    speedPage.Visible = false
    speedPage.Parent = pagesHolder

    local speedLayout = Instance.new("UIListLayout")
    speedLayout.Padding = UDim.new(0, 10)
    speedLayout.SortOrder = Enum.SortOrder.LayoutOrder
    speedLayout.Parent = speedPage

    local speedSliderCard = Instance.new("Frame")
    speedSliderCard.Size = UDim2.new(1, 0, 0, 78)
    speedSliderCard.BackgroundColor3 = Theme.bgCard
    speedSliderCard.Parent = speedPage
    addCorner(speedSliderCard, 8)
    addStroke(speedSliderCard, Theme.divider, 1, 0)

    local speedTitleLbl = Instance.new("TextLabel")
    speedTitleLbl.Size = UDim2.new(1, -20, 0, 22)
    speedTitleLbl.Position = UDim2.new(0, 10, 0, 8)
    speedTitleLbl.BackgroundTransparency = 1
    speedTitleLbl.Text = "PLAYBACK SPEED"
    speedTitleLbl.TextColor3 = Theme.textMuted
    speedTitleLbl.Font = Enum.Font.GothamBold
    speedTitleLbl.TextSize = 10
    speedTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
    speedTitleLbl.Parent = speedSliderCard

    local sliderTrack = Instance.new("Frame")
    sliderTrack.Size = UDim2.new(1, -130, 0, 6)
    sliderTrack.Position = UDim2.new(0, 10, 0, 46)
    sliderTrack.BackgroundColor3 = Theme.surface
    sliderTrack.BorderSizePixel = 0
    sliderTrack.Parent = speedSliderCard
    addCorner(sliderTrack, 3)

    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new(0.3, 0, 1, 0)
    sliderFill.BackgroundColor3 = Theme.accent
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderTrack
    addCorner(sliderFill, 3)

    local sliderKnob = Instance.new("Frame")
    sliderKnob.Size = UDim2.new(0, 14, 0, 14)
    sliderKnob.Position = UDim2.new(1, -7, 0.5, -7)
    sliderKnob.BackgroundColor3 = Theme.text
    sliderKnob.BorderSizePixel = 0
    sliderKnob.Parent = sliderFill
    addCorner(sliderKnob, 7)

    local speedValueLbl = Instance.new("TextLabel")
    speedValueLbl.Size = UDim2.new(0, 48, 0, 22)
    speedValueLbl.Position = UDim2.new(1, -114, 0, 38)
    speedValueLbl.BackgroundColor3 = Theme.input
    speedValueLbl.Text = string.format("%.1fx", currentSpeed)
    speedValueLbl.TextColor3 = Theme.accent
    speedValueLbl.Font = Enum.Font.GothamBold
    speedValueLbl.TextSize = 10
    speedValueLbl.Parent = speedSliderCard
    addCorner(speedValueLbl, 4)
    addStroke(speedValueLbl, Theme.divider, 1, 0)

    local resetSpeedBtn = Instance.new("TextButton")
    resetSpeedBtn.Size = UDim2.new(0, 54, 0, 22)
    resetSpeedBtn.Position = UDim2.new(1, -60, 0, 38)
    resetSpeedBtn.BackgroundColor3 = Theme.surface
    resetSpeedBtn.Text = "Reset 1.0x"
    resetSpeedBtn.TextColor3 = Theme.text
    resetSpeedBtn.Font = Enum.Font.GothamSemibold
    resetSpeedBtn.TextSize = 9
    resetSpeedBtn.Parent = speedSliderCard
    addCorner(resetSpeedBtn, 4)
    addStroke(resetSpeedBtn, Theme.divider, 1, 0)

    -- Closure root.73.124.33: Apply playback speed
    local function applyPlaybackSpeed(val)
        local rounded = math.clamp(math.floor(val * 10) / 10, 0.1, 5)
        currentSpeed = rounded
        savedConfig.speed = currentSpeed
        saveConfig()
        speedValueLbl.Text = string.format("%.1fx", currentSpeed)
        local alpha = math.clamp((currentSpeed - 0.1) / (3 - 0.1), 0, 1)
        sliderFill.Size = UDim2.new(alpha, 0, 1, 0)
        if zenApi and type(zenApi.set_animation_speed) == "function" then
            pcall(zenApi.set_animation_speed, currentSpeed)
        end
    end

    resetSpeedBtn.MouseButton1Click:Connect(function()
        applyPlaybackSpeed(1)
    end)

    -- Closure root.73.124.35..38: Drag speed slider
    local draggingSpeedSlider = false
    local function updateSpeedFromInput(input)
        local w = math.max(sliderTrack.AbsoluteSize.X, 1)
        local relX = math.clamp(input.Position.X - sliderTrack.AbsolutePosition.X, 0, w)
        applyPlaybackSpeed(0.1 + 2.9 * (relX / w))
    end

    speedSliderCard.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSpeedSlider = true
            updateSpeedFromInput(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSpeedSlider = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if draggingSpeedSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSpeedFromInput(input)
        end
    end)

    -- Speed Presets & Hotkeys Card
    local speedPresetsCard = Instance.new("Frame")
    speedPresetsCard.Size = UDim2.new(1, 0, 0, 110)
    speedPresetsCard.BackgroundColor3 = Theme.bgCard
    speedPresetsCard.Parent = speedPage
    addCorner(speedPresetsCard, 8)
    addStroke(speedPresetsCard, Theme.divider, 1, 0)

    local presetsHeaderLbl = Instance.new("TextLabel")
    presetsHeaderLbl.Size = UDim2.new(1, -20, 0, 20)
    presetsHeaderLbl.Position = UDim2.new(0, 10, 0, 8)
    presetsHeaderLbl.BackgroundTransparency = 1
    presetsHeaderLbl.Text = "SPEED PRESETS & HOTKEYS"
    presetsHeaderLbl.TextColor3 = Theme.textMuted
    presetsHeaderLbl.Font = Enum.Font.GothamBold
    presetsHeaderLbl.TextSize = 10
    presetsHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
    presetsHeaderLbl.Parent = speedPresetsCard

    local presetsSubLbl = Instance.new("TextLabel")
    presetsSubLbl.Size = UDim2.new(1, -20, 0, 14)
    presetsSubLbl.Position = UDim2.new(0, 10, 0, 26)
    presetsSubLbl.BackgroundTransparency = 1
    presetsSubLbl.Text = "Click speed button to apply  |  Click [+] to bind key"
    presetsSubLbl.TextColor3 = Theme.textMuted
    presetsSubLbl.Font = Enum.Font.Gotham
    presetsSubLbl.TextSize = 9
    presetsSubLbl.TextXAlignment = Enum.TextXAlignment.Left
    presetsSubLbl.Parent = speedPresetsCard

    local SPEED_PRESETS = { 0.5, 1, 1.5, 2, 3 }
    local presetsGrid = Instance.new("Frame")
    presetsGrid.Size = UDim2.new(1, -20, 0, 52)
    presetsGrid.Position = UDim2.new(0, 10, 0, 48)
    presetsGrid.BackgroundTransparency = 1
    presetsGrid.Parent = speedPresetsCard

    local pendingSpeedBindKey = nil
    local speedBindButtons    = {}

    for idx, spdVal in ipairs(SPEED_PRESETS) do
        local colScale = 1 / #SPEED_PRESETS
        local spdBtn = Instance.new("TextButton")
        spdBtn.Size = UDim2.new(colScale, -4, 0, 24)
        spdBtn.Position = UDim2.new((idx - 1) * colScale, 2, 0, 0)
        spdBtn.BackgroundColor3 = Theme.surface
        spdBtn.Text = string.format("%.1fx", spdVal)
        spdBtn.TextColor3 = Theme.text
        spdBtn.Font = Enum.Font.GothamBold
        spdBtn.TextSize = 11
        spdBtn.Parent = presetsGrid
        addCorner(spdBtn, 4)
        addStroke(spdBtn, Theme.divider, 1, 0)

        spdBtn.MouseButton1Click:Connect(function()
            applyPlaybackSpeed(spdVal)
        end)

        local spdKeyStr = tostring(spdVal)
        local boundKey = savedConfig.speedBinds[spdKeyStr]
        local bindBtn = Instance.new("TextButton")
        bindBtn.Size = UDim2.new(colScale, -4, 0, 20)
        bindBtn.Position = UDim2.new((idx - 1) * colScale, 2, 0, 28)
        bindBtn.BackgroundColor3 = Theme.input
        bindBtn.Text = boundKey and ("[" .. boundKey .. "]") or "[+]"
        bindBtn.TextColor3 = boundKey and Theme.accent or Theme.textMuted
        bindBtn.Font = Enum.Font.GothamSemibold
        bindBtn.TextSize = 9
        bindBtn.Parent = presetsGrid
        addCorner(bindBtn, 4)
        addStroke(bindBtn, Theme.divider, 1, 0)

        speedBindButtons[spdKeyStr] = bindBtn

        -- Closure root.73.124.40: Toggle speed hotkey binding mode
        bindBtn.MouseButton1Click:Connect(function()
            if pendingSpeedBindKey == spdKeyStr then
                pendingSpeedBindKey = nil
                local curBind = savedConfig.speedBinds[spdKeyStr]
                bindBtn.Text = curBind and ("[" .. curBind .. "]") or "[+]"
                bindBtn.TextColor3 = curBind and Theme.accent or Theme.textMuted
            else
                pendingSpeedBindKey = spdKeyStr
                bindBtn.Text = "[?]"
                bindBtn.TextColor3 = Color3.fromRGB(255, 180, 50)
            end
        end)
    end

    -- 4. STATES PAGE (Idle, Walk, Run, Jump, Fall)
    local statesPage = Instance.new("ScrollingFrame")
    statesPage.Size = UDim2.new(1, 0, 1, 0)
    statesPage.BackgroundTransparency = 1
    statesPage.BorderSizePixel = 0
    statesPage.ScrollBarThickness = 3
    statesPage.ScrollBarImageColor3 = Theme.accent
    statesPage.ScrollBarImageTransparency = 0.6
    statesPage.Visible = false
    statesPage.Parent = pagesHolder

    local statesLayout = Instance.new("UIListLayout")
    statesLayout.Padding = UDim.new(0, 8)
    statesLayout.SortOrder = Enum.SortOrder.LayoutOrder
    statesLayout.Parent = statesPage

    local statesTitleLbl = Instance.new("TextLabel")
    statesTitleLbl.Size = UDim2.new(1, 0, 0, 18)
    statesTitleLbl.BackgroundTransparency = 1
    statesTitleLbl.Text = "CHARACTER STATE ANIMATIONS"
    statesTitleLbl.TextColor3 = Theme.textMuted
    statesTitleLbl.Font = Enum.Font.GothamBold
    statesTitleLbl.TextSize = 10
    statesTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
    statesTitleLbl.Parent = statesPage

    local statesSubLbl = Instance.new("TextLabel")
    statesSubLbl.Size = UDim2.new(1, 0, 0, 14)
    statesSubLbl.BackgroundTransparency = 1
    statesSubLbl.Text = "Automatically triggers animations on character movement"
    statesSubLbl.TextColor3 = Theme.textMuted
    statesSubLbl.Font = Enum.Font.Gotham
    statesSubLbl.TextSize = 9
    statesSubLbl.TextXAlignment = Enum.TextXAlignment.Left
    statesSubLbl.Parent = statesPage

    local STATE_NAMES = { "Idle", "Walk", "Run", "Jump", "Fall" }
    local stateAssignButtons = {}
    local assigningStateName = nil

    -- State Animation Picker Modal (root.73.124 @ PC 751..1525)
    stateAssignModal = Instance.new("Frame")
    stateAssignModal.Size = UDim2.new(1, 0, 1, 0)
    stateAssignModal.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    stateAssignModal.BackgroundTransparency = 0.4
    stateAssignModal.BorderSizePixel = 0
    stateAssignModal.ZIndex = 50
    stateAssignModal.Visible = false
    stateAssignModal.Parent = embedFrame

    local stateModalCard = Instance.new("Frame")
    stateModalCard.Size = UDim2.new(0, 330, 0, 400)
    stateModalCard.Position = UDim2.new(0.5, -165, 0.5, -200)
    stateModalCard.BackgroundColor3 = Theme.bgCard
    stateModalCard.BorderSizePixel = 0
    stateModalCard.ZIndex = 51
    stateModalCard.Parent = stateAssignModal
    addCorner(stateModalCard, 10)
    addStroke(stateModalCard, Theme.border, 1.5, 0)

    local stateModalTitle = Instance.new("TextLabel")
    stateModalTitle.Size = UDim2.new(1, -50, 0, 36)
    stateModalTitle.Position = UDim2.new(0, 14, 0, 6)
    stateModalTitle.BackgroundTransparency = 1
    stateModalTitle.Text = "Select Animation for State"
    stateModalTitle.TextColor3 = Theme.text
    stateModalTitle.Font = Enum.Font.GothamBlack
    stateModalTitle.TextSize = 12
    stateModalTitle.TextXAlignment = Enum.TextXAlignment.Left
    stateModalTitle.ZIndex = 52
    stateModalTitle.Parent = stateModalCard

    local stateModalCloseBtn = Instance.new("TextButton")
    stateModalCloseBtn.Size = UDim2.new(0, 24, 0, 24)
    stateModalCloseBtn.Position = UDim2.new(1, -34, 0, 10)
    stateModalCloseBtn.BackgroundColor3 = Theme.surface
    stateModalCloseBtn.Text = "✕"
    stateModalCloseBtn.TextColor3 = Theme.textMuted
    stateModalCloseBtn.Font = Enum.Font.GothamBold
    stateModalCloseBtn.TextSize = 11
    stateModalCloseBtn.ZIndex = 52
    stateModalCloseBtn.Parent = stateModalCard
    addCorner(stateModalCloseBtn, 12)

    stateModalCloseBtn.MouseButton1Click:Connect(function()
        stateAssignModal.Visible = false
        assigningStateName = nil
    end)

    local stateModalSearch = Instance.new("TextBox")
    stateModalSearch.Size = UDim2.new(1, -28, 0, 30)
    stateModalSearch.Position = UDim2.new(0, 14, 0, 44)
    stateModalSearch.BackgroundColor3 = Theme.input
    stateModalSearch.PlaceholderText = "Search animations to assign..."
    stateModalSearch.PlaceholderColor3 = Theme.textMuted
    stateModalSearch.Text = ""
    stateModalSearch.TextColor3 = Theme.text
    stateModalSearch.Font = Enum.Font.GothamMedium
    stateModalSearch.TextSize = 11
    stateModalSearch.TextXAlignment = Enum.TextXAlignment.Left
    stateModalSearch.ZIndex = 52
    stateModalSearch.ClearTextOnFocus = false
    stateModalSearch.Parent = stateModalCard
    addCorner(stateModalSearch, 6)
    addStroke(stateModalSearch, Theme.divider, 1, 0)

    local stateModalSearchPad = Instance.new("UIPadding")
    stateModalSearchPad.PaddingLeft = UDim.new(0, 10)
    stateModalSearchPad.PaddingRight = UDim.new(0, 10)
    stateModalSearchPad.Parent = stateModalSearch

    local stateModalScroll = Instance.new("ScrollingFrame")
    stateModalScroll.Size = UDim2.new(1, -28, 1, -90)
    stateModalScroll.Position = UDim2.new(0, 14, 0, 80)
    stateModalScroll.BackgroundTransparency = 1
    stateModalScroll.BorderSizePixel = 0
    stateModalScroll.ScrollBarThickness = 3
    stateModalScroll.ScrollBarImageColor3 = Theme.accent
    stateModalScroll.ScrollBarImageTransparency = 0.6
    stateModalScroll.ZIndex = 52
    stateModalScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    stateModalScroll.Parent = stateModalCard

    local stateModalListLayout = Instance.new("UIListLayout")
    stateModalListLayout.Padding = UDim.new(0, 4)
    stateModalListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    stateModalListLayout.Parent = stateModalScroll

    -- Closure root.73.124.42: Populate state animation picker list
    local function populateStatePickerList(queryText)
        for _, child in ipairs(stateModalScroll:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end
        local q = tostring(queryText or ""):lower()
        local count = 0
        for _, animEntry in ipairs(allAnimations) do
            if q == "" or animEntry.name:lower():find(q, 1, true) then
                count = count + 1
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1, -6, 0, 28)
                btn.BackgroundColor3 = Theme.surface
                btn.Text = animEntry.name
                btn.TextColor3 = Theme.text
                btn.Font = Enum.Font.GothamMedium
                btn.TextSize = 11
                btn.TextXAlignment = Enum.TextXAlignment.Left
                btn.TextTruncate = Enum.TextTruncate.AtEnd
                btn.ZIndex = 53
                btn.Parent = stateModalScroll
                addCorner(btn, 4)
                addStroke(btn, Theme.divider, 1, 0)

                local pad = Instance.new("UIPadding")
                pad.PaddingLeft = UDim.new(0, 10)
                pad.Parent = btn

                btn.MouseButton1Click:Connect(function()
                    if assigningStateName then
                        savedConfig.states[assigningStateName] = {
                            name = animEntry.name,
                            path = animEntry.path,
                        }
                        saveConfig()
                        local stateBtn = stateAssignButtons[assigningStateName]
                        if stateBtn then
                            stateBtn.Text = animEntry.name
                            stateBtn.TextColor3 = Color3.fromRGB(100, 220, 120)
                        end
                    end
                    stateAssignModal.Visible = false
                    assigningStateName = nil
                end)
            end
        end
        stateModalScroll.CanvasSize = UDim2.new(0, 0, 0, count * 32)
    end

    stateModalSearch:GetPropertyChangedSignal("Text"):Connect(function()
        populateStatePickerList(stateModalSearch.Text)
    end)

    -- Build rows for Idle, Walk, Run, Jump, Fall
    for _, stateName in ipairs(STATE_NAMES) do
        local rowFrame = Instance.new("Frame")
        rowFrame.Size = UDim2.new(1, 0, 0, 42)
        rowFrame.BackgroundColor3 = Theme.bgCard
        rowFrame.Parent = statesPage
        addCorner(rowFrame, 6)
        addStroke(rowFrame, Theme.divider, 1, 0)

        local stLbl = Instance.new("TextLabel")
        stLbl.Size = UDim2.new(0, 70, 1, 0)
        stLbl.Position = UDim2.new(0, 12, 0, 0)
        stLbl.BackgroundTransparency = 1
        stLbl.Text = stateName
        stLbl.TextColor3 = Theme.text
        stLbl.Font = Enum.Font.GothamBold
        stLbl.TextSize = 11
        stLbl.TextXAlignment = Enum.TextXAlignment.Left
        stLbl.Parent = rowFrame

        local curStateCfg = savedConfig.states[stateName]
        local assignBtn = Instance.new("TextButton")
        assignBtn.Size = UDim2.new(1, -150, 0, 26)
        assignBtn.Position = UDim2.new(0, 84, 0.5, -13)
        assignBtn.BackgroundColor3 = Theme.surface
        assignBtn.Text = (curStateCfg and curStateCfg.name) or "None"
        assignBtn.TextColor3 = (curStateCfg and curStateCfg.name) and Color3.fromRGB(100, 220, 120) or Theme.textMuted
        assignBtn.Font = Enum.Font.GothamMedium
        assignBtn.TextSize = 11
        assignBtn.TextXAlignment = Enum.TextXAlignment.Left
        assignBtn.TextTruncate = Enum.TextTruncate.AtEnd
        assignBtn.Parent = rowFrame
        addCorner(assignBtn, 4)
        addStroke(assignBtn, Theme.divider, 1, 0)

        local assignPad = Instance.new("UIPadding")
        assignPad.PaddingLeft = UDim.new(0, 8)
        assignPad.PaddingRight = UDim.new(0, 8)
        assignPad.Parent = assignBtn

        stateAssignButtons[stateName] = assignBtn

        assignBtn.MouseButton1Click:Connect(function()
            assigningStateName = stateName
            stateModalTitle.Text = "Assign Animation for: " .. stateName
            stateModalSearch.Text = ""
            populateStatePickerList("")
            stateAssignModal.Visible = true
        end)

        local clearBtn = Instance.new("TextButton")
        clearBtn.Size = UDim2.new(0, 52, 0, 26)
        clearBtn.Position = UDim2.new(1, -60, 0.5, -13)
        clearBtn.BackgroundColor3 = Theme.surface
        clearBtn.Text = "Clear"
        clearBtn.TextColor3 = Theme.textMuted
        clearBtn.Font = Enum.Font.GothamSemibold
        clearBtn.TextSize = 10
        clearBtn.Parent = rowFrame
        addCorner(clearBtn, 4)
        addStroke(clearBtn, Theme.divider, 1, 0)

        clearBtn.MouseEnter:Connect(function()
            playTween(clearBtn, { BackgroundColor3 = Theme.dangerHover, TextColor3 = Theme.accent }, 0.15)
        end)
        clearBtn.MouseLeave:Connect(function()
            playTween(clearBtn, { BackgroundColor3 = Theme.surface, TextColor3 = Theme.textMuted }, 0.15)
        end)
        clearBtn.MouseButton1Click:Connect(function()
            savedConfig.states[stateName] = nil
            saveConfig()
            assignBtn.Text = "None"
            assignBtn.TextColor3 = Theme.textMuted
        end)
    end

    -- ADD CUSTOM ANIMATION MODAL (root.73.124 @ PC 1528..2680)
    addCustomModal = Instance.new("Frame")
    addCustomModal.Name = "AddCustomModal"
    addCustomModal.Size = UDim2.new(1, 0, 1, 0)
    addCustomModal.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    addCustomModal.BackgroundTransparency = 0.4
    addCustomModal.BorderSizePixel = 0
    addCustomModal.ZIndex = 50
    addCustomModal.Visible = false
    addCustomModal.Parent = embedFrame

    local customModalCard = Instance.new("Frame")
    customModalCard.Size = UDim2.new(0, 330, 0, 380)
    customModalCard.Position = UDim2.new(0.5, -165, 0.5, -190)
    customModalCard.BackgroundColor3 = Theme.bgCard
    customModalCard.BorderSizePixel = 0
    customModalCard.ZIndex = 51
    customModalCard.Parent = addCustomModal
    addCorner(customModalCard, 10)
    addStroke(customModalCard, Theme.border, 1.5, 0)

    local customModalTitle = Instance.new("TextLabel")
    customModalTitle.Size = UDim2.new(1, -50, 0, 36)
    customModalTitle.Position = UDim2.new(0, 14, 0, 6)
    customModalTitle.BackgroundTransparency = 1
    customModalTitle.Text = "Add Custom Animation"
    customModalTitle.TextColor3 = Theme.text
    customModalTitle.Font = Enum.Font.GothamBlack
    customModalTitle.TextSize = 12
    customModalTitle.TextXAlignment = Enum.TextXAlignment.Left
    customModalTitle.ZIndex = 52
    customModalTitle.Parent = customModalCard

    local customModalCloseBtn = Instance.new("TextButton")
    customModalCloseBtn.Size = UDim2.new(0, 24, 0, 24)
    customModalCloseBtn.Position = UDim2.new(1, -34, 0, 10)
    customModalCloseBtn.BackgroundColor3 = Theme.surface
    customModalCloseBtn.Text = "✕"
    customModalCloseBtn.TextColor3 = Theme.textMuted
    customModalCloseBtn.Font = Enum.Font.GothamBold
    customModalCloseBtn.TextSize = 11
    customModalCloseBtn.ZIndex = 52
    customModalCloseBtn.Parent = customModalCard
    addCorner(customModalCloseBtn, 12)

    local customNameInput = Instance.new("TextBox")
    customNameInput.Size = UDim2.new(1, -28, 0, 28)
    customNameInput.Position = UDim2.new(0, 14, 0, 44)
    customNameInput.BackgroundColor3 = Theme.input
    customNameInput.PlaceholderText = "Animation Name (optional)"
    customNameInput.PlaceholderColor3 = Theme.textMuted
    customNameInput.Text = ""
    customNameInput.TextColor3 = Theme.text
    customNameInput.Font = Enum.Font.GothamMedium
    customNameInput.TextSize = 11
    customNameInput.TextXAlignment = Enum.TextXAlignment.Left
    customNameInput.ClearTextOnFocus = false
    customNameInput.ZIndex = 52
    customNameInput.Parent = customModalCard
    addCorner(customNameInput, 6)
    addStroke(customNameInput, Theme.divider, 1, 0)

    local customNamePad = Instance.new("UIPadding")
    customNamePad.PaddingLeft = UDim.new(0, 10)
    customNamePad.Parent = customNameInput

    local customCodeInput = Instance.new("TextBox")
    customCodeInput.Size = UDim2.new(1, -28, 0, 210)
    customCodeInput.Position = UDim2.new(0, 14, 0, 80)
    customCodeInput.BackgroundColor3 = Theme.input
    customCodeInput.PlaceholderText = "Paste keyframe script or table here...\n(Or press Ctrl+V to paste from clipboard)"
    customCodeInput.PlaceholderColor3 = Theme.textMuted
    customCodeInput.Text = ""
    customCodeInput.TextColor3 = Theme.green
    customCodeInput.Font = Enum.Font.Code
    customCodeInput.TextSize = 10
    customCodeInput.MultiLine = true
    customCodeInput.ClearTextOnFocus = false
    customCodeInput.TextWrapped = true
    customCodeInput.TextXAlignment = Enum.TextXAlignment.Left
    customCodeInput.TextYAlignment = Enum.TextYAlignment.Top
    customCodeInput.ClipsDescendants = true
    customCodeInput.ZIndex = 52
    customCodeInput.Parent = customModalCard
    addCorner(customCodeInput, 6)
    addStroke(customCodeInput, Theme.divider, 1, 0)

    local customCodePad = Instance.new("UIPadding")
    customCodePad.PaddingLeft = UDim.new(0, 8)
    customCodePad.PaddingTop = UDim.new(0, 8)
    customCodePad.PaddingRight = UDim.new(0, 8)
    customCodePad.Parent = customCodeInput

    local customModalStatus = Instance.new("TextLabel")
    customModalStatus.Size = UDim2.new(1, -28, 0, 20)
    customModalStatus.Position = UDim2.new(0, 14, 0, 298)
    customModalStatus.BackgroundTransparency = 1
    customModalStatus.Text = "Paste keyframe data or script table above."
    customModalStatus.TextColor3 = Theme.textMuted
    customModalStatus.Font = Enum.Font.Gotham
    customModalStatus.TextSize = 10
    customModalStatus.TextXAlignment = Enum.TextXAlignment.Left
    customModalStatus.ZIndex = 52
    customModalStatus.Parent = customModalCard

    local customSaveBtn = Instance.new("TextButton")
    customSaveBtn.Size = UDim2.new(1, -28, 0, 32)
    customSaveBtn.Position = UDim2.new(0, 14, 1, -44)
    customSaveBtn.BackgroundColor3 = Color3.fromRGB(24, 40, 30)
    customSaveBtn.Text = "+ Add Animation"
    customSaveBtn.TextColor3 = Theme.green
    customSaveBtn.Font = Enum.Font.GothamBold
    customSaveBtn.TextSize = 11
    customSaveBtn.ZIndex = 52
    customSaveBtn.Parent = customModalCard
    addCorner(customSaveBtn, 6)
    addStroke(customSaveBtn, Color3.fromRGB(40, 100, 60), 1, 0.4)

    -- Closure root.73.124.44: Close & reset Custom Animation Modal
    local function closeCustomModal()
        addCustomModal.Visible = false
        customNameInput.Text = ""
        customCodeInput.Text = ""
        customModalStatus.Text = "Paste keyframe data or script table above."
        customModalStatus.TextColor3 = Theme.textMuted
    end
    customModalCloseBtn.MouseButton1Click:Connect(closeCustomModal)

    -- Closure root.73.124.45: Open Custom Animation Modal
    addCustomOpenBtn.MouseButton1Click:Connect(function()
        if type(switchSubTab) == "function" then
            pcall(switchSubTab, "Custom")
        end
        addCustomModal.Visible = true
        addCustomModal.ZIndex = 100
        customModalCard.ZIndex = 101
        task.defer(function()
            pcall(function()
                customNameInput:CaptureFocus()
            end)
        end)
    end)

    -- Closure root.73.124.46..48: Ctrl+V clipboard paste support inside Custom Code Box
    local codeBoxFocused = false
    customCodeInput.Focused:Connect(function() codeBoxFocused = true end)
    customCodeInput.FocusLost:Connect(function() codeBoxFocused = false end)

    UserInputService.InputBegan:Connect(function(input)
        if not codeBoxFocused then return end
        if input.KeyCode == Enum.KeyCode.V then
            local ctrlHeld = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
                or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
            if ctrlHeld then
                task.spawn(function()
                    local clipFn = (type(getclipboard) == "function" and getclipboard)
                        or (type(getclip) == "function" and getclip)
                    if clipFn then
                        local ok, clipStr = pcall(clipFn)
                        if ok and type(clipStr) == "string" and #clipStr > 0 then
                            customCodeInput.Text = clipStr
                            customModalStatus.Text = "Loaded " .. tostring(#clipStr) .. " characters from clipboard."
                            customModalStatus.TextColor3 = Theme.green
                        end
                    end
                end)
            end
        end
    end)

    -- Closure root.73.124.49: Validate & save custom keyframe animation or URL
    customSaveBtn.MouseButton1Click:Connect(function()
        local rawCode = tostring(customCodeInput.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if rawCode == "" then
            customModalStatus.Text = "Paste keyframe script, table, or animation URL first!"
            customModalStatus.TextColor3 = Color3.fromRGB(255, 120, 120)
            return
        end

        local isUrl = (rawCode:sub(1, 4) == "http") or (rawCode:find("raw.githubusercontent", 1, true) ~= nil)
        local isKeyframeTable = (rawCode:find("{", 1, true) ~= nil)
            and (rawCode:find("Time%s*=") ~= nil or rawCode:find("return%s*{") ~= nil or rawCode:find("CFrame%.new") ~= nil)

        if not isUrl and not isKeyframeTable then
            customModalStatus.Text = "Invalid: paste keyframe Lua/table OR a direct .lua URL"
            customModalStatus.TextColor3 = Color3.fromRGB(255, 120, 120)
            return
        end

        savedConfig.customAnims = savedConfig.customAnims or {}
        local rawName = tostring(customNameInput.Text or ""):match("^%s*(.-)%s*$")
        if not rawName or rawName == "" then
            rawName = "Custom_" .. tostring(#savedConfig.customAnims + 1)
        end

        local function nameExists(n)
            for _, a in ipairs(allAnimations) do
                if a.name == n then return true end
            end
            for _, c in ipairs(savedConfig.customAnims) do
                if c.name == n then return true end
            end
            return false
        end

        local finalName = rawName
        local suffix = 2
        while nameExists(finalName) do
            finalName = rawName .. "_" .. tostring(suffix)
            suffix = suffix + 1
        end

        local storedPath = rawCode
        if not (rawCode:sub(1, 4) == "http") and type(writefile) == "function" then
            pcall(function()
                if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("angoorreanim_cache") then
                    makefolder("angoorreanim_cache")
                end
            end)
            local safeFile = finalName:gsub("[^%w%._%-]", "_")
            local cacheFilePath = "angoorreanim_cache/Custom_" .. safeFile .. ".lua"
            local okWrite = pcall(writefile, cacheFilePath, rawCode)
            if okWrite then
                storedPath = cacheFilePath
            end
        end

        table.insert(savedConfig.customAnims, {
            name   = finalName,
            script = storedPath,
        })
        local okSave = pcall(saveConfig)
        if not okSave then
            customModalStatus.Text = "Saved in session (writefile unavailable)"
            customModalStatus.TextColor3 = Theme.warning
        end

        table.insert(allAnimations, {
            name     = finalName,
            path     = storedPath,
            category = "Custom",
            isCustom = true,
        })
        setSortedAnimations(allAnimations)

        activeSubTab = "Custom"
        if type(switchSubTab) == "function" then
            pcall(switchSubTab, "Custom")
        end
        if type(populateList) == "function" then
            pcall(populateList)
        end
        closeCustomModal()
        if type(updateNowPlayingUI) == "function" then
            pcall(updateNowPlayingUI, nil)
        end
        customModalStatus.Text = "Added: " .. finalName
        customModalStatus.TextColor3 = Theme.green
        print("[ANGOOR] custom anim saved:", finalName, (rawCode:sub(1, 4) == "http") and "(url)" or "(inline)", #rawCode, "chars")
    end)

    -- 5. LIMBS PAGE (Master Limbs Switch + 6 Individual Body Part Switches)
    local limbsPage = Instance.new("ScrollingFrame")
    limbsPage.Size = UDim2.new(1, 0, 1, 0)
    limbsPage.BackgroundTransparency = 1
    limbsPage.BorderSizePixel = 0
    limbsPage.ScrollBarThickness = 3
    limbsPage.ScrollBarImageColor3 = Theme.accent
    limbsPage.ScrollBarImageTransparency = 0.6
    pcall(function()
        limbsPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
    end)
    limbsPage.CanvasSize = UDim2.new(0, 0, 0, 420)
    limbsPage.Visible = false
    limbsPage.Parent = pagesHolder

    local limbsPad = Instance.new("UIPadding")
    limbsPad.PaddingLeft = UDim.new(0, 2)
    limbsPad.PaddingRight = UDim.new(0, 4)
    limbsPad.PaddingTop = UDim.new(0, 2)
    limbsPad.PaddingBottom = UDim.new(0, 12)
    limbsPad.Parent = limbsPage

    local limbsLayout = Instance.new("UIListLayout")
    limbsLayout.Padding = UDim.new(0, 8)
    limbsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    limbsLayout.Parent = limbsPage

    local limbsTitleLbl = Instance.new("TextLabel")
    limbsTitleLbl.Size = UDim2.new(1, 0, 0, 16)
    limbsTitleLbl.BackgroundTransparency = 1
    limbsTitleLbl.Text = "LIMB & BODY VISIBILITY"
    limbsTitleLbl.TextColor3 = Theme.textMuted
    limbsTitleLbl.Font = Enum.Font.GothamBold
    limbsTitleLbl.TextSize = 10
    limbsTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
    limbsTitleLbl.LayoutOrder = 1
    limbsTitleLbl.Parent = limbsPage

    -- Closure root.73.124.56: Create pill toggle switch widget
    local function createLimbToggleSwitch(parentFrame, xOffset, yOffset)
        local track = Instance.new("Frame", parentFrame)
        track.Size = UDim2.new(0, 44, 0, 22)
        track.Position = UDim2.new(1, xOffset or -54, 0.5, yOffset or -11)
        track.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
        track.BackgroundTransparency = 0.5
        track.BorderSizePixel = 0
        addCorner(track, 100)

        local trackStroke = Instance.new("UIStroke", track)
        trackStroke.Color = Color3.fromRGB(255, 255, 255)
        trackStroke.Thickness = 1
        trackStroke.Transparency = 0.85

        local knob = Instance.new("Frame", track)
        knob.Size = UDim2.new(0, 16, 0, 16)
        knob.Position = UDim2.new(0, 3, 0.5, -8)
        knob.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        knob.BorderSizePixel = 0
        addCorner(knob, 100)

        local knobGrad = Instance.new("UIGradient", knob)
        knobGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 150, 150)),
        })
        knobGrad.Rotation = 90

        local knobStroke = Instance.new("UIStroke", knob)
        knobStroke.Color = Color3.fromRGB(255, 255, 255)
        knobStroke.Thickness = 1
        knobStroke.Transparency = 0.5

        local glowFrame = Instance.new("Frame", knob)
        glowFrame.Size = UDim2.new(1, 0, 1, 0)
        glowFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        glowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        glowFrame.BackgroundTransparency = 1
        glowFrame.ZIndex = knob.ZIndex - 1
        addCorner(glowFrame, 100)

        local glowStroke = Instance.new("UIStroke", glowFrame)
        glowStroke.Color = Color3.fromRGB(80, 220, 140)
        glowStroke.Thickness = 5
        glowStroke.Transparency = 1

        return track, knob, glowStroke
    end

    -- Closure root.73.124.57: Set pill switch visual state
    local function setSwitchVisual(track, knob, glowStroke, isOn, animate)
        local bgCol   = isOn and Color3.fromRGB(25, 25, 25) or Color3.fromRGB(15, 15, 15)
        local knobCol = isOn and Color3.fromRGB(80, 220, 140) or Color3.fromRGB(100, 100, 100)
        local knobPos = isOn and UDim2.new(0, 25, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        local glowTr  = isOn and 0.65 or 1

        if animate then
            playTween(track, { BackgroundColor3 = bgCol }, 0.25)
            playTween(knob, { BackgroundColor3 = knobCol, Position = knobPos }, 0.25, Enum.EasingStyle.Back)
            if glowStroke then
                playTween(glowStroke, { Transparency = glowTr }, 0.25)
            end
        else
            track.BackgroundColor3 = bgCol
            knob.BackgroundColor3 = knobCol
            knob.Position = knobPos
            if glowStroke then
                glowStroke.Transparency = glowTr
            end
        end
    end

    -- Master Limbs Card
    local masterLimbCard = Instance.new("Frame")
    masterLimbCard.Size = UDim2.new(1, 0, 0, 46)
    masterLimbCard.BackgroundColor3 = Theme.surface
    masterLimbCard.BorderSizePixel = 0
    masterLimbCard.LayoutOrder = 2
    masterLimbCard.Parent = limbsPage
    addCorner(masterLimbCard, 10)

    local masterStroke = Instance.new("UIStroke", masterLimbCard)
    masterStroke.Color = Color3.fromRGB(255, 255, 255)
    masterStroke.Thickness = 1
    masterStroke.Transparency = 0.88

    local masterTextWrap = Instance.new("Frame")
    masterTextWrap.Size = UDim2.new(1, -125, 1, 0)
    masterTextWrap.Position = UDim2.new(0, 14, 0, 0)
    masterTextWrap.BackgroundTransparency = 1
    masterTextWrap.Parent = masterLimbCard

    local masterTitle = Instance.new("TextLabel")
    masterTitle.Size = UDim2.new(1, 0, 0, 20)
    masterTitle.Position = UDim2.new(0, 0, 0, 5)
    masterTitle.BackgroundTransparency = 1
    masterTitle.Text = "Master Limbs Switch"
    masterTitle.TextColor3 = Color3.fromRGB(245, 245, 250)
    masterTitle.Font = Enum.Font.GothamBlack
    masterTitle.TextSize = 11
    masterTitle.TextXAlignment = Enum.TextXAlignment.Left
    masterTitle.Parent = masterTextWrap

    local masterSub = Instance.new("TextLabel")
    masterSub.Size = UDim2.new(1, 0, 0, 16)
    masterSub.Position = UDim2.new(0, 0, 0, 23)
    masterSub.BackgroundTransparency = 1
    masterSub.Text = "Toggle all body parts on or off at once"
    masterSub.TextColor3 = Theme.textMuted
    masterSub.Font = Enum.Font.Gotham
    masterSub.TextSize = 9
    masterSub.TextXAlignment = Enum.TextXAlignment.Left
    masterSub.TextTruncate = Enum.TextTruncate.AtEnd
    masterSub.Parent = masterTextWrap

    local masterStatusLbl = Instance.new("TextLabel")
    masterStatusLbl.Size = UDim2.new(0, 54, 1, 0)
    masterStatusLbl.Position = UDim2.new(1, -114, 0, 0)
    masterStatusLbl.BackgroundTransparency = 1
    masterStatusLbl.Font = Enum.Font.GothamBold
    masterStatusLbl.TextSize = 9
    masterStatusLbl.TextXAlignment = Enum.TextXAlignment.Right
    masterStatusLbl.Text = "ALL SHOWN"
    masterStatusLbl.TextColor3 = Color3.fromRGB(80, 220, 140)
    masterStatusLbl.Parent = masterLimbCard

    local masterTrack, masterKnob, masterGlow = createLimbToggleSwitch(masterLimbCard, -54, -11)

    local masterHitBtn = Instance.new("TextButton")
    masterHitBtn.Size = UDim2.new(1, 0, 1, 0)
    masterHitBtn.BackgroundTransparency = 1
    masterHitBtn.Text = ""
    masterHitBtn.ZIndex = 5
    masterHitBtn.Parent = masterLimbCard

    masterHitBtn.MouseEnter:Connect(function()
        playTween(masterLimbCard, { BackgroundColor3 = Theme.surfaceHover }, 0.2)
    end)
    masterHitBtn.MouseLeave:Connect(function()
        playTween(masterLimbCard, { BackgroundColor3 = Theme.surface }, 0.2)
    end)

    local indivHeaderWrap = Instance.new("Frame")
    indivHeaderWrap.Size = UDim2.new(1, 0, 0, 18)
    indivHeaderWrap.BackgroundTransparency = 1
    indivHeaderWrap.LayoutOrder = 3
    indivHeaderWrap.Parent = limbsPage

    local indivHeaderLbl = Instance.new("TextLabel")
    indivHeaderLbl.Size = UDim2.new(1, 0, 1, 0)
    indivHeaderLbl.BackgroundTransparency = 1
    indivHeaderLbl.Text = "INDIVIDUAL BODY PARTS"
    indivHeaderLbl.TextColor3 = Theme.textDim
    indivHeaderLbl.Font = Enum.Font.GothamBold
    indivHeaderLbl.TextSize = 9
    indivHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
    indivHeaderLbl.Parent = indivHeaderWrap

    -- 6 Limb Definitions (root.73.124 @ PC 7625..7832)
    local LIMB_GROUPS = {
        {
            id    = "Head",
            name  = "Head (Face, Hats, Nametag)",
            desc  = "Hides head, all hats, hair, face decals & player billboard",
            parts = { "Head" },
        },
        {
            id    = "Torso",
            name  = "Torso",
            desc  = "Hides main body (Torso, UpperTorso, LowerTorso)",
            parts = { "Torso", "UpperTorso", "LowerTorso" },
        },
        {
            id    = "Left Arm",
            name  = "Left Arm",
            desc  = "Hides Left Arm / UpperArm / LowerArm / LeftHand",
            parts = { "Left Arm", "LeftUpperArm", "LeftLowerArm", "LeftHand" },
        },
        {
            id    = "Right Arm",
            name  = "Right Arm",
            desc  = "Hides Right Arm / UpperArm / LowerArm / RightHand",
            parts = { "Right Arm", "RightUpperArm", "RightLowerArm", "RightHand" },
        },
        {
            id    = "Left Leg",
            name  = "Left Leg",
            desc  = "Hides Left Leg / UpperLeg / LowerLeg / LeftFoot",
            parts = { "Left Leg", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" },
        },
        {
            id    = "Right Leg",
            name  = "Right Leg",
            desc  = "Hides Right Leg / UpperLeg / LowerLeg / RightFoot",
            parts = { "Right Leg", "RightUpperLeg", "RightLowerLeg", "RightFoot" },
        },
    }

    local limbRowWidgets = {}

    local function isPartHidden(partName)
        if savedConfig.hiddenLimbs and savedConfig.hiddenLimbs[partName] then
            return true
        end
        if _G.hiddenBodyParts and _G.hiddenBodyParts[partName] then
            return true
        end
        return false
    end

    local function isGroupHidden(group)
        for _, pName in ipairs(group.parts) do
            if isPartHidden(pName) then
                return true
            end
        end
        return false
    end

    -- Closure root.73.124.60: Update Master Limbs switch state
    local function updateMasterLimbSwitch(animate)
        local hiddenCount = 0
        for _, grp in ipairs(LIMB_GROUPS) do
            if isGroupHidden(grp) then
                hiddenCount = hiddenCount + 1
            end
        end
        if hiddenCount == 0 then
            masterStatusLbl.Text = "ALL SHOWN"
            masterStatusLbl.TextColor3 = Color3.fromRGB(80, 220, 140)
            setSwitchVisual(masterTrack, masterKnob, masterGlow, true, animate)
        elseif hiddenCount == #LIMB_GROUPS then
            masterStatusLbl.Text = "ALL HIDDEN"
            masterStatusLbl.TextColor3 = Color3.fromRGB(235, 75, 75)
            setSwitchVisual(masterTrack, masterKnob, masterGlow, false, animate)
        else
            masterStatusLbl.Text = "CUSTOM"
            masterStatusLbl.TextColor3 = Color3.fromRGB(240, 180, 60)
            local bgCol   = Color3.fromRGB(18, 18, 22)
            local knobCol = Color3.fromRGB(140, 140, 150)
            local knobPos = UDim2.new(0, 3, 0.5, -8)
            if animate then
                playTween(masterTrack, { BackgroundColor3 = bgCol }, 0.25)
                playTween(masterKnob, { BackgroundColor3 = knobCol, Position = knobPos }, 0.25, Enum.EasingStyle.Back)
                if masterGlow then playTween(masterGlow, { Transparency = 1 }, 0.25) end
            else
                masterTrack.BackgroundColor3 = bgCol
                masterKnob.BackgroundColor3 = knobCol
                masterKnob.Position = knobPos
                if masterGlow then masterGlow.Transparency = 1 end
            end
        end
    end

    -- Closure root.73.124.61: Set individual limb group hidden/shown
    local function setLimbGroupHidden(group, hideBool, skipMasterUpdate, animate)
        if animate == nil then animate = true end
        for _, partName in ipairs(group.parts) do
            if hideBool then
                _G.hiddenBodyParts[partName] = true
                savedConfig.hiddenLimbs[partName] = true
            else
                _G.hiddenBodyParts[partName] = nil
                savedConfig.hiddenLimbs[partName] = nil
            end
        end
        saveConfig()
        local w = limbRowWidgets[group.id]
        if w then
            local shown = not hideBool
            w.statusLbl.Text = shown and "VISIBLE" or "HIDDEN"
            w.statusLbl.TextColor3 = shown and Color3.fromRGB(80, 220, 140) or Color3.fromRGB(235, 75, 75)
            setSwitchVisual(w.track, w.knob, w.glowStroke, shown, animate)
        end
        if not skipMasterUpdate then
            updateMasterLimbSwitch(true)
        end
    end

    -- Closure root.73.124.62: Master Limbs toggle click
    masterHitBtn.MouseButton1Click:Connect(function()
        local hiddenCount = 0
        for _, grp in ipairs(LIMB_GROUPS) do
            if isGroupHidden(grp) then
                hiddenCount = hiddenCount + 1
            end
        end
        local hideAll = (hiddenCount == 0)
        for _, grp in ipairs(LIMB_GROUPS) do
            setLimbGroupHidden(grp, hideAll, true, true)
        end
        updateMasterLimbSwitch(true)
    end)

    -- Create individual limb cards
    for idx, grp in ipairs(LIMB_GROUPS) do
        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, 44)
        card.BackgroundColor3 = Theme.surface
        card.BorderSizePixel = 0
        card.LayoutOrder = 3 + idx
        card.Parent = limbsPage
        addCorner(card, 10)

        local st = Instance.new("UIStroke", card)
        st.Color = Color3.fromRGB(255, 255, 255)
        st.Thickness = 1
        st.Transparency = 0.9

        local textWrap = Instance.new("Frame")
        textWrap.Size = UDim2.new(1, -125, 1, 0)
        textWrap.Position = UDim2.new(0, 14, 0, 0)
        textWrap.BackgroundTransparency = 1
        textWrap.Parent = card

        local titleLbl = Instance.new("TextLabel")
        titleLbl.Size = UDim2.new(1, 0, 0, 20)
        titleLbl.Position = UDim2.new(0, 0, 0, 5)
        titleLbl.BackgroundTransparency = 1
        titleLbl.Text = grp.name
        titleLbl.TextColor3 = Color3.fromRGB(240, 240, 248)
        titleLbl.Font = Enum.Font.GothamBold
        titleLbl.TextSize = 11
        titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.Parent = textWrap

        local descLbl = Instance.new("TextLabel")
        descLbl.Size = UDim2.new(1, 0, 0, 16)
        descLbl.Position = UDim2.new(0, 0, 0, 23)
        descLbl.BackgroundTransparency = 1
        descLbl.Text = grp.desc
        descLbl.TextColor3 = Theme.textMuted
        descLbl.Font = Enum.Font.Gotham
        descLbl.TextSize = 9
        descLbl.TextXAlignment = Enum.TextXAlignment.Left
        descLbl.TextTruncate = Enum.TextTruncate.AtEnd
        descLbl.Parent = textWrap

        local currentlyHidden = isGroupHidden(grp)
        local statusLbl = Instance.new("TextLabel")
        statusLbl.Size = UDim2.new(0, 52, 1, 0)
        statusLbl.Position = UDim2.new(1, -112, 0, 0)
        statusLbl.BackgroundTransparency = 1
        statusLbl.Font = Enum.Font.GothamBold
        statusLbl.TextSize = 9
        statusLbl.TextXAlignment = Enum.TextXAlignment.Right
        statusLbl.Text = currentlyHidden and "HIDDEN" or "VISIBLE"
        statusLbl.TextColor3 = currentlyHidden and Color3.fromRGB(235, 75, 75) or Color3.fromRGB(80, 220, 140)
        statusLbl.Parent = card

        local trk, knb, glw = createLimbToggleSwitch(card, -54, -11)
        setSwitchVisual(trk, knb, glw, not currentlyHidden, false)

        local hitBtn = Instance.new("TextButton")
        hitBtn.Size = UDim2.new(1, 0, 1, 0)
        hitBtn.BackgroundTransparency = 1
        hitBtn.Text = ""
        hitBtn.ZIndex = 5
        hitBtn.Parent = card

        hitBtn.MouseEnter:Connect(function()
            playTween(card, { BackgroundColor3 = Theme.surfaceHover }, 0.2)
        end)
        hitBtn.MouseLeave:Connect(function()
            playTween(card, { BackgroundColor3 = Theme.surface }, 0.2)
        end)

        limbRowWidgets[grp.id] = {
            statusLbl  = statusLbl,
            track      = trk,
            knob       = knb,
            glowStroke = glw,
        }

        hitBtn.MouseButton1Click:Connect(function()
            local nowHidden = isGroupHidden(grp)
            setLimbGroupHidden(grp, not nowHidden, false, true)
        end)
    end

    -- Closure root.73.124.66: Sync all limb switches from state
    syncLimbsUIFromState = function()
        for _, grp in ipairs(LIMB_GROUPS) do
            local hid = isGroupHidden(grp)
            local w = limbRowWidgets[grp.id]
            if w then
                local shown = not hid
                w.statusLbl.Text = shown and "VISIBLE" or "HIDDEN"
                w.statusLbl.TextColor3 = shown and Color3.fromRGB(80, 220, 140) or Color3.fromRGB(235, 75, 75)
                setSwitchVisual(w.track, w.knob, w.glowStroke, shown, false)
            end
        end
        updateMasterLimbSwitch(false)
    end

    -- Closure root.73.124.67: RenderStepped Limb Hider on Reanim Clone
    RunService.RenderStepped:Connect(function()
        if not zenApi or type(zenApi.get_clone) ~= "function" then return end
        local cloneChar = zenApi.get_clone()
        if not cloneChar then return end
        if not _G.hiddenBodyParts or next(_G.hiddenBodyParts) == nil then return end

        for partName, isHid in pairs(_G.hiddenBodyParts) do
            if isHid then
                local part = cloneChar:FindFirstChild(partName)
                if part and part:IsA("BasePart") then
                    part.LocalTransparencyModifier = 1
                    part.Transparency = 1
                end
                if partName == "Head" then
                    for _, desc in ipairs(cloneChar:GetDescendants()) do
                        if desc:IsA("Decal") then
                            desc.Transparency = 1
                        elseif desc:IsA("Accessory") then
                            local handle = desc:FindFirstChild("Handle")
                            if handle and handle:IsA("BasePart") then
                                handle.LocalTransparencyModifier = 1
                                handle.Transparency = 1
                            end
                        end
                    end
                    local hum = cloneChar:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.DisplayName = ""
                        hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
                        hum.NameDisplayDistance = 100
                        hum.HealthDisplayDistance = 100
                    end
                end
            end
        end
    end)

    limbsPage.CanvasSize = UDim2.new(0, 0, 0, (#LIMB_GROUPS * 56) + 80)

    -- ANIMATION LIST POPULATOR & PLAYBACK ENGINE (root.73.124.68 .. 72)
    local ROW_HEIGHT         = 38
    local pendingAnimBindObj = nil
    local selectedAnimName   = nil
    local renderedRowMap     = {}

    -- Closure root.73.124.68: Play or toggle an animation entry
    local function playOrToggleAnimation(animEntry)
        local reanimated = false
        if zenApi and type(zenApi.is_reanimated) == "function" then
            pcall(function() reanimated = zenApi.is_reanimated() end)
        end
        if not reanimated then
            warn("Zen Reanimations: Enable Reanimation first to play animations!")
            return
        end
        if not animEntry or not animEntry.path then
            warn("Zen Reanimations: Invalid animation entry")
            return
        end

        if nowPlayingName == animEntry.name then
            isPlayingManual = false
            nowPlayingName = nil
            if zenApi and type(zenApi.stop_animation) == "function" then
                pcall(zenApi.stop_animation)
            end
            selectedAnimName = nil
            updateNowPlayingUI(nil)
            return
        end

        isPlayingManual = true
        selectedAnimName = animEntry.name
        nowPlayingName = animEntry.name
        updateNowPlayingUI("Loading " .. tostring(animEntry.name) .. "...")

        task.spawn(function()
            if zenApi and type(zenApi.stop_animation) == "function" then
                pcall(zenApi.stop_animation)
            end
            task.wait()

            local playPath = animEntry.path
            if type(playPath) == "string" and playPath:sub(1, 4) ~= "http" and #playPath > 800 and not playPath:find("angoorreanim_cache", 1, true) then
                if type(writefile) == "function" then
                    pcall(function()
                        if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("angoorreanim_cache") then
                            makefolder("angoorreanim_cache")
                        end
                        local safeName = tostring(animEntry.name):gsub("[^%w%._%-]", "_")
                        local cachedPath = "angoorreanim_cache/Custom_" .. safeName .. ".lua"
                        writefile(cachedPath, playPath)
                        playPath = cachedPath
                        animEntry.path = cachedPath
                        for _, c in ipairs(savedConfig.customAnims or {}) do
                            if c.name == animEntry.name then
                                c.script = cachedPath
                            end
                        end
                        pcall(saveConfig)
                    end)
                end
            end

            local res = zenApi.play_animation(playPath, currentSpeed)
            if type(res) == "string" then
                warn("Zen Reanimations Error:", res)
                task.wait(0.05)
                local retryRes = zenApi.play_animation(playPath, currentSpeed)
                if type(retryRes) == "string" then
                    warn("Zen Reanimations Error (retry):", retryRes)
                    isPlayingManual = false
                    nowPlayingName = nil
                    selectedAnimName = nil
                    updateNowPlayingUI(nil)
                    return
                end
            end
            nowPlayingName = animEntry.name
            selectedAnimName = animEntry.name
            updateNowPlayingUI(animEntry.name)
        end)
    end

    -- Closure root.73.124.69: Populate Fun / Favs / Custom animation list
    populateList = function()
        for _, child in ipairs(animListScroll:GetChildren()) do
            if child:IsA("Frame") or child:IsA("TextButton") or child:IsA("TextLabel") then
                child:Destroy()
            end
        end
        table.clear(renderedRowMap)

        local query = tostring(searchBox.Text or ""):lower()
        local filtered = {}

        for _, item in ipairs(allAnimations) do
            local isCust = (item.isCustom == true) or (item.category == "Custom")
            if activeSubTab == "Favs" then
                if savedConfig.favs[item.name] and (query == "" or item.name:lower():find(query, 1, true)) then
                    table.insert(filtered, item)
                end
            elseif activeSubTab == "Custom" then
                -- Custom tab removed — skip
            else
                if item.category ~= "Recorded" and (query == "" or item.name:lower():find(query, 1, true)) then
                    table.insert(filtered, item)
                end
            end
        end

        if activeSubTab == "Favs" then
            emptyFavsLabel.Visible = (#filtered == 0)
            emptyCustomLabel.Visible = false
        elseif activeSubTab == "Custom" then
            emptyFavsLabel.Visible = false
            emptyCustomLabel.Visible = (#filtered == 0)
        else
            emptyFavsLabel.Visible = false
            emptyCustomLabel.Visible = false
        end

        local defaultPageSize = 100
        if query ~= "" then
            listShowCount = #filtered
        else
            if not listShowCount or listShowCount < defaultPageSize then
                listShowCount = defaultPageSize
            end
        end

        local showCount = math.min(listShowCount, #filtered)
        for i = 1, showCount do
            if i % 20 == 0 then
                task.wait()
            end
            local animEntry = filtered[i]
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -6, 0, ROW_HEIGHT)
            row.BackgroundColor3 = Theme.surface
            row.BorderSizePixel = 0
            row.LayoutOrder = i
            row.Parent = animListScroll
            addCorner(row, 6)

            local isSel = (selectedAnimName == animEntry.name)
            local rowStroke = addStroke(
                row,
                isSel and Theme.accent or Theme.divider,
                1,
                isSel and 0 or 0.5
            )

            -- Favorite Star Button
            local starBtn = Instance.new("TextButton")
            starBtn.Size = UDim2.new(0, 24, 1, 0)
            starBtn.Position = UDim2.new(0, 4, 0, 0)
            starBtn.BackgroundTransparency = 1
            local isFav = savedConfig.favs[animEntry.name] == true
            starBtn.Text = isFav and "★" or "☆"
            starBtn.TextColor3 = isFav and Color3.fromRGB(255, 215, 0) or Theme.textMuted
            starBtn.Font = Enum.Font.GothamBold
            starBtn.TextSize = 14
            starBtn.Parent = row

            starBtn.MouseButton1Click:Connect(function()
                if savedConfig.favs[animEntry.name] then
                    savedConfig.favs[animEntry.name] = nil
                    starBtn.Text = "☆"
                    starBtn.TextColor3 = Theme.textMuted
                else
                    savedConfig.favs[animEntry.name] = true
                    starBtn.Text = "★"
                    starBtn.TextColor3 = Color3.fromRGB(255, 215, 0)
                end
                saveConfig()
                if activeSubTab == "Favs" then
                    populateList()
                end
            end)

            local isCustomEntry = (animEntry.isCustom == true) or (animEntry.category == "Custom") or (animEntry.category == "Recorded")
            local nameBtn = Instance.new("TextButton")
            nameBtn.Size = UDim2.new(1, isCustomEntry and -108 or -78, 1, 0)
            nameBtn.Position = UDim2.new(0, 30, 0, 0)
            nameBtn.BackgroundTransparency = 1
            nameBtn.RichText = true
            if isCustomEntry then
                nameBtn.Text = animEntry.name .. ' <font color="rgb(80,210,255)">[CUSTOM]</font>'
            else
                nameBtn.Text = animEntry.name
            end
            nameBtn.TextColor3 = isSel and Theme.accent or Theme.text
            nameBtn.Font = isSel and Enum.Font.GothamBold or Enum.Font.GothamMedium
            nameBtn.TextSize = 11
            nameBtn.TextXAlignment = Enum.TextXAlignment.Left
            nameBtn.TextTruncate = Enum.TextTruncate.AtEnd
            nameBtn.Parent = row

            renderedRowMap[animEntry.name] = {
                stroke = rowStroke,
                btn    = nameBtn,
                star   = starBtn,
            }

            nameBtn.MouseEnter:Connect(function()
                if selectedAnimName ~= animEntry.name then
                    playTween(row, { BackgroundColor3 = Theme.surfaceHover }, 0.15)
                end
            end)
            nameBtn.MouseLeave:Connect(function()
                if selectedAnimName ~= animEntry.name then
                    playTween(row, { BackgroundColor3 = Theme.surface }, 0.15)
                end
            end)
            nameBtn.MouseButton1Click:Connect(function()
                playOrToggleAnimation(animEntry)
                for entryName, widgets in pairs(renderedRowMap) do
                    local active = (selectedAnimName == entryName)
                    widgets.stroke.Color = active and Theme.accent or Theme.divider
                    widgets.stroke.Transparency = active and 0 or 0.5
                    widgets.btn.TextColor3 = active and Theme.accent or Theme.text
                    widgets.btn.Font = active and Enum.Font.GothamBold or Enum.Font.GothamMedium
                end
            end)

            -- Keybind Button
            local curBind = savedConfig.binds[animEntry.name]
            local bindBtn = Instance.new("TextButton")
            bindBtn.Size = UDim2.new(0, 38, 0, 22)
            bindBtn.Position = UDim2.new(1, isCustomEntry and -72 or -44, 0.5, -11)
            bindBtn.BackgroundColor3 = Theme.input
            bindBtn.Text = curBind and ("[" .. curBind .. "]") or "[+]"
            bindBtn.TextColor3 = curBind and Theme.accent or Theme.textMuted
            bindBtn.Font = Enum.Font.GothamSemibold
            bindBtn.TextSize = 10
            bindBtn.Parent = row
            addCorner(bindBtn, 4)
            addStroke(bindBtn, Theme.divider, 1, 0)

            bindBtn.MouseButton1Click:Connect(function()
                if pendingAnimBindObj and pendingAnimBindObj.name == animEntry.name then
                    pendingAnimBindObj = nil
                    local b = savedConfig.binds[animEntry.name]
                    bindBtn.Text = b and ("[" .. b .. "]") or "[+]"
                    bindBtn.TextColor3 = b and Theme.accent or Theme.textMuted
                else
                    pendingAnimBindObj = { name = animEntry.name, btn = bindBtn }
                    bindBtn.Text = "[?]"
                    bindBtn.TextColor3 = Color3.fromRGB(255, 180, 50)
                end
            end)

            -- Delete Custom Animation Button
            if isCustomEntry then
                local delBtn = Instance.new("TextButton")
                delBtn.Size = UDim2.new(0, 24, 0, 22)
                delBtn.Position = UDim2.new(1, -28, 0.5, -11)
                delBtn.BackgroundColor3 = Theme.surface
                delBtn.Text = "✕"
                delBtn.TextColor3 = Theme.textMuted
                delBtn.Font = Enum.Font.GothamBold
                delBtn.TextSize = 10
                delBtn.Parent = row
                addCorner(delBtn, 4)
                addStroke(delBtn, Theme.divider, 1, 0)

                delBtn.MouseButton1Click:Connect(function()
                    for idxAll = #allAnimations, 1, -1 do
                        if allAnimations[idxAll].name == animEntry.name then
                            table.remove(allAnimations, idxAll)
                        end
                    end
                    for idxCust = #savedConfig.customAnims, 1, -1 do
                        if savedConfig.customAnims[idxCust].name == animEntry.name then
                            table.remove(savedConfig.customAnims, idxCust)
                        end
                    end
                    savedConfig.favs[animEntry.name] = nil
                    savedConfig.binds[animEntry.name] = nil
                    saveConfig()
                    populateList()
                end)
            end
        end

        if showCount < #filtered and query == "" then
            local moreBtn = Instance.new("TextButton")
            moreBtn.Size = UDim2.new(1, -6, 0, 40)
            moreBtn.BackgroundColor3 = Theme.bgCard
            moreBtn.Text = "Scroll for more  ·  " .. tostring(showCount) .. "/" .. tostring(#filtered)
            moreBtn.TextColor3 = Theme.textMuted
            moreBtn.Font = Enum.Font.GothamMedium
            moreBtn.TextSize = 11
            moreBtn.LayoutOrder = showCount + 1
            moreBtn.Parent = animListScroll
            addCorner(moreBtn, 8)
            addStroke(moreBtn, Theme.divider, 1, 0.3)

            moreBtn.MouseButton1Click:Connect(function()
                listShowCount = (listShowCount or defaultPageSize) + defaultPageSize
                moreBtn.Text = "Loading..."
                task.defer(populateList)
            end)
        end

        local extraSpace = (showCount < #filtered and query == "") and 48 or 8
        animListScroll.CanvasSize = UDim2.new(0, 0, 0, math.max(showCount, 1) * (ROW_HEIGHT + 4) + extraSpace)
    end

    -- Closure root.73.124.70: Infinite scroll pagination on animListScroll
    local loadingMorePage = false
    animListScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
        if loadingMorePage then return end
        local q = tostring(searchBox.Text or ""):lower()
        if q ~= "" then return end
        if activeSubTab == "Favs" or activeSubTab == "Custom" then return end
        if animListScroll.CanvasSize.Y.Offset <= animListScroll.AbsoluteSize.Y + 4 then return end
        if animListScroll.CanvasPosition.Y >= (animListScroll.CanvasSize.Y.Offset - animListScroll.AbsoluteSize.Y - 80) then
            loadingMorePage = true
            listShowCount = (listShowCount or 100) + 100
            task.defer(function()
                pcall(populateList)
                loadingMorePage = false
            end)
        end
    end)

    -- Closure root.73.124.71: Debounced search input handler
    local searchGeneration = 0
    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        searchGeneration = searchGeneration + 1
        local myGen = searchGeneration
        listShowCount = 100
        task.delay(0.18, function()
            if searchGeneration == myGen then
                pcall(populateList)
            end
        end)
    end)

    -- Closure root.73.124.72: Refresh Binds Tab
    refreshBindsTab = function()
        for _, child in ipairs(bindsPage:GetChildren()) do
            if child:IsA("Frame") then
                child:Destroy()
            end
        end
        local bindEntries = {}
        for animName, keyName in pairs(savedConfig.binds) do
            local matchedPath = nil
            for _, item in ipairs(allAnimations) do
                if item.name == animName then
                    matchedPath = item.path
                    break
                end
            end
            if matchedPath then
                table.insert(bindEntries, {
                    name = animName,
                    path = matchedPath,
                    key  = keyName,
                })
            end
        end
        table.sort(bindEntries, function(a, b)
            return a.name:lower() < b.name:lower()
        end)
        emptyBindsLabel.Visible = (#bindEntries == 0)

        for idx, entry in ipairs(bindEntries) do
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -6, 0, 36)
            row.BackgroundColor3 = Theme.surface
            row.BorderSizePixel = 0
            row.LayoutOrder = idx + 1
            row.Parent = bindsPage
            addCorner(row, 6)
            addStroke(row, Theme.divider, 1, 0.4)

            local playBtn = Instance.new("TextButton")
            playBtn.Size = UDim2.new(1, -120, 1, 0)
            playBtn.Position = UDim2.new(0, 12, 0, 0)
            playBtn.BackgroundTransparency = 1
            playBtn.Text = entry.name
            playBtn.TextColor3 = Theme.text
            playBtn.Font = Enum.Font.GothamMedium
            playBtn.TextSize = 11
            playBtn.TextXAlignment = Enum.TextXAlignment.Left
            playBtn.TextTruncate = Enum.TextTruncate.AtEnd
            playBtn.Parent = row

            playBtn.MouseButton1Click:Connect(function()
                playOrToggleAnimation(entry)
            end)

            local keyBtn = Instance.new("TextButton")
            keyBtn.Size = UDim2.new(0, 48, 0, 24)
            keyBtn.Position = UDim2.new(1, -100, 0.5, -12)
            keyBtn.BackgroundColor3 = Theme.input
            keyBtn.Text = "[" .. tostring(entry.key) .. "]"
            keyBtn.TextColor3 = Theme.accent
            keyBtn.Font = Enum.Font.GothamBold
            keyBtn.TextSize = 10
            keyBtn.Parent = row
            addCorner(keyBtn, 4)
            addStroke(keyBtn, Theme.divider, 1, 0)

            keyBtn.MouseButton1Click:Connect(function()
                if pendingAnimBindObj and pendingAnimBindObj.name == entry.name then
                    pendingAnimBindObj = nil
                    keyBtn.Text = "[" .. tostring(entry.key) .. "]"
                    keyBtn.TextColor3 = Theme.accent
                else
                    pendingAnimBindObj = { name = entry.name, btn = keyBtn }
                    keyBtn.Text = "[?]"
                    keyBtn.TextColor3 = Color3.fromRGB(255, 180, 50)
                end
            end)

            local unbindBtn = Instance.new("TextButton")
            unbindBtn.Size = UDim2.new(0, 42, 0, 24)
            unbindBtn.Position = UDim2.new(1, -48, 0.5, -12)
            unbindBtn.BackgroundColor3 = Theme.surface
            unbindBtn.Text = "Unbind"
            unbindBtn.TextColor3 = Theme.textMuted
            unbindBtn.Font = Enum.Font.GothamSemibold
            unbindBtn.TextSize = 9
            unbindBtn.Parent = row
            addCorner(unbindBtn, 4)
            addStroke(unbindBtn, Theme.divider, 1, 0)

            unbindBtn.MouseEnter:Connect(function()
                playTween(unbindBtn, { BackgroundColor3 = Theme.dangerHover, TextColor3 = Theme.accent }, 0.15)
            end)
            unbindBtn.MouseLeave:Connect(function()
                playTween(unbindBtn, { BackgroundColor3 = Theme.surface, TextColor3 = Theme.textMuted }, 0.15)
            end)
            unbindBtn.MouseButton1Click:Connect(function()
                savedConfig.binds[entry.name] = nil
                saveConfig()
                refreshBindsTab()
            end)
        end

        bindsPage.CanvasSize = UDim2.new(0, 0, 0, 26 + (#bindEntries * 42))
    end

    -- 6. BANG REANIMATION TAB (root.73.124 @ PC 3248..4200, closures 73..80)
    local bangPage = Instance.new("Frame")
    bangPage.Size = UDim2.new(1, -20, 1, -90)
    bangPage.Position = UDim2.new(0, 10, 0, 48)
    bangPage.BackgroundTransparency = 1
    bangPage.Visible = false
    bangPage.Parent = bodyContainer

    local bangTargetInput = Instance.new("TextBox")
    bangTargetInput.Size = UDim2.new(1, 0, 0, 30)
    bangTargetInput.Position = UDim2.new(0, 0, 0, 0)
    bangTargetInput.BackgroundColor3 = Theme.input
    bangTargetInput.PlaceholderText = "Target username..."
    bangTargetInput.Text = ""
    bangTargetInput.TextColor3 = Theme.text
    bangTargetInput.Font = Enum.Font.Gotham
    bangTargetInput.TextSize = 12
    bangTargetInput.ClearTextOnFocus = false
    bangTargetInput.Parent = bangPage
    addCorner(bangTargetInput, 8)
    addStroke(bangTargetInput, Theme.border, 1, 0.4)

    local bangAnimSearch = Instance.new("TextBox")
    bangAnimSearch.Size = UDim2.new(1, 0, 0, 28)
    bangAnimSearch.Position = UDim2.new(0, 0, 0, 36)
    bangAnimSearch.BackgroundColor3 = Theme.input
    bangAnimSearch.PlaceholderText = "Search animations..."
    bangAnimSearch.Text = ""
    bangAnimSearch.TextColor3 = Theme.text
    bangAnimSearch.Font = Enum.Font.Gotham
    bangAnimSearch.TextSize = 12
    bangAnimSearch.ClearTextOnFocus = false
    bangAnimSearch.Parent = bangPage
    addCorner(bangAnimSearch, 8)
    addStroke(bangAnimSearch, Theme.border, 1, 0.4)

    local bangSelectedLbl = Instance.new("TextLabel")
    bangSelectedLbl.Size = UDim2.new(1, 0, 0, 16)
    bangSelectedLbl.Position = UDim2.new(0, 0, 0, 68)
    bangSelectedLbl.BackgroundTransparency = 1
    bangSelectedLbl.Text = "Bang reanim: (none)"
    bangSelectedLbl.TextColor3 = Theme.textMuted
    bangSelectedLbl.Font = Enum.Font.GothamSemibold
    bangSelectedLbl.TextSize = 11
    bangSelectedLbl.TextXAlignment = Enum.TextXAlignment.Left
    bangSelectedLbl.Parent = bangPage

    local bangAnimScroll = Instance.new("ScrollingFrame")
    bangAnimScroll.Size = UDim2.new(1, 0, 1, -160)
    bangAnimScroll.Position = UDim2.new(0, 0, 0, 88)
    bangAnimScroll.BackgroundColor3 = Theme.surface
    bangAnimScroll.BorderSizePixel = 0
    bangAnimScroll.ScrollBarThickness = 3
    bangAnimScroll.Parent = bangPage
    addCorner(bangAnimScroll, 8)

    local bangListLayout = Instance.new("UIListLayout", bangAnimScroll)
    bangListLayout.Padding = UDim.new(0, 4)

    local bangListPad = Instance.new("UIPadding", bangAnimScroll)
    bangListPad.PaddingTop = UDim.new(0, 4)
    bangListPad.PaddingLeft = UDim.new(0, 4)
    bangListPad.PaddingRight = UDim.new(0, 4)

    local selectedBangAnim   = nil
    local lastBangTargetName = ""
    local bangLockActive     = false
    local bangLockMode       = nil
    local bangLockConnObj    = nil
    local bangStatus         = nil

    -- Closure root.73.124.73: Find player by exact or partial Name / DisplayName
    local function findTargetPlayer(queryStr)
        if not queryStr or queryStr == "" then return nil end
        local q = queryStr:lower()
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Name:lower() == q or p.DisplayName:lower() == q then
                return p
            end
        end
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Name:lower():find(q, 1, true) or p.DisplayName:lower():find(q, 1, true) then
                return p
            end
        end
        return nil
    end

    -- Closure root.73.124.74: Restore character humanoid & root physics cleanly
    local function restoreCharacterPhysics(charModel)
        if not charModel then return end
        pcall(function()
            local rootPart = charModel:FindFirstChild("HumanoidRootPart")
            local hum      = charModel:FindFirstChildWhichIsA("Humanoid")
            if rootPart then
                rootPart.Anchored = false
                rootPart.AssemblyLinearVelocity = Vector3.zero
                rootPart.AssemblyAngularVelocity = Vector3.zero
            end
            if hum then
                hum.Sit = false
                hum.PlatformStand = false
                hum.AutoRotate = true
                hum.WalkSpeed = 16
                hum.JumpPower = 50
                hum.JumpHeight = 7.2
                hum:SetStateEnabled(Enum.HumanoidStateType.Running, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                task.defer(function()
                    if hum and hum.Parent then
                        hum.PlatformStand = false
                        hum.WalkSpeed = 16
                        hum.JumpPower = 50
                        hum:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
                    end
                end)
            end
        end)
    end

    -- Closure root.73.124.75: Stop Bang Reanimation Lock
    stopBang = function()
        bangLockActive = false
        bangLockMode = nil
        if bangLockConnObj then
            pcall(function() bangLockConnObj:Disconnect() end)
            bangLockConnObj = nil
        end
        pcall(function() RunService:UnbindFromRenderStep("ZenBangLock") end)
        safeRestoreCollisions()
        safeStopAntiFling()
        safeResetVelocityHooks()
        pcall(function()
            if zenApi and type(zenApi.stop_animation) == "function" then
                zenApi.stop_animation()
            end
        end)
        restoreCharacterPhysics(LocalPlayer and LocalPlayer.Character)
        pcall(function()
            if zenApi and type(zenApi.get_real_character) == "function" then
                restoreCharacterPhysics(zenApi.get_real_character())
            end
        end)
        task.spawn(function()
            for _ = 1, 8 do
                task.wait(0.05)
                restoreCharacterPhysics(LocalPlayer and LocalPlayer.Character)
                pcall(function()
                    if zenApi and type(zenApi.get_real_character) == "function" then
                        restoreCharacterPhysics(zenApi.get_real_character())
                    end
                end)
            end
        end)
        if bangStatus then
            bangStatus.Text = "Idle — click same button to stop"
        end
    end

    -- Closure root.73.124.76: Start Bang Reanimation Lock ("face" or "back")
    local function startBangReanim(modeKey)
        local typed = tostring(bangTargetInput.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
        local queryToUse = (typed ~= "") and typed or lastBangTargetName
        local targetPlr = findTargetPlayer(queryToUse)
        if not targetPlr or not targetPlr.Character then
            if bangStatus then bangStatus.Text = "Invalid target" end
            return
        end
        if not LocalPlayer or not LocalPlayer.Character then
            if bangStatus then bangStatus.Text = "No character" end
            return
        end
        if bangLockActive and bangLockMode == modeKey then
            stopBang()
            return
        end
        stopBang()
        bangLockActive = true
        bangLockMode = modeKey
        lastBangTargetName = targetPlr.Name

        if bangStatus then
            local prefix = (modeKey == "face") and "Face Bang → " or "Backshots → "
            bangStatus.Text = prefix .. targetPlr.Name
        end

        local offsetY = (modeKey == "face") and 1.65 or 0
        local offsetZ = (modeKey == "face") and -0.55 or 1.5
        local yawDeg  = (modeKey == "face") and 180 or 0

        if selectedBangAnim and selectedBangAnim.path then
            task.spawn(function()
                pcall(function()
                    if not zenApi.is_reanimated() then
                        zenApi.reanimate(true)
                        updateReanimBtnVisual()
                    end
                    zenApi.play_animation(selectedBangAnim.path, currentSpeed)
                end)
            end)
        end

        local function collectLocalRoots()
            local list = {}
            if zenApi and type(zenApi.get_real_character) == "function" then
                local realChar = zenApi.get_real_character()
                if realChar and realChar.Parent then
                    local r = realChar:FindFirstChild("HumanoidRootPart")
                    if r then
                        table.insert(list, { root = r, char = realChar })
                    end
                end
            end
            if LocalPlayer.Character then
                local r = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if r then
                    local already = false
                    for _, item in ipairs(list) do
                        if item.root == r then
                            already = true
                            break
                        end
                    end
                    if not already then
                        table.insert(list, { root = r, char = LocalPlayer.Character })
                    end
                end
            end
            return list
        end

        local function stepLock()
            if not bangLockActive then return end
            local liveTarget = Players:FindFirstChild(lastBangTargetName) or targetPlr
            if not liveTarget or not liveTarget.Character then return end
            local targetRoot = liveTarget.Character:FindFirstChild("HumanoidRootPart")
            if not targetRoot then return end

            local posOffset = CFrame.new(0, offsetY, offsetZ)
            local rotOffset = CFrame.Angles(0, math.rad(yawDeg), 0)
            local desiredCF = (targetRoot.CFrame * posOffset) * rotOffset

            for _, entry in ipairs(collectLocalRoots()) do
                entry.root.CFrame = desiredCF
                entry.root.AssemblyLinearVelocity = targetRoot.AssemblyLinearVelocity
                entry.root.AssemblyAngularVelocity = Vector3.zero
                safeSyncPhysicsStep(entry.root, targetRoot)
                if entry.char then
                    local hum = entry.char:FindFirstChildWhichIsA("Humanoid")
                    if hum then
                        pcall(function()
                            hum.PlatformStand = true
                            hum.AutoRotate = false
                            hum.WalkSpeed = 0
                            hum:ChangeState(Enum.HumanoidStateType.Physics)
                        end)
                    end
                end
            end
        end

        stepLock()
        local stepName = "ZenBangLock"
        pcall(function() RunService:UnbindFromRenderStep(stepName) end)
        local hbConn = RunService.Heartbeat:Connect(stepLock)
        local rsConn = RunService.RenderStepped:Connect(stepLock)
        pcall(function()
            RunService:BindToRenderStep(stepName, Enum.RenderPriority.Camera.Value + 1, stepLock)
        end)

        bangLockConnObj = {
            Disconnect = function()
                pcall(function() hbConn:Disconnect() end)
                pcall(function() rsConn:Disconnect() end)
                pcall(function() RunService:UnbindFromRenderStep(stepName) end)
            end,
        }
    end

    -- Closure root.73.124.77: Populate Bang Animation selector list
    local populateBangAnimList
    populateBangAnimList = function()
        for _, child in ipairs(bangAnimScroll:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end
        local q = tostring(bangAnimSearch.Text or ""):lower()
        for _, animEntry in ipairs(allAnimations) do
            local cat = animEntry.category or "Reanims"
            if cat ~= "Unicorns" and (q == "" or animEntry.name:lower():find(q, 1, true)) then
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1, -8, 0, 26)
                local isSel = selectedBangAnim and (selectedBangAnim.name == animEntry.name)
                btn.BackgroundColor3 = isSel and Theme.surfaceHover or Theme.bgCard
                btn.Text = "  " .. animEntry.name
                btn.TextXAlignment = Enum.TextXAlignment.Left
                btn.TextColor3 = Theme.text
                btn.Font = Enum.Font.GothamSemibold
                btn.TextSize = 11
                btn.AutoButtonColor = false
                btn.Parent = bangAnimScroll
                addCorner(btn, 6)

                btn.MouseButton1Click:Connect(function()
                    selectedBangAnim = {
                        name = animEntry.name,
                        path = animEntry.path,
                    }
                    bangSelectedLbl.Text = "Bang reanim: " .. animEntry.name
                    if zenApi and type(zenApi.preload_animation) == "function" then
                        task.spawn(zenApi.preload_animation, animEntry.path)
                    end
                    populateBangAnimList()
                end)
            end
        end
        bangAnimScroll.CanvasSize = UDim2.new(0, 0, 0, bangListLayout.AbsoluteContentSize.Y + 8)
    end

    task.defer(populateBangAnimList)
    bangAnimSearch:GetPropertyChangedSignal("Text"):Connect(populateBangAnimList)

    local faceBangBtn = Instance.new("TextButton")
    faceBangBtn.Size = UDim2.new(0.48, -2, 0, 32)
    faceBangBtn.Position = UDim2.new(0, 0, 1, -52)
    faceBangBtn.BackgroundColor3 = Theme.surface
    faceBangBtn.Text = "Face Bang"
    faceBangBtn.TextColor3 = Theme.text
    faceBangBtn.Font = Enum.Font.GothamBold
    faceBangBtn.TextSize = 12
    faceBangBtn.Parent = bangPage
    addCorner(faceBangBtn, 10)

    local backshotsBtn = Instance.new("TextButton")
    backshotsBtn.Size = UDim2.new(0.48, -2, 0, 32)
    backshotsBtn.Position = UDim2.new(0.52, 2, 1, -52)
    backshotsBtn.BackgroundColor3 = Theme.surface
    backshotsBtn.Text = "Backshots"
    backshotsBtn.TextColor3 = Theme.text
    backshotsBtn.Font = Enum.Font.GothamBold
    backshotsBtn.TextSize = 12
    backshotsBtn.Parent = bangPage
    addCorner(backshotsBtn, 10)

    bangStatus = Instance.new("TextLabel")
    bangStatus.Size = UDim2.new(1, 0, 0, 14)
    bangStatus.Position = UDim2.new(0, 0, 1, -16)
    bangStatus.BackgroundTransparency = 1
    bangStatus.Text = "Idle — click same button to stop"
    bangStatus.TextColor3 = Theme.textMuted
    bangStatus.Font = Enum.Font.Gotham
    bangStatus.TextSize = 10
    bangStatus.TextXAlignment = Enum.TextXAlignment.Left
    bangStatus.Parent = bangPage

    local lastBangClickTick = 0
    local function onBangModeButton(modeKey)
        local now = tick()
        if (now - lastBangClickTick) < 0.2 then return end
        lastBangClickTick = now
        if bangLockActive and bangLockMode == modeKey then
            stopBang()
            return
        end
        startBangReanim(modeKey)
    end

    faceBangBtn.MouseButton1Click:Connect(function() onBangModeButton("face") end)
    backshotsBtn.MouseButton1Click:Connect(function() onBangModeButton("back") end)

    -- SUB-TAB SWITCHER (root.73.124.81)
    switchSubTab = function(tabName)
        activeSubTab = tabName
        for name, info in pairs(subTabButtons) do
            local isCurrent = (name == tabName)
            playTween(
                info.btn,
                {
                    BackgroundColor3       = isCurrent and Theme.accent or Color3.fromRGB(30, 30, 35),
                    BackgroundTransparency = isCurrent and 0 or 0.5,
                    TextColor3             = isCurrent and Color3.fromRGB(8, 8, 10) or Theme.textMuted,
                },
                0.2,
                Enum.EasingStyle.Quint
            )
            info.btn.Font = isCurrent and Enum.Font.GothamBold or Enum.Font.GothamMedium
        end

        local isListTab = (tabName == "Fun" or tabName == "Favs")
        bangPage.Visible   = (tabName == "Bang")
        listPage.Visible   = isListTab
        bindsPage.Visible  = (tabName == "Binds")
        speedPage.Visible  = (tabName == "Speed")
        statesPage.Visible = false
        limbsPage.Visible  = (tabName == "Limbs")

        local activePage = (isListTab and listPage)
            or (tabName == "Binds" and bindsPage)
            or (tabName == "Speed" and speedPage)
            or (tabName == "Limbs" and limbsPage)

        if activePage then
            activePage.Position = UDim2.new(0, 0, 0, 6)
            playTween(activePage, { Position = UDim2.new(0, 0, 0, 0) }, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end

        if tabName == "Favs" then
            searchBox.PlaceholderText = "Search favorites..."
            addCustomOpenBtn.Visible = false
            searchBox.Size = UDim2.new(1, 0, 0, 30)
            populateList()
        elseif tabName == "Fun" then
            listShowCount = 100
            searchBox.PlaceholderText = "Search animations..."
            addCustomOpenBtn.Visible = false
            searchBox.Size = UDim2.new(1, -96, 0, 30)
            populateList()
        elseif tabName == "Binds" then
            refreshBindsTab()
        elseif tabName == "Limbs" then
            syncLimbsUIFromState()
        elseif tabName == "Bang" then
            populateBangAnimList()
        end
    end

    -- STATE ANIMATIONS HEARTBEAT MONITOR (root.73.124.82)
    local currentAutoState = nil
    local stateTickCounter = 0

    -- States tab removed: state auto-play monitor disabled
    -- (kept variables so residual config load does not error)
    do end

    -- KEYBIND LISTENER (root.73.124.83)
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        local keyName = input.KeyCode.Name

        -- 1. Assigning an animation keybind
        if pendingAnimBindObj then
            savedConfig.binds[pendingAnimBindObj.name] = keyName
            saveConfig()
            if pendingAnimBindObj.btn then
                pendingAnimBindObj.btn.Text = "[" .. keyName .. "]"
                pendingAnimBindObj.btn.TextColor3 = Theme.accent
            end
            pendingAnimBindObj = nil
            return
        end

        -- 2. Assigning a speed preset keybind
        if pendingSpeedBindKey then
            savedConfig.speedBinds[pendingSpeedBindKey] = keyName
            saveConfig()
            local btn = speedBindButtons[pendingSpeedBindKey]
            if btn then
                btn.Text = "[" .. keyName .. "]"
                btn.TextColor3 = Theme.accent
            end
            pendingSpeedBindKey = nil
            return
        end

        if gameProcessed then return end

        -- 3. Triggering a speed preset keybind
        for spdStr, boundKey in pairs(savedConfig.speedBinds) do
            if boundKey == keyName then
                local numSpd = tonumber(spdStr)
                if numSpd then
                    applyPlaybackSpeed(numSpd)
                end
                return
            end
        end

        -- 4. Triggering an animation keybind
        for animName, boundKey in pairs(savedConfig.binds) do
            if boundKey == keyName then
                for _, item in ipairs(allAnimations) do
                    if item.name == animName then
                        playOrToggleAnimation(item)
                        return
                    end
                end
            end
        end
    end)

    -- Initial UI state sync (root.73.124.84)
    if zenApi then
        updateReanimBtnVisual()
        applyPlaybackSpeed(currentSpeed)
        task.defer(function()
            task.wait(0.15)
            if #allAnimations > 0 then
                pcall(populateList)
            end
        end)
    end
end

_G.buildAngoorReanimTab = buildAngoorReanimTab

end)()

-- UI BOOT (scoped function — Delta / Luau 200 local register limit)
-- Owner / co-admin chat-command system removed: no remote user, chat command or
-- co-admin grant can drive this client any more. Nothing listens for commands.

local function __4ktBuildUI()
print("[4kt Welder] building UI core...")
-- SCREEN GUI
pcall(function()
    local roots = {}
    if typeof(gethui) == "function" then
        local h = gethui(); if h then table.insert(roots, h) end
    end
    pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
    if PG then table.insert(roots, PG) end
    if LP and LP:FindFirstChild("PlayerGui") then table.insert(roots, LP.PlayerGui) end
    for _, r in ipairs(roots) do
        local old = r:FindFirstChild("4ktWelder")
        if old then pcall(function() old:Destroy() end) end
    end
end)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "4ktWelder"; ScreenGui.ResetOnSpawn = false; ScreenGui.IgnoreGuiInset = true; ScreenGui.DisplayOrder = 100
print("[4kt Welder] ScreenGui ok")
-- Delta-friendly parent order: gethui → CoreGui → PlayerGui
pcall(function()
    local h = (typeof(gethui) == "function" and gethui()) or nil
    if h then ScreenGui.Parent = h end
end)
if not ScreenGui.Parent then
    pcall(function()
        local cg = game:GetService("CoreGui")
        if typeof(cloneref) == "function" then cg = cloneref(cg) end
        ScreenGui.Parent = cg
    end)
end
if not ScreenGui.Parent then
    pcall(function()
        local pg = PG or (LP and LP:FindFirstChild("PlayerGui"))
        if pg then ScreenGui.Parent = pg end
    end)
end
if not ScreenGui.Parent then
    warn("[4kt Welder] cannot parent ScreenGui — aborting UI")
    print("[4kt Welder] cannot parent ScreenGui — aborting UI")
    return
end
print("[4kt Welder] ScreenGui parented to", ScreenGui.Parent.Name)

local RIYON_BG_IMAGE = "rbxassetid://72660622902200"

local Backdrop = Instance.new("Frame")
Backdrop.Name = "Backdrop"
Backdrop.Size = UDim2.fromScale(1, 1)
Backdrop.BackgroundColor3 = C.glassTint
Backdrop.BackgroundTransparency = 0.62
Backdrop.BorderSizePixel = 0
Backdrop.Visible = false
Backdrop.Parent = ScreenGui

local W, H = 510, 540
local Holder = Instance.new("Frame")
Holder.Name = "Holder"
Holder.BackgroundTransparency = 1
Holder.Size = UDim2.fromScale(1, 1)
Holder.Position = UDim2.fromOffset(0, 0)
Holder.Parent = ScreenGui
local Panel = Instance.new("Frame")
Panel.Name = "MainGUI"
Panel.Size = UDim2.fromOffset(W, H)
Panel.AnchorPoint = Vector2.new(1, 0.5)
Panel.Position = UDim2.new(1, -14, 0.55, 0)
Panel.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
Panel.BackgroundTransparency = 0.08
Panel.BorderSizePixel = 0
Panel.Active = true
Panel.Visible = false
Panel.ClipsDescendants = true
Panel.Parent = Holder
corner(Panel, 20)
-- UIScale MUST live on Panel (not Holder) so scale shrinks toward center on mobile
local PanelScale = Instance.new("UIScale")
PanelScale.Name = "PanelScale"
PanelScale.Scale = 1
PanelScale.Parent = Panel

local panelGrad = Instance.new("UIGradient")
panelGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 24, 24)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 8, 8)),
})
panelGrad.Rotation = 90
panelGrad.Parent = Panel

local PanelBgImg = Instance.new("ImageLabel")
PanelBgImg.Name = "BgImage"
PanelBgImg.Size = UDim2.fromScale(1, 1)
PanelBgImg.Position = UDim2.fromOffset(0, 0)
PanelBgImg.BackgroundTransparency = 1
PanelBgImg.Image = RIYON_BG_IMAGE
PanelBgImg.ImageColor3 = C.accent
PanelBgImg.ImageTransparency = 0.58
PanelBgImg.ScaleType = Enum.ScaleType.Crop
PanelBgImg.ZIndex = 0
PanelBgImg.Parent = Panel
corner(PanelBgImg, 20)

local panelStroke = stroke(Panel, C.accent, 1.5, 0)
local borderShimGrad = Instance.new("UIGradient")
borderShimGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0.0, 1),
    NumberSequenceKeypoint.new(0.2, 0.6),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.8, 0.6),
    NumberSequenceKeypoint.new(1.0, 1),
})
borderShimGrad.Rotation = 45
borderShimGrad.Parent = panelStroke
task.spawn(function()
    local angle = 45
    while Panel and Panel.Parent do
        if Panel.Visible then
            angle = (angle + 1.2) % 360
            borderShimGrad.Rotation = angle
        end
        task.wait(0.025)
    end
end)
registerThemed(panelStroke, "accent")

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.Position = UDim2.fromOffset(0, 0)
TitleBar.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
TitleBar.BackgroundTransparency = 0.25
TitleBar.BorderSizePixel = 0
TitleBar.ClipsDescendants = true
TitleBar.ZIndex = 10
TitleBar.Parent = Panel
-- match panel top radius so top edges stay rounded (UICorner does not clip children)
corner(TitleBar, 20)

-- FPS-bar / Riyon texture on upper bar (matches TopCapsule look)
local TitleBarBg = Instance.new("ImageLabel")
TitleBarBg.Name = "TitleBarBg"
TitleBarBg.Size = UDim2.fromScale(1, 1)
TitleBarBg.BackgroundTransparency = 1
TitleBarBg.Image = RIYON_BG_IMAGE
TitleBarBg.ImageColor3 = C.accent
TitleBarBg.ImageTransparency = 0.55
TitleBarBg.ScaleType = Enum.ScaleType.Crop
TitleBarBg.ZIndex = 10
TitleBarBg.Parent = TitleBar
corner(TitleBarBg, 20)

local titleDivider = Instance.new("Frame")
titleDivider.Size = UDim2.new(1, -24, 0, 1)
titleDivider.Position = UDim2.new(0, 12, 1, -1)
titleDivider.BackgroundColor3 = C.stroke
titleDivider.BackgroundTransparency = 0.35
titleDivider.BorderSizePixel = 0
titleDivider.ZIndex = 11
titleDivider.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Name = "BrandTitle"
Title.Size = UDim2.new(0, 155, 0, 22)
Title.Position = UDim2.new(0, 14, 0.5, -11)
Title.BackgroundTransparency = 1
Title.Text = "✦  4KT WELDER"
Title.TextColor3 = Color3.fromRGB(245, 245, 250)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 14
Title.ZIndex = 12
Title.Parent = TitleBar

-- Top specular hairline sheen across MainGUI
do
    local topSheen = Instance.new("Frame", Panel)
    topSheen.Name = "TopSpecular"
    topSheen.Size = UDim2.new(1, -36, 0, 1)
    topSheen.Position = UDim2.fromOffset(18, 1)
    topSheen.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    topSheen.BackgroundTransparency = 0.62
    topSheen.BorderSizePixel = 0
    topSheen.ZIndex = 20
    local tsG = Instance.new("UIGradient", topSheen)
    tsG.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.25, 0.15),
        NumberSequenceKeypoint.new(0.75, 0.15),
        NumberSequenceKeypoint.new(1, 1),
    }
end

-- version label removed from title bar
local SubTitle = nil

-- Live Weld / Status Pill inside TitleBar
do
    local stPill = Instance.new("Frame", TitleBar)
    stPill.Name = "LiveStatusPill"
    stPill.Size = UDim2.fromOffset(78, 18)
    stPill.Position = UDim2.new(1, -148, 0.5, -9)
    stPill.BackgroundColor3 = Color3.fromRGB(16, 24, 20)
    stPill.BackgroundTransparency = 0.2
    stPill.BorderSizePixel = 0
    stPill.ZIndex = 12
    corner(stPill, 100)
    local stStroke = stroke(stPill, Color3.fromRGB(70, 200, 130), 1, 0.45)

    local stDot = Instance.new("Frame", stPill)
    stDot.Size = UDim2.fromOffset(6, 6)
    stDot.Position = UDim2.new(0, 7, 0.5, -3)
    stDot.BackgroundColor3 = Color3.fromRGB(80, 230, 145)
    stDot.BorderSizePixel = 0
    stDot.ZIndex = 13
    corner(stDot, 3)

    local stLbl = Instance.new("TextLabel", stPill)
    stLbl.Size = UDim2.new(1, -18, 1, 0)
    stLbl.Position = UDim2.fromOffset(16, 0)
    stLbl.BackgroundTransparency = 1
    stLbl.Text = "READY"
    stLbl.TextColor3 = Color3.fromRGB(150, 240, 190)
    stLbl.Font = Enum.Font.GothamBlack
    stLbl.TextSize = 8.5
    stLbl.TextXAlignment = Enum.TextXAlignment.Left
    stLbl.ZIndex = 13

    registerUIPoller(function()
        if CurrentWeld and WeldIntent.active then
            stLbl.Text = "WELDED"
            stLbl.TextColor3 = Color3.fromRGB(120, 245, 175)
            stDot.BackgroundColor3 = Color3.fromRGB(80, 240, 150)
            stStroke.Color = Color3.fromRGB(80, 230, 145)
        elseif WeldIntent.active then
            stLbl.Text = "SEEKING"
            stLbl.TextColor3 = Color3.fromRGB(255, 210, 100)
            stDot.BackgroundColor3 = Color3.fromRGB(255, 195, 70)
            stStroke.Color = Color3.fromRGB(255, 195, 70)
        elseif FLY.active then
            stLbl.Text = "FLYING"
            stLbl.TextColor3 = Color3.fromRGB(130, 210, 255)
            stDot.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
            stStroke.Color = Color3.fromRGB(100, 200, 255)
        else
            stLbl.Text = "READY"
            stLbl.TextColor3 = Color3.fromRGB(175, 175, 192)
            stDot.BackgroundColor3 = Color3.fromRGB(130, 130, 150)
            stStroke.Color = C.stroke
        end
    end)
end

local MinBtn = Instance.new("TextButton")
MinBtn.Name = "MinBtn"
MinBtn.Size = UDim2.fromOffset(24, 24)
MinBtn.Position = UDim2.new(1, -60, 0.5, -12)
MinBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
MinBtn.BackgroundTransparency = 0.15
MinBtn.BorderSizePixel = 0
MinBtn.Text = "—"
MinBtn.TextColor3 = C.text2
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 12
MinBtn.AutoButtonColor = false
MinBtn.ZIndex = 12
MinBtn.Parent = TitleBar
corner(MinBtn, 12)
stroke(MinBtn, C.stroke, 1, 0.35)
hov(MinBtn)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Size = UDim2.fromOffset(24, 24)
CloseBtn.Position = UDim2.new(1, -30, 0.5, -12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(45, 18, 20)
CloseBtn.BackgroundTransparency = 0.15
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 140, 140)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 15
CloseBtn.AutoButtonColor = false
CloseBtn.ZIndex = 12
CloseBtn.Parent = TitleBar
corner(CloseBtn, 12)
stroke(CloseBtn, Color3.fromRGB(160, 55, 55), 1, 0.35)

local PAD = 14
local HEADER_H = 44
local DOCK_H = 44
local innerW = W - PAD * 2

local Content = Instance.new("Frame")
Content.Name = "ContentArea"
Content.Size = UDim2.new(1, -PAD * 2, 1, -(HEADER_H + PAD + 12))
Content.Position = UDim2.new(0, PAD, 0, HEADER_H + 6)
Content.BackgroundTransparency = 1
Content.ClipsDescendants = true
Content.ZIndex = 2
Content.Parent = Panel

local TabTrack = Instance.new("Frame")
TabTrack.Name = "BottomDock"
TabTrack.Size = UDim2.new(1, -PAD * 2, 0, DOCK_H)
TabTrack.Position = UDim2.new(0, PAD, 1, -(DOCK_H + 10))
TabTrack.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
TabTrack.BackgroundTransparency = 0.08
TabTrack.BorderSizePixel = 0
TabTrack.ClipsDescendants = true
TabTrack.ZIndex = 10
TabTrack.Visible = false -- tabs live on top island only
TabTrack.Parent = Panel
corner(TabTrack, 14)
local dockStroke = stroke(TabTrack, C.accent, 1.2, 0.55)

local dockBgImg = Instance.new("ImageLabel")
dockBgImg.Name = "DockBgImage"
dockBgImg.Size = UDim2.fromScale(1, 1)
dockBgImg.BackgroundTransparency = 1
dockBgImg.Image = RIYON_BG_IMAGE
dockBgImg.ImageColor3 = C.accent
dockBgImg.ImageTransparency = 0.68
dockBgImg.ScaleType = Enum.ScaleType.Crop
dockBgImg.ZIndex = 10
dockBgImg.Parent = TabTrack
corner(dockBgImg, 14)

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -12, 1, -10)
TabBar.Position = UDim2.fromOffset(6, 5)
TabBar.BackgroundTransparency = 1
TabBar.ZIndex = 11
TabBar.Parent = TabTrack

local TabList = Instance.new("UIListLayout")
TabList.FillDirection = Enum.FillDirection.Horizontal
TabList.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabList.VerticalAlignment = Enum.VerticalAlignment.Center
TabList.Padding = UDim.new(0, 6)
TabList.SortOrder = Enum.SortOrder.LayoutOrder
TabList.Parent = TabBar

local tabOrder = {"home", "target", "character", "chat", "others", "reanim"}
local tabName = {
    home      = "⌂ Home",
    target    = "◎ Target",
    character = "C Char",
    chat      = "✦ Chat",
    others    = "◈ Others",
    reanim    = "❖ Reanim",
}
local tabs, pages = {}, {}
local tabW = math.floor((innerW - 12 - 6 * 5) / 6)
for i, n in ipairs(tabOrder) do
    local b = BTN(TabBar, tabName[n])
    b.Size = UDim2.fromOffset(tabW, DOCK_H - 10)
    b.LayoutOrder = i
    b.TextSize = 11
    b.TextColor3 = C.text2
    b.ZIndex = 12
    corner(b, 10)
    tabs[n] = b

    local p
    if n == "reanim" then
        p = Instance.new("Frame")
        p.Size = UDim2.fromScale(1, 1)
        p.BackgroundTransparency = 1
        p.BorderSizePixel = 0
        p.Visible = false
        p.ClipsDescendants = true
        p.Parent = Content
    else
        p = Instance.new("ScrollingFrame")
        p.Size = UDim2.fromScale(1, 1)
        p.BackgroundTransparency = 1
        p.BorderSizePixel = 0
        p.Visible = false
        p.ScrollBarThickness = 3
        p.ScrollBarImageColor3 = C.accent
        p.CanvasSize = UDim2.fromOffset(0, 800)
        p.Parent = Content
    end
    pages[n] = p
end

local built, tabBuilders = {}, {}
local currentTab = nil
print("[4kt Welder] nav ready")
local function selectTab(n, opts)
    opts = opts or {}
    local isOpen = false
    pcall(function() isOpen = Panel.Visible == true end)
    -- re-click active tab while open -> close (skip if forceStay)
    if isOpen and currentTab == n and not opts.forceStay then
        play(SND.close)
        pcall(function() setOpen(false, false) end)
        return
    end
    -- open panel if closed
    if not isOpen then
        play(SND.open)
        pcall(function() setOpen(true, false) end)
    elseif not opts.silent then
        play(SND.tab)
    end
    currentTab = n
    for k, v in pairs(tabs) do
        local on = (k == n)
        setToggle(v, on)
        if on then
            v.TextColor3 = Color3.fromRGB(8, 8, 12)
        end
        pcall(function()
            local font = C.font or Enum.Font.GothamBold
            v.Font = on and Enum.Font.GothamBold or font
            if C.fontFace then v.FontFace = C.fontFace end
        end)
    end
    for k, v in pairs(pages) do
        if k == n then
            v.Visible = true
            v.BackgroundTransparency = 1
            -- Oblivion-like page enter: fade + slight rise
            local startPos = UDim2.fromScale(0, 0)
            pcall(function()
                v.Position = UDim2.new(0, 0, 0, 18)
                local pageInfo = ANIM.page or ANIM.soft
                animTween(v, pageInfo, {
                    BackgroundTransparency = 1,
                    Position = startPos,
                })
            end)
            task.spawn(function()
                local i = 0
                for _, ch in ipairs(v:GetChildren()) do
                    if ch:IsA("GuiObject") and ch.Visible then
                        i += 1
                        if i <= 12 then
                            animPopIn(ch, i * 0.025)
                        end
                    end
                end
            end)
        else
            v.Visible = false
            v.Position = UDim2.fromScale(0, 0)
        end
    end
    if not built[n] and tabBuilders[n] then built[n] = true; tabBuilders[n]() end
end
for _, n in ipairs(tabOrder) do onClick(tabs[n], function() selectTab(n) end) end

local MinimizedCapsule = Instance.new("TextButton")
MinimizedCapsule.Name = "MinimizedCapsule"
MinimizedCapsule.Size = UDim2.fromOffset(158, 28)
MinimizedCapsule.AnchorPoint = Vector2.new(0.5, 1)
MinimizedCapsule.Position = UDim2.new(0.5, 0, 1, -12)
MinimizedCapsule.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
MinimizedCapsule.BackgroundTransparency = 0.06
MinimizedCapsule.BorderSizePixel = 0
MinimizedCapsule.Text = ""
MinimizedCapsule.AutoButtonColor = false
MinimizedCapsule.Visible = false
MinimizedCapsule.ZIndex = 90
MinimizedCapsule.Parent = ScreenGui
corner(MinimizedCapsule, 100)
local minCapStroke = stroke(MinimizedCapsule, C.accent, 1.4, 0.25)

;(function()
    local mcLayout = Instance.new("UIListLayout", MinimizedCapsule)
    mcLayout.FillDirection = Enum.FillDirection.Horizontal
    mcLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    mcLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    mcLayout.Padding = UDim.new(0, 9)
    mcLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local mcBrand = Instance.new("TextLabel", MinimizedCapsule)
    mcBrand.Size = UDim2.fromOffset(40, 14)
    mcBrand.BackgroundTransparency = 1
    mcBrand.Text = "4KT"
    mcBrand.Font = Enum.Font.GothamBlack
    mcBrand.TextSize = 9
    mcBrand.TextColor3 = Color3.fromRGB(245, 245, 250)
    mcBrand.LayoutOrder = 1
    mcBrand.ZIndex = 91

    local mcSep = Instance.new("Frame", MinimizedCapsule)
    mcSep.Size = UDim2.fromOffset(1, 14)
    mcSep.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    mcSep.BackgroundTransparency = 0.78
    mcSep.BorderSizePixel = 0
    mcSep.LayoutOrder = 2
    mcSep.ZIndex = 91

    local mcAv = Instance.new("ImageLabel", MinimizedCapsule)
    mcAv.Size = UDim2.fromOffset(16, 16)
    mcAv.BackgroundTransparency = 1
    mcAv.LayoutOrder = 3
    mcAv.ZIndex = 91
    corner(mcAv, 100)
    pcall(function()
        mcAv.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LP.UserId) .. "&w=150&h=150"
    end)

    local mcName = Instance.new("TextLabel", MinimizedCapsule)
    mcName.BackgroundTransparency = 1
    mcName.Size = UDim2.new(0, 0, 1, 0)
    mcName.AutomaticSize = Enum.AutomaticSize.X
    mcName.Text = LP.DisplayName
    mcName.Font = Enum.Font.GothamMedium
    mcName.TextSize = 9
    mcName.TextColor3 = Color3.fromRGB(235, 235, 242)
    mcName.LayoutOrder = 4
    mcName.ZIndex = 91
end)()

local open = false
local function setOpen(state, toMinimized)
    open = state
    -- always use the single PanelScale (mobile fit owns base scale)
    local baseScale = 1
    pcall(function()
        if panelSizeUser then
            baseScale = panelSizeUser
        elseif PanelScale then
            -- capture current fit scale as base
            baseScale = PanelScale.Scale > 0.2 and PanelScale.Scale or 1
        end
    end)
    if open then
        -- re-apply mobile fit first so baseScale is correct for this viewport
        if applyMobileFit and not panelSizeUser then pcall(applyMobileFit) end
        baseScale = (PanelScale and PanelScale.Scale) or baseScale
        Backdrop.Visible = true
        Backdrop.BackgroundTransparency = 1
        animTween(Backdrop, ANIM.soft, { BackgroundTransparency = 0.55 })
        Panel.Visible = true
        Panel.AnchorPoint = Vector2.new(1, 0.5)
        -- start off-screen right, slide in
        Panel.Position = UDim2.new(1, 80, 0.55, 0)
        Panel.BackgroundTransparency = 1
        if PanelScale then
            PanelScale.Scale = baseScale * 0.92
            animTween(PanelScale, ANIM.open, { Scale = baseScale })
        end
        animTween(Panel, ANIM.open, {
            Position = UDim2.new(1, -14, 0.55, 0),
            BackgroundTransparency = G.panelTransparency or 0.08,
        })
        if panelStroke then animTween(panelStroke, ANIM.soft, { Transparency = 0.12 }) end
        -- cascade visible page tiles
        task.spawn(function()
            task.wait(0.05)
            for _, page in pairs(pages) do
                if page.Visible then
                    local i = 0
                    for _, ch in ipairs(page:GetChildren()) do
                        if ch:IsA("GuiObject") and ch.Visible then
                            i += 1
                            if i <= 14 then animPopIn(ch, i * 0.02) end
                        end
                    end
                    break
                end
            end
        end)
    else
        local cur = (PanelScale and PanelScale.Scale) or baseScale
        if PanelScale then animTween(PanelScale, ANIM.close, { Scale = cur * 0.94 }) end
        local tw = animTween(Panel, ANIM.close, { BackgroundTransparency = 1 })
        if panelStroke then animTween(panelStroke, ANIM.close, { Transparency = 1 }) end
        if Backdrop then animTween(Backdrop, ANIM.close, { BackgroundTransparency = 1 }) end
        if tw then
            tw.Completed:Connect(function()
                if open then return end
                Panel.Visible = false
                if Backdrop then Backdrop.Visible = false end
                Panel.BackgroundTransparency = G.panelTransparency or 0.02
                if applyMobileFit and not panelSizeUser then pcall(applyMobileFit) end
                MinimizedCapsule.Visible = false
            end)
        end
    end
end

onClick(MinBtn, function()
    play(SND.close)
    setOpen(false, true)
end)
onClick(CloseBtn, function()
    play(SND.close)
    setOpen(false, false)
end)
onClick(MinimizedCapsule, function()
    if open then
        play(SND.close)
        setOpen(false, true)
    else
        play(SND.open)
        setOpen(true, false)
    end
end)

local TopCapsule, topCapStroke, topCapBgImg
local _okTopCap, _errTopCap = pcall(function()
    TopCapsule = Instance.new("Frame")
    TopCapsule.Name = "TopCapsule"
    TopCapsule.AnchorPoint = Vector2.new(1, 0)
    TopCapsule.Size = UDim2.fromOffset(200, 34)
    TopCapsule.Position = UDim2.new(1, -10, 0, 10)
    TopCapsule.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
    TopCapsule.BackgroundTransparency = 0.06
    TopCapsule.BorderSizePixel = 0
    TopCapsule.Active = false
    TopCapsule.ZIndex = 100
    TopCapsule.Parent = ScreenGui
    corner(TopCapsule, 17)
    local tcBg = Instance.new("ImageLabel")
    tcBg.Name = "Bg"
    tcBg.Size = UDim2.fromScale(1, 1)
    tcBg.BackgroundTransparency = 1
    tcBg.Image = RIYON_BG_IMAGE
    tcBg.ImageColor3 = C.accent
    tcBg.ImageTransparency = 0.4
    tcBg.ScaleType = Enum.ScaleType.Crop
    tcBg.Active = false
    tcBg.ZIndex = 100
    tcBg.Parent = TopCapsule
    corner(tcBg, 17)
    topCapBgImg = tcBg

    topCapStroke = stroke(TopCapsule, C.accent, 1.8, 0)
    local tcGrad = Instance.new("UIGradient", topCapStroke)
    tcGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0.0, 1),
        NumberSequenceKeypoint.new(0.2, 0.9),
        NumberSequenceKeypoint.new(0.4, 0.35),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(0.6, 0.35),
        NumberSequenceKeypoint.new(0.8, 0.9),
        NumberSequenceKeypoint.new(1.0, 1),
    })
    RS.RenderStepped:Connect(function(dt)
        if tcGrad and tcGrad.Parent and TopCapsule.Visible then
            tcGrad.Rotation = (tcGrad.Rotation + 45 * dt) % 360
        end
    end)

    local inner = Instance.new("Frame", TopCapsule)
    inner.Size = UDim2.fromScale(1, 1)
    inner.BackgroundTransparency = 1
    inner.ClipsDescendants = false
    inner.Active = false
    inner.ZIndex = 101
    corner(inner, 18)

    local tcLayout = Instance.new("UIListLayout", inner)
    tcLayout.FillDirection = Enum.FillDirection.Horizontal
    tcLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    tcLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    tcLayout.Padding = UDim.new(0, 5)
    tcLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tcLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

    local tcPad = Instance.new("UIPadding", inner)
    tcPad.PaddingLeft = UDim.new(0, 8)
    tcPad.PaddingRight = UDim.new(0, 8)

    -- Welcome label (Oblivion-style load greeting)
    local welcomeLbl = Instance.new("TextLabel", inner)
    welcomeLbl.BackgroundTransparency = 1
    welcomeLbl.Size = UDim2.fromOffset(0, 18)
    welcomeLbl.AutomaticSize = Enum.AutomaticSize.X
    welcomeLbl.Font = Enum.Font.GothamMedium
    welcomeLbl.TextSize = 11
    welcomeLbl.TextColor3 = Color3.fromRGB(230, 230, 238)
    welcomeLbl.Text = "Welcome, " .. tostring(LP.DisplayName or LP.Name)
    welcomeLbl.LayoutOrder = 0
    welcomeLbl.ZIndex = 102
    welcomeLbl.TextTransparency = 0

    local clockLbl = Instance.new("TextLabel", inner)
    clockLbl.BackgroundTransparency = 1
    clockLbl.Size = UDim2.fromOffset(0, 18)
    clockLbl.AutomaticSize = Enum.AutomaticSize.X
    clockLbl.Font = Enum.Font.GothamBold
    clockLbl.TextSize = 10
    clockLbl.TextColor3 = Color3.fromRGB(210, 210, 220)
    clockLbl.Text = "--:--"
    clockLbl.TextXAlignment = Enum.TextXAlignment.Center
    clockLbl.LayoutOrder = 1
    clockLbl.ZIndex = 102
    clockLbl.Visible = false
    clockLbl.TextTransparency = 1

    -- thin divider clock | tabs
    local tcDiv = Instance.new("Frame", inner)
    tcDiv.Size = UDim2.fromOffset(1, 14)
    tcDiv.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    tcDiv.BackgroundTransparency = 0.88
    tcDiv.BorderSizePixel = 0
    tcDiv.LayoutOrder = 2
    tcDiv.ZIndex = 102

    -- Tab shortcuts on island (same as dock; re-click closes)
    local topTabDefs = {
        { "home", "⌂" },
        { "target", "◎" },
        { "character", "C" },
        { "chat", "✦" },
        { "others", "◈" },
        { "reanim", "❖" },
    }
    local topTabBtns = {}
    for i, def in ipairs(topTabDefs) do
        local id, icon = def[1], def[2]
        local b = Instance.new("TextButton", inner)
        b.Size = UDim2.fromOffset(22, 20)
        b.BackgroundTransparency = 1
        b.Text = icon
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.TextColor3 = Color3.fromRGB(185, 185, 195)
        b.AutoButtonColor = false
        b.Active = true
        b.Selectable = true
        b.LayoutOrder = 2 + i
        b.ZIndex = 110
        topTabBtns[id] = b
        local function handleTopTab()
            local isOpen = false
            pcall(function() isOpen = Panel.Visible == true end)
            if isOpen and currentTab == id then
                play(SND.close)
                pcall(function() setOpen(false, false) end)
                for tid, tb in pairs(topTabBtns) do
                    if tb and tb.Parent then
                        tb.TextColor3 = Color3.fromRGB(180, 180, 190)
                    end
                end
                return
            end
            -- open first, clear currentTab so selectTab will not toggle-close
            if not isOpen then
                play(SND.open)
                pcall(function() setOpen(true, false) end)
            end
            currentTab = nil
            selectTab(id, { forceStay = true, silent = isOpen })
        end
        b.Active = true
        b.Selectable = true
        b.ZIndex = 120
        onClick(b, handleTopTab)
    end
    -- highlight active top tab when selectTab runs
    local _oldSelectTab = selectTab
    selectTab = function(n, opts)
        _oldSelectTab(n, opts)
        local vis = false
        pcall(function() vis = Panel.Visible == true end)
        for tid, b in pairs(topTabBtns) do
            if b and b.Parent then
                b.TextColor3 = (tid == n and vis) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 190)
            end
        end
    end

    -- divider tabs | profile
    local tcDiv2 = Instance.new("Frame", inner)
    tcDiv2.Size = UDim2.fromOffset(1, 14)
    tcDiv2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    tcDiv2.BackgroundTransparency = 0.88
    tcDiv2.BorderSizePixel = 0
    tcDiv2.LayoutOrder = 9
    tcDiv2.ZIndex = 102

    -- Brand
    local capBrand = Instance.new("TextButton", inner)
    capBrand.Size = UDim2.fromOffset(46, 18)
    capBrand.BackgroundTransparency = 1
    capBrand.Text = "4KT"
    capBrand.Font = Enum.Font.GothamBlack
    capBrand.TextSize = 10
    capBrand.TextColor3 = Color3.fromRGB(245, 245, 250)
    capBrand.AutoButtonColor = false
    capBrand.LayoutOrder = 11
    capBrand.ZIndex = 102
    local topCollapsed = false
    local function setTopCollapsed(state)
        topCollapsed = state and true or false
        local fade = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        local bar = TweenInfo.new(0.48, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        if topCollapsed then
            -- soft fade icons, then shrink island
            for _, tb in pairs(topTabBtns) do
                if tb and tb.Parent then
                    pcall(function()
                        TW:Create(tb, fade, { TextTransparency = 1 }):Play()
                    end)
                end
            end
            if welcomeLbl and welcomeLbl.Parent then
                pcall(function()
                    TW:Create(welcomeLbl, fade, { TextTransparency = 1 }):Play()
                end)
            end
            if capBrand then
                pcall(function()
                    TW:Create(capBrand, fade, { TextColor3 = Color3.fromRGB(175, 175, 185) }):Play()
                end)
            end
            if open then
                pcall(function() setOpen(false, false) end)
            end
            task.delay(0.26, function()
                for _, tb in pairs(topTabBtns) do
                    if tb then
                        tb.Visible = false
                        tb.TextTransparency = 0
                    end
                end
                if welcomeLbl then welcomeLbl.Visible = false end
                -- smooth width shrink via resizeCapsule (uses tween)
                pcall(function()
                    local w = 0
                    if clockLbl and clockLbl.Visible then w = w + clockLbl.AbsoluteSize.X end
                    if capAv then w = w + capAv.AbsoluteSize.X end
                    if capBrand then w = w + capBrand.AbsoluteSize.X end
                    w = w + tcPad.PaddingLeft.Offset + tcPad.PaddingRight.Offset + 28
                    w = math.max(w, 130)
                    TW:Create(TopCapsule, bar, { Size = UDim2.fromOffset(w, 34) }):Play()
                end)
            end)
        else
            -- expand island, then fade icons in
            for _, tb in pairs(topTabBtns) do
                if tb then
                    tb.Visible = true
                    tb.TextTransparency = 1
                end
            end
            pcall(function()
                local w = tcLayout.AbsoluteContentSize.X + tcPad.PaddingLeft.Offset + tcPad.PaddingRight.Offset
                w = math.max(w, 160)
                TW:Create(TopCapsule, bar, { Size = UDim2.fromOffset(w, 34) }):Play()
            end)
            task.delay(0.12, function()
                for _, tb in pairs(topTabBtns) do
                    if tb and tb.Visible then
                        pcall(function()
                            TW:Create(tb, fade, { TextTransparency = 0 }):Play()
                        end)
                    end
                end
            end)
            if clockLbl then
                clockLbl.Visible = true
                clockLbl.TextTransparency = 0
            end
            if capBrand then
                pcall(function()
                    TW:Create(capBrand, fade, { TextColor3 = Color3.fromRGB(245, 245, 250) }):Play()
                end)
            end
        end
        if clockLbl then clockLbl.Visible = true end
        if capAv then capAv.Visible = true end
        if tcDiv then tcDiv.Visible = not topCollapsed end
        if tcDiv2 then tcDiv2.Visible = not topCollapsed end
    end
    onClick(capBrand, function()
        play(topCollapsed and SND.open or SND.close)
        setTopCollapsed(not topCollapsed)
    end)
    -- avatar still opens home panel
    -- (avBtn bound below)

    -- stubs so poller does not error (FPS/Ping live on Home only)
    local fpsLbl = { Text = "" }
    local pingLbl = { Text = "" }

    -- Live Target Pill (auto-hides when no target selected)
    local tgtPill = Instance.new("Frame", inner)
    tgtPill.Name = "TargetIndicator"
    tgtPill.Size = UDim2.new(0, 0, 0, 22)
    tgtPill.AutomaticSize = Enum.AutomaticSize.X
    tgtPill.BackgroundColor3 = Color3.fromRGB(32, 16, 18)
    tgtPill.BackgroundTransparency = 0.2
    tgtPill.BorderSizePixel = 0
    tgtPill.Visible = false
    tgtPill.LayoutOrder = 12
    tgtPill.ZIndex = 102
    corner(tgtPill, 11)
    stroke(tgtPill, Color3.fromRGB(190, 65, 65), 1, 0.45)
    local tpPad = Instance.new("UIPadding", tgtPill)
    tpPad.PaddingLeft = UDim.new(0, 6); tpPad.PaddingRight = UDim.new(0, 6)
    local tpLay = Instance.new("UIListLayout", tgtPill)
    tpLay.FillDirection = Enum.FillDirection.Horizontal
    tpLay.VerticalAlignment = Enum.VerticalAlignment.Center
    tpLay.Padding = UDim.new(0, 5)

    local tpAv = Instance.new("ImageLabel", tgtPill)
    tpAv.Size = UDim2.fromOffset(15, 15)
    tpAv.BackgroundTransparency = 1
    tpAv.ZIndex = 103
    corner(tpAv, 8)

    local tpTxt = Instance.new("TextLabel", tgtPill)
    tpTxt.BackgroundTransparency = 1
    tpTxt.Size = UDim2.new(0, 0, 1, 0)
    tpTxt.AutomaticSize = Enum.AutomaticSize.X
    tpTxt.RichText = true
    tpTxt.Font = Enum.Font.GothamMedium
    tpTxt.TextSize = 10
    tpTxt.TextColor3 = Color3.fromRGB(220, 220, 228)
    tpTxt.ZIndex = 103

    local tpClear = Instance.new("TextButton", tgtPill)
    tpClear.Size = UDim2.fromOffset(14, 14)
    tpClear.BackgroundColor3 = Color3.fromRGB(65, 20, 22)
    tpClear.BorderSizePixel = 0
    tpClear.Text = "×"
    tpClear.Font = Enum.Font.GothamBold
    tpClear.TextSize = 10
    tpClear.TextColor3 = Color3.fromRGB(255, 150, 150)
    tpClear.AutoButtonColor = false
    tpClear.ZIndex = 104
    corner(tpClear, 7)
    onClick(tpClear, function()
        play(SND.off)
        pcall(stopWeld)
        _G.__4ktAutoReweld = nil
        sel, selId, selName, selDisplay = nil, nil, nil, nil
        tgtPill.Visible = false
    end)

    -- Active Feature Pill (green pulsing dot)
    local featPill = Instance.new("Frame", inner)
    featPill.Name = "ActiveFeaturePill"
    featPill.Size = UDim2.new(0, 0, 0, 20)
    featPill.AutomaticSize = Enum.AutomaticSize.X
    featPill.BackgroundColor3 = Color3.fromRGB(15, 28, 20)
    featPill.BorderSizePixel = 0
    featPill.Visible = false
    featPill.LayoutOrder = 13
    featPill.ZIndex = 102
    corner(featPill, 10)
    stroke(featPill, Color3.fromRGB(60, 180, 100), 1.1, 0.45)
    local fpPad = Instance.new("UIPadding", featPill)
    fpPad.PaddingLeft = UDim.new(0, 8); fpPad.PaddingRight = UDim.new(0, 8)
    local fpLay = Instance.new("UIListLayout", featPill)
    fpLay.FillDirection = Enum.FillDirection.Horizontal
    fpLay.VerticalAlignment = Enum.VerticalAlignment.Center
    fpLay.Padding = UDim.new(0, 5)

    local fpDot = Instance.new("Frame", featPill)
    fpDot.Size = UDim2.fromOffset(6, 6)
    fpDot.BackgroundColor3 = Color3.fromRGB(80, 220, 130)
    fpDot.BorderSizePixel = 0
    fpDot.ZIndex = 103
    corner(fpDot, 3)

    local fpLbl = Instance.new("TextLabel", featPill)
    fpLbl.BackgroundTransparency = 1
    fpLbl.Size = UDim2.new(0, 0, 1, 0)
    fpLbl.AutomaticSize = Enum.AutomaticSize.X
    fpLbl.Font = Enum.Font.GothamBold
    fpLbl.TextSize = 10
    fpLbl.TextColor3 = Color3.fromRGB(80, 220, 130)
    fpLbl.ZIndex = 103

    -- TAG toggle removed (headtag controlled from System tab only)

    -- Profile avatar (right side of island)
    local capAv = Instance.new("ImageLabel", inner)
    capAv.Size = UDim2.fromOffset(20, 20)
    capAv.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    capAv.BorderSizePixel = 0
    capAv.LayoutOrder = 10
    capAv.ZIndex = 102
    corner(capAv, 10)
    stroke(capAv, C.accent, 1.2, 0.3)
    pcall(function()
        capAv.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LP.UserId) .. "&w=150&h=150"
    end)
    local avBtn = Instance.new("TextButton", capAv)
    avBtn.Size = UDim2.fromScale(1, 1)
    avBtn.BackgroundTransparency = 1
    avBtn.Text = ""
    avBtn.ZIndex = 103
    onClick(avBtn, function()
        play(SND.tab)
        if not open then setOpen(true, false) end
        pcall(function() selectTab("home") end)
    end)

    -- Auto-resize TopCapsule width smoothly to fit pills
    local function resizeCapsule()
        local w = tcLayout.AbsoluteContentSize.X + tcPad.PaddingLeft.Offset + tcPad.PaddingRight.Offset
        w = math.max(w, 120)
        TW:Create(TopCapsule, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(w, 34)
        }):Play()
    end
    tcLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(resizeCapsule)
    task.defer(resizeCapsule)

    -- Welcome → clock (runs AFTER topTabBtns / resizeCapsule exist)
    task.spawn(function()
        local function setTabsVisible(vis, fade)
            for _, tb in pairs(topTabBtns or {}) do
                if tb then
                    if vis then
                        tb.Visible = true
                        if fade then
                            tb.TextTransparency = 1
                            pcall(function()
                                TW:Create(tb, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                    TextTransparency = 0
                                }):Play()
                            end)
                        else
                            tb.TextTransparency = 0
                        end
                    else
                        tb.Visible = false
                    end
                end
            end
        end

        -- start: tabs hidden, welcome fades in
        setTabsVisible(false, false)
        if welcomeLbl then
            welcomeLbl.Visible = true
            welcomeLbl.TextTransparency = 1
            pcall(function()
                TW:Create(welcomeLbl, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    TextTransparency = 0
                }):Play()
            end)
        end
        pcall(resizeCapsule)
        task.wait(2.6)

        -- fade welcome out (never block forever)
        if welcomeLbl and welcomeLbl.Parent then
            pcall(function()
                local tw = TW:Create(welcomeLbl, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
                    TextTransparency = 1
                })
                tw:Play()
                local done = false
                tw.Completed:Connect(function() done = true end)
                local t0 = tick()
                while not done and tick() - t0 < 0.8 do
                    task.wait()
                end
            end)
            welcomeLbl.Visible = false
        end

        -- show clock always
        if clockLbl and clockLbl.Parent then
            clockLbl.Visible = true
            clockLbl.TextTransparency = 1
            -- set time immediately (12h)
            pcall(function()
                local t = os.date("*t")
                local h = t.hour % 12
                if h == 0 then h = 12 end
                local ampm = (t.hour < 12) and "AM" or "PM"
                clockLbl.Text = string.format("%d:%02d %s", h, t.min, ampm)
            end)
            pcall(function()
                TW:Create(clockLbl, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    TextTransparency = 0
                }):Play()
            end)
        end

        -- show tabs if not collapsed
        if not topCollapsed then
            setTabsVisible(true, true)
        end
        pcall(resizeCapsule)

        -- clock loop
        while clockLbl and clockLbl.Parent do
            pcall(function()
                local t = os.date("*t")
                local h = t.hour % 12
                if h == 0 then h = 12 end
                local ampm = (t.hour < 12) and "AM" or "PM"
                clockLbl.Text = string.format("%d:%02d %s", h, t.min, ampm)
            end)
            task.wait(15)
        end
    end)


    -- TopCapsule fixed at top-right (not draggable)
    TopCapsule.Active = false

    -- Poll live stats, target, active feature, and tag state
    local lastCapTargetId = nil
    registerUIPoller(function()
        local fCol = (fps_val >= 55 and "#2ECC71") or (fps_val >= 30 and "#F1C40F") or "#E74C3C"
        fpsLbl.Text = "FPS: <font color=\"" .. fCol .. "\">" .. tostring(fps_val) .. "</font>"
        local pCol = (ping_val <= 60 and "#2ECC71") or (ping_val <= 120 and "#F1C40F") or "#E74C3C"
        pingLbl.Text = "Ping: <font color=\"" .. pCol .. "\">" .. tostring(ping_val) .. "ms</font>"

        -- top-bar status pills disabled
        tgtPill.Visible = false
        featPill.Visible = false
    end)
end)
if not _okTopCap then
    warn("[4kt Welder] TopCapsule failed:", _errTopCap)
    print("[4kt Welder] TopCapsule failed:", tostring(_errTopCap))
end

retintPanel = function()
    local sdef = SHADERS[currentThemeName] or {}
    local font = sdef.font or C.font or Enum.Font.GothamMedium
    C.font = font
    local face = currentFontFace or C.fontFace or fontFaceFrom(font, THEME_FACE_HINTS[currentThemeName])
    C.fontFace = face
    currentFontFace = face

    pcall(function()
        panelStroke.Color = C.accent
        PanelBgImg.ImageColor3 = C.accent
        panelGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C.glassTile:Lerp(C.accent, 0.08)),
            ColorSequenceKeypoint.new(1, C.glassBg),
        })
        if dockStroke then dockStroke.Color = C.accent end
        if dockBgImg then dockBgImg.ImageColor3 = C.accent end
        if topCapStroke then topCapStroke.Color = C.accent end
        if topCapBgImg then topCapBgImg.ImageColor3 = C.accent end
        if minCapStroke then minCapStroke.Color = C.accent end
        if Backdrop then Backdrop.BackgroundColor3 = C.glassTint end
    end)

    pcall(function()
        local side = ScreenGui:FindFirstChild("4ktSideToggle")
        if side and side:IsA("TextButton") then
            side.BackgroundColor3 = C.glassBg
            side.TextColor3 = C.accent
            local st = side:FindFirstChildOfClass("UIStroke")
            if st then st.Color = C.accent end
        end
    end)

    pcall(function()
        for _, d in ipairs(Panel:GetDescendants()) do
            if d:IsA("TextBox") then
                d.BackgroundColor3 = C.glassInput
                d.TextColor3 = C.text
                d.PlaceholderColor3 = C.text3
                applyTextFont(d, font, face)
            elseif d:IsA("TextButton") then
                local selected = d.TextColor3.R < 0.2 and d.TextColor3.G < 0.2 and d.BackgroundTransparency < 0.2
                if selected then
                    d.BackgroundColor3 = C.accent
                    d.TextColor3 = Color3.fromRGB(8, 8, 12)
                else
                    if d.BackgroundTransparency <= 0.35 and d.Name ~= "CloseBtn" then
                        d.BackgroundColor3 = C.glassInput
                    end
                    if d.Name ~= "CloseBtn" then
                        if d.TextColor3.R > 0.5 then d.TextColor3 = C.text
                        elseif d.TextColor3.R > 0.3 then d.TextColor3 = C.text2 end
                    end
                end
                applyTextFont(d, font, face)
                local st = d:FindFirstChildOfClass("UIStroke")
                if st and d.Name ~= "CloseBtn" then
                    st.Color = selected and C.accent or C.stroke
                end
            elseif d:IsA("TextLabel") then
                local tc = d.TextColor3
                if tc.R > 0.7 and tc.G > 0.7 then d.TextColor3 = C.text
                elseif tc.R > 0.4 and tc.G > 0.4 then d.TextColor3 = C.text2
                elseif tc.R > 0.25 then d.TextColor3 = C.text3 end
                applyTextFont(d, font, face)
            elseif d:IsA("Frame") then
                if d.Name == "BottomDock" then
                    d.BackgroundColor3 = C.glassTile
                elseif d.BackgroundTransparency <= 0.25 and d.BackgroundTransparency >= 0 then
                    local bc = d.BackgroundColor3
                    if bc.R < 0.25 and bc.G < 0.25 and bc.B < 0.3 then
                        d.BackgroundColor3 = C.glassTile
                    end
                end
                local st = d:FindFirstChildOfClass("UIStroke")
                if st and st.Thickness <= 1.6 then st.Color = C.stroke end
            elseif d:IsA("ScrollingFrame") then
                d.ScrollBarImageColor3 = C.accent
            end
        end
    end)

    if type(_G.__4ktRetintReanim) == "function" then pcall(_G.__4ktRetintReanim) end
end

applyMobileFit = function()
    if panelSizeUser then return end
    local cam = WS.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    -- leave room for top FPS capsule + bottom 4KT bar + safe margins
    local padX = math.max(16, vp.X * 0.04)
    local padY = math.max(96, vp.Y * 0.14)
    local sx = (vp.X - padX) / W
    local sy = (vp.Y - padY) / H
    local s = math.clamp(math.min(sx, sy), 0.42, 1.0)
    pcall(function()
        PanelScale.Scale = s
        Panel.AnchorPoint = Vector2.new(1, 0.5)
        Panel.Position = UDim2.new(1, -16, 0.5, 0)
    end)
end

pcall(function()
    local cam = WS.CurrentCamera
    if cam then
        cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            if applyMobileFit then pcall(applyMobileFit) end
        end)
    end
    WS:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
        local nc = WS.CurrentCamera
        if nc then
            pcall(function()
                nc:GetPropertyChangedSignal("ViewportSize"):Connect(function()
                    if applyMobileFit then pcall(applyMobileFit) end
                end)
            end)
            if applyMobileFit then pcall(applyMobileFit) end
        end
    end)
end)

-- TARGET TAB

-- HOISTED ANTI VC SOURCE --
local __antiVCSource = "<!-- anti-VC bypass: full source in PART 3 (anti_vc_bypass.lua), payload lines 9988-10148 -->"
_G.__4ktAntiVCSource = __antiVCSource

tabBuilders.home = function()
    local pg = pages.home
    for _, ch in ipairs(pg:GetChildren()) do pcall(function() ch:Destroy() end) end

    local y = 10
    local function card(h, accentTint)
        local f = Instance.new("Frame")
        f.Size = UDim2.new(1, -14, 0, h)
        f.Position = UDim2.fromOffset(7, y)
        f.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
        f.BackgroundTransparency = 0.08
        f.BorderSizePixel = 0
        f.Parent = pg
        corner(f, 18)
        local st = stroke(f, Color3.fromRGB(40, 40, 48), 1, 0.35)
        local img = Instance.new("ImageLabel")
        img.Size = UDim2.fromScale(1, 1)
        img.BackgroundTransparency = 1
        img.Image = RIYON_BG_IMAGE
        img.ImageColor3 = accentTint or C.accent
        img.ImageTransparency = 0.88
        img.ScaleType = Enum.ScaleType.Crop
        img.ZIndex = 0
        img.Parent = f
        corner(img, 18)
        -- soft top highlight
        local shine = Instance.new("Frame")
        shine.Size = UDim2.new(1, 0, 0, 1)
        shine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        shine.BackgroundTransparency = 0.92
        shine.BorderSizePixel = 0
        shine.ZIndex = 1
        shine.Parent = f
        y = y + h + 12
        return f
    end

    local function secLabel(parent, text, x, yy)
        local t = Instance.new("TextLabel")
        t.BackgroundTransparency = 1
        t.Position = UDim2.fromOffset(x or 16, yy or 12)
        t.Size = UDim2.new(1, -32, 0, 14)
        t.Font = Enum.Font.GothamBold
        t.TextSize = 11
        t.TextColor3 = Color3.fromRGB(120, 120, 132)
        t.TextXAlignment = Enum.TextXAlignment.Left
        t.Text = text
        t.ZIndex = 3
        t.Parent = parent
        return t
    end

    local prof = card(112)
    local avRing = Instance.new("Frame")
    avRing.Size = UDim2.fromOffset(72, 72)
    avRing.Position = UDim2.fromOffset(16, 20)
    avRing.BackgroundColor3 = C.accent
    avRing.BackgroundTransparency = 0.55
    avRing.BorderSizePixel = 0
    avRing.ZIndex = 2
    avRing.Parent = prof
    corner(avRing, 36)

    local av = Instance.new("ImageLabel")
    av.Size = UDim2.fromOffset(64, 64)
    av.Position = UDim2.fromOffset(4, 4)
    av.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    av.BorderSizePixel = 0
    av.ZIndex = 3
    av.Parent = avRing
    corner(av, 32)
    pcall(function()
        av.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LP.UserId) .. "&w=150&h=150"
    end)

    local dn = Instance.new("TextLabel")
    dn.BackgroundTransparency = 1
    dn.Position = UDim2.fromOffset(102, 22)
    dn.Size = UDim2.new(1, -170, 0, 24)
    dn.Font = Enum.Font.GothamBlack
    dn.TextSize = 18
    dn.TextColor3 = Color3.fromRGB(250, 250, 255)
    dn.TextXAlignment = Enum.TextXAlignment.Left
    dn.TextTruncate = Enum.TextTruncate.AtEnd
    dn.Text = LP.DisplayName
    dn.ZIndex = 3
    dn.Parent = prof

    local un = Instance.new("TextLabel")
    un.BackgroundTransparency = 1
    un.Position = UDim2.fromOffset(102, 48)
    un.Size = UDim2.new(1, -170, 0, 16)
    un.Font = Enum.Font.Gotham
    un.TextSize = 12
    un.TextColor3 = Color3.fromRGB(140, 140, 155)
    un.TextXAlignment = Enum.TextXAlignment.Left
    un.Text = "@" .. LP.Name
    un.ZIndex = 3
    un.Parent = prof

    local rolePill = Instance.new("Frame")
    rolePill.Size = UDim2.fromOffset(64, 20)
    rolePill.Position = UDim2.fromOffset(102, 70)
    rolePill.BackgroundColor3 = Color3.fromRGB(30, 34, 42)
    rolePill.BorderSizePixel = 0
    rolePill.ZIndex = 3
    rolePill.Parent = prof
    corner(rolePill, 8)
    stroke(rolePill, C.accent, 1, 0.35)
    local roleT = Instance.new("TextLabel")
    roleT.Size = UDim2.fromScale(1, 1)
    roleT.BackgroundTransparency = 1
    roleT.Font = Enum.Font.GothamBold
    roleT.TextSize = 10
    roleT.TextColor3 = C.accent
    roleT.Text = "USER"
    roleT.ZIndex = 4
    roleT.Parent = rolePill

    local badge = Instance.new("Frame")
    badge.Size = UDim2.fromOffset(56, 24)
    badge.Position = UDim2.new(1, -72, 0, 18)
    badge.BackgroundColor3 = Color3.fromRGB(26, 30, 38)
    badge.BorderSizePixel = 0
    badge.ZIndex = 3
    badge.Parent = prof
    corner(badge, 10)
    stroke(badge, C.accent, 1, 0.4)
    local badgeT = Instance.new("TextLabel")
    badgeT.Size = UDim2.fromScale(1, 1)
    badgeT.BackgroundTransparency = 1
    badgeT.Font = Enum.Font.GothamBlack
    badgeT.TextSize = 10
    badgeT.TextColor3 = Color3.fromRGB(230, 230, 240)
    badgeT.Text = "4KT"
    badgeT.ZIndex = 4
    badgeT.Parent = badge

    local q = card(96)
    secLabel(q, "QUICK ACTIONS", 16, 12)

    local function qBtn(text, x, w, cb)
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(w, 40)
        b.Position = UDim2.fromOffset(x, 40)
        b.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
        b.BackgroundTransparency = 0.05
        b.Text = text
        b.TextColor3 = Color3.fromRGB(240, 240, 248)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.BorderSizePixel = 0
        b.AutoButtonColor = false
        b.ZIndex = 3
        b.Parent = q
        corner(b, 12)
        stroke(b, Color3.fromRGB(50, 50, 60), 1, 0.4)
        local hi = Instance.new("Frame")
        hi.Size = UDim2.new(1, 0, 0, 1)
        hi.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        hi.BackgroundTransparency = 0.9
        hi.BorderSizePixel = 0
        hi.ZIndex = 4
        hi.Parent = b
        onClick(b, cb)
        return b
    end

    qBtn("Rejoin", 16, 100, function()
        play(SND.on)
        pcall(function()
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
        end)
    end)
    qBtn("Server Hop", 124, 112, function()
        play(SND.on)
        pcall(function()
            local TS = game:GetService("TeleportService")
            local Http = game:GetService("HttpService")
            local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
            local body = game:HttpGet(url)
            local data = Http:JSONDecode(body)
            if data and data.data then
                for _, s in ipairs(data.data) do
                    if s.playing and s.playing < s.maxPlayers and s.id ~= game.JobId then
                        TS:TeleportToPlaceInstance(game.PlaceId, s.id, LP)
                        return
                    end
                end
            end
            notify("Server Hop", "No other server found")
        end)
    end)
    local tagBtn = qBtn("Headtag", 244, 100, function()
        play(SND.tab)
        pcall(function()
            if _G.__4ktHeadtag and _G.__4ktHeadtag.toggle then
                _G.__4ktHeadtag.toggle()
            elseif _G.__4ktHeadtag and _G.__4ktHeadtag.set then
                local on = _G.__4ktHeadtag.get and _G.__4ktHeadtag.get()
                _G.__4ktHeadtag.set(not on)
            end
        end)
    end)

    local sCard = card(108)
    secLabel(sCard, "SERVER", 16, 12)

    local function statBox(label, x)
        local box = Instance.new("Frame")
        box.Size = UDim2.fromOffset(108, 58)
        box.Position = UDim2.fromOffset(x, 36)
        box.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
        box.BackgroundTransparency = 0.08
        box.BorderSizePixel = 0
        box.ZIndex = 3
        box.Parent = sCard
        corner(box, 14)
        stroke(box, Color3.fromRGB(44, 44, 54), 1, 0.45)
        local lb = Instance.new("TextLabel")
        lb.BackgroundTransparency = 1
        lb.Size = UDim2.new(1, -14, 0, 14)
        lb.Position = UDim2.fromOffset(12, 8)
        lb.Font = Enum.Font.GothamMedium
        lb.TextSize = 10
        lb.TextColor3 = Color3.fromRGB(120, 120, 132)
        lb.TextXAlignment = Enum.TextXAlignment.Left
        lb.Text = label
        lb.ZIndex = 4
        lb.Parent = box
        local val = Instance.new("TextLabel")
        val.BackgroundTransparency = 1
        val.Size = UDim2.new(1, -14, 0, 26)
        val.Position = UDim2.fromOffset(12, 26)
        val.Font = Enum.Font.GothamBlack
        val.TextSize = 18
        val.TextColor3 = Color3.fromRGB(245, 245, 250)
        val.TextXAlignment = Enum.TextXAlignment.Left
        val.Text = "—"
        val.ZIndex = 4
        val.Parent = box
        return val
    end
    local fpsVal = statBox("FPS", 16)
    local pingVal = statBox("Ping", 132)
    local plrVal = statBox("Players", 248)

    local gCard = card(92)
    secLabel(gCard, "GAME", 16, 10)

    local gIcon = Instance.new("ImageLabel")
    gIcon.Size = UDim2.fromOffset(48, 48)
    gIcon.Position = UDim2.fromOffset(16, 32)
    gIcon.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    gIcon.BorderSizePixel = 0
    gIcon.ZIndex = 3
    gIcon.Parent = gCard
    corner(gIcon, 12)
    pcall(function()
        gIcon.Image = "rbxthumb://type=GameIcon&id=" .. tostring(game.PlaceId) .. "&w=150&h=150"
    end)

    local gName = Instance.new("TextLabel")
    gName.BackgroundTransparency = 1
    gName.Position = UDim2.fromOffset(76, 34)
    gName.Size = UDim2.new(1, -92, 0, 22)
    gName.Font = Enum.Font.GothamBlack
    gName.TextSize = 15
    gName.TextColor3 = Color3.fromRGB(245, 245, 250)
    gName.TextXAlignment = Enum.TextXAlignment.Left
    gName.TextTruncate = Enum.TextTruncate.AtEnd
    gName.Text = (function()
        local ok, n = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name end)
        return (ok and n) or ("Place " .. tostring(game.PlaceId))
    end)()
    gName.ZIndex = 3
    gName.Parent = gCard

    local gSub = Instance.new("TextLabel")
    gSub.BackgroundTransparency = 1
    gSub.Position = UDim2.fromOffset(76, 56)
    gSub.Size = UDim2.new(1, -92, 0, 16)
    gSub.Font = Enum.Font.Gotham
    gSub.TextSize = 11
    gSub.TextColor3 = Color3.fromRGB(125, 125, 138)
    gSub.TextXAlignment = Enum.TextXAlignment.Left
    gSub.Text = "PlaceId " .. tostring(game.PlaceId)
    gSub.ZIndex = 3
    gSub.Parent = gCard

    local stCard = card(64)
    secLabel(stCard, "STATUS", 16, 10)
    local stBody = Instance.new("TextLabel")
    stBody.BackgroundTransparency = 1
    stBody.Position = UDim2.fromOffset(16, 32)
    stBody.Size = UDim2.new(1, -32, 0, 22)
    stBody.Font = Enum.Font.GothamMedium
    stBody.TextSize = 14
    stBody.TextColor3 = Color3.fromRGB(235, 235, 242)
    stBody.TextXAlignment = Enum.TextXAlignment.Left
    stBody.Text = "Ready"
    stBody.ZIndex = 3
    stBody.Parent = stCard

    pg.CanvasSize = UDim2.fromOffset(0, y + 20)

    local homeFps = 60
    local fpsFrames, fpsLast = 0, tick()
    pcall(function()
        RS.RenderStepped:Connect(function()
            fpsFrames += 1
            local now = tick()
            if now - fpsLast >= 0.5 then
                homeFps = math.clamp(math.floor(fpsFrames / (now - fpsLast) + 0.5), 1, 240)
                fpsFrames = 0
                fpsLast = now
            end
        end)
    end)
    registerUIPoller(function()
        if fpsVal and fpsVal.Parent then
            fpsVal.Text = tostring(homeFps)
            fpsVal.TextColor3 = homeFps >= 45 and Color3.fromRGB(80, 220, 130)
                or (homeFps >= 25 and Color3.fromRGB(240, 190, 70) or Color3.fromRGB(230, 80, 80))
        end
        if pingVal and pingVal.Parent then
            local ping = 0
            pcall(function() ping = math.floor((LP:GetNetworkPing() or 0) * 1000 + 0.5) end)
            pingVal.Text = tostring(ping) .. " ms"
            pingVal.TextColor3 = ping <= 80 and Color3.fromRGB(80, 220, 130)
                or (ping <= 150 and Color3.fromRGB(240, 190, 70) or Color3.fromRGB(230, 80, 80))
        end
        if plrVal and plrVal.Parent then
            plrVal.Text = tostring(#P:GetPlayers())
        end
        if tagBtn and tagBtn.Parent then
            local on = false
            pcall(function()
                if _G.__4ktHeadtag and _G.__4ktHeadtag.get then on = _G.__4ktHeadtag.get() and true or false end
            end)
            tagBtn.Text = on and "Tag: ON" or "Headtag"
            tagBtn.BackgroundColor3 = on and Color3.fromRGB(36, 52, 42) or Color3.fromRGB(28, 28, 34)
        end
        if stBody and stBody.Parent then
            local bits = {}
            if CurrentWeld then table.insert(bits, "Welded") end
            if WeldIntent and WeldIntent.active then table.insert(bits, "Seeking") end
            if FLY and FLY.active then table.insert(bits, "Flying") end
            if _G.__4ktHeadtag and _G.__4ktHeadtag.get and _G.__4ktHeadtag.get() then
                table.insert(bits, "Headtag")
            end
            stBody.Text = (#bits > 0) and table.concat(bits, "  ·  ") or "Ready"
        end
    end)
end

tabBuilders.target = function()
    local page = pages.target
    page.CanvasSize = UDim2.fromOffset(0, 980)
    local tgtInput = nil -- forward-declared so Copy Anim section can read it

    -- sub-sections like reanim (Weld / Settings)
    local subBar = Instance.new("Frame")
    subBar.Size = UDim2.new(1, 0, 0, 30)
    subBar.Position = UDim2.fromOffset(0, 0)
    subBar.BackgroundColor3 = C.glassTile
    subBar.BackgroundTransparency = 0.2
    subBar.BorderSizePixel = 0
    subBar.Parent = page
    corner(subBar, 10)
    stroke(subBar, C.stroke, 1, 0.55)

    local weldSecBtn = BTN(subBar, "Weld")
    weldSecBtn.Size = UDim2.new(1/3, -6, 1, -6)
    weldSecBtn.Position = UDim2.new(0, 3, 0, 3)
    weldSecBtn.TextSize = 11
    hov(weldSecBtn)

    local copySecBtn = BTN(subBar, "Copy Anim")
    copySecBtn.Size = UDim2.new(1/3, -6, 1, -6)
    copySecBtn.Position = UDim2.new(1/3, 3, 0, 3)
    copySecBtn.TextSize = 11
    hov(copySecBtn)

    local setSecBtn = BTN(subBar, "Settings")
    setSecBtn.Size = UDim2.new(1/3, -6, 1, -6)
    setSecBtn.Position = UDim2.new(2/3, 3, 0, 3)
    setSecBtn.TextSize = 11
    hov(setSecBtn)

    local weldHost = Instance.new("Frame")
    weldHost.Name = "WeldSection"
    weldHost.Size = UDim2.new(1, 0, 0, 900)
    weldHost.Position = UDim2.fromOffset(0, 38)
    weldHost.BackgroundTransparency = 1
    weldHost.Parent = page

    local copyHost = Instance.new("Frame")
    copyHost.Name = "CopyAnimSection"
    copyHost.Size = UDim2.new(1, 0, 0, 900)
    copyHost.Position = UDim2.fromOffset(0, 38)
    copyHost.BackgroundTransparency = 1
    copyHost.Visible = false
    copyHost.Parent = page

    local settingsHost = Instance.new("Frame")
    settingsHost.Name = "SettingsSection"
    settingsHost.Size = UDim2.new(1, 0, 0, 900)
    settingsHost.Position = UDim2.fromOffset(0, 38)
    settingsHost.BackgroundTransparency = 1
    settingsHost.Visible = false
    settingsHost.Parent = page

    local function showTargetSec(which)
        weldHost.Visible = which == "weld"
        copyHost.Visible = which == "copy"
        settingsHost.Visible = which == "settings"
        setToggle(weldSecBtn, which == "weld")
        setToggle(copySecBtn, which == "copy")
        setToggle(setSecBtn, which == "settings")
        for _,pair in ipairs({{weldSecBtn,"weld"},{copySecBtn,"copy"},{setSecBtn,"settings"}}) do
            if which == pair[2] then pair[1].TextColor3 = Color3.fromRGB(8,8,12) end
            pcall(function()
                local f=C.font or Enum.Font.GothamMedium
                pair[1].Font=f
                if C.fontFace then pair[1].FontFace=C.fontFace end
            end)
        end
        play(SND.tab)
    end
    onClick(weldSecBtn, function() showTargetSec("weld") end)
    onClick(copySecBtn, function() showTargetSec("copy") end)
    onClick(setSecBtn, function() showTargetSec("settings") end)
    showTargetSec("weld")

    -- COPY ANIM SECTION (uses weld target)
    do
        local note = glassTile(copyHost)
        note.Size = UDim2.new(1, 0, 0, 36)
        note.Position = UDim2.fromOffset(0, 0)
        local noteL = L(note, "Mirror target animations live · pick target in Weld tab", 11, C.accent)
        noteL.Size = UDim2.new(1, -16, 1, 0)
        noteL.Position = UDim2.fromOffset(12, 0)
        noteL.Font = Enum.Font.GothamBold
        pcall(function() if C.fontFace then noteL.FontFace = C.fontFace end end)

        local statusCard = glassTile(copyHost)
        statusCard.Size = UDim2.new(1, 0, 0, 44)
        statusCard.Position = UDim2.fromOffset(0, 44)
        local acStatus = L(statusCard, "idle · pick target in Weld", 11, C.text3)
        acStatus.Size = UDim2.new(1, -16, 1, 0)
        acStatus.Position = UDim2.fromOffset(12, 0)

        local modeTitle = L(copyHost, "Alignment", 12, C.text)
        modeTitle.Size = UDim2.new(1, 0, 0, 16)
        modeTitle.Position = UDim2.fromOffset(0, 98)

        local modes = {
            {"right","Right"},{"left","Left"},{"front","Front"},{"back","Back"},
            {"weld","Weld"},{"above","Above"},{"orbit","Orbit"},{"free","Free"},
        }
        local modeBtns = {}
        local modeW = math.floor((innerW - 18) / 4)
        local function setMode(id)
            local sys = _G["4ktAnimCopy"]
            if sys then sys.sideMode = id end
            for mid, b in pairs(modeBtns) do setToggle(b, mid == id) end
        end
        for i, m in ipairs(modes) do
            local col = (i-1) % 4
            local row = math.floor((i-1) / 4)
            local b = BTN(copyHost, m[2])
            b.Size = UDim2.fromOffset(modeW, 30)
            b.Position = UDim2.fromOffset(col * (modeW + 6), 118 + row * 36)
            b.TextSize = 11
            hov(b)
            modeBtns[m[1]] = b
            onClick(b, function() setMode(m[1]); play(SND.click) end)
        end
        setMode("right")

        local distTitle = L(copyHost, "Distance", 12, C.text)
        distTitle.Size = UDim2.new(1, 0, 0, 16)
        distTitle.Position = UDim2.fromOffset(0, 198)
        local distCard = glassTile(copyHost)
        distCard.Size = UDim2.new(1, 0, 0, 48)
        distCard.Position = UDim2.fromOffset(0, 218)
        local distVal = L(distCard, "3.2", 12, C.text)
        distVal.Size = UDim2.fromOffset(48, 20)
        distVal.Position = UDim2.new(1, -56, 0, 14)
        distVal.TextXAlignment = Enum.TextXAlignment.Right
        local distMinus = BTN(distCard, "−")
        distMinus.Size = UDim2.fromOffset(36, 28)
        distMinus.Position = UDim2.fromOffset(12, 10)
        hov(distMinus)
        local distPlus = BTN(distCard, "+")
        distPlus.Size = UDim2.fromOffset(36, 28)
        distPlus.Position = UDim2.fromOffset(54, 10)
        hov(distPlus)
        local function bumpDist(d)
            local sys = _G["4ktAnimCopy"]
            local cur = (sys and sys.sideDistance) or 3.2
            cur = math.clamp(cur + d, 0.5, 20)
            if sys then sys.sideDistance = cur end
            distVal.Text = string.format("%.1f", cur)
        end
        onClick(distMinus, function() bumpDist(-0.5) end)
        onClick(distPlus, function() bumpDist(0.5) end)

        local optY = 278
        local spinBtn = BTN(copyHost, "Spin: OFF")
        spinBtn.Size = UDim2.new(0.5, -4, 0, 32)
        spinBtn.Position = UDim2.fromOffset(0, optY)
        hov(spinBtn)
        local motorBtn = BTN(copyHost, "Motors: ON")
        motorBtn.Size = UDim2.new(0.5, -4, 0, 32)
        motorBtn.Position = UDim2.new(0.5, 4, 0, optY)
        hov(motorBtn)
        onClick(spinBtn, function()
            local sys = _G["4ktAnimCopy"]
            if not sys then return end
            sys.spinMode = not sys.spinMode
            spinBtn.Text = sys.spinMode and "Spin: ON" or "Spin: OFF"
            setToggle(spinBtn, sys.spinMode)
        end)
        onClick(motorBtn, function()
            local sys = _G["4ktAnimCopy"]
            if not sys then return end
            sys.syncMotorTransforms = not sys.syncMotorTransforms
            motorBtn.Text = sys.syncMotorTransforms and "Motors: ON" or "Motors: OFF"
            setToggle(motorBtn, sys.syncMotorTransforms)
        end)
        setToggle(motorBtn, true)

        local startBtn = BTN(copyHost, "START COPY")
        startBtn.Size = UDim2.new(0.5, -4, 0, 40)
        startBtn.Position = UDim2.fromOffset(0, optY + 44)
        startBtn.TextSize = 13
        startBtn.Font = Enum.Font.GothamBold
        startBtn.BackgroundColor3 = C.accent
        startBtn.BackgroundTransparency = 0.1
        startBtn.TextColor3 = Color3.fromRGB(8, 8, 12)
        hov(startBtn)
        local stopBtn = BTN(copyHost, "STOP")
        stopBtn.Size = UDim2.new(0.5, -4, 0, 40)
        stopBtn.Position = UDim2.new(0.5, 4, 0, optY + 44)
        stopBtn.TextSize = 13
        stopBtn.BackgroundColor3 = C.danger
        stopBtn.BackgroundTransparency = 0.25
        hov(stopBtn)

        local function resolveCopyTarget()
            if sel and typeof(sel) == "Instance" and sel:IsA("Player") and sel.Parent then
                return sel
            end
            local q = selName or (tgtInput and tgtInput.Text) or ""
            if q ~= "" then
                local r = getPlayer(q, LP)
                if r and r[1] then return P:FindFirstChild(r[1]) end
            end
            return nil
        end

        onClick(startBtn, function()
            local sys = _G["4ktAnimCopy"]
            if not sys or type(sys.Start) ~= "function" then
                acStatus.Text = "engine not loaded"
                acStatus.TextColor3 = C.danger
                play(SND.error)
                return
            end
            local plr = resolveCopyTarget()
            if not plr then
                acStatus.Text = "type a name or pick target"
                acStatus.TextColor3 = C.warn
                play(SND.error)
                return
            end
            play(SND.on)
            local ok = sys:Start(plr)
            if ok ~= false and sys.active then
                acStatus.Text = "copying · "..plr.DisplayName
                acStatus.TextColor3 = C.good
            else
                acStatus.Text = "failed to start"
                acStatus.TextColor3 = C.danger
            end
        end)
        onClick(stopBtn, function()
            local sys = _G["4ktAnimCopy"]
            if sys and type(sys.Stop) == "function" then
                pcall(function() sys:Stop() end)
            end
            acStatus.Text = "stopped"
            acStatus.TextColor3 = C.text3
            play(SND.off)
        end)

        registerUIPoller(function()
            local sys = _G["4ktAnimCopy"]
            if not sys then return end
            if sys.active and sys.target then
                acStatus.Text = "copying · "..(sys.target.DisplayName or sys.target.Name)
                acStatus.TextColor3 = C.good
            end
        end)

        copyHost.Size = UDim2.new(1, 0, 0, optY + 100)
    end

    -- Settings: X offset sliders per weld
    do
        local sTitle = L(settingsHost, "Weld Vertical Height (Y Offset)", 13, C.text)
        sTitle.Size = UDim2.new(1,0,0,18); sTitle.Position = UDim2.fromOffset(0,0)
        local sSub = L(settingsHost, "slide vertical offset · updates live while welded", 9, C.text3)
        sSub.Size = UDim2.new(1,0,0,12); sSub.Position = UDim2.fromOffset(0,20)

        local order = {"facebang","backshots","headsit","kiss","backpack","headpat","propose","lawl","hug","chootlelo"}
        local labels = {
            facebang="Face Bang", backshots="Backshots", headsit="Headsit", kiss="Kiss",
            backpack="Backpack", headpat="Headpat", propose="Propose", lawl="Lawl",
            hug="Hug", chootlelo="Choot Lelo",
        }
        local y = 42
        local sliderSetters = {}
        local MINY, MAXY = -8, 8
        for _, key in ipairs(order) do
            local card = glassTile(settingsHost)
            card.Size = UDim2.new(1, 0, 0, 52)
            card.Position = UDim2.fromOffset(0, y)
            local nameL = L(card, labels[key] or key, 11, C.text)
            nameL.Size = UDim2.new(0.45, 0, 0, 14); nameL.Position = UDim2.fromOffset(12, 6)
            local valL = L(card, string.format("Y  %.2f", WeldOffsetY[key] or 0), 10, C.accent)
            valL.Size = UDim2.new(0.4, 0, 0, 14); valL.Position = UDim2.new(1, -120, 0, 6)
            valL.TextXAlignment = Enum.TextXAlignment.Right

            local track = Instance.new("Frame")
            track.Size = UDim2.new(1, -24, 0, 8)
            track.Position = UDim2.fromOffset(12, 32)
            track.BackgroundColor3 = C.glassInput
            track.BackgroundTransparency = 0.35
            track.BorderSizePixel = 0
            track.Parent = card
            corner(track, 4)

            local fill = Instance.new("Frame")
            fill.BackgroundColor3 = C.accent
            fill.BackgroundTransparency = 0.15
            fill.BorderSizePixel = 0
            fill.Parent = track
            corner(fill, 4)

            local function setFromRel(rel)
                local v = MINY + rel * (MAXY - MINY)
                v = math.floor(v * 20 + 0.5) / 20
                WeldOffsetY[key] = v
                local t = (v - MINY) / (MAXY - MINY)
                fill.Size = UDim2.new(t, 0, 1, 0)
                valL.Text = string.format("Y  %.2f", v)
            end
            local function setFromValue(v)
                v = math.clamp(v or 0, MINY, MAXY)
                setFromRel((v - MINY) / (MAXY - MINY))
            end
            sliderSetters[key] = setFromValue
            setFromValue(WeldOffsetY[key] or 0)

            local dragging = false
            local function fromInput(input)
                local abs = track.AbsolutePosition
                local sz = track.AbsoluteSize
                if sz.X <= 0 then return end
                local rel = math.clamp((input.Position.X - abs.X) / sz.X, 0, 1)
                setFromRel(rel)
            end
            track.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = true; fromInput(i)
                end
            end)
            UIS.InputChanged:Connect(function(i)
                if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                    fromInput(i)
                end
            end)
            UIS.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
            y = y + 58
        end
        local resetAll = BTN(settingsHost, "Reset all Y offsets")
        resetAll.Size = UDim2.new(1, 0, 0, 30)
        resetAll.Position = UDim2.fromOffset(0, y + 6)
        hov(resetAll)
        onClick(resetAll, function()
            for _, key in ipairs(order) do
                WeldOffsetY[key] = 0
                if sliderSetters[key] then sliderSetters[key](0) end
            end
            play(SND.success)
        end)
        page.CanvasSize = UDim2.fromOffset(0, math.max(980, y + 80))
    end

    local fp = weldHost
    local tTitle = L(fp, "Target Weld Actions", 13, C.text); tTitle.Size = UDim2.new(1,0,0,18); tTitle.Position = UDim2.fromOffset(0,0)
    local tStatus = L(fp, "idle", 10, C.text3); tStatus.Size = UDim2.new(1,0,0,14); tStatus.Position = UDim2.fromOffset(0,20)

    local fCard = glassTile(fp); fCard.Size = UDim2.new(1,0,0,68); fCard.Position = UDim2.fromOffset(0,40)
    local AV = Instance.new("ImageLabel"); AV.Size = UDim2.fromOffset(48,48); AV.Position = UDim2.fromOffset(10,10)
    AV.BackgroundColor3 = C.glassInput; AV.BackgroundTransparency = G.inputTransparency; AV.BorderSizePixel = 0; AV.Parent = fCard
    corner(AV, G.radiusTile); stroke(AV, C.stroke, 1, G.rowTransparency)
    local NL = L(fCard, "No target", 12, C.text); NL.Size = UDim2.new(1,-70,0,14); NL.Position = UDim2.fromOffset(70,9)
    local UL = L(fCard, "—", 10, C.text3); UL.Size = UDim2.new(1,-70,0,12); UL.Position = UDim2.fromOffset(70,26)
    local AL = L(fCard, "age —", 10, C.text3); AL.Size = UDim2.fromOffset(100,12); AL.Position = UDim2.fromOffset(70,44)
    local FL = L(fCard, "friends —", 10, C.text3); FL.Size = UDim2.fromOffset(130,12); FL.Position = UDim2.new(1,-140,0,44)

    local TSTAT = L(fp, "", 9, C.text3); TSTAT.Size = UDim2.new(1,0,0,12); TSTAT.Position = UDim2.fromOffset(0,116)

    local actGap = 6; local actW = math.floor((innerW-actGap*2)/3)
    local faceBang = BTN(fp, "Face Bang"); faceBang.Size = UDim2.fromOffset(actW,32); faceBang.Position = UDim2.fromOffset(0,134)
    local backshots = BTN(fp, "Backshots"); backshots.Size = UDim2.fromOffset(actW,32); backshots.Position = UDim2.fromOffset(actW+actGap,134)
    local headsit = BTN(fp, "Headsit"); headsit.Size = UDim2.fromOffset(actW,32); headsit.Position = UDim2.fromOffset((actW+actGap)*2,134)
    local kiss = BTN(fp, "Kiss"); kiss.Size = UDim2.fromOffset(actW,32); kiss.Position = UDim2.fromOffset(0,172)
    local backpack = BTN(fp, "Backpack"); backpack.Size = UDim2.fromOffset(actW,32); backpack.Position = UDim2.fromOffset(actW+actGap,172)
    local headpat = BTN(fp, "Headpat"); headpat.Size = UDim2.fromOffset(actW,32); headpat.Position = UDim2.fromOffset((actW+actGap)*2,172)
    local propose = BTN(fp, "Propose"); propose.Size = UDim2.fromOffset(actW,32); propose.Position = UDim2.fromOffset(0,210)
    local lawl = BTN(fp, "Lawl"); lawl.Size = UDim2.fromOffset(actW,32); lawl.Position = UDim2.fromOffset(actW+actGap,210)
    local hug = BTN(fp, "Hug"); hug.Size = UDim2.fromOffset(actW,32); hug.Position = UDim2.fromOffset((actW+actGap)*2,210)
    local chootLelo = BTN(fp, "Choot Lelo"); chootLelo.Size = UDim2.fromOffset(actW,32); chootLelo.Position = UDim2.fromOffset(0,248)
    local spectateBtn = BTN(fp, "Spectate"); spectateBtn.Size = UDim2.fromOffset(actW,32); spectateBtn.Position = UDim2.fromOffset(actW+actGap,248)
    local stopBtn = BTN(fp, "Stop All"); stopBtn.Size = UDim2.new(1,0,0,32); stopBtn.Position = UDim2.fromOffset(0,288)
    stopBtn.BackgroundColor3 = C.danger; stopBtn.BackgroundTransparency = 0.30; stopBtn.TextColor3 = C.text
    local ss = stopBtn:FindFirstChildOfClass("UIStroke"); if ss then ss.Color = C.danger end
    for _,b in ipairs({faceBang,backshots,headsit,kiss,backpack,headpat,propose,lawl,hug,chootLelo,spectateBtn}) do hov(b) end; hov(stopBtn)

    local tgtLbl = L(fp, "Target username · press Enter", 9, C.text3); tgtLbl.Size = UDim2.new(1,0,0,12); tgtLbl.Position = UDim2.fromOffset(0,330)
    tgtInput = B(fp, "enter username"); tgtInput.Size = UDim2.new(1,0,0,30); tgtInput.Position = UDim2.fromOffset(0,344)
    local tgtHint = L(fp, "", 9, C.text3); tgtHint.Size = UDim2.new(1,0,0,12); tgtHint.Position = UDim2.fromOffset(0,378)

    local allFeatureBtns = { faceBang, backshots, headsit, kiss, backpack, headpat, propose, lawl, hug, chootLelo }
    local function clearToggles() for _,b in ipairs(allFeatureBtns) do setToggle(b, false) end end

    local function startFeature(presetKey, btn)
        local targetArg = sel or selName or tgtInput.Text
        if not targetArg or targetArg == "" then play(SND.error); tStatus.Text = "enter a target"; tStatus.TextColor3 = C.danger; return end
        local myGen = StopGeneration
        clearToggles()
        local ok
        if CurrentWeld then ok = switchWeld(presetKey, targetArg) else ok = applyWeldPreset(presetKey, targetArg, myGen) end
        if ok then
            setToggle(btn, true)
            tStatus.Text = presetKey .. " → " .. (sel and sel.Name or tostring(targetArg))
            tStatus.TextColor3 = C.accent
        else
            tStatus.Text = "target not found"; tStatus.TextColor3 = C.danger; play(SND.error)
        end
    end

    onClick(faceBang,  function() startFeature("facebang",  faceBang)  end)
    onClick(backshots, function() startFeature("backshots", backshots) end)
    onClick(headsit,   function() startFeature("headsit",   headsit)   end)
    onClick(kiss,      function() startFeature("kiss",      kiss)      end)
    onClick(backpack,  function() startFeature("backpack",  backpack)  end)
    onClick(headpat,   function() startFeature("headpat",   headpat)   end)
    onClick(propose,   function() startFeature("propose",   propose)   end)
    onClick(lawl,      function() startFeature("lawl",      lawl)      end)
    onClick(hug,       function() startFeature("hug",       hug)       end)
    onClick(chootLelo, function() startFeature("chootlelo", chootLelo) end)

    -- Spectate / Teleport (not welds)
    local spectateOn = false
    local spectateConn = nil
    local function stopSpectate()
        spectateOn = false
        if spectateConn then spectateConn:Disconnect(); spectateConn = nil end
        local cam = WS.CurrentCamera
        if cam then
            pcall(function()
                cam.CameraType = Enum.CameraType.Custom
                local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
                if hum then cam.CameraSubject = hum end
            end)
        end
        setToggle(spectateBtn, false)
        if tStatus then tStatus.Text = "spectate off"; tStatus.TextColor3 = C.text3 end
    end
    local function startSpectate(targetArg)
        local plr = resolvePlayer(targetArg, LP)
        if not plr or not plr.Character then
            play(SND.error)
            if tStatus then tStatus.Text = "spectate · no target"; tStatus.TextColor3 = C.danger end
            return
        end
        local thrp = plr.Character:FindFirstChild("HumanoidRootPart")
        local thum = plr.Character:FindFirstChildOfClass("Humanoid")
        if not thrp then
            play(SND.error)
            return
        end
        stopSpectate()
        spectateOn = true
        setToggle(spectateBtn, true)
        local cam = WS.CurrentCamera
        if cam then
            pcall(function()
                cam.CameraType = Enum.CameraType.Custom
                cam.CameraSubject = thum or thrp
            end)
        end
        spectateConn = RS.Heartbeat:Connect(function()
            if not spectateOn then return end
            local p2 = plr
            if not p2 or not p2.Parent then stopSpectate(); return end
            local c2 = p2.Character
            if not c2 then return end
            local h2 = c2:FindFirstChildOfClass("Humanoid")
            local r2 = c2:FindFirstChild("HumanoidRootPart")
            local cam2 = WS.CurrentCamera
            if cam2 and (h2 or r2) then
                pcall(function() cam2.CameraSubject = h2 or r2 end)
            end
        end)
        play(SND.on)
        if tStatus then tStatus.Text = "spectating · "..plr.Name; tStatus.TextColor3 = C.good end
    end
    onClick(spectateBtn, function()
        if spectateOn then
            play(SND.off); stopSpectate(); return
        end
        local targetArg = sel or selName or tgtInput.Text
        if not targetArg or tostring(targetArg) == "" then
            play(SND.error)
            if tStatus then tStatus.Text = "pick a target first"; tStatus.TextColor3 = C.danger end
            return
        end
        startSpectate(targetArg)
    end)

    onClick(stopBtn, function()
        pcall(function() if spectateOn then stopSpectate() end end)
        stopWeld(); clearToggles()
        if _G.stop4ktFly then _G.stop4ktFly() end
        _G.__4ktAutoReweld = nil
        tStatus.Text = "stopped"; tStatus.TextColor3 = C.text3
        play(SND.off)
    end)

    -- Click Target Tool card
    local ctTitle = L(fp, "Click Target Tool", 12, C.text)
    ctTitle.Size = UDim2.new(1,0,0,16); ctTitle.Position = UDim2.fromOffset(0, 400)
    local ctSub = L(fp, "equip from inventory · click player to weld · unequip stops", 9, C.text3)
    ctSub.Size = UDim2.new(1,0,0,12); ctSub.Position = UDim2.fromOffset(0, 418)

    local ctCard = glassTile(fp)
    ctCard.Size = UDim2.new(1,0,0,96); ctCard.Position = UDim2.fromOffset(0, 436)

    local ctPresetLbl = L(ctCard, "weld mode", 9, C.text3)
    ctPresetLbl.Size = UDim2.fromOffset(80,12); ctPresetLbl.Position = UDim2.fromOffset(12, 8)

    local ctPresetBtn = BTN(ctCard, CLICK_PRESET_LABEL[ClickToolPreset] or "Face Bang")
    ctPresetBtn.Size = UDim2.new(1, -24, 0, 28); ctPresetBtn.Position = UDim2.fromOffset(12, 24)
    ctPresetBtn.TextSize = 11; hov(ctPresetBtn)

    local ctIdx = 1
    for i,k in ipairs(CLICK_PRESET_ORDER) do
        if k == ClickToolPreset then ctIdx = i; break end
    end
    onClick(ctPresetBtn, function()
        ctIdx = (ctIdx % #CLICK_PRESET_ORDER) + 1
        local key = CLICK_PRESET_ORDER[ctIdx]
        ClickToolPreset = key
        if _G.__4ktSetClickToolPreset then _G.__4ktSetClickToolPreset(key) end
        ctPresetBtn.Text = CLICK_PRESET_LABEL[key] or key
        play(SND.tab)
        tStatus.Text = "tool preset · " .. (CLICK_PRESET_LABEL[key] or key)
        tStatus.TextColor3 = C.accent
    end)

    local ctGive = BTN(ctCard, "Give Tool")
    ctGive.Size = UDim2.fromOffset(100, 28); ctGive.Position = UDim2.fromOffset(12, 58)
    ctGive.BackgroundColor3 = C.accent; ctGive.BackgroundTransparency = 0.25; ctGive.TextColor3 = C.text
    hov(ctGive)
    local ctRemove = BTN(ctCard, "Remove")
    ctRemove.Size = UDim2.fromOffset(80, 28); ctRemove.Position = UDim2.fromOffset(120, 58)
    hov(ctRemove)

    onClick(ctGive, function()
        if giveClickTool then
            giveClickTool()
            play(SND.success)
            tStatus.Text = "tool in backpack · equip & click a player"
            tStatus.TextColor3 = C.good
        end
    end)
    onClick(ctRemove, function()
        destroyClickTool()
        play(SND.off)
        tStatus.Text = "tool removed"
        tStatus.TextColor3 = C.text3
    end)

    do
        local UIS_NT = game:GetService("UserInputService")
        local getNP = _G.__4ktGetNearestPlayer
        local swW = _G.__4ktSwitchWeld
        local stW = _G.__4ktStopWeld
        local NT = _G.__4ktNearest or {}
        _G.__4ktNearest = NT
        local NEAR_TOOL_NAME = "4kt Nearest Tool"
        local BLOCKED_KEYS = {
            [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true, [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
            [Enum.KeyCode.Space] = true, [Enum.KeyCode.LeftShift] = true, [Enum.KeyCode.LeftControl] = true,
            [Enum.KeyCode.Tab] = true, [Enum.KeyCode.Escape] = true,
        }

        local ntTitle = L(fp, "Nearest Target Tool", 12, C.text)
        ntTitle.Size = UDim2.new(1,0,0,16); ntTitle.Position = UDim2.fromOffset(0, 544)
        local ntSub = L(fp, "weld the closest player · floating button · hotkey", 9, C.text3)
        ntSub.Size = UDim2.new(1,0,0,12); ntSub.Position = UDim2.fromOffset(0, 562)

        local ntCard = glassTile(fp)
        ntCard.Size = UDim2.new(1,0,0,150); ntCard.Position = UDim2.fromOffset(0, 580)

        -- row 1: weld mode (shared with Click Target)
        local ntModeLbl = L(ntCard, "weld mode", 9, C.text3)
        ntModeLbl.Size = UDim2.fromOffset(80,12); ntModeLbl.Position = UDim2.fromOffset(12, 8)
        local ntModeBtn = BTN(ntCard, CLICK_PRESET_LABEL[ClickToolPreset] or "Face Bang")
        ntModeBtn.Size = UDim2.new(1,-24,0,28); ntModeBtn.Position = UDim2.fromOffset(12, 24)
        ntModeBtn.TextSize = 11; hov(ntModeBtn)
        local ntIdx = 1
        for i,k in ipairs(CLICK_PRESET_ORDER) do
            if k == ClickToolPreset then ntIdx = i; break end
        end
        onClick(ntModeBtn, function()
            ntIdx = (ntIdx % #CLICK_PRESET_ORDER) + 1
            local key = CLICK_PRESET_ORDER[ntIdx]
            ClickToolPreset = key
            if _G.__4ktSetClickToolPreset then _G.__4ktSetClickToolPreset(key) end
            if NT.refreshFloatText then NT.refreshFloatText() end
            ntModeBtn.Text = CLICK_PRESET_LABEL[key] or key
            play(SND.tab)
            tStatus.Text = "weld mode · " .. (CLICK_PRESET_LABEL[key] or key)
            tStatus.TextColor3 = C.accent
        end)

        -- weld nearest, or stop if already welding (toggle)
        local function weldNearest()
            if WeldIntent.active or CurrentWeld then
                if stW then stW() end
                play(SND.off)
                tStatus.Text = "weld stopped"; tStatus.TextColor3 = C.text3
                return
            end
            local plr = getNP and getNP(LP)
            if not plr then
                play(SND.error)
                tStatus.Text = "no player nearby"; tStatus.TextColor3 = C.danger
                return
            end
            if swW then swW(ClickToolPreset, plr) end
            if NT.refreshFloatText then NT.refreshFloatText() end
            play(SND.on)
            tStatus.Text = "nearest · " .. plr.Name .. " · " .. (CLICK_PRESET_LABEL[ClickToolPreset] or ClickToolPreset)
            tStatus.TextColor3 = C.good
        end
        NT.fire = weldNearest

        -- row 2: give / remove the tool (same as Click Target)
        local ntGive = BTN(ntCard, "Give Tool", true)
        ntGive.Size = UDim2.fromOffset(120, 28); ntGive.Position = UDim2.fromOffset(12, 60)
        ntGive.TextSize = 11; hov(ntGive)
        local ntRemove = BTN(ntCard, "Remove Tool")
        ntRemove.Size = UDim2.fromOffset(120, 28); ntRemove.Position = UDim2.fromOffset(142, 60)
        ntRemove.TextSize = 11; hov(ntRemove)
        onClick(ntGive, function()
            local ok, err = pcall(function() NT.setFloat(true) end)
            if ok then
                play(SND.success)
                tStatus.Text = "floating button given · drag it · tap to weld nearest"
                tStatus.TextColor3 = C.good
            else
                play(SND.error)
                tStatus.Text = "give failed: " .. tostring(err):sub(1, 90)
                tStatus.TextColor3 = C.danger
                warn("[4kt] floating button error:", err)
            end
        end)
        onClick(ntRemove, function()
            local ok, err = pcall(function() NT.setFloat(false) end)
            if ok then
                play(SND.off)
                tStatus.Text = "floating button removed"
                tStatus.TextColor3 = C.text3
            else
                tStatus.Text = "remove failed: " .. tostring(err):sub(1, 90)
                tStatus.TextColor3 = C.danger
                warn("[4kt] floating button error:", err)
            end
        end)

        -- row 3: hotkey (set / clear) with a clear chip
        local ntHotLbl = L(ntCard, "hotkey (PC)", 9, C.text3)
        ntHotLbl.Size = UDim2.fromOffset(120,12); ntHotLbl.Position = UDim2.fromOffset(12, 98)
        local ntHotBtn = BTN(ntCard, "none")
        ntHotBtn.Size = UDim2.fromOffset(120, 28); ntHotBtn.Position = UDim2.fromOffset(12, 112)
        ntHotBtn.TextSize = 11; hov(ntHotBtn)
        local ntHotClear = BTN(ntCard, "Clear")
        ntHotClear.Size = UDim2.fromOffset(80, 28); ntHotClear.Position = UDim2.fromOffset(142, 112)
        ntHotClear.TextSize = 11; hov(ntHotClear)

        local function hotkeyText()
            return NT.hotkey and NT.hotkey.Name or "none"
        end
        local function refreshHot()
            ntHotBtn.Text = NT.waiting and "press a key…" or hotkeyText()
        end
        refreshHot()
        onClick(ntHotBtn, function()
            NT.waiting = true
            refreshHot()
            tStatus.Text = "press a key for nearest weld"
            tStatus.TextColor3 = C.accent
            play(SND.tab)
        end)
        onClick(ntHotClear, function()
            NT.hotkey = nil
            NT.waiting = false
            refreshHot()
            tStatus.Text = "hotkey cleared"; tStatus.TextColor3 = C.text3
            play(SND.off)
        end)

        -- one global key listener; the hotkey lives in _G.__4ktNearest
        if not NT.conn then
            NT.conn = UIS_NT.InputBegan:Connect(function(input, gp)
                if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
                if NT.waiting then
                    NT.waiting = false
                    if input.KeyCode == Enum.KeyCode.Escape then
                        NT.hotkey = nil
                    elseif BLOCKED_KEYS[input.KeyCode] then
                        -- movement / system keys can't be used for the hotkey
                        pcall(function() notify("Nearest Hotkey", "pick another key (not WASD / Space / Shift / Tab)", 3) end)
                    else
                        NT.hotkey = input.KeyCode
                        pcall(function() notify("Nearest Hotkey", "bound to " .. input.KeyCode.Name, 2) end)
                    end
                    pcall(function() if NT.refreshHot then NT.refreshHot() end end)
                    return
                end
                if gp then return end
                if NT.hotkey and input.KeyCode == NT.hotkey and NT.fire then
                    NT.fire()
                end
            end)
        end
        NT.refreshHot = refreshHot

        -- floating button (mobile): draggable rectangle showing the weld preset name
        local function makeFloatDrag(frame, handle)
            local dragging, dragStart, startPos, moved = false, nil, nil, false
            local function begin(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = true; moved = false; dragStart = i.Position; startPos = frame.Position
                end
            end
            frame.InputBegan:Connect(begin)
            handle.InputBegan:Connect(begin)
            UIS_NT.InputChanged:Connect(function(i)
                if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                    local d = i.Position - dragStart
                    if math.abs(d.X) + math.abs(d.Y) > 6 then moved = true end
                    frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
                end
            end)
            UIS_NT.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
            return function()
                local was = moved
                moved = false
                return was
            end
        end

        local function floatLabel()
            return "NEAR · " .. (CLICK_PRESET_LABEL[ClickToolPreset] or ClickToolPreset)
        end

        local function setFloat(on)
            NT.floatOn = (on == true)
            local fb = ScreenGui:FindFirstChild("4ktNearestFloat")
            if NT.floatOn then
                if not fb then
                    fb = Instance.new("Frame")
                    fb.Name = "4ktNearestFloat"
                    fb.Size = UDim2.fromOffset(112, 34)
                    fb.Position = UDim2.new(1, -124, 0.5, -17)
                    fb.BackgroundColor3 = C.glassTile
                    fb.BackgroundTransparency = 0.05
                    fb.BorderSizePixel = 0
                    fb.ZIndex = 50
                    fb.Parent = ScreenGui
                    corner(fb, 8)
                    stroke(fb, C.accent, 1.2, 0.2)
                    local go = Instance.new("TextButton")
                    go.Name = "NearBtn"
                    go.Size = UDim2.new(1, 0, 1, 0)
                    go.BackgroundTransparency = 1
                    go.Text = floatLabel()
                    go.TextColor3 = C.accent
                    go.Font = Enum.Font.GothamBold
                    go.TextSize = 12
                    go.ZIndex = 51
                    go.Parent = fb
                    local wasDragged = makeFloatDrag(fb, go)
                    go.MouseButton1Click:Connect(function()
                        if wasDragged() then return end
                        local ok, err = pcall(function() if NT.fire then NT.fire() end end)
                        if not ok then warn("[4kt] nearest weld error:", err) end
                    end)
                    local x = Instance.new("TextButton")
                    x.Size = UDim2.fromOffset(16, 16)
                    x.Position = UDim2.new(1, -8, 0, -8)
                    x.BackgroundColor3 = Color3.fromRGB(60, 24, 24)
                    x.Text = "×"
                    x.TextColor3 = Color3.fromRGB(255, 200, 200)
                    x.Font = Enum.Font.GothamBold
                    x.TextSize = 12
                    x.ZIndex = 52
                    x.Parent = fb
                    corner(x, 8)
                    x.MouseButton1Click:Connect(function() setFloat(false) end)
                end
            elseif fb then
                fb:Destroy()
            end
        end
        NT.setFloat = setFloat
        NT.refreshFloatText = function()
            local fb = ScreenGui:FindFirstChild("4ktNearestFloat")
            local go = fb and fb:FindFirstChild("NearBtn")
            if go then go.Text = floatLabel() end
        end

        -- mobile starts with the floating button on; PC starts off
        local startOn = NT.floatOn
        if startOn == nil then
            startOn = (UIS_NT.TouchEnabled and not UIS_NT.KeyboardEnabled) == true
        end
        setFloat(startOn)
    end

    page.CanvasSize = UDim2.fromOffset(0, math.max(page.CanvasSize.Y.Offset, 760))

    local lastHintState = nil
    registerUIPoller(function()
        local joined = sel ~= nil
        local offline = (not sel) and (selName ~= nil or selId ~= nil)
        if joined then
            local inS = false; for _,p in ipairs(P:GetPlayers()) do if p==sel then inS=true; break end end
            if not inS then joined=false; offline=true end
        end
        local state = joined and "joined" or (offline and "offline" or "none")
        if state ~= lastHintState then
            lastHintState = state
            if state=="joined" then tgtHint.Text="target joined"; tgtHint.TextColor3=C.good
            elseif state=="offline" then tgtHint.Text="target offline · will attach on spawn"; tgtHint.TextColor3=C.warn
            else tgtHint.Text=""; tgtHint.TextColor3=C.text3 end
        end
        if not sel then
            if selName then TSTAT.Text="target left · "..selName; TSTAT.TextColor3=C.danger
            elseif selId then TSTAT.Text="target left"; TSTAT.TextColor3=C.danger
            elseif TSTAT.Text~="" then TSTAT.Text="" end
            return
        end
        local inS=false; for _,p in ipairs(P:GetPlayers()) do if p==sel then inS=true; break end end
        if not inS then TSTAT.Text="target left"; TSTAT.TextColor3=C.danger; return end
        local c=sel.Character; if not c then TSTAT.Text="respawning…"; TSTAT.TextColor3=C.warn; return end
        local h=c:FindFirstChildOfClass("Humanoid"); if not h then TSTAT.Text="no humanoid"; TSTAT.TextColor3=C.warn; return end
        if h.Health<=0 then TSTAT.Text="target dead"; TSTAT.TextColor3=C.warn; return end
        local ping=0; pcall(function() ping=math.floor(sel:GetNetworkPing()*1000) end)
        TSTAT.Text="target locked · "..ping.."ms"; TSTAT.TextColor3=C.good
    end)

    -- strict username resolution. order:
    --   1. exact Name (case-sensitive)
    --   2. exact Name (case-insensitive)
    --   3. exact DisplayName, unique
    --   4. unique Name prefix (case-insensitive)
    --   5. unique substring of Name or DisplayName (case-insensitive)
    --   6. offline: POST users/v1/usernames/users
    --   7. offline: GET users/v1/users/search by keyword
    -- any tie in 3/4/5 bails with a count
    local function collect(pred)
        local out = {}
        for _,p in ipairs(P:GetPlayers()) do
            if p ~= LP and pred(p) then table.insert(out, p) end
        end
        return out
    end
    local function selectByName(rawName)
        if not rawName or rawName=="" then play(SND.error); tStatus.Text="enter a username"; tStatus.TextColor3=C.danger; tgtHint.Text=""; return end
        local name = rawName:gsub("^%s+",""):gsub("%s+$",""):gsub("^%s*@+%s*","")
        if name == "" then play(SND.error); tStatus.Text="enter a username"; tStatus.TextColor3=C.danger; return end
        local lower = string.lower(name)

        -- 1. exact Name case-sensitive
        local found
        for _,p in ipairs(P:GetPlayers()) do
            if p ~= LP and p.Name == name then found = p; break end
        end
        -- 2. exact Name case-insensitive
        if not found then
            local c = collect(function(p) return string.lower(p.Name) == lower end)
            if #c == 1 then found = c[1]
            elseif #c > 1 then play(SND.error); tStatus.Text="ambiguous — "..#c.." players"; tStatus.TextColor3=C.warn; return end
        end
        -- 3. exact DisplayName, unique
        if not found then
            local c = collect(function(p) return string.lower(p.DisplayName) == lower end)
            if #c == 1 then found = c[1]
            elseif #c > 1 then play(SND.error); tStatus.Text="ambiguous display — "..#c.." players"; tStatus.TextColor3=C.warn; return end
        end
        -- 4. unique Name prefix
        if not found then
            local c = collect(function(p) return string.lower(p.Name):sub(1,#lower) == lower end)
            if #c == 1 then found = c[1]
            elseif #c > 1 then play(SND.error); tStatus.Text="ambiguous prefix — "..#c.." players"; tStatus.TextColor3=C.warn; return end
        end
        -- 5. unique substring in Name or DisplayName
        if not found then
            local c = collect(function(p)
                return string.lower(p.Name):find(lower,1,true)
                    or string.lower(p.DisplayName):find(lower,1,true)
            end)
            if #c == 1 then found = c[1]
            elseif #c > 1 then play(SND.error); tStatus.Text="ambiguous substring — "..#c.." players"; tStatus.TextColor3=C.warn; return end
        end

        if found then
            sel=found; selId=found.UserId; selName=found.Name; selDisplay=found.DisplayName; tgtJoinState="joined"
            tStatus.Text="target · "..found.Name; tStatus.TextColor3=C.good
            NL.Text=found.DisplayName; UL.Text="@"..found.Name
            AL.Text="age —"; FL.Text="friends —"
            tgtHint.Text="target joined"; tgtHint.TextColor3=C.good
            tgtInput.Text=found.Name
            pcall(function() AV.Image=P:GetUserThumbnailAsync(found.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
            task.spawn(function()
                pcall(function()
                    local r=HS:GetAsync("https://users.roblox.com/v1/users/"..found.UserId)
                    local d=HS:JSONDecode(r)
                    if d.created then
                        local c=DateTime.fromISO(d.created)
                        local days=(DateTime.now().UnixTimestamp-c.UnixTimestamp)/86400
                        if days<30 then AL.Text="age "..math.floor(days).."d"
                        elseif days<365 then AL.Text="age "..math.floor(days/30).."mo"
                        else AL.Text="age "..math.floor(days/365).."y" end
                    end
                end)
                pcall(function()
                    local r=HS:GetAsync("https://friends.roblox.com/v1/users/"..found.UserId.."/friends/count")
                    local d=HS:JSONDecode(r)
                    if d.count then FL.Text="friends "..d.count end
                end)
            end)
            return
        end

        -- 6. offline username resolve
        local offlineId, offlineDisplay, offlineName = nil, nil, nil
        pcall(function()
            local body = HS:JSONEncode({ usernames = { name }, excludeBannedUsers = false })
            local res  = HS:PostAsync("https://users.roblox.com/v1/usernames/users", body, Enum.HttpContentType.ApplicationJson)
            local dec  = HS:JSONDecode(res)
            if dec.data and dec.data[1] then
                offlineId = dec.data[1].id
                offlineName = dec.data[1].name
                offlineDisplay = dec.data[1].displayName or offlineName or name
            end
        end)
        -- 7. offline users/search
        if not offlineId then
            pcall(function()
                local res = HS:GetAsync("https://users.roblox.com/v1/users/search?keyword="..HS:UrlEncode(name).."&limit=10")
                local dec = HS:JSONDecode(res)
                if dec.data then
                    for _,u in ipairs(dec.data) do
                        if u.name and string.lower(u.name) == lower then
                            offlineId = u.id; offlineName = u.name; offlineDisplay = u.displayName or u.name; break
                        end
                    end
                    if not offlineId then
                        for _,u in ipairs(dec.data) do
                            if u.displayName and string.lower(u.displayName) == lower then
                                offlineId = u.id; offlineName = u.name; offlineDisplay = u.displayName or u.name; break
                            end
                        end
                    end
                end
            end)
        end
        if not offlineId then
            play(SND.error)
            tStatus.Text="no player found · "..name
            tStatus.TextColor3=C.danger
            tgtHint.Text="name does not match any username or display name"
            tgtHint.TextColor3=C.danger
            return
        end

        sel=nil; selId=offlineId; selName=offlineName or name; selDisplay=offlineDisplay or name; tgtJoinState="offline"
        tStatus.Text="waiting for · "..(offlineDisplay or name); tStatus.TextColor3=C.warn
        NL.Text=offlineDisplay or name; UL.Text="@"..(offlineName or name)
        pcall(function() AV.Image=P:GetUserThumbnailAsync(offlineId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
        AL.Text="age —"; FL.Text="friends —"
        tgtHint.Text="target offline · will attach on spawn"; tgtHint.TextColor3=C.warn
        task.spawn(function()
            pcall(function()
                local r=HS:GetAsync("https://users.roblox.com/v1/users/"..offlineId)
                local d=HS:JSONDecode(r)
                if d.created then
                    local c=DateTime.fromISO(d.created)
                    local days=(DateTime.now().UnixTimestamp-c.UnixTimestamp)/86400
                    if days<30 then AL.Text="age "..math.floor(days).."d"
                    elseif days<365 then AL.Text="age "..math.floor(days/30).."mo"
                    else AL.Text="age "..math.floor(days/365).."y" end
                end
            end)
            pcall(function()
                local r=HS:GetAsync("https://friends.roblox.com/v1/users/"..offlineId.."/friends/count")
                local d=HS:JSONDecode(r)
                if d.count then FL.Text="friends "..d.count end
            end)
        end)
    end

    tgtInput.FocusLost:Connect(function(enterPressed)
        TypedTargetQuery = tostring(tgtInput.Text or "")
        if enterPressed then play(SND.click); selectByName(tgtInput.Text) end
    end)
    tgtInput:GetPropertyChangedSignal("Text"):Connect(function()
        TypedTargetQuery = tostring(tgtInput.Text or "")
        if not sel and not selName then tgtHint.Text=""; tgtHint.TextColor3=C.text3 end
    end)

    P.PlayerRemoving:Connect(function(p)
        if sel==p then
            if WeldIntent.active and WeldIntent.presetKey then
                local wasTgt = false
                local t = WeldIntent.target
                if typeof(t)=="Instance" and t:IsA("Player") then wasTgt = (t==p)
                elseif t and tostring(t):lower()==string.lower(p.Name) then wasTgt = true end
                if wasTgt then
                    _G.__4ktAutoReweld = { preset = WeldIntent.presetKey, userId = p.UserId, name = p.Name }
                end
            end
            selId=p.UserId; selName=p.Name; selDisplay=p.DisplayName; sel=nil; tgtJoinState="offline"
            tgtHint.Text="target offline · will attach on spawn"; tgtHint.TextColor3=C.warn
            if _G.__4ktAutoReweld then
                stopWeld(); clearToggles()
                tStatus.Text = "target left · weld stopped"
                tStatus.TextColor3 = C.danger
            end
        end
    end)
    P.PlayerAdded:Connect(function(p)
        local match=(selId and p.UserId==selId) or (selName and string.lower(p.Name)==string.lower(selName)) or (selDisplay and string.lower(p.DisplayName)==string.lower(selDisplay))
        if match and not sel then
            sel=p; selId=p.UserId; selName=p.Name; selDisplay=p.DisplayName; tgtJoinState="joined"
            tStatus.Text="joined · "..p.Name; tStatus.TextColor3=C.good
            NL.Text=p.DisplayName; UL.Text="@"..p.Name; tgtInput.Text=p.Name
            pcall(function() AV.Image=P:GetUserThumbnailAsync(p.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
            local reweld = _G.__4ktAutoReweld
            if reweld and reweld.userId == p.UserId and reweld.preset and WELD_PRESETS[reweld.preset] then
                _G.__4ktAutoReweld = nil
                task.spawn(function()
                    local deadline = tick() + 15
                    while tick() < deadline do
                        if p.Character then
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                            if hum and hrp and hum.Health > 0 then break end
                        end
                        task.wait(0.2)
                    end
                    task.wait(1.0)
                    if sel ~= p then return end
                    local applied = false
                    for attempt = 1, 5 do
                        if sel ~= p then return end
                        if not WeldIntent.active then
                            local myGen = StopGeneration
                            applied = applyWeldPreset(reweld.preset, p, myGen)
                        end
                        if applied then break end
                        task.wait(0.8)
                    end
                    if applied then
                        local map = { facebang=faceBang, backshots=backshots, headsit=headsit, kiss=kiss, backpack=backpack, headpat=headpat, propose=propose, lawl=lawl, hug=hug, chootlelo=chootLelo }
                        clearToggles(); local b = map[reweld.preset]; if b then setToggle(b, true) end
                        tStatus.Text = "re-welded · "..reweld.preset.." · "..p.Name
                        tStatus.TextColor3 = C.accent
                    else
                        tStatus.Text = "re-weld failed · "..p.Name
                        tStatus.TextColor3 = C.danger
                    end
                end)
            end
        end
    end)

    for _,p in ipairs(P:GetPlayers()) do
        if p ~= LP then
            p.CharacterAdded:Connect(function()
                if not WeldIntent.active or not WeldIntent.presetKey then return end
                local t = WeldIntent.target
                local isThis = false
                if typeof(t)=="Instance" and t:IsA("Player") then isThis = (t == p)
                elseif t and tostring(t):lower() == string.lower(p.Name) then isThis = true end
                if not isThis then return end
                local stash = WeldIntent.presetKey
                task.wait(0.6)
                if not WeldIntent.active then return end
                local myGen = StopGeneration
                applyWeldPreset(stash, p, myGen)
            end)
        end
    end
    P.PlayerAdded:Connect(function(p)
        if p == LP then return end
        p.CharacterAdded:Connect(function()
            if not WeldIntent.active or not WeldIntent.presetKey then return end
            local t = WeldIntent.target
            local isThis = false
            if typeof(t)=="Instance" and t:IsA("Player") then isThis = (t == p)
            elseif t and tostring(t):lower() == string.lower(p.Name) then isThis = true end
            if not isThis then return end
            local stash = WeldIntent.presetKey
            task.wait(0.6)
            if not WeldIntent.active then return end
            local myGen = StopGeneration
            applyWeldPreset(stash, p, myGen)
        end)
    end)
end


-- MOVE TAB
local KT4_ANIM_PACKS = {
        { name = "Vampire",       idle1 = "1083445855", idle2 = "1083450166", walk = "1083473930", run = "1083462077", jump = "1083455352", fall = "1083443587", climb = "1083439238", swim = "1083468726", swimidle = "1083471239" },
        { name = "Superhero",     idle1 = "616111295",  idle2 = "616113536",  walk = "616122287",  run = "616117076",  jump = "616115533",  fall = "616108001",  climb = "616104706",  swim = "616119360",  swimidle = "616120861"  },
        { name = "Zombie",        idle1 = "616158929",  idle2 = "616160636",  walk = "616168032",  run = "616163682",  jump = "616161997",  fall = "616157476",  climb = "616156119",  swim = "616165109",  swimidle = "616166655"  },
        { name = "Ninja",         idle1 = "656117400",  idle2 = "656118341",  walk = "656121766",  run = "656118852",  jump = "656117878",  fall = "656115606",  climb = "656114359",  swim = "656119721",  swimidle = "656121397"  },
        { name = "Mage",          idle1 = "707742142",  idle2 = "707855907",  walk = "707897309",  run = "707861613",  jump = "707853694",  fall = "707829716",  climb = "707826056",  swim = "707876443",  swimidle = "707894699"  },
        { name = "Levitation",    idle1 = "616006778",  idle2 = "616008087",  walk = "616013216",  run = "616010382",  jump = "616008936",  fall = "616005863",  climb = "616003713",  swim = "616011509",  swimidle = "616012453"  },
        { name = "Astronaut",     idle1 = "891621366",  idle2 = "891633237",  walk = "891667138",  run = "891636393",  jump = "891627522",  fall = "891617961",  climb = "891609353",  swim = "891639666",  swimidle = "891663592"  },
        { name = "Werewolf",      idle1 = "1083195517", idle2 = "1083214717", walk = "1083178339", run = "1083216690", jump = "1083218792", fall = "1083189019", climb = "1083182000", swim = "1083222527", swimidle = "1083225406" },
        { name = "Cartoony",      idle1 = "742637544",  idle2 = "742638445",  walk = "742640026",  run = "742638842",  jump = "742637942",  fall = "742636889",  climb = "742636889",  swim = "742639220",  swimidle = "742639812"  },
        { name = "Pirate",        idle1 = "750781874",  idle2 = "750782770",  walk = "750785693",  run = "750783738",  jump = "750782230",  fall = "750780242",  climb = "750779899",  swim = "750784579",  swimidle = "750785176"  },
        { name = "Sneaky",        idle1 = "1132473842", idle2 = "1132477671", walk = "1132510133", run = "1132494274", jump = "1132489853", fall = "1132469004", climb = "1132461372", swim = "1132500520", swimidle = "1132506407" },
        { name = "Toy",           idle1 = "782841498",  idle2 = "782845736",  walk = "782843345",  run = "782842708",  jump = "782847020",  fall = "782846423",  climb = "782843869",  swim = "782844582",  swimidle = "782845186"  },
        { name = "Knight",        idle1 = "657595757",  idle2 = "657568135",  walk = "657552124",  run = "657564596",  jump = "658409194",  fall = "657600338",  climb = "658360781",  swim = "657560551",  swimidle = "657557095"  },
        { name = "Confident",     idle1 = "1069977950", idle2 = "1069987858", walk = "1070017263", run = "1070001516", jump = "1069984524", fall = "1069973677", climb = "1069946257", swim = "1070009914", swimidle = "1070012137" },
        { name = "Popstar",       idle1 = "1212900985", idle2 = "1212900985", walk = "1212980338", run = "1212980348", jump = "1212954642", fall = "1212900995", climb = "1213044953", swim = "1212852603", swimidle = "1212998578" },
        { name = "Princess",      idle1 = "941003647",  idle2 = "941013098",  walk = "941028902",  run = "941015281",  jump = "941008832",  fall = "941000007",  climb = "940996062",  swim = "941018893",  swimidle = "941025398"  },
        { name = "Cowboy",        idle1 = "1014390418", idle2 = "1014398616", walk = "1014421541", run = "1014401683", jump = "1014394726", fall = "1014384571", climb = "1014380606", swim = "1014406523", swimidle = "1014411816" },
        { name = "Patrol",        idle1 = "1149612882", idle2 = "1150842221", walk = "1151231493", run = "1150967949", jump = "1150944216", fall = "1148863382", climb = "1148811837", swim = "1151204998", swimidle = "1151221899" },
        { name = "Elder",         idle1 = "845397899",  idle2 = "845400520",  walk = "845403856",  run = "845386501",  jump = "845398858",  fall = "845396048",  climb = "845392038",  swim = "845401742",  swimidle = "845403127"  },
        { name = "Ghost",         idle1 = "616006778",  idle2 = "616008087",  walk = "616010382",  run = "616013216",  jump = "616008936",  fall = "616005863",  climb = "616003713",  swim = "616011509",  swimidle = "616012453"  },
        { name = "Bubbly",        idle1 = "910004836",  idle2 = "910009958",  walk = "910034870",  run = "910025107",  jump = "910016857",  fall = "910001910",  climb = "909997997",  swim = "910028158",  swimidle = "910030921"  },
        { name = "Robot",         idle1 = "616088211",  idle2 = "616089559",  walk = "616095330",  run = "616091570",  jump = "616090535",  fall = "616087089",  climb = "616086039",  swim = "616092998",  swimidle = "616094091"  },
        { name = "Stylish",       idle1 = "616136790",  idle2 = "616138447",  walk = "616146177",  run = "616140816",  jump = "616139451",  fall = "616134815",  climb = "616133594",  swim = "616143378",  swimidle = "616144772"  },
        { name = "Oldschool",     idle1 = "5319828216", idle2 = "5319831086", walk = "5319847204", run = "5319844329", jump = "5319841935", fall = "5319839762", climb = "5319816685", swim = "5319850266", swimidle = "5319852613" },
        { name = "Rthro",         idle1 = "2510196951", idle2 = "2510197257", walk = "2510202577", run = "2510198475", jump = "2510197830", fall = "2510195892", climb = "2510192778", swim = "2510199791", swimidle = "2510201162" },
        { name = "Bold",          idle1 = "16738333868",idle2 = "16738334710",walk = "16738340646",run = "16738337225",jump = "16738336650",fall = "16738333171",climb = "16738332469",swim = "16738339158",swimidle = "16738339817"},
        { name = "Adidas Sports", idle1 = "18537376492",idle2 = "18537371272",walk = "18537392113",run = "18537384940",jump = "18537380791",fall = "18537367238",climb = "18537363391",swim = "18537389531",swimidle = "18537387180"},
        { name = "FE Zombie",     idle1 = "3489171152", idle2 = "3489171152", walk = "3489174223", run = "3489173414", jump = "616161997",  fall = "616157476",  climb = "616156119",  swim = "616165109",  swimidle = "616166655"  },
        { name = "Cyberpunk Scout", idle1 = "10921132962", idle2 = "10921132962", walk = "10921134268", run = "10921135644", jump = "10921137402", fall = "10921136539", climb = "10921138241", swim = "10921139120", swimidle = "10921140012" },
        { name = "Anime Champion",  idle1 = "10921291831", idle2 = "10921291831", walk = "10921292940", run = "10921293815", jump = "10921294559", fall = "10921295240", climb = "10921296011", swim = "10921296719", swimidle = "10921297424" },
        { name = "Shinobi Assassin", idle1 = "10921157929", idle2 = "10921157929", walk = "10921158562", run = "10921159222", jump = "10921159841", fall = "10921160455", climb = "10921161042", swim = "10921161661", swimidle = "10921162294" },
        { name = "Levitation Celestial", idle1 = "10921147841", idle2 = "10921147841", walk = "10921148560", run = "10921149231", jump = "10921149864", fall = "10921150482", climb = "10921151104", swim = "10921151739", swimidle = "10921152382" },
        { name = "Titan Brute",     idle1 = "10921167421", idle2 = "10921167421", walk = "10921168054", run = "10921168691", jump = "10921169324", fall = "10921169950", climb = "10921170577", swim = "10921171204", swimidle = "10921171831" },
        { name = "Feline Beast",    idle1 = "10921176840", idle2 = "10921176840", walk = "10921177473", run = "10921178106", jump = "10921178739", fall = "10921179372", climb = "10921180005", swim = "10921180638", swimidle = "10921181271" },
        { name = "Matrix Glitch",   idle1 = "10921186280", idle2 = "10921186280", walk = "10921186913", run = "10921187546", jump = "10921188179", fall = "10921188812", climb = "10921189445", swim = "10921190078", swimidle = "10921190711" },
        { name = "Chrono Warp",     idle1 = "10921195720", idle2 = "10921195720", walk = "10921196353", run = "10921196986", jump = "10921197619", fall = "10921198252", climb = "10921198885", swim = "10921199518", swimidle = "10921200151" },
        { name = "(UGC) 1x1x1x1", idle1 = "76780522821306", idle2 = "76780522821306" },
        { name = "(UGC) Coolkid", idle1 = "95203125292023", idle2 = "95203125292023" },
        { name = "(UGC) Dog", idle1 = "131357828460801", idle2 = "109774075934042", walk = "108457757168019", run = "130072963359721", jump = "89904018461899", fall = "124705831982259", climb = "139728378883263", swim = "104113363749101", swimidle = "79090109939093", cat = "Dog/Animal" },
        { name = "(UGC) John Doe", idle1 = "72526127498800", idle2 = "72526127498800" },
        { name = "(UGC) Magician", idle1 = "139433213852503", idle2 = "139433213852503" },
        { name = "(UGC) Noli", idle1 = "139360856809483", idle2 = "139360856809483" },
        { name = "(UGC) Oh Really?", idle1 = "98004748982532", idle2 = "98004748982532" },
        { name = "(UGC) Pride", run = "116462200642360" },
        { name = "(UGC) Retro", idle1 = "80479383912838", idle2 = "80479383912838", walk = "107806791584829", run = "107806791584829", jump = "139390570947836", climb = "121075390792786" },
        { name = "(UGC) Retro Zombie", idle1 = "90806086002292", idle2 = "90806086002292", walk = "140703855480494", run = "140703855480494" },
        { name = "(UGC) Slasher", idle1 = "140051337061095", idle2 = "140051337061095" },
        { name = "(UGC) Smooth", walk = "76630051272791" },
        { name = "(UGC) Soccer", run = "116881956670910" },
        { name = "(UGC) Survivor Injured", idle1 = "73905365652295", idle2 = "73905365652295" },
        { name = "(UGC) TailWag", idle1 = "129026910898635", idle2 = "129026910898635" },
        { name = "(UGC) Zombie", idle1 = "77672872857991", idle2 = "77672872857991", walk = "113603435314095" },
        { name = "2016 Animation (mm2)", idle1 = "387947158", idle2 = "387947464", walk = "387947975", run = "387947975" },
        { name = "Adidas Aura", idle1 = "110211186840347", idle2 = "114191137265065", walk = "83842218823011", run = "118320322718866", jump = "109996626521204" },
        { name = "Adidas Community", idle1 = "122257458498464", idle2 = "102357151005774", walk = "122150855457006", run = "82598234841035", jump = "75290611992385", fall = "98600215928904", climb = "88763136693023", swim = "133308483266208", swimidle = "109346520324160" },
        { name = "Animal", idle1 = "99689776099970", idle2 = "128838183008466", walk = "112238064449133", run = "97412731442167", jump = "123565665274439", fall = "124705831982259", climb = "75085836535654" },
        { name = "AuraFarming", idle1 = "138665010911335", idle2 = "138665010911335" },
        { name = "Badware", idle1 = "140131631438778", idle2 = "140131631438778" },
        { name = "Borock", idle1 = "3293641938", idle2 = "3293642554" },
        { name = "Catwalk Glam", idle1 = "133806214992291", idle2 = "94970088341563", walk = "109168724482748", run = "81024476153754", jump = "116936326516985", fall = "92294537340807", climb = "119377220967554", swim = "134591743181628", swimidle = "98854111361360" },
        { name = "Cute", idle1 = "138347770262046", idle2 = "131834925395849", walk = "92479250182998", run = "74073276213991", jump = "109539221751455", fall = "88414036567341", climb = "116770282807943", swim = "83599232778219", swimidle = "118808186253224" },
        { name = "Default Retarget", idle1 = "95884606664820", idle2 = "95884606664820", walk = "115825677624788", run = "102294264237491", jump = "117150377950987", fall = "110205622518029" },
        { name = "Dio", idle1 = "87529553826170", idle2 = "103052426377140", walk = "87681993145208", run = "93007870967521", jump = "90900930937811", fall = "118320609002707", climb = "84287044114027", swim = "135306187693221", swimidle = "128326462730908" },
        { name = "Dizzy", idle1 = "132806359718468", idle2 = "103572794348956", walk = "110106034100313", run = "138305342272849", jump = "108564434408211", fall = "138967706335414", climb = "93550710314258", swim = "120870384477970", swimidle = "106771870638345" },
        { name = "Drooling Zombie", idle1 = "3489171152", idle2 = "3489171152", walk = "3489174223", run = "3489173414" },
        { name = "Dumb", idle1 = "139189947264706", idle2 = "112453383756112", walk = "122474284507454", run = "137340970562844", jump = "110623583422695", fall = "124316642863030", climb = "126611450428432", swim = "136468061224706", swimidle = "76971159373706" },
        { name = "Floating aura", idle1 = "133226513780673", idle2 = "86910986368891", walk = "84782014405060", run = "85232146719894", jump = "140300561900880", fall = "129591520941189", climb = "94364927317793" },
        { name = "Furry", idle1 = "111821292044705", idle2 = "90705157329932", walk = "104011441852459", run = "87770060317862", jump = "102635582722041", fall = "137079985547592", climb = "76660530164497" },
        { name = "Geto", walk = "85811471336028" },
        { name = "Gojo", idle1 = "91833267843461", idle2 = "126614275663887", walk = "110581890588888", run = "125582828675515", jump = "126302440229906", fall = "90046220955251", climb = "107688486516091" },
        { name = "Heavy Run (Udzal/Borock)", run = "3236836670" },
        { name = "Intimidating nonchalant", idle1 = "107993486985036", idle2 = "123280570171478", walk = "114949725526779", run = "114949725526779", jump = "71753879936654", fall = "83909243974536", climb = "82707738967601", swim = "80425473017511", swimidle = "80425473017511" },
        { name = "Jotaro", idle1 = "124197517940986", idle2 = "127080375158105", walk = "85644126666293", run = "122827866414627", jump = "84780054160860", fall = "88549427484310", climb = "82631171857203", swim = "115565445454360", swimidle = "106894713022785" },
        { name = "K' Aura", idle1 = "116424266450220", idle2 = "116424266450220" },
        { name = "Kawai", idle1 = "137434897497548", idle2 = "74642942460483", walk = "127225112023620", run = "77691616369709", jump = "134473289142802", fall = "96117211674694", climb = "87078664208712", swim = "132215269798358", swimidle = "95378774382957" },
        { name = "MrToilet", idle1 = "4417977954", idle2 = "4417978624", run = "4417979645" },
        { name = "NFL", idle1 = "92080889861410", idle2 = "74451233229259", walk = "110358958299415", run = "117333533048078", jump = "119846112151352", fall = "129773241321032", climb = "134630013742019", swim = "132697394189921", swimidle = "79090109939093" },
        { name = "No Boundaries (Walmart)", idle1 = "18747067405", idle2 = "18747063918", walk = "18747074203", run = "18747070484", jump = "18747069148", fall = "18747062535", climb = "18747060903", swim = "18747073181", swimidle = "18747071682" },
        { name = "R15 Reanimated", idle1 = "4211217646", idle2 = "4211218409", walk = "4211223236", run = "4211220381", jump = "4211219390", fall = "4211216152" },
        { name = "R6", idle1 = "12521158637", idle2 = "12521162526", walk = "12518152696", run = "12518152696", jump = "12520880485", fall = "12520972571", climb = "12520982150", swim = "12518152696", swimidle = "12518152696" },
        { name = "Realistic", idle1 = "17172918855", idle2 = "17173014241" },
        { name = "Realistic man", idle1 = "128667162266929", idle2 = "124366149420254", walk = "71715888050370", run = "125200286119976", jump = "77118344739408", fall = "129665683058922", climb = "112352635949570", swim = "102157093300185", swimidle = "112656229060978" },
        { name = "Reanimated R15", climb = "4211214992" },
        { name = "Sleepy zombie", idle1 = "86480251359194", idle2 = "86480251359194", walk = "129767194333946", run = "72050477908546", jump = "80176655854953", fall = "100853596755700", climb = "96190263234418", swim = "81301932844591", swimidle = "80033525345010" },
        { name = "Soldier", idle1 = "3972151362", idle2 = "3972151362" },
        { name = "Sports (Adidas)", idle1 = "18537376492", idle2 = "18537371272", walk = "18537392113", run = "18537384940", jump = "18537380791", fall = "18537367238", climb = "18537363391", swim = "18537389531", swimidle = "18537387180" },
        { name = "Stylized Female", idle1 = "4708191566", idle2 = "4708192150", walk = "4708193840", run = "4708192705", jump = "4708188025", fall = "4708186162", climb = "4708184253", swimidle = "4708190607" },
        { name = "Survivor", idle1 = "86480251359194", idle2 = "86480251359194", walk = "129767194333946", run = "72050477908546", jump = "80176655854953", fall = "100853596755700", climb = "96190263234418", swim = "81301932844591", swimidle = "80033525345010" },
        { name = "Sway", idle1 = "560832030", idle2 = "560833564" },
        { name = "Sword", idle1 = "137746879738843", idle2 = "129528999809209", walk = "85262188852122", run = "131966574701281", jump = "79564871837257", fall = "76518470305885", climb = "124760765734594", swim = "73255953138897", swimidle = "131801749132901" },
        { name = "Theif", idle1 = "70765889938975", idle2 = "87903617826484", walk = "116391452602396", run = "100222972388612", jump = "117109494570159", fall = "84593260785426", climb = "92740123805321" },
        { name = "UGC", jump = "91788124131212" },
        { name = "UGC Oneleft", idle1 = "121217497452435", idle2 = "121217497452435" },
        { name = "Udzal", idle1 = "3303162274", idle2 = "3303162549", walk = "3303162967" },
        { name = "Unboxed By Amazon", idle1 = "98281136301627", idle2 = "138183121662404", walk = "90478085024465", run = "134824450619865", jump = "121454505477205", fall = "94788218468396", climb = "121145883950231", swim = "105962919001086", swimidle = "129126268464847" },
        { name = "Very Long", idle1 = "18307781743", idle2 = "18307781743" },
        { name = "Waiting idle", idle1 = "130915603316866", idle2 = "130915603316866" },
        { name = "Wicked (Popular)", idle1 = "118832222982049", idle2 = "76049494037641", walk = "92072849924640", run = "72301599441680", jump = "104325245285198", fall = "121152442762481", climb = "131326830509784", swim = "99384245425157", swimidle = "113199415118199" },
        { name = "Wicked Dancing Through Life", idle1 = "92849173543269", idle2 = "132238900951109", walk = "73718308412641", run = "135515454877967", jump = "78508480717326", fall = "78147885297412", climb = "129447497744818", swim = "110657013921774", swimidle = "129183123083281" },
        { name = "[UGC] Flipping", run = "124427738251511" },
        { name = "[UGC] Girly", run = "128578785610052" },
        { name = "[UGC] ball", run = "132499588684957" },
        { name = "[UGC] chibi", run = "85887415033585" },
        { name = "[UGC] happy", jump = "72388373557525" },
        { name = "[UGC] reset" },
        { name = "[UGC] skydiving", fall = "102674302534126" },
        { name = "[VOTE] Animal", jump = "131203832825082", fall = "77069224396280", climb = "124810859712282" },
        { name = "[VOTE] Aura", run = "120142877225965", jump = "93382302369459", swim = "80645586378736" },
        { name = "[VOTE] Boat", swim = "85689117221382" },
        { name = "[VOTE] Float", idle1 = "110375749767299", idle2 = "110375749767299", run = "71267457613791", jump = "75611679208549" },
        { name = "[VOTE] Mech Float", idle1 = "74447366032908", idle2 = "74447366032908" },
        { name = "[VOTE] Rope", climb = "134977367563514" },
        { name = "[VOTE] TPose", fall = "139027266704971" },
        { name = "[VOTE] sticky", climb = "77520617871799" },
        { name = "[VOTE] warming up", idle1 = "83573330053643", idle2 = "83573330053643" },
        { name = "aura nonchalance", idle1 = "85573078572941", idle2 = "85573078572941" },
        { name = "cesus", idle1 = "115879733952840", idle2 = "115879733952840" },
        { name = "fake wicked", run = "138992096476836" },
        { name = "moonwalker", idle1 = "130821503426609", idle2 = "107982740338300", walk = "87459032537337", run = "106250550654373", jump = "98654991147591", fall = "136353144297748", climb = "135135787387462" },
        { name = "non chalant", idle1 = "98485460652889", idle2 = "133778657817563", walk = "78999489338983", run = "121063851088879", jump = "131467045077224", fall = "135694727101792", climb = "103588829648163" },
        { name = "poise confidence", idle1 = "90591590857374", idle2 = "90591590857374" },
        { name = "protagonist idle", idle1 = "92686470851073", idle2 = "92686470851073" },
        { name = "scrapped popstar", idle1 = "114369846793878", idle2 = "114369846793878" },
        { name = "superhero aura", idle1 = "116944673851292", idle2 = "105356446763414", walk = "97462772841800", run = "72394449489636", jump = "110741235266373", fall = "88037637684328" },
        { name = "warrior idle", idle1 = "72492959889389", idle2 = "72492959889389" },

        { name = "🐕 Dog All-Fours Quadruped (Universal R6/R15)", procMode = "dog", cat = "Dog/Animal", idle1 = "131357828460801", idle2 = "129026910898635", walk = "108457757168019", run = "107228888474052", jump = "89904018461899", fall = "124705831982259", climb = "139728378883263", swim = "104113363749101", swimidle = "79090109939093" },
        { name = "🐕 Dog Quadruped Pack (Bad's House)", cat = "Dog/Animal", idle1 = "131357828460801", idle2 = "129026910898635", walk = "108457757168019", run = "107228888474052", jump = "89904018461899", fall = "124705831982259", climb = "139728378883263", swim = "132697394189921", swimidle = "79090109939093" },
        { name = "🐕 Dog Pack (Akusesa All-Fours)", cat = "Dog/Animal", idle1 = "84324707404321", idle2 = "84324707404321", walk = "70673418486280", run = "75222080312923", jump = "89904018461899", fall = "77069224396280", climb = "139728378883263", swim = "104113363749101", swimidle = "98854111361360" },
        { name = "🐕 Dog Pack (Ozen's Quadruped)", cat = "Dog/Animal", idle1 = "109774075934042", idle2 = "129026910898635", walk = "89736672096019", run = "80597098340809", jump = "89904018461899", fall = "124705831982259", climb = "124810859712282", swim = "104113363749101", swimidle = "79090109939093" },
        { name = "🐕 Cute Dog Pack (Panda UGC)", cat = "Dog/Animal", idle1 = "84324707404321", idle2 = "129026910898635", walk = "126860441025423", run = "82631878766059", jump = "131203832825082", fall = "77069224396280", climb = "139728378883263", swim = "104113363749101", swimidle = "95378774382957" },
        { name = "🐕 Dog Bounding Pack (Terola)", cat = "Dog/Animal", idle1 = "131357828460801", idle2 = "109774075934042", walk = "75913783399774", run = "133204721484473", jump = "89904018461899", fall = "124705831982259", climb = "139728378883263", swim = "104113363749101", swimidle = "79090109939093" },
        { name = "🐕 Dog WhoseTrade Pack", cat = "Dog/Animal", idle1 = "109774075934042", idle2 = "84324707404321", walk = "70673418486280", run = "133204721484473", jump = "89904018461899", fall = "77069224396280", climb = "139728378883263", swim = "104113363749101", swimidle = "79090109939093" },
        { name = "🐾 Quadruped Animal Pack (Dr4rkofur)", cat = "Dog/Animal", idle1 = "99689776099970", idle2 = "128838183008466", walk = "127409538625371", run = "80821364777380", jump = "123565665274439", fall = "124705831982259", climb = "75085836535654", swim = "104113363749101", swimidle = "79090109939093" },
        { name = "🐈 Cat / Feline Prowl (Universal R6/R15)", procMode = "cat", cat = "Dog/Animal", idle1 = "94217798575599", idle2 = "129026910898635", walk = "89959236640842", run = "100321704971003", jump = "131203832825082", fall = "77069224396280", climb = "124810859712282", swim = "104113363749101", swimidle = "95378774382957" },
        { name = "🐈 Cat Pack (One-Eyed Motion)", cat = "Dog/Animal", idle1 = "94217798575599", idle2 = "129026910898635", walk = "89959236640842", run = "100321704971003", jump = "131203832825082", fall = "77069224396280", climb = "124810859712282", swim = "104113363749101", swimidle = "95378774382957" },
        { name = "🐈 Cat Pack V1 (Cool Anims)", cat = "Dog/Animal", idle1 = "94217798575599", idle2 = "111821292044705", walk = "89959236640842", run = "128300828787316", jump = "102635582722041", fall = "137079985547592", climb = "76660530164497", swim = "104113363749101", swimidle = "95378774382957" },
        { name = "🐺 Wolf Quadruped Pack (Universal R6/R15)", procMode = "wolf", cat = "Dog/Animal", idle1 = "1083195517", idle2 = "1083214717", walk = "131989912322730", run = "107422259488646", jump = "1083218792", fall = "1083189019", climb = "91877735442759", swim = "104113363749101", swimidle = "1083225406" },
        { name = "🐺 Wolf Pack (Ashford Studio)", cat = "Dog/Animal", idle1 = "1083195517", idle2 = "1083214717", walk = "131989912322730", run = "107422259488646", jump = "1083218792", fall = "1083189019", climb = "91877735442759", swim = "104113363749101", swimidle = "1083225406" },
        { name = "🐺 Wolf Pack V2 (Charmis)", cat = "Dog/Animal", idle1 = "1083195517", idle2 = "129026910898635", walk = "70867099352574", run = "118292624889777", jump = "1083218792", fall = "1083189019", climb = "91877735442759", swim = "104113363749101", swimidle = "1083225406" },
        { name = "🕷️ Spider / Exorcist Crawl (Universal R6/R15)", procMode = "spider", cat = "Dog/Animal", idle1 = "131357828460801", idle2 = "90806086002292", walk = "78487132141565", run = "127698798443837", jump = "89904018461899", fall = "77069224396280", climb = "139728378883263" },
        { name = "🕷️ Spider Animation Pack (Juno)", cat = "Dog/Animal", idle1 = "1132473842", idle2 = "1132477671", walk = "78487132141565", run = "127698798443837", jump = "1132489853", fall = "1132469004", climb = "1132461372" },
        { name = "👹 Creepy Crawl Monster (MixGino)", cat = "Dog/Animal", idle1 = "131357828460801", idle2 = "90806086002292", walk = "78487132141565", run = "136334810359565", jump = "89904018461899", fall = "77069224396280", climb = "139728378883263" },
        { name = "👹 Creepy Meme Crawl (Anims!)", cat = "Dog/Animal", idle1 = "90806086002292", idle2 = "77672872857991", walk = "136334810359565", run = "78487132141565", jump = "89904018461899", fall = "77069224396280", climb = "139728378883263" },

        { name = "🕺 Moonwalk Glide Pack (Universal R6/R15)", procMode = "moonwalk", cat = "Moonwalk", idle1 = "94544877510084", idle2 = "107982740338300", walk = "128504141010614", run = "102444605735103", jump = "114735354415677", fall = "101138950218555", climb = "81486268245289", swim = "90439469471312", swimidle = "106894713022785" },
        { name = "🕺 Moonwalk Reverse Backslide (Universal R6/R15)", procMode = "moonwalk_reverse", cat = "Moonwalk", idle1 = "94544877510084", idle2 = "130821503426609", walk = "99725042814253", run = "101531926378460", jump = "104533631513747", fall = "101138950218555", climb = "79306475091221", swim = "90439469471312", swimidle = "106894713022785" },
        { name = "🕺 Michael Jackson Moonwalk (Motion Haven)", cat = "Moonwalk", idle1 = "94544877510084", idle2 = "107982740338300", walk = "128504141010614", run = "102444605735103", jump = "114735354415677", fall = "101138950218555", climb = "81486268245289", swim = "90439469471312", swimidle = "106894713022785" },
        { name = "🕺 Moonwalker Pro (C4rpye UGC)", cat = "Moonwalk", idle1 = "92710716765283", idle2 = "130821503426609", walk = "114763801999339", run = "101531926378460", jump = "104533631513747", fall = "136353144297748", climb = "79306475091221", swim = "90439469471312", swimidle = "106894713022785" },
        { name = "🕺 Moonwalk Classic (OFF SCRIPT)", cat = "Moonwalk", idle1 = "76121318049646", idle2 = "83302689045020", walk = "99725042814253", run = "84691221550535", jump = "98654991147591", fall = "79588780766775", climb = "90626990290723", swim = "90439469471312", swimidle = "106894713022785" },
        { name = "🕺 Moonwalk Smooth Glide (Mia's Home)", cat = "Moonwalk", idle1 = "96784267158530", idle2 = "83302689045020", walk = "75496628647622", run = "84691221550535", jump = "114735354415677", fall = "101138950218555", climb = "85132806930294", swim = "90439469471312", swimidle = "106894713022785" },
        { name = "🕺 Moonwalk Billie Jean (Yummy Studio)", cat = "Moonwalk", idle1 = "83302689045020", idle2 = "96784267158530", walk = "91487533984459", run = "106250550654373", jump = "98654991147591", fall = "136353144297748", climb = "135135787387462", swim = "90439469471312", swimidle = "106894713022785" },
        { name = "🕺 Moonwalker 55Epaa Bundle", cat = "Moonwalk", idle1 = "96784267158530", idle2 = "130821503426609", walk = "87459032537337", run = "84691221550535", jump = "104533631513747", fall = "136353144297748", climb = "90626990290723", swim = "90439469471312", swimidle = "106894713022785" },
        { name = "👩‍🚀 Astronaut Moonwalk Hybrid", cat = "Moonwalk", idle1 = "891621366", idle2 = "94544877510084", walk = "99725042814253", run = "106250550654373", jump = "891627522", fall = "79588780766775", climb = "90626990290723", swim = "891639666", swimidle = "891663592" },

        { name = "Mocap (Official Studio Bundle)", isOfficial = true, idle1 = "913367814", idle2 = "913373430", walk = "913402848", run = "913376220", jump = "913370268", fall = "913365531", climb = "913362637", swim = "913384386", swimidle = "913389285" },
        { name = "Blocky Mech (Rthro Bundle)", isOfficial = true, idle1 = "4417977954", idle2 = "4417978624", walk = "2510202577", run = "4417979645", jump = "2510197830", fall = "2510195892", climb = "2510192778", swim = "2510199791", swimidle = "2510201162" },
        { name = "Oinan Thickhoof (Knight Brute)", isOfficial = true, idle1 = "657595757", idle2 = "657568135", walk = "2510202577", run = "3236836670", jump = "2510197830", fall = "2510195892", climb = "2510192778", swim = "2510199791", swimidle = "2510201162" },
        { name = "Ud'zal Complete Rthro Pack", isOfficial = true, idle1 = "3303162274", idle2 = "3303162549", walk = "3303162967", run = "3236836670", jump = "2510197830", fall = "2510195892", climb = "2510192778", swim = "2510199791", swimidle = "2510201162" },
        { name = "Borock Complete Rthro Pack", isOfficial = true, idle1 = "3293641938", idle2 = "3293642554", walk = "2510202577", run = "3236836670", jump = "2510197830", fall = "2510195892", climb = "2510192778", swim = "2510199791", swimidle = "2510201162" },
        { name = "Mr. Toilet Complete Pack", isOfficial = true, idle1 = "4417977954", idle2 = "4417978624", walk = "2510202577", run = "4417979645", jump = "2510197830", fall = "2510195892", climb = "2510192778", swim = "2510199791", swimidle = "2510201162" },
        { name = "Ghost 2 (Swim-In-Air Float)", idle1 = "1151221899", idle2 = "1151221899", walk = "1151221899", run = "1151221899", jump = "1151221899", fall = "1151221899", climb = "616003713", swim = "16738339158", swimidle = "1151221899" },
        { name = "⚡ Sonic Speedster (Universal R6/R15)", procMode = "sonic", idle1 = "130478945531503", idle2 = "97228380923037", walk = "99171546947893", run = "123582333974777", jump = "125931084402382", fall = "78063381806134", climb = "80447333562084" },
        { name = "⚡ Sonic Animation Pack (Summerden)", idle1 = "130478945531503", idle2 = "97228380923037", walk = "99171546947893", run = "123582333974777", jump = "125931084402382", fall = "78063381806134", climb = "80447333562084" },
        { name = "⚡ Sonic Adventure Pack (AvatarVerse)", idle1 = "130478945531503", idle2 = "97228380923037", walk = "99171546947893", run = "130968228095323", jump = "125931084402382", fall = "78063381806134", climb = "108899295465725" },
        { name = "⚡ Sonic Motion Haven Pack", idle1 = "130478945531503", idle2 = "97228380923037", walk = "99171546947893", run = "110060862044037", jump = "125931084402382", fall = "78063381806134", climb = "80447333562084" },
        { name = "⚡ Sonic Speedster R6 Pack (raddoob)", idle1 = "113830148777717", idle2 = "12521158637", walk = "99171546947893", run = "83851522234030", jump = "125931084402382", fall = "78063381806134", climb = "80447333562084" },
        { name = "☁️ Air Walk Sky-Stroll (Universal R6/R15)", procMode = "airwalk", idle1 = "123259517629491", idle2 = "70397772586973", walk = "104955383019144", run = "104294379333676", jump = "126574577065596", fall = "129591520941189", climb = "94364927317793" },
        { name = "☁️ Air Walk Pack (Later Animation)", idle1 = "123259517629491", idle2 = "123259517629491", walk = "104955383019144", run = "104294379333676", jump = "126574577065596", fall = "129591520941189", climb = "94364927317793" },
        { name = "☁️ Air Walk Pack V2 (Vinix GFX)", idle1 = "70397772586973", idle2 = "123259517629491", walk = "104955383019144", run = "120886805086285", jump = "126574577065596", fall = "129591520941189", climb = "94364927317793" },
        { name = "🌀 Naruto Shinobi Pack (Memetoon)", idle1 = "97228380923037", idle2 = "656118341", walk = "656121766", run = "656118852", jump = "656117878", fall = "656115606", climb = "656114359", swim = "656119721", swimidle = "656121397" },
        { name = "🤸 Free Runner Parkour (ANIMATIN)", idle1 = "130478945531503", idle2 = "130478945531503", walk = "135053978101043", run = "117731821250222", jump = "97382616171117", fall = "102674302534126", climb = "121075390792786" },
        { name = "🤸 Parkour Pro Freerunner (Kursed)", idle1 = "130478945531503", idle2 = "130478945531503", walk = "135053978101043", run = "117731821250222", jump = "97382616171117", fall = "102674302534126", climb = "134977367563514" },
        { name = "✌ Casual Chill Pack (Juno)", idle1 = "83510983476062", idle2 = "83510983476062", walk = "73549495367573", run = "74134888509401", jump = "88831699335989", fall = "110205622518029", climb = "82707738967601" },
        { name = "👑 Main Character Pack (Motion Haven)", idle1 = "92686470851073", idle2 = "90591590857374", walk = "96518992532733", run = "114949725526779", jump = "100518661329672", fall = "83909243974536", climb = "82707738967601" },
        { name = "👑 Main Character V2 (EMORYX)", idle1 = "92686470851073", idle2 = "107993486985036", walk = "126430735666126", run = "114949725526779", jump = "100518661329672", fall = "83909243974536", climb = "82707738967601" },
        { name = "✨ Effortless Unlimited Aura Pack", idle1 = "138665010911335", idle2 = "85573078572941", walk = "115793563707855", run = "120142877225965", jump = "93382302369459", fall = "83909243974536", climb = "82707738967601", swim = "80645586378736" },
        { name = "🐰 Jumping Bouncy Pack", idle1 = "86510248747781", idle2 = "86510248747781", walk = "98971759567775", run = "135153143780195", jump = "72388373557525", fall = "88414036567341", climb = "108241236505831" },
        { name = "🎀 Cute Bouncy Pack (Animations Bundles)", idle1 = "138347770262046", idle2 = "131834925395849", walk = "76969972032565", run = "135153143780195", jump = "72388373557525", fall = "88414036567341", climb = "108241236505831" },
        { name = "🎀 Cute Bouncy V2 (Olyx / Coldest)", idle1 = "138347770262046", idle2 = "74642942460483", walk = "124582210438888", run = "75116059705876", jump = "109539221751455", fall = "88414036567341", climb = "108241236505831" },
        { name = "🎀 Cute Bouncy V3 (Eat Eggs)", idle1 = "137434897497548", idle2 = "74642942460483", walk = "76154781771725", run = "77691616369709", jump = "134473289142802", fall = "96117211674694", climb = "87078664208712" },
        { name = "👠 Catwalk Runway (Arc Animations)", idle1 = "101669074550523", idle2 = "94970088341563", walk = "109168724482748", run = "81024476153754", jump = "74292242880451", fall = "92294537340807", climb = "119377220967554", swim = "134591743181628", swimidle = "98854111361360" },
        { name = "👠 Catwalk Model (RobotGentleman)", idle1 = "85156663384198", idle2 = "101669074550523", walk = "109168724482748", run = "81024476153754", jump = "74292242880451", fall = "92294537340807", climb = "119377220967554" },
        { name = "💚 Wicked Popular Official Walk", idle1 = "118832222982049", idle2 = "76049494037641", walk = "133304526526319", run = "72301599441680", jump = "104325245285198", fall = "121152442762481", climb = "131326830509784", swim = "99384245425157", swimidle = "113199415118199" },
        { name = "💚 Wicked Dancing Through Life V2", idle1 = "92849173543269", idle2 = "132238900951109", walk = "73718308412641", run = "79789194522561", jump = "78508480717326", fall = "78147885297412", climb = "129447497744818", swim = "110657013921774", swimidle = "129183123083281" },
        { name = "👟 Adidas Community V2 (Official)", idle1 = "122257458498464", idle2 = "102357151005774", walk = "106810508343012", run = "82598234841035", jump = "75290611992385", fall = "98600215928904", climb = "88763136693023", swim = "133308483266208", swimidle = "109346520324160" },
        { name = "✨ Glow Motion Pack (elfup)", idle1 = "133806214992291", idle2 = "94970088341563", walk = "124733969277188", run = "81024476153754", jump = "116936326516985", fall = "92294537340807", climb = "119377220967554" },
        { name = "🎭 Standard Dynamic Pack (Kanji)", idle1 = "133773964630669", idle2 = "95884606664820", walk = "115825677624788", run = "102294264237491", jump = "117150377950987", fall = "110205622518029" },
        { name = "🧚 Cute Fairy Float (Motion Haven)", idle1 = "115038305653152", idle2 = "110375749767299", walk = "84782014405060", run = "71267457613791", jump = "75611679208549", fall = "129591520941189", climb = "94364927317793" },
        { name = "🥋 Kung Fu Crane Stance (Kursed)", idle1 = "100338363816765", idle2 = "72492959889389", walk = "85262188852122", run = "131966574701281", jump = "79564871837257", fall = "76518470305885", climb = "124760765734594" },
        { name = "🤡 Mime Act Invisible Box (Kursed)", idle1 = "132806359718468", idle2 = "103572794348956", walk = "110106034100313", run = "84243340114477", jump = "108564434408211", fall = "138967706335414", climb = "93550710314258" },
        { name = "🗣️ Head Walker Pet Leash (Kursed)", idle1 = "110420382510957", idle2 = "110420382510957", walk = "106305882349055", run = "84243340114477", jump = "108564434408211", fall = "138967706335414", climb = "93550710314258" },
        { name = "🏀 Head Dribble Basketball (Kursed)", idle1 = "95788767217676", idle2 = "95788767217676", walk = "106305882349055", run = "116881956670910", jump = "119846112151352", fall = "129773241321032", climb = "134630013742019" },
        { name = "🎪 Head Juggler Circus (Kursed)", idle1 = "95788767217676", idle2 = "110420382510957", walk = "106305882349055", run = "132499588684957", jump = "108564434408211", fall = "138967706335414", climb = "93550710314258" },
        { name = "🔄 Backwards Body Reversed (Kursed)", idle1 = "91960706982560", idle2 = "91960706982560", walk = "99725042814253", run = "106250550654373", jump = "98654991147591", fall = "136353144297748", climb = "90626990290723" },
        { name = "😴 R6 Sleepover Cozy (Kursed)", idle1 = "113830148777717", idle2 = "12521162526", walk = "12518152696", run = "12518152696", jump = "12520880485", fall = "12520972571", climb = "12520982150" },
        { name = "🦵 Half Leg Hop Pack (Motion Haven)", idle1 = "133610637065984", idle2 = "73905365652295", walk = "79481899491864", run = "72050477908546", jump = "133610637065984", fall = "100853596755700", climb = "96190263234418" },
        { name = "🎲 Random Glitch Stride (Juno)", idle1 = "139189947264706", idle2 = "112453383756112", walk = "74302053463942", run = "137340970562844", jump = "110623583422695", fall = "124316642863030", climb = "126611450428432" },
        { name = "🧛 Werewolf + Vampire Hybrid (Ghosted)", idle1 = "112348953322810", idle2 = "1083450166", walk = "105610661919719", run = "89818150705369", jump = "114630550221708", fall = "136667063493990", climb = "97729104944738", swim = "1083222527", swimidle = "1083471239" },
        { name = "🧟 Vampire + Zombie Hybrid (Ghosted)", idle1 = "97675461789970", idle2 = "616160636", walk = "78277963591495", run = "93046425468576", jump = "114630550221708", fall = "82016749565236", climb = "97729104944738", swim = "616165109", swimidle = "616166655" },
        { name = "🧛 Vampire Mirrored (Matvey)", idle1 = "1083445855", idle2 = "1083450166", walk = "1083473930", run = "93046425468576", jump = "1083455352", fall = "1083443587", climb = "1083439238", swim = "1083468726", swimidle = "1083471239" },
        { name = "🤖 M3GAN Robot Doll Pack", idle1 = "125803725853577", idle2 = "616089559", walk = "125803725853577", run = "99649534578309", jump = "616090535", fall = "616087089", climb = "616086039", swim = "616092998", swimidle = "616094091" },
        { name = "🌟 The Weeknd Starboy Pack", idle1 = "133110725387025", idle2 = "1069987858", walk = "71105746210464", run = "1070001516", jump = "1069984524", fall = "1069973677", climb = "1069946257" },
        { name = "💖 KATSEYE Touch Idol Pack", idle1 = "135876612109535", idle2 = "1212900985", walk = "109168724482748", run = "1212980348", jump = "1212954642", fall = "1212900995", climb = "1213044953" },
        { name = "🔥 Chappell Roan HOT TO GO Pack", idle1 = "85267023718407", idle2 = "1212900985", walk = "92072849924640", run = "72301599441680", jump = "104325245285198", fall = "121152442762481", climb = "131326830509784" },
        { name = "🍎 Charli xcx Brat Apple Pack", idle1 = "18946844622", idle2 = "133806214992291", walk = "109168724482748", run = "81024476153754", jump = "116936326516985", fall = "92294537340807", climb = "119377220967554" },
        { name = "🦑 Squid Game Thanos Pack", idle1 = "97611664803614", idle2 = "112011282168475", walk = "97611664803614", run = "138305342272849", jump = "97611664803614", fall = "138967706335414", climb = "93550710314258" },
    }

tabBuilders.character = function()
    local mp = pages.character
    mp.CanvasSize = UDim2.fromOffset(0, 0)
    mp.ScrollingEnabled = false -- sub-hosts handle scroll (anti)

    -- subtabs
    local subBar = Instance.new("Frame")
    subBar.Size = UDim2.new(1, 0, 0, 32)
    subBar.BackgroundColor3 = C.glassTile
    subBar.BackgroundTransparency = 0.15
    subBar.BorderSizePixel = 0
    subBar.Parent = mp
    corner(subBar, 12)
    stroke(subBar, C.stroke, 1, 0.5)
    local subGlow = Instance.new("UIGradient")
    subGlow.Rotation = 90
    subGlow.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(180,180,200)),
    }
    subGlow.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 0.85),
        NumberSequenceKeypoint.new(1, 0.95),
    }
    subGlow.Parent = subBar

    local moveSecBtn = BTN(subBar, "Move")
    moveSecBtn.Size = UDim2.new(1/3, -5, 1, -6)
    moveSecBtn.Position = UDim2.new(0, 3, 0, 3)
    moveSecBtn.TextSize = 11
    hov(moveSecBtn)

    local antiSecBtn = BTN(subBar, "Anti")
    antiSecBtn.Size = UDim2.new(1/3, -5, 1, -6)
    antiSecBtn.Position = UDim2.new(1/3, 2, 0, 3)
    antiSecBtn.TextSize = 11
    hov(antiSecBtn)

    local packsSecBtn = BTN(subBar, "Anim Packs")
    packsSecBtn.Size = UDim2.new(1/3, -5, 1, -6)
    packsSecBtn.Position = UDim2.new(2/3, 1, 0, 3)
    packsSecBtn.TextSize = 10
    hov(packsSecBtn)

    local moveHost = Instance.new("Frame")
    moveHost.Size = UDim2.new(1, 0, 1, -44)
    moveHost.Position = UDim2.fromOffset(0, 40)
    moveHost.BackgroundTransparency = 1
    moveHost.Parent = mp

    -- Anti gets its own scroll so long toggle list never clips
    local antiHost = Instance.new("ScrollingFrame")
    antiHost.Name = "AntiScroll"
    antiHost.Size = UDim2.new(1, 0, 1, -44)
    antiHost.Position = UDim2.fromOffset(0, 40)
    antiHost.BackgroundTransparency = 1
    antiHost.BorderSizePixel = 0
    antiHost.ScrollBarThickness = 3
    antiHost.ScrollBarImageColor3 = C.accent
    antiHost.CanvasSize = UDim2.fromOffset(0, 520)
    antiHost.AutomaticCanvasSize = Enum.AutomaticSize.Y
    antiHost.ClipsDescendants = true
    antiHost.Visible = false
    antiHost.Parent = mp
    local antiPad = Instance.new("UIPadding")
    antiPad.PaddingBottom = UDim.new(0, 24)
    antiPad.Parent = antiHost

    local packsHost = Instance.new("ScrollingFrame")
    packsHost.Name = "AnimPacksScroll"
    packsHost.Size = UDim2.new(1, 0, 1, -44)
    packsHost.Position = UDim2.fromOffset(0, 40)
    packsHost.BackgroundTransparency = 1
    packsHost.BorderSizePixel = 0
    packsHost.ScrollBarThickness = 3
    packsHost.ScrollBarImageColor3 = C.accent
    packsHost.CanvasSize = UDim2.fromOffset(0, 0)
    packsHost.AutomaticCanvasSize = Enum.AutomaticSize.Y
    packsHost.ClipsDescendants = true
    packsHost.Visible = false
    packsHost.Parent = mp
    local packsPad = Instance.new("UIPadding")
    packsPad.PaddingBottom = UDim.new(0, 24)
    packsPad.Parent = packsHost

    local function showCharSec(which)
        moveHost.Visible = (which == "move")
        antiHost.Visible = (which == "anti")
        packsHost.Visible = (which == "packs")
        setToggle(moveSecBtn, which == "move")
        setToggle(antiSecBtn, which == "anti")
        setToggle(packsSecBtn, which == "packs")
        for _,b in ipairs({moveSecBtn, antiSecBtn, packsSecBtn}) do
            pcall(function()
                local f=C.font or Enum.Font.GothamMedium
                b.Font=f
                if C.fontFace then b.FontFace=C.fontFace end
            end)
        end
        play(SND.tab)
    end
    onClick(moveSecBtn, function() showCharSec("move") end)
    onClick(antiSecBtn, function() showCharSec("anti") end)
    onClick(packsSecBtn, function() showCharSec("packs") end)
    showCharSec("move")

    do
        local savedDefaultPack = nil
        local activePackName = "Default"

        local function ensureAnimator(hum)
            if not hum then return nil end
            local an = hum:FindFirstChildOfClass("Animator")
            if not an then
                an = Instance.new("Animator")
                an.Parent = hum
            end
            return an
        end

        local function softStopTracks(c)
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            local animator = ensureAnimator(hum)
            if not animator then return end
            local ok, tracks = pcall(function() return animator:GetPlayingAnimationTracks() end)
            if ok and tracks then
                for _, tr in ipairs(tracks) do
                    pcall(function()
                        -- fade out, don't hard-kill
                        tr:Stop(0.12)
                    end)
                end
            end
        end

        local function setAnimChildId(animate, folderName, animName, id)
            if not id or id == "" then return false end
            local digits = tostring(id):gsub("%D", "")
            if digits == "" then return false end
            local folder = animate:FindFirstChild(folderName)
            if not folder then
                folder = Instance.new("StringValue")
                folder.Name = folderName
                folder.Parent = animate
            end
            local a = animName and folder:FindFirstChild(animName)
            if not a then
                -- try first Animation child
                for _, ch in ipairs(folder:GetChildren()) do
                    if ch:IsA("Animation") then a = ch; break end
                end
            end
            if not a then
                a = Instance.new("Animation")
                a.Name = animName or "Animation"
                a.Parent = folder
            end
            if a:IsA("Animation") then
                a.AnimationId = "rbxassetid://" .. digits
                return true
            end
            return false
        end

        local function saveDefaultPack(char)
            if savedDefaultPack then return end
            local animate = char and char:FindFirstChild("Animate")
            if not animate then return end
            local snap = {}
            for _, folder in ipairs(animate:GetChildren()) do
                local map = {}
                for _, a in ipairs(folder:GetChildren()) do
                    if a:IsA("Animation") and a.AnimationId and a.AnimationId ~= "" then
                        map[a.Name] = a.AnimationId
                    end
                end
                if next(map) then snap[folder.Name] = map end
            end
            if next(snap) then savedDefaultPack = snap end
        end

        local function restoreDefault()
            local ch = LP.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local animate = ch and ch:FindFirstChild("Animate")
            if not animate then
                activePackName = "Default"
                return false
            end
            animate.Disabled = true
            softStopTracks(ch)
            if savedDefaultPack then
                for folderName, animMap in pairs(savedDefaultPack) do
                    local folder = animate:FindFirstChild(folderName)
                    if folder then
                        for animName, animId in pairs(animMap) do
                            local a = folder:FindFirstChild(animName)
                            if a and a:IsA("Animation") then
                                a.AnimationId = animId
                            end
                        end
                    end
                end
            end
            animate.Disabled = false
            if hum then
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landed) end)
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
            end
            activePackName = "Default"
            return true
        end

        local function kickIdle(hum, animate, packEntry)
            -- force a valid idle so character never freezes
            local id = packEntry and (packEntry.idle1 or packEntry.idle2 or packEntry.walk or packEntry.run)
            if not id or not hum then return end
            local digits = tostring(id):gsub("%D", "")
            if digits == "" then return end
            local animator = ensureAnimator(hum)
            if not animator then return end
            local anim = Instance.new("Animation")
            anim.AnimationId = "rbxassetid://" .. digits
            local ok, track = pcall(function() return animator:LoadAnimation(anim) end)
            if ok and track then
                pcall(function()
                    track.Priority = Enum.AnimationPriority.Idle
                    track.Looped = true
                    track:Play(0.15, 1, 1)
                end)
                task.delay(0.6, function()
                    pcall(function() if track.IsPlaying then track:Stop(0.2) end end)
                    pcall(function() anim:Destroy() end)
                end)
            end
        end

        local function applyPack(packEntry)
            local ch = LP.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local animate = ch and ch:FindFirstChild("Animate")
            if not ch or not hum then
                return false, "character not ready"
            end
            if not animate then
                return false, "Animate missing"
            end

            -- need at least one real anim id or we refuse (prevents dead packs)
            local anyId = packEntry.idle1 or packEntry.idle2 or packEntry.walk or packEntry.run
                or packEntry.jump or packEntry.fall or packEntry.climb
            if not anyId or tostring(anyId):gsub("%D","") == "" then
                return false, "empty pack"
            end

            saveDefaultPack(ch)
            ensureAnimator(hum)

            -- soft apply: disable briefly, rewrite ids, re-enable, kick idle
            local wasDisabled = animate.Disabled
            animate.Disabled = true
            softStopTracks(ch)

            -- reset to saved defaults first so partial packs don't leave broken mix
            if savedDefaultPack then
                for folderName, animMap in pairs(savedDefaultPack) do
                    local folder = animate:FindFirstChild(folderName)
                    if folder then
                        for animName, animId in pairs(animMap) do
                            local a = folder:FindFirstChild(animName)
                            if a and a:IsA("Animation") then a.AnimationId = animId end
                        end
                    end
                end
            end

            local applied = 0
            if setAnimChildId(animate, "idle", "Animation1", packEntry.idle1) then applied += 1 end
            if setAnimChildId(animate, "idle", "Animation2", packEntry.idle2 or packEntry.idle1) then applied += 1 end
            if setAnimChildId(animate, "walk", "WalkAnim", packEntry.walk) then applied += 1 end
            if setAnimChildId(animate, "run", "RunAnim", packEntry.run) then applied += 1 end
            if setAnimChildId(animate, "jump", "JumpAnim", packEntry.jump) then applied += 1 end
            if setAnimChildId(animate, "fall", "FallAnim", packEntry.fall) then applied += 1 end
            if setAnimChildId(animate, "climb", "ClimbAnim", packEntry.climb) then applied += 1 end
            if setAnimChildId(animate, "swim", "Swim", packEntry.swim) then applied += 1 end
            if setAnimChildId(animate, "swimidle", "SwimIdle", packEntry.swimidle) then applied += 1 end

            animate.Disabled = false

            if applied == 0 then
                -- total failure — restore defaults so we never leave a dead character
                restoreDefault()
                return false, "no ids applied"
            end

            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landed) end)
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
            task.defer(function() kickIdle(hum, animate, packEntry) end)

            -- if Animate got stuck disabled, force it
            task.delay(0.2, function()
                if animate and animate.Parent and animate.Disabled then
                    animate.Disabled = false
                end
            end)

            activePackName = packEntry.name
            return true
        end

        local head = L(packsHost, "Anim Packs", 13, C.text)
        head.Size = UDim2.new(1, 0, 0, 18)
        head.Position = UDim2.fromOffset(0, 0)
        local sub = L(packsHost, "tap a pack to apply", 9, C.text3)
        sub.Size = UDim2.new(1, -90, 0, 14)
        sub.Position = UDim2.fromOffset(0, 18)

        local restoreBtn = BTN(packsHost, "Default")
        restoreBtn.Size = UDim2.fromOffset(72, 24)
        restoreBtn.Position = UDim2.new(1, -76, 0, 8)
        restoreBtn.TextSize = 10
        hov(restoreBtn)
        onClick(restoreBtn, function()
            if restoreDefault() then
                play(SND.success)
                statusPack.Text = "active: Default"
            else
                play(SND.error)
            end
        end)

        local statusPack = L(packsHost, "active: Default", 10, C.good)
        statusPack.Size = UDim2.new(1, 0, 0, 14)
        statusPack.Position = UDim2.fromOffset(0, 36)

        local search = Instance.new("TextBox")
        search.Size = UDim2.new(1, 0, 0, 28)
        search.Position = UDim2.fromOffset(0, 54)
        search.BackgroundColor3 = C.glassInput
        search.BackgroundTransparency = G.inputTransparency
        search.Text = ""
        search.PlaceholderText = "search packs..."
        search.TextColor3 = C.text
        search.PlaceholderColor3 = C.text3
        search.Font = Enum.Font.GothamMedium
        search.TextSize = 12
        search.ClearTextOnFocus = false
        search.Parent = packsHost
        corner(search, 8)
        stroke(search, C.stroke, 1, 0.45)

        local list = Instance.new("Frame")
        list.Size = UDim2.new(1, 0, 0, 0)
        list.Position = UDim2.fromOffset(0, 90)
        list.BackgroundTransparency = 1
        list.AutomaticSize = Enum.AutomaticSize.Y
        list.Parent = packsHost
        local lay = Instance.new("UIListLayout", list)
        lay.Padding = UDim.new(0, 6)
        lay.SortOrder = Enum.SortOrder.LayoutOrder

        local packBtns = {}
        local function rebuildList(filter)
            for _, b in ipairs(packBtns) do pcall(function() b:Destroy() end) end
            for i=#packBtns,1,-1 do packBtns[i]=nil end
            local q = string.lower(tostring(filter or ""))
            local n = 0
            local src = (type(KT4_ANIM_PACKS) == "table" and KT4_ANIM_PACKS) or {}
            for _, pack in ipairs(src) do
                local name = tostring(pack.name or "?")
                if q == "" or string.find(string.lower(name), q, 1, true) then
                    n += 1
                    local row = BTN(list, name)
                    row.Size = UDim2.new(1, 0, 0, 32)
                    row.TextSize = 12
                    row.LayoutOrder = n
                    hov(row)
                    onClick(row, function()
                        local ok = applyPack(pack)
                        if ok then
                            play(SND.success)
                            statusPack.Text = "active: " .. name
                            statusPack.TextColor3 = C.good
                        else
                            play(SND.error)
                            statusPack.Text = "failed"
                            statusPack.TextColor3 = C.danger
                        end
                    end)
                    table.insert(packBtns, row)
                end
            end
            if n == 0 then
                local empty = L(list, "no packs match", 11, C.text3)
                empty.Size = UDim2.new(1, 0, 0, 24)
                empty.TextXAlignment = Enum.TextXAlignment.Center
                table.insert(packBtns, empty)
            end
        end
        rebuildList("")
        search:GetPropertyChangedSignal("Text"):Connect(function()
            rebuildList(search.Text)
        end)
    end

    -- hotkey row for a Move card: set / clear, stored in the global HOTKEYS registry
    local MOVE_BLOCKED = { [Enum.KeyCode.W]=true, [Enum.KeyCode.A]=true, [Enum.KeyCode.S]=true, [Enum.KeyCode.D]=true,
        [Enum.KeyCode.Space]=true, [Enum.KeyCode.LeftShift]=true, [Enum.KeyCode.Tab]=true, [Enum.KeyCode.Escape]=true }
    local function makeHotkeyRow(card, yPos, id, fn)
        local rec = HOTKEYS[id] or {}
        HOTKEYS[id] = rec
        rec.fn = fn
        local hkBtn = BTN(card, "none")
        hkBtn.Size = UDim2.new(0.5, -18, 0, 26); hkBtn.Position = UDim2.new(0, 12, 0, yPos)
        hkBtn.TextSize = 11; hov(hkBtn)
        local hkClr = BTN(card, "Clear")
        hkClr.Size = UDim2.new(0.5, -18, 0, 26); hkClr.Position = UDim2.new(0.5, 6, 0, yPos)
        hkClr.TextSize = 11; hov(hkClr)
        local function refreshHk()
            if rec.waiting then hkBtn.Text = "press a key…"
            else hkBtn.Text = rec.key and rec.key.Name or "none" end
        end
        refreshHk()
        onClick(hkBtn, function()
            if rec.waiting then return end
            rec.waiting = true
            refreshHk()
            play(SND.tab)
            local conn
            conn = UIS.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
                conn:Disconnect()
                rec.waiting = false
                if input.KeyCode == Enum.KeyCode.Escape then
                    rec.key = nil
                    play(SND.off)
                elseif MOVE_BLOCKED[input.KeyCode] then
                    play(SND.error)
                    hkBtn.Text = "blocked key"
                    task.delay(1.2, refreshHk)
                    return
                else
                    rec.key = input.KeyCode
                    play(SND.on)
                end
                refreshHk()
            end)
        end)
        onClick(hkClr, function()
            rec.key = nil
            rec.waiting = false
            refreshHk()
            play(SND.off)
        end)
    end

    local wsLbl=L(moveHost,"Walk Speed Modifier",13,C.text); wsLbl.Size=UDim2.new(1,0,0,18); wsLbl.Position=UDim2.fromOffset(0,0)
    local wC=glassTile(moveHost); wC.Size=UDim2.new(1,0,0,104); wC.Position=UDim2.fromOffset(0,24)
    local wL=L(wC,"current · 16",10,C.text3); wL.Size=UDim2.new(1,-16,0,14); wL.Position=UDim2.fromOffset(12,10)
    local wB=B(wC,"speed"); wB.Size=UDim2.fromOffset(70,30); wB.Position=UDim2.fromOffset(12,32); wB.TextSize=11
    wB.Text = tostring(wsVal)
    wB.ClearTextOnFocus = true
    local wToggle=BTN(wC,"OFF"); wToggle.Size=UDim2.fromOffset(110,30); wToggle.Position=UDim2.fromOffset(90,32); wToggle.TextSize=11; hov(wToggle)
    local function applyWS()
        local c=LP.Character; if not c then return end
        local h=c:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed=wsVal end
    end
    local function commitWS()
        local raw = (wB.Text or ""):gsub("%s",""):gsub("%D","")
        local n = tonumber(raw)
        if n and n>=0 and n<=1000 then
            wsVal = n
            wB.Text = tostring(n)
            if wsOn then applyWS() end
            wL.Text = "current · "..n
            wL.TextColor3 = C.text3
        else
            wB.Text = tostring(wsVal)
        end
    end
    wB.FocusLost:Connect(function() commitWS() end)
    local function toggleWalk()
        if CurrentWeld or WeldIntent.active or FLY.active then
            play(SND.error)
            wL.Text="stop weld / fly first"; wL.TextColor3=C.warn
            task.delay(1.5, function() if wL.Text=="stop weld / fly first" then wL.Text=(wsOn and ("current · "..wsVal) or ("current · "..DEFAULT_WALKSPEED)); wL.TextColor3=C.text3 end end)
            return
        end
        if wsOn then
            play(SND.off); wsOn=false
            local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed=DEFAULT_WALKSPEED; if h.PlatformStand then h.PlatformStand=false end; if h.Sit then h.Sit=false end; pcall(function() h:ChangeState(Enum.HumanoidStateType.Running) end) end
            wL.Text="current · "..DEFAULT_WALKSPEED; wL.TextColor3=C.text3
            setToggle(wToggle,false); wToggle.Text="OFF"
        else
            play(SND.on)
            commitWS()
            wsOn=true
            applyWS()
            wL.Text="current · "..wsVal; wL.TextColor3=C.good
            setToggle(wToggle,true); wToggle.Text="ON"
        end
    end
    onClick(wToggle, toggleWalk)
    makeHotkeyRow(wC, 68, "moveWalk", toggleWalk)
    local wMini=BTN(wC,"Panel"); wMini.Size=UDim2.fromOffset(56,30); wMini.Position=UDim2.new(1,-68,0,32); wMini.TextSize=10; hov(wMini)
    onClick(wMini, function()
        local m = ScreenGui:FindFirstChild("MiniWS")
        if m then m.Visible = true end
        play(SND.tab)
    end)

    local fLbl=L(moveHost,"Superman Fly (Mobile & PC)",13,C.text); fLbl.Size=UDim2.new(1,0,0,18); fLbl.Position=UDim2.fromOffset(0,138)
    local fCard=glassTile(moveHost); fCard.Size=UDim2.new(1,0,0,104); fCard.Position=UDim2.fromOffset(0,162)
    local fL=L(fCard,"hold space · speed box",10,C.text3); fL.Size=UDim2.new(1,-16,0,14); fL.Position=UDim2.fromOffset(12,10)
    local fSpdBox=B(fCard,"spd"); fSpdBox.Size=UDim2.fromOffset(70,30); fSpdBox.Position=UDim2.fromOffset(12,32); fSpdBox.TextSize=11
    fSpdBox.Text = tostring(math.floor(_G.sflySpeed or 120))
    fSpdBox.ClearTextOnFocus = true
    local fToggle=BTN(fCard,"OFF"); fToggle.Size=UDim2.fromOffset(110,30); fToggle.Position=UDim2.fromOffset(90,32); fToggle.TextSize=11; hov(fToggle)
    local function refreshFlyUI()
        if FLY.active then
            setToggle(fToggle,true); fToggle.Text="ON"
            fL.Text="flying · "..tostring(math.floor(FLY.speed or 120)); fL.TextColor3=C.good
        else
            setToggle(fToggle,false); fToggle.Text="OFF"
            fL.Text="hold space · speed box"; fL.TextColor3=C.text3
        end
    end
    local function toggleFlyUI()
        if not FLY.active then
            if CurrentWeld or WeldIntent.active then
                play(SND.error)
                fL.Text="stop weld first"; fL.TextColor3=C.warn
                task.delay(1.5, refreshFlyUI)
                return
            end
            if wsOn then
                play(SND.off); wsOn=false
                local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
                if h then h.WalkSpeed=DEFAULT_WALKSPEED end
                setToggle(wToggle,false); wToggle.Text="OFF"
                wL.Text="current · "..DEFAULT_WALKSPEED
            end
            play(SND.on)
            _G.start4ktFly()
        else
            play(SND.off)
            _G.stop4ktFly()
        end
        refreshFlyUI()
    end
    onClick(fToggle, toggleFlyUI)
    makeHotkeyRow(fCard, 68, "moveFly", toggleFlyUI)
    local fMini=BTN(fCard,"Panel"); fMini.Size=UDim2.fromOffset(56,30); fMini.Position=UDim2.new(1,-68,0,32); fMini.TextSize=10; hov(fMini)
    onClick(fMini, function()
        local m = ScreenGui:FindFirstChild("MiniFly")
        if m then m.Visible = true end
        play(SND.tab)
    end)
    fSpdBox.FocusLost:Connect(function()
        local n = tonumber(fSpdBox.Text)
        if n and n>=20 and n<=500 then
            _G.sflySpeed = n; FLY.speed = n
            if FLY.active then refreshFlyUI() end
        else
            fSpdBox.Text = tostring(math.floor(_G.sflySpeed or 120))
        end
    end)
    registerUIPoller(function()
        if FLY.active ~= (fToggle.Text=="ON") then refreshFlyUI() end
    end)

    local antiHead = L(antiHost, "Protection & Anti Toggles", 13, C.text)
    antiHead.Size = UDim2.new(1, 0, 0, 18)
    antiHead.Position = UDim2.fromOffset(0, 0)
    local antiSub = L(antiHost, "each switch independent · on / off anytime", 9, C.text3)
    antiSub.Size = UDim2.new(1, 0, 0, 14)
    antiSub.Position = UDim2.fromOffset(0, 18)

    local function mkAntiRow(parent, y, title, desc)
        local card = glassTile(parent)
        card.Size = UDim2.new(1, 0, 0, 54)
        card.Position = UDim2.fromOffset(0, y)
        local t = L(card, title, 12, C.text)
        t.Size = UDim2.new(1, -100, 0, 16)
        t.Position = UDim2.fromOffset(12, 10)
        local d = L(card, desc, 9, C.text3)
        d.Size = UDim2.new(1, -100, 0, 14)
        d.Position = UDim2.fromOffset(12, 28)
        local btn = BTN(card, "OFF")
        btn.Size = UDim2.fromOffset(72, 28)
        btn.Position = UDim2.new(1, -84, 0.5, -14)
        hov(btn)
        return card, btn, d
    end

    local function bindToggle(btn, isOnFn, startFn, stopFn)
        local function refresh()
            local on = false
            pcall(function() on = isOnFn() == true end)
            -- strict visual: force colors immediately (no laggy half-state)
            if on then
                btn.BackgroundColor3 = C.accent
                btn.BackgroundTransparency = 0.06
                btn.TextColor3 = Color3.fromRGB(8, 8, 12)
                btn.Text = "ON"
            else
                btn.BackgroundColor3 = C.glassInput
                btn.BackgroundTransparency = G.inputTransparency
                btn.TextColor3 = C.text2
                btn.Text = "OFF"
            end
            setToggle(btn, on)
        end
        onClick(btn, function()
            local wasOn = false
            pcall(function() wasOn = isOnFn() == true end)
            if wasOn then
                play(SND.off)
                pcall(stopFn)
                -- strict: if still reporting on, force stop again
                local still = false
                pcall(function() still = isOnFn() == true end)
                if still then pcall(stopFn) end
            else
                play(SND.on)
                pcall(startFn)
            end
            task.defer(refresh)
            refresh()
        end)
        refresh()
        registerUIPoller(refresh)
    end

    local A = _G.__4ktAnti
    local y = 40
    local _, voidBtn = mkAntiRow(antiHost, y, "Anti Void", "deep FPDH · void recovery while free-roam")
    bindToggle(voidBtn,
        function() return A and A.voidOn and A.voidOn() end,
        function() if A then A.voidStart() end end,
        function() if A then A.voidStop() end end)

    y = y + 62
    local _, killBtn = mkAntiRow(antiHost, y, "Anti Kill", "no-touch parts · resists kill bricks")
    bindToggle(killBtn,
        function() return A and A.killOn and A.killOn() end,
        function() if A then A.killStart() end end,
        function() if A then A.killStop() end end)

    y = y + 62
    local _, afkBtn = mkAntiRow(antiHost, y, "Anti AFK", "blocks idle kick")
    bindToggle(afkBtn,
        function() return A and A.afkOn and A.afkOn() end,
        function() if A then A.afkStart() end end,
        function() if A then A.afkStop() end end)

    y = y + 62
    local _, sitBtn = mkAntiRow(antiHost, y, "Anti Sit", "breaks seats · blocks seated state")
    bindToggle(sitBtn,
        function() return A and A.sitOn and A.sitOn() end,
        function() if A then A.sitStart() end end,
        function() if A then A.sitStop() end end)

    y = y + 62
    -- Anti VC — Load only (no on/off)
    local avcCard = glassTile(antiHost)
    avcCard.Size = UDim2.new(1, 0, 0, 54)
    avcCard.Position = UDim2.fromOffset(0, y)
    local avcL = L(avcCard, "Anti VC", 12, C.text)
    avcL.Size = UDim2.new(1, -100, 0, 16)
    avcL.Position = UDim2.fromOffset(12, 10)
    local avcD = L(avcCard, "Mic Up · load once to enable", 9, C.text3)
    avcD.Size = UDim2.new(1, -100, 0, 14)
    avcD.Position = UDim2.fromOffset(12, 28)
    local avcBtn = BTN(avcCard, "Load")
    avcBtn.Size = UDim2.fromOffset(72, 28)
    avcBtn.Position = UDim2.new(1, -84, 0.5, -14)
    hov(avcBtn)
    onClick(avcBtn, function()
        if avcBtn.Text == "Done" then return end
        avcBtn.Text = "..."
        avcBtn.Active = false
        play(SND.on)
        local srcCode = _G.__4ktAntiVCSource
        if type(srcCode) ~= "string" then
            avcBtn.Text = "Load"
            avcBtn.Active = true
            avcD.Text = "source missing"
            avcD.TextColor3 = C.danger
            return
        end
        local ok, err = pcall(loadstring, srcCode)
        if ok and type(err) == "function" then
            local ok2, err2 = pcall(err)
            if ok2 then
                avcBtn.Text = "Done"
                setToggle(avcBtn, true)
                avcD.Text = "loaded · use mic button"
                avcD.TextColor3 = C.good
                pcall(function()
                    game:GetService("StarterGui"):SetCore("SendNotification",{Title="Anti-VC",Text="Loaded!",Duration=3})
                end)
            else
                warn("[Anti-VC]", err2)
                avcBtn.Text = "Load"
                avcBtn.Active = true
                avcD.Text = tostring(err2)
                avcD.TextColor3 = C.danger
            end
        else
            avcBtn.Text = "Load"
            avcBtn.Active = true
            avcD.Text = "load failed"
            avcD.TextColor3 = C.danger
        end
    end)

    antiHost.CanvasSize = UDim2.fromOffset(0, y + 140)
    mp.CanvasSize = UDim2.fromOffset(0, 360)
end

-- CHAT TAB

tabBuilders.chat = function()
    local cp=pages.chat; cp.CanvasSize=UDim2.fromOffset(0,420)
    local csST=L(cp,"idle",10,C.text3); csST.Size=UDim2.new(1,0,0,14); csST.Position=UDim2.fromOffset(0,0)
    local cTB=Instance.new("Frame"); cTB.Size=UDim2.new(1,0,0,30); cTB.Position=UDim2.fromOffset(0,20); cTB.BackgroundTransparency=1; cTB.Parent=cp
    local cTL=Instance.new("UIListLayout"); cTL.FillDirection=Enum.FillDirection.Horizontal; cTL.Padding=UDim.new(0,4); cTL.Parent=cTB
    local cT={}
    local cN={"clan","message","roast"}
    local cL={clan="Clan",message="Message",roast="Roast"}
    local modeW=math.floor((innerW-8)/3)
    local cTLB=L(cp,"name (clan / roast)",9,C.text3); cTLB.Size=UDim2.new(1,0,0,12); cTLB.Position=UDim2.fromOffset(0,58)
    local cTBX=B(cp,"type any name"); cTBX.Size=UDim2.new(1,0,0,30); cTBX.Position=UDim2.fromOffset(0,74)
    -- chat target box is local to chat page only
    local cMLB=L(cp,"message",9,C.text3); cMLB.Size=UDim2.new(1,0,0,12); cMLB.Position=UDim2.fromOffset(0,58); cMLB.Visible=false
    local cMBX=B(cp,"message"); cMBX.Size=UDim2.new(1,0,0,30); cMBX.Position=UDim2.fromOffset(0,74); cMBX.Visible=false
    for i,n in ipairs(cN) do
        local b=BTN(cTB,cL[n]); b.Size=UDim2.fromOffset(modeW,30); b.LayoutOrder=i; b.TextSize=11
        cT[n]=b; hov(b)
        if n==csMode then setToggle(b,true) end
        local function switch()
            play(SND.tab); csMode=n
            for k,v in pairs(cT) do setToggle(v,k==n) end
            cTLB.Visible=(n~="message"); cTBX.Visible=(n~="message")
            cMLB.Visible=(n=="message"); cMBX.Visible=(n=="message")
        end
        b.MouseButton1Click:Connect(switch)
    end
    local cDO, cEDO = false, false
    local cDD, cEDD
    local cSBLbl=L(cp,"character set",9,C.text3); cSBLbl.Size=UDim2.new(1,0,0,12); cSBLbl.Position=UDim2.fromOffset(0,114)
    local cSB=BTN(cp,"@"); cSB.Size=UDim2.new(1,0,0,30); cSB.Position=UDim2.fromOffset(0,130)
    cSB.TextSize=11; cSB.TextXAlignment=Enum.TextXAlignment.Left; pad(cSB,10,0,10,0); hov(cSB)
    _G.__4ktChatSetBtn=cSB
    local ddH=math.min(26*#CS_K+8, 220)
    cDD=glassTile(cp,0.10); cDD.Size=UDim2.new(1,0,0,ddH); cDD.Position=UDim2.fromOffset(0,162); cDD.Visible=false; cDD.ZIndex=40
    for i,k in ipairs(CS_K) do
        local ob=BTN(cDD,CS_L[k]); ob.Size=UDim2.new(1,-8,0,22); ob.Position=UDim2.fromOffset(4,(i-1)*26+4)
        ob.TextSize=11; ob.TextXAlignment=Enum.TextXAlignment.Left; pad(ob,10,0,10,0); ob.ZIndex=41; hov(ob)
        onClick(ob,function()
            csSym=k; csIdx=1; cSB.Text=CS_L[k]
            cDD.Visible=false; cDO=false
            if cEDD then cEDD.Visible=false end; cEDO=false
        end)
    end
    onClick(cSB,function()
        play(cDO and SND.close or SND.open)
        cDO=not cDO; cDD.Visible=cDO
        if cDO and cEDD then cEDO=false; cEDD.Visible=false end
    end)

    local cEBLbl=L(cp,"emoji set",9,C.text3); cEBLbl.Size=UDim2.new(1,0,0,12); cEBLbl.Position=UDim2.fromOffset(0,168)
    local cEB=BTN(cp,"Random"); cEB.Size=UDim2.new(1,0,0,30); cEB.Position=UDim2.fromOffset(0,184)
    cEB.TextSize=11; cEB.TextXAlignment=Enum.TextXAlignment.Left; pad(cEB,10,0,10,0); hov(cEB)
    cEB.Text = CS_EMOJI_L[csEmoji] or "Random"
    local eDdH=math.min(26*#CS_EMOJI_K+8, 200)
    cEDD=glassTile(cp,0.10); cEDD.Size=UDim2.new(1,0,0,eDdH); cEDD.Position=UDim2.fromOffset(0,216); cEDD.Visible=false; cEDD.ZIndex=40
    for i,k in ipairs(CS_EMOJI_K) do
        local ob=BTN(cEDD,CS_EMOJI_L[k]); ob.Size=UDim2.new(1,-8,0,22); ob.Position=UDim2.fromOffset(4,(i-1)*26+4)
        ob.TextSize=11; ob.TextXAlignment=Enum.TextXAlignment.Left; pad(ob,10,0,10,0); ob.ZIndex=41; hov(ob)
        onClick(ob,function()
            csEmoji=k; cEB.Text=CS_EMOJI_L[k]
            cEDD.Visible=false; cEDO=false
            if cDD then cDD.Visible=false end; cDO=false
        end)
    end
    onClick(cEB,function()
        play(cEDO and SND.close or SND.open)
        cEDO=not cEDO; cEDD.Visible=cEDO
        if cEDO and cDD then cDO=false; cDD.Visible=false end
    end)

    -- keep Start/Stop tight under emoji row; dropdown overlays above
    local cBtnY=222
    cEDD.Position=UDim2.fromOffset(0,216)
    cEDD.ZIndex=50
    local cSt=BTN(cp,"Start"); cSt.Size=UDim2.fromOffset(110,32); cSt.Position=UDim2.fromOffset(0,cBtnY)
    cSt.BackgroundColor3=C.accent; cSt.BackgroundTransparency=0.30; cSt.TextColor3=C.text; hov(cSt)
    local cSp=BTN(cp,"Stop"); cSp.Size=UDim2.fromOffset(110,32); cSp.Position=UDim2.fromOffset(118,cBtnY); hov(cSp)
    local cRowY=cBtnY+42
    local cS1=L(cp,"—",10,C.text3); cS1.Size=UDim2.new(.33,0,0,12); cS1.Position=UDim2.fromOffset(0,cRowY); cS1.TextXAlignment=Enum.TextXAlignment.Center
    local cS2=L(cp,"0",10,C.text3); cS2.Size=UDim2.new(.33,0,0,12); cS2.Position=UDim2.new(.33,0,0,cRowY); cS2.TextXAlignment=Enum.TextXAlignment.Center
    local cS3=L(cp,"AT",10,C.text3); cS3.Size=UDim2.new(.33,0,0,12); cS3.Position=UDim2.new(.66,0,0,cRowY); cS3.TextXAlignment=Enum.TextXAlignment.Center
    cp.CanvasSize=UDim2.fromOffset(0, math.max(420, cRowY+30))
    local function csLoop(gen)
        local cachedDisplay=resolveTargetDisplay()
        while csOn and csGen==gen do
            cachedDisplay=resolveTargetDisplay() or cachedDisplay
            local m=bld()
            if m~="" then
                if snd2(m) then
                    csCnt=csCnt+1; cS2.Text=tostring(csCnt); cS1.Text=csMtd; cS3.Text=csSym
                    csST.Text="running · "..csMtd; csST.TextColor3=C.good
                else csST.Text="failed to send"; csST.TextColor3=C.danger end
            end
            task.wait(CS_D)
        end
    end
    local function csStartFn()
        if csOn then return end
        csTgt=(cTBX.Text or ""):gsub("^%s*@+%s*",""); csMsg=cMBX.Text
        if csMode=="roast" then
            -- prefer what user typed in the name box
            csTgt=(cTBX.Text or ""):gsub("^%s*@+%s*","")
            if csTgt=="" or csTgt==nil then
                local resolved=resolveTargetDisplay()
                if resolved then csTgt=resolved end
            end
            if csTgt=="" or csTgt==nil then play(SND.error); csST.Text="enter a target"; csST.TextColor3=C.danger; return end
            cTBX.Text=csTgt
        end
        if csMode=="message" and csMsg=="" then play(SND.error); csST.Text="enter a message"; csST.TextColor3=C.danger; return end
        if csMode~="message" and (csTgt=="" or csTgt==nil) then play(SND.error); csST.Text="enter a target"; csST.TextColor3=C.danger; return end
        play(SND.on); csOn=true; csGen=csGen+1; csST.Text="running · "..csMode; csST.TextColor3=C.good
        cS3.Text=csSym
        local g=csGen; task.spawn(function() csLoop(g) end)
    end
    local function csStopFn() csOn=false; csGen=csGen+1; csST.Text="stopped"; csST.TextColor3=C.text3 end
    onClick(cSt,csStartFn)
    onClick(cSp,function() play(SND.off); csStopFn() end)
end

do
_G.__4ktVexroSrc = "<!-- vexro emote v6: full source in PART 4 (vexro_emote_v6.lua), payload lines 12662-19406 -->"
end

-- OTHERS TAB
tabBuilders.others = function()
    local ap=pages.others; ap.CanvasSize=UDim2.fromOffset(0,1100)

    -- sub-sections like Target (UI / System)
    local oSubBar = Instance.new("Frame")
    oSubBar.Size = UDim2.new(1, 0, 0, 30)
    oSubBar.Position = UDim2.fromOffset(0, 0)
    oSubBar.BackgroundColor3 = C.glassTile
    oSubBar.BackgroundTransparency = 0.2
    oSubBar.BorderSizePixel = 0
    oSubBar.Parent = ap
    corner(oSubBar, 10)
    stroke(oSubBar, C.stroke, 1, 0.55)

    local uiSecBtn = BTN(oSubBar, "UI")
    uiSecBtn.Size = UDim2.new(0.5, -6, 1, -6)
    uiSecBtn.Position = UDim2.new(0, 3, 0, 3)
    uiSecBtn.TextSize = 11
    hov(uiSecBtn)

    local sysSecBtn = BTN(oSubBar, "System")
    sysSecBtn.Size = UDim2.new(0.5, -6, 1, -6)
    sysSecBtn.Position = UDim2.new(0.5, 3, 0, 3)
    sysSecBtn.TextSize = 11
    hov(sysSecBtn)

    local uiHost = Instance.new("Frame")
    uiHost.Name = "UISection"
    uiHost.Size = UDim2.new(1, 0, 0, 1000)
    uiHost.Position = UDim2.fromOffset(0, 38)
    uiHost.BackgroundTransparency = 1
    uiHost.Parent = ap

    local sysHost = Instance.new("Frame")
    sysHost.Name = "SystemSection"
    sysHost.Size = UDim2.new(1, 0, 0, 1000)
    sysHost.Position = UDim2.fromOffset(0, 38)
    sysHost.BackgroundTransparency = 1
    sysHost.Visible = false
    sysHost.Parent = ap

    local function showOthersSec(which)
        local isUI = which == "ui"
        uiHost.Visible = isUI
        sysHost.Visible = not isUI
        setToggle(uiSecBtn, isUI)
        setToggle(sysSecBtn, not isUI)
        if isUI then
            uiSecBtn.TextColor3 = Color3.fromRGB(8,8,12)
        else
            sysSecBtn.TextColor3 = Color3.fromRGB(8,8,12)
        end
        for _,b in ipairs({uiSecBtn, sysSecBtn}) do
            pcall(function()
                local f=C.font or Enum.Font.GothamMedium
                b.Font=f
                if C.fontFace then b.FontFace=C.fontFace end
            end)
        end
        play(SND.tab)
    end
    onClick(uiSecBtn, function() showOthersSec("ui") end)
    onClick(sysSecBtn, function() showOthersSec("system") end)
    showOthersSec("ui")

    -- UI SECTION: theme gallery with picture cards
    local uiTitle=L(uiHost,"Themes",13,C.text); uiTitle.Size=UDim2.new(1,0,0,18); uiTitle.Position=UDim2.fromOffset(0,0)
    local uiSub=L(uiHost,"tap a card · background + accent update together",9,C.text3)
    uiSub.Size=UDim2.new(1,0,0,12); uiSub.Position=UDim2.fromOffset(0,18)

    local themeBtns = {}
    local gapT, cardW, cardH = 8, 0, 72
    cardW = math.floor((innerW - gapT*3) / 4)
    local y = 38
    for i, name in ipairs(THEME_ORDER) do
        local row = math.floor((i-1)/4)
        local col = (i-1)%4
        local sdef = SHADERS[name]
        local card = Instance.new("TextButton")
        card.Size = UDim2.fromOffset(cardW, cardH)
        card.Position = UDim2.fromOffset(col*(cardW+gapT), y + row*(cardH+gapT))
        card.BackgroundColor3 = sdef.glassTile or C.glassTile
        card.BorderSizePixel = 0
        card.AutoButtonColor = false
        card.Text = ""
        card.Active = true
        card.Parent = uiHost
        corner(card, 10)
        local cst = stroke(card, sdef.stroke or C.stroke, 1, 0.35)

        -- picture area (gradient art)
        local pic = Instance.new("Frame")
        pic.Size = UDim2.new(1, -10, 0, 36)
        pic.Position = UDim2.fromOffset(5, 5)
        pic.BackgroundColor3 = sdef.glassBg or C.glassBg
        pic.BorderSizePixel = 0
        pic.Parent = card
        corner(pic, 7)
        local pg = Instance.new("UIGradient")
        pg.Rotation = 135
        pg.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, sdef.accent or C.accent),
            ColorSequenceKeypoint.new(0.45, sdef.wash or sdef.accentS or C.accentSoft),
            ColorSequenceKeypoint.new(1, sdef.glassBg or C.glassBg),
        }
        pg.Parent = pic
        local sym = Instance.new("TextLabel")
        sym.Size = UDim2.fromScale(1, 1)
        sym.BackgroundTransparency = 1
        sym.Text = sdef.symbol or "◆"
        sym.TextColor3 = Color3.fromRGB(255,255,255)
        sym.TextTransparency = 0.15
        sym.Font = Enum.Font.GothamBold
        sym.TextSize = 16
        sym.Parent = pic

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -8, 0, 16)
        label.Position = UDim2.fromOffset(4, 48)
        label.BackgroundTransparency = 1
        label.Text = name
        label.TextColor3 = sdef.text or C.text
        label.Font = Enum.Font.GothamMedium
        label.TextSize = 10
        label.Parent = card

        -- accent chip
        local chip = Instance.new("Frame")
        chip.Size = UDim2.fromOffset(10, 10)
        chip.Position = UDim2.new(1, -16, 0, 8)
        chip.BackgroundColor3 = sdef.accent
        chip.BorderSizePixel = 0
        chip.Parent = pic
        corner(chip, 4)

        themeBtns[name] = { card=card, stroke=cst, label=label }
        onClick(card, function()
            applyShader(name)
            for n,t in pairs(themeBtns) do
                local on = (n == name)
                if on then
                    t.stroke.Color = C.accent
                    t.stroke.Transparency = 0.05
                    t.stroke.Thickness = 1.6
                else
                    local sd = SHADERS[n]
                    t.stroke.Color = sd and sd.stroke or C.stroke
                    t.stroke.Transparency = 0.35
                    t.stroke.Thickness = 1
                end
            end
            play(SND.success)
        end)
    end
    -- mark current
    do
        local t = themeBtns[currentThemeName]
        if t then t.stroke.Color = C.accent; t.stroke.Transparency = 0.05; t.stroke.Thickness = 1.6 end
    end
    local rows = math.ceil(#THEME_ORDER / 4)

    -- Panel size (moved to UI)
    local pszY = y + rows*(cardH+gapT) + 16
    local pszTitle=L(uiHost,"Panel Size",13,C.text); pszTitle.Size=UDim2.new(1,0,0,18); pszTitle.Position=UDim2.fromOffset(0,pszY)
    local pszSub=L(uiHost,"override auto-fit · 0.40 – 2.00",9,C.text3); pszSub.Size=UDim2.new(1,0,0,12); pszSub.Position=UDim2.fromOffset(0,pszY+18)
    local pszCard=glassTile(uiHost); pszCard.Size=UDim2.new(1,0,0,88); pszCard.Position=UDim2.fromOffset(0,pszY+36)
    local pszVal=L(pszCard,"1.00",11,C.text); pszVal.Size=UDim2.fromOffset(52,16); pszVal.Position=UDim2.new(1,-60,0,8); pszVal.TextXAlignment=Enum.TextXAlignment.Right
    local pszReset=BTN(pszCard,"Reset"); pszReset.Size=UDim2.fromOffset(60,18); pszReset.Position=UDim2.new(1,-130,0,8); pszReset.TextSize=10; hov(pszReset)
    local pszTrack=Instance.new("Frame"); pszTrack.Size=UDim2.new(1,-24,0,10); pszTrack.Position=UDim2.fromOffset(12,40)
    pszTrack.BackgroundColor3=C.glassInput; pszTrack.BackgroundTransparency=0.5; pszTrack.BorderSizePixel=0; pszTrack.Parent=pszCard; corner(pszTrack,5)
    local PSZ_MIN,PSZ_MAX=0.4,2.0
    local pszFill=Instance.new("Frame"); pszFill.Size=UDim2.new((PanelScale.Scale-PSZ_MIN)/(PSZ_MAX-PSZ_MIN),0,1,0)
    pszFill.BackgroundColor3=C.accent; pszFill.BackgroundTransparency=0.15; pszFill.BorderSizePixel=0; pszFill.Parent=pszTrack; corner(pszFill,5)
    local function applyPsz(v)
        v=math.clamp(v,PSZ_MIN,PSZ_MAX)
        pszFill.Size=UDim2.new((v-PSZ_MIN)/(PSZ_MAX-PSZ_MIN),0,1,0)
        pszVal.Text=string.format("%.2f",v)
        panelSizeUser=v; PanelScale.Scale=v
    end
    local function updatePszFromInput(input)
        local abs=pszTrack.AbsolutePosition; local sz=pszTrack.AbsoluteSize
        if sz.X<=0 then return end
        local rel=math.clamp((input.Position.X-abs.X)/sz.X,0,1)
        applyPsz(PSZ_MIN+rel*(PSZ_MAX-PSZ_MIN))
    end
    local pszDragging=false
    pszTrack.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            pszDragging=true; updatePszFromInput(i)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if pszDragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then updatePszFromInput(i) end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then pszDragging=false end
    end)
    onClick(pszReset,function()
        panelSizeUser=nil; PanelScale.Scale=1
        pszFill.Size=UDim2.new((1.0-PSZ_MIN)/(PSZ_MAX-PSZ_MIN),0,1,0)
        pszVal.Text="1.00"; play(SND.success)
        if applyMobileFit then pcall(applyMobileFit) end
    end)
    registerUIPoller(function()
        if panelSizeUser then pszVal.Text=string.format("%.2f",panelSizeUser)
        else pszVal.Text=string.format("%.2f·auto",PanelScale.Scale) end
    end)

    uiHost.Size = UDim2.new(1, 0, 0, pszY + 140)

    -- SYSTEM SECTION — Headtag + One Click Loud + Support
    local yOff = 0

    -- Headtag on/off (top of System)
    local htCard=glassTile(sysHost); htCard.Size=UDim2.new(1,0,0,46); htCard.Position=UDim2.fromOffset(0,yOff)
    local htL=L(htCard,"Headtag",12,C.text); htL.Size=UDim2.new(1,-100,0,16); htL.Position=UDim2.fromOffset(10,7)
    local htD=L(htCard,"role tag above your head · shared with others running the script",9,C.text3)
    htD.Size=UDim2.new(1,-100,0,14); htD.Position=UDim2.fromOffset(10,24); htD.TextTruncate=Enum.TextTruncate.AtEnd
    local htBtn=BTN(htCard,"ON"); htBtn.Size=UDim2.fromOffset(72,26); htBtn.Position=UDim2.new(1,-82,0.5,-13); htBtn.TextSize=11; hov(htBtn)
    local function htPaint()
        local api=_G.__4ktHeadtag
        local on = (api == nil) or (api.get() == true)
        htBtn.Text = on and "ON" or "OFF"
        setToggle(htBtn, on)
    end
    htPaint()
    onClick(htBtn, function()
        local api=_G.__4ktHeadtag
        if not api then return end
        api.set(not api.get())
        htPaint()
    end)
    yOff=yOff+54
    do -- scoped so the loader adds no locals to the System tab
    -- VEXRO EMOTE LOADER (one click)
    local vxCard=glassTile(sysHost)
    vxCard.Size=UDim2.new(1,0,0,62); vxCard.Position=UDim2.fromOffset(0,yOff)
    local vxL=L(vxCard,"Emote panel",11,C.text)
    vxL.Size=UDim2.new(1,-120,0,14); vxL.Position=UDim2.fromOffset(10,8)
    local vxD=L(vxCard,"loads the emote panel · open it with the small J button",9,C.text3)
    vxD.Size=UDim2.new(1,-120,0,24); vxD.Position=UDim2.fromOffset(10,26); vxD.TextWrapped=true
    local vxBtn=BTN(vxCard,"LOAD",true)
    vxBtn.Size=UDim2.fromOffset(96,30); vxBtn.Position=UDim2.new(1,-106,0.5,-15)
    vxBtn.TextSize=12; vxBtn.Font=Enum.Font.GothamBold; hov(vxBtn)
    onClick(vxBtn, function()
        local src = _G.__4ktVexroSrc
        if type(src) ~= "string" then vxD.Text = "emote source missing"; return end
        local compile = loadstring or load
        local fn, err = compile(src)
        if not fn then vxD.Text = "compile failed: " .. tostring(err):sub(1, 60); return end
        task.spawn(fn)
        vxD.Text = "loaded · open it with the small J button"
    end)
    yOff=yOff+70

    end

    local oclTitle=L(sysHost,"One Click Loud",13,C.text)
    oclTitle.Size=UDim2.new(1,0,0,18); oclTitle.Position=UDim2.fromOffset(0,yOff)
    local oclCard=glassTile(sysHost)
    oclCard.Size=UDim2.new(1,0,0,96); oclCard.Position=UDim2.fromOffset(0,yOff+22)
    local oclL=L(oclCard,"One Click Loud",11,C.text)
    oclL.Size=UDim2.new(1,-16,0,14); oclL.Position=UDim2.fromOffset(10,8)
    local oclD=L(oclCard,"Mic Up only · LOUD v3.1 · chorus · dist · eq · filter · reverb",9,C.text3)
    oclD.Size=UDim2.new(1,-16,0,24); oclD.Position=UDim2.fromOffset(10,26)
    oclD.TextWrapped=true
    local oclBtn=BTN(oclCard,"APPLY")
    oclBtn.Size=UDim2.new(1,-90,0,32); oclBtn.Position=UDim2.fromOffset(10,56)
    oclBtn.TextSize=13; oclBtn.Font=Enum.Font.GothamBold
    oclBtn.BackgroundColor3=C.accent; oclBtn.BackgroundTransparency=0.12
    oclBtn.TextColor3=Color3.fromRGB(8,8,12); hov(oclBtn)
    local oclMini=BTN(oclCard,"Panel")
    oclMini.Size=UDim2.fromOffset(64,32); oclMini.Position=UDim2.new(1,-74,0,56)
    oclMini.TextSize=11; hov(oclMini)
    onClick(oclMini, function()
        local m = ScreenGui:FindFirstChild("MiniLoud")
        if m then m.Visible = true end
        play(SND.tab)
    end)
    onClick(oclBtn, function()
        oclBtn.Text = "..."
        play(SND.on)
        task.spawn(function()
            local ok, msg = oclApply()
            if ok then
                oclBtn.Text = "APPLY"
                oclD.Text = "LOUD on · reapply anytime"
                oclD.TextColor3 = C.good
                play(SND.success)
            else
                oclBtn.Text = "APPLY"
                oclD.Text = tostring(msg)
                oclD.TextColor3 = C.danger
                play(SND.error)
            end
        end)
    end)

    yOff = yOff + 140
    local flingTitle=L(sysHost,"Fling GUI",13,C.text); flingTitle.Size=UDim2.new(1,0,0,18); flingTitle.Position=UDim2.fromOffset(0,yOff)
    local flingCard=glassTile(sysHost); flingCard.Size=UDim2.new(1,0,0,90); flingCard.Position=UDim2.fromOffset(0,yOff+22)
    local flingD=L(flingCard,"Fling any player by HRP · selected loop · fling all · whitelist · proximity watcher",9,C.text3)
    flingD.Size=UDim2.new(1,-20,0,26); flingD.Position=UDim2.fromOffset(10,8)
    flingD.TextWrapped=true; flingD.TextYAlignment=Enum.TextYAlignment.Top
    local flingLoad=BTN(flingCard,"LOAD",true)
    flingLoad.Size=UDim2.new(0.5,0,0,28); flingLoad.Position=UDim2.new(0.25,0,0,46)
    flingLoad.TextSize=13; flingLoad.Font=Enum.Font.GothamBold
    flingLoad.TextColor3=Color3.fromRGB(8,8,12); hov(flingLoad)
    onClick(flingLoad, function()
        if type(_G.__4ktFlingLoad)=="function" then _G.__4ktFlingLoad() end
        play(SND.open)
    end)
    ap.CanvasSize=UDim2.fromOffset(0, math.max(uiHost.Size.Y.Offset + 50, yOff+200 + 38))
end

-- FLING MODULE (Others > System > Fling GUI) · your fling script, 4kt colours
-- minimize = small bar · × = full unload · LOAD reloads · targets = HRP
do
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local sethiddenproperty = sethiddenproperty or set_hidden_property or set_hidden_prop

local OriginalFPDH = Workspace.FallenPartsDestroyHeight
if OriginalFPDH ~= OriginalFPDH or OriginalFPDH < -50000 then
	OriginalFPDH = -500
end

local FLING_SECONDS = 3
local SPIN_POWER = 2e9

-- 4kt palette (static, taken at load)
local ACCENT = C.accent
local BG = C.glassBg
local CARD = C.glassTile
local TEXT = C.text
local MUTED = C.text3
local GOOD = C.good
local BAD = C.danger

local State = {
	active = false,
	mode = nil, -- "selected" | "server"
	selected = {},
	order = {},
	trackedNames = {},
	whitelist = {},
	whitelistOrder = {},
	currentTarget = nil,
	conn = nil,
	camConn = nil,
	switchAt = 0,
	orderIdx = 1,
	savedParts = {},
	savedCameraType = nil,
	savedCameraSubject = nil,
	savedFPDH = nil,
	tickN = 0,
	lastTargetChar = nil,
}

local UI = {}
local conns = {}
local loaded = false
local unloadAll -- forward
local function track(c) table.insert(conns, c) return c end

local function notify(title, text)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = tostring(title or "Fling"),
			Text = tostring(text or ""),
			Duration = 3,
		})
	end)
end

local function getHRP(char)
	return char and char:FindFirstChild("HumanoidRootPart")
end

local function findPlayer(query)
	if typeof(query) == "Instance" and query:IsA("Player") then
		return query
	end
	local q = string.lower(tostring(query or "")):gsub("^%s+", ""):gsub("%s+$", "")
	if q == "" then return nil end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP then
			if string.lower(plr.Name) == q or string.lower(plr.DisplayName or "") == q then
				return plr
			end
		end
	end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP then
			local n = string.lower(plr.Name)
			local d = string.lower(plr.DisplayName or "")
			if n:sub(1, #q) == q or d:sub(1, #q) == q then
				return plr
			end
		end
	end
	return nil
end

local function isWhitelisted(plr)
	if not plr then return false end
	return State.whitelist[string.lower(plr.Name)] == true
		or State.whitelist[string.lower(plr.DisplayName or "")] == true
end

local function rebuildOrder()
	local nextOrder = {}
	for _, plr in ipairs(State.order) do
		if State.selected[plr] and plr.Parent == Players and not isWhitelisted(plr) then
			table.insert(nextOrder, plr)
		end
	end
	for plr in pairs(State.selected) do
		if plr.Parent == Players and not isWhitelisted(plr) then
			local found = false
			for _, p in ipairs(nextOrder) do
				if p == plr then found = true break end
			end
			if not found then table.insert(nextOrder, plr) end
		else
			State.selected[plr] = nil
		end
	end
	State.order = nextOrder
	if State.orderIdx > #State.order then State.orderIdx = 1 end
end

local function selectedCount()
	rebuildOrder()
	return #State.order
end

local function setStatus(text, col)
	if UI.statusLbl then
		UI.statusLbl.Text = "Status: " .. tostring(text)
		UI.statusLbl.TextColor3 = col or MUTED
	end
	if UI.miniLbl then
		UI.miniLbl.Text = "FLING · " .. tostring(text)
	end
end

local function updateCountLabel()
	if UI.countLbl then
		local n = selectedCount()
		UI.countLbl.Text = n == 0 and "TRACKED TARGETS" or ("TRACKED TARGETS  ·  " .. n)
	end
end

local function clearTrackedRows()
	if not UI.trackedList then return end
	for _, ch in ipairs(UI.trackedList:GetChildren()) do
		if ch:IsA("Frame") then ch:Destroy() end
	end
end

local function makeTrackedRow(parent, y, nameText, statusText, online, userId)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -4, 0, 34)
	row.Position = UDim2.fromOffset(0, y)
	row.BackgroundColor3 = CARD
	row.BackgroundTransparency = 0.15
	row.BorderSizePixel = 0
	row.ZIndex = 2
	row.Parent = parent
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

	local av = Instance.new("ImageLabel")
	av.Size = UDim2.fromOffset(22, 22)
	av.Position = UDim2.fromOffset(8, 6)
	av.BackgroundColor3 = C.glassInput
	av.BorderSizePixel = 0
	av.Image = ""
	av.ZIndex = 3
	av.Parent = row
	Instance.new("UICorner", av).CornerRadius = UDim.new(1, 0)
	if userId and tonumber(userId) then
		pcall(function()
			av.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(userId) .. "&w=48&h=48"
		end)
	end

	local dot = Instance.new("Frame")
	dot.Size = UDim2.fromOffset(7, 7)
	dot.Position = UDim2.fromOffset(26, 22)
	dot.BackgroundColor3 = online and GOOD or BAD
	dot.BorderSizePixel = 0
	dot.ZIndex = 4
	dot.Parent = row
	Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

	local name = Instance.new("TextLabel")
	name.BackgroundTransparency = 1
	name.Size = UDim2.new(1, -120, 1, 0)
	name.Position = UDim2.fromOffset(36, 0)
	name.Font = Enum.Font.GothamMedium
	name.TextSize = 12
	name.TextColor3 = TEXT
	name.TextXAlignment = Enum.TextXAlignment.Left
	name.Text = nameText
	name.ZIndex = 3
	name.Parent = row

	local st = Instance.new("TextLabel")
	st.BackgroundTransparency = 1
	st.Size = UDim2.fromOffset(52, 32)
	st.Position = UDim2.new(1, -88, 0, 0)
	st.Font = Enum.Font.GothamBold
	st.TextSize = 10
	st.TextColor3 = online and GOOD or BAD
	st.TextXAlignment = Enum.TextXAlignment.Right
	st.Text = statusText
	st.ZIndex = 3
	st.Parent = row

	local xbtn = Instance.new("TextButton")
	xbtn.Size = UDim2.fromOffset(26, 26)
	xbtn.Position = UDim2.new(1, -30, 0.5, -13)
	xbtn.BackgroundTransparency = 1
	xbtn.Text = "×"
	xbtn.Font = Enum.Font.GothamBold
	xbtn.TextSize = 16
	xbtn.TextColor3 = MUTED
	xbtn.AutoButtonColor = false
	xbtn.ZIndex = 3
	xbtn.Parent = row

	return row, xbtn
end

local function refreshTrackedList()
	if not UI.trackedList then return end
	clearTrackedRows()
	rebuildOrder()

	local y = 0
	for _, plr in ipairs(State.order) do
		local row, xbtn = makeTrackedRow(UI.trackedList, y, plr.Name, "ONLINE", true, plr.UserId)
		track(xbtn.MouseButton1Click:Connect(function()
			State.selected[plr] = nil
			State.trackedNames[plr.Name] = nil
			State.trackedNames[string.lower(plr.Name)] = nil
			rebuildOrder()
			refreshTrackedList()
			updateCountLabel()
			setStatus("removed " .. plr.Name, MUTED)
		end))
		y += 38
	end

	for uname, _ in pairs(State.trackedNames) do
		local stillSelected = false
		for _, plr in ipairs(State.order) do
			if string.lower(plr.Name) == string.lower(uname) then
				stillSelected = true
				break
			end
		end
		local inServer = false
		for _, plr in ipairs(Players:GetPlayers()) do
			if string.lower(plr.Name) == string.lower(uname) then
				inServer = true
				break
			end
		end
		if not stillSelected and not inServer then
			local row, xbtn = makeTrackedRow(UI.trackedList, y, uname, "LEFT", false, nil)
			track(xbtn.MouseButton1Click:Connect(function()
				State.trackedNames[uname] = nil
				refreshTrackedList()
				updateCountLabel()
				setStatus("removed " .. uname, MUTED)
			end))
			y += 38
		elseif not stillSelected and inServer then
			State.trackedNames[uname] = nil
		end
	end

	local h = math.max(y + 12, 1)
	UI.trackedList.CanvasSize = UDim2.fromOffset(0, h)
	pcall(function()
		UI.trackedList.CanvasPosition = Vector2.new(0, math.min(UI.trackedList.CanvasPosition.Y, math.max(0, h - 10)))
	end)
	updateCountLabel()
end

local function selectPlayer(plr)
	if not plr or plr == LP or plr.Parent ~= Players then return false end
	if isWhitelisted(plr) then
		notify("Target", plr.Name .. " is whitelisted")
		return false
	end
	if not State.selected[plr] then
		State.selected[plr] = true
		table.insert(State.order, plr)
	end
	State.trackedNames[plr.Name] = nil
	refreshTrackedList()
	updateCountLabel()
	return true
end

local function selectByQuery(query)
	local q = tostring(query or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if q == "" then return false end
	local plr = findPlayer(q)
	if plr then
		if selectPlayer(plr) then
			notify("Target", "selected " .. plr.Name)
			setStatus("selected " .. plr.Name, GOOD)
			return true
		end
		return false
	end
	notify("Target", "user not found")
	setStatus("user not found", BAD)
	return false
end

local function clearSelection()
	State.selected = {}
	State.order = {}
	State.orderIdx = 1
	State.trackedNames = {}
	refreshTrackedList()
	updateCountLabel()
end

local function selectAll()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP and not isWhitelisted(plr) then
			selectPlayer(plr)
		end
	end
end

local function refreshWhitelistList()
	if not UI.wlList then return end
	for _, ch in ipairs(UI.wlList:GetChildren()) do
		if ch:IsA("Frame") then ch:Destroy() end
	end
	local y = 0
	for _, name in ipairs(State.whitelistOrder) do
		if State.whitelist[string.lower(name)] then
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, -4, 0, 30)
			row.Position = UDim2.fromOffset(0, y)
			row.BackgroundColor3 = CARD
			row.BackgroundTransparency = 0.2
			row.BorderSizePixel = 0
			row.ZIndex = 2
			row.Parent = UI.wlList
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

			local av = Instance.new("ImageLabel")
			av.Size = UDim2.fromOffset(20, 20)
			av.Position = UDim2.fromOffset(6, 5)
			av.BackgroundColor3 = C.glassInput
			av.BorderSizePixel = 0
			av.ZIndex = 3
			av.Parent = row
			Instance.new("UICorner", av).CornerRadius = UDim.new(1, 0)
			local plr = findPlayer(name)
			if plr then
				pcall(function()
					av.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(plr.UserId) .. "&w=48&h=48"
				end)
			end

			local lbl = Instance.new("TextLabel")
			lbl.BackgroundTransparency = 1
			lbl.Size = UDim2.new(1, -56, 1, 0)
			lbl.Position = UDim2.fromOffset(30, 0)
			lbl.Font = Enum.Font.GothamMedium
			lbl.TextSize = 11
			lbl.TextColor3 = GOOD
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Text = name
			lbl.ZIndex = 3
			lbl.Parent = row

			local xbtn = Instance.new("TextButton")
			xbtn.Size = UDim2.fromOffset(24, 24)
			xbtn.Position = UDim2.new(1, -26, 0.5, -12)
			xbtn.BackgroundTransparency = 1
			xbtn.Text = "×"
			xbtn.Font = Enum.Font.GothamBold
			xbtn.TextSize = 14
			xbtn.TextColor3 = MUTED
			xbtn.AutoButtonColor = false
			xbtn.ZIndex = 3
			xbtn.Parent = row
			local n = name
			track(xbtn.MouseButton1Click:Connect(function()
				State.whitelist[string.lower(n)] = nil
				local fp = findPlayer(n)
				if fp then
					State.whitelist[string.lower(fp.DisplayName or "")] = nil
				end
				for i = #State.whitelistOrder, 1, -1 do
					if string.lower(State.whitelistOrder[i]) == string.lower(n) then
						table.remove(State.whitelistOrder, i)
					end
				end
				refreshWhitelistList()
			end))
			y += 32
		end
	end
	UI.wlList.CanvasSize = UDim2.fromOffset(0, y + 4)
end

local function addWhitelist(query)
	local q = tostring(query or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if q == "" then return end
	local plr = findPlayer(q)
	if not plr then
		notify("Whitelist", "user not found")
		setStatus("user not found", BAD)
		return
	end
	local storeName = plr.Name
	local key = string.lower(storeName)
	if State.whitelist[key] then
		notify("Whitelist", storeName .. " already listed")
		return
	end
	State.whitelist[key] = true
	State.whitelist[string.lower(plr.DisplayName or "")] = true
	table.insert(State.whitelistOrder, storeName)
	for p in pairs(State.selected) do
		if string.lower(p.Name) == key or string.lower(p.DisplayName or "") == key then
			State.selected[p] = nil
		end
	end
	rebuildOrder()
	refreshTrackedList()
	refreshWhitelistList()
	notify("Whitelist", "added " .. storeName)
	setStatus("whitelisted " .. storeName, GOOD)
end

local function lockCamera()
	local cam = Workspace.CurrentCamera
	if not cam then return end
	State.savedCameraType = cam.CameraType
	State.savedCameraSubject = cam.CameraSubject
	pcall(function()
		cam.CameraType = Enum.CameraType.Custom
	end)
	if State.camConn then
		State.camConn:Disconnect()
		State.camConn = nil
	end
	State.camConn = track(RunService.RenderStepped:Connect(function()
		if not State.active then return end
		local char = LP.Character
		local root = char and getHRP(char)
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		cam = Workspace.CurrentCamera
		if not cam or not root then return end
		if hum then
			pcall(function()
				cam.CameraSubject = hum
				hum.CameraOffset = Vector3.zero
			end)
		end
		local pos = root.Position
		local look = cam.CFrame.LookVector
		local flat = Vector3.new(look.X, 0, look.Z)
		if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) else flat = flat.Unit end
		local dist = (cam.CFrame.Position - pos).Magnitude
		if dist < 2 then dist = 12 end
		if dist > 40 then dist = 18 end
		local camPos = pos - flat * dist + Vector3.new(0, 5, 0)
		cam.CFrame = CFrame.new(camPos, pos + Vector3.new(0, 1.5, 0))
	end))
end

local function unlockCamera()
	if State.camConn then
		State.camConn:Disconnect()
		State.camConn = nil
	end
	local cam = Workspace.CurrentCamera
	if cam then
		pcall(function()
			if State.savedCameraType then cam.CameraType = State.savedCameraType end
			local char = LP.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			cam.CameraSubject = State.savedCameraSubject or hum
		end)
	end
	State.savedCameraType = nil
	State.savedCameraSubject = nil
end

local function prepLocalCharacter(char)
	State.savedParts = {}
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			State.savedParts[part] = { CanCollide = part.CanCollide, Massless = part.Massless }
			part.CanCollide = false
			part.Massless = true
		end
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum then
		pcall(function()
			hum.PlatformStand = true
			hum.Sit = false
			hum.AutoRotate = false
			hum.CameraOffset = Vector3.zero
		end)
	end
end

-- fling recovery: collisions, humanoid and void height back to normal
local function restoreLocalCharacter()
	local char = LP.Character
	for part, props in pairs(State.savedParts) do
		if part and part.Parent then
			pcall(function()
				part.CanCollide = props.CanCollide
				part.Massless = props.Massless
			end)
		end
	end
	State.savedParts = {}
	if char then
		local root = getHRP(char)
		if root then
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
			pcall(function()
				if sethiddenproperty then
					sethiddenproperty(root, "PhysicsRepRootPart", nil)
				end
			end)
		end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			pcall(function()
				hum.AutoRotate = true
				hum.PlatformStand = false
				hum.CameraOffset = Vector3.zero
				hum:ChangeState(Enum.HumanoidStateType.GettingUp)
			end)
		end
	end
	pcall(function()
		local fp = State.savedFPDH or OriginalFPDH
		if _G.__4ktAntiVoid == true then fp = -math.huge end
		Workspace.FallenPartsDestroyHeight = fp
	end)
end

local function bindPhysicsRep(root, targetPart)
	if not sethiddenproperty or not root or not targetPart then return end
	pcall(function()
		sethiddenproperty(root, "PhysicsRepRootPart", targetPart)
	end)
	pcall(function()
		if InstanceHandle and type(InstanceHandle.new) == "function" then
			sethiddenproperty(root, "PhysicsRepRootRef", InstanceHandle.new(targetPart))
		end
	end)
end

local function startNoclip()
	if State.noclipConn then State.noclipConn:Disconnect() end
	State.noclipConn = track(RunService.Stepped:Connect(function()
		if not State.active then return end
		local c = LP.Character
		if not c then return end
		for _, part in ipairs(c:GetDescendants()) do
			if part:IsA("BasePart") and part.CanCollide then
				if not State.savedParts[part] then
					State.savedParts[part] = { CanCollide = true, Massless = part.Massless }
				end
				part.CanCollide = false
			end
		end
	end))
end

local function stopNoclip()
	if State.noclipConn then
		State.noclipConn:Disconnect()
		State.noclipConn = nil
	end
end

local function stopFling()
	State.active = false
	State.mode = nil
	State.currentTarget = nil
	State.switchAt = 0
	State.lastTargetChar = nil
	_G.__4ktFlingActive = false
	if State.conn then
		State.conn:Disconnect()
		State.conn = nil
	end
	stopNoclip()
	unlockCamera()
	restoreLocalCharacter()
	if type(_G.__4ktResetSafety) == "function" then
		pcall(_G.__4ktResetSafety, nil, 3.0)
	end
	setStatus("idle", MUTED)
end

local function getServerTargets()
	local list = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP and not isWhitelisted(plr) and getHRP(plr.Character) then
			table.insert(list, plr)
		end
	end
	return list
end

local function currentTargetFromSelection()
	rebuildOrder()
	if #State.order == 0 then return nil end
	if State.orderIdx < 1 or State.orderIdx > #State.order then State.orderIdx = 1 end
	return State.order[State.orderIdx]
end

local function advanceSelected()
	rebuildOrder()
	if #State.order == 0 then return nil end
	State.orderIdx = (State.orderIdx % #State.order) + 1
	return State.order[State.orderIdx]
end

local function advanceServer()
	local list = getServerTargets()
	if #list == 0 then return nil, list end
	State.orderIdx = (State.orderIdx % #list) + 1
	if State.orderIdx < 1 or State.orderIdx > #list then State.orderIdx = 1 end
	return list[State.orderIdx], list
end

local function ownRootOf(char)
	return getHRP(char) or char.PrimaryPart or char:FindFirstChildWhichIsA("BasePart")
end

local function runFlingLoop()
	local char = LP.Character
	if not char or not ownRootOf(char) then
		notify("Fling", "no character or root part")
		return false
	end

	local fp = Workspace.FallenPartsDestroyHeight
	State.savedFPDH = (fp == fp) and fp or OriginalFPDH
	pcall(function()
		Workspace.FallenPartsDestroyHeight = 0 / 0
	end)
	prepLocalCharacter(char)
	lockCamera()
	startNoclip()

	local tickN = 0
	State.conn = track(RunService.Heartbeat:Connect(function()
		if not State.active then return end

		if tick() >= State.switchAt then
			if State.mode == "server" then
				local nextPlr, list = advanceServer()
				if not nextPlr or #list == 0 then
					State.currentTarget = nil
					State.switchAt = tick() + 0.5
					setStatus("waiting for players…", Color3.fromRGB(255, 180, 100))
				else
					State.currentTarget = nextPlr
					State.switchAt = tick() + FLING_SECONDS
				end
			else
				State.currentTarget = advanceSelected()
				State.switchAt = tick() + FLING_SECONDS
			end
		end

		local plr = State.currentTarget
		if State.mode == "selected" then
			rebuildOrder()
			if #State.order == 0 then
				stopFling()
				setStatus("no targets", BAD)
				return
			end
			if not plr or not State.selected[plr] or plr.Parent ~= Players or isWhitelisted(plr) then
				plr = currentTargetFromSelection()
				State.currentTarget = plr
				State.switchAt = tick() + FLING_SECONDS
			end
		else
			if plr and (plr.Parent ~= Players or isWhitelisted(plr)) then
				local nextPlr = advanceServer()
				plr = nextPlr
				State.currentTarget = plr
				State.switchAt = tick() + FLING_SECONDS
			end
		end

		char = LP.Character
		local root = char and ownRootOf(char)
		if not char or not root or not char.Parent then
			stopFling()
			setStatus("character lost", BAD)
			return
		end
		if root.Anchored then root.Anchored = false end

		if not plr then
			root.AssemblyAngularVelocity = Vector3.new(SPIN_POWER, SPIN_POWER, SPIN_POWER)
			return
		end

		-- proximity watcher: HRP is the only attach point. on respawn / stream-back, re-attach
		-- from a clean phase and hold the master heartbeat guards for a moment.
		local tchar = plr.Character
		local targetPart = getHRP(tchar)
		if tchar ~= State.lastTargetChar then
			State.lastTargetChar = tchar
			tickN = 0
			if type(_G.__4ktResetSafety) == "function" then
				pcall(_G.__4ktResetSafety, nil, 1.5)
			end
		end
		if not targetPart then
			root.AssemblyAngularVelocity = Vector3.new(SPIN_POWER, SPIN_POWER, SPIN_POWER)
			local left = math.max(0, State.switchAt - tick())
			setStatus(string.format("wait · %.1fs", left), Color3.fromRGB(255, 180, 100))
			return
		end

		local gapZ = (root.Size.Z + targetPart.Size.Z) * 0.5 + 0.5
		local gapX = (root.Size.X + targetPart.Size.X) * 0.5 + 0.5
		tickN += 1
		local phase = tickN % 6
		local offset
		if phase < 2 then
			offset = CFrame.new(0, 0, gapZ)
		elseif phase < 4 then
			offset = CFrame.new(0, 0.15, -gapZ) * CFrame.Angles(0, math.pi, 0)
		else
			offset = CFrame.new(gapX, 0.1, 0) * CFrame.Angles(0, math.rad(90), 0)
		end

		root.CFrame = targetPart.CFrame * offset
		bindPhysicsRep(root, targetPart)

		root.AssemblyAngularVelocity = Vector3.new(SPIN_POWER, SPIN_POWER, SPIN_POWER)
		local toTarget = targetPart.Position - root.Position
		if toTarget.Magnitude > 0.05 then
			root.AssemblyLinearVelocity = toTarget.Unit * 120 + Vector3.new(0, 90, 0)
		else
			root.AssemblyLinearVelocity = Vector3.new(
				(math.random() - 0.5) * 200,
				120,
				(math.random() - 0.5) * 200
			)
		end

		local left = math.max(0, State.switchAt - tick())
		local tag = State.mode == "server" and "ALL" or "SEL"
		setStatus(string.format("[%s] %s · %.1fs", tag, plr.Name, left), GOOD)
	end))
	return true
end

local function startFlingSelected()
	rebuildOrder()
	if #State.order == 0 then
		notify("Fling", "select targets first")
		setStatus("no targets", BAD)
		return false
	end
	stopFling()
	State.active = true
	State.mode = "selected"
	_G.__4ktFlingActive = true
	State.orderIdx = 1
	State.currentTarget = State.order[1]
	State.switchAt = tick() + FLING_SECONDS
	if not runFlingLoop() then
		stopFling()
		return false
	end
	notify("Fling", "looping selected · 3s each")
	setStatus("running selected", GOOD)
	return true
end

local function startFlingAll()
	stopFling()
	local list = getServerTargets()
	State.active = true
	State.mode = "server"
	_G.__4ktFlingActive = true
	State.orderIdx = 1
	State.currentTarget = list[1]
	State.switchAt = tick() + FLING_SECONDS
	if not runFlingLoop() then
		stopFling()
		return false
	end
	notify("Fling", "server fling-all · skips whitelist · includes joiners")
	setStatus("running fling-all", GOOD)
	return true
end

local function makeDrag(frame, handle)
	local dragging, dragStart, startPos, moved = false, nil, nil, false
	local function begin(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true; moved = false; dragStart = i.Position; startPos = frame.Position
		end
	end
	track(frame.InputBegan:Connect(begin))
	track(handle.InputBegan:Connect(begin))
	track(UserInputService.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - dragStart
			if math.abs(d.X) + math.abs(d.Y) > 6 then moved = true end
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end))
	track(UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
	return function() local was = moved; moved = false; return was end
end

local function corner(inst, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 8)
	c.Parent = inst
	return c
end

local function showTab(which)
	local isTarget = which == "target"
	UI.pageTarget.Visible = isTarget
	UI.pageFling.Visible = not isTarget
	UI.tabTarget.BackgroundColor3 = isTarget and ACCENT or CARD
	UI.tabTarget.TextColor3 = isTarget and BG or MUTED
	UI.tabFling.BackgroundColor3 = (not isTarget) and ACCENT or CARD
	UI.tabFling.TextColor3 = (not isTarget) and BG or MUTED
end

local function buildGui()
	local pg = LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui", 5)
	if not pg then return end
	pcall(function()
		local old = pg:FindFirstChild("4ktFlingGui")
		if old then old:Destroy() end
	end)

	local gui = Instance.new("ScreenGui")
	gui.Name = "4ktFlingGui"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = pg
	UI.gui = gui

	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Size = UDim2.fromOffset(230, 300)
	panel.Position = UDim2.new(1, -242, 0.5, -150)
	panel.BackgroundColor3 = BG
	panel.BackgroundTransparency = 0.04
	panel.BorderSizePixel = 0
	panel.Active = true
	panel.Parent = gui
	corner(panel, 14)
	UI.panel = panel
	local stroke = Instance.new("UIStroke", panel)
	stroke.Color = ACCENT
	stroke.Thickness = 1.2
	stroke.Transparency = 0.25

	local title = Instance.new("TextLabel")
	title.BackgroundTransparency = 1
	title.Size = UDim2.new(1, -80, 0, 22)
	title.Position = UDim2.fromOffset(12, 8)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 13
	title.TextColor3 = TEXT
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "4kt Fling"
	title.Parent = panel

	local dragArea = Instance.new("Frame")
	dragArea.BackgroundTransparency = 1
	dragArea.Size = UDim2.new(1, -72, 0, 36)
	dragArea.Active = true
	dragArea.Parent = panel

	local function mkTop(text, x)
		local b = Instance.new("TextButton")
		b.Size = UDim2.fromOffset(26, 22)
		b.Position = UDim2.new(1, x, 0, 8)
		b.BackgroundColor3 = CARD
		b.BorderSizePixel = 0
		b.Text = text
		b.Font = Enum.Font.GothamBold
		b.TextSize = 14
		b.TextColor3 = TEXT
		b.AutoButtonColor = false
		b.Parent = panel
		corner(b, 6)
		return b
	end
	local minBtn = mkTop("–", -62)
	local closeBtn = mkTop("×", -32)
	closeBtn.TextColor3 = BAD

	local function mkTab(text, xScale)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0.5, -10, 0, 28)
		b.Position = UDim2.new(xScale, xScale == 0 and 8 or 2, 0, 36)
		b.BackgroundColor3 = CARD
		b.BorderSizePixel = 0
		b.Text = text
		b.Font = Enum.Font.GothamBold
		b.TextSize = 12
		b.TextColor3 = MUTED
		b.AutoButtonColor = false
		b.Parent = panel
		corner(b, 6)
		return b
	end
	UI.tabFling = mkTab("FLING", 0)
	UI.tabTarget = mkTab("TARGETS", 0.5)

	UI.pageTarget = Instance.new("Frame")
	UI.pageTarget.Size = UDim2.new(1, -16, 1, -108)
	UI.pageTarget.Position = UDim2.fromOffset(8, 70)
	UI.pageTarget.BackgroundTransparency = 1
	UI.pageTarget.ClipsDescendants = true
	UI.pageTarget.Parent = panel

	UI.pageFling = Instance.new("ScrollingFrame")
	UI.pageFling.Size = UDim2.new(1, -16, 1, -108)
	UI.pageFling.Position = UDim2.fromOffset(8, 70)
	UI.pageFling.BackgroundTransparency = 1
	UI.pageFling.BorderSizePixel = 0
	UI.pageFling.ScrollBarThickness = 4
	UI.pageFling.ScrollBarImageColor3 = ACCENT
	UI.pageFling.CanvasSize = UDim2.fromOffset(0, 320)
	UI.pageFling.AutomaticCanvasSize = Enum.AutomaticSize.Y
	UI.pageFling.ScrollingDirection = Enum.ScrollingDirection.Y
	UI.pageFling.ClipsDescendants = true
	UI.pageFling.Visible = false
	UI.pageFling.Parent = panel
	local padF = Instance.new("UIPadding")
	padF.PaddingBottom = UDim.new(0, 12)
	padF.Parent = UI.pageFling

	-- TARGETS
	UI.searchBox = Instance.new("TextBox")
	UI.searchBox.Size = UDim2.new(1, 0, 0, 30)
	UI.searchBox.Position = UDim2.fromOffset(0, 0)
	UI.searchBox.BackgroundColor3 = CARD
	UI.searchBox.BorderSizePixel = 0
	UI.searchBox.PlaceholderText = "enter username · press Enter"
	UI.searchBox.Text = ""
	UI.searchBox.Font = Enum.Font.GothamMedium
	UI.searchBox.TextSize = 12
	UI.searchBox.TextColor3 = TEXT
	UI.searchBox.PlaceholderColor3 = MUTED
	UI.searchBox.ClearTextOnFocus = false
	UI.searchBox.Parent = UI.pageTarget
	corner(UI.searchBox, 6)
	track(UI.searchBox.FocusLost:Connect(function(enter)
		if not enter then return end
		local q = UI.searchBox.Text
		UI.searchBox.Text = ""
		selectByQuery(q)
	end))

	local allBtn = Instance.new("TextButton")
	allBtn.Size = UDim2.new(0.5, -4, 0, 26)
	allBtn.Position = UDim2.fromOffset(0, 36)
	allBtn.BackgroundColor3 = CARD
	allBtn.BorderSizePixel = 0
	allBtn.Text = "Select All"
	allBtn.Font = Enum.Font.GothamBold
	allBtn.TextSize = 11
	allBtn.TextColor3 = TEXT
	allBtn.AutoButtonColor = false
	allBtn.Parent = UI.pageTarget
	corner(allBtn, 6)

	local clearBtn = Instance.new("TextButton")
	clearBtn.Size = UDim2.new(0.5, -4, 0, 26)
	clearBtn.Position = UDim2.new(0.5, 4, 0, 36)
	clearBtn.BackgroundColor3 = CARD
	clearBtn.BorderSizePixel = 0
	clearBtn.Text = "Clear"
	clearBtn.Font = Enum.Font.GothamBold
	clearBtn.TextSize = 11
	clearBtn.TextColor3 = TEXT
	clearBtn.AutoButtonColor = false
	clearBtn.Parent = UI.pageTarget
	corner(clearBtn, 6)
	track(allBtn.MouseButton1Click:Connect(selectAll))
	track(clearBtn.MouseButton1Click:Connect(clearSelection))

	UI.countLbl = Instance.new("TextLabel")
	UI.countLbl.BackgroundTransparency = 1
	UI.countLbl.Size = UDim2.new(1, 0, 0, 16)
	UI.countLbl.Position = UDim2.fromOffset(0, 68)
	UI.countLbl.Font = Enum.Font.GothamBold
	UI.countLbl.TextSize = 11
	UI.countLbl.TextColor3 = MUTED
	UI.countLbl.TextXAlignment = Enum.TextXAlignment.Left
	UI.countLbl.Text = "TRACKED TARGETS"
	UI.countLbl.Parent = UI.pageTarget

	local listBg = Instance.new("Frame")
	listBg.Size = UDim2.new(1, 0, 1, -88)
	listBg.Position = UDim2.fromOffset(0, 88)
	listBg.BackgroundColor3 = C.glassTile
	listBg.BackgroundTransparency = 0.2
	listBg.BorderSizePixel = 0
	listBg.ClipsDescendants = true
	listBg.Parent = UI.pageTarget
	corner(listBg, 8)

	UI.trackedList = Instance.new("ScrollingFrame")
	UI.trackedList.Name = "TrackedList"
	UI.trackedList.Size = UDim2.new(1, -8, 1, -8)
	UI.trackedList.Position = UDim2.fromOffset(4, 4)
	UI.trackedList.BackgroundTransparency = 1
	UI.trackedList.BorderSizePixel = 0
	UI.trackedList.ScrollBarThickness = 5
	UI.trackedList.ScrollBarImageColor3 = ACCENT
	UI.trackedList.ScrollingDirection = Enum.ScrollingDirection.Y
	UI.trackedList.CanvasSize = UDim2.fromOffset(0, 0)
	UI.trackedList.AutomaticCanvasSize = Enum.AutomaticSize.None
	UI.trackedList.Active = true
	UI.trackedList.ScrollingEnabled = true
	UI.trackedList.Parent = listBg

	-- FLING
	local startSel = Instance.new("TextButton")
	startSel.Size = UDim2.new(1, 0, 0, 30)
	startSel.Position = UDim2.fromOffset(0, 0)
	startSel.BackgroundColor3 = ACCENT
	startSel.BorderSizePixel = 0
	startSel.Text = "FLING SELECTED (3s loop)"
	startSel.Font = Enum.Font.GothamBold
	startSel.TextSize = 12
	startSel.TextColor3 = BG
	startSel.AutoButtonColor = false
	startSel.Parent = UI.pageFling
	corner(startSel, 7)

	local startAll = Instance.new("TextButton")
	startAll.Size = UDim2.new(1, 0, 0, 30)
	startAll.Position = UDim2.fromOffset(0, 36)
	startAll.BackgroundColor3 = C.accentDim
	startAll.BorderSizePixel = 0
	startAll.Text = "FLING ALL"
	startAll.Font = Enum.Font.GothamBold
	startAll.TextSize = 12
	startAll.TextColor3 = BG
	startAll.AutoButtonColor = false
	startAll.Parent = UI.pageFling
	corner(startAll, 7)

	local stopBtn = Instance.new("TextButton")
	stopBtn.Size = UDim2.new(1, 0, 0, 28)
	stopBtn.Position = UDim2.fromOffset(0, 72)
	stopBtn.BackgroundColor3 = CARD
	stopBtn.BorderSizePixel = 0
	stopBtn.Text = "STOP"
	stopBtn.Font = Enum.Font.GothamBold
	stopBtn.TextSize = 12
	stopBtn.TextColor3 = TEXT
	stopBtn.AutoButtonColor = false
	stopBtn.Parent = UI.pageFling
	corner(stopBtn, 7)

	track(startSel.MouseButton1Click:Connect(startFlingSelected))
	track(startAll.MouseButton1Click:Connect(startFlingAll))
	track(stopBtn.MouseButton1Click:Connect(function()
		stopFling()
		notify("Fling", "stopped")
	end))

	-- whitelist
	local wlTitle = Instance.new("TextLabel")
	wlTitle.BackgroundTransparency = 1
	wlTitle.Size = UDim2.new(1, 0, 0, 16)
	wlTitle.Position = UDim2.fromOffset(0, 108)
	wlTitle.Font = Enum.Font.GothamBold
	wlTitle.TextSize = 11
	wlTitle.TextColor3 = MUTED
	wlTitle.TextXAlignment = Enum.TextXAlignment.Left
	wlTitle.Text = "WHITELIST (never flung in ALL)"
	wlTitle.Parent = UI.pageFling

	UI.wlBox = Instance.new("TextBox")
	UI.wlBox.Size = UDim2.new(1, 0, 0, 28)
	UI.wlBox.Position = UDim2.fromOffset(0, 126)
	UI.wlBox.BackgroundColor3 = CARD
	UI.wlBox.BorderSizePixel = 0
	UI.wlBox.PlaceholderText = "enter username · press Enter"
	UI.wlBox.Text = ""
	UI.wlBox.Font = Enum.Font.GothamMedium
	UI.wlBox.TextSize = 12
	UI.wlBox.TextColor3 = TEXT
	UI.wlBox.PlaceholderColor3 = MUTED
	UI.wlBox.ClearTextOnFocus = false
	UI.wlBox.Parent = UI.pageFling
	corner(UI.wlBox, 6)
	track(UI.wlBox.FocusLost:Connect(function(enter)
		if not enter then return end
		local q = UI.wlBox.Text
		UI.wlBox.Text = ""
		addWhitelist(q)
	end))

	local wlBg = Instance.new("Frame")
	wlBg.Size = UDim2.new(1, 0, 0, 100)
	wlBg.Position = UDim2.fromOffset(0, 160)
	wlBg.BackgroundColor3 = C.glassTile
	wlBg.BackgroundTransparency = 0.2
	wlBg.BorderSizePixel = 0
	wlBg.ClipsDescendants = true
	wlBg.Parent = UI.pageFling
	corner(wlBg, 8)

	UI.wlList = Instance.new("ScrollingFrame")
	UI.wlList.Size = UDim2.new(1, -8, 1, -8)
	UI.wlList.Position = UDim2.fromOffset(4, 4)
	UI.wlList.BackgroundTransparency = 1
	UI.wlList.BorderSizePixel = 0
	UI.wlList.ScrollBarThickness = 3
	UI.wlList.ScrollBarImageColor3 = GOOD
	UI.wlList.CanvasSize = UDim2.fromOffset(0, 0)
	UI.wlList.Active = true
	UI.wlList.ScrollingEnabled = true
	UI.wlList.Parent = wlBg

	-- status bar
	local statusBar = Instance.new("Frame")
	statusBar.Size = UDim2.new(1, -16, 0, 28)
	statusBar.Position = UDim2.new(0, 8, 1, -36)
	statusBar.BackgroundColor3 = CARD
	statusBar.BackgroundTransparency = 0.2
	statusBar.BorderSizePixel = 0
	statusBar.Parent = panel
	corner(statusBar, 6)

	local statusDot = Instance.new("Frame")
	statusDot.Size = UDim2.fromOffset(7, 7)
	statusDot.Position = UDim2.fromOffset(10, 10)
	statusDot.BackgroundColor3 = BAD
	statusDot.BorderSizePixel = 0
	statusDot.Parent = statusBar
	Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)

	UI.statusLbl = Instance.new("TextLabel")
	UI.statusLbl.BackgroundTransparency = 1
	UI.statusLbl.Size = UDim2.new(1, -28, 1, 0)
	UI.statusLbl.Position = UDim2.fromOffset(24, 0)
	UI.statusLbl.Font = Enum.Font.GothamMedium
	UI.statusLbl.TextSize = 11
	UI.statusLbl.TextColor3 = MUTED
	UI.statusLbl.TextXAlignment = Enum.TextXAlignment.Left
	UI.statusLbl.Text = "Status: idle"
	UI.statusLbl.Parent = statusBar

	track(RunService.Heartbeat:Connect(function()
		if not statusDot.Parent then return end
		statusDot.BackgroundColor3 = State.active and GOOD or BAD
	end))

	-- mini bar (minimized state)
	local mini = Instance.new("Frame")
	mini.Name = "4ktFlingMini"
	mini.Size = UDim2.fromOffset(190, 30)
	mini.Position = UDim2.new(1, -206, 0.5, -15)
	mini.BackgroundColor3 = BG
	mini.BackgroundTransparency = 0.04
	mini.BorderSizePixel = 0
	mini.Visible = false
	mini.Active = true
	mini.Parent = gui
	corner(mini, 8)
	local mStroke = Instance.new("UIStroke", mini)
	mStroke.Color = ACCENT
	mStroke.Thickness = 1.2
	mStroke.Transparency = 0.25
	UI.mini = mini

	UI.miniLbl = Instance.new("TextLabel")
	UI.miniLbl.BackgroundTransparency = 1
	UI.miniLbl.Size = UDim2.new(1, -66, 1, 0)
	UI.miniLbl.Position = UDim2.fromOffset(10, 0)
	UI.miniLbl.Font = Enum.Font.GothamBold
	UI.miniLbl.TextSize = 11
	UI.miniLbl.TextColor3 = TEXT
	UI.miniLbl.TextXAlignment = Enum.TextXAlignment.Left
	UI.miniLbl.Text = "FLING · idle"
	UI.miniLbl.Parent = mini

	local restore = Instance.new("TextButton")
	restore.Size = UDim2.fromOffset(24, 22)
	restore.Position = UDim2.new(1, -56, 0.5, -11)
	restore.BackgroundColor3 = CARD
	restore.BorderSizePixel = 0
	restore.Text = "▢"
	restore.Font = Enum.Font.GothamBold
	restore.TextSize = 12
	restore.TextColor3 = TEXT
	restore.AutoButtonColor = false
	restore.Parent = mini
	corner(restore, 6)

	local miniClose = Instance.new("TextButton")
	miniClose.Size = UDim2.fromOffset(24, 22)
	miniClose.Position = UDim2.new(1, -28, 0.5, -11)
	miniClose.BackgroundColor3 = CARD
	miniClose.BorderSizePixel = 0
	miniClose.Text = "×"
	miniClose.Font = Enum.Font.GothamBold
	miniClose.TextSize = 14
	miniClose.TextColor3 = BAD
	miniClose.AutoButtonColor = false
	miniClose.Parent = mini
	corner(miniClose, 6)

	-- minimize / unload
	track(minBtn.MouseButton1Click:Connect(function()
		panel.Visible = false
		mini.Visible = true
	end))
	track(closeBtn.MouseButton1Click:Connect(function()
		if unloadAll then unloadAll() end
	end))
	local miniWasDragged = makeDrag(mini, mini)
	track(restore.MouseButton1Click:Connect(function()
		if miniWasDragged() then return end
		mini.Visible = false
		panel.Visible = true
	end))
	track(miniClose.MouseButton1Click:Connect(function()
		if unloadAll then unloadAll() end
	end))

	track(UI.tabTarget.MouseButton1Click:Connect(function() showTab("target") end))
	track(UI.tabFling.MouseButton1Click:Connect(function() showTab("fling") end))
	showTab("target")
	refreshTrackedList()
	refreshWhitelistList()

	makeDrag(panel, dragArea)
end

local function connectEvents()
	track(Players.PlayerAdded:Connect(function(plr)
		task.defer(function()
			for uname in pairs(State.trackedNames) do
				if string.lower(uname) == string.lower(plr.Name) then
					State.trackedNames[uname] = nil
					selectPlayer(plr)
					break
				end
			end
			refreshTrackedList()
		end)
	end))

	track(Players.PlayerRemoving:Connect(function(plr)
		if State.selected[plr] then
			State.trackedNames[plr.Name] = true
			State.selected[plr] = nil
		end
		rebuildOrder()
		task.defer(refreshTrackedList)
	end))

	track(LP.Chatted:Connect(function(msg)
		msg = string.lower(tostring(msg or ""))
		local cmd, rest = msg:match("^(%S+)%s*(.*)$")
		if not cmd then return end
		if cmd == "fling" or cmd == "/fling" then
			if rest == "" or rest == "all" then
				startFlingAll()
			else
				if selectByQuery(rest) then startFlingSelected() end
			end
		elseif cmd == "flingall" or cmd == "/flingall" then
			startFlingAll()
		elseif cmd == "unfling" or cmd == "/unfling" or cmd == "stopfling" then
			stopFling()
			notify("Fling", "stopped")
		end
	end))

	track(LP.CharacterAdded:Connect(function()
		if State.active then
			local mode = State.mode
			task.wait(0.4)
			if mode == "server" then
				startFlingAll()
			elseif mode == "selected" then
				startFlingSelected()
			end
		else
			pcall(function()
				Workspace.FallenPartsDestroyHeight = State.savedFPDH or OriginalFPDH
			end)
		end
	end))
end

local function loadAll()
	if loaded and UI.gui and UI.gui.Parent then
		UI.mini.Visible = false
		UI.panel.Visible = true
		return
	end
	buildGui()
	if not UI.gui then return end
	loaded = true
	connectEvents()
	_G["4ktFling"] = {
		Select = selectByQuery,
		ClearSelection = clearSelection,
		SelectAll = selectAll,
		Start = startFlingSelected,
		StartAll = startFlingAll,
		Stop = stopFling,
		AddWhitelist = addWhitelist,
		GetSelected = function()
			rebuildOrder()
			return table.clone(State.order)
		end,
		IsActive = function() return State.active end,
		SetPower = function(n) n = tonumber(n); if n then SPIN_POWER = n end end,
		SetDuration = function(n) n = tonumber(n); if n and n > 0.2 then FLING_SECONDS = n end end,
	}
	notify("4kt Fling", "loaded 4kt fling")
end

unloadAll = function()
	stopFling()
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	conns = {}
	if UI.gui then pcall(function() UI.gui:Destroy() end) end
	UI = {}
	loaded = false
	_G["4ktFling"] = nil
	_G.__4ktFlingActive = false
	notify("4kt Fling", "unloaded · press LOAD to reload")
end

_G.__4ktFlingLoad = loadAll
_G.__4ktFlingUnload = unloadAll
end

-- 4KT HEADTAG · multi-signal presence (executor-safe)
-- Channels: Character/Humanoid attributes + StringValue marker + optional anim beacon
-- BillboardGui parents to Head (works on Madium / most executors)
-- toggle lives in Others > System (top)
do
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HT = {
	Enabled = true,
	MaxDistance = math.huge,
	BeaconAnimR15 = "rbxassetid://507771019",
	BeaconAnimR6 = "rbxassetid://180435571",
	BeaconName = "4ktTagSyncBeacon",
	-- speeds far from normal idle (1.0) to avoid false positives
	SpeedBase = 0.317000,
	SpeedStep = 0.011000,
	SpeedAdminBonus = 0.440000,
	ScanInterval = 0.30,
	StaleSeconds = 18,
	ShowSelf = true,
}

local function themeIndexOf(name)
	if type(THEME_ORDER) ~= "table" then return 0 end
	for i, n in ipairs(THEME_ORDER) do
		if n == name then return i - 1 end
	end
	return 0

end

local function encodeBeaconSpeed(themeIdx, isAdmin)
	themeIdx = math.clamp(math.floor(tonumber(themeIdx) or 0), 0, 63)
	return HT.SpeedBase + themeIdx * HT.SpeedStep + (isAdmin and HT.SpeedAdminBonus or 0)
end

local function decodeBeaconSpeed(spd)
	spd = tonumber(spd) or 0
	local isAdmin = spd >= (HT.SpeedBase + HT.SpeedAdminBonus - 0.02)
	local base = isAdmin and (spd - HT.SpeedAdminBonus) or spd
	local idx = math.floor((base - HT.SpeedBase) / HT.SpeedStep + 0.5)
	local maxIdx = (type(THEME_ORDER) == "table" and #THEME_ORDER > 0) and (#THEME_ORDER - 1) or 21
	idx = math.clamp(idx, 0, maxIdx)
	return idx, isAdmin
end

local function htRoleFor(plr, isAdminFlag)
	return "4KT USER"
end

local function colorOf(t, fallback)
	if type(t) == "table" and #t >= 3 then
		return Color3.fromRGB(t[1] or 0, t[2] or 0, t[3] or 0)
	end
	if typeof(t) == "Color3" then return t end
	return fallback
end

local function themeFromIndex(plr, idx, isAdminFlag)
	local name = "Neon"
	if type(THEME_ORDER) == "table" and THEME_ORDER[idx + 1] then
		name = THEME_ORDER[idx + 1]
	end
	local s = (type(SHADERS) == "table" and SHADERS[name]) or {}
	local ac = s.accent or Color3.fromRGB(165, 175, 255)
	local bg = s.glassBg or Color3.fromRGB(15, 15, 20)
	local st = s.stroke or Color3.fromRGB(48, 50, 60)
	local tx = s.text or Color3.fromRGB(235, 236, 242)
	return {
		title = htRoleFor(plr, isAdminFlag),
		themeName = name,
		font = s.font,
		fontFace = s.fontFace,
		bg = { math.floor(bg.R * 255), math.floor(bg.G * 255), math.floor(bg.B * 255) },
		accent = { math.floor(ac.R * 255), math.floor(ac.G * 255), math.floor(ac.B * 255) },
		stroke = { math.floor(st.R * 255), math.floor(st.G * 255), math.floor(st.B * 255) },
		text = { math.floor(tx.R * 255), math.floor(tx.G * 255), math.floor(tx.B * 255) },
		_lastSeen = os.clock(),
	}
end

local function myTheme()
	local name = (type(currentThemeName) == "string" and currentThemeName) or "Neon"
	local idx = themeIndexOf(name)
	local admin = false -- no owner/admin ranks exist any more
	return themeFromIndex(LP, idx, admin)
end

local users = {}
local badges = {}
local badgeKey = {}
local gradients = {}
local conns = {}
local function track(c) if c then table.insert(conns, c) end return c end

local function metaKey(meta)
	return table.concat({
		tostring(meta.title),
		tostring(meta.themeName or ""),
		tostring(meta.font or ""),
		table.concat(meta.bg or {}, ","),
		table.concat(meta.accent or {}, ","),
		table.concat(meta.stroke or {}, ","),
		table.concat(meta.text or {}, ","),
	}, "|")
end

local function removeBadge(uid)
	if badges[uid] then
		pcall(function() badges[uid]:Destroy() end)
		badges[uid] = nil
	end
	badgeKey[uid] = nil
end

local DEF_ACC = Color3.fromRGB(165, 175, 255)
local DEF_ST = Color3.fromRGB(48, 50, 60)
local DEF_TX = Color3.fromRGB(235, 236, 242)

-- ── multi-signal mark (attributes replicate better than anim tracks on many executors)
local function markLocalChar()
	-- STEALTH MODE: nothing about your character is stamped any more. No
	-- attributes, no StringValue/BoolValue markers, no presence value. Other
	-- players' hub/scan scripts that enumerate the player list therefore find
	-- nothing to identify you with.
	users[LP.UserId] = myTheme()
end

local function readMarkMeta(plr)
	local char = plr and plr.Character
	if not char then return nil end
	local function attr(inst, key)
		if not inst then return nil end
		local ok, v = pcall(function() return inst:GetAttribute(key) end)
		if ok then return v end
		return nil
	end

	-- strict: only explicit 4kt signals (not generic coincidences)
	local pres = char:FindFirstChild("4ktPresence")
	local mark = char:FindFirstChild("4ktUserMark")
	local hasAttr = attr(char, "4ktUser") == true
		or attr(char, "4ktOn") == true
		or attr(char, "J_U") == 1
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hasAttr and hum then
		hasAttr = attr(hum, "4ktUser") == true
	end

	-- 4ktPresence must match our packed format to count
	local presOk, presTheme, presAdmin = false, nil, false
	if pres and typeof(pres.Value) == "string" then
		local uid, th, ad = string.match(pres.Value, "^(%d+):([^:]+):(%d+)$")
		if uid and th and ad then
			presOk = true
			presTheme = th
			presAdmin = tonumber(ad) == 1
		end
	end

	local isMarked = hasAttr or (mark ~= nil) or presOk
	if not isMarked then return nil end

	local idx = tonumber(attr(char, "4ktThemeIdx"))
	local adminFlag = tonumber(attr(char, "4ktAdmin")) == 1 or presAdmin
	local themeName = attr(char, "4ktTheme") or presTheme
	if idx == nil and type(themeName) == "string" then
		idx = themeIndexOf(themeName)
	end
	idx = tonumber(idx) or 0
	local meta = themeFromIndex(plr, idx, adminFlag)
	if type(themeName) == "string" and themeName ~= "" then
		meta.themeName = themeName
		local s = (type(SHADERS) == "table" and SHADERS[themeName]) or nil
		if s then
			local ac, bg, st, tx = s.accent, s.glassBg, s.stroke, s.text
			if ac then meta.accent = { math.floor(ac.R*255), math.floor(ac.G*255), math.floor(ac.B*255) } end
			if bg then meta.bg = { math.floor(bg.R*255), math.floor(bg.G*255), math.floor(bg.B*255) } end
			if st then meta.stroke = { math.floor(st.R*255), math.floor(st.G*255), math.floor(st.B*255) } end
			if tx then meta.text = { math.floor(tx.R*255), math.floor(tx.G*255), math.floor(tx.B*255) } end
			meta.font = s.font or meta.font
		end
	end
	meta._lastSeen = os.clock()
	return meta
end

local function buildBadge(plr, head, meta)
	removeBadge(plr.UserId)
	local bg = colorOf(meta.bg, Color3.fromRGB(15, 15, 20))
	local ac = colorOf(meta.accent, DEF_ACC)
	local st = colorOf(meta.stroke, DEF_ST)
	local tx = colorOf(meta.text, DEF_TX)

	local bb = Instance.new("BillboardGui")
	bb.Name = "4ktHeadtag_" .. tostring(plr.UserId)
	bb.Adornee = head
	bb.AlwaysOnTop = true
	bb.LightInfluence = 0
	bb.Size = UDim2.fromOffset(78, 18)
	bb.StudsOffset = Vector3.new(0, 2.55, 0)
	bb.MaxDistance = HT.MaxDistance
	bb.ResetOnSpawn = false
	-- parent to Head — most executor-compatible (CoreGui/gethui often blocked)
	bb.Parent = head
	badges[plr.UserId] = bb
	badgeKey[plr.UserId] = metaKey(meta)

	local cont = Instance.new("Frame")
	cont.Size = UDim2.fromScale(1, 1)
	cont.BackgroundColor3 = bg
	cont.BackgroundTransparency = 0.18
	cont.BorderSizePixel = 0
	cont.Parent = bb
	local cc = Instance.new("UICorner")
	cc.CornerRadius = UDim.new(0, 4)
	cc.Parent = cont

	local s = Instance.new("UIStroke")
	s.Color = ac
	s.Thickness = 1
	s.Transparency = 0.15
	s.Parent = cont
	local g = Instance.new("UIGradient")
	g.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.0, 1),
		NumberSequenceKeypoint.new(0.25, 0.4),
		NumberSequenceKeypoint.new(0.5, 0),
		NumberSequenceKeypoint.new(0.75, 0.4),
		NumberSequenceKeypoint.new(1.0, 1),
	})
	g.Parent = s
	table.insert(gradients, g)

	local av = Instance.new("ImageLabel")
	av.Size = UDim2.fromOffset(12, 12)
	av.Position = UDim2.new(0, 3, 0.5, -6)
	av.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
	av.BorderSizePixel = 0
	av.ZIndex = 2
	av.Parent = cont
	Instance.new("UICorner", av).CornerRadius = UDim.new(1, 0)
	task.spawn(function()
		local ok, content = pcall(function()
			return Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
		end)
		if ok and content and av.Parent then av.Image = content end
	end)

	local titleFont = meta.font or Enum.Font.GothamBold
	local nameFont = meta.font or Enum.Font.GothamMedium

	local tl = Instance.new("TextLabel")
	tl.BackgroundTransparency = 1
	tl.Position = UDim2.fromOffset(18, 1)
	tl.Size = UDim2.new(1, -22, 0, 7)
	tl.Font = titleFont
	tl.TextSize = 6
	tl.TextColor3 = ac
	tl.TextXAlignment = Enum.TextXAlignment.Left
	tl.TextTruncate = Enum.TextTruncate.AtEnd
	tl.Text = string.upper(tostring(meta.title or "4KT USER"))
	tl.ZIndex = 2
	tl.Parent = cont

	local nl = Instance.new("TextLabel")
	nl.BackgroundTransparency = 1
	nl.Position = UDim2.fromOffset(18, 9)
	nl.Size = UDim2.new(1, -22, 0, 7)
	nl.Font = nameFont
	nl.TextSize = 5
	nl.TextColor3 = tx
	nl.TextXAlignment = Enum.TextXAlignment.Left
	nl.TextTruncate = Enum.TextTruncate.AtEnd
	nl.Text = plr.DisplayName or plr.Name
	nl.ZIndex = 2
	nl.Parent = cont

	local clickBtn = Instance.new("TextButton")
	clickBtn.Size = UDim2.fromScale(1, 1)
	clickBtn.BackgroundTransparency = 1
	clickBtn.Text = ""
	clickBtn.ZIndex = 10
	clickBtn.AutoButtonColor = false
	clickBtn.Parent = cont
	local lastClick = 0
	clickBtn.Activated:Connect(function()
		local now = tick()
		if now - lastClick < 0.6 then return end
		lastClick = now
		local myChar = LP.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		if not myRoot then return end
		local tChar = plr.Character
		if not tChar then return end
		local tRoot = tChar:FindFirstChild("HumanoidRootPart") or tChar:FindFirstChildWhichIsA("BasePart")
		if not tRoot then return end
		myRoot.CFrame = tRoot.CFrame * CFrame.new(2.5, 0, 0)
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {
				Title = "4kt TP",
				Text = "→ " .. (plr.DisplayName or plr.Name),
				Duration = 2,
			})
		end)
	end)
end

local function attachPlayer(plr)
	local meta = users[plr.UserId]
	if not HT.Enabled or not meta then
		removeBadge(plr.UserId)
		return
	end
	if plr == LP and not HT.ShowSelf then
		removeBadge(plr.UserId)
		return
	end
	local char = plr.Character
	if not char then return end
	local head = char:FindFirstChild("Head")
	if head and head:IsA("BasePart") then
		local b = badges[plr.UserId]
		if b and b.Parent and b.Adornee == head and badgeKey[plr.UserId] == metaKey(meta) then
			return
		end
		buildBadge(plr, head, meta)
	else
		task.spawn(function()
			local h = char:WaitForChild("Head", 5)
			if h and h:IsA("BasePart") and plr.Character == char and HT.Enabled then
				buildBadge(plr, h, users[plr.UserId] or meta)
			end
		end)
	end
end

local function refreshAll()
	for uid in pairs(badges) do removeBadge(uid) end
	if not HT.Enabled then return end
	for _, plr in ipairs(Players:GetPlayers()) do
		attachPlayer(plr)
	end
end

-- optional anim beacon (backup; some executors don't replicate remote tracks)
local localBeaconTrack, localBeaconChar = nil, nil
local function maintainLocalBeacon()
	-- STEALTH MODE: the beacon was a ghost-weight animation track whose playback
	-- speed encoded your theme/rank for other clients to read. It is never
	-- started now, so no tell-tale track leaves your character.
	if localBeaconTrack then
		pcall(function() localBeaconTrack:Stop(0) localBeaconTrack:Destroy() end)
		localBeaconTrack, localBeaconChar = nil, nil
	end
	return
end

local function inspectRemoteBeacon(plr)
	-- Animation.Name does NOT replicate — match by asset id + ultra-low weight + packed speed
	-- Normal idle runs at weight ~1 / speed ~1; our beacon is weight ~0.004 / speed ~0.31–1.0
	local char = plr.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local animator = hum and hum:FindFirstChildOfClass("Animator")
	if not animator then return nil end
	local ok, tracks = pcall(function() return animator:GetPlayingAnimationTracks() end)
	if not ok or not tracks then return nil end
	local minSpd = HT.SpeedBase - 0.015
	local maxSpd = HT.SpeedBase + HT.SpeedAdminBonus + 0.011 * 64 + 0.02
	for _, tr in ipairs(tracks) do
		if not tr.IsPlaying then continue end
		local anim = tr.Animation
		local animId = anim and tostring(anim.AnimationId or "") or ""
		local matchesId = animId:find("507771019", 1, true) ~= nil or animId:find("180435571", 1, true) ~= nil
		if not matchesId then continue end
		local wCur = tonumber(tr.WeightCurrent) or 1
		local wTgt = tonumber(tr.WeightTarget) or wCur
		-- strict: only ghost-weight tracks (idle is never this low while "playing" as main)
		if math.min(wCur, wTgt) > 0.012 then continue end
		local spd = tonumber(tr.Speed) or 0
		-- exclude normal idle speed band around 1.0 unless admin-packed lands there carefully
		if spd < minSpd or spd > maxSpd then continue end
		-- reject plain 1.0 idle
		if math.abs(spd - 1.0) < 0.008 then continue end
		local idx, isAdmin = decodeBeaconSpeed(spd)
		return { themeIdx = idx, isAdmin = isAdmin }
	end
	return nil
end

track(RunService.RenderStepped:Connect(function(dt)
	for i = #gradients, 1, -1 do
		local g = gradients[i]
		if g and g.Parent then
			g.Rotation = (g.Rotation + 45 * dt) % 360
		else
			table.remove(gradients, i)
		end
	end
end))

local function watchPlayer(plr)
	track(plr.CharacterAdded:Connect(function(char)
		task.wait(0.15)
		if plr == LP then
			markLocalChar()
			users[LP.UserId] = myTheme()
		end
		-- attribute / child listeners for faster detect
		pcall(function()
			char:GetAttributeChangedSignal("4ktUser"):Connect(function()
				local meta = readMarkMeta(plr)
				if meta then users[plr.UserId] = meta; attachPlayer(plr) end
			end)
		end)
		pcall(function()
			char.ChildAdded:Connect(function(ch)
				if ch.Name == "4ktPresence" or ch.Name == "4ktUserMark" then
					local meta = readMarkMeta(plr)
					if meta then users[plr.UserId] = meta; attachPlayer(plr) end
				end
			end)
		end)
		attachPlayer(plr)
	end))
	track(plr.CharacterRemoving:Connect(function()
		removeBadge(plr.UserId)
		if plr ~= LP then users[plr.UserId] = nil end
	end))
	if plr.Character then
		local char = plr.Character
		pcall(function()
			char:GetAttributeChangedSignal("4ktUser"):Connect(function()
				local meta = readMarkMeta(plr)
				if meta then users[plr.UserId] = meta; attachPlayer(plr) end
			end)
		end)
		if plr == LP then markLocalChar() end
		attachPlayer(plr)
	end
end

for _, plr in ipairs(Players:GetPlayers()) do watchPlayer(plr) end
track(Players.PlayerAdded:Connect(watchPlayer))
track(Players.PlayerRemoving:Connect(function(plr)
	removeBadge(plr.UserId)
	users[plr.UserId] = nil
end))

users[LP.UserId] = myTheme()
markLocalChar()
attachPlayer(LP)

_G.__4ktHeadtagTheme = function()
	users[LP.UserId] = myTheme()
	markLocalChar()
	attachPlayer(LP)
	pcall(maintainLocalBeacon)
end

_G.__4ktHeadtag = {
	set = function(v)
		HT.Enabled = (v == true)
		if HT.Enabled then
			markLocalChar()
			refreshAll()
		else
			refreshAll()
		end
	end,
	get = function()
		return HT.Enabled
	end,
	toggle = function()
		HT.Enabled = not HT.Enabled
		if HT.Enabled then markLocalChar() end
		refreshAll()
		return HT.Enabled
	end,
}

task.spawn(function()
	while true do
		pcall(markLocalChar)
		pcall(maintainLocalBeacon)
		if HT.Enabled then
			local now = os.clock()
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr == LP then
					users[LP.UserId] = myTheme()
					attachPlayer(LP)
				else
					local meta = readMarkMeta(plr)
					if meta then
						users[plr.UserId] = meta
						attachPlayer(plr)
					else
						local res = inspectRemoteBeacon(plr)
						if res then
							users[plr.UserId] = themeFromIndex(plr, res.themeIdx, res.isAdmin)
							users[plr.UserId]._lastSeen = now
							attachPlayer(plr)
						else
							-- grace period before drop (beacon can flicker one frame)
							local old = users[plr.UserId]
							if old then
								if not old._lastSeen then old._lastSeen = now end
								if (now - old._lastSeen) > HT.StaleSeconds then
									users[plr.UserId] = nil
									removeBadge(plr.UserId)
								else
									attachPlayer(plr)
								end
							end
						end
					end
				end
			end
		end
		task.wait(HT.ScanInterval)
	end
end)

print("[4kt Headtag] v12.2 multi-signal (attrs + strict speed beacon)")
end

-- PANEL DRAG (re-open always recenters)
Panel.AnchorPoint = Vector2.new(1, 0.5)
Panel.Position = UDim2.new(1, -16, 0.5, 0)
do
    local dragging, dragStart, startPos = false, nil, nil
    Panel.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Panel.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            local d = input.Position - dragStart
            Panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- SIDE TOGGLE REMOVED (use bottom 4KT bar to open/close)

-- MINI PANELS (Loud / Walkspeed / Fly) — small, closable, no main panel needed
local function makeDraggable(frame)
    local drag, d0, p0
    frame.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            drag=true; d0=i.Position; p0=frame.Position
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if not drag then return end
        if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then
            local d=i.Position-d0
            frame.Position=UDim2.new(p0.X.Scale,p0.X.Offset+d.X,p0.Y.Scale,p0.Y.Offset+d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end
    end)
end

local function mkMiniShell(name, title, w, h, pos)
    local f=Instance.new("Frame")
    f.Name=name
    f.Size=UDim2.fromOffset(w,h)
    f.Position=pos
    f.BackgroundColor3=C.glassBg
    f.BackgroundTransparency=G.panelTransparency
    f.BorderSizePixel=0
    f.Active=true
    f.Visible=false
    f.Parent=ScreenGui
    corner(f,10)
    stroke(f,C.stroke,1.2,0.3)
    local t=Instance.new("TextLabel")
    t.BackgroundTransparency=1
    t.Size=UDim2.new(1,-28,0,18)
    t.Position=UDim2.fromOffset(8,6)
    t.Font=Enum.Font.GothamBold
    t.TextSize=11
    t.TextColor3=C.text
    t.TextXAlignment=Enum.TextXAlignment.Left
    t.Text=title
    t.Parent=f
    local x=Instance.new("TextButton")
    x.Size=UDim2.fromOffset(20,20)
    x.Position=UDim2.new(1,-24,0,4)
    x.BackgroundTransparency=1
    x.Text="×"
    x.TextColor3=C.text3
    x.Font=Enum.Font.GothamBold
    x.TextSize=16
    x.AutoButtonColor=false
    x.Parent=f
    onClick(x,function() f.Visible=false end)
    makeDraggable(f)
    return f
end

-- Loud mini
local MiniLoud = mkMiniShell("MiniLoud","One Click Loud",150,92,UDim2.new(0,12,0.35,0))
local mlNote=Instance.new("TextLabel")
mlNote.BackgroundTransparency=1
mlNote.Size=UDim2.new(1,-12,0,14)
mlNote.Position=UDim2.fromOffset(6,24)
mlNote.Font=Enum.Font.Gotham
mlNote.TextSize=9
mlNote.TextColor3=C.text3
mlNote.TextXAlignment=Enum.TextXAlignment.Left
mlNote.Text="Mic Up only"
mlNote.Parent=MiniLoud
local mlBtn=Instance.new("TextButton")
mlBtn.Size=UDim2.new(1,-16,0,34)
mlBtn.Position=UDim2.fromOffset(8,48)
mlBtn.BackgroundColor3=C.accent
mlBtn.BackgroundTransparency=0.1
mlBtn.Text="APPLY"
mlBtn.TextColor3=Color3.fromRGB(8,8,12)
mlBtn.Font=Enum.Font.GothamBold
mlBtn.TextSize=13
mlBtn.BorderSizePixel=0
mlBtn.AutoButtonColor=false
mlBtn.Parent=MiniLoud
corner(mlBtn,8)
onClick(mlBtn,function()
    mlBtn.Text="..."
    play(SND.on)
    task.spawn(function()
        local ok,msg=oclApply()
        mlBtn.Text="APPLY"
        mlNote.Text = ok and "applied · reapply ok" or tostring(msg)
        mlNote.TextColor3 = ok and C.good or C.danger
        if ok then play(SND.success) else play(SND.error) end
    end)
end)

-- Walkspeed mini
local MiniWS = mkMiniShell("MiniWS","Walk Speed",150,100,UDim2.new(0,12,0.50,0))
local mwBox=Instance.new("TextBox")
mwBox.Size=UDim2.new(1,-16,0,26)
mwBox.Position=UDim2.fromOffset(8,28)
mwBox.BackgroundColor3=C.glassInput
mwBox.BackgroundTransparency=G.inputTransparency
mwBox.Text=tostring(wsVal)
mwBox.PlaceholderText="speed"
mwBox.TextColor3=C.text
mwBox.PlaceholderColor3=C.text3
mwBox.Font=Enum.Font.GothamMedium
mwBox.TextSize=12
mwBox.BorderSizePixel=0
mwBox.ClearTextOnFocus=true
mwBox.Parent=MiniWS
corner(mwBox,6)
local mwBtn=Instance.new("TextButton")
mwBtn.Size=UDim2.new(1,-16,0,28)
mwBtn.Position=UDim2.fromOffset(8,62)
mwBtn.BackgroundColor3=C.glassInput
mwBtn.BackgroundTransparency=G.inputTransparency
mwBtn.Text="OFF"
mwBtn.TextColor3=C.text2
mwBtn.Font=Enum.Font.GothamBold
mwBtn.TextSize=12
mwBtn.BorderSizePixel=0
mwBtn.AutoButtonColor=false
mwBtn.Parent=MiniWS
corner(mwBtn,7)
local function refreshMiniWS()
    mwBtn.Text = wsOn and "ON" or "OFF"
    if wsOn then
        mwBtn.BackgroundColor3=C.accent
        mwBtn.BackgroundTransparency=0.08
        mwBtn.TextColor3=Color3.fromRGB(8,8,12)
    else
        mwBtn.BackgroundColor3=C.glassInput
        mwBtn.BackgroundTransparency=G.inputTransparency
        mwBtn.TextColor3=C.text2
    end
    mwBox.Text=tostring(wsVal)
end
onClick(mwBtn,function()
    local n=tonumber(mwBox.Text)
    if n and n>=0 and n<=1000 then wsVal=n end
    if wsOn then
        wsOn=false
        local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if h then h.WalkSpeed=DEFAULT_WALKSPEED end
        play(SND.off)
    else
        wsOn=true
        local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if h then h.WalkSpeed=wsVal end
        play(SND.on)
    end
    refreshMiniWS()
end)
mwBox.FocusLost:Connect(function()
    local n=tonumber(mwBox.Text)
    if n and n>=0 and n<=1000 then
        wsVal=n
        if wsOn then
            local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed=wsVal end
        end
    else
        mwBox.Text=tostring(wsVal)
    end
end)

-- Fly mini
local MiniFly = mkMiniShell("MiniFly","Fly",120,72,UDim2.new(0,12,0.65,0))
local mfBtn=Instance.new("TextButton")
mfBtn.Size=UDim2.new(1,-16,0,32)
mfBtn.Position=UDim2.fromOffset(8,30)
mfBtn.BackgroundColor3=C.glassInput
mfBtn.BackgroundTransparency=G.inputTransparency
mfBtn.Text="OFF"
mfBtn.TextColor3=C.text2
mfBtn.Font=Enum.Font.GothamBold
mfBtn.TextSize=12
mfBtn.BorderSizePixel=0
mfBtn.AutoButtonColor=false
mfBtn.Parent=MiniFly
corner(mfBtn,7)
local function refreshMiniFly()
    if FLY.active then
        mfBtn.Text="ON"
        mfBtn.BackgroundColor3=C.accent
        mfBtn.BackgroundTransparency=0.08
        mfBtn.TextColor3=Color3.fromRGB(8,8,12)
    else
        mfBtn.Text="OFF"
        mfBtn.BackgroundColor3=C.glassInput
        mfBtn.BackgroundTransparency=G.inputTransparency
        mfBtn.TextColor3=C.text2
    end
end
onClick(mfBtn,function()
    if FLY.active then
        _G.stop4ktFly()
        play(SND.off)
    else
        _G.start4ktFly()
        play(SND.on)
    end
    refreshMiniFly()
end)
registerUIPoller(function()
    if MiniWS.Visible then refreshMiniWS() end
    if MiniFly.Visible then refreshMiniFly() end
end)

-- BOOT
if retintPanel then pcall(retintPanel) end
if applyMobileFit then pcall(applyMobileFit) end
task.defer(function()
    if applyMobileFit then pcall(applyMobileFit) end
    pcall(function()
        Panel.AnchorPoint = Vector2.new(1, 0.5)
        Panel.Position = UDim2.new(1, -16, 0.5, 0)
    end)
end)
task.delay(0.35, function()
    if applyMobileFit then pcall(applyMobileFit) end
end)

-- REANIM TAB
tabBuilders.reanim = function()
    local rp = pages.reanim
    rp.ClipsDescendants = true
    for _, ch in ipairs(rp:GetChildren()) do pcall(function() ch:Destroy() end) end

    -- full-height embed (no Animations / Settings subtabs)
    local embedHost = Instance.new("Frame")
    embedHost.Size = UDim2.fromScale(1, 1)
    embedHost.Position = UDim2.fromOffset(0, 0)
    embedHost.BackgroundTransparency = 1
    embedHost.ClipsDescendants = true
    embedHost.Parent = rp

    if type(_G.buildAngoorReanimTab) == "function" then
        pcall(_G.buildAngoorReanimTab, embedHost)
        local embed = embedHost:FindFirstChild("ZenReanimEmbed")
        if embed then
            embed.Position = UDim2.new(0,0,0,0)
            embed.Size = UDim2.fromScale(1,1)
            embed.AnchorPoint = Vector2.new(0,0)
            embed.ClipsDescendants = true
        end
    else
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.fromScale(1,1); lbl.BackgroundTransparency = 1
        lbl.Text = "reanim module not loaded"; lbl.TextColor3 = C.danger
        lbl.Font = Enum.Font.GothamMedium; lbl.TextSize = 12; lbl.Parent = embedHost
    end
end

print("[4kt Welder] boot ready (panel closed)")
-- do NOT open panel on start — only prep home quietly
pcall(function()
    currentTab = "home"
    if pages then
        for k, pg in pairs(pages) do
            if pg then pg.Visible = (k == "home") end
        end
    end
    if built and tabBuilders and tabBuilders.home and not built["home"] then
        built["home"] = true
        tabBuilders.home()
    end
    if Panel then Panel.Visible = false end
    if Backdrop then Backdrop.Visible = false end
    open = false
end)
-- catch anything that tried to open during build
task.defer(function()
    pcall(function()
        if Panel then Panel.Visible = false end
        if Backdrop then Backdrop.Visible = false end
        open = false
    end)
end)
task.delay(0.6, function()
    pcall(function()
        if Panel and not open then
            Panel.Visible = false
            if Backdrop then Backdrop.Visible = false end
        end
    end)
end)
print("[4kt Welder] loaded - top bar only")

end

print("[4kt Welder] calling UI builder...")
local okUI, errUI = pcall(__4ktBuildUI)
if not okUI then
    warn("[4kt Welder] UI build failed:", errUI)
    print("[4kt Welder] UI build failed:", tostring(errUI))
else
    print("[4kt Welder] UI ready - delta-safe")
end
print("[4kt Welder] script end")

--[[============================================================================
  PART 2/4 - ANIMCOPY ENGINE (animcopy_engine.lua, payload lines 40-2073)
============================================================================]]


-- 🎭 STANDALONE ZERO-DELAY ANIMATION COPY ( Powder V36.8)
--    • Multi-Mode Zero-Delay Weld Alignment: Right, Left, Front Mirror, Back
--      Shadow, Exact Weld (0.0), Above Float, Orbit 360°, or Free Move (No TP)
--    • 1:1 Live AnimationTrack Mirroring (0.00s fade, 15ms TimePosition lock,
--      event-driven Animator.AnimationPlayed hook, ping lead & phase/speed)
--    • Cross-Rig Motor6D Transform Bridge (Same-Rig MotorPairCache, R15 <-> R6)
--    • Phase Noclip, Void Protection, Unstreamed Target Stream-Piercer & Reanim Sync
--    • Target Animate Pack Stealer + Client Twin Avatar Outfit Morph & Restore

if type(_G.AnimCopyStandaloneCleanup) == "function" then
    pcall(_G.AnimCopyStandaloneCleanup)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")

local LP = Players.LocalPlayer
local sethiddenproperty = sethiddenproperty or set_hidden_property or sethiddenprop
local InstanceHandleNew = nil
pcall(function()
    if InstanceHandle and type(InstanceHandle.new) == "function" then
        InstanceHandleNew = InstanceHandle.new
    end
end)

local OriginalFPDH = workspace.FallenPartsDestroyHeight
if OriginalFPDH ~= OriginalFPDH then
    OriginalFPDH = -500
end

local LastKnownSafeCF = nil
local AnimateWasDisabled = false
local WeldSeekingTarget = false
local RescueGeneration = 0
local PlayerLocationCache = {}
local SelectedTargetPlayer = nil
local TypedTargetQuery = ""
local GlobalConnections = {}

local function trackConn(conn)
    if conn then
        table.insert(GlobalConnections, conn)
    end
    return conn
end

local function notify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = tostring(title or "Anim Copy"),
            Text = tostring(text or ""),
            Duration = duration or 3,
        })
    end)
end

-- SAFE BOUNDS, VOID PROTECTION & CHARACTER RECOVERY HELPERS
local function isSafePlayableCF(cf)
    -- disabled void gates — always treat as playable (4kt anti-void handles real void)
    return cf ~= nil
end

local function isLethalVoidCF(cf, velocity)
    -- disabled: 4kt welder owns anti-void only
    return false
end

local findFallbackSafeCF
do
    local CachedSpawnLocation = nil
    local LastSpawnScanTick = 0
    pcall(function()
        local ch = LP and LP.Character
        local rt = ch and ch:FindFirstChild("HumanoidRootPart")
        if rt and isSafePlayableCF(rt.CFrame) then
            LastKnownSafeCF = rt.CFrame
        end
        if LP then
            trackConn(LP.CharacterAdded:Connect(function(newChar)
                task.spawn(function()
                    local r = newChar:WaitForChild("HumanoidRootPart", 3)
                    if r and isSafePlayableCF(r.CFrame) then
                        LastKnownSafeCF = r.CFrame
                    end
                end)
            end))
        end
    end)

    findFallbackSafeCF = function()
        if isSafePlayableCF(LastKnownSafeCF) then
            return LastKnownSafeCF
        end
        local myRoot = LP and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if myRoot and isSafePlayableCF(myRoot.CFrame) then
            return myRoot.CFrame
        end
        if not (CachedSpawnLocation and CachedSpawnLocation.Parent) and (tick() - LastSpawnScanTick > 15.0) then
            LastSpawnScanTick = tick()
            CachedSpawnLocation = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
        end
        local spawnPart = CachedSpawnLocation
        if spawnPart and spawnPart.Parent and isSafePlayableCF(spawnPart.CFrame) then
            return spawnPart.CFrame + Vector3.new(0, 4, 0)
        end
        return CFrame.new(0, 35, 0)
    end
end

local function stopDefaultTracks(c)
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local animator = hum:FindFirstChildOfClass("Animator")
    if animator then
        local ok, tracks = pcall(function() return animator:GetPlayingAnimationTracks() end)
        if ok and tracks then
            for _, t in ipairs(tracks) do
                pcall(function() t:Stop(0) end)
                pcall(function() t:Destroy() end)
            end
        end
    end
end

local function killAnimate(c)
    if not c then return end
    local animate = c:FindFirstChild("Animate")
    if animate and not animate.Disabled then
        animate.Disabled = true
        AnimateWasDisabled = true
    end
    stopDefaultTracks(c)
end

local function restoreAnimate(c)
    if not AnimateWasDisabled then return end
    if c then
        local animate = c:FindFirstChild("Animate")
        if animate then animate.Disabled = false end
    end
    AnimateWasDisabled = false
end

local function recoverCharacterState(char, safeCF)
    local isReanimActive = (_G.CocaSkyDestroyer and (_G.CocaSkyDestroyer.isAnyActive() or _G.CocaSkyDestroyer.is_reanimated()))
        or (_G._AngoorZenApi and type(_G._AngoorZenApi.is_reanimated) == "function" and _G._AngoorZenApi.is_reanimated())
    local activeRealChar = (isReanimActive and _G._AngoorZenApi and type(_G._AngoorZenApi.get_real_character) == "function" and _G._AngoorZenApi.get_real_character())
        or (isReanimActive and _G.CocaSkyDestroyer and type(_G.CocaSkyDestroyer.get_real_character) == "function" and _G.CocaSkyDestroyer.get_real_character())
        or nil
    char = char or (LP and LP.Character)
    if isReanimActive and activeRealChar and char == activeRealChar then
        if LP and LP.Character and LP.Character ~= activeRealChar then
            char = LP.Character
        else
            return
        end
    end
    if not char then return end
    local isReanimClone = isReanimActive and (char == LP.Character or char.Name == "CocaReanimation" or char.Name == "ReanimationClone")
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    pcall(function() LP.ReplicationFocus = nil end)
    if root then
        if sethiddenproperty then
            pcall(function() sethiddenproperty(root, "PhysicsRepRootPart", nil) end)
            pcall(function() sethiddenproperty(root, "PhysicsRepRootRef", nil) end)
        end
        root.Anchored = false
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero

        local targetCF = nil
        if isSafePlayableCF(safeCF) then
            targetCF = safeCF
        elseif isSafePlayableCF(root.CFrame) then
            targetCF = root.CFrame
        else
            targetCF = findFallbackSafeCF()
        end

        if targetCF then
            local pos = targetCF.Position
            local _, yYaw, _ = targetCF:ToEulerAnglesYXZ()
            local uprightCF = CFrame.new(pos) * CFrame.Angles(0, yYaw, 0)
            root.CFrame = uprightCF
            if isReanimActive and _G._AngoorZenApi and type(_G._AngoorZenApi.sync_now) == "function" then
                pcall(_G._AngoorZenApi.sync_now, true)
            elseif isReanimActive and _G.CocaSkyDestroyer and type(_G.CocaSkyDestroyer.sync_now) == "function" then
                pcall(_G.CocaSkyDestroyer.sync_now, true)
            end
        end
    end

    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Anchored = false
            part.Massless = false
            part.CanTouch = true
            part.CanQuery = true
            pcall(function() part.CustomPhysicalProperties = nil end)
            if part.Name == "HumanoidRootPart" or part.Name == "Torso" or part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Head" then
                part.CanCollide = true
            end
        elseif part:IsA("Motor6D") and (not isReanimActive or isReanimClone) then
            pcall(function()
                part.Enabled = true
                part.Transform = CFrame.identity
            end)
        end
    end

    local animate = char:FindFirstChild("Animate")
    if animate and animate.Disabled and not WeldSeekingTarget and (not isReanimActive or isReanimClone) then
        pcall(function() animate.Disabled = false end)
    end
    AnimateWasDisabled = false
    stopDefaultTracks(char)

    if hum and hum.Health > 0 then
        pcall(function()
            if not hum:GetStateEnabled(Enum.HumanoidStateType.Running) then hum:SetStateEnabled(Enum.HumanoidStateType.Running, true) end
            if not hum:GetStateEnabled(Enum.HumanoidStateType.Jumping) then hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true) end
            if not hum:GetStateEnabled(Enum.HumanoidStateType.Freefall) then hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true) end
            if not hum:GetStateEnabled(Enum.HumanoidStateType.Landed) then hum:SetStateEnabled(Enum.HumanoidStateType.Landed, true) end
            if not hum:GetStateEnabled(Enum.HumanoidStateType.GettingUp) then hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true) end
            if hum.PlatformStand then hum.PlatformStand = false end
            if hum.Sit then hum.Sit = false end
            if not hum.AutoRotate then hum.AutoRotate = true end
            local curSt = hum:GetState()
            if curSt == Enum.HumanoidStateType.PlatformStanding
                or curSt == Enum.HumanoidStateType.Ragdoll
                or curSt == Enum.HumanoidStateType.FallingDown
                or curSt == Enum.HumanoidStateType.Seated
                or curSt == Enum.HumanoidStateType.Physics
                or curSt == Enum.HumanoidStateType.Dead then
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end
end

local AnimCopySys -- forward declaration

local function safeReturnFromVoid(char, preferredCF)
    -- disabled: no anim-copy void rescue
    return false
end

-- TARGET RESOLUTION, REANIM VALIDATION & STREAM-PIERCER HELPERS
local function isPartInSafeWorldBounds(p)
    if not (p and p.Parent and p:IsA("BasePart")) then return false, nil end
    local okCF, cf = pcall(function() return p.CFrame end)
    if not okCF or not cf then return false, nil end
    local okV, vel = pcall(function() return p.AssemblyLinearVelocity end)
    if isLethalVoidCF(cf, okV and vel or nil) then return false, nil end
    local pos = cf.Position
    if math.abs(pos.Y - 85000) < 1500 then return false, nil end
    return true, pos
end

local function isValidTargetWorldCF(cf)
    if not cf then return false end
    local pos = cf.Position
    if pos.X ~= pos.X or pos.Y ~= pos.Y or pos.Z ~= pos.Z then return false end
    if pos.Magnitude < 0.5 or pos.Magnitude > 450000 then return false end
    if math.abs(pos.Y - 85000) < 1500 then return false end
    if isLethalVoidCF(cf) then return false end
    return true
end

local function isRefPartValid(part, char)
    local okBounds, pos = isPartInSafeWorldBounds(part)
    if not okBounds or not pos then return false end
    if char and not part:IsDescendantOf(char) then return false end
    if char and part.Name == "HumanoidRootPart" then
        local upper = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
        local okUpper, upperPos = isPartInSafeWorldBounds(upper)
        if okUpper and (pos - upperPos).Magnitude > 35.0 then
            return false
        end
    end
    return true
end

local function isCharacterNetlessReanimated(char)
    if not (char and char.Parent) then return false end
    local cands = {
        char:FindFirstChild("UpperTorso"),
        char:FindFirstChild("Torso"),
        char:FindFirstChild("Head"),
        char:FindFirstChild("LowerTorso"),
        char.PrimaryPart,
    }
    for _, part in ipairs(cands) do
        if part and part:IsA("BasePart") and isRefPartValid(part, char) then
            return true
        end
    end
    return false
end

local function isLocalCharAliveOrReanimated(char, hum)
    char = char or (LP and LP.Character)
    if not (char and char.Parent) then return false end
    hum = hum or char:FindFirstChildOfClass("Humanoid")
    if hum and hum.Health > 0 then return true end
    if (_G._AngoorZenApi and type(_G._AngoorZenApi.is_reanimated) == "function" and _G._AngoorZenApi.is_reanimated())
        or (_G.CocaSkyDestroyer and (_G.CocaSkyDestroyer.isAnyActive() or _G.CocaSkyDestroyer.is_reanimated())) then
        return true
    end
    if isCharacterNetlessReanimated(char) then
        return true
    end
    return false
end

local function isLocalOwnedModel(m)
    if not m then return true end
    if LP and m == LP.Character then return true end
    local mName = m.Name
    if mName == "CocaReanimation" or mName == "AngoorReanimation" or mName == "CocoVanishGhost" or mName == "ReanimationClone" then
        return true
    end
    if _G._AngoorZenApi then
        if type(_G._AngoorZenApi.get_real_character) == "function" and m == _G._AngoorZenApi.get_real_character() then return true end
        if type(_G._AngoorZenApi.get_clone) == "function" and m == _G._AngoorZenApi.get_clone() then return true end
    end
    if _G.CocaSkyDestroyer then
        if type(_G.CocaSkyDestroyer.get_real_character) == "function" and m == _G.CocaSkyDestroyer.get_real_character() then return true end
        if type(_G.CocaSkyDestroyer.get_clone_character) == "function" and m == _G.CocaSkyDestroyer.get_clone_character() then return true end
    end
    if AnimCopySys and AnimCopySys.savedOutfitChar == m then return true end
    return false
end

local function findTargetReanimModel(targetPlr)
    if not targetPlr or targetPlr == LP then return nil end
    local tName = targetPlr.Name
    local tDisp = targetPlr.DisplayName or tName
    local candidates = {
        tName .. "_Reanim",
        tName .. "Reanim",
        tName .. "_Fake",
        tName .. "Clone",
        tName .. "Rig",
        tName .. "_Clone",
        tName .. " Dummy",
        tName .. "_Ghost",
        tDisp .. "_Fake",
        tDisp .. "_Clone",
    }

    for _, cName in ipairs(candidates) do
        local m = workspace:FindFirstChild(cName) or (workspace.CurrentCamera and workspace.CurrentCamera:FindFirstChild(cName))
        if m and m:IsA("Model") and not isLocalOwnedModel(m) then
            local ref = m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso") or m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            if ref and ref:IsA("BasePart") and isRefPartValid(ref, m) then
                return m
            end
        end
    end

    local direct = workspace:FindFirstChild(tName)
    if direct and direct:IsA("Model") and not isLocalOwnedModel(direct) and direct ~= targetPlr.Character then
        local ref = direct:FindFirstChild("UpperTorso") or direct:FindFirstChild("Torso") or direct:FindFirstChild("Head") or direct:FindFirstChild("HumanoidRootPart") or direct.PrimaryPart
        if ref and ref:IsA("BasePart") and isRefPartValid(ref, direct) then
            return direct
        end
    end

    for _, fName in ipairs({ "Characters", "Players", "Entities", "Live", "Units", "Ingame", "Chars" }) do
        local f = workspace:FindFirstChild(fName)
        local found = f and f:FindFirstChild(tName)
        if found and found:IsA("Model") and not isLocalOwnedModel(found) and found ~= targetPlr.Character then
            local ref = found:FindFirstChild("UpperTorso") or found:FindFirstChild("Torso") or found:FindFirstChild("Head") or found:FindFirstChild("HumanoidRootPart") or found.PrimaryPart
            if ref and ref:IsA("BasePart") and isRefPartValid(ref, found) then
                return found
            end
        end
    end

    return nil
end

-- true if the part sits inside another player's character (e.g. a friend held via Mic Up)
local function partInOtherCharacter(p)
    local cur = p
    while cur and cur ~= game do
        if cur:IsA("Model") and cur:FindFirstChildOfClass("Humanoid") and cur ~= LP.Character then
            return true
        end
        cur = cur.Parent
    end
    return false
end

local function breakAllSeatsAndExternalJoints(char, hum, root)
    if not char then return end
    hum = hum or char:FindFirstChildOfClass("Humanoid")
    root = root or char:FindFirstChild("HumanoidRootPart")
    pcall(function()
        if hum then
            local seatPart = hum.SeatPart
            if seatPart and seatPart:IsA("BasePart") then
                pcall(function() seatPart.CanTouch = false end)
                for _, ch in ipairs(seatPart:GetChildren()) do
                    if ch:IsA("JointInstance") or ch:IsA("WeldConstraint") or ch.Name == "SeatWeld" then
                        pcall(function() ch:Destroy() end)
                    end
                end
                task.delay(0.45, function()
                    if seatPart and seatPart.Parent then
                        pcall(function() seatPart.CanTouch = true end)
                    end
                end)
            end
            if hum.Sit then hum.Sit = false end
        end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                local okJ, joints = pcall(function() return part:GetJoints() end)
                if okJ and joints then
                    for _, j in ipairs(joints) do
                        if j:IsA("JointInstance") or j:IsA("WeldConstraint") then
                            local p0, p1 = j.Part0, j.Part1
                            local p0Mine = p0 and p0:IsDescendantOf(char)
                            local p1Mine = p1 and p1:IsDescendantOf(char)
                            local otherSide = p0Mine and p1 or p0
                            local isExternal = (p0Mine and p1 and not p1Mine) or (p1Mine and p0 and not p0Mine)
                            if (isExternal and not partInOtherCharacter(otherSide)) or j.Name == "SeatWeld" then
                                pcall(function() j:Destroy() end)
                            end
                        end
                    end
                end
            elseif part:IsA("SeatWeld") or part.Name == "SeatWeld" then
                pcall(function() part:Destroy() end)
            end
        end
    end)
end

local getServerSweepPoints
do
    local CachedSweepPoints = {}
    local LastSweepBuildTick = 0
    getServerSweepPoints = function()
        local now = tick()
        if #CachedSweepPoints > 0 and (now - LastSweepBuildTick) < 8.0 then
            return CachedSweepPoints
        end
        LastSweepBuildTick = now
        local pts = {}
        pcall(function()
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("SpawnLocation") or obj:IsA("Seat") or obj:IsA("VehicleSeat") then
                    if not isLethalVoidCF(obj.CFrame) then
                        pts[#pts + 1] = obj.CFrame
                    end
                end
            end
        end)
        for _, child in ipairs(workspace:GetChildren()) do
            if child:IsA("Model") and child ~= LP.Character and not Players:GetPlayerFromCharacter(child) then
                local okP, pCF = pcall(function() return child:GetPivot() end)
                if okP and pCF and pCF.Position.Magnitude > 10 and pCF.Position.Magnitude < 100000 and not isLethalVoidCF(pCF) then
                    pts[#pts + 1] = pCF
                end
            elseif child:IsA("BasePart") and child.Position.Magnitude > 50 and child.Position.Magnitude < 100000 and not isLethalVoidCF(child.CFrame) then
                pts[#pts + 1] = child.CFrame
            end
        end
        CachedSweepPoints = pts
        return pts
    end
end

local function getFlatYawCFrame(cf, posOverride)
    if not cf then return CFrame.new() end
    local pos = posOverride or cf.Position
    local look = cf.LookVector
    local flatLook = Vector3.new(look.X, 0, look.Z)
    if flatLook.Magnitude > 0.001 then
        return CFrame.lookAt(pos, pos + flatLook.Unit, Vector3.yAxis)
    end
    local _, yYaw, _ = cf:ToEulerAnglesYXZ()
    return CFrame.new(pos) * CFrame.Angles(0, yYaw, 0)
end

local function findPlayerCharacterAnywhere(plr, skipDeepSearch)
    if not plr then return nil end
    if plr == LP then return LP.Character end
    if plr.Character and plr.Character.Parent then
        return plr.Character
    end
    local reanimModel = findTargetReanimModel(plr)
    if reanimModel and reanimModel.Parent then
        return reanimModel
    end
    if not skipDeepSearch then
        local byName = workspace:FindFirstChild(plr.Name, true)
        if byName and byName:IsA("Model") and (byName:FindFirstChildOfClass("Humanoid") or byName.PrimaryPart or byName:FindFirstChildWhichIsA("BasePart", true)) then
            return byName
        end
    else
        local direct = workspace:FindFirstChild(plr.Name)
        if direct and direct:IsA("Model") then return direct end
    end
    return plr.Character
end

local function pickTargetRef(char, mode)
    if not char then return nil end
    if mode == "head" then
        local h = char:FindFirstChild("Head") or char:FindFirstChild("head", true)
        if h and h:IsA("BasePart") then return h end
    end
    local hrp = char:FindFirstChild("HumanoidRootPart")
        or char.PrimaryPart
        or char:FindFirstChild("UpperTorso")
        or char:FindFirstChild("LowerTorso")
        or char:FindFirstChild("Torso")
        or char:FindFirstChild("Head")
    if hrp and hrp:IsA("BasePart") then
        if hrp.Name == "HumanoidRootPart" then
            local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
            if torso and torso:IsA("BasePart") and (hrp.Position - torso.Position).Magnitude > 35 and not isLethalVoidCF(torso.CFrame) then
                return torso
            end
        end
        return hrp
    end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum and hum.SeatPart and hum.SeatPart:IsA("BasePart") then
        return hum.SeatPart
    end
    return char:FindFirstChildWhichIsA("BasePart", true)
end

local function getVerifiedStreamedCFrame(plr)
    if not plr then return nil end
    local char = findPlayerCharacterAnywhere(plr, true)
    if char and char.Parent then
        local part = pickTargetRef(char, "torso")
        if part and part.Parent and not isLethalVoidCF(part.CFrame, part.AssemblyLinearVelocity) then
            local cf = part.CFrame
            PlayerLocationCache[plr.UserId] = { cf = cf, time = tick(), verified = true }
            return cf
        end
    end
    return nil
end

local function getBestTargetCFrame(plr, skipDeepSearch)
    if not plr then return nil end
    local char = findPlayerCharacterAnywhere(plr, skipDeepSearch)
    if char then
        local part = pickTargetRef(char, "torso")
        if part and part.Parent then
            local cf = part.CFrame
            if not isLethalVoidCF(cf, part.AssemblyLinearVelocity) then
                PlayerLocationCache[plr.UserId] = { cf = cf, time = tick() }
                return cf
            end
        end
        local okPivot, pivotCF = pcall(function() return char:GetPivot() end)
        if okPivot and pivotCF and pivotCF.Position.Magnitude > 0.5 and not isLethalVoidCF(pivotCF) then
            PlayerLocationCache[plr.UserId] = { cf = pivotCF, time = tick() }
            return pivotCF
        end
        local okWP, wpCF = pcall(function() return char.WorldPivot end)
        if okWP and wpCF and wpCF.Position.Magnitude > 0.5 and not isLethalVoidCF(wpCF) then
            PlayerLocationCache[plr.UserId] = { cf = wpCF, time = tick() }
            return wpCF
        end
    end
    local cached = PlayerLocationCache[plr.UserId]
    if cached and cached.cf and not isLethalVoidCF(cached.cf) then
        return cached.cf
    end
    return nil
end

local function ensureStreamFocusAt(cfOrPos)
    local pos = nil
    if typeof(cfOrPos) == "CFrame" then
        pos = cfOrPos.Position
    elseif typeof(cfOrPos) == "Vector3" then
        pos = cfOrPos
    end
    if not pos then return end
    task.spawn(function()
        pcall(function() LP:RequestStreamAroundAsync(pos, 1) end)
    end)
end

-- proximity / stream watcher (always on)
do
    local lastScanTick = 0
    trackConn(RunService.Heartbeat:Connect(function()
        local now = os.clock()
        if now - lastScanTick < 0.25 then return end
        lastScanTick = now
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then
                pcall(function() getBestTargetCFrame(p, true) end)
            end
        end
    end))
end

local function syncAnimCopyReanimRoots(attachCF, excludePart)
    local tNow = os.clock()
    local netlessVel = Vector3.new(0, 25.05, 0) + Vector3.new(math.sin(tNow * 30) * 0.025, 0, math.cos(tNow * 30) * 0.025)
    local zApi = _G._AngoorZenApi
    if zApi and type(zApi.is_reanimated) == "function" and type(zApi.get_real_character) == "function" then
        local okR, isReanim = pcall(zApi.is_reanimated)
        if okR and isReanim then
            local okC, realChar = pcall(zApi.get_real_character)
            local realRoot = okC and realChar and realChar:FindFirstChild("HumanoidRootPart")
            if realRoot and realRoot ~= excludePart and realRoot.Parent then
                realRoot.Anchored = false
                realRoot.CanCollide = false
                realRoot.CFrame = attachCF
                realRoot.AssemblyLinearVelocity = netlessVel
                realRoot.AssemblyAngularVelocity = Vector3.zero
            end
            if type(zApi.sync_now) == "function" then
                pcall(zApi.sync_now, true)
            end
        end
    end
    local skyApi = _G.CocaSkyDestroyer
    if skyApi and type(skyApi.is_reanimated) == "function" and type(skyApi.get_real_character) == "function" then
        local okS, isSkyReanim = pcall(skyApi.is_reanimated)
        if okS and isSkyReanim then
            local okSC, skyRealChar = pcall(skyApi.get_real_character)
            local skyRealRoot = okSC and skyRealChar and skyRealChar:FindFirstChild("HumanoidRootPart")
            if skyRealRoot and skyRealRoot ~= excludePart and skyRealRoot.Parent then
                skyRealRoot.Anchored = false
                skyRealRoot.CanCollide = false
                skyRealRoot.CFrame = attachCF
                skyRealRoot.AssemblyLinearVelocity = netlessVel
                skyRealRoot.AssemblyAngularVelocity = Vector3.zero
            end
            if type(skyApi.sync_now) == "function" then
                pcall(skyApi.sync_now, true)
            end
        end
    end
end

local function streamAndTeleportToTarget(targetPlr, refMode, maxWaitSeconds, allowSweepOrOffset)
    if not targetPlr or targetPlr.Parent ~= Players then return nil, nil end
    maxWaitSeconds = maxWaitSeconds or 2.2
    local stepOffset = (typeof(allowSweepOrOffset) == "CFrame") and allowSweepOrOffset or CFrame.new(0, 1.5, 2)
    local myChar = LP.Character
    local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChildWhichIsA("BasePart"))
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")

    if myChar then
        for _, v in ipairs(myChar:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
                v.CanTouch = false
                v.Anchored = false
            end
        end
        if myHum and myHum.Sit then pcall(function() myHum.Sit = false end) end
    end

    local tChar = findPlayerCharacterAnywhere(targetPlr)
    local tRef = tChar and pickTargetRef(tChar, refMode or "torso")
    if tRef and tRef.Parent then
        if myRoot then
            local destCF = tRef.CFrame * stepOffset
            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.AssemblyAngularVelocity = Vector3.zero
            myRoot.CFrame = destCF
            syncAnimCopyReanimRoots(destCF, myRoot)
        end
        return tChar, tRef
    end

    local prevSeeking = WeldSeekingTarget
    WeldSeekingTarget = true

    local started = tick()
    while tick() - started < (maxWaitSeconds * 0.65) do
        if targetPlr.Parent ~= Players then WeldSeekingTarget = prevSeeking; return nil, nil end
        tChar = findPlayerCharacterAnywhere(targetPlr)
        tRef = tChar and pickTargetRef(tChar, refMode or "torso")
        if tRef and tRef.Parent then
            WeldSeekingTarget = prevSeeking
            return tChar, tRef
        end
        local targetCF = getBestTargetCFrame(targetPlr)
        if targetCF then
            task.spawn(function()
                pcall(function() LP:RequestStreamAroundAsync(targetCF.Position, 1.5) end)
            end)
            myChar = LP.Character
            myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChildWhichIsA("BasePart"))
            if myRoot then
                local hopDest = targetCF * CFrame.new(0, 2, 0)
                myRoot.AssemblyLinearVelocity = Vector3.zero
                myRoot.AssemblyAngularVelocity = Vector3.zero
                myRoot.CFrame = hopDest
                syncAnimCopyReanimRoots(hopDest, myRoot)
            end
        else
            break
        end
        RunService.Heartbeat:Wait()
    end

    tChar = findPlayerCharacterAnywhere(targetPlr)
    tRef = tChar and pickTargetRef(tChar, refMode or "torso")
    if tRef and tRef.Parent then
        WeldSeekingTarget = prevSeeking
        return tChar, tRef
    end

    if allowSweepOrOffset ~= false then
        local probePoints = getServerSweepPoints()
        for idx, probeCF in ipairs(probePoints) do
            if tick() - started > maxWaitSeconds or idx > 28 then break end
            if targetPlr.Parent ~= Players then break end
            tChar = findPlayerCharacterAnywhere(targetPlr)
            tRef = tChar and pickTargetRef(tChar, refMode or "torso")
            if tRef and tRef.Parent then
                WeldSeekingTarget = prevSeeking
                return tChar, tRef
            end

            local knownCF = getBestTargetCFrame(targetPlr)
            local hopCF = knownCF or probeCF
            task.spawn(function()
                pcall(function() LP:RequestStreamAroundAsync(hopCF.Position, 1) end)
            end)
            myChar = LP.Character
            myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChildWhichIsA("BasePart"))
            if myRoot then
                local hopDest = hopCF + Vector3.new(0, 3, 0)
                myRoot.CFrame = hopDest
                myRoot.AssemblyLinearVelocity = Vector3.zero
                syncAnimCopyReanimRoots(hopDest, myRoot)
            end
            RunService.Heartbeat:Wait()
        end
    end

    WeldSeekingTarget = prevSeeking
    tChar = findPlayerCharacterAnywhere(targetPlr)
    tRef = tChar and pickTargetRef(tChar, refMode or "torso")
    return tChar, tRef
end

local function getNearestPlayer(speaker)
    speaker = speaker or LP
    local myChar = speaker and speaker.Character
    local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChildWhichIsA("BasePart"))
    local myPos = myRoot and myRoot.Position or Vector3.zero
    local bestPlr, bestDist = nil, math.huge

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= speaker then
            local c = findPlayerCharacterAnywhere(p)
            local h = c and c:FindFirstChildOfClass("Humanoid")
            local streamedCF = getVerifiedStreamedCFrame(p)
            if streamedCF and (not h or h.Health > 0) then
                local d = (streamedCF.Position - myPos).Magnitude
                if d < bestDist then
                    bestDist = d
                    bestPlr = p
                end
            end
        end
    end
    if bestPlr then return bestPlr, bestDist end

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= speaker then
            local c = findPlayerCharacterAnywhere(p)
            local h = c and c:FindFirstChildOfClass("Humanoid")
            local cf = getBestTargetCFrame(p)
            if cf and (not h or h.Health > 0) then
                local d = (cf.Position - myPos).Magnitude
                if d < bestDist then
                    bestDist = d
                    bestPlr = p
                end
            end
        end
    end

    if not bestPlr then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= speaker then
                return p, math.huge
            end
        end
    end
    return bestPlr, bestDist
end

_G.__4ktGetNearestPlayer = getNearestPlayer

local function findPlayerByNameOrDisplay(query, speaker)
    speaker = speaker or LP
    if not query then return nil end
    local q = tostring(query):gsub("^%s*@+%s*", ""):gsub("^%s+", ""):gsub("%s+$", ""):lower()
    if q == "" then return nil end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= speaker and (p.Name:lower() == q or p.DisplayName:lower() == q) then
            return p
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= speaker and (p.Name:lower():sub(1, #q) == q or p.DisplayName:lower():sub(1, #q) == q) then
            return p
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= speaker and (p.Name:lower():find(q, 1, true) or p.DisplayName:lower():find(q, 1, true)) then
            return p
        end
    end
    return nil
end

local function resolvePlayer(target, speaker)
    speaker = speaker or LP
    if typeof(target) == "Instance" and target:IsA("Player") then
        return target
    end
    if type(target) == "string" and target ~= "" then
        return findPlayerByNameOrDisplay(target, speaker)
    end
    return nil
end

-- 🎭 ANIMCOPYSYS — ZERO-DELAY ANIMATION COPY ENGINE
AnimCopySys = {
    active = false,
    target = nil,
    sideMode = "right", -- "right", "left", "front", "back", "weld", "above", "orbit", or "free"
    sideDistance = 3.2,
    syncMotorTransforms = true,
    syncC0Deltas = true,
    copySpeedMult = 1.0,
    timeOffsetSec = 0.0,
    pingCompensate = false,
    syncTolerance = 0.015,
    rotationOffsetDeg = 0,
    spinMode = false,
    renderConn = nil,
    stepConn = nil,
    hbConn = nil,
    descConn = nil,
    animPlayedConn = nil,
    hookedAnimator = nil,
    currentLockCF = nil,
    preCopySafeCF = nil,
    clock = 0,
    missingFrames = 0,
    lastStreamReq = 0,
    mirroredTracks = {},
    animObjCache = {},
    failedIds = {},
    savedOrigMotorC0 = setmetatable({}, { __mode = "k" }),
    lastTargetAvailable = 0,
    boundCharacter = nil,
    savedOutfitChar = nil,
    savedOutfitItems = nil,
    savedFaceTexture = nil,
    onStateChanged = nil,
}

;(function()
    local function getPingSeconds()
        local ok, pingMs = pcall(function()
            return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if ok and type(pingMs) == "number" and pingMs == pingMs and pingMs > 0 then
            return math.clamp(pingMs / 1000, 0, 1.0)
        end
        local ok2, p2 = pcall(function() return LP:GetNetworkPing() end)
        if ok2 and type(p2) == "number" and p2 == p2 and p2 > 0 then
            return math.clamp(p2, 0, 1.0)
        end
        return 0
    end

    local function computeExactSideBySideCF(tRoot, myHum, tHum, mode, dist)
        if not tRoot then return nil end
        dist = dist or 3.2
        local look = tRoot.CFrame.LookVector
        local flatLook = Vector3.new(look.X, 0, look.Z)
        if flatLook.Magnitude < 0.001 then
            flatLook = Vector3.new(0, 0, -1)
        else
            flatLook = flatLook.Unit
        end
        local flatRight = flatLook:Cross(Vector3.yAxis)
        if flatRight.Magnitude < 0.001 then
            flatRight = Vector3.new(1, 0, 0)
        else
            flatRight = flatRight.Unit
        end

        local myHip = (myHum and myHum.HipHeight and myHum.HipHeight > 0.2) and myHum.HipHeight or 2.0
        local tgHip = (tHum and tHum.HipHeight and tHum.HipHeight > 0.2) and tHum.HipHeight or 2.0
        local hipDeltaY = math.clamp(myHip - tgHip, -2.5, 2.5)

        local basePos = tRoot.Position + Vector3.new(0, hipDeltaY, 0)
        if mode == "weld" then
            return CFrame.fromMatrix(basePos, flatRight, Vector3.yAxis, -flatLook)
        elseif mode == "left" then
            local worldPos = basePos - (flatRight * dist)
            return CFrame.fromMatrix(worldPos, flatRight, Vector3.yAxis, -flatLook)
        elseif mode == "front" then
            local worldPos = basePos + (flatLook * dist)
            return CFrame.fromMatrix(worldPos, -flatRight, Vector3.yAxis, flatLook)
        elseif mode == "back" then
            local worldPos = basePos - (flatLook * dist)
            return CFrame.fromMatrix(worldPos, flatRight, Vector3.yAxis, -flatLook)
        elseif mode == "above" then
            local worldPos = basePos + Vector3.new(0, (dist or 3.8) + 1.2, 0)
            return CFrame.fromMatrix(worldPos, flatRight, Vector3.yAxis, -flatLook)
        elseif mode == "orbit" then
            local angle = os.clock() * 2.8
            local radius = math.max(1.8, dist or 3.6)
            local offsetVec = Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius)
            local worldPos = basePos + offsetVec
            local toTarget = Vector3.new(basePos.X - worldPos.X, 0, basePos.Z - worldPos.Z)
            if toTarget.Magnitude < 0.001 then toTarget = flatLook else toTarget = toTarget.Unit end
            local rightVec = toTarget:Cross(Vector3.yAxis)
            if rightVec.Magnitude < 0.001 then rightVec = Vector3.new(1, 0, 0) else rightVec = rightVec.Unit end
            return CFrame.fromMatrix(worldPos, rightVec, Vector3.yAxis, -toTarget)
        else -- "right"
            local worldPos = basePos + (flatRight * dist)
            local outCF = CFrame.fromMatrix(worldPos, flatRight, Vector3.yAxis, -flatLook)
            if AnimCopySys.spinMode then
                return outCF * CFrame.Angles(0, (os.clock() * 6.0) % (math.pi * 2), 0)
            elseif AnimCopySys.rotationOffsetDeg and AnimCopySys.rotationOffsetDeg ~= 0 then
                return outCF * CFrame.Angles(0, math.rad(AnimCopySys.rotationOffsetDeg), 0)
            end
            return outCF
        end
    end

    do
        local rawComputeCF = computeExactSideBySideCF
        computeExactSideBySideCF = function(tRoot, myHum, tHum, mode, dist)
            local cf = rawComputeCF(tRoot, myHum, tHum, mode, dist)
            if not cf or mode == "right" then return cf end
            if AnimCopySys.spinMode then
                return cf * CFrame.Angles(0, (os.clock() * 6.0) % (math.pi * 2), 0)
            elseif AnimCopySys.rotationOffsetDeg and AnimCopySys.rotationOffsetDeg ~= 0 then
                return cf * CFrame.Angles(0, math.rad(AnimCopySys.rotationOffsetDeg), 0)
            end
            return cf
        end
    end

    AnimCopySys.ComputeSideBySideCF = computeExactSideBySideCF

    local function resolveAnimCopyTarget(explicitTarget)
        if explicitTarget then
            local p = resolvePlayer(explicitTarget, LP)
            if p and p.Parent == Players and p ~= LP then return p end
        end
        if TypedTargetQuery ~= "" then
            local byQuery = findPlayerByNameOrDisplay(TypedTargetQuery, LP)
            if byQuery and byQuery.Parent == Players and byQuery ~= LP then return byQuery end
        end
        if SelectedTargetPlayer and SelectedTargetPlayer.Parent == Players and SelectedTargetPlayer ~= LP then
            return SelectedTargetPlayer
        end
        if AnimCopySys.active and AnimCopySys.target and AnimCopySys.target.Parent == Players and AnimCopySys.target ~= LP then
            return AnimCopySys.target
        end
        return getNearestPlayer(LP)
    end
    AnimCopySys.ResolveTarget = resolveAnimCopyTarget

    local function clearMirroredTracks(fadeTime)
        fadeTime = fadeTime == nil and 0.12 or fadeTime
        for sourceTrack, info in pairs(AnimCopySys.mirroredTracks) do
            if info.track then
                pcall(function() info.track:Stop(fadeTime) end)
                pcall(function() info.track:Destroy() end)
            end
            AnimCopySys.mirroredTracks[sourceTrack] = nil
        end
    end

    function AnimCopySys:SnapSideBySideOnce(targetPlr)
        local TPlayer = resolveAnimCopyTarget(targetPlr)
        if not TPlayer or TPlayer.Parent ~= Players then
            notify("Anim Copy", "No target player found!")
            return false
        end
        local sideMode = self.sideMode or "right"
        local myChar = LP.Character
        local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChildWhichIsA("BasePart"))
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        if myChar and myRoot then
            breakAllSeatsAndExternalJoints(myChar, myHum, myRoot)
        end
        local tChar = findPlayerCharacterAnywhere(TPlayer)
        local tRoot = tChar and pickTargetRef(tChar, "root")
        local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
        if tRoot and tRoot.Parent and myRoot then
            local exactCF = computeExactSideBySideCF(tRoot, myHum, tHum, sideMode, self.sideDistance or 3.2)
            if exactCF then
                LastKnownSafeCF = exactCF
                myRoot.Anchored = false
                myRoot.AssemblyLinearVelocity = Vector3.zero
                myRoot.AssemblyAngularVelocity = Vector3.zero
                myRoot.CFrame = exactCF
                syncAnimCopyReanimRoots(exactCF, myRoot)
                notify("Side-by-Side", "Snapped to " .. sideMode:upper() .. " of " .. TPlayer.DisplayName .. " (0ms)")
                return true
            end
        end
        task.spawn(function()
            local dist = self.sideDistance or 3.2
            local sideOffset = (sideMode == "left") and CFrame.new(-dist, 0, 0)
                or (sideMode == "front" and (CFrame.new(0, 0, -dist) * CFrame.Angles(0, math.pi, 0)))
                or (sideMode == "back" and CFrame.new(0, 0, dist))
                or (sideMode == "weld" and CFrame.new(0, 0, 0))
                or (sideMode == "above" and CFrame.new(0, dist + 1.0, 0))
                or CFrame.new(dist, 0, 0)
            local sChar, sRoot = streamAndTeleportToTarget(TPlayer, "root", 1.8, sideOffset)
            local mChar = LP.Character
            local mRoot = mChar and (mChar:FindFirstChild("HumanoidRootPart") or mChar:FindFirstChildWhichIsA("BasePart"))
            local mHum = mChar and mChar:FindFirstChildOfClass("Humanoid")
            local sHum = sChar and sChar:FindFirstChildOfClass("Humanoid")
            if sRoot and sRoot.Parent and mRoot then
                local exactCF = computeExactSideBySideCF(sRoot, mHum, sHum, sideMode, dist)
                if exactCF then
                    LastKnownSafeCF = exactCF
                    mRoot.Anchored = false
                    mRoot.AssemblyLinearVelocity = Vector3.zero
                    mRoot.AssemblyAngularVelocity = Vector3.zero
                    mRoot.CFrame = exactCF
                    syncAnimCopyReanimRoots(exactCF, mRoot)
                    notify("Side-by-Side", "Snapped to " .. sideMode:upper() .. " of " .. TPlayer.DisplayName)
                end
            end
        end)
        return true
    end

    function AnimCopySys:CopyTargetAnimatePack(targetPlr)
        local TPlayer = resolveAnimCopyTarget(targetPlr)
        if not TPlayer then
            notify("Anim Copy", "No target player found to steal animation pack!")
            return false
        end
        local tChar = findPlayerCharacterAnywhere(TPlayer)
        if not tChar then
            notify("Anim Copy", "Target character not streamed in yet!")
            return false
        end
        local tAnimate = tChar:FindFirstChild("Animate")
        local myChar = LP.Character
        local myAnimate = myChar and myChar:FindFirstChild("Animate")
        if not tAnimate or not myAnimate then
            notify("Anim Copy", "Animate script not found on character!")
            return false
        end
        local copiedCount = 0
        for _, tVal in ipairs(tAnimate:GetChildren()) do
            local myVal = myAnimate:FindFirstChild(tVal.Name)
            if myVal then
                for _, tAnim in ipairs(tVal:GetChildren()) do
                    if tAnim:IsA("Animation") and tAnim.AnimationId ~= "" then
                        local myAnim = myVal:FindFirstChild(tAnim.Name) or myVal:FindFirstChildOfClass("Animation")
                        if myAnim and myAnim:IsA("Animation") then
                            myAnim.AnimationId = tAnim.AnimationId
                            copiedCount = copiedCount + 1
                        end
                    end
                end
            end
        end
        local myHum = myChar:FindFirstChildOfClass("Humanoid")
        if myHum then
            stopDefaultTracks(myChar)
            pcall(function() myHum:ChangeState(Enum.HumanoidStateType.Landed) end)
        end
        notify("Pack Copied", "Copied " .. tostring(copiedCount) .. " Animation Pack tracks from " .. TPlayer.DisplayName)
        return true
    end

    function AnimCopySys:RestoreSavedMotorC0()
        if self.savedOrigMotorC0 then
            for m, origC0 in pairs(self.savedOrigMotorC0) do
                if m and m.Parent then
                    pcall(function() m.C0 = origC0 end)
                end
                self.savedOrigMotorC0[m] = nil
            end
        end
    end

    -- Twin Outfit Morph & Restore (extracted verbatim from Animation Copy tab)
    local function cloneAndWeldAccessoryToChar(srcAcc, destChar, srcCharRef)
        if not (srcAcc and destChar) then return end
        local okCl, accClone = pcall(function() return srcAcc:Clone() end)
        if not okCl or not accClone then return end
        local handle = accClone:FindFirstChild("Handle") or accClone:FindFirstChildWhichIsA("BasePart")
        for _, desc in ipairs(accClone:GetDescendants()) do
            if desc:IsA("JointInstance") or desc:IsA("WeldConstraint") or desc:IsA("RigidConstraint") or desc:IsA("WrapLayer") then
                pcall(function() desc:Destroy() end)
            elseif desc:IsA("BasePart") then
                desc.CanCollide = false
                desc.CanTouch = false
                desc.CanQuery = false
                desc.Massless = true
                desc.Anchored = false
            end
        end
        accClone.Parent = destChar
        if handle and handle:IsA("BasePart") then
            local handleAtt = handle:FindFirstChildOfClass("Attachment")
            local charAtt = nil
            if handleAtt then
                for _, d in ipairs(destChar:GetDescendants()) do
                    if d:IsA("Attachment") and d.Name == handleAtt.Name and not d:IsDescendantOf(accClone) then
                        charAtt = d
                        break
                    end
                end
            end
            local targetLimb = (charAtt and charAtt.Parent and charAtt.Parent:IsA("BasePart") and charAtt.Parent)
                or destChar:FindFirstChild("Head")
                or destChar:FindFirstChild("UpperTorso")
                or destChar:FindFirstChild("Torso")
                or destChar:FindFirstChild("HumanoidRootPart")
            if targetLimb and targetLimb:IsA("BasePart") then
                local c0 = handleAtt and handleAtt.CFrame or CFrame.identity
                local c1 = charAtt and charAtt.CFrame or CFrame.new(0, 0.5, 0)
                if not charAtt and srcCharRef then
                    local srcHandle = srcAcc:FindFirstChild("Handle")
                    local srcLimb = srcCharRef:FindFirstChild(targetLimb.Name) or srcCharRef:FindFirstChild("Head")
                    if srcHandle and srcLimb and srcHandle:IsA("BasePart") and srcLimb:IsA("BasePart") then
                        c0 = CFrame.identity
                        c1 = srcLimb.CFrame:ToObjectSpace(srcHandle.CFrame)
                    end
                end
                handle.CFrame = targetLimb.CFrame * c1 * c0:Inverse()
                local aw = Instance.new("Weld")
                aw.Name = "AccessoryWeld"
                aw.Part0 = handle
                aw.Part1 = targetLimb
                aw.C0 = c0
                aw.C1 = c1
                aw.Parent = handle
            end
        end
    end
    AnimCopySys.cloneAndWeldAccessoryToChar = cloneAndWeldAccessoryToChar

    function AnimCopySys:MorphTwinOutfit(targetPlr)
        local tgt = resolveAnimCopyTarget(targetPlr)
        local myChar = LP.Character
        local tChar = tgt and findPlayerCharacterAnywhere(tgt)
        if not tgt or not tChar or not myChar then
            notify("Outfit Morph", "Target character not streamed in yet!")
            return false
        end
        pcall(function()
            if not self.savedOutfitChar or self.savedOutfitChar ~= myChar then
                self.savedOutfitChar = myChar
                self.savedOutfitItems = {}
                for _, v in ipairs(myChar:GetChildren()) do
                    if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") or v:IsA("CharacterMesh") then
                        local okS, savedCl = pcall(function() return v:Clone() end)
                        if okS and savedCl then
                            table.insert(self.savedOutfitItems, savedCl)
                        end
                    end
                end
                local mh = myChar:FindFirstChild("Head")
                local mf = mh and mh:FindFirstChildOfClass("Decal")
                self.savedFaceTexture = mf and mf.Texture or nil
            end
            for _, v in ipairs(myChar:GetChildren()) do
                if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") or v:IsA("CharacterMesh") then
                    pcall(function() v:Destroy() end)
                end
            end
            for _, v in ipairs(tChar:GetChildren()) do
                if v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") or v:IsA("CharacterMesh") then
                    pcall(function() v:Clone().Parent = myChar end)
                elseif v:IsA("Accessory") then
                    cloneAndWeldAccessoryToChar(v, myChar, tChar)
                end
            end
            local myHead = myChar:FindFirstChild("Head")
            local tHead = tChar:FindFirstChild("Head")
            if myHead and tHead then
                local myFace = myHead:FindFirstChildOfClass("Decal")
                local tFace = tHead:FindFirstChildOfClass("Decal")
                if myFace and tFace then myFace.Texture = tFace.Texture end
            end
        end)
        notify("Twin Morph", "Cloned @" .. tgt.Name .. "'s avatar outfit & accessories!")
        return true
    end

    function AnimCopySys:RestoreOriginalOutfit()
        local myChar = LP.Character
        if not myChar or self.savedOutfitChar ~= myChar or not self.savedOutfitItems then
            notify("Outfit Restore", "Your original avatar outfit is already active!")
            return false
        end
        pcall(function()
            for _, v in ipairs(myChar:GetChildren()) do
                if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") or v:IsA("CharacterMesh") then
                    pcall(function() v:Destroy() end)
                end
            end
            for _, savedItem in ipairs(self.savedOutfitItems) do
                if savedItem then
                    if savedItem:IsA("Accessory") then
                        cloneAndWeldAccessoryToChar(savedItem, myChar, nil)
                    else
                        pcall(function() savedItem:Clone().Parent = myChar end)
                    end
                end
            end
            local myHead = myChar:FindFirstChild("Head")
            local myFace = myHead and myHead:FindFirstChildOfClass("Decal")
            if myFace and self.savedFaceTexture then
                myFace.Texture = self.savedFaceTexture
            end
        end)
        notify("Outfit Restored", "Restored your original avatar outfit & accessories!")
        return true
    end

    function AnimCopySys:Stop(skipSafeReturn)
        if not self.active and not self.hbConn and not self.stepConn and not self.renderConn then return end
        self.active = false
        self.target = nil
        self.currentLockCF = nil
        pcall(function() RunService:UnbindFromRenderStep("CocoAnimCopyZeroDelayPreCam") end)
        pcall(function() RunService:UnbindFromRenderStep("CocoAnimCopyZeroDelayLock") end)
        if self.animPlayedConn then pcall(function() self.animPlayedConn:Disconnect() end); self.animPlayedConn = nil end
        self.hookedAnimator = nil
        if self.renderConn then self.renderConn:Disconnect(); self.renderConn = nil end
        if self.stepConn then self.stepConn:Disconnect(); self.stepConn = nil end
        if self.hbConn then self.hbConn:Disconnect(); self.hbConn = nil end
        if self.descConn then self.descConn:Disconnect(); self.descConn = nil end
        clearMirroredTracks(0)
        self:RestoreSavedMotorC0()
        self.lastTargetAvailable = 0
        self.boundCharacter = nil
        pcall(function() LP.ReplicationFocus = nil end)

        local myChar = LP.Character
        local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChildWhichIsA("BasePart"))
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        if myRoot and sethiddenproperty then
            pcall(function() sethiddenproperty(myRoot, "PhysicsRepRootPart", nil) end)
            pcall(function() sethiddenproperty(myRoot, "PhysicsRepRootRef", nil) end)
        end
        if myChar then
            for _, d in ipairs(myChar:GetDescendants()) do
                if d:IsA("BasePart") then
                    d.Massless = false
                    d.CanQuery = true
                    d.CanTouch = true
                    if d.Name == "HumanoidRootPart" or d.Name == "Torso" or d.Name == "UpperTorso" or d.Name == "LowerTorso" or d.Name == "Head" then
                        d.CanCollide = true
                    end
                elseif d:IsA("Motor6D") then
                    pcall(function() d.Transform = CFrame.identity end)
                end
            end
            restoreAnimate(myChar)
        end
        if myHum and myHum.Health > 0 then
            pcall(function()
                myHum.PlatformStand = false
                myHum.Sit = false
                myHum.AutoRotate = true
                myHum:ChangeState(Enum.HumanoidStateType.GettingUp)
                myHum:ChangeState(Enum.HumanoidStateType.Running)
            end)
        end
        if not skipSafeReturn and myChar and myRoot then
            if isSafePlayableCF(myRoot.CFrame) then
                local cleanCF = getFlatYawCFrame(myRoot.CFrame)
                LastKnownSafeCF = cleanCF
                myRoot.AssemblyLinearVelocity = Vector3.zero
                myRoot.AssemblyAngularVelocity = Vector3.zero
                myRoot.CFrame = cleanCF
            else
                safeReturnFromVoid(myChar, self.preCopySafeCF or LastKnownSafeCF)
            end
        end
        pcall(function() end) -- leave FPDH to 4kt anti-void
        if type(self.onStateChanged) == "function" then
            pcall(self.onStateChanged)
        end
    end

    local MotorPairCache = setmetatable({}, { __mode = "k" })
    local function applyCrossRigMotorTransforms(myChar, tChar, myRig, tRig)
        if not myChar or not tChar then return end
        if myRig == tRig then
            local cache = MotorPairCache[tChar]
            if not cache or cache.myChar ~= myChar or (os.clock() - cache.builtAt) > 1.5 then
                local pairsList = {}
                for _, tMotor in ipairs(tChar:GetDescendants()) do
                    if tMotor:IsA("Motor6D") and tMotor.Parent then
                        local myPart = myChar:FindFirstChild(tMotor.Parent.Name)
                        local myMotor = myPart and myPart:FindFirstChild(tMotor.Name)
                        if myMotor and myMotor:IsA("Motor6D") then
                            pairsList[#pairsList + 1] = { src = tMotor, dst = myMotor }
                        end
                    end
                end
                cache = { myChar = myChar, builtAt = os.clock(), pairs = pairsList }
                MotorPairCache[tChar] = cache
            end
            for i = 1, #cache.pairs do
                local pair = cache.pairs[i]
                if pair.src.Parent and pair.dst.Parent then
                    pair.dst.Transform = pair.src.Transform
                end
            end
        elseif myRig == Enum.HumanoidRigType.R15 and tRig == Enum.HumanoidRigType.R6 then
            local tTorso = tChar:FindFirstChild("Torso")
            if not tTorso then return end
            local tNeck = tTorso:FindFirstChild("Neck")
            local tRSh = tTorso:FindFirstChild("Right Shoulder")
            local tLSh = tTorso:FindFirstChild("Left Shoulder")
            local tRHip = tTorso:FindFirstChild("Right Hip")
            local tLHip = tTorso:FindFirstChild("Left Hip")
            local tRootJ = (tChar:FindFirstChild("HumanoidRootPart") and tChar.HumanoidRootPart:FindFirstChild("RootJoint")) or tTorso:FindFirstChild("RootJoint")

            local head = myChar:FindFirstChild("Head")
            local lTorso = myChar:FindFirstChild("LowerTorso")
            local rUArm = myChar:FindFirstChild("RightUpperArm")
            local lUArm = myChar:FindFirstChild("LeftUpperArm")
            local rULeg = myChar:FindFirstChild("RightUpperLeg")
            local lULeg = myChar:FindFirstChild("LeftUpperLeg")

            if tNeck and head and head:FindFirstChild("Neck") then
                pcall(function() head.Neck.Transform = tNeck.Transform end)
            end
            if tRootJ and lTorso and lTorso:FindFirstChild("Root") then
                pcall(function() lTorso.Root.Transform = tRootJ.Transform end)
            end
            if tRSh and rUArm and rUArm:FindFirstChild("RightShoulder") then
                pcall(function() rUArm.RightShoulder.Transform = tRSh.Transform end)
            end
            if tLSh and lUArm and lUArm:FindFirstChild("LeftShoulder") then
                pcall(function() lUArm.LeftShoulder.Transform = tLSh.Transform end)
            end
            if tRHip and rULeg and rULeg:FindFirstChild("RightHip") then
                pcall(function() rULeg.RightHip.Transform = tRHip.Transform end)
            end
            if tLHip and lULeg and lULeg:FindFirstChild("LeftHip") then
                pcall(function() lULeg.LeftHip.Transform = tLHip.Transform end)
            end
        elseif myRig == Enum.HumanoidRigType.R6 and tRig == Enum.HumanoidRigType.R15 then
            local myTorso = myChar:FindFirstChild("Torso")
            if not myTorso then return end
            local head = tChar:FindFirstChild("Head")
            local uTorso = tChar:FindFirstChild("UpperTorso")
            local lTorso = tChar:FindFirstChild("LowerTorso")
            local rUArm = tChar:FindFirstChild("RightUpperArm")
            local rLArm = tChar:FindFirstChild("RightLowerArm")
            local lUArm = tChar:FindFirstChild("LeftUpperArm")
            local lLArm = tChar:FindFirstChild("LeftLowerArm")
            local rULeg = tChar:FindFirstChild("RightUpperLeg")
            local rLLeg = tChar:FindFirstChild("RightLowerLeg")
            local lULeg = tChar:FindFirstChild("LeftUpperLeg")
            local lLLeg = tChar:FindFirstChild("LeftLowerLeg")

            if head and head:FindFirstChild("Neck") and myTorso:FindFirstChild("Neck") then
                pcall(function() myTorso.Neck.Transform = head.Neck.Transform end)
            end
            local myRootJ = (myChar:FindFirstChild("HumanoidRootPart") and myChar.HumanoidRootPart:FindFirstChild("RootJoint")) or myTorso:FindFirstChild("RootJoint")
            if lTorso and lTorso:FindFirstChild("Root") and myRootJ then
                local wTf = (uTorso and uTorso:FindFirstChild("Waist") and uTorso.Waist.Transform) or CFrame.identity
                pcall(function() myRootJ.Transform = lTorso.Root.Transform * wTf end)
            end
            if rUArm and rUArm:FindFirstChild("RightShoulder") and myTorso:FindFirstChild("Right Shoulder") then
                local elb = (rLArm and rLArm:FindFirstChild("RightElbow") and rLArm.RightElbow.Transform) or CFrame.identity
                pcall(function() myTorso["Right Shoulder"].Transform = rUArm.RightShoulder.Transform * elb end)
            end
            if lUArm and lUArm:FindFirstChild("LeftShoulder") and myTorso:FindFirstChild("Left Shoulder") then
                local elb = (lLArm and lLArm:FindFirstChild("LeftElbow") and lLArm.LeftElbow.Transform) or CFrame.identity
                pcall(function() myTorso["Left Shoulder"].Transform = lUArm.LeftShoulder.Transform * elb end)
            end
            if rULeg and rULeg:FindFirstChild("RightHip") and myTorso:FindFirstChild("Right Hip") then
                local kn = (rLLeg and rLLeg:FindFirstChild("RightKnee") and rLLeg.RightKnee.Transform) or CFrame.identity
                pcall(function() myTorso["Right Hip"].Transform = rULeg.RightHip.Transform * kn end)
            end
            if lULeg and lULeg:FindFirstChild("LeftHip") and myTorso:FindFirstChild("Left Hip") then
                local kn = (lLLeg and lLLeg:FindFirstChild("LeftKnee") and lLLeg.LeftKnee.Transform) or CFrame.identity
                pcall(function() myTorso["Left Hip"].Transform = lULeg.LeftHip.Transform * kn end)
            end
        end
    end

    local function syncTargetAnimationTracksNow(self, c, hum, tc, th)
        if not self.active or not c or not hum or not tc or not th then return false end
        local tAnimator = th:FindFirstChildOfClass("Animator") or tc:FindFirstChildWhichIsA("Animator", true)
        local myAnimator = hum:FindFirstChildOfClass("Animator")
        if not myAnimator then
            pcall(function() myAnimator = Instance.new("Animator"); myAnimator.Parent = hum end)
        end
        if not myAnimator then return false end

        if tAnimator and self.hookedAnimator ~= tAnimator then
            if self.animPlayedConn then pcall(function() self.animPlayedConn:Disconnect() end); self.animPlayedConn = nil end
            self.hookedAnimator = tAnimator
            pcall(function()
                self.animPlayedConn = tAnimator.AnimationPlayed:Connect(function()
                    if not self.active then return end
                    local curC = LP.Character
                    local curH = curC and curC:FindFirstChildOfClass("Humanoid")
                    local curTC = self.target and findPlayerCharacterAnywhere(self.target)
                    local curTH = curTC and curTC:FindFirstChildOfClass("Humanoid")
                    if curC and curH and curTC and curTH then
                        syncTargetAnimationTracksNow(self, curC, curH, curTC, curTH)
                    end
                end)
            end)
        end

        local okTracks, tTracks = false, nil
        if tAnimator then
            okTracks, tTracks = pcall(function() return tAnimator:GetPlayingAnimationTracks() end)
        end

        local now = os.clock()
        local speedMult = math.clamp(self.copySpeedMult or 1.0, 0.2, 6.0)
        local timeOffset = (self.timeOffsetSec or 0.0) + (self.pingCompensate and (getPingSeconds() * 0.5) or 0.0)
        local syncTol = self.syncTolerance or 0.015

        if not okTracks or not tTracks or #tTracks == 0 then
            for sourceTrack, entry in pairs(self.mirroredTracks) do
                pcall(function() if entry.track then entry.track:Stop(0); entry.track:Destroy() end end)
                self.mirroredTracks[sourceTrack] = nil
            end
            return true
        end

        local seenTracks = {}
        local anyTrackStillLoading = false

        for i = 1, #tTracks do
            local trTrack = tTracks[i]
            local sourceWeight = trTrack.WeightCurrent or 1
            if trTrack.IsPlaying and sourceWeight > 0.0005 then
                local animObj = trTrack.Animation
                local rawAnimId = animObj and tostring(animObj.AnimationId or "") or ""
                local animId = rawAnimId
                if animId:match("^%d+$") then
                    animId = "rbxassetid://" .. animId
                end

                if animId ~= "" and not (self.failedIds[animId] and self.failedIds[animId] > tick()) then
                    seenTracks[trTrack] = true
                    local entry = self.mirroredTracks[trTrack]
                    if not entry or not entry.track or not entry.track.IsPlaying or entry.animId ~= animId then
                        if entry and entry.track then
                            pcall(function() entry.track:Stop(0); entry.track:Destroy() end)
                        end
                        entry = nil
                        pcall(function()
                            local cachedAnim = self.animObjCache[animId]
                            if not cachedAnim or cachedAnim.AnimationId ~= animId then
                                cachedAnim = Instance.new("Animation")
                                cachedAnim.AnimationId = animId
                                self.animObjCache[animId] = cachedAnim
                            end
                            local loaded = myAnimator:LoadAnimation(cachedAnim)
                            loaded.Priority = trTrack.Priority
                            loaded.Looped = trTrack.Looped
                            local sourceSpeed = trTrack.Speed or 1
                            local sourceTime = (trTrack.TimePosition or 0) + timeOffset
                            local clampedW = math.clamp(sourceWeight, 0.01, 1)
                            loaded:Play(0, clampedW, sourceSpeed * speedMult)
                            loaded:AdjustWeight(clampedW, 0)
                            local lenReady = (loaded.Length and loaded.Length > 0) or false
                            if lenReady then
                                local targetPos = loaded.Looped and (sourceTime % loaded.Length) or math.clamp(sourceTime, 0, loaded.Length)
                                loaded.TimePosition = math.max(0, targetPos)
                            else
                                anyTrackStillLoading = true
                            end
                            entry = {
                                track = loaded,
                                anim = cachedAnim,
                                animId = animId,
                                lastSeen = now,
                                lastTimeSync = now,
                                lastWeight = clampedW,
                                lastAppliedSpeed = sourceSpeed * speedMult,
                                lengthReady = lenReady,
                            }
                            self.mirroredTracks[trTrack] = entry
                            self.failedIds[animId] = nil
                        end)
                        if not entry then
                            self.failedIds[animId] = tick() + 8
                            anyTrackStillLoading = true
                        end
                    end

                    if entry and entry.track then
                        local sourceSpeed = trTrack.Speed or 1
                        local sourceTime = (trTrack.TimePosition or 0) + timeOffset
                        entry.track.Looped = trTrack.Looped
                        entry.track.Priority = trTrack.Priority
                        entry.lastSeen = now

                        local desiredSpeed = sourceSpeed * speedMult
                        if not entry.lastAppliedSpeed or math.abs(entry.lastAppliedSpeed - desiredSpeed) > 0.01 then
                            entry.track:AdjustSpeed(desiredSpeed)
                            entry.lastAppliedSpeed = desiredSpeed
                        end

                        local desiredWeight = math.clamp(sourceWeight, 0.01, 1)
                        if not entry.lastWeight or math.abs(entry.lastWeight - desiredWeight) > 0.015 then
                            entry.track:AdjustWeight(desiredWeight, 0)
                            entry.lastWeight = desiredWeight
                        end

                        local trackLen = entry.track.Length or 0
                        if trackLen > 0 then
                            local targetPos = entry.track.Looped and (sourceTime % trackLen) or math.clamp(sourceTime, 0, trackLen)
                            if not entry.lengthReady then
                                entry.lengthReady = true
                                entry.track.TimePosition = targetPos
                            else
                                local diff = math.abs(entry.track.TimePosition - targetPos)
                                if entry.track.Looped and trackLen > 0.1 then
                                    diff = math.min(diff, math.abs(trackLen - diff))
                                end
                                if diff > syncTol then
                                    entry.track.TimePosition = targetPos
                                end
                            end
                        else
                            anyTrackStillLoading = true
                        end
                    end
                end
            end
        end

        for sourceTrack, entry in pairs(self.mirroredTracks) do
            if not seenTracks[sourceTrack] then
                pcall(function() if entry.track then entry.track:Stop(0); entry.track:Destroy() end end)
                self.mirroredTracks[sourceTrack] = nil
            end
        end

        return anyTrackStillLoading
    end

    function AnimCopySys:Start(targetPlr)
        local TPlayer = resolveAnimCopyTarget(targetPlr)
        if not TPlayer or TPlayer.Parent ~= Players then
            notify("Anim Copy", "No target player found to copy animations!")
            return false
        end

        local myChar = LP.Character
        local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChildWhichIsA("BasePart"))
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        if not myChar or not myRoot or not myHum or not isLocalCharAliveOrReanimated(myChar, myHum) then
            notify("Anim Copy", "Character not ready to copy animations!")
            return false
        end

        -- Fast 0.00ms Target Hot-Swap if already active
        if self.active and self.boundCharacter == myChar and self.hbConn and self.renderConn and self.stepConn then
            clearMirroredTracks(0)
            self.failedIds = {}
            self.hookedAnimator = nil
            if self.animPlayedConn then pcall(function() self.animPlayedConn:Disconnect() end); self.animPlayedConn = nil end
            self.target = TPlayer
            SelectedTargetPlayer = TPlayer
            local fastTC = findPlayerCharacterAnywhere(TPlayer)
            local fastTR = fastTC and pickTargetRef(fastTC, "root")
            local fastTH = fastTC and fastTC:FindFirstChildOfClass("Humanoid")
            if self.sideMode ~= "free" and fastTR and fastTR.Parent then
                local initCF = computeExactSideBySideCF(fastTR, myHum, fastTH, self.sideMode, self.sideDistance or 3.2)
                if initCF then
                    self.currentLockCF = initCF
                    myRoot.Anchored = false
                    myRoot.CFrame = initCF
                    myRoot.AssemblyLinearVelocity = fastTR.AssemblyLinearVelocity
                    myRoot.AssemblyAngularVelocity = Vector3.zero
                    pcall(function() LP.ReplicationFocus = fastTR end)
                    if sethiddenproperty then
                        pcall(function()
                            sethiddenproperty(myRoot, "PhysicsRepRootPart", fastTR)
                            if InstanceHandleNew then
                                sethiddenproperty(myRoot, "PhysicsRepRootRef", InstanceHandleNew(fastTR))
                            end
                            sethiddenproperty(myRoot, "NetworkIsSleeping", false)
                        end)
                    end
                    syncAnimCopyReanimRoots(initCF, myRoot)
                end
            end
            if fastTC and fastTH then
                pcall(function()
                    local needBridge = syncTargetAnimationTracksNow(self, myChar, myHum, fastTC, fastTH)
                    if self.syncMotorTransforms or needBridge or myHum.RigType ~= fastTH.RigType then
                        applyCrossRigMotorTransforms(myChar, fastTC, myHum.RigType, fastTH.RigType)
                    end
                end)
            end
            if type(self.onStateChanged) == "function" then pcall(self.onStateChanged) end
            return true, TPlayer
        end

        self:Stop(true)

        -- kill every running animation first so the copy starts clean (no choppy overlap)
        do
            local preChar = LP.Character
            if preChar then
                killAnimate(preChar)
                for _ = 1, 2 do
                    stopDefaultTracks(preChar)
                    RunService.Heartbeat:Wait()
                end
            end
        end

        RescueGeneration = RescueGeneration + 1
        pcall(function() end) -- anim-copy FPDH void-immune removed; 4kt anti-void only
        self.preCopySafeCF = isSafePlayableCF(myRoot.CFrame) and myRoot.CFrame or LastKnownSafeCF or findFallbackSafeCF()

        clearMirroredTracks(0)
        self.failedIds = {}
        self.lastTargetAvailable = os.clock()
        self.boundCharacter = myChar
        self.clock = 0
        self.missingFrames = 0
        self.lastStreamReq = 0
        self.active = true
        self.target = TPlayer
        SelectedTargetPlayer = TPlayer

        breakAllSeatsAndExternalJoints(myChar, myHum, myRoot)
        killAnimate(myChar)

        local copyCachedParts = {}
        for _, part in ipairs(myChar:GetDescendants()) do
            if part:IsA("BasePart") then
                copyCachedParts[#copyCachedParts + 1] = part
                part.CanCollide = false
                part.CanTouch = false
                part.CanQuery = false
                part.Massless = true
                part.Anchored = false
            elseif part:IsA("SeatWeld") or part.Name == "SeatWeld" then
                pcall(function() part:Destroy() end)
            end
        end

        self.descConn = myChar.DescendantAdded:Connect(function(v)
            if not self.active then return end
            if v:IsA("BasePart") then
                copyCachedParts[#copyCachedParts + 1] = v
                v.CanCollide = false
                v.CanTouch = false
                v.CanQuery = false
                v.Massless = true
                v.Anchored = false
            elseif v:IsA("Tool") then
                for _, tp in ipairs(v:GetDescendants()) do
                    if tp:IsA("BasePart") then
                        copyCachedParts[#copyCachedParts + 1] = tp
                        tp.CanCollide = false
                        tp.CanTouch = false
                        tp.CanQuery = false
                        tp.Massless = true
                        tp.Anchored = false
                    end
                end
            elseif v:IsA("SeatWeld") or v.Name == "SeatWeld" then
                pcall(function() v:Destroy() end)
            end
        end)

        local function applyCopyPhaseNoclip()
            for i = 1, #copyCachedParts do
                local v = copyCachedParts[i]
                if v and v.Parent then
                    if v.CanCollide then v.CanCollide = false end
                    if v.CanTouch then v.CanTouch = false end
                    if v.CanQuery then v.CanQuery = false end
                    if not v.Massless then v.Massless = true end
                    if v.Anchored then v.Anchored = false end
                end
            end
            if myHum and myHum.Sit then
                pcall(function() myHum.Sit = false end)
            end
        end
        applyCopyPhaseNoclip()

        local function stepAnimCopyZeroDelayWeldCF()
            if not self.active or self.sideMode == "free" then return end
            local c = LP.Character
            local root = c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart"))
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            if not c or not root or not hum then return end
            local tc = self.target and findPlayerCharacterAnywhere(self.target)
            local tr = tc and pickTargetRef(tc, "root")
            local th = tc and tc:FindFirstChildOfClass("Humanoid")
            local isCopyReanim = (tc and isCharacterNetlessReanimated(tc)) or (findTargetReanimModel(self.target) ~= nil)
            if not tc or not tr or not tr.Parent or (not isCopyReanim and (not th or th.Health <= 0)) then return end
            local tVel = tr.AssemblyLinearVelocity
            if isLethalVoidCF(tr.CFrame, tVel) then return end
            local desiredCF = computeExactSideBySideCF(tr, hum, th, self.sideMode, self.sideDistance or 3.2)
            if desiredCF then
                self.currentLockCF = desiredCF
                root.Anchored = false
                root.CFrame = desiredCF
                local microWake = Vector3.new(0, math.sin((self.clock or 0) * 24) * 0.03, 0)
                root.AssemblyLinearVelocity = (tVel.Magnitude < 350 and (tVel * 0.85) or Vector3.zero) + microWake
                root.AssemblyAngularVelocity = Vector3.zero
                syncAnimCopyReanimRoots(desiredCF, root)
                pcall(function() LP.ReplicationFocus = tr end)
                if sethiddenproperty then
                    pcall(function()
                        sethiddenproperty(root, "PhysicsRepRootPart", tr)
                        if InstanceHandleNew then
                            sethiddenproperty(root, "PhysicsRepRootRef", InstanceHandleNew(tr))
                        end
                        sethiddenproperty(root, "NetworkIsSleeping", false)
                    end)
                end
            end
        end

        -- Frame-0 Immediate CFrame Lock
        local tChar = findPlayerCharacterAnywhere(TPlayer)
        local tRoot = tChar and pickTargetRef(tChar, "root")
        local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
        if self.sideMode ~= "free" then
            if tRoot and tRoot.Parent then
                local initialCF = computeExactSideBySideCF(tRoot, myHum, tHum, self.sideMode, self.sideDistance or 3.2)
                if initialCF then
                    self.currentLockCF = initialCF
                    LastKnownSafeCF = initialCF
                    myRoot.Anchored = false
                    myRoot.CFrame = initialCF
                    myRoot.AssemblyLinearVelocity = tRoot.AssemblyLinearVelocity
                    myRoot.AssemblyAngularVelocity = Vector3.zero
                    pcall(function() LP.ReplicationFocus = tRoot end)
                    if sethiddenproperty then
                        pcall(function()
                            sethiddenproperty(myRoot, "PhysicsRepRootPart", tRoot)
                            if InstanceHandleNew then
                                sethiddenproperty(myRoot, "PhysicsRepRootRef", InstanceHandleNew(tRoot))
                            end
                            sethiddenproperty(myRoot, "NetworkIsSleeping", false)
                        end)
                    end
                    syncAnimCopyReanimRoots(initialCF, myRoot)
                end
            else
                task.spawn(function()
                    local dist = self.sideDistance or 3.2
                    local sideOffset = (self.sideMode == "left") and CFrame.new(-dist, 0, 0)
                        or (self.sideMode == "front" and (CFrame.new(0, 0, -dist) * CFrame.Angles(0, math.pi, 0)))
                        or (self.sideMode == "back" and CFrame.new(0, 0, dist))
                        or (self.sideMode == "weld" and CFrame.new(0, 0, 0))
                        or (self.sideMode == "above" and CFrame.new(0, dist + 1.0, 0))
                        or CFrame.new(dist, 0, 0)
                    streamAndTeleportToTarget(TPlayer, "root", 1.8, sideOffset)
                    if self.active then
                        stepAnimCopyZeroDelayWeldCF()
                    end
                end)
            end
        end

        if tChar and tHum then
            pcall(function()
                local needBridge = syncTargetAnimationTracksNow(self, myChar, myHum, tChar, tHum)
                if self.syncMotorTransforms or needBridge or myHum.RigType ~= tHum.RigType then
                    applyCrossRigMotorTransforms(myChar, tChar, myHum.RigType, tHum.RigType)
                end
            end)
        end

        pcall(function()
            RunService:BindToRenderStep("CocoAnimCopyZeroDelayPreCam", Enum.RenderPriority.Camera.Value - 1, stepAnimCopyZeroDelayWeldCF)
            RunService:BindToRenderStep("CocoAnimCopyZeroDelayLock", Enum.RenderPriority.Character.Value + 1, stepAnimCopyZeroDelayWeldCF)
        end)

        -- Pass 1: RenderStepped Visual Lock & Pre-Animator Track Sync
        self.renderConn = RunService.RenderStepped:Connect(function()
            if not self.active then return end
            local c = LP.Character
            local root = c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart"))
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            if not c or not root or not hum then return end

            local tc = self.target and findPlayerCharacterAnywhere(self.target)
            local tr = tc and pickTargetRef(tc, "root")
            local th = tc and tc:FindFirstChildOfClass("Humanoid")
            local isCopyReanim = (tc and isCharacterNetlessReanimated(tc)) or (findTargetReanimModel(self.target) ~= nil)
            if not tc or not tr or not tr.Parent or (not isCopyReanim and (not th or th.Health <= 0)) then return end

            if self.sideMode ~= "free" and not isLethalVoidCF(tr.CFrame, tr.AssemblyLinearVelocity) then
                local desiredCF = computeExactSideBySideCF(tr, hum, th, self.sideMode, self.sideDistance or 3.2)
                if desiredCF then
                    self.currentLockCF = desiredCF
                    root.CFrame = desiredCF
                    syncAnimCopyReanimRoots(desiredCF, root)
                end
            end
            syncTargetAnimationTracksNow(self, c, hum, tc, th)
        end)

        -- Pass 2: Stepped Phase Noclip, Physics Lock & Real-Time Motor6D Pose Bridge
        self.stepConn = RunService.Stepped:Connect(function()
            if not self.active then return end
            applyCopyPhaseNoclip()
            local c = LP.Character
            local root = c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart"))
            if self.sideMode ~= "free" and self.currentLockCF and root and root.Parent then
                root.CFrame = self.currentLockCF
                syncAnimCopyReanimRoots(self.currentLockCF, root)
            end
            local tc = self.target and findPlayerCharacterAnywhere(self.target)
            local th = tc and tc:FindFirstChildOfClass("Humanoid")
            local myH = c and c:FindFirstChildOfClass("Humanoid")
            if tc and th and myH then
                if self.syncMotorTransforms or myH.RigType ~= th.RigType then
                    applyCrossRigMotorTransforms(c, tc, myH.RigType, th.RigType)
                else
                    for _, entry in pairs(self.mirroredTracks) do
                        if not entry.lengthReady then
                            applyCrossRigMotorTransforms(c, tc, myH.RigType, th.RigType)
                            break
                        end
                    end
                end
            end
        end)

        -- Pass 3: Heartbeat Omnipresent Lock, Physics Replication & Zero-Delay Animation Sync
        self.hbConn = RunService.Heartbeat:Connect(function(dt)
            if not self.active then return end
            local c = LP.Character
            local root = c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart"))
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            if not c or not root or not hum or not isLocalCharAliveOrReanimated(c, hum) then
                self:Stop(true)
                return
            end

            if not self.target or self.target.Parent ~= Players then
                local leftName = self.target and self.target.Name or "Target"
                self:Stop(false)
                notify("Anim Copy", "Target @" .. leftName .. " left the game — detached safely.")
                return
            end

            local now = os.clock()
            if self.boundCharacter ~= c then
                clearMirroredTracks(0)
                self.boundCharacter = c
                breakAllSeatsAndExternalJoints(c, hum, root)
                killAnimate(c)
            end

            local tc = findPlayerCharacterAnywhere(self.target)
            local tr = tc and pickTargetRef(tc, "root")
            local th = tc and tc:FindFirstChildOfClass("Humanoid")

            local isTargetReanim = (tc and isCharacterNetlessReanimated(tc)) or (findTargetReanimModel(self.target) ~= nil)
            if not tr or not tr.Parent or not isRefPartValid(tr, tc) or (not isTargetReanim and (not th or th.Health <= 0)) then
                if self.sideMode ~= "free" and not (th and th.Health <= 0 and not isTargetReanim) then
                    self.missingFrames = (self.missingFrames or 0) + 1
                    pcall(function() LP.ReplicationFocus = nil end)
                    if sethiddenproperty then
                        pcall(function() sethiddenproperty(root, "PhysicsRepRootPart", nil) end)
                        pcall(function() sethiddenproperty(root, "PhysicsRepRootRef", nil) end)
                    end
                    local hasStreamedParts = (tc and tc:FindFirstChildWhichIsA("BasePart", true) ~= nil)
                    if hasStreamedParts then
                        local holdCF = self.currentLockCF or self.preCopySafeCF
                        if holdCF then
                            root.CFrame = holdCF
                            root.AssemblyLinearVelocity = Vector3.zero
                            root.AssemblyAngularVelocity = Vector3.zero
                            syncAnimCopyReanimRoots(holdCF, root)
                        end
                    else
                        local hiddenCF = getBestTargetCFrame(self.target)
                        if hiddenCF and isValidTargetWorldCF(hiddenCF) then
                            local tNow = tick()
                            if tNow - (self.lastStreamReq or 0) > 0.35 then
                                self.lastStreamReq = tNow
                                ensureStreamFocusAt(hiddenCF)
                                task.spawn(function()
                                    pcall(function() LP:RequestStreamAroundAsync(hiddenCF.Position, 1.5) end)
                                end)
                            end
                            local chaseCF = hiddenCF * CFrame.new(self.sideDistance or 3.2, 0, 0)
                            self.currentLockCF = chaseCF
                            root.CFrame = chaseCF
                            root.AssemblyLinearVelocity = Vector3.zero
                            root.AssemblyAngularVelocity = Vector3.zero
                        end
                    end
                end
                if self.lastTargetAvailable > 0 and now - self.lastTargetAvailable > 1.25 then
                    clearMirroredTracks(0.18)
                end
                return
            end
            self.missingFrames = 0
            self.lastTargetAvailable = now

            local tVel = tr.AssemblyLinearVelocity
            if self.sideMode ~= "free" and isLethalVoidCF(tr.CFrame, tVel) then
                self:Stop(false)
                -- void detach disabled
                return
            end

            local focusPart = tr
            pcall(function() LP.ReplicationFocus = focusPart end)

            PlayerLocationCache[self.target.UserId] = { cf = tr.CFrame, time = tick(), verified = true }
            if not isLethalVoidCF(tr.CFrame, tVel) and math.abs(tVel.Y) < 45 and (not th or th.FloorMaterial ~= Enum.Material.Air) then
                local _, yYaw, _ = tr.CFrame:ToEulerAnglesYXZ()
                self.preCopySafeCF = CFrame.new(tr.Position + Vector3.new(0, 2.5, 0)) * CFrame.Angles(0, yYaw, 0)
                LastKnownSafeCF = self.preCopySafeCF
            end

            local animate = c:FindFirstChild("Animate")
            if animate and not animate.Disabled then
                animate.Disabled = true
                AnimateWasDisabled = true
            end

            local speedMult = math.clamp(self.copySpeedMult or 1.0, 0.2, 6.0)
            self.clock = (self.clock or 0) + (dt * speedMult)

            if self.sideMode ~= "free" then
                local desiredCF = computeExactSideBySideCF(tr, hum, th, self.sideMode, self.sideDistance or 3.2)
                if desiredCF then
                    self.currentLockCF = desiredCF
                    root.Anchored = false
                    root.CFrame = desiredCF
                    syncAnimCopyReanimRoots(desiredCF, root)
                    local microWake = Vector3.new(0, math.sin(self.clock * 24) * 0.03, 0)
                    root.AssemblyLinearVelocity = (tVel.Magnitude < 350 and (tVel * 0.85) or Vector3.zero) + microWake
                    root.AssemblyAngularVelocity = Vector3.zero
                    if sethiddenproperty then
                        pcall(function()
                            sethiddenproperty(root, "PhysicsRepRootPart", focusPart)
                            if InstanceHandleNew then
                                sethiddenproperty(root, "PhysicsRepRootRef", InstanceHandleNew(focusPart))
                            end
                            sethiddenproperty(root, "NetworkIsSleeping", false)
                        end)
                    end
                    pcall(function()
                        if hum.Sit then hum.Sit = false end
                        hum.AutoRotate = false
                    end)
                end
            else
                pcall(function() hum.AutoRotate = true end)
            end

            local needBridge = syncTargetAnimationTracksNow(self, c, hum, tc, th)
            if needBridge or self.syncMotorTransforms or hum.RigType ~= th.RigType then
                applyCrossRigMotorTransforms(c, tc, hum.RigType, th.RigType)
            end
        end)

        if type(self.onStateChanged) == "function" then
            pcall(self.onStateChanged)
        end
        notify("Anim Copy", "Live syncing animations from @" .. TPlayer.Name .. " (" .. self.sideMode:upper() .. ")")
        return true, TPlayer
    end
end)()

_G.AnimCopySys = AnimCopySys

-- COMPACT STANDALONE UI (ALL 13 ANIMATION COPY CONTROLS)
local guiParent = nil
pcall(function() if gethui then guiParent = gethui() end end)
if not guiParent then
    pcall(function() guiParent = game:GetService("CoreGui") end)
end
if not guiParent then
    guiParent = LP:WaitForChild("PlayerGui")
end

local existingGui = guiParent:FindFirstChild("AnimCopyStandaloneUI")
if existingGui then existingGui:Destroy() end

-- hub export
_G["4ktAnimCopy"] = AnimCopySys
_G["4ktAnimCopyReady"] = true
print("[4kt AnimCopy] engine ready")



--[[============================================================================
  PART 3/4 - ANTI-VC BYPASS (anti_vc_bypass.lua, payload lines 9988-10148)
============================================================================]]


-- language: Lua, file: anti_vc_bypass.lua, target: Roblox executor
-- Anti-VC Bypass · extracted from Zen/Eternity VC Bypass (cleaned)
-- Flow: joinVoice → wait unmute → leaveVoice → disable StateChanged hooks → rejoin → swap mic button

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RRS = game:GetService("RobloxReplicatedStorage")

local cloneref_ = (typeof(cloneref) == "function" and cloneref) or function(x) return x end
local clonefunction_ = (typeof(clonefunction) == "function" and clonefunction) or function(f) return f end

local function notify(title, text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title or "Anti-VC",
            Text = text or "",
            Duration = 4,
        })
    end)
    print("[Anti-VC]", title, text)
end

local function findMicButton()
    for _, d in ipairs(CoreGui:GetDescendants()) do
        if d.Name == "toggle_mic_mute" then
            return d, d.Parent
        end
    end
    return nil, nil
end

local function getMicIcon(btn)
    return (btn or error("no mic btn"))
        :WaitForChild("IntegrationIconFrame", 15)
        :WaitForChild("IntegrationIcon", 15)["1"]
end

local MUTED_ICON = "rbxasset://textures/ui/VoiceChat/MicLight/Muted.png"

local function run()
    local VoiceChatService = cloneref_(game:GetService("VoiceChatService"))
    local VoiceChatInternal = cloneref_(game:GetService("VoiceChatInternal"))

    local getconns = clonefunction_(getconnections)
    local stash = Instance.new("Folder")
    stash.Name = "AntiVC_Stash"
    stash.Parent = RRS

    local micBtn, micParent = findMicButton()

    local function isPublishPaused()
        return VoiceChatInternal:IsPublishPaused()
    end

    local function setPublishPaused(paused)
        VoiceChatInternal:PublishPause(paused)
    end

    -- if mic UI missing, join voice first so Roblox creates it
    if not micBtn then
        pcall(function() VoiceChatService:joinVoice() end)
        task.wait(1)
        if micParent then
            micBtn = micParent:WaitForChild("toggle_mic_mute", 15)
        else
            micBtn, micParent = findMicButton()
        end
        if not micBtn then
            error("Mic button not found after joinVoice")
        end
    end

    notify("Anti-VC", "Unmute your mic when prompted, then wait…")

    -- wait until user unmutes (icon no longer Muted)
    repeat
        task.wait(0.5)
        local ok, icon = pcall(getMicIcon, micBtn)
        if not ok or not icon then
            -- mic may have been rebuilt
            micBtn, micParent = findMicButton()
            if not micBtn then
                error("Mic button lost while waiting for unmute")
            end
        else
            if icon.Image ~= MUTED_ICON then
                break
            end
        end
    until false

    -- leave, strip StateChanged listeners, rejoin
    pcall(function() VoiceChatService:leaveVoice() end)
    task.wait(2)

    local okConns, conns = pcall(function()
        return getconns(VoiceChatInternal.StateChanged)
    end)
    if okConns and type(conns) == "table" then
        -- Eternity disables from index 7 upward (skip early internal handlers)
        for i = 7, #conns do
            if conns[i] then
                pcall(function() conns[i]:Disable() end)
            end
        end
    end

    task.wait(2)
    pcall(function() VoiceChatService:joinVoice() end)

    -- re-acquire mic after rejoin
    task.wait(0.5)
    if micParent then
        pcall(function()
            micBtn = micParent:WaitForChild("toggle_mic_mute", 15)
        end)
    end
    if not micBtn or not micBtn.Parent then
        micBtn, micParent = findMicButton()
    end

    if micBtn and micParent then
        -- move original mic into stash, put clone in UI
        local clone = micBtn:Clone()
        micBtn.Parent = stash
        clone.Name = "toggle_mic_mute_new"
        clone.Parent = micParent

        local cloneIcon = getMicIcon(clone)
        local origIcon = getMicIcon(micBtn)

        -- start paused (looks muted)
        setPublishPaused(true)
        cloneIcon.Image = MUTED_ICON

        local hit = clone:WaitForChild("IconHitArea_toggle_mic_mute", 15)
        if hit then
            hit.Activated:Connect(function()
                local nowPaused = not isPublishPaused()
                setPublishPaused(nowPaused)
                if nowPaused then
                    cloneIcon.Image = MUTED_ICON
                else
                    cloneIcon.Image = origIcon.Image
                end
            end)
        end
    end

    notify("Anti-VC", "Active — use the mic button to publish/unpublish")
    getgenv().AntiVCActive = true
    return true
end

local ok, err = pcall(run)
if not ok then
    notify("Anti-VC Error", tostring(err))
    warn("[Anti-VC]", err)
end


--[[============================================================================
  PART 4/4 - VEXRO EMOTE V6 (vexro_emote_v6.lua, payload lines 12662-19406)
============================================================================]]


--Made by Zyrovell Roblox:Oyuncu15q Discord:_ege.
-- Vexro Emote V6 - Emotes / Animations / Playlists / Friends / Settings
-- OPEN SOURCE FOREVER!
--
-- Architecture: Luau allows at most 200 local variables per function.
-- State and functions are stored in the shared V table to stay within that limit.
-- Only a few local variables remain at the top level.

pcall(function()
	local b = game:GetService("Lighting"):FindFirstChild("VexroGlassBlur")
	if b then b:Destroy() end
end)
pcall(function()
	local f = workspace:FindFirstChild("VexroGlassBlurFolder")
	if f then f:Destroy() end
end)

local _genv = (type(getgenv) == "function") and getgenv or function() return {} end
if _genv().VexroEmotesCleanup then
	pcall(_genv().VexroEmotesCleanup, true) -- the old copy's own errors cannot be reported here: V does not exist yet
	_genv().VexroEmotesCleanup = nil
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui", 10)
if not playerGui then return end

local V = {
	conns = {}, -- All connections tracked for cleanup
	Emotes = {}, -- Ordered catalog
	EmotesById = {},
	AnimationPacks = {},
	Favorites = {}, -- {id,...}
	FavSet = {},
	Recent = {}, -- {id,...}, newest first
	Keybinds = {}, -- ["emoteId"] = {name=, key=} | OpenMenu/CancelEmote = "L"/"X"
	KeyToEmote = {}, -- KeyCode.Name -> emoteId
	Playlists = {},
	Friends = {friends = {}, incoming = {}, outgoing = {}, serverPlayers = {}},
	Settings = {
		theme = "Dark", speed = 1, notifications = true, loopEmote = true, language = nil,
		copyEmoteEnabled = false, stopOnWalk = true, showHUD = true, syncEmote = true,
	},
	state = {tab = "emotes", filter = "all", query = "", page = 1, syncPartner = nil, paused = false, current = nil},
	isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled,
}

local function track(conn)
	V.conns[#V.conns + 1] = conn
	return conn
end
V.track = track

-- ===============================================================
-- CORE HELPERS (error reporting, waiting without polling)
-- ===============================================================
-- Recent failures are kept instead of being swallowed. Set getgenv().VexroDebug = true to print them as they happen;
-- getgenv().VexroErrors() lists them.
V.errors = {}
local MAX_ERRORS = 50
function V.ReportError(label, err)
	local entry = string.format("[%s] %s: %s", os.date("%H:%M:%S"), tostring(label), tostring(err))
	V.errors[#V.errors + 1] = entry
	if #V.errors > MAX_ERRORS then table.remove(V.errors, 1) end
	if _genv().VexroDebug then warn("[Vexro] " .. entry) end
end
_genv().VexroErrors = function() return table.clone(V.errors) end

-- pcall that records the failure. Returns the same values as pcall.
function V.Try(label, fn, ...)
	local result = table.pack(pcall(fn, ...))
	if not result[1] then V.ReportError(label, result[2]) end
	return table.unpack(result, 1, result.n)
end

-- A one-shot gate: threads wait on it until it opens (or a timeout passes). Opening wakes every waiter.
function V.Gate()
	local gate = {open = false, waiting = {}}
	function gate.Open()
		if gate.open then return end
		gate.open = true
		local waiting = gate.waiting
		gate.waiting = {}
		for _, thread in ipairs(waiting) do
			if coroutine.status(thread) == "suspended" then task.spawn(thread) end
		end
	end
	-- Returns true when the gate opened, false on timeout.
	function gate.Wait(timeout)
		if gate.open then return true end
		local thread = coroutine.running()
		gate.waiting[#gate.waiting + 1] = thread
		local timer = timeout and task.delay(timeout, function()
			local index = table.find(gate.waiting, thread)
			if index then
				table.remove(gate.waiting, index)
				task.spawn(thread)
			end
		end)
		coroutine.yield()
		if timer then pcall(task.cancel, timer) end
		return gate.open
	end
	return gate
end

-- Runs the functions in parallel and returns when all have finished, failed, or the timeout passed.
function V.RunAll(label, fns, timeout)
	local gate = V.Gate()
	local left = #fns
	if left == 0 then return true end
	for _, fn in ipairs(fns) do
		task.spawn(function()
			V.Try(label, fn)
			left -= 1
			if left == 0 then gate.Open() end
		end)
	end
	return gate.Wait(timeout)
end

-- Layout of the desktop menu (pixels before UI scaling).
V.Layout = {
	windowWidth = 980, windowHeight = 740, -- main window
	sideWidth = 280, previewHeight = 590, -- character preview panel next to the window
	panelGap = 16, -- gap between the window and the side panels
	screenMarginX = 24, screenMarginY = 28, -- free space kept around the window
}

-- Roblox image assets used by the interface.
V.Assets = {
	copyEmote = "77508802666652", loop = "75357771914987", chat = "119230387670687", globe = "128613818761320",
}

-- ===============================================================
-- SECURITY
-- ===============================================================
-- The server can ask this copy to stop (for example a modified or blocked client). It only stops Vexro itself:
-- the client never kicks the player or shuts the game down on a server's word, so a compromised API cannot
-- end other people's sessions.
function V.EnforceKillAndKick(reason)
	reason = reason or "Please Use Original Vexro Emote"
	if _genv().VexroKicked then return end
	_genv().VexroKicked = true
	V.ReportError("kill", reason)
	V.Try("kill.cleanup", function()
		if V.Cleanup then V.Cleanup() end
	end)
	_genv().VexroSessionToken = nil
	V.Try("kill.ui", function()
		local g = playerGui:FindFirstChild("VexroEmotes")
		if g then g:Destroy() end
		local b = game:GetService("Lighting"):FindFirstChild("VexroGlassBlur")
		if b then b:Destroy() end
		local f = workspace:FindFirstChild("VexroGlassBlurFolder")
		if f then f:Destroy() end
	end)
	warn("[Vexro] " .. tostring(reason))
	error(reason, 0)
end

-- ===============================================================
-- NETWORK (HTTP)
-- ===============================================================
local BASE_URL = "https://vexroscripts.com.tr/api"
local SITE_URL = "https://vexroscripts.com.tr"
-- Credentials are loaded from an encrypted, device-local vault; no credentials are embedded here.
local API_SHARED_SECRET = ""
local VAULT_FILE = "VexroEmotes_Credentials_" .. tostring(player.UserId) .. ".json"
function V.CredentialKey()
	if not (crypt and crypt.hash and crypt.encrypt and crypt.decrypt and gethwid) then return nil end
	local hex = crypt.hash("VexroV6:" .. gethwid() .. ":" .. tostring(player.UserId), "sha256")
	local raw = hex:gsub("..", function(pair) return string.char(tonumber(pair, 16)) end)
	return (crypt.base64encode or crypt.base64_encode or base64encode)(raw)
end
function V.SaveCredentials()
	V.Try("credentials.save", function()
		local key = V.CredentialKey()
		if not (key and writefile) then return end
		local cipher, iv = crypt.encrypt(HttpService:JSONEncode({secret = API_SHARED_SECRET, token = V.token}), key)
		writefile(VAULT_FILE, HttpService:JSONEncode({cipher = cipher, iv = iv}))
	end)
end
V.Try("credentials.load", function()
	if not (isfile and isfile(VAULT_FILE)) then return end
	local vault = HttpService:JSONDecode(readfile(VAULT_FILE))
	local data = HttpService:JSONDecode(crypt.decrypt(vault.cipher, V.CredentialKey(), vault.iv))
	API_SHARED_SECRET = data.secret or ""
	V.token = data.token or ""
end)

local HttpFunc
do
	local synLib = syn
	local httpLib = http
	if synLib and synLib.request then
		HttpFunc = synLib.request
	elseif httpLib and httpLib.request then
		HttpFunc = httpLib.request
	elseif http_request then
		HttpFunc = http_request
	elseif request then
		HttpFunc = request
	elseif fluxus and fluxus.request then HttpFunc = fluxus.request end
end

local mySessionToken = HttpService:GenerateGUID(false)
_genv().VexroSessionToken = mySessionToken
function V.Alive() return not V.cleaned and _genv().VexroSessionToken == mySessionToken end

V.token = V.token or ""
local TOKEN_FILE = "VexroEmotes_Token_" .. tostring(player.UserId) .. ".txt"
local DATA_FILE = "VexroEmotes_Data_" .. tostring(player.UserId) .. ".json"

function V.GetToken()
	if V.token ~= "" then return V.token end
	V.Try("token.read", function()
		if readfile and isfile and isfile(TOKEN_FILE) then V.token = readfile(TOKEN_FILE) end
	end)

	return V.token
end

-- Returns decoded data and statusCode; network errors return nil, 0.
function V.RequestApi(method, endpoint, body)
	if not HttpFunc then return nil, 0 end
	local req = {
		Url = BASE_URL .. endpoint,
		Method = method,
		Headers = {["Content-Type"] = "application/json", ["x-shared-secret"] = API_SHARED_SECRET},
	}
	if method ~= "GET" and method ~= "HEAD" then
		req.Body = body and HttpService:JSONEncode(body) or ""
	end
	local ok, res = pcall(HttpFunc, req)
	if not ok or not res then
		V.ReportError("http " .. method .. " " .. endpoint, res)
		return nil, 0
	end
	local dok, decoded = pcall(HttpService.JSONDecode, HttpService, res.Body)
	if not dok then decoded = nil end
	if type(decoded) == "table" and decoded.kill == true then
		V.EnforceKillAndKick("Please Use Original Vexro Emote")
		return nil, res.StatusCode
	end
	return decoded, res.StatusCode
end

-- Authenticated request: automatically adds userId and token.
function V.Call(method, endpoint, body)
	body = body or {}
	body.userId = tostring(player.UserId)
	body.token = V.GetToken()
	local data, status = V.Api(method, endpoint, body)
	if status == 401 and type(data) == "table"
		and (data.error == "invalid_token" or data.error == "player_not_found")
		and V.RefreshSession(body.token) then
		body.token = V.GetToken()
		return V.Api(method, endpoint, body)
	end
	return data, status
end

function V.FetchSite(path)
	local url = SITE_URL .. path
	if HttpFunc then
		local ok, res = pcall(HttpFunc, {Url = url, Method = "GET"})
		if ok and res and type(res.Body) == "string" and #res.Body > 100 then return res.Body end
	end
	local ok, res = pcall(game.HttpGet, game, url)
	if ok and type(res) == "string" and #res > 100 then return res end
	return nil
end

-- ===============================================================
-- LOCALIZATION (12 supported languages)
-- ===============================================================
-- The source text is English. Every other language is downloaded from the Vexro API
-- (GET /api/locales/emote/<CODE>) and cached on the device for offline starts.
V.Strings = {
	emotes = "Emotes", friends = "Friends", settings = "Settings", animations = "Animations",
	search = "Search emotes...", all = "All", favorites = "Favorites", recent = "Recent", keys = "Keys", lists = "Lists",
	trend = "Trending:", noResult = "No results", loading = "Loading...", page = "Page",
	playing = "Playing", stopped = "Stopped", loadFail = "Emote failed to load",
	equipped = "Animation equipped", random = "Random emote",
	addFriend = "Add friend", username = "Username", add = "Add",
	requests = "Requests", accept = "Accept", reject = "Decline", remove = "Remove", sure = "Sure?",
	friendsTitle = "Friends", pending = "Pending", inServer = "Vexro users in this server",
	noFriends = "No friends yet. Add someone by username.", sameServer = "in this server", offline = "offline", online = "online",
	syncTitle = "Sync with friends", syncDesc = "When on, your emote spreads to friends in the same server and you auto-join theirs.",
	reqSent = "Request sent", reqPending = "Request already pending", nowFriends = "you are now friends", friendRemoved = "Friend removed",
	reqAccepted = "Friend added", reqRejected = "Request declined", netFail = "Could not reach the server, try again.",
	newRequest = "New friend request", syncJoined = "Sync started",
	speed = "Speed", loop = "Loop", stopOnWalk = "Stop when walking", notifications = "Notifications",
	copyEmote = "Copy emote (nearby player)", hud = "Playback bar", theme = "Theme", language = "Language",
	menuKey = "Menu key", stopKey = "Stop key", pressKey = "Press a key  •  Esc: cancel  •  Backspace: clear",
	bindFor = "Bind key:", unbound = "Unbound", copyAction = "Copy emote",
	newList = "New list", fromFavs = "From favorites", fromRecent = "From recent", listName = "List name", save = "Save", cancel = "Cancel",
	play = "Play", delete = "Delete", mine = "Mine", shared = "Shared", empty = "Empty", saved = "List saved", deleted = "List deleted",
	badName = "This name is not allowed", needEmotes = "Add favorite/recent emotes first", private = "Private", friendsOnly = "Friends", public = "Everyone",
	activeUsers = "active users", dark = "Dark", purple = "Purple", blue = "Blue", light = "Light",
	r15Only = "Only works on R15 characters", pause = "Pause", stop = "Stop", close = "Close",
	friendSync = "synced with your friend",
}
V.LanguageOptions = {
	{
		"TR", "Türkçe", "Turkish", "🇹🇷"
	}, {"EN", "English", "English", "🇺🇸"}, {"ES", "Español", "Spanish", "🇪🇸"}, {"AR", "العربية", "Arabic", "🇸🇦"},
	{
		"FR", "Français", "French", "🇫🇷"
	}, {"HI", "हिन्दी", "Hindi", "🇮🇳"}, {"PT", "Português", "Portuguese", "🇧🇷"}, {"RU", "Русский", "Russian", "🇷🇺"},
	{
		"DE", "Deutsch", "German", "🇩🇪"
	}, {"ID", "Bahasa Indonesia", "Indonesian", "🇮🇩"}, {"JA", "日本語", "Japanese", "🇯🇵"}, {"KO", "한국어", "Korean", "🇰🇷"},
}
V.L = V.Strings
V.Locale = {} -- sections of the active language; empty means English
V.LocaleData = {} -- language code -> validated sections
V.LocaleFetching = {}
V.CopyDefaults = {} -- section name -> English texts
V.CopyCache = {}
V.PickerData = {}
local LOCALE_TIMEOUT = 5
local LOCALE_MAX_TEXT = 4000

function V.IsLanguage(code)
	for _, option in ipairs(V.LanguageOptions) do
		if option[1] == code then return true end
	end
	return false
end

function V.DefineCopy(section, english)
	V.CopyDefaults[section] = english
end

-- Translated section; anything the server does not provide stays English.
function V.CopyFor(section)
	local cached = V.CopyCache[section]
	if not cached then
		cached = setmetatable(table.clone(V.Locale[section] or {}), {__index = V.CopyDefaults[section]})
		V.CopyCache[section] = cached
	end
	return cached
end

function V.Txt(english)
	local texts = V.Locale.texts
	return texts and texts[english] or english
end

-- Server text is untrusted: a translation must be plain text and keep the %d / %s placeholders of the English text.
local function placeholders(text)
	local found = {}
	for spec in text:gsub("%%%%", ""):gmatch("%%[^%s]?") do found[#found + 1] = spec end
	return table.concat(found)
end
local function cleanText(value, english)
	if type(value) ~= "string" or value == "" or #value > LOCALE_MAX_TEXT or not utf8.len(value) then return nil end
	if english:find("%%[ds]") and placeholders(value) ~= placeholders(english) then return nil end
	return value
end

function V.CleanLocale(data, code)
	if type(data) ~= "table" or data.language ~= code or type(data.sections) ~= "table" then return nil end
	local clean = {}
	for section, entries in pairs(data.sections) do
		if type(entries) == "table" then
			local defaults = section == "lang" and V.Strings or V.CopyDefaults[section]
			local out = {}
			for key, value in pairs(entries) do
				local english = section == "texts" and key or (defaults and defaults[key])
				if type(english) == "string" then out[key] = cleanText(value, english) end
			end
			clean[section] = out
		end
	end
	return clean.lang and clean or nil
end

local function decodeJson(body)
	local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
	return ok and type(data) == "table" and data or nil
end
local function localeFile(code) return "VexroEmotes_Locale_" .. code .. ".json" end

local function downloadLocale(code)
	local body = V.FetchSite("/api/locales/emote/" .. code)
	local clean = body and V.CleanLocale(decodeJson(body), code)
	if clean then V.Try("locale.write", function() if writefile then writefile(localeFile(code), body) end end) end
	return clean
end
local function cachedLocale(code)
	local ok, body = pcall(function()
		return isfile and readfile and isfile(localeFile(code)) and readfile(localeFile(code)) or nil
	end)
	return ok and type(body) == "string" and V.CleanLocale(decodeJson(body), code) or nil
end

-- Waits briefly for the download, then falls back to the device copy. A late answer is applied when it arrives.
function V.LoadLocale(code)
	if code == "EN" or V.LocaleData[code] then return true end
	if not V.LocaleFetching[code] then
		V.LocaleFetching[code] = true
		task.spawn(function()
			local ok, clean = V.Try("locale.download", downloadLocale, code)
			V.LocaleFetching[code] = nil
			if not (ok and clean) or not V.Alive() then return end
			V.LocaleData[code] = clean
			if V.localeFallback == code and V.Settings.language == code then V.ApplyLanguage(code) end
		end)
	end
	local deadline = os.clock() + LOCALE_TIMEOUT
	while V.LocaleFetching[code] and os.clock() < deadline and V.Alive() do task.wait(0.05) end
	if V.LocaleData[code] then return true end
	V.LocaleFallbacks = V.LocaleFallbacks or {}
	V.LocaleFallbacks[code] = V.LocaleFallbacks[code] or cachedLocale(code)
	return V.LocaleFallbacks[code] ~= nil
end

function V.UseLocale(code)
	local fresh = V.LocaleData[code]
	V.localeFallback = code ~= "EN" and not fresh and code or nil
	V.Locale = fresh or (V.LocaleFallbacks and V.LocaleFallbacks[code]) or {}
	V.CopyCache = {}
	V.L = setmetatable(table.clone(V.Locale.lang or {}), {__index = V.Strings})
end

-- Texts of the language screen itself, for all languages at once.
V.DefineCopy("picker", {
	title = "Make yourself at home", body = "Choose your language for Vexro Emote. You can change it later in Settings.",
	next = "Continue", cancel = "Cancel", language = "Language",
})
function V.PickerCopy(code)
	return V.PickerData[code] or V.CopyDefaults.picker
end
function V.LoadPicker()
	if next(V.PickerData) then return true end
	local body = V.FetchSite("/api/locales/emote")
	local data = body and decodeJson(body)
	if not data or type(data.picker) ~= "table" then return false end
	for code, entry in pairs(data.picker) do
		if V.IsLanguage(code) and type(entry) == "table" then
			local out = {}
			for key, english in pairs(V.CopyDefaults.picker) do out[key] = cleanText(entry[key], english) or english end
			V.PickerData[code] = out
		end
	end
	return next(V.PickerData) ~= nil
end

function V.SetLanguage(code)
	if not V.IsLanguage(code) then code = "EN" end
	V.Settings.language = code
	V.localeRequest = (V.localeRequest or 0) + 1
	local requestId = V.localeRequest
	V.LoadLocale(code)
	if requestId ~= V.localeRequest or not V.Alive() then return end
	V.ApplyLanguage(code)
end
function V.ApplyLanguage(code)
	V.UseLocale(code)
	if not (V.window and V.content) then return end
	V.SyncTabTexts()
	V.SyncFilterTexts()
	V.UpdateBrowseChrome()
	if V.state and V.state.tab then
		local tab = V.state.tab
		if tab == "settings" then
			V.RenderSettings()
		elseif tab == "playlists" and not V.GetSelectedPlaylist() then
			V.RenderPlaylists()
		else
			V.RefreshCards()
		end
	end
	V.RefreshHUD()
	V.RefreshPreviewControls()
	V.RefreshChatTexts()
	V.RefreshExtraTexts()
end

-- ===============================================================
-- DATA (settings, favorites, keybinds): local backup and server
-- ===============================================================
local MAX_RECENT = 20
V.PendingWrites = {}
V.WriteIdleSeconds = 1
function V.DeferWrite(key, callback)
	V.PendingWrites[key] = {send = callback}
	V.writeIdleUntil = os.clock() + V.WriteIdleSeconds
	V.RefreshCloudStatus()
	if V.writeWorker then return end
	V.writeWorker = true
	task.spawn(function()
		while V.Alive() and next(V.PendingWrites) do
			local remaining = V.writeIdleUntil - os.clock()
			if remaining > 0 then
				task.wait(remaining)
			else
				local pendingKey, entry = next(V.PendingWrites)
				local ok = V.Try("save:" .. tostring(pendingKey), entry.send)
				if V.PendingWrites[pendingKey] == entry then V.PendingWrites[pendingKey] = nil end
				if ok and V.Cloud then V.Cloud.failedWrites[pendingKey] = nil end
				if not ok and V.Cloud then
					V.Cloud.failedWrites[pendingKey] = true
					V.Cloud.lastError = V.Txt("A save did not complete. You can retry it.")
				end
			end
		end
		V.writeWorker = false
		V.RefreshCloudStatus()
	end)
end

function V.RebuildFavSet()
	V.FavSet = {}
	for _, id in ipairs(V.Favorites) do V.FavSet[id] = true end
end
function V.RebuildKeyMap()
	V.KeyToEmote = {}
	for k, v in pairs(V.Keybinds) do
		local id = tonumber(k)
		if id and type(v) == "table" and v.key then
			if V.IsMovementKey(v.key) then V.Keybinds[k] = nil else V.KeyToEmote[v.key] = id end
		elseif id and type(v) == "string" and V.IsMovementKey(v) then V.Keybinds[k] = nil end
	end
end

function V.SaveLocalData(data)
	V.Try("data.write", function()
		if writefile then writefile(DATA_FILE, HttpService:JSONEncode(data)) end
	end)
end
function V.SaveData()
	V.DeferWrite("settings", function()
		V.Settings.panelPositions = nil
		V.Settings.uiScale = nil
		-- Freeze one batch so input during a request cannot mutate its payload.
		local snapshot = HttpService:JSONDecode(HttpService:JSONEncode({
			favorites = V.Favorites, recent = V.Recent, settings = V.Settings, keybinds = V.Keybinds, playlists = V.Playlists,
		}))
		V.SaveLocalData(snapshot)
		V.BeginCloudSave()
		local ok, saved = pcall(function()
			local settings, settingsStatus = V.Call("POST", "/emote/settings", {action = "save", settings = snapshot.settings})
			local keys, keysStatus = V.Call("POST", "/emote/keybinds", {action = "save", keybinds = snapshot.keybinds})
			return settings and settings.ok and (settingsStatus or 0) >= 200 and (settingsStatus or 0) < 300 and keys
				and keys.ok and (keysStatus or 0) >= 200 and (keysStatus or 0) < 300
		end)
		V.EndCloudSave(ok and saved)
	end)
end

local function numList(src)
	local out = {}
	if type(src) == "table" then
		for _, v in pairs(src) do
			local n = tonumber(v)
			if n then out[#out + 1] = n end
		end
	end
	return out
end

function V.LoadLocal()
	V.Try("data.read", function()
		if not (readfile and isfile and isfile(DATA_FILE)) then return end
		local data = HttpService:JSONDecode(readfile(DATA_FILE))
		if type(data) ~= "table" then return end
		V.Favorites = numList(data.favorites)
		V.Recent = numList(data.recent)
		if type(data.playlists) == "table" then V.Playlists = data.playlists end
		if type(data.settings) == "table" then
			for k, v in pairs(data.settings) do if k ~= "panelPositions" and k ~= "uiScale" then V.Settings[k] = v end end
			V.Settings.panelPositions = nil
			V.Settings.uiScale = nil
		end
		if type(data.keybinds) == "table" then
			V.Keybinds = {}
			for k, v in pairs(data.keybinds) do V.Keybinds[tostring(k)] = v end
		end
	end)
end

-- Account-specific server data replaces the local backup. Returns true or false.
function V.RegisterAccount()
	-- Unrelated key-system globals must not eject a player from their game.
	local reg = V.Api("POST", "/auth/init", {
		username = player.Name, userId = tostring(player.UserId), token = V.GetToken(),
	})
	if not reg or not reg.ok then
		-- Authentication errors keep the UI available for offline playback.
		return false
	end
	if reg.token and reg.token ~= "" then
		V.token = reg.token
		V.SaveCredentials()
	end
	local p = reg.player
	V.state.cloudHasLanguage = type(p) == "table" and type(p.settings) == "table" and V.IsLanguage(p.settings.language)
	if type(p) == "table" then
		if type(p.settings) == "table" then
			for k, v in pairs(p.settings) do if k ~= "panelPositions" and k ~= "uiScale" then V.Settings[k] = v end end
			V.Settings.panelPositions = nil
			V.Settings.uiScale = nil
			if V.IsLanguage(V.Settings.language) then
				V.SetLanguage(V.Settings.language)
			end
		end
		if type(p.keybinds) == "table" then
			V.Keybinds = {}
			for k, v in pairs(p.keybinds) do V.Keybinds[tostring(k)] = v end
		end
		if type(p.favorites) == "table" then V.Favorites = numList(p.favorites) end
		if type(p.history) == "table" and #p.history > 0 then
			local rec = {}
			for i = #p.history, 1, -1 do
				local h = p.history[i]
				local n = tonumber(type(h) == "table" and h.emote or h)
				if n then rec[#rec + 1] = n end
			end
			V.Recent = rec
		end
	end
	return true
end

function V.IsFavorite(id) return V.FavSet[id] == true end

function V.ToggleFavorite(id)
	local adding = not V.FavSet[id]
	if adding then
		V.Favorites[#V.Favorites + 1] = id
		V.FavSet[id] = true
	else
		for i, v in ipairs(V.Favorites) do
			if v == id then
				table.remove(V.Favorites, i)
				break
			end
		end
		V.FavSet[id] = nil
	end
	V.DeferWrite("favorite:" .. tostring(id), function()
		V.Call("POST", "/emote/favorite", {emoteId = tostring(id), action = V.FavSet[id] and "add" or "remove"})
	end)
	V.SaveData()
	return adding
end

function V.AddRecent(id)
	for i, v in ipairs(V.Recent) do
		if v == id then
			table.remove(V.Recent, i)
			break
		end
	end
	table.insert(V.Recent, 1, id)
	while #V.Recent > MAX_RECENT do table.remove(V.Recent) end
	task.spawn(function()
		local result = V.Call("POST", "/emote/history/add", {emoteId = tostring(id), jobId = tostring(game.JobId)})
		if result and result.error == "repeated_emote" then
			V.WarnRepeatedEmote(result.retryAfterSeconds)
		end
	end)
	V.SaveData()
end

-- ===============================================================
-- CATALOG
-- ===============================================================
function V.FetchUrl(url)
	local ok, res = pcall(game.HttpGet, game, url)
	if ok and type(res) == "string" and #res > 100 and (res:sub(1, 1) == "{" or res:sub(1, 1) == "[") then return res end
	if HttpFunc then
		local hok, hres = pcall(HttpFunc, {Url = url, Method = "GET"})
		if hok and hres and type(hres.Body) == "string" and #hres.Body > 100
			and (hres.Body:sub(1, 1) == "{" or hres.Body:sub(1, 1) == "[") then
			return hres.Body
		end
	end
	return nil
end

function V.FetchCatalogJson(cacheFile, urls)
	local stampFile = cacheFile .. ".ts"
	local now = os.time()
	if readfile and isfile and isfile(cacheFile) and isfile(stampFile) then
		local okTs, ts = pcall(readfile, stampFile)
		if okTs and (now - (tonumber(ts) or 0)) < 300 then
			local okRaw, cachedRaw = pcall(readfile, cacheFile)
			if okRaw and type(cachedRaw) == "string" and #cachedRaw > 500
				and (cachedRaw:sub(1, 1) == "{" or cachedRaw:sub(1, 1) == "[") then
				local okDec, dec = pcall(HttpService.JSONDecode, HttpService, cachedRaw)
				if okDec and type(dec) == "table" then return dec.data or dec end
			end
		end
	end
	local raw = nil
	for _, url in ipairs(urls) do
		raw = V.FetchUrl(url)
		if raw then break end
	end
	if not raw and readfile and isfile and isfile(cacheFile) then
		local okRaw, cachedRaw = pcall(readfile, cacheFile)
		if okRaw and type(cachedRaw) == "string" and #cachedRaw > 500 then raw = cachedRaw end
	end
	if not raw or (raw:sub(1, 1) ~= "{" and raw:sub(1, 1) ~= "[") then return nil end
	local okDec, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
	if not okDec or type(decoded) ~= "table" then return nil end
	if writefile then
		V.Try("catalog.write", writefile, cacheFile, raw)
		V.Try("catalog.write", writefile, stampFile, tostring(now))
	end
	return decoded.data or decoded
end

function V.EmoteNameKey(name)
	return (tostring(name):lower():gsub("%s+", " "):gsub("^ ", ""):gsub(" $", ""))
end

local CATALOG_TIMEOUT = 25
function V.LoadCatalog()
	local cached = _genv().VexroCatalogCache
	if type(cached) == "table" and cached.version == 3 and (os.time() - (tonumber(cached.updatedAt) or 0)) < 300
		and type(cached.emotes) == "table" and #cached.emotes > 100
		then
		V.Emotes = cached.emotes
		V.AnimationPacks = cached.packs
		V.EmotesById = {}
		for _, e in ipairs(V.Emotes) do V.EmotesById[e.id] = e end
		-- Hidden duplicates stay resolvable by id (playlists and favorites may reference them).
		if type(cached.hidden) == "table" then
			for _, e in ipairs(cached.hidden) do if not V.EmotesById[e.id] then V.EmotesById[e.id] = e end end
		end
		return
	end
	local emotesData, animsData, offsaleData
	local stamp = math.floor(os.time() / 300)
	-- Each file counts as a loading step even when its download fails, so the loading bar keeps moving.
	local function fetch(cacheFile, urls)
		local ok, data = V.Try("catalog " .. cacheFile, V.FetchCatalogJson, cacheFile, urls)
		V.LoadingStep("file")
		return ok and data or nil
	end
	V.RunAll("catalog", {
		function()
			emotesData = fetch("VexroEmotes_Catalog_Emotes_v2.json", {
				SITE_URL .. "/assets/emotes-catalog.js?v=" .. stamp,
				SITE_URL .. "/emotes.json",
				"https://raw.githubusercontent.com/7yd7/sniper-Emote/refs/heads/test/EmoteSniper.json",
			})
		end,
		function()
			animsData = fetch("VexroEmotes_Catalog_Anims_v2.json", {
				SITE_URL .. "/assets/animations-catalog.js?v=" .. stamp,
				SITE_URL .. "/animations.json",
				"https://raw.githubusercontent.com/7yd7/sniper-Emote/refs/heads/test/AnimationSniper.json",
			})
		end,
		function()
			offsaleData = fetch("VexroEmotes_Catalog_OffsaleAnims_v2.json", {
				SITE_URL .. "/assets/animations-offsale-catalog.js?v=" .. stamp,
				SITE_URL .. "/animations-offsale.json",
				"https://raw.githubusercontent.com/7yd7/sniper-Emote/refs/heads/test/AnimationSniperoffsale.json",
			})
		end,
	}, CATALOG_TIMEOUT)

	local seen = {}
	local seenNames = {}
	local hiddenEmotes = {}
	if type(emotesData) == "table" then
		for _, e in ipairs(emotesData) do
			local id = tonumber(e.id)
			if id and e.name and not seen[id] then
				seen[id] = true
				local entry = {id = id, name = tostring(e.name), _l = tostring(e.name):lower()}
				-- Of several emotes with the same name only the first is listed.
				local nameKey = V.EmoteNameKey(entry.name)
				if nameKey ~= "" and seenNames[nameKey] then
					hiddenEmotes[#hiddenEmotes + 1] = entry
				else
					if nameKey ~= "" then seenNames[nameKey] = true end
					V.Emotes[#V.Emotes + 1] = entry
				end
			end
		end
	end
	if #V.Emotes == 0 then
		for _, e in ipairs({
			{"Wave", 3576686446}, {"Point", 3576823880}, {"Dance", 3576720708}, {"Laugh", 3576777185}, {"Cheer", 3576738018}
		}) do
			V.Emotes[#V.Emotes + 1] = {id = e[2], name = e[1], _l = e[1]:lower()}
		end
	end
	for _, e in ipairs(V.Emotes) do V.EmotesById[e.id] = e end
	for _, e in ipairs(hiddenEmotes) do if not V.EmotesById[e.id] then V.EmotesById[e.id] = e end end

	local seenPacks = {}
	local function addPacks(list)
		if type(list) ~= "table" then return end
		for _, pack in ipairs(list) do
			local pid = pack.id and tostring(pack.id)
			if pid and not seenPacks[pid] and pack.name and type(pack.bundledItems) == "table" then
				local function pick(key)
					local arr = pack.bundledItems[key] or pack.bundledItems[tonumber(key)]
					if type(arr) == "table" and #arr > 0 then return tonumber(arr[1]) end
					return type(arr) == "number" and arr or nil
				end
				local idle, walk = pick("5"), pick("3")
				if idle or walk then
					seenPacks[pid] = true
					V.AnimationPacks[#V.AnimationPacks + 1] = {
						id = "anim_" .. pid, name = tostring(pack.name), isPack = true,
						Idle = idle, Walk = walk, Run = pick("6"), Jump = pick("7"), Fall = pick("2"), Climb = pick("1"), Swim = pick("4"),
						_l = tostring(pack.name):lower(),
					}
				end
			end
		end
	end

	if #V.Emotes > 100 then
		_genv().VexroCatalogCache = {version = 3, updatedAt = os.time(), emotes = V.Emotes, hidden = hiddenEmotes, packs = V.AnimationPacks}
	end
end

-- Generated by build_client.py from the server rules.
V.PlaylistNameRules = HttpService:JSONDecode([=[{"maxLength":32,"maxPublicPlaylists":4,"words":["fuck","shit","bitch","cunt","dick","cock","pussy","nigger","nigga","porn","porno","hentai","sex","sik","siktir","sikerim","sikeyim","yarrak","yarak","amk","aq","orospu","orosbu","pic","got","amcik","tasak","ananisikim"],"phrases":["raw until","daddy"],"characters":{"İ":"i","ı":"i","I":"i","Ş":"s","ş":"s","Ğ":"g","ğ":"g","Ü":"u","ü":"u","Ö":"o","ö":"o","Ç":"c","ç":"c","â":"a","Â":"a","î":"i","Î":"i","û":"u","Û":"u","é":"e","É":"e","á":"a","Á":"a","à":"a","À":"a","ó":"o","Ó":"o","ñ":"n","Ñ":"n","．":".","。":".","｡":".","․":".","﹒":".","‧":"."},"leet":{"0":"o","1":"i","3":"e","4":"a","5":"s","7":"t","@":"a","$":"s"},"dotMasks":["[.]","(.)","[dot]","(dot)"," dot "," nokta "]}]=])

-- Same normalization and rules as server/src/playlistNames.js.
function V.NormalizePlaylistName(value, leet)
	local rules = V.PlaylistNameRules
	local out = {}
	for _, cp in utf8.codes(value) do
		if not ((cp >= 0x300 and cp <= 0x36f) or (cp >= 0x200b and cp <= 0x200f) or cp == 0xfeff or cp == 0x2060) then
			if cp >= 0xff01 and cp <= 0xff5e then cp -= 0xfee0 end
			local c = utf8.char(cp)
			c = rules.characters[c] or c:lower()
			out[#out + 1] = leet and (rules.leet[c] or c) or c
		end
	end
	return table.concat(out)
end
function V.PlaylistNameError(value)
	if type(value) ~= "string" then return "invalid_playlist_name" end
	local trimmed = value:match("^%s*(.-)%s*$")
	local length = utf8.len(trimmed)
	if not length or length == 0 or length > V.PlaylistNameRules.maxLength or value:find("[%z\1-\31\127]") then
		return "invalid_playlist_name"
	end
	local text = V.NormalizePlaylistName(value)
	if text:match("^%s*$") then return "invalid_playlist_name" end
	for _, mask in ipairs(V.PlaylistNameRules.dotMasks) do
		local escaped = mask:gsub("(%W)", "%%%1")
		text = text:gsub(escaped, ".")
	end
	text = text:gsub("%s*%.%s*", ".")
	local hasLink = text:find("[a-z][a-z0-9+%.%-]*://") or text:find("www%s*%.")
		or text:find("[a-z0-9][a-z0-9%-]*%.[a-z][a-z]+") or text:find("%d+%.%d+%.%d+%.%d+")
	local words = {}
	for _, word in ipairs(V.PlaylistNameRules.words) do words[word] = true end
	local tokens = {}
	for word in V.NormalizePlaylistName(value, true):gmatch("[a-z0-9]+") do tokens[#tokens + 1] = word end
	for i = 1, #tokens do
		local joined = ""
		for j = i, #tokens do
			if #joined > 16 then break end
			joined ..= tokens[j]
			if words[joined] then return "playlist_name_profanity" end
		end
	end
	local sentence = " " .. table.concat(tokens, " ") .. " "
	for _, phrase in ipairs(V.PlaylistNameRules.phrases) do
		if sentence:find(" " .. phrase .. " ", 1, true) then return "playlist_name_profanity" end
	end
	return hasLink and "playlist_name_link" or nil
end
V.DefineCopy("playlistPolicy", {publicLimit = "You can have at most 4 public playlists.", link = "Playlist names cannot contain links."})
function V.PlaylistNameMessage(code)
	local copy = V.CopyFor("playlistPolicy")
	if code == "public_playlist_limit" then return copy.publicLimit end
	if code == "playlist_name_link" then return copy.link end
	if code == "playlist_name_profanity" then return V.Txt("Playlist names cannot contain profanity or inappropriate language.") end
	return V.Txt("Playlist names must be 1–32 characters long.")
end
function V.CheckPlaylistName(name)
	local err = V.PlaylistNameError(name)
	if err then
		V.Notify(V.L.badName, V.PlaylistNameMessage(err))
		return false
	end
	return true
end
function V.IsPlaylistPolicyRejection(data, status)
	return (status == 400 or status == 409) and type(data) == "table" and
	(data.error == "public_playlist_limit" or data.error == "playlist_name_link" or
		data.error == "playlist_name_profanity" or data.error == "invalid_playlist_name" or data.error == "empty_playlist")
end

-- ===============================================================
-- PLAYBACK (emote / animation pack / playlist)
-- ===============================================================
V.anim = {track = nil, cache = {}, playlistRun = 0}

function V.GetHumanoid()
	local char = player.Character
	return char and char:FindFirstChildOfClass("Humanoid")
end

function V.GetAnimator()
	local hum = V.GetHumanoid()
	if not hum then return nil end
	local animator = hum:FindFirstChildOfClass("Animator")
	if not animator then
		animator = Instance.new("Animator")
		animator.Parent = hum
	end
	return animator
end

function V.StopAllTracks()
	local animator = V.GetAnimator()
	if animator then
		for _, t in ipairs(V.anim.track and {V.anim.track} or {}) do
			pcall(function() t:Stop(V.PlaybackFadeOut()) end)
		end
	end
	V.anim.track = nil
end

function V.ApplySpeed()
	local t = V.anim.track
	if t and not V.state.paused then pcall(function() t:AdjustSpeed(V.Settings.speed) end) end
end

function V.SetPaused(paused)
	V.state.paused = paused
	local t = V.anim.track
	if t then pcall(function() t:AdjustSpeed(paused and 0 or V.Settings.speed) end) end
	V.RefreshHUD()
	V.PublishPlaylistPlayback()
end

-- Notify the server when active synchronization ends.
function V.EndSync(skipRequest)
	if not V.state.syncActive and not V.state.syncPartner then return end
	V.state.syncActive = false
	V.state.syncPartner = nil
	V.state.remotePlaylist = nil
	V.state.remotePlaybackVersion = nil
	if not skipRequest then task.spawn(function() V.Call("POST", "/v2/sync/stop", {}) end) end
end

function V.StopPlaylist()
	V.anim.playlistRun = V.anim.playlistRun + 1
	V.state.playlistName = nil
	V.state.sharedPlaylistId = nil
	V.state.sharedPlaylistIndex = nil
end

function V.StopEmote(silent)
	V.anim.playRequest = (V.anim.playRequest or 0) + 1
	V.StopPlaylist()
	V.StopAllTracks()
	V.state.current = nil
	V.state.paused = false
	V.EndSync()
	V.state.remotePlaylist = nil
	V.state.remotePlaybackVersion = nil
	V.RefreshHUD()
	V.RefreshCards()
	if not silent and V.Notify then V.Notify(V.L.stopped, "") end
end

function V.BroadcastSync(id, name, serverTime)
	if not V.Settings.syncEmote then return end
	V.state.syncActive = true
	task.spawn(function()
		V.Call("POST", "/v2/sync/start", {
			emoteId = tostring(id), emoteName = tostring(name), jobId = tostring(game.JobId), syncStartTime = serverTime,
			speed = V.Settings.speed,
			looped = V.Settings.loopEmote ~= false,
			playlistId = V.state.sharedPlaylistId, playlistIndex = V.state.sharedPlaylistIndex,
		})
	end)
end

-- Share asset lookup between invitation preloading and playback.
function V.GetEmoteAnimation(id)
	V.anim.loading = V.anim.loading or {}
	-- Another thread is already loading this asset: wait for it instead of loading it twice.
	local pending = V.anim.loading[id]
	if pending then pending.Wait() end
	if not V.Alive() then return nil end
	if V.anim.cache[id] then return V.anim.cache[id] end
	local gate = V.Gate()
	V.anim.loading[id] = gate
	local anim
	local ok, objects = V.Try("emote.asset " .. tostring(id), function() return game:GetObjects("rbxassetid://" .. id) end)
	if ok and objects and #objects > 0 then
		local item = objects[1]
		anim = item:IsA("Animation") and item or item:FindFirstChildWhichIsA("Animation", true)
	end
	if not anim then
		anim = Instance.new("Animation")
		anim.AnimationId = "rbxassetid://" .. id
	end
	V.anim.loading[id] = nil
	-- Waiters run after this thread has stored the result (task.defer), so they find it in the cache.
	task.defer(gate.Open)
	if not V.Alive() then
		anim:Destroy()
		return nil
	end
	V.anim.cache[id] = anim
	return anim
end

-- Options: silent (no notification), fromSync (do not broadcast), syncStart (server time), noLoop (playlist step)
function V.PlayEmote(id, name, opts)
	opts = opts or {}
	if not opts.fromSync and not opts.silent and not V.AllowEmoteStart(id) then return end
	if not opts.fromSync and not V.state.sharedPlaylistId then V.EndSync(true) end
	V.anim.playRequest = (V.anim.playRequest or 0) + 1
	local playRequest = V.anim.playRequest
	local hum = V.GetHumanoid()
	if not hum then return end
	if hum.RigType == Enum.HumanoidRigType.R6 then
		V.Notify("R6", V.L.r15Only)
		return
	end
	local animator = V.GetAnimator()
	if not animator then return end

	V.StopAllTracks()
	V.state.paused = false
	V.state.current = {id = id, name = name}
	V.RefreshHUD()
	V.RefreshCards()

	task.spawn(function()
		local anim = V.GetEmoteAnimation(id)
		-- Discard this load if another emote was selected while loading.
		if not V.Alive() or V.anim.playRequest ~= playRequest then return end

		local playbackSpeed = math.clamp(tonumber(opts.syncSpeed) or V.Settings.speed, .25, 3)
		local ok, tr, startedAt = V.Try("emote.play", function()
			local t = animator:LoadAnimation(anim)
			t.Priority = Enum.AnimationPriority.Action4
			t.Looped = (not opts.noLoop) and (opts.syncLoop == nil and V.Settings.loopEmote or opts.syncLoop == true)
			V.PrepareEmoteTrack(animator, t)
			local fadeIn, weight, startPosition = V.PlaybackValues()
			local started = workspace:GetServerTimeNow()
			t:Play(fadeIn, weight, playbackSpeed)
			if startPosition > 0 and not opts.syncStart and t.Length > 0 then
				pcall(function() t.TimePosition = startPosition % t.Length end)
			end
			return t, started
		end)
		if not ok or not tr then
			V.Notify("❌", V.L.loadFail)
			V.state.current = nil
			V.RefreshHUD()
			return
		end
		V.anim.track = tr
		tr.Stopped:Once(function()
			if V.anim.track == tr and V.anim.playRequest == playRequest and not opts.noLoop then V.StopEmote(true) end
		end)

		if opts.syncStart then
			task.spawn(function()
				local waited = 0
				while V.Alive() and V.anim.track == tr and tr.Length <= 0 and waited < 3 do waited = waited + task.wait() end
				if V.Alive() and V.anim.track == tr and V.anim.playRequest == playRequest and tr.Length > 0 then
					local offset = workspace:GetServerTimeNow() - tonumber(opts.syncStart)
					if offset > 0 then
						pcall(function() tr.TimePosition = (offset * playbackSpeed) % tr.Length end)
					end
				end
			end)
		end

		if not opts.noLoop or not opts.silent then V.AddRecent(id) end
		if not opts.fromSync then V.BroadcastSync(id, name, startedAt) end
	end)
end

function V.TogglePlay(id)
	local cur = V.state.current
	if cur and cur.id == id then
		V.StopEmote(false)
	else
		local e = V.EmotesById[id]
		V.StopPlaylist()
		V.PlayEmote(id, e and e.name or tostring(id), {})
	end
end

function V.PlayRandom()
	if #V.Emotes == 0 then return end
	local e = V.Emotes[math.random(1, #V.Emotes)]
	V.StopPlaylist()
	V.PlayEmote(e.id, e.name, {})
end

-- Play emotes in order; restart from the beginning when looping is enabled.
function V.StartPlaylist(name, ids, sharedId)
	if #ids == 0 then return end
	V.StopPlaylist()
	V.EndSync()
	V.state.sharedPlaylistId = sharedId
	local run = V.anim.playlistRun
	V.state.playlistName = name
	task.spawn(function()
		repeat
			for index, id in ipairs(ids) do
				V.state.sharedPlaylistIndex = index
				if V.anim.playlistRun ~= run or not V.Alive() then return end
				local e = V.EmotesById[id]
				V.PlayEmote(id, e and e.name or tostring(id), {silent = true, noLoop = true, fromSync = false})
				local waited = 0
				while not V.anim.track and waited < 4 do waited = waited + task.wait(0.1) end
				local tr = V.anim.track
				local dur = 4
				if tr then
					local w2 = 0
					while tr.Length <= 0 and w2 < 2 do w2 = w2 + task.wait(0.1) end
					dur = math.max(1.5, tr.Length)
				end
				local elapsed = 0
				while elapsed < dur + 0.2 do
					if V.anim.playlistRun ~= run or not V.Alive() then return end
					if not (V.state.current and V.state.current.id == id) then
						V.anim.playlistRun = V.anim.playlistRun + 1
						return
					end
					task.wait(0.1)
					if not V.state.paused then elapsed = elapsed + 0.1 * (V.Settings.speed > 0 and V.Settings.speed or 1) end
				end
			end
		until not V.Settings.loopEmote or V.anim.playlistRun ~= run
		if V.anim.playlistRun == run then V.StopEmote(true) end
	end)
end

-- Animation pack (Idle/Walk/Run/Jump/Fall/Climb/Swim)
local PACK_TIMEOUT = 20
function V.EquipPack(pack, selectedSlot)
	local char = player.Character
	local animate = char and char:FindFirstChild("Animate")
	if not animate then return end
	selectedSlot = selectedSlot or "all"
	V.Settings.animationPackId = pack.id
	V.Settings.animationPackSlot = selectedSlot
	V.SaveData()
	local ids = {}
	for _, slot in ipairs({"Idle", "Walk", "Run", "Jump", "Fall", "Climb", "Swim"}) do
		if pack[slot] and (selectedSlot == "all" or selectedSlot == slot) then ids[slot] = pack[slot] end
	end
	local jobs = {}
	for slotName, catalogId in pairs(ids) do
		if catalogId then
			jobs[#jobs + 1] = function()
				local resolved, kind = {}, slotName:lower()
				local ok, objs = V.Try("pack.asset " .. tostring(catalogId), function() return game:GetObjects("rbxassetid://" .. tostring(catalogId)) end)
				if ok and objs then
					local function scan(inst)
						if inst:IsA("Animation") then
							resolved[#resolved + 1] = inst.AnimationId

						end
						for _, c in ipairs(inst:GetChildren()) do scan(c) end
					end
					for _, o in ipairs(objs) do scan(o) end
				end
				if #resolved == 0 then resolved[1] = "rbxassetid://" .. tostring(catalogId) end
				local slot = kind and animate:FindFirstChild(kind)
				if slot then
					for _, c in ipairs(slot:GetChildren()) do if c:IsA("Animation") then c:Destroy() end end
					for i, animId in ipairs(resolved) do
						local a = Instance.new("Animation")
						a.Name = "Animation" .. i
						a.AnimationId = animId
						a.Parent = slot
					end
				end
			end
		end
	end
	-- A failed slot no longer blocks the restart of the Animate script (it used to wait forever).
	task.spawn(function()
		V.RunAll("pack", jobs, PACK_TIMEOUT)
		V.Try("pack.restart", function()
			animate.Enabled = false
			task.wait(0.05)
			animate.Enabled = true
		end)
	end)
	V.Notify("🎨 " .. V.L.equipped, pack.name)
end

-- Stop playback on movement.
track(RunService.Heartbeat:Connect(function()
	local tr = V.anim.track
	if V.Settings.stopOnWalk and tr and tr.IsPlaying then
		local hum = V.GetHumanoid()
		if hum and hum.MoveDirection.Magnitude > 0 then V.StopEmote(true) end
	end
end))

-- ===============================================================
-- SESSION AND SOCIAL (friends / synchronization)
-- ===============================================================
V.state.lastIncoming = 0

function V.ApplyFriendSyncSetting(on)
	-- One toggle controls the legacy playFriendEmote and syncEmote settings together.
	V.Settings.syncEmote = on and true or false
	V.Settings.playFriendEmote = V.Settings.syncEmote
	V.Settings.acceptRequests = true
	V.Settings.autoReject = false
	V.SaveData()
end

function V.PollSocial()
	if V.polling or not V.Alive() then return false end
	V.polling = true
	local success, result = V.Try("social.poll", function()
		local data, status = V.Call("POST", "/v2/social", {jobId = tostring(game.JobId)})
		if not V.Alive() then
			V.polling = false
			return false
		end
		if not data or not data.ok then
			V.polling = false
			if status == 401 and V.Notify then V.Notify(V.Txt("Session could not be verified"), V.L.netFail) end
			return false
		end
		V.Friends.friends = data.friends or {}
		V.Friends.incoming = data.incoming or {}
		V.Friends.outgoing = data.outgoing or {}
		V.Friends.serverPlayers = data.serverPlayers or {}

		if #V.Friends.incoming > V.state.lastIncoming and V.Settings.notifications and V.Notify then
			local newest = V.Friends.incoming[#V.Friends.incoming]
			V.Notify("👥 " .. V.L.newRequest, newest and newest.username or "")
		end
		V.state.lastIncoming = #V.Friends.incoming

		-- Automatically join incoming sync requests when synchronization is enabled.
		local inbox = data.syncInbox or {}
		if #inbox > 0 then
			local joined = false
			for _, item in ipairs(inbox) do
				local blocked = false
				for _, id in ipairs(V.Settings.disabledSyncFriends or {}) do
					if tonumber(id) == tonumber(item.initiatorId) then blocked = true end
				end
				local accept = V.Settings.syncEmote and not blocked and not joined and tonumber(item.emoteId) ~= nil
				if accept then
					task.spawn(function()
						local anim = V.GetEmoteAnimation(tonumber(item.emoteId))
						if anim then pcall(function() game:GetService("ContentProvider"):PreloadAsync({anim}) end) end
					end)
				end
				local res = V.Call("POST", "/v2/sync/respond", {syncId = item.syncId, accept = accept})
				if accept and res and res.ok then
					joined = true
					V.state.syncPartner = tonumber(item.initiatorId)
					V.state.syncActive = false
					V.state.syncJoinedAt = os.clock()
					local id = tonumber(item.emoteId)
					local e = V.EmotesById[id]
					V.StopPlaylist()
					if res.playback then
						V.ApplySharedPlayback(res.playback)
					else
						V.PlayEmote(id, e and e.name or item.emoteName, {
							silent = true, fromSync = true, syncStart = tonumber(item.syncStartTime),
							syncSpeed = tonumber(item.speed), syncLoop = item.looped
						})
					end
					if V.Settings.notifications and V.Notify then
						V.Notify("🔗 " .. V.L.syncJoined, item.initiatorName .. " • " .. (e and e.name or item.emoteName))
					end
				end
			end
		end

		if data.syncPartner and V.state.syncActive then
			V.state.syncPartner = tonumber(data.syncPartner)
			V.state.syncJoinedAt = os.clock()
		end
		if data.syncPlayback and not V.state.sharedPlaylistId then V.ApplySharedPlayback(data.syncPlayback) end
		-- Stop when the partner ends synchronization.
		if V.state.syncPartner and data.syncPartner == nil and (os.clock() - (V.state.syncJoinedAt or 0)) > 4 then
			V.state.syncPartner = nil
			V.StopEmote(true)
		end

		V.polling = false
		V.OnSocialChanged()
		return true
	end)
	V.polling = false
	return success and result or false
end

function V.AddFriend(arg)
	local body = {}
	if type(arg) == "number" then body.targetId = arg else body.username = tostring(arg) end
	local data = V.Call("POST", "/v2/friends/add", body)
	if not data then return false, V.L.netFail end
	if data.ok then
		local L = V.L
		local text = (data.status == "accepted" and ((data.username or "") .. " – " .. L.nowFriends))
			or (data.status == "already_pending" and L.reqPending)
			or L.reqSent
		task.spawn(V.PollSocial)
		return true, text
	end
	return false, V.ApiError(data)
end

function V.RespondRequest(requestId, accept)
	local data = V.Call("POST", "/v2/friends/respond", {requestId = requestId, accept = accept})
	if not data then return false, V.L.netFail end
	task.spawn(V.PollSocial)
	if data.ok then return true, accept and V.L.reqAccepted or V.L.reqRejected end
	return false, V.ApiError(data)
end

function V.RemoveFriend(userId)
	local data = V.Call("POST", "/v2/friends/remove", {targetId = userId})
	if not data then return false, V.L.netFail end
	task.spawn(V.PollSocial)
	if data.ok then return true, V.L.friendRemoved end
	return false, V.ApiError(data)
end

-- Heartbeat every 8 seconds; the server marks sessions offline after 15 seconds of inactivity.
function V.RunCloudLoops()
	task.spawn(function()
		while V.Alive() do
			local data = V.Call("POST", "/session/heartbeat", {jobId = tostring(game.JobId), syncPartner = V.state.syncPartner})
			if data and data.syncCancelled and V.state.syncPartner then
				V.state.syncPartner = nil
				V.StopEmote(true)
			end
			task.wait(8)
		end
	end)
	task.spawn(function()
		local cursor, failures = nil, 0
		while V.Alive() do
			local event = V.Call("POST", "/v2/events/wait", {cursor = cursor})
			if not V.Alive() then return end
			if event and event.ok then
				cursor = event.cursor
				failures = 0
			else failures += 1 end
			while V.polling and V.Alive() do task.wait(.02) end
			if not V.Alive() then return end
			V.PollSocial()
			task.wait(failures > 0 and math.min(8, 2^failures) or math.max(.05, tonumber(event and event.retryAfterMs or 0) / 1000))
		end
	end)
	task.spawn(function()
		while V.Alive() do
			local data = V.Call("POST", "/emote/stats", {})
			local count = data and data.ok and tonumber(data.active)
			V.state.active = count and count == count and count >= 0 and count < math.huge and math.floor(count) or nil
			V.state.peakActive = data and data.ok and tonumber(data.peakActive) or V.state.peakActive
			V.OnStats()
			task.wait(30)
		end
	end)
end

-- ===============================================================
-- COPY EMOTE (use a nearby player's emote)
-- ===============================================================
local PROMPT_TAG = "VexroCopyEmotePrompt"
V.copyConns = {}

local function MakeCopyPrompt(char)
	local root = char:WaitForChild("HumanoidRootPart", 5)
	if not V.Alive() or not V.Settings.copyEmoteEnabled then return end
	if not root or root:FindFirstChild(PROMPT_TAG) then return end
	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = PROMPT_TAG
	prompt.ActionText = V.L.copyAction
	prompt.ObjectText = ""
	prompt.MaxActivationDistance = 10
	prompt.HoldDuration = 0
	prompt.RequiresLineOfSight = false
	prompt.Parent = root
	prompt.Triggered:Connect(function()
		local h = char:FindFirstChildOfClass("Humanoid")
		local a = h and h:FindFirstChildOfClass("Animator")
		if not a then return end
		for _, t in ipairs(a:GetPlayingAnimationTracks()) do
			local animId = t.Animation and tonumber(t.Animation.AnimationId:match("%d+"))
			local catalogId = animId
			for id, cached in pairs(V.anim.cache) do
				if cached.AnimationId == t.Animation.AnimationId then
					catalogId = id
					break
				end
			end
			if catalogId and V.EmotesById[catalogId] then
				V.StopPlaylist()
				V.PlayEmote(catalogId, V.EmotesById[catalogId].name, {})
				return
			end
		end
	end)
end

function V.DisableCopy()
	for _, c in ipairs(V.copyConns) do c:Disconnect() end
	V.copyConns = {}
	for _, p in ipairs(Players:GetPlayers()) do
		local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
		local pr = root and root:FindFirstChild(PROMPT_TAG)
		if pr then pr:Destroy() end
	end
end

function V.EnableCopy()
	V.DisableCopy()
	local function hook(p)
		if p == player then return end
		if p.Character then MakeCopyPrompt(p.Character) end
		V.copyConns[#V.copyConns + 1] = p.CharacterAdded:Connect(function(char)
			if V.Settings.copyEmoteEnabled then task.wait(0.5) MakeCopyPrompt(char) end
		end)
	end
	for _, p in ipairs(Players:GetPlayers()) do hook(p) end
	V.copyConns[#V.copyConns + 1] = Players.PlayerAdded:Connect(hook)
end

function V.ApplyCopySetting()
	if V.Settings.copyEmoteEnabled then V.EnableCopy() else V.DisableCopy() end
	V.RefreshCopyAction()
end

function V.ChooseLanguage()
	V.OpenLanguagePicker(false)
end

-- Shared controls and browsing helpers for the primary destinations.
V.Themes = {
	Dark = {
		bg = Color3.fromRGB(0, 0, 0), panel = Color3.fromRGB(0, 0, 0), raised = Color3.fromRGB(24, 24, 24),
		text = Color3.fromRGB(255, 255, 255), dim = Color3.fromRGB(160, 160, 160), accent = Color3.fromRGB(255, 255, 255)
	},
	Light = {
		bg = Color3.fromRGB(242, 243, 247), panel = Color3.fromRGB(255, 255, 255), raised = Color3.fromRGB(225, 228, 237),
		text = Color3.fromRGB(28, 32, 43), dim = Color3.fromRGB(94, 102, 122), accent = Color3.fromRGB(63, 80, 170)
	},
}
V.ThemeOrder = {"Dark", "Purple", "Blue", "Green", "Red", "Light", "Brown", "DarkGlass"}
V.ThemePalettes = {
	Red = {"60241E", "95271D", "B34A44", "E77B49"},
	Green = {"092328", "12544F", "2A835F", "8BBB92"},
	Blue = {"293681", "4274D9", "95CCDD", "D0E7E6"},
	Brown = {"000000", "1F150C", "412D15", "E1DCC9"},
	Purple = {"4C2365", "7F5D99", "9E7EB5", "C4A4DA"},
}
function V.Hex(hex)
	return Color3.fromRGB(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16))
end
for name, hexes in pairs(V.ThemePalettes) do
	local a, b, c, d = V.Hex(hexes[1]), V.Hex(hexes[2]), V.Hex(hexes[3]), V.Hex(hexes[4])
	V.Themes[name] = {bg = a, panel = a:Lerp(b, .18), surface = a:Lerp(b, .12), raised = a:Lerp(b, .65), art = a:Lerp(b, .4), artHover = b,
		text = d:Lerp(Color3.new(1, 1, 1), .85), dim = d:Lerp(Color3.new(1, 1, 1), .3), accent = d, onAccent = Color3.new(),
		stroke = a:Lerp(c, .6), rule = a:Lerp(c, .4), input = a:Lerp(b, .22), dock = a:Lerp(b, .22), progress = b, overlay = a:Lerp(b, .25), selection = a:Lerp(b, .72), modalStroke = c}
end
local brown = V.Themes.Brown
brown.panel = V.Hex("1F150C")
brown.surface = brown.panel:Lerp(brown.bg, .4)
brown.raised = V.Hex("412D15")
brown.art = brown.panel
brown.artHover = brown.raised
brown.input = brown.surface
brown.dock = brown.panel
brown.selection = brown.raised
brown.overlay = brown.panel
brown.rule = brown.raised
local dark = V.Themes.Dark
for key, value in pairs({
	surface = 0, art = 14, artHover = 22, stroke = 38, rule = 26, input = 12, dock = 10, progress = 28, overlay = 12,
	selection = 22, modalStroke = 55
}) do
	dark[key] = Color3.fromRGB(value, value, value)
end
dark.onAccent = Color3.new()
local light = V.Themes.Light
light.surface = light.panel
light.art = Color3.fromRGB(232, 234, 240)
light.artHover = Color3.fromRGB(220, 224, 234)
light.stroke = Color3.fromRGB(190, 195, 209)
light.rule = light.stroke
light.input = light.panel
light.dock = light.panel
light.progress = light.raised
light.overlay = light.panel
light.selection = light.raised
light.modalStroke = light.stroke
light.onAccent = Color3.new(1, 1, 1)
V.Themes.DarkGlass = table.clone(dark)
V.Themes.DarkGlass.panel = Color3.fromRGB(10, 10, 10)
V.Themes.DarkGlass.surface = Color3.fromRGB(8, 8, 8)
-- 4kt palette: every panel uses it so the emote panel matches the 4kt welder.
V.Themes["4kt"] = {
	bg = Color3.fromRGB(8, 8, 8), panel = Color3.fromRGB(8, 8, 8), surface = Color3.fromRGB(20, 20, 20),
	raised = Color3.fromRGB(24, 24, 24), art = Color3.fromRGB(14, 14, 14), artHover = Color3.fromRGB(28, 28, 28),
	text = Color3.fromRGB(220, 220, 228), dim = Color3.fromRGB(150, 150, 165), accent = Color3.fromRGB(248, 248, 255),
	onAccent = Color3.fromRGB(8, 8, 12), stroke = Color3.fromRGB(35, 35, 45), rule = Color3.fromRGB(35, 35, 45),
	input = Color3.fromRGB(24, 24, 24), dock = Color3.fromRGB(14, 14, 14), progress = Color3.fromRGB(248, 248, 255),
	overlay = Color3.fromRGB(8, 8, 8), selection = Color3.fromRGB(28, 28, 28), modalStroke = Color3.fromRGB(60, 60, 70),
}
function V.ResolveThemeName(name)
	return "4kt"
end
function V.Make(class, props, parent)
	local obj = Instance.new(class)
	if obj:IsA("GuiBase2d") then obj.AutoLocalize = false end
	for key, value in pairs(props or {}) do obj[key] = value end
	if class == "ScrollingFrame" then
		-- Wide, contrasting native handles support dragging without a mouse wheel.
		obj.ScrollBarThickness = 12
		obj.ScrollBarImageTransparency = 0
		obj.ScrollBarImageColor3 = V.T and V.T.dim or Color3.fromRGB(160, 160, 160)
		obj.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
		obj.HorizontalScrollBarInset = Enum.ScrollBarInset.ScrollBar
		obj.ScrollingDirection = props and props.ScrollingDirection or Enum.ScrollingDirection.Y
		obj.ScrollingEnabled = true
		obj.Active = true
	end
	obj.Parent = parent
	return obj
end
function V.Round(obj, radius) V.Make("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, obj) end
function V.Label(parent, text, size, dim)
	return V.Make("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size or 14, Font = Enum.Font.Gotham,
		TextColor3 = dim and V.T.dim or V.T.text, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, 0, 0, 24)
		}, parent)
end
function V.BaseButton(parent, text, callback, width)
	local b = V.Make("TextButton", {
		Name = text, Text = text, TextSize = 13, Font = Enum.Font.GothamMedium, TextColor3 = V.T.text,
		BackgroundColor3 = V.T.raised, BorderSizePixel = 0, AutoButtonColor = true, Size = UDim2.fromOffset(width or 96, 34)
		}, parent)
	V.Round(b, 8)
	b.Activated:Connect(function()
		if b:GetAttribute("Busy") then return end
		b:SetAttribute("Busy", true)
		local ok = V.Try("button " .. tostring(text), callback, b)
		if b.Parent then b:SetAttribute("Busy", false) end
		if not ok then V.Notify(V.Txt("Action failed"), V.L.netFail) end
	end)
	return b
end
function V.Input(parent, placeholder, width)
	local b = V.Make("TextBox", {
		Name = "Input", PlaceholderText = placeholder, Text = "", TextSize = 14, Font = Enum.Font.Gotham,
		ClearTextOnFocus = false, TextColor3 = V.T.text, PlaceholderColor3 = V.T.dim, BackgroundColor3 = V.T.raised,
		BorderSizePixel = 0, Size = UDim2.new(1, -(width or 0), 0, 36), TextXAlignment = Enum.TextXAlignment.Left
		}, parent)
	V.Round(b, 8)
	V.Make("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, b)
	return b
end
function V.Stack(parent, gap)
	V.Make("UIListLayout", {Padding = UDim.new(0, gap or 10), SortOrder = Enum.SortOrder.LayoutOrder}, parent)
end
function V.BaseRow(parent, height)
	local row = V.Make("Frame", {BackgroundColor3 = V.T.panel, BorderSizePixel = 0, Size = UDim2.new(1, -2, 0, height or 58)}, parent)
	V.Round(row, 10)
	return row
end
function V.Right(button, offset)
	button.AnchorPoint = Vector2.new(1, 0.5)
	button.Position = UDim2.new(1, -(offset or 12), 0.5, 0)
end
function V.Clear(parent)
	for _, obj in ipairs(parent:GetChildren()) do if obj:IsA("GuiObject") then obj:Destroy() end end
end
function V.Section(parent, text)
	local label = V.Label(parent, text, 13, true)
	label.Size = UDim2.new(1, 0, 0, 28)
	return label
end
function V.Confirm(text, action)
	V.Modal(V.L.sure, function(panel, close)
		local description = V.Label(panel, text, 14)
		description.Size = UDim2.new(1, 0, 0, 64)
		description.TextWrapped = true
		description.TextTruncate = Enum.TextTruncate.None
		V.Button(panel, V.Txt("Confirm"), function()
			close()
			action()
			end, 354)
		end, {height = 250})
end
function V.BindKey(id, name)
	if type(id) == "number" and V.UsesTouchShortcuts() then
		V.ToggleMobileQuick(id, name)
		return
	end
	local capture = {id = id, name = name}
	V.Modal(V.Txt("Assign a key"), function(panel, close)
		capture.close = close
		local title = V.Label(panel, name, 16)
		title.Name = "BindingTarget"
		title.Size = UDim2.new(1, 0, 0, 36)
		title.TextWrapped = true
		local hint = V.Label(panel, V.L.pressKey, 14)
		hint.Name = "KeyCapturePrompt"
		hint.Size = UDim2.new(1, 0, 0, 48)
		hint.TextWrapped = true
		local bind = V.Keybinds[tostring(id)] or V.Keybinds[id]
		local current = type(bind) == "table" and bind.key or bind
		V.Label(panel, V.Txt("Current key: ") .. tostring(current or "—"), 12, true)
		local help = V.Label(panel, V.Txt("Press a key to assign it. Backspace removes the binding; Esc cancels."), 12, true)
		help.Size = UDim2.new(1, 0, 0, 44)
		help.TextWrapped = true
		end, {height = 320, onClose = function() if V.captureKey == capture then V.captureKey = nil end end})
	V.captureKey = capture
end
function V.HandleCapturedKey(key)
	local capture = V.captureKey
	if not capture or key == "Unknown" then return end
	if V.IsMovementKey(key) then
		local prompt = V.modal and V.modal:FindFirstChild("KeyCapturePrompt", true)
		if prompt then prompt.Text = V.ProtectionText().blocked end
		return
	end
	V.captureKey = nil
	if key ~= "Escape" then
		if type(capture.id) == "number" then
			for id, bind in pairs(V.Keybinds) do if type(bind) == "table" and bind.key == key then V.Keybinds[id] = nil end end
			V.Keybinds[tostring(capture.id)] = key ~= "Backspace" and {name = capture.name, key = key} or nil
		else V.Keybinds[capture.id] = key ~= "Backspace" and key or nil end
		V.RebuildKeyMap()
		V.SaveData()
		if V.state.tab == "settings" then V.RenderSettings() else V.RefreshCards() end
	end
	if capture.close then capture.close() end
end
function V.Filtered()
	local list = {}
	local source = V.state.tab == "animations" and V.AnimationPacks or V.Emotes
	local selected = V.state.tab == "playlists" and V.GetSelectedPlaylist()
	if selected then
		source = {}
		for _, value in ipairs(selected.emotes or {}) do
			local id = tonumber(value)
			if id then
				local e = V.EmotesById[id]
				source[#source + 1] = e or {id = id, name = tostring(id), _l = tostring(id)}
			end
		end
	elseif V.state.tab == "emotes" and V.state.filter == "recent" then
		source = {}
		for _, id in ipairs(V.Recent) do if V.EmotesById[id] then source[#source + 1] = V.EmotesById[id] end end
	end
	for _, e in ipairs(source) do
		local eligible = true
		if V.state.tab == "emotes" then
			eligible = V.state.filter ~= "favorites" or V.IsFavorite(e.id)
			if V.state.filter == "keys" then
				if V.UsesTouchShortcuts() then
					eligible = V.MobileQuick[tostring(e.id)] ~= nil
				else eligible = V.Keybinds[tostring(e.id)] ~= nil end
			end
		end
		if V.state.tab == "animations" and V.state.packFilter == "favorites" then
			eligible = table.find(V.Settings.favoriteAnimationPacks or {}, e.id) ~= nil
		end
		if eligible and (V.state.query == "" or e._l:find(V.state.query, 1, true)) then list[#list + 1] = e end
	end
	if V.state.sort == "az" then table.sort(list, function(a, b) return a._l < b._l end) end
	return list
end
function V.ChoosePack(pack)
	V.Modal(pack.name, function(panel, close)
		V.Label(panel, V.Txt("Apply to which movement?"), 13, true)
		local options = {
			{"all", V.L.all}, {"Idle", V.Txt("Idle")}, {"Walk", V.Txt("Walk")}, {"Run", V.Txt("Run")},
			{"Jump", V.Txt("Jump")}, {"Fall", V.Txt("Fall")}, {"Climb", V.Txt("Climb")}, {"Swim", V.Txt("Swim")}
		}
		local sc = V.Make("ScrollingFrame", {
			Size = UDim2.new(1, 0, 0, 230), BackgroundTransparency = 1, BorderSizePixel = 0,
			AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3
			}, panel)
		V.Stack(sc, 6)
		for _, entry in ipairs(options) do
			V.Button(sc, entry[2], function()
				V.EquipPack(pack, entry[1])
				close()
				end, 340)
		end
	end)
end
function V.LoadPlaylists()
	local query = "?userId=" .. tostring(player.UserId) .. "&token=" .. HttpService:UrlEncode(V.GetToken())
	local data = V.Api("GET", "/emote/playlist/list" .. query)
	if data and data.ok then
		V.Playlists = data.playlists or {}
		V.FavoritePlaylists = data.favoritePlaylists or {}
		return true
	end
	return false
end
function V.NotifyEmptyPlaylist()
	V.Notify(V.L.empty, V.Txt("Add at least one emote to the playlist."))
end
function V.SavePlaylist(list)
	if not V.CheckPlaylistName(list.name) then return false end
	if type(list.emotes) ~= "table" or #list.emotes == 0 then
		V.NotifyEmptyPlaylist()
		return false
	end
	local res = V.Call("POST", "/emote/playlist/save", {playlist = list})
	if not res or not res.ok then
		if res and res.error == "empty_playlist" then
			V.NotifyEmptyPlaylist()
		elseif res and (res.error == "public_playlist_limit" or res.error == "playlist_name_link"
				or res.error == "playlist_name_profanity" or res.error == "invalid_playlist_name") then
			V.Notify(V.L.badName, V.PlaylistNameMessage(res.error))
		else V.Notify(V.L.netFail, "") end
		return false
	end
	V.LoadPlaylists()
	V.RefreshCards()
	return true
end
function V.NewPlaylist(initialIds)
	V.Modal(V.L.newList, function(panel, close)
		local name = V.Input(panel, V.L.listName)
		name.Name = "PlaylistName"
		local visibility = "private"
		V.Button(panel, V.L.private, function(b)
			visibility = visibility == "private" and "friends" or (visibility == "friends" and "public" or "private")
			b.Text = visibility == "private" and V.L.private or (visibility == "friends" and V.L.friendsOnly or V.L.public)
			end, 604)
		local picker = V.CreateEmotePicker(panel, type(initialIds) == "table" and initialIds or {}, 420)
		local save = V.Button(panel, V.L.save, function()
			local title = name.Text:match("^%s*(.-)%s*$")
			if not V.CheckPlaylistName(title) then return end
			if V.SavePlaylist({
				id = HttpService:GenerateGUID(false), name = title, creator = player.Name, creatorId = player.UserId,
				emotes = picker.GetIds(), visibility = visibility
			}) then
				close()
			end
			end, 604)
		save.Name = "SavePlaylist"
		end, {width = 640, height = 660})
end
function V.AddToPlaylist(emote)
	task.spawn(function()
		V.LoadPlaylists()
		V.Modal(V.Txt("Add to playlist"), function(panel, close)
			local sc = V.Make("ScrollingFrame", {
				Size = UDim2.new(1, 0, 0, 240), BackgroundTransparency = 1, BorderSizePixel = 0,
				AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3
				}, panel)
			V.Stack(sc, 6)
			for _, list in ipairs(V.Playlists) do
				if tonumber(list.creatorId) == player.UserId then
					V.Button(sc, list.name, function()
						local updated = table.clone(list)
						updated.emotes = table.clone(list.emotes or {})
						if not table.find(updated.emotes, emote.id) then table.insert(updated.emotes, emote.id) end
						if V.SavePlaylist(updated) then
							close()
							V.Notify(V.L.saved, emote.name)
						end
						end, 340)
				end
			end
			V.Button(panel, V.L.newList, function()
				close()
				V.NewPlaylist({emote.id})
				end, 354)
		end)
	end)
end
function V.EditPlaylist(list)
	V.Modal(list.name, function(panel, close)
		local name = V.Input(panel, V.L.listName)
		name.Text = list.name
		local visibility = list.visibility or "private"
		local function label()
			return visibility == "private" and V.L.private or (visibility == "friends" and V.L.friendsOnly or V.L.public)
		end
		V.Button(panel, label(), function(b)
			visibility = visibility == "private" and "friends" or (visibility == "friends" and "public" or "private")
			b.Text = label()
			end, 354)
		V.Button(panel, V.L.save, function()
			if not V.CheckPlaylistName(name.Text) then return end
			local updated = table.clone(list)
			updated.name = name.Text
			updated.visibility = visibility
			if V.SavePlaylist(updated) then close() end
			end, 354)
		V.Button(panel, V.Txt("Edit emotes"), function()
			close()
			V.EditPlaylistEmotes(list)
			end, 354)
		V.Button(panel, V.Txt("Share"), function()
			close()
			V.SharePlaylist(list)
			end, 354)
		V.Button(panel, V.L.delete, function()
			close()
			V.Confirm(list.name, function()
				local data = V.Call("POST", "/emote/playlist/delete", {playlistId = list.id})
				if data and data.ok then
					V.LoadPlaylists()
					V.RefreshCards()
				else V.Notify(V.L.netFail, "") end
			end)
			end, 354)
	end)
end
function V.EditPlaylistEmotes(list)
	V.Modal(list.name, function(panel, close)
		local picker = V.CreateEmotePicker(panel, list.emotes or {}, 520)
		local save = V.Button(panel, V.L.save, function()
			local updated = table.clone(list)
			updated.emotes = picker.GetIds()
			if V.SavePlaylist(updated) then close() end
			end, 604)
		save.Name = "SavePlaylistEmotes"
		end, {width = 640, height = 660})
end
function V.SharePlaylist(list)
	if not V.CheckPlaylistName(list.name) then return end
	V.Modal(V.Txt("Share playlist"), function(panel, close)
		V.Button(panel, V.Txt("Create web share link"), function()
			close()
			V.ExportPlaylist(list)
			end, 354)
		local selected = {}
		local shareAll = list.sharedWithEveryone == true
		for _, id in ipairs(list.sharedWith or {}) do selected[tonumber(id)] = true end
		V.Button(panel, V.L.public .. (shareAll and " ✓" or ""), function(b)
			shareAll = not shareAll
			b.Text = V.L.public .. (shareAll and " ✓" or "")
			end, 354)
		local sc = V.Make("ScrollingFrame", {
			Size = UDim2.new(1, 0, 0, 170), BackgroundTransparency = 1, BorderSizePixel = 0,
			AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3
			}, panel)
		V.Stack(sc, 6)
		for _, friend in ipairs(V.Friends.friends) do
			V.Button(sc, friend.username .. (selected[tonumber(friend.userId)] and " ✓" or ""), function(b)
				local id = tonumber(friend.userId)
				selected[id] = not selected[id]
				b.Text = friend.username .. (selected[id] and " ✓" or "")
				end, 340)
		end
		V.Button(panel, V.L.save, function()
			local ids = {}
			for id, on in pairs(selected) do if on then ids[#ids + 1] = id end end
			local data = V.Call("POST", "/emote/playlist/share", {playlistId = list.id, targetIds = ids, shareAll = shareAll})
			if data and data.ok then
				close()
				V.LoadPlaylists()
				V.RefreshCards()
			elseif data and data.error == "public_playlist_limit" then
				V.Notify(V.L.badName, V.PlaylistNameMessage(data.error))
			else V.Notify(V.L.netFail, "") end
			end, 354)
		end, {height = 470})
end
function V.SettingToggle(key, label)
	local row = V.Row(V.content, 54)
	local title = V.Label(row, label, 14)
	title.Position = UDim2.fromOffset(14, 15)
	title.Size = UDim2.new(1, -120, 0, 24)
	local b = V.Button(row, V.Settings[key] and V.Txt("On") or V.Txt("Off"), function(btn)
		V.Settings[key] = not V.Settings[key]
		btn.Text = V.Settings[key] and V.Txt("On") or V.Txt("Off")
		btn.BackgroundColor3 = V.Settings[key] and V.T.accent or V.T.raised
		btn.TextColor3 = V.Settings[key] and V.T.onAccent or V.T.text
		if key == "copyEmoteEnabled" then V.ApplyCopySetting() end
		if key == "showHUD" or key == "loopEmote" or key == "stopOnWalk" then V.RefreshHUD() end
		if key == "loopEmote" and V.anim.track then V.anim.track.Looped = V.Settings.loopEmote end
		V.SaveData()
		end, 82)
	V.Right(b)
end
function V.BaseRenderSettings()
	V.Clear(V.content)
	V.Section(V.content, V.Txt("Playback"))
	local speed = V.Row(V.content, 54)
	local title = V.Label(speed, V.L.speed .. " · " .. tostring(V.Settings.speed) .. "x", 14)
	title.Position = UDim2.fromOffset(14, 15)
	local b = V.Button(speed, "+", function()
		V.SetSpeed(V.Settings.speed + 0.25)
		V.RenderSettings()
		end, 40)
	V.Right(b)
	local a = V.Button(speed, "−", function()
		V.SetSpeed(V.Settings.speed - 0.25)
		V.RenderSettings()
		end, 40)
	V.Right(a, 60)
	V.SettingToggle("loopEmote", V.L.loop)
	V.SettingToggle("stopOnWalk", V.L.stopOnWalk)
	if V.ShowPlaybackSettings then
		local advanced = V.Button(V.content, V.PlaybackText("title"), V.ShowPlaybackSettings, 340)
		advanced.Name = "AdvancedPlayback"
	end
	V.Section(V.content, V.Txt("Appearance and notifications"))
	V.SettingToggle("showHUD", V.L.hud)
end
function V.SetSpeed(speed)
	V.Settings.speed = math.clamp(math.floor(speed * 100 + 0.5) / 100, 0.25, 3)
	V.ApplySpeed()
	V.SaveData()
	V.PublishPlaylistPlayback()
end
V.OnSocialChanged = function() end

function V.SyncTabTexts()
	if V.workspaceCaption then V.workspaceCaption.Text = V.Txt("WORKSPACE") end
	if not V.tabButtons then return end
	if V.tabButtons.emotes then V.tabButtons.emotes.Text = V.Txt("Emotes") end
	if V.tabButtons.animations then V.tabButtons.animations.Text = V.Txt("Animations") end
	if V.tabButtons.playlists then V.tabButtons.playlists.Text = V.Txt("Playlists") end
	if V.tabButtons.friends then V.tabButtons.friends.Text = V.Txt("Friends") end
	if V.tabButtons.settings then V.tabButtons.settings.Text = V.Txt("Settings") end
end
function V.SyncFilterTexts()
	if not V.filters then return end
	if V.filters.all then V.filters.all.Text = V.L.all end
	if V.filters.favorites then V.filters.favorites.Text = V.L.favorites end
	if V.filters.recent then V.filters.recent.Text = V.L.recent end
	if V.filters.keys then V.filters.keys.Text = V.UsesTouchShortcuts() and V.Txt("Quick access") or V.L.keys end
end
-- Visual layer: icon navigation, illustrated cards and a persistent playback dock.
V.Icons = {
	emote = "138124492647096", search = "100759629447583", favorite = "93183827459132", favoriteOn = "119702985108209",
	recent = "122935683174823", key = "107253187551043", settings = "126642996336108", check = "71514022902819",
	close = "116130360230908", refresh = "137749172853558", info = "131092546787383", animations = "98400541052448"
}
function V.Icon(parent, id, size, color)
	local asset = V.Icons[id] or id
	local label = V.Make("ImageLabel", {
		Name = "Icon", BackgroundTransparency = 1, Image = "rbxassetid://" .. asset, ImageColor3 = color or V.T.dim,
		Size = UDim2.fromOffset(size or 20, size or 20), ScaleType = Enum.ScaleType.Fit
		}, parent)
	V.iconCache = V.iconCache or {}
	V.iconPending = V.iconPending or {}
	if V.iconCache[asset] then
		label.Image = V.iconCache[asset]
	elseif not V.iconPending[asset] then
		V.iconPending[asset] = true
		task.spawn(function()
			local ok, objects = pcall(function() return game:GetObjects("rbxassetid://" .. asset) end)
			if ok then
				for _, obj in ipairs(objects) do
					local candidate = obj:IsA("Decal") and obj or obj:FindFirstChildWhichIsA("Decal", true)
					if candidate then V.iconCache[asset] = candidate.Texture end
					if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then V.iconCache[asset] = obj.Image end
					obj:Destroy()
				end
			end
			if V.iconCache[asset] and V.gui then
				for _, img in ipairs(V.gui:GetDescendants()) do
					if img:IsA("ImageLabel") and img.Image == "rbxassetid://" .. asset then img.Image = V.iconCache[asset] end
				end
			end
		end)
	end
	return label
end
-- Named primitives for actions without an existing asset. No font-dependent glyphs.
function V.Shape(parent, name, size, color)
	local root = V.Make("Frame", {Name = "Icon", BackgroundTransparency = 1, Size = UDim2.fromOffset(size or 20, size or 20)}, parent)
	local function line(x, y, w, h, r)
		local f = V.Make("Frame", {
			BackgroundColor3 = color or V.T.text, BorderSizePixel = 0, Position = UDim2.fromScale(x, y),
			Size = UDim2.fromScale(w, h), Rotation = r or 0
			}, root)
		V.Round(f, 2)
		return f
	end
	if name == "dice" then
		local face = V.Make("Frame", {
			Name = "DiceFace", BackgroundTransparency = 1, Position = UDim2.fromScale(.12, .12),
			Size = UDim2.fromScale(.76, .76)
			}, root)
		V.Round(face, 4)
		V.Make("UIStroke", {Color = color or V.T.text, Thickness = 1.3}, face)
		for _, p in ipairs({{.32, .32}, {.68, .32}, {.5, .5}, {.32, .68}, {.68, .68}}) do
			local dot = line(p[1] - .055, p[2] - .055, .11, .11)
			V.Round(dot, 4)
		end
	elseif name == "play" then
		for i = 0, 7 do line(.28 + i * .045, .20 + i * .037, .06, .60 - i * .074) end
	elseif name == "pause" then
		line(.26, .22, .16, .56)
		line(.58, .22, .16, .56)
	elseif name == "stop" then
		line(.24, .24, .52, .52)
	elseif name == "plus" then
		line(.18, .45, .64, .10)
		line(.45, .18, .10, .64)
	elseif name == "minus" then
		line(.2, .45, .6, .1)
	elseif name == "close" then
		line(.12, .45, .76, .085, 45)
		line(.12, .45, .76, .085, -45)
	elseif name == "friends" then
		local a = line(.20, .12, .27, .27)
		V.Round(a, 20)
		local b = line(.54, .20, .23, .23)
		V.Round(b, 20)
		local c = line(.10, .48, .47, .36)
		V.Round(c, 9)
		local d = line(.55, .53, .35, .30)
		V.Round(d, 8)
	elseif name == "animations" then
		local head = line(.44, .08, .20, .20)
		V.Round(head, 20)
		line(.43, .32, .12, .32, 14)
		line(.25, .37, .25, .09, -35)
		line(.52, .40, .25, .09, 35)
		line(.34, .61, .11, .30, 24)
		line(.55, .61, .11, .30, -24)
	elseif name == "walk" then
		local head = line(.49, .04, .18, .18)
		V.Round(head, 20)
		line(.44, .26, .11, .34, 14)
		line(.26, .31, .24, .08, -32)
		line(.19, .43, .09, .21, 14)
		line(.51, .34, .20, .08, 42)
		line(.65, .43, .19, .08, 8)
		line(.34, .55, .10, .39, 22)
		line(.48, .56, .10, .22, -36)
		line(.57, .73, .10, .23, -12)
	elseif name == "list" then
		for i = 0, 2 do
			line(.32, .24 + i * .22, .52, .08)
			local d = line(.12, .24 + i * .22, .08, .08)
			V.Round(d, 10)
		end
	elseif name == "sliders" then
		for i, x in ipairs({.62, .28, .52}) do
			local y = .14 + (i - 1) * .3
			line(.1, y + .05, .8, .08)
			local knob = line(x - .09, y - .02, .2, .22)
			V.Round(knob, 10)
		end
	elseif name == "next" then
		line(.36, .25, .35, .10, 45)
		line(.36, .53, .35, .10, -45)
	elseif name == "prev" then
		line(.30, .25, .35, .10, -45)
		line(.30, .53, .35, .10, 45)
	end
	return root
end
function V.Action(parent, name, callback, size, color)
	local b = V.Button(parent, "", callback, size or 32)
	b.Name = name
	b.Size = UDim2.fromOffset(size or 32, size or 32)
	local icon = V.Shape(b, name, 18, color or V.T.text)
	icon.AnchorPoint = Vector2.new(.5, .5)
	icon.Position = UDim2.fromScale(.5, .5)
	return b
end
function V.Stroke(parent, color)
	return V.Make("UIStroke", {Color = color or V.T.stroke, Thickness = 1, Transparency = .2}, parent)
end
-- Wide cards in two columns: artwork on the left, name and actions on the right.
local CARD_HEIGHT = {compact = 92, desktop = 128}
function V.ContentLayout(grid)
	for _, c in ipairs(V.content:GetChildren()) do if c:IsA("UIListLayout") or c:IsA("UIGridLayout") then c:Destroy() end end
	if grid then
		V.Make("UIGridLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder, CellSize = UDim2.new(.5, -6, 0, V.compact and CARD_HEIGHT.compact or CARD_HEIGHT.desktop),
			CellPadding = UDim2.fromOffset(12, 12)
			}, V.content)
	else V.Stack(V.content, 10) end
end
-- On a phone the empty "choose an emote" bar is hidden; it comes back when something plays.
function V.HudVisible()
	return V.Settings.showHUD == true and not (V.compact and not V.state.current)
end
function V.RefreshHUD()
	if not V.hud then return end
	local current = V.state.current
	local hudVisible = V.HudVisible()
	if V.hud.Visible ~= hudVisible then
		V.hud.Visible = hudVisible
		-- The content takes the bar's place on phones, so the layout below it changes too.
		if V.compact then V.UpdateBrowseChrome() end
	end
	V.hudTitle.Text = current and current.name or V.Txt("Choose an emote")
	V.hudSub.Text = current and (V.state.playlistName or (V.state.syncPartner and V.L.friendSync) or V.L.playing)
		or V.Txt("Start playing from your library")
	V.hudImage.Image = current and ("rbxthumb://type=Asset&id=" .. current.id .. "&w=150&h=150") or "rbxassetid://" .. V.Icons.emote
	for _, child in ipairs(V.pauseButton:GetChildren()) do if child.Name == "Icon" then child:Destroy() end end
	local icon = V.Shape(V.pauseButton, (V.state.paused or not current) and "play" or "pause", 20, V.T.onAccent)
	icon.Position = UDim2.fromOffset(12, 12)
	V.hudSpeed.Text = string.format("%.2gx", V.Settings.speed)
	if V.hudAdvanced and V.PlaybackDefaults and V.PlaySetting then
		local changed = false
		for key, value in pairs(V.PlaybackDefaults) do
			if V.PlaySetting(key) ~= value then changed = true end
		end
		V.hudAdvanced.CustomDot.Visible = changed
	end
	if V.hudWalk then
		V.hudWalk:SetAttribute("Enabled", V.Settings.stopOnWalk == true)
		V.hudWalk.Slash.Visible = not V.Settings.stopOnWalk
	end
	if V.hudLoop then
		local enabled = V.Settings.loopEmote == true
		V.hudLoop:SetAttribute("Enabled", enabled)
		V.hudLoop.Slash.Visible = not enabled
		V.hudLoop.BackgroundTransparency = enabled and 0 or 1
		V.hudLoop.BackgroundColor3 = V.T.raised
		V.hudLoop.Icon.ImageColor3 = enabled and V.T.accent or V.T.dim
	end
end
function V.TogglePlaybackSetting(key)
	if key ~= "loopEmote" and key ~= "stopOnWalk" then return end
	V.Settings[key] = not V.Settings[key]
	if key == "loopEmote" and V.anim.track then V.anim.track.Looped = V.Settings.loopEmote end
	V.RefreshHUD()
	V.SaveData()
	if V.state.tab == "settings" then V.RenderSettings() end
end
function V.ShowCardActions(e)
	local touch = V.UsesTouchShortcuts()
	local quick = touch and V.MobileQuick[tostring(e.id)] ~= nil
	local bind = V.Keybinds[tostring(e.id)]
	local favorite = V.IsFavorite(e.id)
	V.Modal(e.name, function(panel, close)
		local function action(name, text, callback)
			local b = V.Button(panel, text, function()
				close()
				callback()
				end, 354)
			b.Name = name
			b.Size = UDim2.new(1, 0, 0, 42)
		end
		action("PreviewEmote", V.Txt("Preview"), function() V.PreviewEmote(e.id, e.name) end)
		action("ToggleFavorite", favorite and V.Txt("Unfavorite") or V.Txt("Favorite"), function()
			V.ToggleFavorite(e.id)
			V.RefreshCards()
		end)
		local keyText = touch and (V.Txt("Quick access") .. "  " .. (quick and "−" or "+"))
			or (V.Txt("Assign a key") .. (bind and bind.key and "  ·  " .. bind.key or ""))
		action("AssignEmoteKey", keyText, function() V.BindKey(e.id, e.name) end)
		action("AddToPlaylist", V.Txt("Add to playlist"), function() V.AddToPlaylist(e) end)
		action("EmoteInfo", V.L.info or V.Txt("Info"), function() V.ShowEmoteInfo(e) end)
		end, {height = 382})
	local panel = V.modal and V.modal:FindFirstChild("Panel")
	if not panel then return end
	for _, entry in ipairs({
		{"PreviewEmote", "130042382811233"},
		{"ToggleFavorite", favorite and "favoriteOn" or "favorite"},
		{"AssignEmoteKey", "key"},
		{"AddToPlaylist", "list", true},
		{"EmoteInfo", "info"},
		{"ModalCancel", "close", true},
	}) do
		local button = panel:FindFirstChild(entry[1])
		if button then
			-- Reserve equal text insets so long translations cannot cover the icon.
			V.Make("UIPadding", {PaddingLeft = UDim.new(0, 44), PaddingRight = UDim.new(0, 44)}, button)
			button.TextTruncate = Enum.TextTruncate.AtEnd
			local icon = entry[3] and V.Shape(button, entry[2], 20, V.T.text) or V.Icon(button, entry[2], 20, V.T.text)
			icon.Name = "ActionIcon"
			icon.AnchorPoint = Vector2.new(0, .5)
			icon.Position = UDim2.new(0, -30, .5, 0)
			icon.ZIndex = button.ZIndex + 1
		end
	end
end
-- One emote or animation pack card. Tapping the card plays (or equips); Info opens the actions menu.
function V.BuildCard(e, index)
	local compact = V.compact
	local active = V.state.current and V.state.current.id == e.id
	local height = compact and CARD_HEIGHT.compact or CARD_HEIGHT.desktop
	local buttonHeight = compact and 24 or 32
	local textSize = compact and 11 or 13
	-- Buttons grow with their (translated) text, within limits, instead of cutting it off.
	local function fitWidth(button, extra, minimum)
		local width = game:GetService("TextService"):GetTextSize(button.Text, textSize, button.Font, Vector2.new(400, buttonHeight)).X
		return math.clamp(math.ceil(width) + extra, minimum, compact and 104 or 140)
	end
	local card = V.Make("Frame", {
		Name = "Card_" .. tostring(e.id), LayoutOrder = index, BackgroundColor3 = V.T.surface, BorderSizePixel = 0
		}, V.content)
	V.Round(card, 14)
	local border = V.Stroke(card, active and V.T.accent or V.T.stroke)
	local tap = V.Make("TextButton", {
		Name = "CardTap", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)
		}, card)
	tap.Activated:Connect(function()
		if e.isPack then V.ChoosePack(e) else V.PlayFromCard(e.id) end
	end)

	local artSize = height - 16
	local art = V.Make("Frame", {
		Name = "Artwork", BackgroundColor3 = V.T.art, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 8),
		Size = UDim2.fromOffset(artSize, artSize), ClipsDescendants = true
		}, card)
	V.Round(art, 10)
	local assetId = e.isPack and tostring(e.id):gsub("anim_", "") or tostring(e.id)
	local image = V.Make("ImageLabel", {
		Name = "Thumbnail", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
		Image = "rbxthumb://type=" .. (e.isPack and "BundleThumbnail" or "Asset") .. "&id=" .. assetId .. "&w=150&h=150",
		ScaleType = Enum.ScaleType.Fit
		}, art)
	local favorite = e.isPack and table.find(V.Settings.favoriteAnimationPacks or {}, e.id) ~= nil or (not e.isPack and V.IsFavorite(e.id))
	if favorite then
		local marker = V.Icon(art, "favoriteOn", compact and 14 or 18, V.T.accent)
		marker.Name = "FavoriteMarker"
		marker.Position = UDim2.new(1, compact and -18 or -23, 0, 4)
	end

	local textLeft = artSize + 18
	local title = V.Label(card, e.name, compact and 13 or 16)
	title.Name = "CardTitle"
	title.Font = Enum.Font.GothamBold
	title.TextWrapped = true
	title.TextYAlignment = Enum.TextYAlignment.Top
	title.Position = UDim2.fromOffset(textLeft, compact and 8 or 12)
	title.Size = UDim2.new(1, -textLeft - 10, 0, compact and 32 or 40)

	local touch = V.UsesTouchShortcuts()
	local quick = not e.isPack and touch and V.MobileQuick[tostring(e.id)] ~= nil
	local bind = not e.isPack and not touch and V.Keybinds[tostring(e.id)]
	local subtitle = active and V.L.playing or e.isPack and V.L.animations or quick and V.Txt("Quick access")
		or bind and bind.key and (V.Txt("Current key: ") .. bind.key) or "Emote"
	local sub = V.Label(card, subtitle, compact and 11 or 13, not active)
	sub.Name = "CardSubtitle"
	if active then sub.TextColor3 = V.T.accent end
	sub.Position = UDim2.fromOffset(textLeft, compact and 40 or 54)
	sub.Size = UDim2.new(1, -textLeft - 10, 0, compact and 16 or 20)

	-- Bottom right: [Preview | favorite] [Info | Equip]
	local main
	if e.isPack then
		main = V.Button(card, V.Txt("Equip"), function() V.ChoosePack(e) end, 72)
		main.Name = "EquipPack"
		main.BackgroundColor3 = V.T.accent
		main.TextColor3 = V.T.onAccent
	else
		main = V.Button(card, V.L.info or V.Txt("Info"), function()
			if compact then V.ShowEmoteSheet(e) else V.ShowCardActions(e) end
			end, 72)
		main.Name = "CardInfo"
		main.Font = Enum.Font.GothamBold
	end
	main.TextSize = textSize
	main.TextTruncate = Enum.TextTruncate.AtEnd
	main.ZIndex = 2
	main.AnchorPoint = Vector2.new(1, 1)
	main.Size = UDim2.fromOffset(fitWidth(main, 20, compact and 52 or 72), buttonHeight)
	main.Position = UDim2.new(1, -8, 1, -8)
	V.Round(main, buttonHeight / 2)

	local side
	-- Phones have no preview panel; the Info sheet previews there, so the card keeps a favorite button instead.
	if e.isPack or compact then
		side = V.Button(card, "", function()
			if e.isPack then V.TogglePackFavorite(e) else
				V.ToggleFavorite(e.id)
				V.RefreshCards()
			end
			end, buttonHeight)
		side.Name = e.isPack and "FavoritePack" or "FavoriteEmote"
		side.Size = UDim2.fromOffset(buttonHeight, buttonHeight)
		local icon = V.Icon(side, favorite and "favoriteOn" or "favorite", compact and 14 or 18, favorite and V.T.accent or V.T.text)
		icon.AnchorPoint = Vector2.new(.5, .5)
		icon.Position = UDim2.fromScale(.5, .5)
		icon.ZIndex = 3
	else
		side = V.Button(card, V.Txt("Preview"), function() V.PreviewEmote(e.id, e.name) end, 80)
		side.Name = "PreviewEmote"
		side.TextSize = textSize
		side.TextTruncate = Enum.TextTruncate.AtEnd
		local iconSize = compact and 14 or 18
		side.Size = UDim2.fromOffset(fitWidth(side, iconSize + 18, compact and 66 or 92), buttonHeight)
		V.Make("UIPadding", {PaddingLeft = UDim.new(0, iconSize + 10), PaddingRight = UDim.new(0, 6)}, side)
		local icon = V.Icon(side, "130042382811233", iconSize, V.T.text)
		icon.AnchorPoint = Vector2.new(0, .5)
		icon.Position = UDim2.new(0, -iconSize - 4, .5, 0)
		icon.ZIndex = 3
	end
	side.ZIndex = 2
	side.AnchorPoint = Vector2.new(1, 1)
	side.Position = UDim2.new(1, -8 - main.Size.X.Offset - 6, 1, -8)
	V.Round(side, buttonHeight / 2)

	V.PolishCard(card, art, image, border, active)
	-- The subtitle already says "Playing"; the artwork badge would cover a small thumbnail.
	local badge = art:FindFirstChild("PlayingBadge")
	if badge then badge:Destroy() end
end
-- Phone emote sheet: the player's own avatar previews the emote above its name, description and actions.
-- The preview world is borrowed from the (hidden) side panel and handed back when the sheet closes.
V.productInfo = {}
function V.ReturnPreviewWorld()
	local p = V.Preview
	local borrowed = p.borrowedBy
	if not borrowed then return end
	p.borrowedBy = nil
	p.onChange = nil
	V.StopPreview()
	if V.previewViewport and V.previewViewport.Parent then
		if p.world then p.world.Parent = V.previewViewport end
		if p.camera then p.camera.Parent = V.previewViewport end
		V.previewViewport.CurrentCamera = p.camera
	end
	V.PreviewCamera()
end
function V.EmoteDescription(id, done)
	local cached = V.productInfo[id]
	if cached ~= nil then done(cached) return end
	task.spawn(function()
		local ok, info = pcall(function()
			return game:GetService("MarketplaceService"):GetProductInfo(tonumber(id), Enum.InfoType.Asset)
		end)
		local text = ok and type(info) == "table" and type(info.Description) == "string" and info.Description or false
		V.productInfo[id] = text
		done(text)
	end)
end
local SHEET = {width = 640, height = 380, pad = 16, viewport = 186, buttons = 40}
function V.ShowEmoteSheet(e)
	if V.modal then V.modal:Destroy() end
	V.ReturnPreviewWorld()
	local p = V.Preview
	local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
	local fit = math.min(1, (viewport.X - 24) / SHEET.width, (viewport.Y - 20) / SHEET.height)
	local shade = V.Make("TextButton", {
		Name = "EmoteSheet", Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(),
		BackgroundTransparency = .4, BorderSizePixel = 0, ZIndex = 20
		}, V.gui)
	local panel = V.Make("Frame", {
		Name = "Panel", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), ClipsDescendants = true,
		Size = UDim2.fromOffset(SHEET.width, SHEET.height), BackgroundColor3 = V.T.bg, BorderSizePixel = 0, ZIndex = 21,
		Active = true -- taps on the sheet itself must not reach the shade, which closes it
		}, shade)
	V.Round(panel, 18)
	V.Stroke(panel, V.T.modalStroke)
	V.Make("UIScale", {Scale = fit}, panel)
	local closed = false
	local function close()
		if closed then return end
		closed = true
		V.ReturnPreviewWorld()
		if V.modal == shade then V.modal = nil end
		shade:Destroy()
	end
	shade.Activated:Connect(close)
	V.modal = shade

	local pad, inner = SHEET.pad, SHEET.width - SHEET.pad * 2
	local view = V.Make("ViewportFrame", {
		Name = "SheetViewport", Position = UDim2.fromOffset(pad, pad), Size = UDim2.fromOffset(inner, SHEET.viewport),
		BackgroundColor3 = V.T.art, BorderSizePixel = 0, Ambient = Color3.fromRGB(190, 190, 190),
		LightColor = Color3.new(1, 1, 1), LightDirection = Vector3.new(-1, -1, -1)
		}, panel)
	V.Round(view, 14)
	local status = V.Label(view, "", 12, true)
	status.Name = "PreviewStatus"
	status.TextXAlignment = Enum.TextXAlignment.Center
	status.Size = UDim2.new(1, 0, 0, 24)
	status.Position = UDim2.new(0, 0, 1, -30)
	local closeButton = V.Action(panel, "close", close, 32)
	closeButton.Name = "CloseSheet"
	closeButton.Position = UDim2.new(1, -pad - 38, 0, pad + 6)

	local title = V.Label(panel, e.name, 20)
	title.Name = "SheetTitle"
	title.Font = Enum.Font.GothamBold
	title.Position = UDim2.fromOffset(pad + 2, pad + SHEET.viewport + 10)
	title.Size = UDim2.new(1, -pad * 2, 0, 28)
	local description = V.Label(panel, V.L.loading, 13, true)
	description.Name = "SheetDescription"
	description.TextWrapped = true
	description.TextYAlignment = Enum.TextYAlignment.Top
	description.Position = UDim2.fromOffset(pad + 2, pad + SHEET.viewport + 42)
	description.Size = UDim2.new(1, -pad * 2, 0, 52)
	V.EmoteDescription(e.id, function(text)
		if description.Parent then
			description.Text = text and text ~= "" and text or (text == "" and V.Txt("No description available.") or V.Txt("Details are currently unavailable."))
		end
	end)

	local row = V.Make("Frame", {
		Name = "SheetActions", BackgroundTransparency = 1, Position = UDim2.new(0, pad, 1, -pad - SHEET.buttons),
		Size = UDim2.new(1, -pad * 2, 0, SHEET.buttons)
		}, panel)
	V.Make("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder
		}, row)
	local buttons = {}
	local function action(order, name, callback)
		local b = V.Button(row, "", callback, 100)
		b.Name = name
		b.LayoutOrder = order
		b.Size = UDim2.new(1 / 5, -7, 1, 0)
		b.TextSize = 13
		b.TextTruncate = Enum.TextTruncate.AtEnd
		V.Round(b, SHEET.buttons / 2)
		buttons[name] = b
		return b
	end
	local function refresh()
		local active = V.state.current and V.state.current.id == e.id
		buttons.SheetPlay.Text = active and V.L.stop or V.L.play
		buttons.SheetFavorite.Text = V.IsFavorite(e.id) and V.Txt("Unfavorite") or V.Txt("Favorite")
		local quick = V.MobileQuick[tostring(e.id)] ~= nil
		buttons.SheetQuick.Text = V.Txt("Quick access") .. (quick and "  −" or "  +")
	end
	local play = action(1, "SheetPlay", function()
		close()
		V.PlayFromCard(e.id)
	end)
	play.BackgroundColor3 = V.T.accent
	play.TextColor3 = V.T.onAccent
	action(2, "SheetFavorite", function()
		V.ToggleFavorite(e.id)
		V.RefreshCards()
		refresh()
	end)
	action(3, "SheetQuick", function()
		V.BindKey(e.id, e.name)
		refresh()
	end)
	action(4, "SheetPlaylist", function()
		close()
		V.AddToPlaylist(e)
	end).Text = V.Txt("Add to playlist")
	action(5, "SheetCopyId", function() V.CopyText(tostring(e.id)) end).Text = V.Txt("Copy ID")
	refresh()
	for _, obj in ipairs(panel:GetDescendants()) do if obj:IsA("GuiObject") then obj.ZIndex = 22 end end

	-- Borrow the preview world and play the emote on the player's avatar.
	if p.world and p.camera then
		p.borrowedBy = shade
		p.world.Parent = view
		p.camera.Parent = view
		view.CurrentCamera = p.camera
		V.PreviewEmote(e.id, e.name)
		V.PreviewCamera()
		status.Text = p.animator and (p.loading and V.L.loading or "") or V.PreviewText().unavailable
		p.onChange = function()
			if closed or not status.Parent then return end
			status.Text = p.loading and V.L.loading or (p.track and "" or V.PreviewText().failed)
		end
	else
		status.Text = V.PreviewText().unavailable
	end
end
function V.RefreshCards()
	if not V.content or (V.state.tab ~= "emotes" and V.state.tab ~= "animations" and V.state.tab ~= "playlists") then return end
	V.Clear(V.content)
	V.UpdateBrowseChrome()
	local isList = V.state.tab == "playlists" and not V.GetSelectedPlaylist()
	V.ContentLayout(not isList)
	if isList then
		V.RenderPlaylists()
		return
	end
	local list = V.Filtered()
	local pageSize = 18
	local pages = math.max(1, math.ceil(#list / pageSize))
	V.state.page = math.clamp(V.state.page, 1, pages)
	V.pageLabel.Text = V.compact and (V.state.page .. " / " .. pages)
		or V.Txt("Page ") .. V.state.page .. " / " .. pages .. "    ·    " .. #list .. V.Txt(" results")
	if #list == 0 then
		V.ContentLayout(false)
		local empty = V.Row(V.content, 180)
		empty.BackgroundTransparency = 1
		local icon = V.Icon(empty, "search", 36)
		icon.Position = UDim2.new(.5, -18, 0, 32)
		local text = V.Label(empty, V.state.loadingCatalog and V.L.loading or V.L.noResult, 16)
		text.TextXAlignment = Enum.TextXAlignment.Center
		text.Position = UDim2.fromOffset(0, 86)
		local selected = V.state.tab == "playlists" and V.GetSelectedPlaylist()
		local hint = V.Label(empty, (selected and #(selected.emotes or {}) == 0)
				and V.Txt("Use the emote card menu to add it to this playlist.")
				or V.Txt("Try another search or category."), 12, true)
		hint.TextXAlignment = Enum.TextXAlignment.Center
		hint.Position = UDim2.fromOffset(0, 118)
	end
	for index = (V.state.page - 1) * pageSize + 1, math.min(#list, V.state.page * pageSize) do
		V.BuildCard(list[index], index)
	end
	for key, b in pairs(V.filters or {}) do
		b.BackgroundColor3 = key == V.state.filter and V.T.raised or V.T.bg
		b.TextColor3 = key == V.state.filter and V.T.text or V.T.dim
		local icon = b:FindFirstChild("Icon")
		if icon and icon:IsA("ImageLabel") then icon.ImageColor3 = b.TextColor3 end
	end
end
function V.GetSelectedPlaylist()
	if not V.state.playlistId then return nil end
	for _, list in ipairs(V.Playlists) do if tostring(list.id) == V.state.playlistId then return list end end
	return nil
end
function V.BaseOpenPlaylist(list)
	V.state.playlistId = tostring(list.id)
	V.ResetBrowseSearch()
	V.RefreshCards()
end
function V.BaseBackToPlaylists()
	V.state.playlistId = nil
	V.ResetBrowseSearch()
	V.RefreshCards()
end
function V.ResetBrowseSearch()
	V.updatingView = true
	V.state.query = ""
	V.state.page = 1
	V.search.Text = ""
	V.content.CanvasPosition = Vector2.zero
	V.updatingView = false
end
function V.RefreshCopyAction()
	if not V.copyAction or not V.copyAction.Parent then return end
	local enabled = V.Settings.copyEmoteEnabled == true
	V.copyAction.BackgroundColor3 = enabled and Color3.fromRGB(27, 85, 55) or V.T.raised
	local copyIcon = V.copyAction:FindFirstChild("Icon")
	if copyIcon then copyIcon.ImageColor3 = enabled and Color3.fromRGB(245, 245, 245) or V.T.text end
	V.copyActionLabel.TextColor3 = enabled and Color3.fromRGB(245, 245, 245) or V.T.text
	V.copyAction:SetAttribute("Enabled", enabled)
	V.copyActionLabel.Text = V.L.copyEmote
end
function V.LayoutCopyAction(open, instant)
	if not V.copyAction then return end
	local visible = V.state.tab == "emotes"
	V.copyAction.Visible = visible
	local textWidth = game:GetService("TextService"):GetTextSize(V.L.copyEmote, 11, Enum.Font.Gotham, Vector2.new(300, 40)).X
	local width = visible and open and math.clamp(math.ceil(textWidth) + 56, 136, 220) or 40
	V.Motion.To(V.copyAction, {
		Size = UDim2.fromOffset(width, 40)
		}, V.Motion.tokens.press, "out", "expand", nil, instant or V.Motion.Reduced())
	V.Motion.To(V.copyActionLabel, {TextTransparency = visible and open and 0 or 1}, V.Motion.tokens.press, "out", "expand", nil, instant)
	local action = V.ActionWidth()
	V.copyAction.Position = UDim2.new(1, -(action + 12), 0, 0)
	V.Motion.To(V.search, {
		Size = UDim2.new(1, -(visible and (action + 24 + width) or (action + 12)), 0, 40)
		}, V.Motion.tokens.press, "out", "copyLayout", nil, instant or V.Motion.Reduced())
end
function V.BaseBrowseChrome()
	if not (V.window and V.content and V.heading) then return end
	V.SyncTabTexts()
	local tab = V.state.tab
	local emotes = tab == "emotes"
	local animations = tab == "animations"
	local playlists = tab == "playlists"
	local friends = tab == "friends"
	local selected = playlists and V.GetSelectedPlaylist() or nil
	local index = playlists and not selected
	V.searchRow.Visible = tab ~= "settings"
	V.submit.Visible = not animations and tab ~= "settings"
	V.search.Size = UDim2.new(1, animations and 0 or -(V.ActionWidth() + 12), 0, 40)
	V.filterBar.Visible = emotes
	if V.friendFilterBar then V.friendFilterBar.Visible = friends end
	V.playlistBar.Visible = selected ~= nil and playlists
	V.playlistEdit.Visible = selected ~= nil and tonumber(selected.creatorId) == player.UserId
	V.footer.Visible = emotes or animations or playlists
	V.prevButton.Visible = not index
	V.nextButton.Visible = not index
	local top = (emotes or selected or friends) and 202 or ((animations or playlists) and 158 or 106)
	V.content.Position = UDim2.fromOffset(194, top)
	V.content.Size = UDim2.new(1, -216, 1, -top - 140)
	V.heading.Text = emotes and V.Txt("Emote library")
		or (animations and V.L.animations
			or (playlists and (selected and selected.name or V.Txt("Playlists")) or (friends and V.Txt("Friends") or V.Txt("Settings"))))
	V.search.PlaceholderText = friends and V.L.username
		or (animations and V.Txt("Search animation packs...")
			or (playlists and (selected and V.Txt("Search this playlist...") or V.Txt("Search playlists...")) or V.L.search))
	V.submit.Text = friends and V.L.addFriend or (playlists and (selected and V.Txt("Play all") or V.L.newList) or V.L.random)
	if V.randomIcon then
		local iconOnly = emotes and V.compact
		V.randomIcon.Visible = emotes
		V.submit.ActionPadding.PaddingLeft = UDim.new(0, emotes and not iconOnly and 22 or 0)
		V.randomIcon.Position = iconOnly and UDim2.new(.5, -9, .5, -9) or UDim2.new(0, -13, .5, -9)
		if iconOnly then V.submit.Text = "" end
	end
	V.submit.Size = UDim2.fromOffset(V.ActionWidth(), 40)
	V.LayoutCopyAction(false, true)
	V.RefreshCopyAction()
end
function V.RenderPlaylists()
	local lists = {}
	for _, list in ipairs(V.Playlists) do
		if V.state.query == "" or tostring(list.name):lower():find(V.state.query, 1, true) then lists[#lists + 1] = list end
	end
	if V.state.sort == "az" then table.sort(lists, function(a, b) return tostring(a.name):lower() < tostring(b.name):lower() end) end
	V.pageLabel.Text = tostring(#lists) .. " " .. V.Txt("playlists")
	if #lists == 0 then
		V.Section(V.content, V.state.query ~= "" and V.L.noResult or V.Txt("No playlists yet. Create your first playlist."))
	end
	for index, list in ipairs(lists) do
		local row = V.Row(V.content, 76)
		row.Name = "Playlist_" .. tostring(list.id)
		row.LayoutOrder = index
		V.Stroke(row)
		local open = V.Button(row, "", function() V.OpenPlaylist(list) end)
		open.Name = "OpenPlaylist"
		open.Size = UDim2.new(1, -156, 1, 0)
		open.BackgroundTransparency = 1
		local art = V.Make("Frame", {
			BackgroundColor3 = V.T.raised, BorderSizePixel = 0, Position = UDim2.fromOffset(12, 12),
			Size = UDim2.fromOffset(52, 52)
			}, open)
		V.Round(art, 10)
		local first = tonumber((list.emotes or {})[1])
		if first then
			V.Make("ImageLabel", {
				Name = "Cover", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
				Image = "rbxthumb://type=Asset&id=" .. first .. "&w=150&h=150"
				}, art)
		else
			local icon = V.Shape(art, "list", 24, V.T.dim)
			icon.Position = UDim2.fromOffset(14, 14)
		end
		local title = V.Label(open, list.name, 14)
		title.Position = UDim2.fromOffset(78, 12)
		title.Size = UDim2.new(1, -108, 0, 24)
		local sub = V.Label(open, tostring(#(list.emotes or {})) .. " emote · " .. tostring(list.creator or ""), 11, true)
		sub.Position = UDim2.fromOffset(78, 39)
		sub.Size = UDim2.new(1, -108, 0, 20)
		local chevron = V.Shape(open, "next", 16, V.T.dim)
		chevron.Position = UDim2.new(1, -20, .5, -8)
		local play = V.Action(row, "play", function() V.StartPlaylist(list.name, list.emotes or {}) end, 34)
		V.Right(play)
		if tonumber(list.creatorId) == player.UserId then
			local edit = V.Button(row, V.Txt("Edit"), function() V.EditPlaylist(list) end, 76)
			V.Right(edit, 60)
		else
			local favorite = table.find(V.FavoritePlaylists or {}, tostring(list.id)) ~= nil
			local fav = V.Button(row, "", function()
				local data = V.Call("POST", "/emote/playlist/favorite", {playlistId = list.id, action = favorite and "remove" or "add"})
				if data and data.ok then
					V.LoadPlaylists()
					V.RefreshCards()
				else V.Notify(V.L.netFail, "") end
				end, 34)
			fav.Size = UDim2.fromOffset(34, 34)
			V.Right(fav, 60)
			local icon = V.Icon(fav, favorite and "favoriteOn" or "favorite", 18)
			icon.Position = UDim2.fromOffset(8, 8)
		end
	end
end
function V.RenderSettings()
	V.BaseRenderSettings()
	local icons = {
		[V.L.speed] = "111124612583994",
		[V.L.loop] = "75357771914987",
		[V.L.stopOnWalk] = "animations",
		[V.L.hud] = "131709076364943",
		[V.L.notifications] = "111068254790965",
		[V.Txt("Reduce motion")] = "134140435588228",
		[V.L.theme] = "84339441643404",
		[V.L.language] = "128613818761320",
		[V.Txt("Menu key")] = "key",
	}
	for _, row in ipairs(V.content:GetChildren()) do
		if row:IsA("Frame") then
			local title = row:FindFirstChildWhichIsA("TextLabel")
			local label = title and title.Text
			local separator = label and label:find(" · ", 1, true)
			if separator then label = label:sub(1, separator - 1) end
			local iconId = label and icons[label]
			if title and iconId then
				title.Position += UDim2.fromOffset(32, 0)
				title.Size -= UDim2.fromOffset(32, 0)
				local oldIcon = row:FindFirstChild("Icon")
				if oldIcon then oldIcon:Destroy() end
				local icon
				if iconId == "play" or iconId == "animations" then
					icon = V.Shape(row, iconId, 20, V.T.dim)
				else icon = V.Icon(row, iconId, 20, V.T.dim) end
				icon.Position = UDim2.new(0, 14, .5, -10)
			end
			V.Stroke(row)
			for _, b in ipairs(row:GetChildren()) do
				if b:IsA("TextButton") and b.Text == V.Txt("On") then
					b.BackgroundColor3 = V.T.accent
					b.TextColor3 = V.T.onAccent
				end
			end
		end
	end
end
function V.BaseSelectTab(tab)
	V.SyncTabTexts()
	local changed = V.state.tab ~= tab
	V.state.tab = tab
	if changed then
		V.HideTrends()
		V.ResetBrowseSearch()
	end
	V.ContentLayout(false)
	V.UpdateBrowseChrome()
	if tab == "settings" then V.RenderSettings() else V.RefreshCards() end
	for id, b in pairs(V.tabButtons) do
		local selected = id == tab
		b.BackgroundColor3 = selected and V.T.raised or V.T.panel
		b.TextColor3 = selected and V.T.text or V.T.dim
		b:FindFirstChild("Marker").Visible = selected
		local icon = b:FindFirstChild("Icon")
		if icon and icon:IsA("ImageLabel") then icon.ImageColor3 = selected and V.T.accent or V.T.dim end
	end
	if tab == "playlists" and not V.playlistsLoading then
		V.playlistsLoading = true
		task.spawn(function()
			local ok = V.LoadPlaylists()
			V.playlistsLoading = false
			if not V.Alive() or V.state.tab ~= "playlists" then return end
			V.RefreshCards()
			if not ok then V.Notify(V.L.netFail, "") end
		end)
	end
end
-- ===============================================================
-- MENU BUILD
-- ===============================================================
-- V.BuildUI (further below) builds the menu in layers, in this order:
--   V.BuildWindow        window, sidebar, search, filters, content, playback bar, open button
--   V.BuildMotionLayout  animated navigation highlight, content surface, progress bar
--   V.BuildCloudStatus   usage card and Vexro Cloud status in the sidebar
--   V.BuildPreviewPanel  character preview next to the window
--   V.ApplyGlassTheme    transparency for the Dark Glass theme
--   V.BuildChatLauncher  Vexro Chat launcher under the preview
--   V.BuildExtras / V.BuildMobileQuickUI
-- V.UpdateScale lays out whatever of this exists, so it can run at any point of the build.

-- Before the preview panel exists: only fit the window itself on screen.
local function fitWindowOnly(viewport)
	local L, size = V.Layout, V.window.Size
	local zoom = V.windowZoom and V.windowZoom.Value or 1
	V.scale.Scale = math.clamp(math.min((viewport.X - L.screenMarginX) / size.X.Offset,
		(viewport.Y - L.screenMarginY) / size.Y.Offset, 1), .25, 1) * zoom
end

-- Desktop layout: the window plus the preview panel to its right, scaled together and kept on screen.
-- Phones and small windows use the compact layout instead (V.UpdateCompactScale).
local function fitWithPreview(viewport)
	if V.UpdateCompactScale(viewport) then return end
	local L = V.Layout
	local side = L.panelGap + L.sideWidth
	local fit = math.clamp(math.min((viewport.X - L.screenMarginX) / (L.windowWidth + side), (viewport.Y - L.screenMarginY) / L.windowHeight,
		math.clamp(tonumber(V.uiScale) or 1, .65, 1.15)), .2, 1.15) * V.windowZoom.Value
	V.scale.Scale = fit
	V.previewScale.Scale = fit
	local half = L.windowWidth * fit * .5
	local center = V.window.Position.X.Scale * viewport.X + V.window.Position.X.Offset
	center = math.clamp(center, 12 + half, math.max(12 + half, viewport.X - 12 - half - side * fit))
	local halfHeight = L.windowHeight * fit * .5
	local centerY = V.window.Position.Y.Scale * viewport.Y + V.window.Position.Y.Offset
	centerY = math.clamp(centerY, 12 + halfHeight, math.max(12 + halfHeight, viewport.Y - 12 - halfHeight))
	V.window.Position = UDim2.fromOffset(center, centerY)
	V.previewPanel.Position = UDim2.fromOffset(center + half + L.panelGap * fit, centerY - halfHeight)
	V.previewPanel.Visible = V.window.Visible
end

-- The chat launcher sits under the preview panel; hidden in the compact layout.
local function placeChatLauncher()
	V.ClampOpenMenu()
	local fit = V.scale.Scale
	V.chatScale.Scale = fit
	V.chatPanel.Position = V.previewPanel.Position + UDim2.fromOffset(0, (V.Layout.previewHeight + V.Layout.panelGap) * fit)
	V.chatPanel.Visible = V.window.Visible and not V.compact
end

-- Runs every frame and after any layout change.
function V.UpdateScale()
	if not (V.window and V.scale) then return end
	local hasPreview = V.previewPanel ~= nil and V.previewScale ~= nil
	local cam = workspace.CurrentCamera
	if cam then
		if hasPreview then fitWithPreview(cam.ViewportSize) else fitWindowOnly(cam.ViewportSize) end
	end
	if hasPreview and V.chatPanel and V.chatScale then placeChatLauncher() end
	if V.mobileQuickRail and V.mobileQuickRail.Parent then V.LayoutMobileQuick() end
end

-- Layer 1: the window and everything in it.
function V.BuildWindow()
	if V.gui then V.gui:Destroy() end
	V.Settings.theme = V.ResolveThemeName(V.Settings.theme)
	V.T = table.clone(V.Themes[V.Settings.theme])
	V.gui = V.Make("ScreenGui", {
		Name = "VexroEmotes", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 100,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		}, playerGui)
	-- Draw UI directly so low graphics quality cannot downsample a group texture.
	V.window = V.Make("Frame", {
		ClipsDescendants = true, Name = "Window", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
		Size = UDim2.fromOffset(V.Layout.windowWidth, V.Layout.windowHeight), BackgroundColor3 = V.T.bg, BorderSizePixel = 0
		}, V.gui)
	V.Round(V.window, 18)
	V.Stroke(V.window)
	V.scale = V.Make("UIScale", {}, V.window)
	V.UpdateScale()
	V.BuildSidebar()
	local drag = V.BuildHeader()
	V.BuildSearchRow()
	V.BuildFilterBars()
	V.BuildContentArea()
	V.BuildPlaybackBar()
	V.BuildOpenButton()
	V.AttachWindowDrag(drag)
	V.SelectTab(V.state.tab)
	V.RefreshHUD()
end

-- Sidebar: brand, navigation tabs and profile.
function V.BuildSidebar()
	local sidebar = V.Make("Frame", {
		Name = "Sidebar", Size = UDim2.new(0, 184, 1, 0), BackgroundColor3 = V.T.panel, BorderSizePixel = 0
		}, V.window)
	V.Round(sidebar, 18)
	-- Squares off the sidebar's right corners where it meets the content.
	V.Make("Frame", {
		Name = "SidebarCornerFill", Size = UDim2.new(0, 16, 1, 0), Position = UDim2.new(1, -16, 0, 0), BackgroundColor3 = V.T.panel,
		BorderSizePixel = 0
		}, sidebar)
	local logo = V.Make("Frame", {
		Name = "BrandLogo", Position = UDim2.fromOffset(20, 24), Size = UDim2.fromOffset(40, 40),
		BackgroundColor3 = V.T.accent, BorderSizePixel = 0
		}, sidebar)
	V.Round(logo, 12)
	local mark = V.Icon(logo, "emote", 28, V.T.onAccent)
	mark.Position = UDim2.fromOffset(6, 6)
	local brand = V.Label(sidebar, "VEXRO", 22)
	brand.Name = "BrandName"
	brand.Font = Enum.Font.GothamBold
	brand.Position = UDim2.fromOffset(70, 22)
	brand.Size = UDim2.fromOffset(104, 28)
	local version = V.Label(sidebar, "EMOTE  /  V6", 10, true)
	version.Name = "BrandVersion"
	version.Position = UDim2.fromOffset(71, 51)
	version.Size = UDim2.fromOffset(98, 18)
	V.workspaceCaption = V.Label(sidebar, V.Txt("WORKSPACE"), 9, true)
	V.workspaceCaption.Position = UDim2.fromOffset(20, 104)
	V.tabButtons = {}
	for index, entry in ipairs({
		{"emotes", V.Txt("Emotes"), "emote"},
		{"playlists", V.Txt("Playlists"), "list"},
		{"settings", V.Txt("Settings"), "settings"}
	}) do
		local b = V.Button(sidebar, entry[2], function() V.SelectTab(entry[1]) end, 160)
		b.Name = entry[1]
		b.Position = UDim2.fromOffset(12, 137 + (index - 1) * 52)
		b.Size = UDim2.fromOffset(160, 44)
		b.TextSize = 14
		b.ZIndex = 2
		b.TextXAlignment = Enum.TextXAlignment.Left
		V.Make("UIPadding", {PaddingLeft = UDim.new(0, 44)}, b)
		local icon = (entry[3] == "friends" or entry[3] == "list" or entry[3] == "animations")
			and V.Shape(b, entry[3], 20, V.T.dim) or V.Icon(b, entry[3], 20)
		icon.Position = UDim2.fromOffset(-30, 12)
		local marker = V.Make("Frame", {
			Name = "Marker", Position = UDim2.fromOffset(-44, 13), Size = UDim2.fromOffset(3, 18),
			BackgroundColor3 = V.T.accent, BorderSizePixel = 0
			}, b)
		V.Round(marker, 3)
		V.tabButtons[entry[1]] = b
	end
	local avatar = V.Make("ImageLabel", {
		Name = "ProfileAvatar", Position = UDim2.new(0, 16, 1, -128), Size = UDim2.fromOffset(44, 44),
		BackgroundColor3 = V.T.raised, Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150",
		BorderSizePixel = 0
		}, sidebar)
	V.Round(avatar, 22)
	local username = V.Label(sidebar, player.DisplayName, 14)
	username.Name = "ProfileName"
	username.Position = UDim2.new(0, 70, 1, -128)
	username.Size = UDim2.fromOffset(104, 24)
	V.stats = V.Label(sidebar, "@" .. player.Name, 11, true)
	V.stats.Position = UDim2.new(0, 70, 1, -102)
	V.stats.Size = UDim2.fromOffset(104, 20)
end

-- Title bar (drag handle), heading and the minimize / close buttons. Returns the drag handle.
function V.BuildHeader()
	local drag = V.Make("Frame", {
		Name = "TitleBar", BackgroundTransparency = 1, Position = UDim2.fromOffset(172, 0),
		Size = UDim2.new(1, -262, 0, 82), Active = true
		}, V.window)
	V.heading = V.Label(V.window, "", 24)
	V.heading.Font = Enum.Font.GothamBold
	V.heading.Position = UDim2.fromOffset(208, 18)
	V.heading.Size = UDim2.new(1, -330, 0, 34)
	V.headingSub = V.Label(V.window, "", 12, true)
	V.headingSub.Position = UDim2.fromOffset(195, 65)
	V.headingSub.Size = UDim2.new(1, -290, 0, 20)
	V.headingSub.Visible = false
	local hide = V.Action(V.window, "minus", function() V.SetWindowVisible(false) end, 40)
	hide.Name = "MinimizeMenu"
	hide.ZIndex = 6
	hide.Position = UDim2.new(1, -108, 0, 8)
	hide.BackgroundTransparency = 1
	hide.Icon.Size = UDim2.fromOffset(24, 24)
	local close = V.Button(V.window, "", function() V.Confirm(V.Txt("Close Vexro?"), function() _genv().VexroEmotesCleanup() end) end, 40)
	close.Name = "CloseMenu"
	close.ZIndex = 6
	close.Size = UDim2.fromOffset(40, 40)
	close.Position = UDim2.new(1, -60, 0, 8)
	close.BackgroundTransparency = 1
	local ci = V.Shape(close, "close", 24, V.T.text)
	ci.Position = UDim2.fromOffset(8, 8)
	return drag
end

-- Search box, the primary action button (random emote / add friend / new playlist) and the copy emote toggle.
function V.BuildSearchRow()
	V.searchRow = V.Make("Frame", {
		Name = "SearchRow", BackgroundTransparency = 1, Position = UDim2.fromOffset(208, 64),
		Size = UDim2.new(1, -232, 0, 44)
		}, V.window)
	V.search = V.Input(V.searchRow, V.L.search, 146)
	V.search.Size = UDim2.new(1, -146, 0, 40)
	V.search.BackgroundColor3 = V.T.input
	V.search.TextSize = 14
	V.Stroke(V.search)
	V.search.UIPadding.PaddingLeft = UDim.new(0, 38)
	V.AttachTrends()
	local searchIcon = V.Icon(V.search, "search", 26)
	searchIcon.Position = UDim2.fromOffset(-30, 7)
	V.submit = V.Button(V.searchRow, V.L.random, function()
		if V.state.tab == "friends" then
			local _, message = V.AddFriend(V.search.Text)
			V.Notify(message, "")
		elseif V.state.tab == "playlists" then
			local selected = V.GetSelectedPlaylist()
			if selected then V.StartPlaylist(selected.name, selected.emotes or {}) else V.NewPlaylist() end
		else V.PlayRandom() end
		end, 134)
	V.Right(V.submit, 0)
	V.submit.Size = UDim2.fromOffset(134, 40)
	V.submit.BackgroundColor3 = V.T.accent
	V.submit.TextColor3 = V.T.onAccent
	V.submit.Name = "BrowseAction"
	V.submit.TextSize = 11
	V.Make("UIPadding", {Name = "ActionPadding", PaddingLeft = UDim.new(0, 22)}, V.submit)
	V.randomIcon = V.Shape(V.submit, "dice", 18, V.T.onAccent)
	V.randomIcon.Name = "RandomDice"
	V.randomIcon.Position = UDim2.new(0, -13, .5, -9)
	V.copyAction = V.Button(V.searchRow, "", function()
		V.Settings.copyEmoteEnabled = not V.Settings.copyEmoteEnabled
		V.ApplyCopySetting()
		V.SaveData()
		end, 40)
	V.copyAction.Name = "CopyEmoteToggle"
	V.copyAction.AnchorPoint = Vector2.new(1, 0)
	V.copyAction.Position = UDim2.new(1, -146, 0, 0)
	V.copyAction.Size = UDim2.fromOffset(40, 40)
	V.copyAction.ClipsDescendants = true
	local copyIcon = V.Icon(V.copyAction, V.Assets.copyEmote, 40, Color3.fromRGB(245, 245, 245))
	copyIcon.Position = UDim2.fromOffset(0, 0)
	V.copyActionLabel = V.Label(V.copyAction, V.L.copyEmote, 11)
	V.copyActionLabel.Name = "ActionLabel"
	V.copyActionLabel.Position = UDim2.fromOffset(44, 0)
	V.copyActionLabel.Size = UDim2.new(1, -50, 1, 0)
	V.copyActionLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
	V.copyActionLabel.TextTransparency = 1
	V.copyAction.MouseEnter:Connect(function() if V.Motion.PointerFine() then V.LayoutCopyAction(true) end end)
	V.copyAction.MouseLeave:Connect(function() V.LayoutCopyAction(false) end)
	V.RefreshCopyAction()
	V.search:GetPropertyChangedSignal("Text"):Connect(function()
		if not V.updatingView and (V.state.tab == "emotes" or V.state.tab == "animations" or V.state.tab == "playlists") then
			V.state.query = V.search.Text:lower()
			V.state.page = 1
			V.RefreshCards()
		end
	end)
	V.search.FocusLost:Connect(function(enter)
		if enter and V.state.tab == "friends" then
			task.spawn(function()
				local _, message = V.AddFriend(V.search.Text)
				V.Notify(message, "")
			end)
		end
	end)
end

-- Filter chips of the emote list, the friends filters and the playlist toolbar. They share one line.
function V.BuildFilterBars()
	V.filterBar = V.Make("ScrollingFrame", {
		Name = "Filters", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(208, 116),
		Size = UDim2.new(1, -232, 0, 48), AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(),
		ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X
		}, V.window)
	V.Make("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5)
		}, V.filterBar)
	V.filters = {}
	for index, entry in ipairs({
		{"all", V.L.all, "emote", 81}, {"favorites", V.L.favorites, "favorite", 110}, {"recent", V.L.recent, "recent", 80},
		{"keys", V.L.keys, "key", 88}
	}) do
		local b = V.Button(V.filterBar, entry[2], function()
			V.state.filter = entry[1]
			V.state.page = 1
			V.content.CanvasPosition = Vector2.zero
			V.RefreshCards()
			end, entry[4])
		b.LayoutOrder = index
		b.TextXAlignment = Enum.TextXAlignment.Left
		V.Make("UIPadding", {PaddingLeft = UDim.new(0, 31)}, b)
		local icon = entry[3] == "list" and V.Shape(b, "list", 16, V.T.dim) or V.Icon(b, entry[3], 16)
		icon.Position = UDim2.fromOffset(-21, 9)
		V.filters[entry[1]] = b
	end
	V.playlistBar = V.Make("Frame", {
		Name = "PlaylistToolbar", BackgroundTransparency = 1, Position = UDim2.fromOffset(208, 116),
		Size = UDim2.new(1, -232, 0, 34), Visible = false
		}, V.window)
	local back = V.Button(V.playlistBar, V.Txt("Back to playlists"), V.BackToPlaylists, 174)
	back.Name = "BackToPlaylists"
	back.TextXAlignment = Enum.TextXAlignment.Left
	V.Make("UIPadding", {PaddingLeft = UDim.new(0, 30)}, back)
	local backIcon = V.Shape(back, "prev", 16, V.T.dim)
	backIcon.Position = UDim2.fromOffset(-21, 9)
	V.playlistEdit = V.Button(V.playlistBar, V.Txt("Edit / Share"), function()
		local selected = V.GetSelectedPlaylist()
		if selected then V.EditPlaylist(selected) end
		end, 138)
	V.Right(V.playlistEdit, 0)
end

-- The scrolling card area and the pagination row under it.
function V.BuildContentArea()
	V.content = V.Make("ScrollingFrame", {
		Name = "Content", BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(), ScrollBarThickness = 3, ScrollBarImageColor3 = V.T.raised, ClipsDescendants = true
		}, V.window)
	V.Make("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2), PaddingBottom = UDim.new(0, 4)}, V.content)
	V.footer = V.Make("Frame", {
		Name = "Pagination", BackgroundTransparency = 1, Position = UDim2.new(0, 208, 1, -124),
		Size = UDim2.new(1, -232, 0, 30)
		}, V.window)
	V.pageLabel = V.Label(V.footer, "", 11, true)
	V.pageLabel.Size = UDim2.new(1, -128, 0, 28)
	local sort = V.Button(V.footer, "A–Z", function()
		V.state.sort = if V.state.sort == "az" then nil else "az"
		V.RefreshCards()
		end, 42)
	V.Right(sort, 85)
	sort.Size = UDim2.fromOffset(42, 28)
	sort.BackgroundTransparency = 1
	local prev = V.Action(V.footer, "prev", function()
		V.state.page = math.max(1, V.state.page - 1)
		V.content.CanvasPosition = Vector2.zero
		V.RefreshCards()
		end, 28)
	V.Right(prev, 42)
	local nextButton = V.Action(V.footer, "next", function()
		V.state.page += 1
		V.content.CanvasPosition = Vector2.zero
		V.RefreshCards()
		end, 28)
	V.Right(nextButton, 4)
	V.prevButton = prev
	V.nextButton = nextButton
end

-- Playback bar: now playing, walk-stop, advanced settings, speed, pause, stop and loop.
function V.BuildPlaybackBar()
	V.hud = V.Make("Frame", {
		Name = "Playback", Position = UDim2.new(0, 208, 1, -82), Size = UDim2.new(1, -232, 0, 64),
		BackgroundColor3 = V.T.dock, BorderSizePixel = 0
		}, V.window)
	V.Round(V.hud, 13)
	V.Stroke(V.hud)
	V.hudImage = V.Make("ImageLabel", {
		BackgroundColor3 = V.T.raised, BorderSizePixel = 0, Position = UDim2.fromOffset(10, 9),
		Size = UDim2.fromOffset(44, 44), ScaleType = Enum.ScaleType.Fit
		}, V.hud)
	V.Round(V.hudImage, 9)
	V.hudTitle = V.Label(V.hud, "", 14)
	V.hudTitle.Font = Enum.Font.GothamMedium
	V.hudTitle.Position = UDim2.fromOffset(66, 10)
	V.hudTitle.Size = UDim2.new(1, -426, 0, 23)
	V.hudTitle.TextTruncate = Enum.TextTruncate.AtEnd
	V.hudSub = V.Label(V.hud, "", 10, true)
	V.hudSub.Position = UDim2.fromOffset(66, 34)
	V.hudSub.Size = UDim2.new(1, -426, 0, 18)
	V.hudSub.TextTruncate = Enum.TextTruncate.AtEnd
	V.hudWalk = V.Action(V.hud, "walk", function() V.TogglePlaybackSetting("stopOnWalk") end, 32)
	V.hudWalk.Name = "StopOnWalk"
	V.Right(V.hudWalk, 214)
	V.hudWalk.BackgroundTransparency = 1
	V.Make("Frame", {
		Name = "Slash", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
		Size = UDim2.fromOffset(23, 2), Rotation = -45, BackgroundColor3 = V.T.text, BorderSizePixel = 0,
		ZIndex = V.hudWalk.Icon.ZIndex + 1
		}, V.hudWalk)
	V.Round(V.hudWalk.Slash, 2)
	V.hudAdvanced = V.Action(V.hud, "sliders", function() V.ShowPlaybackSettings() end, 32)
	V.hudAdvanced.Name = "AdvancedPlayback"
	V.Right(V.hudAdvanced, 252)
	V.hudAdvanced.BackgroundTransparency = 1
	V.Make("Frame", {
		Name = "CustomDot", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(1, -5, 0, 5), Size = UDim2.fromOffset(7, 7),
		BackgroundColor3 = V.T.accent, BorderSizePixel = 0, Visible = false, ZIndex = V.hudAdvanced.Icon.ZIndex + 1
		}, V.hudAdvanced)
	V.Round(V.hudAdvanced.CustomDot, 4)
	V.hudSpeed = V.Button(V.hud, "1x", function()
		V.SetSpeed(V.Settings.speed >= 2 and .5 or V.Settings.speed + .25)
		V.RefreshHUD()
		end, 44)
	V.hudSpeed.Name = "PlaybackSpeed"
	V.Right(V.hudSpeed, 160)
	V.hudSpeed.BackgroundTransparency = 1
	V.pauseButton = V.Button(V.hud, "", function() if V.state.current then V.SetPaused(not V.state.paused) else V.PlayRandom() end end, 44)
	V.pauseButton.Name = "PlaybackPause"
	V.pauseButton.Size = UDim2.fromOffset(44, 44)
	V.Right(V.pauseButton, 104)
	V.pauseButton.BackgroundColor3 = V.T.accent
	local stop = V.Action(V.hud, "stop", function() V.StopEmote(false) end, 36)
	V.Right(stop, 54)
	stop.BackgroundTransparency = 1
	V.hudLoop = V.Button(V.hud, "", function() V.TogglePlaybackSetting("loopEmote") end, 32)
	V.hudLoop.Name = "PlaybackLoop"
	V.hudLoop.Size = UDim2.fromOffset(32, 32)
	V.Right(V.hudLoop, 12)
	local loopIcon = V.Icon(V.hudLoop, V.Assets.loop, 19)
	loopIcon.AnchorPoint = Vector2.new(.5, .5)
	loopIcon.Position = UDim2.fromScale(.5, .5)
	V.Make("Frame", {
		Name = "Slash", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
		Size = UDim2.fromOffset(23, 2), Rotation = -45, BackgroundColor3 = V.T.text, BorderSizePixel = 0,
		ZIndex = loopIcon.ZIndex + 1
		}, V.hudLoop)
	V.Round(V.hudLoop.Slash, 2)
end

-- Floating button that opens and closes the menu. It can be dragged; a drag does not count as a click.
-- Floating button that opens and closes the menu. It can be dragged; a drag does not count as a click.
function V.BuildOpenButton()
	V.open = V.Button(V.gui, "", function()
		if os.clock() < (V.openClickBlockedUntil or 0) then return end
		V.SetWindowVisible(not V.windowRequestedVisible)
		end, 40)
	V.open.Name = "OpenMenu"
	V.open.Size = UDim2.fromOffset(40, 40)
	V.open.Position = V.openPosition or UDim2.new(0, 14, .5, -30)
	V.Round(V.open, 10)
	V.Stroke(V.open)
	V.Make("TextLabel", {
		Name = "4ktJ", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = "J",
		Font = Enum.Font.GothamBlack, TextSize = 18, TextColor3 = V.T.accent
		}, V.open)
	V.ClampOpenMenu = function()
		local camera = workspace.CurrentCamera
		if not camera or not V.open or not V.open.Parent then return end
		local viewport = camera.ViewportSize
		local p = V.open.Position
		local x = math.clamp(p.X.Scale * viewport.X + p.X.Offset, 8, math.max(8, viewport.X - 68))
		local y = math.clamp(p.Y.Scale * viewport.Y + p.Y.Offset, 8, math.max(8, viewport.Y - 68))
		V.open.Position = UDim2.fromOffset(x, y)
		V.openPosition = V.open.Position
	end
	V.ClampOpenMenu()
	local openInput, openOrigin, openStart, openMoved
	V.open.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			openInput = input
			openOrigin = input.Position
			openStart = V.open.Position
			openMoved = false
		end
	end)
	if V.openDragMove then V.openDragMove:Disconnect() end
	if V.openDragEnd then V.openDragEnd:Disconnect() end
	V.openDragMove = UserInputService.InputChanged:Connect(function(input)
		if openInput and (input == openInput
				or (openInput.UserInputType == Enum.UserInputType.MouseButton1
					and input.UserInputType == Enum.UserInputType.MouseMovement)) then
			local delta = input.Position - openOrigin
			if openMoved or delta.Magnitude > 5 then
				openMoved = true
				V.openClickBlockedUntil = os.clock() + .3
				V.open.Position = openStart + UDim2.fromOffset(delta.X, delta.Y)
				V.ClampOpenMenu()
				openOrigin = input.Position
				openStart = V.open.Position
			end
		end
	end)
	V.openDragEnd = UserInputService.InputEnded:Connect(function(input)
		if input == openInput then
			if openMoved then
				V.openClickBlockedUntil = os.clock() + .3
				V.StorePanelPositions()
			end
			openInput = nil
		end
	end)
end

-- Dragging the window by its title bar.
function V.AttachWindowDrag(drag)
	local dragging, origin, startPosition
	drag.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = input
			origin = input.Position
			startPosition = V.window.Position
		end
	end)
	if V.dragMove then V.dragMove:Disconnect() end
	if V.dragEnd then V.dragEnd:Disconnect() end
	V.dragMove = UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input == dragging) then
			local d = input.Position - origin
			V.window.Position = startPosition + UDim2.fromOffset(d.X, d.Y)
			V.UpdateScale()
			origin = input.Position
			startPosition = V.window.Position
		end
	end)
	V.dragEnd = UserInputService.InputEnded:Connect(function(input)
		if input == dragging then
			dragging = nil
			V.StorePanelPositions()
		end
	end)
end

-- Shared motion tokens. Easing curves match the design tokens exactly.
V.Motion = {jobs = {}, channels = setmetatable({}, {__mode = "k"}), pressed = setmetatable({}, {__mode = "k"})}
local Motion = V.Motion
Motion.tokens = {press = .16, feedback = .10, enter = .25, exit = .16, tab = .16}
Motion.curves = {out = {.23, 1, .32, 1}, inout = {.77, 0, .175, 1}}
function Motion.Reduced()
	if V.Settings.reduceMotion then return true end
	local ok, reduced = pcall(function() return game:GetService("GuiService").ReducedMotionEnabled end)
	return ok and reduced == true
end
function Motion.Ease(alpha, name)
	if alpha <= 0 then return 0 elseif alpha >= 1 then return 1 end
	local c = Motion.curves[name or "out"] or Motion.curves.out
	local low, high = 0, 1
	for _ = 1, 18 do
		local t = (low + high) * .5
		local u = 1 - t
		local x = 3 * u * u * t * c[1] + 3 * u * t * t * c[3] + t * t * t
		if x < alpha then low = t else high = t end
	end
	local t = (low + high) * .5
	local u = 1 - t
	return 3 * u * u * t * c[2] + 3 * u * t * t * c[4] + t * t * t
end
function Motion.Stop(object, channel)
	local slots = Motion.channels[object]
	local job = slots and slots[channel or "default"]
	if job then
		job.cancelled = true
		slots[channel or "default"] = nil
	end
end
function Motion.Clear()
	for _, job in ipairs(Motion.jobs) do job.cancelled = true end
	Motion.jobs = {}
	Motion.channels = setmetatable({}, {__mode = "k"})
	Motion.pressed = setmetatable({}, {__mode = "k"})
	if Motion.connection then
		Motion.connection:Disconnect()
		Motion.connection = nil
	end
end
function Motion.To(object, goals, duration, curve, channel, complete, instant)
	channel = channel or "default"
	Motion.Stop(object, channel)
	if not object or not object.Parent then return end
	local from, targets = {}, {}
	local reduced = Motion.Reduced()
	for prop, value in pairs(goals) do
		if instant or (reduced and (prop == "Position" or prop == "Scale" or object:IsA("NumberValue"))) then
			object[prop] = value
		else
			from[prop] = object[prop]
			targets[prop] = value
		end
	end
	if instant or next(targets) == nil then
		if complete then complete() end
		return
	end
	local job = {
		object = object, from = from, goals = targets, start = os.clock(), duration = duration, curve = curve or "out",
		channel = channel, complete = complete
	}
	Motion.channels[object] = Motion.channels[object] or {}
	Motion.channels[object][channel] = job
	Motion.jobs[#Motion.jobs + 1] = job
	if Motion.connection then return end
	Motion.connection = RunService.RenderStepped:Connect(function()
		for i = #Motion.jobs, 1, -1 do
			local item = Motion.jobs[i]
			if item.cancelled or not item.object.Parent or not V.Alive() then
				table.remove(Motion.jobs, i)
			else
				local alpha = math.clamp((os.clock() - item.start) / item.duration, 0, 1)
				local eased = Motion.Ease(alpha, item.curve)
				for prop, target in pairs(item.goals) do
					local initial = item.from[prop]
					item.object[prop] = typeof(target) == "number" and initial + (target - initial) * eased or initial:Lerp(target, eased)
				end
				if alpha == 1 then
					if Motion.channels[item.object] and Motion.channels[item.object][item.channel] == item then
						Motion.channels[item.object][item.channel] = nil
					end
					table.remove(Motion.jobs, i)
					if item.complete then item.complete() end
				end
			end
		end
		if #Motion.jobs == 0 and Motion.connection then
			Motion.connection:Disconnect()
			Motion.connection = nil
		end
	end)
end
function Motion.PointerFine()
	return UserInputService.MouseEnabled and not V.isMobile and UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch
end
function V.Button(parent, text, callback, width)
	local b = V.BaseButton(parent, text, callback, width)
	b.AutoButtonColor = false
	local scale = V.Make("UIScale", {Name = "PressScale", Scale = 1}, b)
	local edge = V.Make("UIStroke", {
		Name = "HoverStroke", Thickness = 1, Color = V.T.text, Transparency = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		}, b)
	b.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			Motion.pressed[b] = scale
			Motion.To(scale, {Scale = Motion.Reduced() and 1 or .97}, Motion.tokens.press)
		end
	end)
	b.MouseEnter:Connect(function()
		if Motion.PointerFine() then
			edge.Color = b.TextColor3
			Motion.To(edge, {Transparency = .72}, Motion.tokens.press)
		end
	end)
	b.MouseLeave:Connect(function()
		Motion.pressed[b] = nil
		Motion.To(scale, {Scale = 1}, Motion.tokens.press)
		Motion.To(edge, {Transparency = 1}, Motion.tokens.press)
	end)
	return b
end
track(UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		for b, scale in pairs(Motion.pressed) do
			Motion.To(scale, {Scale = 1}, Motion.tokens.press)
			Motion.pressed[b] = nil
		end
	end
end))
function V.BasePolishCard(card, art, image, border, active)
	local zoom = V.Make("UIScale", {Name = "ArtworkScale", Scale = 1}, image)
	card.MouseEnter:Connect(function()
		if not Motion.PointerFine() then return end
		Motion.To(zoom, {Scale = Motion.Reduced() and 1 or 1.035}, Motion.tokens.press)
		Motion.To(border, {Color = V.T.text, Transparency = .58}, Motion.tokens.press)
		Motion.To(art, {BackgroundColor3 = V.T.artHover}, Motion.tokens.press)
	end)
	card.MouseLeave:Connect(function()
		Motion.To(zoom, {Scale = 1}, Motion.tokens.press)
		Motion.To(border, {Color = active and V.T.accent or V.T.stroke, Transparency = .2}, Motion.tokens.press)
		Motion.To(art, {BackgroundColor3 = V.T.art}, Motion.tokens.press)
	end)
	if active then
		local badge = V.Make("Frame", {
			Name = "PlayingBadge", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -6, 1, -6),
			Size = UDim2.fromOffset(104, 24), BackgroundColor3 = V.T.accent, BorderSizePixel = 0
			}, art)
		V.Round(badge, 6)
		local title = V.Label(badge, V.L.playing, 10)
		title.TextColor3 = V.T.onAccent
		title.TextXAlignment = Enum.TextXAlignment.Center
		title.Size = UDim2.fromScale(1, 1)
	end
end
function V.UpdateBrowseChrome()
	V.BaseBrowseChrome()
	if not V.contentSurface then return end
	local tab = V.state.tab
	local detail = tab == "playlists" and V.GetSelectedPlaylist()
	local metrics = V.ChromeMetrics()
	local top = ((tab == "emotes" or tab == "friends") and 238
		or ((detail or tab == "animations") and 220 or (tab == "playlists" and 174 or 122))) - metrics.contentShift
	if V.compact then
		-- Tabs without a search row (settings) would otherwise start under the minimize / close buttons.
		top = math.max(top, metrics.chromeTop)
		V.footer.Position = UDim2.new(0, metrics.left, 1, metrics.footer)
	end
	local target = UDim2.fromOffset(metrics.left or 208, top)
	if V.contentRest ~= target then V.contentSurface.Position = target end
	V.contentRest = target
	V.contentSurface.Size = UDim2.new(1, -(metrics.left or 208) - 24, 1, -top - metrics.contentBottom)
	V.content.Position = UDim2.fromOffset(0, 0)
	V.content.Size = UDim2.fromScale(1, 1)
	V.UpdateExtrasChrome()
end
function V.RevealContent()
	if not V.contentSurface then return end
	local running = Motion.channels[V.contentSurface] and Motion.channels[V.contentSurface].default
	Motion.Stop(V.contentSurface)
	if not running and not Motion.Reduced() then
		V.contentSurface.Position = V.contentRest + UDim2.fromOffset(0, 6)
	end
	Motion.To(V.contentSurface, {Position = V.contentRest}, Motion.tokens.tab)
end
function V.SelectTab(tab)
	local previous = V.state.tab
	V.BaseSelectTab(tab)
	if V.navSelection then
		for _, b in pairs(V.tabButtons) do
			b.BackgroundTransparency = 1
			b.Marker.Visible = false
		end
		local b = V.tabButtons[tab]
		if b then
			Motion.To(V.navSelection, {Position = b.Position}, Motion.tokens.tab, "inout")
			Motion.To(V.navMarker, {Position = UDim2.fromOffset(0, b.Position.Y.Offset + 12)}, Motion.tokens.tab, "inout")
		end
	end
	if previous ~= tab then V.RevealContent() end
end
function V.OpenPlaylist(list)
	V.BaseOpenPlaylist(list)
	V.RevealContent()
end
function V.BackToPlaylists()
	V.BaseBackToPlaylists()
	V.RevealContent()
end
function V.SetWindowVisible(visible, instant)
	if not V.window then return end
	V.windowRequestedVisible = visible
	V.visibilityVersion = (V.visibilityVersion or 0) + 1
	local version = V.visibilityVersion
	V.window.Visible = true
	Motion.To(V.windowZoom, {
		Value = (visible or Motion.Reduced()) and 1 or .97
		}, visible and Motion.tokens.enter or Motion.tokens.exit, "out", "visibility", function()
			if V.visibilityVersion == version and not visible then V.window.Visible = false end
		end, instant)
end
-- Layer 2: animated navigation highlight, the clipped content surface and the playback progress bar.
-- rebuilding / wasVisible describe the menu before this build started.
function V.BuildMotionLayout(rebuilding, wasVisible)
	V.windowZoom = V.Make("NumberValue", {Name = "WindowZoom", Value = 1}, V.window)
	V.windowRequestedVisible = true
	V.UpdateScale()
	local sidebar = V.window.Sidebar
	V.Make("Frame", {
		Name = "SidebarRule", Position = UDim2.new(0, 183, 0, 18), Size = UDim2.new(0, 1, 1, -36),
		BackgroundColor3 = V.T.rule, BorderSizePixel = 0
		}, V.window)
	V.navSelection = V.Make("Frame", {
		Name = "NavSelection", Position = V.tabButtons[V.state.tab].Position, Size = UDim2.fromOffset(160, 44),
		BackgroundColor3 = V.T.selection, BorderSizePixel = 0, ZIndex = 1
		}, sidebar)
	V.Round(V.navSelection, 10)
	V.navMarker = V.Make("Frame", {
		Name = "NavMarker", Position = UDim2.fromOffset(0, V.tabButtons[V.state.tab].Position.Y.Offset + 12),
		Size = UDim2.fromOffset(3, 20), BackgroundColor3 = V.T.text, BorderSizePixel = 0
		}, sidebar)
	V.Round(V.navMarker, 3)
	-- The highlight above replaces the per-button background and marker.
	for _, b in pairs(V.tabButtons) do
		b.BackgroundTransparency = 1
		b.Marker.Visible = false
	end
	V.contentSurface = V.Make("Frame", {ClipsDescendants = true, Name = "ContentSurface", BackgroundTransparency = 1}, V.window)
	V.content.Parent = V.contentSurface
	V.contentRest = nil
	V.UpdateBrowseChrome()
	local progress = V.Make("Frame", {
		Name = "Progress", Position = UDim2.new(0, 12, 1, -3), Size = UDim2.new(1, -24, 0, 2),
		BackgroundColor3 = V.T.progress, BorderSizePixel = 0, ClipsDescendants = true
		}, V.hud)
	V.progressFill = V.Make("Frame", {
		Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = V.T.text, BorderSizePixel = 0
		}, progress)
	V.playTime = V.Label(V.hud, "", 9, true)
	V.playTime.Position = UDim2.new(1, -350, 0, 24)
	V.playTime.Size = UDim2.fromOffset(56, 18)
	V.playTime.TextXAlignment = Enum.TextXAlignment.Right
	V.SelectTab(V.state.tab)
	if rebuilding then
		V.SetWindowVisible(wasVisible, true)
	else
		V.windowZoom.Value = Motion.Reduced() and 1 or .97
		V.SetWindowVisible(true)
	end
end
local lastProgress = 0
track(RunService.Heartbeat:Connect(function()
	if not V.Alive() or not V.progressFill or not V.progressFill.Parent or os.clock() - lastProgress < .1 then return end
	lastProgress = os.clock()
	local tr = V.anim.track
	local length = tr and tr.Length or 0
	local position = tr and tr.TimePosition or 0
	V.progressFill.Size = UDim2.fromScale(length > 0 and math.clamp(position / length, 0, 1) or 0, 1)
	V.playTime.Text = length > 0 and string.format("%d:%02d", math.floor(position / 60), math.floor(position % 60)) or ""
end))
function V.Modal(title, build, options)
	V.ReturnPreviewWorld()
	if V.modal then V.modal:Destroy() end
	options = options or {}
	local width, height = options.width or 390, options.height or 390
	local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
	local fit = math.min(1, (viewport.X - 24) / width, (viewport.Y - 28) / height)
	-- On a phone dialogs use the same, smaller scale as the compact menu.
	if V.compact and V.scale then fit = math.min(fit, V.scale.Scale / math.max(V.windowZoom and V.windowZoom.Value or 1, .01)) end
	local shade = V.Make("TextButton", {
		Name = "Dialog", Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(),
		BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 20
		}, V.gui)
	local panel = V.Make("Frame", {
		ClipsDescendants = true, Name = "Panel", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
		Size = UDim2.fromOffset(width, height), BackgroundColor3 = V.T.bg, BorderSizePixel = 0, ZIndex = 21
		}, shade)
	V.Round(panel, 16)
	V.Stroke(panel, V.T.modalStroke)
	local zoom = V.Make("UIScale", {Scale = fit * (Motion.Reduced() and 1 or .96)}, panel)
	V.Make("UIPadding", {PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18), PaddingTop = UDim.new(0, 14)}, panel)
	V.Stack(panel, 10)
	V.Label(panel, title, 18)
	local closing = false
	shade.Destroying:Connect(function() if options.onClose then options.onClose() end end)
	local function close()
		if closing then return end
		closing = true
		if options.onClose then options.onClose() end
		Motion.To(zoom, {Scale = fit * (Motion.Reduced() and 1 or .96)}, Motion.tokens.exit)
		Motion.To(shade, {BackgroundTransparency = 1}, Motion.tokens.exit, "out", nil, function()
			if V.modal == shade then V.modal = nil end
			shade:Destroy()
		end)
	end
	build(panel, close)
	local cancelBtn = V.Button(panel, V.Txt("Cancel"), close, width - 36)
	cancelBtn.Name = "ModalCancel"
	for _, obj in ipairs(panel:GetDescendants()) do if obj:IsA("GuiObject") then obj.ZIndex = 22 end end
	V.modal = shade
	Motion.To(shade, {BackgroundTransparency = .4}, Motion.tokens.enter)
	Motion.To(zoom, {Scale = fit}, Motion.tokens.enter)
end
function V.Notify(title, body)
	if not V.gui then return end
	V.toastVersion = (V.toastVersion or 0) + 1
	local version = V.toastVersion
	local toast = V.toast
	if not toast or not toast.Parent then
		toast = V.Make("Frame", {
			ClipsDescendants = true, Name = "Toast", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -24, 1, -12),
			Size = UDim2.fromOffset(340, 76), BackgroundColor3 = V.T.overlay, BorderSizePixel = 0, ZIndex = 50
			}, V.gui)
		V.Round(toast, 14)
		V.Stroke(toast, V.T.modalStroke)
		local icon = V.Icon(toast, "info", 22, V.T.text)
		icon.Position = UDim2.fromOffset(14, 16)
		icon.ZIndex = 51
		local a = V.Label(toast, "", 14)
		a.Name = "Title"
		a.Position = UDim2.fromOffset(48, 10)
		a.Size = UDim2.new(1, -64, 0, 24)
		a.ZIndex = 51
		local b = V.Label(toast, "", 11, true)
		b.Name = "Body"
		b.Position = UDim2.fromOffset(48, 38)
		b.Size = UDim2.new(1, -64, 0, 24)
		b.ZIndex = 51
		V.toast = toast
	end
	toast.Size = UDim2.fromOffset(340, 76)
	toast.Title.Size = UDim2.new(1, -64, 0, 24)
	toast.Title.TextWrapped = false
	toast.Body.Position = UDim2.fromOffset(48, 38)
	toast.Body.Size = UDim2.new(1, -64, 0, 24)
	toast.Body.TextWrapped = false
	toast.Body.TextTruncate = Enum.TextTruncate.AtEnd
	toast.Title.Text = tostring(title)
	toast.Body.Text = tostring(body or "")
	if #toast.Body.Text > 45 or toast.Body.Text:find("\n", 1, true) then
		toast.Size = UDim2.fromOffset(380, 124)
		toast.Title.Size = UDim2.new(1, -64, 0, 38)
		toast.Title.TextWrapped = true
		toast.Body.Position = UDim2.fromOffset(48, 50)
		toast.Body.Size = UDim2.new(1, -64, 0, 62)
		toast.Body.TextWrapped = true
		toast.Body.TextTruncate = Enum.TextTruncate.None
	end
	Motion.To(toast, {Position = UDim2.new(1, -24, 1, -24)}, Motion.tokens.enter)
	task.delay(4, function()
		if V.toastVersion ~= version or not toast.Parent then return end
		Motion.To(toast, {Position = UDim2.new(1, -24, 1, -12)}, Motion.tokens.exit, "out", nil, function()
			if V.toastVersion == version then toast:Destroy() end
		end)
	end)
end

function V.ChooseTheme()
	V.Modal(V.L.theme, function(panel, close)
		local scroll = V.Make("ScrollingFrame", {
			Name = "ThemeChoices", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 390),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3,
			ScrollBarImageColor3 = V.T.dim
			}, panel)
		V.Stack(scroll, 8)
		for index, name in ipairs(V.ThemeOrder) do
			local theme = V.Themes[name]
			local button = V.Button(scroll, "", function()
				V.Settings.theme = name
				V.SaveData()
				close()
				V.BuildUI()
			end)
			button.Name = "Theme_" .. name
			button.LayoutOrder = index
			button.Size = UDim2.new(1, -6, 0, 68)
			button.BackgroundColor3 = theme.bg
			button:SetAttribute("Theme", name)
			V.Stroke(button, name == V.Settings.theme and theme.accent or theme.stroke)
			local title = V.Label(button, name == "Dark" and "AMOLED" or name, 15)
			title.TextColor3 = theme.text
			title.Position = UDim2.fromOffset(14, 8)
			title.Size = UDim2.new(1, -44, 0, 24)
			if name == V.Settings.theme then
				local check = V.Icon(button, "check", 18, theme.accent)
				check.Position = UDim2.new(1, -32, 0, 12)
			end
			local colors = V.ThemePalettes[name]
			for i = 1, 4 do
				local color = colors and V.Hex(colors[i]) or ({theme.bg, theme.raised, theme.dim, theme.accent})[i]
				local swatch = V.Make("Frame", {
					Name = "Swatch" .. i, Position = UDim2.new((i - 1) / 4, 14, 0, 40), Size = UDim2.new(.25, -18, 0, 14),
					BackgroundColor3 = color, BorderSizePixel = 0
					}, button)
				V.Round(swatch, 4)
			end
		end
		end, {width = 430, height = 500})
end

-- One draft-only selector shared by playlist creation and editing.
function V.CreateEmotePicker(parent, initialIds, height)
	local selected, order, known = {}, {}, {}
	local count = 0
	local page = 1
	local pageSize = 30
	local root = V.Make("Frame", {Name = "EmotePicker", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, height)}, parent)
	local search = V.Input(root, V.L.search)
	search.Name = "Search"
	local summary = V.Label(root, "", 12, true)
	summary.Name = "Summary"
	summary.Position = UDim2.fromOffset(0, 44)
	summary.Size = UDim2.new(1, -280, 0, 28)
	local choices = V.Make("ScrollingFrame", {
		Name = "Choices", Position = UDim2.fromOffset(0, 80), Size = UDim2.new(1, 0, 1, -120), BackgroundTransparency = 1,
		BorderSizePixel = 0, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3,
		ScrollBarImageColor3 = V.T.dim
		}, root)
	V.Stack(choices, 6)
	local footer = V.Label(root, "", 11, true)
	footer.Name = "Page"
	footer.Position = UDim2.new(0, 0, 1, -30)
	footer.Size = UDim2.new(1, -100, 0, 28)
	local controller = {}
	function controller.GetIds()
		local ids = {}
		for _, id in ipairs(order) do if selected[id] then ids[#ids + 1] = id end end
		return ids
	end
	local function add(id)
		id = tonumber(id)
		if not id or selected[id] then return false end
		if count >= 100 then return false end
		if not known[id] then
			order[#order + 1] = id
			known[id] = true
		end
		selected[id] = true
		count += 1
		return true
	end
	for _, id in ipairs(initialIds) do add(id) end
	local render
	local function bulk(ids)
		for _, id in ipairs(ids) do add(id) end
		page = 1
		choices.CanvasPosition = Vector2.zero
		render()
	end
	local favs = V.Button(root, V.L.fromFavs, function() bulk(V.Favorites) end, 132)
	favs.Size = UDim2.fromOffset(132, 28)
	favs.Position = UDim2.new(1, -272, 0, 44)
	local recent = V.Button(root, V.L.fromRecent, function() bulk(V.Recent) end, 132)
	recent.Size = UDim2.fromOffset(132, 28)
	recent.Position = UDim2.new(1, -134, 0, 44)
	render = function()
		if not root.Parent then return end
		local query = search.Text:lower()
		local items = {}
		local function append(e, chosen)
			if query == "" or e.name:lower():find(query, 1, true) or tostring(e.id):find(query, 1, true) then
				items[#items + 1] = {emote = e, selected = chosen}
			end
		end
		for _, id in ipairs(order) do if selected[id] then append(V.EmotesById[id] or {id = id, name = tostring(id)}, true) end end
		for _, e in ipairs(V.Emotes) do if not selected[e.id] then append(e, false) end end
		for _, id in ipairs(order) do
			if not selected[id] and not V.EmotesById[id] then append({id = id, name = tostring(id)}, false) end
		end
		local pages = math.max(1, math.ceil(#items / pageSize))
		page = math.clamp(page, 1, pages)
		V.Clear(choices)
		summary.Text = V.Txt("Selected: ") .. count .. " / 100"
		footer.Text = V.Txt("Page ") .. page .. " / " .. pages .. " · " .. #items .. V.Txt(" results")
		local layoutOrder = 0
		local group
		for index = (page - 1) * pageSize + 1, math.min(#items, page * pageSize) do
			local item = items[index]
			local e = item.emote
			if group ~= item.selected then
				group = item.selected
				layoutOrder += 1
				local heading = V.Section(choices, group and V.Txt("SELECTED EMOTES") or V.Txt("ALL EMOTES"))
				heading.LayoutOrder = layoutOrder
			end
			layoutOrder += 1
			local button = V.Button(choices, "", function()
				if selected[e.id] then
					selected[e.id] = nil
					count -= 1
				elseif not add(e.id) then
					V.Notify(V.Txt("Playlist full"), V.Txt("A playlist can contain up to 100 emotes."))
					return
				end
				render()
			end)
			button.Name = "Choice_" .. e.id
			button:SetAttribute("Selected", item.selected)
			button.LayoutOrder = layoutOrder
			button.Size = UDim2.new(1, -6, 0, 52)
			button.BackgroundColor3 = item.selected and V.T.selection or V.T.input
			V.Make("ImageLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(8, 5), Size = UDim2.fromOffset(42, 42),
				Image = "rbxthumb://type=Asset&id=" .. e.id .. "&w=150&h=150"
				}, button)
			local label = V.Label(button, e.name, 13)
			label.Position = UDim2.fromOffset(62, 14)
			label.Size = UDim2.new(1, -120, 0, 24)
			local check = V.Make("Frame", {
				Name = "Checkbox", Position = UDim2.new(1, -36, 0, 15), Size = UDim2.fromOffset(22, 22),
				BackgroundColor3 = item.selected and V.T.accent or V.T.bg, BorderSizePixel = 0
				}, button)
			V.Round(check, 6)
			V.Stroke(check, V.T.stroke)
			if item.selected then
				local icon = V.Icon(check, "check", 14, V.T.onAccent)
				icon.Position = UDim2.fromOffset(4, 4)
			end
			for _, obj in ipairs(button:GetDescendants()) do if obj:IsA("GuiObject") then obj.ZIndex = 22 end end
			button.ZIndex = 22
		end
		if #items == 0 then
			local empty = V.Section(choices, V.L.noResult)
			empty.LayoutOrder = 1
			empty.ZIndex = 22
		end
	end
	local prev = V.Action(root, "prev", function()
		page = math.max(1, page - 1)
		choices.CanvasPosition = Vector2.zero
		render()
		end, 28)
	prev.Name = "Previous"
	prev.Position = UDim2.new(1, -72, 1, -30)
	local nextPage = V.Action(root, "next", function()
		page += 1
		choices.CanvasPosition = Vector2.zero
		render()
		end, 28)
	nextPage.Name = "Next"
	nextPage.Position = UDim2.new(1, -34, 1, -30)
	search:GetPropertyChangedSignal("Text"):Connect(function()
		page = 1
		choices.CanvasPosition = Vector2.zero
		render()
	end)
	render()
	return controller
end

-- A cloud badge reflects acknowledged server state, never just a local file write.
V.Cloud = {
	registered = false, connected = false, confirmedSave = false, pending = 0, batches = 0, lastSuccess = 0,
	failedWrites = {}, attempted = false
}
V.DefineCopy("cloud", {
	title = "What's Vexro Cloud?", connected = "Saved to Cloud",
	checking = "Connecting…", saving = "Saving…", offline = "Offline",
	unsaved = "Not saved",
	body = "Vexro Cloud is the service behind your Vexro account. It stores your favorites, playlists and supported settings on our servers, linked to your Roblox account.\n\nConnect the same account on another phone or device to restore your saved data and pick up where you left off. Vexro Cloud also lets you connect with friends and play emotes in sync when you're in the same Roblox server.\n\nChanges are saved while you're connected to Vexro Cloud."
})
function V.CloudText() return V.CopyFor("cloud") end
function V.CloudState()
	local c = V.Cloud
	if not c.registered then return c.attempted and "offline" or "checking" end
	if not c.connected or os.clock() - c.lastSuccess > 30 then return "offline" end
	if c.batches > 0 or c.pending > 0 or (V.PendingWrites and next(V.PendingWrites)) then return "saving" end
	if next(c.failedWrites) or next(c.failedRequests or {}) or not c.confirmedSave then return "unsaved" end
	return "connected"
end
function V.RefreshCloudStatus()
	if not V.cloudLabel or not V.cloudLabel.Parent then return end
	local state = V.CloudState()
	V.cloudLabel.Text = V.CloudText()[state]
	V.cloudLabel.TextColor3 = state == "connected" and Color3.fromRGB(78, 201, 126) or V.T.dim
	V.cloudLabel:SetAttribute("CloudState", state)
	if V.cloudIndicator and V.cloudIndicator.Parent then
		local success = state == "connected"
		V.cloudIndicator.Check.Visible = success
		V.cloudIndicator.Cross.Visible = not success
		local color = success and Color3.fromRGB(78, 201, 126)
			or ((state == "offline" or state == "unsaved") and Color3.fromRGB(220, 95, 95) or V.T.dim)
		for _, line in ipairs(V.cloudIndicator:GetDescendants()) do
			if line:IsA("Frame") and line.Name == "Line" then line.BackgroundColor3 = color end
		end
		V.cloudIndicator:SetAttribute("CloudState", state)
	end
end
local writes = {
	['/emote/settings'] = true, ['/emote/keybinds'] = true, ['/emote/favorite'] = true, ['/emote/history/add'] = true,
	['/emote/playlist/save'] = true, ['/emote/playlist/delete'] = true, ['/emote/playlist/share'] = true,
	['/emote/playlist/favorite'] = true
}
function V.ObserveCloudResponse(method, endpoint, data, status)
	local c = V.Cloud
	local route = endpoint:match("^[^?]+")
	c.attempted = true
	local ok = type(data) == "table" and data.ok == true and status >= 200 and status < 300
	if ok then
		c.connected = true
		c.lastSuccess = os.clock()
	elseif status == 0 or status == 401 or status == 403 or status >= 500 then c.connected = false end
	if status == 401 or status == 403 then c.registered = false end
	if route == "/auth/init" then
		c.registered = ok and type(data.player) == "table" and tonumber(data.player.userId) == player.UserId
		if c.registered then c.confirmedSave = true end
	end
	if method == "POST" and writes[route] and not V.IsPlaylistPolicyRejection(data, status)
		and not (type(data) == "table" and data.error == "repeated_emote") then
		c.failedWrites[route] = not ok and true or nil
		if ok then
			c.confirmedSave = true
			c.lastSavedAt = os.time()
			if not next(c.failedWrites) then c.lastError = nil end
		else c.lastError = V.Txt("A save did not complete. You can retry it.") end
	end
	V.RefreshCloudStatus()
end
function V.Api(method, endpoint, body)
	local route = endpoint:match("^[^?]+")
	local saving = method == "POST" and writes[route]
	if saving then
		V.Cloud.pending += 1
		V.RefreshCloudStatus()
	end
	local data, status = V.RequestApi(method, endpoint, body)
	if saving and not V.IsPlaylistPolicyRejection(data, status) and not (data and data.error == "repeated_emote") then
		V.Cloud.failedRequests = V.Cloud.failedRequests or {}
		local key = route .. ":" .. tostring(body and (body.emoteId or body.playlistId or (body.playlist and body.playlist.id)) or "")
		if data and data.ok and (status or 0) >= 200 and status < 300 then
			V.Cloud.failedRequests[key] = nil
		else
			local count = 0
			for _ in pairs(V.Cloud.failedRequests) do count += 1 end
			if count < 100 or V.Cloud.failedRequests[key] then
				local copy = {}
				for k, v in pairs(body or {}) do if k ~= "token" and k ~= "userId" then copy[k] = v end end
				V.Cloud.failedRequests[key] = {route = route, body = copy}
			end
		end
	end
	if saving then V.Cloud.pending -= 1 end
	V.ObserveCloudResponse(method, endpoint, data, status or 0)
	return data, status
end
function V.BeginCloudSave()
	V.Cloud.batches += 1
	V.RefreshCloudStatus()
end
function V.EndCloudSave(ok)
	V.Cloud.batches = math.max(0, V.Cloud.batches - 1)
	V.Cloud.failedWrites.batch = not ok and true or nil
	V.RefreshCloudStatus()
end
-- Layer 3: usage card and Vexro Cloud status in the sidebar.
-- Live users card: pulsing dot, the count (counts up when it changes) and the all-time peak.
local LIVE_GREEN = Color3.fromRGB(78, 201, 126)
local function validCount(value)
	local n = tonumber(value)
	return n and n == n and n >= 0 and n < math.huge and math.floor(n) or nil
end
V.OnStats = function()
	if V.stats then V.stats.Text = "@" .. player.Name end
	if not (V.activeUsageCount and V.activeUsageCount.Parent) then return end
	local count, peak = validCount(V.state.active), validCount(V.state.peakActive)
	if peak and count then peak = math.max(peak, count) end
	V.activeUsagePeak.Text = peak and (V.Txt("Peak") .. " " .. tostring(peak)) or ""
	if not count then
		V.activeUsageCount.Text = "—"
		return
	end
	local from = V.usageShown
	if not from or from == count or (V.Motion and V.Motion.Reduced()) then
		V.usageShown = count
		V.activeUsageCount.Text = tostring(count)
		return
	end
	V.usageAnim = {from = from, to = count, start = os.clock()}
end
track(RunService.Heartbeat:Connect(function()
	local card = V.activeUsageCount and V.activeUsageCount.Parent
	if not card then return end
	local ring = card:FindFirstChild("PulseRing")
	if ring then
		local still = V.Motion and V.Motion.Reduced()
		local t = still and 0 or (os.clock() % 1.6) / 1.6
		ring.Size = UDim2.fromOffset(8 + 12 * t, 8 + 12 * t)
		ring.BackgroundTransparency = still and 1 or (.45 + .55 * t)
	end
	local anim = V.usageAnim
	if anim then
		local p = math.clamp((os.clock() - anim.start) / .6, 0, 1)
		local eased = 1 - (1 - p) ^ 3
		V.usageShown = math.floor(anim.from + (anim.to - anim.from) * eased + .5)
		V.activeUsageCount.Text = tostring(V.usageShown)
		if p >= 1 then V.usageAnim = nil end
	end
end))

-- An isolated WorldModel: preview tracks never touch the live character or cloud playback.
V.Preview = {speed = 1, loop = true, paused = false, request = 0, avatarVersion = 0, cache = {}, yaw = 0}
V.DefineCopy("preview", {
	title = "Character preview", idle = "Choose an emote to preview",
	hint = "Preview only — your in-game character stays unchanged.", unavailable = "Your character is not ready yet.",
	failed = "This emote could not be previewed."
})
function V.PreviewText() return V.CopyFor("preview") end
function V.RefreshPreviewControls()
	local p = V.Preview
	if p.onChange then p.onChange() end
	if not V.previewPanel or not V.previewPanel.Parent then return end
	local title = V.previewPanel:FindFirstChild("PreviewTitle")
	if title then title.Text = V.PreviewText().title end
	V.previewName.Text = p.name or V.PreviewText().idle
	V.previewHint.Text = p.loading and V.L.loading or V.PreviewText().hint
	V.previewSpeed.Text = string.format("%gx", p.speed)
	V.previewLoop.Text = V.L.loop
	V.previewLoop.BackgroundColor3 = p.loop and V.T.accent or V.T.raised
	V.previewLoop.TextColor3 = p.loop and V.T.onAccent or V.T.text
	for _, obj in ipairs(V.previewPause:GetChildren()) do if obj.Name == "Icon" then obj:Destroy() end end
	local icon = V.Shape(V.previewPause, p.track and p.track.IsPlaying and not p.paused and "pause" or "play", 20, V.T.onAccent)
	icon.Position = UDim2.fromOffset(12, 12)
end
function V.StopPreview()
	local p = V.Preview
	p.request += 1
	if p.track then
		pcall(function()
			p.track:Stop(.1)
			p.track:Destroy()
		end)
	end
	p.track = nil
	p.id = nil
	p.name = nil
	p.paused = false
	p.loading = false
	p.seekInput = nil
	V.RefreshPreviewControls()
end
function V.SetPreviewPaused(paused)
	local p = V.Preview
	p.paused = paused
	if p.track then pcall(function() p.track:AdjustSpeed(paused and 0 or p.speed) end) end
	V.RefreshPreviewControls()
end
function V.SetPreviewSpeed(speed)
	local p = V.Preview
	p.speed = math.clamp(speed, .25, 3)
	if p.track and not p.paused then pcall(function() p.track:AdjustSpeed(p.speed) end) end
	V.RefreshPreviewControls()
end
function V.PreviewCamera()
	local p = V.Preview
	if not p.model or not p.model.Parent or not p.camera then return end
	local cf, size = p.model:GetBoundingBox()
	local center = cf.Position
	local tangent = math.tan(math.rad(p.camera.FieldOfView * .5))
	local distance = math.max(size.Y / (2 * tangent), size.X / (2 * tangent * (256 / 350))) * 1.35 * (p.zoom or 1)
	local pitch = p.pitch or 0
	p.camera.CFrame = CFrame.lookAt(center + Vector3.new(math.sin(p.yaw) * math.cos(pitch) * distance, math.sin(pitch) * distance + size.Y * .035, -math.cos(p.yaw) * math.cos(pitch) * distance), center)
end
function V.RefreshPreviewAvatar(resumeId, resumeName, resumePaused)
	local p = V.Preview
	p.avatarVersion += 1
	local version = p.avatarVersion
	V.StopPreview()
	if p.model then
		p.model:Destroy()
		p.model = nil
	end
	if p.idleTrack then
		pcall(function()
			p.idleTrack:Stop(0)
			p.idleTrack:Destroy()
		end)
		p.idleTrack = nil
	end
	p.animator = nil
	local character = player.Character
	if not character or not p.world or not p.world.Parent then return end
	local archivable = character.Archivable
	character.Archivable = true
	local ok, clone = pcall(function() return character:Clone() end)
	character.Archivable = archivable
	if not ok or not clone then return end
	local idle = character:FindFirstChild("Animate")
	idle = idle and idle:FindFirstChild("idle")
	idle = idle and idle:FindFirstChildWhichIsA("Animation", true)
	local idleId = idle and idle.AnimationId
	for _, obj in ipairs(clone:GetDescendants()) do
		if obj:IsA("LuaSourceContainer") or obj:IsA("Tool") or obj:IsA("BillboardGui") or obj:IsA("SurfaceGui")
			or obj:IsA("Sound") or obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
			obj:Destroy()
		elseif obj:IsA("BasePart") then
			obj.Anchored = false
			obj.CanCollide = false
			obj.CanTouch = false
			obj.CanQuery = false
		elseif obj:IsA("Motor6D") then
			obj.Transform = CFrame.new()
		end
	end
	for _, obj in ipairs(clone:GetDescendants()) do
		if obj:IsA("JointInstance")
			and ((obj.Part0 and not obj.Part0:IsDescendantOf(clone)) or (obj.Part1 and not obj.Part1:IsDescendantOf(clone))) then
			obj:Destroy()
		end
	end
	if not V.Alive() or p.avatarVersion ~= version or not p.world.Parent then
		clone:Destroy()
		return
	end
	local root = clone:FindFirstChild("HumanoidRootPart")
	if root then root.Anchored = true end
	local humanoid = clone:FindFirstChildOfClass("Humanoid")
	if not humanoid then
		clone:Destroy()
		return
	end
	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	humanoid.AutoRotate = false
	clone.Name = "PreviewCharacter"
	clone.Parent = p.world
	clone:PivotTo(CFrame.new())
	p.model = clone
	p.animator = humanoid:FindFirstChildOfClass("Animator") or V.Make("Animator", {}, humanoid)
	V.PreviewCamera()
	if idleId and idleId ~= "" then
		local anim = V.Make("Animation", {AnimationId = idleId}, clone)
		pcall(function()
			p.idleTrack = p.animator:LoadAnimation(anim)
			p.idleTrack.Priority = Enum.AnimationPriority.Idle
			p.idleTrack.Looped = true
			p.idleTrack:Play(.1)
		end)
	end
	if resumeId then
		V.PreviewEmote(resumeId, resumeName)
		V.SetPreviewPaused(resumePaused == true)
	end
end
function V.ResolvePreviewAnimation(id)
	local p = V.Preview
	if p.cache[id] then return p.cache[id] end
	local animation = Instance.new("Animation")
	animation.AnimationId = "rbxassetid://" .. id
	local ok, objects = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
	if ok and objects then
		for _, obj in ipairs(objects) do
			local found = obj:IsA("Animation") and obj or obj:FindFirstChildWhichIsA("Animation", true)
			if found then animation.AnimationId = found.AnimationId end
			obj:Destroy()
		end
	end
	if not V.Alive() then
		animation:Destroy()
		return animation
	end
	p.cache[id] = animation
	return animation
end
function V.PreviewEmote(id, name)
	id = tonumber(id)
	if not id then return end
	local p = V.Preview
	if not p.animator or not p.model or not p.model.Parent then V.RefreshPreviewAvatar() end
	if not p.animator then
		V.Notify(V.PreviewText().title, V.PreviewText().unavailable)
		return
	end
	local hum = p.model:FindFirstChildOfClass("Humanoid")
	if hum and hum.RigType == Enum.HumanoidRigType.R6 then
		V.Notify(V.PreviewText().title, V.L.r15Only)
		return
	end
	V.StopPreview()
	p.id = id
	p.name = name or (V.EmotesById[id] and V.EmotesById[id].name) or tostring(id)
	p.loading = true
	local requestId = p.request
	local animator = p.animator
	V.RefreshPreviewControls()
	task.spawn(function()
		local animation = V.ResolvePreviewAnimation(id)
		if not V.Alive() or requestId ~= p.request or animator ~= p.animator then return end
		local ok, tr = pcall(function()
			local track = animator:LoadAnimation(animation)
			track.Priority = Enum.AnimationPriority.Action4
			track.Looped = p.loop
			track:Play(.1)
			track:AdjustSpeed(p.paused and 0 or p.speed)
			return track
		end)
		if not ok or not tr then
			if requestId == p.request then
				V.StopPreview()
				V.Notify(V.PreviewText().title, V.PreviewText().failed)
			end
			return
		end
		if requestId ~= p.request then
			tr:Stop(0)
			tr:Destroy()
			return
		end
		p.track = tr
		p.loading = false
		tr.Stopped:Connect(function() if p.track == tr then V.RefreshPreviewControls() end end)
		V.RefreshPreviewControls()
	end)
end
function V.CleanupPreview()
	local p = V.Preview
	p.avatarVersion += 1
	V.StopPreview()
	if p.idleTrack then
		pcall(function()
			p.idleTrack:Stop(0)
			p.idleTrack:Destroy()
		end)
		p.idleTrack = nil
	end
	if p.model then
		p.model:Destroy()
		p.model = nil
	end
	for _, animation in pairs(p.cache) do animation:Destroy() end
	p.cache = {}
	p.animator = nil
end
-- Layer 4: character preview next to the window. The arguments resume what the old preview was playing.
function V.BuildPreviewPanel(oldId, oldName, oldPaused)
	local p = V.Preview
	V.previewPanel = V.Make("Frame", {
		ClipsDescendants = true, Name = "CharacterPreview", Size = UDim2.fromOffset(V.Layout.sideWidth, V.Layout.previewHeight),
		BackgroundColor3 = V.T.bg, BorderSizePixel = 0
		}, V.gui)
	V.Round(V.previewPanel, 16)
	V.Stroke(V.previewPanel)
	V.previewScale = V.Make("UIScale", {}, V.previewPanel)
	local title = V.Label(V.previewPanel, V.PreviewText().title, 17)
	title.Name = "PreviewTitle"
	title.Font = Enum.Font.GothamMedium
	title.Position = UDim2.fromOffset(16, 14)
	title.Size = UDim2.new(1, -32, 0, 26)
	local username = V.Label(V.previewPanel, player.DisplayName, 11, true)
	username.Position = UDim2.fromOffset(16, 42)
	username.Size = UDim2.new(1, -32, 0, 20)
	V.previewViewport = V.Make("ViewportFrame", {
		Name = "AvatarViewport", Position = UDim2.fromOffset(12, 68), Size = UDim2.fromOffset(256, 350),
		BackgroundColor3 = V.T.art, BorderSizePixel = 0, Ambient = Color3.fromRGB(190, 190, 190),
		LightColor = Color3.new(1, 1, 1), LightDirection = Vector3.new(-1, -1, -1)
		}, V.previewPanel)
	V.Round(V.previewViewport, 12)
	p.world = V.Make("WorldModel", {Name = "PreviewWorld"}, V.previewViewport)
	p.camera = V.Make("Camera", {Name = "PreviewCamera", FieldOfView = 35}, V.previewViewport)
	V.previewViewport.CurrentCamera = p.camera
	V.previewName = V.Label(V.previewPanel, "", 13)
	V.previewName.Position = UDim2.fromOffset(16, 430)
	V.previewName.Size = UDim2.new(1, -32, 0, 24)
	V.previewHint = V.Label(V.previewPanel, "", 11, true)
	V.previewHint.Position = UDim2.fromOffset(16, 457)
	V.previewHint.Size = UDim2.new(1, -32, 0, 34)
	V.previewHint.TextWrapped = true
	V.previewSeek = V.Button(V.previewPanel, "", function() end, 248)
	V.previewSeek.Name = "PreviewSeek"
	V.previewSeek.Position = UDim2.fromOffset(16, 495)
	V.previewSeek.Size = UDim2.fromOffset(248, 14)
	V.previewSeek.BackgroundTransparency = 1
	local progress = V.Make("Frame", {
		Position = UDim2.fromOffset(0, 6), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = V.T.progress,
		BorderSizePixel = 0
		}, V.previewSeek)
	V.previewFill = V.Make("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = V.T.accent, BorderSizePixel = 0}, progress)
	V.previewPause = V.Button(V.previewPanel, "", function()
		if p.track and p.track.IsPlaying then
			V.SetPreviewPaused(not p.paused)
		elseif p.id then V.PreviewEmote(p.id, p.name) end
		end, 44)
	V.previewPause.Name = "PreviewPlayPause"
	V.previewPause.Position = UDim2.fromOffset(16, 524)
	V.previewPause.Size = UDim2.fromOffset(44, 44)
	V.previewPause.BackgroundColor3 = V.T.accent
	local stop = V.Action(V.previewPanel, "stop", V.StopPreview, 36)
	stop.Name = "PreviewStop"
	stop.Position = UDim2.fromOffset(68, 528)
	V.previewSpeed = V.Button(V.previewPanel, "1x", function() V.SetPreviewSpeed(p.speed >= 2 and .5 or p.speed + .25) end, 52)
	V.previewSpeed.Name = "PreviewSpeed"
	V.previewSpeed.Position = UDim2.fromOffset(110, 529)
	V.previewLoop = V.Button(V.previewPanel, V.L.loop, function()
		p.loop = not p.loop
		if p.track then p.track.Looped = p.loop end
		V.RefreshPreviewControls()
		end, 94)
	V.previewLoop.Name = "PreviewLoop"
	V.previewLoop.Position = UDim2.fromOffset(170, 529)
	local function seek(input)
		if not p.track or p.track.Length <= 0 then return end
		local ratio = math.clamp((input.Position.X - V.previewSeek.AbsolutePosition.X) / V.previewSeek.AbsoluteSize.X, 0, 1)
		p.track.TimePosition = ratio * p.track.Length
	end
	V.previewSeek.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			p.seekInput = input
			seek(input)
		end
	end)
	p.seek = seek
	V.UpdateScale()
	V.RefreshPreviewAvatar(oldId, oldName, oldPaused)
	V.RefreshPreviewControls()
end
track(UserInputService.InputChanged:Connect(function(input)
	local p = V.Preview
	if p.seekInput and p.seek and (input == p.seekInput or input.UserInputType == Enum.UserInputType.MouseMovement) then p.seek(input) end
end))
track(UserInputService.InputEnded:Connect(function(input) if input == V.Preview.seekInput then V.Preview.seekInput = nil end end))
track(player.CharacterAdded:Connect(function() task.delay(.6, function() if V.Alive() then V.RefreshPreviewAvatar() end end) end))
track(player.CharacterAppearanceLoaded:Connect(function() if V.Alive() then V.RefreshPreviewAvatar() end end))
local previewTick = 0
track(RunService.Heartbeat:Connect(function()
	if not V.Alive() or not V.previewFill or not V.previewFill.Parent or os.clock() - previewTick < .1 then return end
	previewTick = os.clock()
	local tr = V.Preview.track
	V.previewFill.Size = UDim2.fromScale(tr and tr.Length > 0 and math.clamp(tr.TimePosition / tr.Length, 0, 1) or 0, 1)
end))

-- Local feedback mirrors the authoritative server history limit.
V.DefineCopy("protection", {
	blocked = "This key is reserved for movement. Choose a key other than WASD or the arrow keys.",
	title = "Playback was not saved to Vexro Cloud",
	repeatBody = "You're starting the same emote too often in a row. Wait %d seconds before trying again."
})
function V.ProtectionText() return V.CopyFor("protection") end
function V.IsMovementKey(key)
	return ({w = true, a = true, s = true, d = true, up = true, down = true, left = true, right = true})[tostring(key):lower()] == true
end
function V.WarnRepeatedEmote(waitSeconds)
	local clock = os.clock()
	if V.lastRepeatWarning and clock - V.lastRepeatWarning < 4 then return end
	V.lastRepeatWarning = clock
	local copy = V.ProtectionText()
	V.Notify(copy.title, string.format(copy.repeatBody, math.max(1, math.ceil(waitSeconds or 10))))
	if V.toast and V.toast.Parent then
		V.toast.Size = UDim2.fromOffset(380, 140)
		V.toast.Title.Size = UDim2.new(1, -64, 0, 44)
		V.toast.Title.TextWrapped = true
		V.toast.Body.Position = UDim2.fromOffset(48, 58)
		V.toast.Body.Size = UDim2.new(1, -64, 0, 68)
		V.toast.Body.TextWrapped = true
		V.toast.Body.TextTruncate = Enum.TextTruncate.None
	end
end
function V.AllowEmoteStart(id, clock)
	clock = clock or os.clock()
	local guard = V.repeatGuard
	if not guard or guard.id ~= tostring(id) then
		guard = {id = tostring(id), times = {}}
		V.repeatGuard = guard
	end
	while guard.times[1] and clock - guard.times[1] >= 10 do table.remove(guard.times, 1) end
	if #guard.times >= 3 then
		V.WarnRepeatedEmote(10 - (clock - guard.times[1]))
		return false
	end
	guard.times[#guard.times + 1] = clock
	return true
end

-- Camera-aligned glass geometry supplies depth only underneath the panels.
-- Near-field DOF blurs that geometry; FarIntensity=0 keeps the world beyond it sharp.
V.Glass = {}
function V.CleanupGlass()
	local g = V.Glass
	if g.connection then g.connection:Disconnect() end
	if g.effect then g.effect:Destroy() end
	if g.folder then g.folder:Destroy() end
	V.Glass = {}
end
function V.StartGlass()
	V.CleanupGlass()
	if V.Settings.theme ~= "DarkGlass" then return end
	local g = V.Glass
	g.folder = Instance.new("Folder")
	g.folder.Name = "VexroPanelGlass"
	g.effect = Instance.new("DepthOfFieldEffect")
	g.effect.Name = "VexroPanelDepthBlur"
	g.effect.FarIntensity = 0
	g.effect.NearIntensity = 1
	g.effect.FocusDistance = 1
	g.effect.InFocusRadius = .1
	g.effect.Enabled = false
	g.panels = {}
	for _, panel in ipairs({V.window, V.previewPanel, V.chatPanel}) do
		local part = Instance.new("Part")
		part.Name = "PanelGlass"
		part.Material = Enum.Material.Glass
		part.Color = Color3.new(0, 0, 0)
		part.Transparency = .99
		part.Anchored = true
		part.CanCollide = false
		part.CanTouch = false
		part.CanQuery = false
		part.CastShadow = false
		part.Locked = true
		part.Size = Vector3.new(1, 1, .001)
		part.Parent = g.folder
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Brick
		mesh.Scale = Vector3.new(1, 1, 0)
		mesh.Offset = Vector3.new(0, 0, -.000001)
		mesh.Parent = part
		g.panels[#g.panels + 1] = {panel = panel, part = part, mesh = mesh}
	end
	local function update()
		if V.Glass ~= g then return end
		if not V.Alive() then
			V.CleanupGlass()
			return
		end
		local camera = workspace.CurrentCamera
		if not camera then
			g.effect.Enabled = false
			return
		end
		local attached = pcall(function()
			if g.folder.Parent ~= camera then g.folder.Parent = camera end
			if g.effect.Parent ~= camera then g.effect.Parent = camera end
		end)
		if not attached then return end
		local guiInset = Vector2.zero
		if V.gui and V.gui.IgnoreGuiInset then guiInset = game:GetService("GuiService"):GetGuiInset() end
		local any = false
		for _, entry in ipairs(g.panels) do
			local panel, part = entry.panel, entry.part
			local visible = V.gui and V.gui.Enabled and panel.Parent and panel.Visible and panel.AbsoluteSize.X > 2
			part.Transparency = visible and .99 or 1
			if visible then
				any = true
				local inset = math.min(12, math.min(panel.AbsoluteSize.X, panel.AbsoluteSize.Y) * .025)
				local pos = panel.AbsolutePosition + guiInset + Vector2.new(inset, inset)
				-- Compensate the Roblox top-bar inset when projecting this fullscreen GUI.
				local size = panel.AbsoluteSize - Vector2.new(inset * 2, inset * 2)
				local a = camera:ViewportPointToRay(pos.X, pos.Y, .002).Origin
				local b = camera:ViewportPointToRay(pos.X + size.X, pos.Y, .002).Origin
				local c = camera:ViewportPointToRay(pos.X + size.X, pos.Y + size.Y, .002).Origin
				part.CFrame = CFrame.fromMatrix((a + c) * .5, camera.CFrame.XVector, camera.CFrame.YVector, camera.CFrame.ZVector)
				entry.mesh.Scale = Vector3.new((b - a).Magnitude, (b - c).Magnitude, 0)
			end
		end
		g.effect.Enabled = any
	end
	g.connection = RunService.RenderStepped:Connect(update)
	update()
end
function V.Row(parent, height)
	local row = V.BaseRow(parent, height)
	if V.Settings.theme == "DarkGlass" then row.BackgroundTransparency = .3 end
	return row
end
function V.PolishCard(card, art, image, border, active)
	V.BasePolishCard(card, art, image, border, active)
	if V.Settings.theme == "DarkGlass" then
		card.BackgroundTransparency = .3
		art.BackgroundTransparency = .3
	end
end
-- Layer 5: transparency for the Dark Glass theme.
function V.ApplyGlassTheme()
	if V.Settings.theme == "DarkGlass" then
		V.window.BackgroundTransparency = .42
		V.window.Sidebar.BackgroundTransparency = .5
		V.window.Sidebar.SidebarCornerFill.BackgroundTransparency = 1
		V.search.BackgroundTransparency = .3
		V.hud.BackgroundTransparency = .3
		if V.previewPanel then V.previewPanel.BackgroundTransparency = .42 end
		V.StartGlass()
	end
end

-- A standalone launcher below the avatar preview; chat starts only on click.
function V.RefreshChatTexts()
	local panel = V.chatPanel
	if not panel or not panel.Parent then return end
	panel.Description.Text = V.Txt("Open chat with Discord-style channels.")
	local button = panel.ExecuteChat
	button.Text = button:GetAttribute("Busy") and V.Txt("Loading…") or V.Txt("Execute")
end
function V.ExecuteChat(button)
	local loader = loadstring or load
	if type(loader) ~= "function" then
		V.Notify("Vexro Chat", V.Txt("This executor cannot launch scripts."))
		return
	end
	button.Text = V.Txt("Loading…")
	local function fail()
		if button.Parent then button.Text = V.Txt("Execute") end
		V.Notify("Vexro Chat", V.Txt("Couldn't launch chat. Check your connection and try again."))
	end
	local fetched, source = V.Try("chat.download", V.FetchSite, "/vexrochat.lua")
	if not fetched or type(source) ~= "string" then
		fail()
		return
	end
	local compiled, chunk, compileError = V.Try("chat.compile", loader, source, "VexroChat")
	if not compiled or type(chunk) ~= "function" then
		V.ReportError("chat.compile", compileError or chunk)
		fail()
		return
	end
	local ok = V.Try("chat.run", chunk)
	if not ok then
		fail()
		return
	end
	if button.Parent then button.Text = V.Txt("Execute") end
end
-- Builds (or rebuilds, e.g. after a theme change) the whole menu. See MENU BUILD above for the layers.
function V.BuildUI()
	-- Take down what the previous build left running. The preview's emote is resumed in the new panel.
	V.chatPanel = nil
	V.chatScale = nil
	V.CleanupGlass()
	local p = V.Preview
	local resumeId, resumeName, resumePaused = p.id, p.name, p.paused
	V.StopPreview()
	V.previewPanel = nil
	V.previewScale = nil
	V.windowZoom = nil
	local rebuilding = V.window and V.window.Parent ~= nil
	local wasVisible = V.windowRequestedVisible ~= false
	Motion.Clear()
	V.contentSurface = nil
	V.navSelection = nil
	V.navMarker = nil

	V.BuildWindow()
	V.BuildMotionLayout(rebuilding, wasVisible)
	V.BuildPreviewPanel(resumeId, resumeName, resumePaused)
	V.ApplyGlassTheme()
	V.BuildChatLauncher()
	V.BuildExtras()
	V.BuildMobileQuickUI()
	if V.compact then V.ApplyCompactLayout() end
end

-- Layer 6: a standalone Vexro Chat launcher below the avatar preview.
function V.BuildChatLauncher()
	V.chatPanel = V.Make("Frame", {
		ClipsDescendants = true, Name = "VexroChatLauncher", Size = UDim2.fromOffset(280, 134), BackgroundColor3 = V.T.bg,
		BorderSizePixel = 0
		}, V.gui)
	V.Round(V.chatPanel, 16)
	V.Stroke(V.chatPanel)
	V.chatScale = V.Make("UIScale", {}, V.chatPanel)
	local icon = V.Icon(V.chatPanel, V.Assets.chat, 32, V.T.text)
	icon.Position = UDim2.fromOffset(16, 18)
	local title = V.Label(V.chatPanel, "Vexro Chat", 17)
	title.Font = Enum.Font.GothamMedium
	title.Position = UDim2.fromOffset(60, 13)
	title.Size = UDim2.fromOffset(204, 26)
	local description = V.Label(V.chatPanel, V.Txt("Open chat with Discord-style channels."), 11, true)
	description.Name = "Description"
	description.Position = UDim2.fromOffset(60, 41)
	description.Size = UDim2.fromOffset(204, 34)
	description.TextWrapped = true
	description.TextTruncate = Enum.TextTruncate.None
	local execute = V.Button(V.chatPanel, V.Txt("Execute"), V.ExecuteChat, 248)
	execute.Name = "ExecuteChat"
	execute.Position = UDim2.fromOffset(16, 88)
	execute.Size = UDim2.fromOffset(248, 32)
	execute.BackgroundColor3 = V.T.accent
	execute.TextColor3 = V.T.onAccent
	V.UpdateScale()
	if V.Settings.theme == "DarkGlass" then
		V.chatPanel.BackgroundTransparency = .42
		V.StartGlass()
	end
end

function V.OpenLanguagePicker(onboarding)
	local selected = V.IsLanguage(V.Settings.language) and V.Settings.language or "EN"
	local applying = false
	local restoreWindow = onboarding and V.windowRequestedVisible
	local cancelButton
	if onboarding then V.SetWindowVisible(false, true) end
	V.Modal("VEXRO  /  " .. V.L.language, function(panel, close)
		local body = V.Make("Frame", {Name = "LanguageScreen", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 460)}, panel)
		local globe = V.Icon(body, V.Assets.globe, 26, V.T.text)
		globe.Position = UDim2.fromOffset(0, 2)
		local title = V.Label(body, "", 23)
		title.Name = "Heading"
		title.Position = UDim2.fromOffset(38, 0)
		title.Size = UDim2.new(1, -38, 0, 36)
		local subtitle = V.Label(body, "", 12, true)
		subtitle.Name = "Explanation"
		subtitle.Position = UDim2.fromOffset(0, 43)
		subtitle.Size = UDim2.new(1, 0, 0, 45)
		subtitle.TextWrapped = true
		subtitle.TextTruncate = Enum.TextTruncate.None
		local grid = V.Make("Frame", {
			Name = "LanguageGrid", BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 104),
			Size = UDim2.new(1, 0, 0, 286)
			}, body)
		V.Make("UIGridLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder, FillDirectionMaxCells = 3, CellSize = UDim2.new(1 / 3, -7, 0, 64),
			CellPadding = UDim2.fromOffset(10, 10)
			}, grid)
		local buttons = {}
		local refresh
		for index, entry in ipairs(V.LanguageOptions) do
			local code = entry[1]
			local button = V.Button(grid, "", function()
				selected = code
				refresh()
			end)
			button.Name = "Language_" .. code
			button.LayoutOrder = index
			local badge = V.Label(button, entry[4], 24)
			badge.Name = "Flag"
			badge.Position = UDim2.fromOffset(10, 16)
			badge.Size = UDim2.fromOffset(32, 32)
			badge.TextXAlignment = Enum.TextXAlignment.Center
			badge.TextColor3 = Color3.new(1, 1, 1)
			local name = V.Label(button, entry[2], 15)
			name.Name = "NativeName"
			name.Position = UDim2.fromOffset(49, 8)
			name.Size = UDim2.new(1, -77, 0, 24)
			name.TextScaled = true
			V.Make("UITextSizeConstraint", {MaxTextSize = 14, MinTextSize = 11}, name)
			local english = V.Label(button, entry[3], 10, true)
			english.Name = "EnglishName"
			english.Position = UDim2.fromOffset(49, 33)
			english.Size = UDim2.new(1, -65, 0, 19)
			local check = V.Icon(button, "check", 16, V.T.text)
			check.Name = "SelectedCheck"
			check.Position = UDim2.new(1, -26, .5, -8)
			buttons[code] = button
		end
		local confirm = V.Button(body, "", function()
			if applying or not V.IsLanguage(selected) then return end
			applying = true
			local startup = onboarding and V.state.languageChoosing
			if startup then V.state.startupLanguage = selected end
			V.SetLanguage(selected)
			if not startup then V.SaveData() end
			close()
			if startup then
				V.BuildUI()
			end
		end)
		confirm.Name = "ConfirmLanguage"
		confirm.Position = UDim2.fromOffset(0, 412)
		confirm.Size = UDim2.new(1, 0, 0, 42)
		confirm.BackgroundColor3 = V.T.accent
		confirm.TextColor3 = V.T.onAccent
		refresh = function()
			local copy = V.PickerCopy(selected)
			title.Text = copy.title
			subtitle.Text = copy.body
			confirm.Text = copy.next
			if cancelButton then cancelButton.Text = copy.cancel end
			local heading = panel:FindFirstChildWhichIsA("TextLabel")
			if heading then heading.Text = "VEXRO  /  " .. copy.language end
			title.TextXAlignment = selected == "AR" and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
			subtitle.TextXAlignment = title.TextXAlignment
			body:SetAttribute("SelectedLanguage", selected)
			for code, button in pairs(buttons) do
				local active = code == selected
				button:SetAttribute("Selected", active)
				button.SelectedCheck.Visible = active
				button.BackgroundColor3 = active and V.T.selection or V.T.raised
				button.NativeName.TextColor3 = active and V.T.text or V.T.dim
			end
		end
		refresh()
		task.spawn(function() if V.LoadPicker() and body.Parent then refresh() end end)
		end, {width = 720, height = 570, onClose = function()
			if onboarding then
				V.state.languageChoosing = false
				if V.languageGate then V.languageGate.Open() end
			end
			if onboarding and V.Alive() and V.window and V.window.Parent then V.SetWindowVisible(restoreWindow ~= false, true) end
	end})
	if V.modal and V.modal:FindFirstChild("Panel") then
		for _, button in ipairs(V.modal.Panel:GetChildren()) do
			if button:IsA("TextButton") then
				cancelButton = button
				cancelButton.Name = "LanguageCancel"
				cancelButton.Text = V.PickerCopy(selected).cancel
			end
		end
	end
end

-- Feature actions live here; the existing renderers call these hooks directly.
function V.CopyText(text)
	local copy = setclipboard or toclipboard
	if copy then
		local ok = pcall(copy, tostring(text))
		if ok then
			V.Notify(V.Txt("Copied"), "")
			return
		end
	end
	V.Modal(V.Txt("Copy"), function(panel)
		local input = V.Input(panel, "")
		input.Text = tostring(text)
		input.ClearTextOnFocus = false
	end)
end
function V.ShowEmoteInfo(emote)
	V.Modal(emote.name, function(panel)
		V.Make("ImageLabel", {
			BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 140),
			Image = "rbxthumb://type=Asset&id=" .. emote.id .. "&w=420&h=420", ScaleType = Enum.ScaleType.Fit
			}, panel)
		V.Label(panel, "ID · " .. emote.id, 12, true)
		local description = V.Label(panel, V.L.loading, 12, true)
		description.Size = UDim2.new(1, 0, 0, 72)
		description.TextWrapped = true
		description.TextTruncate = Enum.TextTruncate.None
		V.Button(panel, V.Txt("Copy ID"), function() V.CopyText(emote.id) end, 354)
		V.Button(panel, V.Txt("Copy Roblox page"), function() V.CopyText("https://www.roblox.com/catalog/" .. emote.id) end, 354)
		task.spawn(function()
			local ok, info = pcall(function()
				return game:GetService("MarketplaceService"):GetProductInfo(tonumber(emote.id), Enum.InfoType.Asset)
			end)
			if description.Parent then
				description.Text = ok and (info.Description ~= "" and info.Description or V.Txt("No description available."))
					or V.Txt("Details are currently unavailable.")
			end
		end)
		end, {height = 510})
end
function V.TogglePackFavorite(pack)
	local ids = table.clone(V.Settings.favoriteAnimationPacks or {})
	local index = table.find(ids, pack.id)
	if index then table.remove(ids, index) elseif #ids < 100 then ids[#ids + 1] = pack.id end
	V.Settings.favoriteAnimationPacks = ids
	V.SaveData()
	V.RefreshCards()
end
function V.ExportPlaylist(list)
	if not V.CheckPlaylistName(list.name) then return end
	V.Confirm(V.Txt("Anyone with the link can view an exported copy of this playlist. The link expires after 30 days."), function()
		local data = V.Call("POST", "/emote/playlist/export", {playlistId = list.id})
		if not data or not data.ok then
			if data and (data.error == "playlist_name_link" or data.error == "playlist_name_profanity"
					or data.error == "invalid_playlist_name") then
				V.Notify(V.L.badName, V.PlaylistNameMessage(data.error))
			else V.Notify(V.L.netFail, "") end
			return
		end
		V.Modal(V.Txt("Playlist link"), function(panel, close)
			local input = V.Input(panel, "")
			input.Text = data.url
			input.ClearTextOnFocus = false
			local note = V.Label(panel, V.Txt("Later changes to the playlist won't change this exported copy."), 12, true)
			note.Size = UDim2.new(1, 0, 0, 60)
			note.TextWrapped = true
			V.Button(panel, V.Txt("Copy link"), function() V.CopyText(data.url) end, 354)
			V.Button(panel, V.Txt("Revoke link"), function()
				local revoked = V.Call("POST", "/emote/playlist/revoke-export", {code = data.code})
				if revoked and revoked.ok then close() else V.Notify(V.L.netFail, "") end
				end, 354)
		end)
	end)
end
function V.ImportPlaylist()
	V.Modal(V.Txt("Import playlist"), function(panel, close)
		local input = V.Input(panel, V.Txt("Vexro link or share code"))
		input.Name = "ImportCode"
		local hint = V.Label(panel, V.Txt("A private copy will be added to your account."), 12, true)
		hint.Size = UDim2.new(1, 0, 0, 48)
		hint.TextWrapped = true
		V.Button(panel, V.Txt("Import"), function()
			local value = input.Text:match("^%s*(.-)%s*$")
			local code = value:match("^https://vexroscripts%.com%.tr/playlist%.html%?code=([%w_-]+)$") or value:match("^([%w_-]+)$")
			if not code or #code ~= 16 then
				hint.Text = V.Txt("Enter a valid Vexro link or 16-character code.")
				return
			end
			local data = V.Call("POST", "/emote/playlist/import", {code = code})
			if not data or not data.ok then
				if data and (data.error == "playlist_name_link" or data.error == "playlist_name_profanity"
						or data.error == "invalid_playlist_name") then
					hint.Text = V.PlaylistNameMessage(data.error)
				elseif data and data.error == "empty_playlist" then
					hint.Text = V.Txt("Add at least one emote to the playlist.")
				else hint.Text = V.Txt("The link may be invalid, revoked or expired.") end
				return
			end
			V.LoadPlaylists()
			close()
			V.OpenPlaylist(data.playlist)
			end, 354)
	end)
end
function V.StartSharedPlaylist(list)
	if tonumber(list.creatorId) ~= player.UserId then
		V.Notify(V.L.netFail, V.Txt("Import this playlist into your own account first."))
		return
	end
	V.Confirm(V.Txt("Friends in this server with sync enabled can join this playlist. Start now?"), function()
		V.Settings.syncEmote = true
		V.SaveData()
		V.StartPlaylist(list.name, list.emotes or {}, tostring(list.id))
	end)
end
function V.PublishPlaylistPlayback()
	if (not V.state.sharedPlaylistId and not V.state.syncActive) or not V.anim.track then return end
	local playlistId, track = V.state.sharedPlaylistId, V.anim.track
	V.DeferWrite("playback", function()
		if V.state.sharedPlaylistId ~= playlistId or V.anim.track ~= track or (not playlistId and not V.state.syncActive) then return end
		V.Call("POST", "/v2/sync/playback", {speed = V.Settings.speed, position = track.TimePosition, paused = V.state.paused == true})
	end)
end
function V.ApplySharedPlayback(data)
	local partner = V.state.syncPartner
	if not partner or V.state.sharedPlaylistId then return end
	local id = tonumber(data.emoteId)
	if not id then return end
	local key = tostring(data.playlistId) .. ":" .. tostring(data.index) .. ":" .. tostring(data.updatedAt)
	local step = tostring(data.playlistId) .. ":" .. tostring(data.index) .. ":" .. tostring(id)
	V.state.remotePlaybackVersion = key
	local loading = V.state.current and V.state.current.id == id and not V.anim.track
	local changed = V.state.remotePlaylist ~= step
		or (not loading and (not V.anim.track or (not V.anim.track.IsPlaying and not data.paused)))
	if changed then
		V.state.remotePlaylist = step
		V.PlayEmote(id, data.emoteName, {
			silent = true, fromSync = true, noLoop = data.playlistId ~= "", syncStart = tonumber(data.updatedAt),
			syncSpeed = tonumber(data.speed), syncLoop = data.looped
		})
	end
	V.state.playlistName = data.playlistId ~= "" and tostring(data.name) or nil
	local function apply()
		if not V.Alive() or V.state.syncPartner ~= partner or V.state.remotePlaylist ~= step or V.state.remotePlaybackVersion ~= key then
			return
		end
		local track = V.anim.track
		if not track then return end
		local speed = math.clamp(tonumber(data.speed) or 1, .25, 3)
		local position = (tonumber(data.position) or 0) + (data.paused and 0
				or math.max(0, workspace:GetServerTimeNow() - (tonumber(data.updatedAt) or workspace:GetServerTimeNow())) * speed)
		if track.Length > 0 then
			local target = data.looped and position % track.Length or math.min(position, math.max(0, track.Length - .01))
			local error = math.abs(track.TimePosition - target)
			if data.looped then error = math.min(error, track.Length - error) end
			if error > .06 or data.paused then pcall(function() track.TimePosition = target end) end
		end
		V.state.paused = data.paused == true
		pcall(function() track:AdjustSpeed(data.paused and 0 or speed) end)
		V.RefreshHUD()
	end
	if changed or loading then
		task.spawn(function()
			local elapsed = 0
			while V.Alive() and V.state.remotePlaybackVersion == key and elapsed < 3 and (not V.anim.track or V.anim.track.Length <= 0) do
				elapsed += task.wait()
			end
			apply()
		end)
	else apply() end
end
function V.ShowKeyManager()
	if V.UsesTouchShortcuts() then
		V.ShowMobileQuickManager()
		return
	end
	V.Modal(V.Txt("Key bindings"), function(panel, close)
		local scroll = V.Make("ScrollingFrame", {
			Name = "KeyManager", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 380),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3,
			ScrollBarImageColor3 = V.T.dim
			}, panel)
		V.Stack(scroll, 8)
		local counts = {}
		local entries = {}
		for id, bind in pairs(V.Keybinds) do
			if tonumber(id) and type(bind) == "table" and bind.key then
				counts[bind.key] = (counts[bind.key] or 0) + 1
				entries[#entries + 1] = {id = tonumber(id), name = bind.name or tostring(id), key = bind.key}
			end
		end
		table.sort(entries, function(a, b) return a.name:lower() < b.name:lower() end)
		if #entries == 0 then
			V.Label(scroll, V.Txt("No bindings yet. Use the keyboard icon on an emote card to add one."), 12, true).TextWrapped = true
		end
		for _, entry in ipairs(entries) do
			local row = V.Row(scroll, 78)
			local name = V.Label(row, entry.name, 13)
			name.Position = UDim2.fromOffset(12, 8)
			name.Size = UDim2.new(1, -24, 0, 22)
			local conflict = counts[entry.key] > 1 or entry.key == (V.Keybinds.OpenMenu or "L")
				or entry.key == (V.Keybinds.CancelEmote or "X") or V.IsMovementKey(entry.key)
			local key = V.Label(row, entry.key .. (conflict and V.Txt(" · Conflict") or ""), 11, true)
			key.Position = UDim2.fromOffset(12, 43)
			key.Size = UDim2.new(1, -200, 0, 24)
			local edit = V.Button(row, V.Txt("Change"), function()
				close()
				V.BindKey(entry.id, entry.name)
				end, 80)
			edit.Position = UDim2.new(1, -178, 0, 40)
			local remove = V.Button(row, V.L.delete, function()
				V.Keybinds[tostring(entry.id)] = nil
				V.RebuildKeyMap()
				V.SaveData()
				close()
				V.ShowKeyManager()
				end, 74)
			remove.Position = UDim2.new(1, -86, 0, 40)
		end
		end, {width = 560, height = 500})
end
function V.StorePanelPositions()
	V.Settings.panelPositions = nil
	V.Settings.uiScale = nil
	if V.window then V.windowPosition = V.window.Position end
	if V.open then V.openPosition = V.open.Position end
end
function V.ShowLayoutSettings()
	V.Modal(V.Txt("Interface size and position"), function(panel, close)
		for _, entry in ipairs({{.7, V.Txt("Small")}, {.85, V.Txt("Medium")}, {1, V.Txt("Normal")}, {1.15, V.Txt("Large")}}) do
			V.Button(panel, entry[2] .. " · " .. math.floor(entry[1] * 100) .. "%", function()
				V.uiScale = entry[1]
				V.Settings.uiScale = nil
				V.Settings.panelPositions = nil
				V.UpdateScale()
				V.StorePanelPositions()
				close()
				end, 354)
		end
		V.Button(panel, V.Txt("Reset positions"), function()
			V.uiScale = 1
			V.windowPosition = nil
			V.openPosition = nil
			V.Settings.panelPositions = nil
			V.Settings.uiScale = nil
			V.window.Position = UDim2.fromScale(.5, .5)
			if V.open then V.open.Position = UDim2.new(0, 14, .5, -30) end
			V.ResetQuickSpots()
			V.UpdateScale()
			V.ClampOpenMenu()
			close()
			end, 354)
	end)
end
function V.RetryCloud()
	if V.retryingCloud then return end
	V.retryingCloud = true
	task.spawn(function()
		local ok = V.Try("cloud.retry", function()
			local reg = V.Api("POST", "/auth/init", {username = player.Name, userId = tostring(player.UserId), token = V.GetToken()})
			if not reg or not reg.ok then
				V.Notify(V.L.netFail, V.Txt("Connection failed; your changes were kept."))
				return
			end
			if reg.token then
				V.token = reg.token
				V.SaveCredentials()
			end
			local pending = table.clone(V.Cloud.failedRequests or {})
			for _, entry in pairs(pending) do
				if not V.Alive() then return end
				V.Call("POST", entry.route, entry.body)
				task.wait(.4)
			end
			V.SaveData()
		end)
		V.retryingCloud = false
		if not ok then V.Notify(V.L.netFail, "") end
	end)
end
function V.BuildExtras()
	V.Settings.panelPositions = nil
	V.Settings.uiScale = nil
	if V.windowPosition then V.window.Position = V.windowPosition end
	if V.openPosition then
		V.open.Position = V.openPosition
		V.ClampOpenMenu()
	end
	V.UpdateScale()
	local drag, lastTouch
	V.previewViewport.Active = true
	V.previewViewport.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			drag = input
			lastTouch = input.Position
		end
	end)
	V.previewViewport.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			V.Preview.zoom = math.clamp((V.Preview.zoom or 1) - input.Position.Z * .1, .55, 1.8)
			V.PreviewCamera()
		end
	end)
	if V.orbitMove then V.orbitMove:Disconnect() end
	if V.orbitEnd then V.orbitEnd:Disconnect() end
	V.orbitMove = UserInputService.InputChanged:Connect(function(input)
		if drag and (input == drag
				or (drag.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)) then
			local delta = input.Position - lastTouch
			lastTouch = input.Position
			V.Preview.yaw += delta.X * .012
			V.Preview.pitch = math.clamp((V.Preview.pitch or 0) + delta.Y * .008, -.65, .65)
			V.PreviewCamera()
		end
	end)
	V.orbitEnd = UserInputService.InputEnded:Connect(function(input) if input == drag then drag = nil end end)
	for index, entry in ipairs({{"−", function()
		V.Preview.zoom = math.min(1.8, (V.Preview.zoom or 1) + .15)
		V.PreviewCamera()
		end}, {"+", function()
			V.Preview.zoom = math.max(.55, (V.Preview.zoom or 1) - .15)
			V.PreviewCamera()
		end}, {"↺", function()
			V.Preview.yaw = 0
			V.Preview.pitch = 0
			V.Preview.zoom = 1
			V.PreviewCamera()
	end}}) do
		local b = V.Button(V.previewPanel, "", entry[2], 26)
		b.Name = "CameraControl_" .. index
		b.Position = UDim2.fromOffset(176 + (index - 1) * 28, 40)
		b.Size = UDim2.fromOffset(24, 24)
		local glyph = index == 3 and V.Icon(b, "refresh", 14, V.T.text) or V.Shape(b, index == 1 and "minus" or "plus", 12, V.T.text)
		glyph.Position = index == 3 and UDim2.fromOffset(5, 5) or UDim2.fromOffset(6, 6)
	end
	V.previewPanel:FindFirstChildWhichIsA("TextLabel").Size = UDim2.new(1, -32, 0, 26)
	V.importButton = V.Button(V.searchRow, V.Txt("Import"), V.ImportPlaylist, 104)
	V.importButton.Name = "ImportPlaylist"
	V.importButton.AnchorPoint = Vector2.new(1, 0)
	V.importButton.Position = UDim2.new(1, -146, 0, 0)
	V.importButton.Size = UDim2.fromOffset(104, 40)
	V.importButton.Visible = false
	V.exportButton = V.Button(V.playlistBar, V.Txt("Export"), function()
		local p = V.GetSelectedPlaylist()
		if p then V.ExportPlaylist(p) end
		end, 110)
	V.exportButton.Name = "ExportPlaylist"
	V.exportButton.Position = UDim2.fromOffset(184, 0)
	V.sharedButton = V.Button(V.playlistBar, V.Txt("Play together"), function()
		local p = V.GetSelectedPlaylist()
		if p then V.StartSharedPlaylist(p) end
		end, 124)
	V.sharedButton.Name = "SharedPlaylist"
	V.sharedButton.Position = UDim2.fromOffset(304, 0)
	V.UpdateBrowseChrome()
end
function V.UpdateExtrasChrome()
	local tab = V.state.tab
	if V.packFilters then
		V.packFilters.Visible = tab == "animations"
		for _, b in ipairs(V.packFilters:GetChildren()) do
			if b:IsA("TextButton") then
				b.BackgroundColor3 = b.Name == "PackFilter_" .. (V.state.packFilter or "all") and V.T.raised or V.T.bg
			end
		end
	end
	if V.importButton then
		local selected = tab == "playlists" and V.GetSelectedPlaylist()
		V.importButton.Visible = tab == "playlists" and not selected
		if V.importButton.Visible then V.search.Size = UDim2.new(1, -262, 0, 40) end
		local owned = selected and tonumber(selected.creatorId) == player.UserId
		V.exportButton.Visible = owned == true
		V.sharedButton.Visible = owned == true
	end
end

function V.ApiError(data)
	local messages = {
		invalid_username = "Enter a valid Roblox username (3–20 letters, numbers or underscores).",
		user_not_found = "This user needs to run Vexro Emote first.",
		cannot_add_self = "You cannot add yourself.",
		already_friends = "You are already friends.",
		friend_limit = "Your friend list is full (200).",
		too_many_pending = "Too many pending requests. Try again later.",
		request_not_found = "This request is no longer available.",
		not_friends = "This player is not your friend.",
	}
	local message = type(data) == "table" and messages[data.error]
	return message and V.Txt(message) or V.L.netFail
end

-- Device-local touch shortcuts never change desktop keys or cloud settings.
local quickFile = "VexroEmotes_MobileQuick_" .. tostring(player.UserId) .. ".json"
V.MobileQuick = {}
local platformOk, touchPlatform = pcall(function() return UserInputService:GetPlatform() end)
function V.UsesTouchShortcuts()
	if V.isMobile then return true end
	if platformOk and (touchPlatform == Enum.Platform.IOS or touchPlatform == Enum.Platform.Android) then return true end
	return UserInputService.TouchEnabled
		and (not UserInputService.KeyboardEnabled or not UserInputService.MouseEnabled
			or UserInputService:GetLastInputType() == Enum.UserInputType.Touch)
end
function V.CleanMobileQuick(data)
	local clean = {}
	local count = 0
	if type(data) ~= "table" then return clean end
	for key, item in pairs(data) do
		local id = tonumber(key)
		if count < 100 and id and id > 0 and id <= 9007199254740991 and id == math.floor(id) and type(item) == "table"
			and type(item.name) == "string" and utf8.len(item.name) then
			local ending = utf8.offset(item.name, 65)
			clean[tostring(id)] = {name = item.name:sub(1, ending and ending - 1 or #item.name)}
			count += 1
		end
	end
	return clean
end
function V.ReadMobileQuickData()
	if readfile and isfile and isfile(quickFile) then return HttpService:JSONDecode(readfile(quickFile)) end
end
function V.LoadMobileQuick()
	local ok, data = pcall(V.ReadMobileQuickData)
	V.MobileQuick = V.CleanMobileQuick(ok and data or nil)
end
function V.WriteMobileQuickData(data)
	if type(writefile) ~= "function" then return false end
	return pcall(function() writefile(quickFile, HttpService:JSONEncode(data)) end)
end
function V.SaveMobileQuick()
	V.mobileQuickSaveAt = os.clock() + .5
	V.mobileQuickRevision = (V.mobileQuickRevision or 0) + 1
	if V.mobileQuickSaving then return end
	V.mobileQuickSaving = true
	task.spawn(function()
		while V.Alive() do
			while V.Alive() and os.clock() < V.mobileQuickSaveAt do task.wait(math.max(.01, V.mobileQuickSaveAt - os.clock())) end
			if not V.Alive() then break end
			local revision = V.mobileQuickRevision
			local ok = V.WriteMobileQuickData(V.CleanMobileQuick(V.MobileQuick))
			if not ok then V.Notify(V.Txt("Quick access"), V.Txt("Shortcuts work this session but could not be saved on this device.")) end
			if revision == V.mobileQuickRevision then break end
		end
		V.mobileQuickSaving = false
	end)
end
function V.ToggleMobileQuick(id, name)
	id = tonumber(id)
	if not id or id <= 0 or id > 9007199254740991 or id ~= math.floor(id) then return end
	local key = tostring(id)
	if V.MobileQuick[key] then
		V.MobileQuick[key] = nil
	else
		local count = 0
		for _ in pairs(V.MobileQuick) do count += 1 end
		if count >= 100 then
			V.Notify(V.Txt("Quick access"), V.Txt("You can add up to 100 shortcuts."))
			return
		end
		local title = tostring(name or id)
		local ending = utf8.len(title) and utf8.offset(title, 65)
		V.MobileQuick[key] = {name = utf8.len(title) and title:sub(1, ending and ending - 1 or #title) or tostring(id)}
	end
	V.SaveMobileQuick()
	V.RefreshMobileQuick()
	V.RefreshCards()
end
-- Where the player put each shortcut button (its centre as a fraction of the screen) and which buttons are
-- locked in place. Kept on this device only, like the shortcuts themselves.
local quickSpotFile = "VexroEmotes_QuickSpots_" .. tostring(player.UserId) .. ".json"
local QUICK_SIZE, QUICK_GAP, QUICK_LOCK_SIZE, QUICK_HOLD = 52, 10, 22, .4
V.quickSpots = {emotes = {}, locks = {}}
local function cleanSpot(value)
	local x, y = type(value) == "table" and tonumber(value.x), type(value) == "table" and tonumber(value.y)
	if x and y and x == x and y == y then return {x = math.clamp(x, 0, 1), y = math.clamp(y, 0, 1)} end
	return nil
end
function V.LoadQuickRailSpot()
	local ok, data = V.Try("quickspots.read", function()
		if readfile and isfile and isfile(quickSpotFile) then return HttpService:JSONDecode(readfile(quickSpotFile)) end
	end)
	data = ok and type(data) == "table" and data or {}
	local spots = {emotes = {}, locks = {}}
	if type(data.emotes) == "table" then
		for key, spot in pairs(data.emotes) do
			local clean = tonumber(key) and cleanSpot(spot)
			if clean then spots.emotes[tostring(key)] = clean end
		end
	end
	if type(data.locks) == "table" then
		for key, locked in pairs(data.locks) do if tonumber(key) and locked == true then spots.locks[tostring(key)] = true end end
	end
	V.quickSpots = spots
end
function V.SaveQuickRailSpot()
	-- Entries of removed shortcuts are dropped, so the file never outgrows the shortcut list.
	local emotes, locks = {}, {}
	for key, spot in pairs(V.quickSpots.emotes) do if V.MobileQuick[key] then emotes[key] = spot end end
	for key in pairs(V.quickSpots.locks) do if V.MobileQuick[key] then locks[key] = true end end
	V.quickSpots = {emotes = emotes, locks = locks}
	V.Try("quickspots.write", function()
		if writefile then writefile(quickSpotFile, HttpService:JSONEncode(V.quickSpots)) end
	end)
end
function V.ResetQuickSpots()
	V.quickSpots = {emotes = {}, locks = {}}
	V.SaveQuickRailSpot()
	V.RefreshMobileQuick()
end

-- Places every shortcut on its own: at its saved spot, or by default in a column along the right edge
-- (wrapping leftwards when the screen is full).
function V.LayoutMobileQuick(viewport)
	local layer = V.mobileQuickRail
	if not (layer and layer.Parent) then return end
	viewport = viewport or (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(800, 600)
	local buttons = {}
	for _, child in ipairs(layer:GetChildren()) do if child:GetAttribute("EmoteId") then buttons[#buttons + 1] = child end end
	table.sort(buttons, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
	layer.Visible = V.UsesTouchShortcuts() and #buttons > 0 and not V.state.booting
	local step = QUICK_SIZE + QUICK_GAP
	local perColumn = math.max(1, math.floor((viewport.Y - 48 + QUICK_GAP) / step))
	local rows = math.min(#buttons, perColumn)
	local top = math.max(24, viewport.Y / 2 - (rows * step - QUICK_GAP) / 2)
	local windowOpen = V.window and V.window.Visible and V.windowRequestedVisible
	local wp, ws = windowOpen and V.window.AbsolutePosition, windowOpen and V.window.AbsoluteSize
	local half = QUICK_SIZE / 2
	for index, button in ipairs(buttons) do
		local column, row = (index - 1) // perColumn, (index - 1) % perColumn
		local spot = V.quickSpots.emotes[tostring(button:GetAttribute("EmoteId"))]
		local x = spot and spot.x * viewport.X or viewport.X - 16 - half - column * step
		local y = spot and spot.y * viewport.Y or top + half + row * step
		-- The lock badge sits on the top-right corner, so keep that on screen too.
		x = math.clamp(x, 8 + half, math.max(8 + half, viewport.X - 12 - half))
		y = math.clamp(y, 12 + half, math.max(12 + half, viewport.Y - 8 - half))
		button.Position = UDim2.fromOffset(x, y)
		-- With the menu open a shortcut stays visible beside it, and only hides when it would lie on top of the menu.
		button.Visible = not (windowOpen and x + half > wp.X and x - half < wp.X + ws.X and y + half > wp.Y and y - half < wp.Y + ws.Y)
	end
end

-- A padlock drawn from frames. Locked: closed shackle on an accent badge. Open: shackle lifted and swung aside.
function V.DrawQuickLock(badge, locked)
	local old = badge:FindFirstChild("LockShape")
	if old then old:Destroy() end
	local z = badge.ZIndex
	badge.BackgroundColor3 = locked and V.T.accent or V.T.bg
	badge.BackgroundTransparency = locked and 0 or .15
	local color = locked and V.T.onAccent or V.T.text
	local shape = V.Make("Frame", {
		Name = "LockShape", BackgroundTransparency = 1, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, .5, 0),
		Size = UDim2.fromOffset(12, 13), ZIndex = z + 1
		}, badge)
	local shackle = V.Make("Frame", {
		Name = "Shackle", BackgroundTransparency = 1, Size = UDim2.fromOffset(8, 9), ZIndex = z + 1,
		Position = locked and UDim2.fromOffset(2, 0) or UDim2.fromOffset(5, -3), Rotation = locked and 0 or 12
		}, shape)
	V.Round(shackle, 4)
	V.Make("UIStroke", {Color = color, Thickness = 1.6}, shackle)
	local body = V.Make("Frame", {
		Name = "Body", BackgroundColor3 = color, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 5),
		Size = UDim2.fromOffset(12, 8), ZIndex = z + 2
		}, shape)
	V.Round(body, 2)
	local hole = V.Make("Frame", {
		Name = "Keyhole", BackgroundColor3 = badge.BackgroundColor3, BorderSizePixel = 0, AnchorPoint = Vector2.new(.5, 0),
		Position = UDim2.new(.5, 0, 0, 2), Size = UDim2.fromOffset(3, 3), ZIndex = z + 3
		}, body)
	V.Round(hole, 2)
	V.Make("Frame", {
		Name = "KeySlot", BackgroundColor3 = badge.BackgroundColor3, BorderSizePixel = 0, AnchorPoint = Vector2.new(.5, 0),
		Position = UDim2.new(.5, 0, 0, 4), Size = UDim2.fromOffset(1, 3), ZIndex = z + 3
		}, body)
	badge:SetAttribute("Locked", locked)
end

-- Hold a shortcut to pick it up, then drag it anywhere; a quick tap still plays. A locked shortcut stays put.
-- The touch is followed through its own input object, which keeps updating even while the finger is over
-- another button (screen-wide input events can stop arriving there, which left a picked-up button stuck).
function V.AttachQuickDrag(button, key, stroke)
	local pressed, origin, start, lifted, hold, watch
	local zIndex = button.ZIndex
	local function lift(on)
		lifted = on
		button.ZIndex = on and zIndex + 10 or zIndex
		if stroke then
			stroke.Color = on and V.T.accent or V.T.stroke
			stroke.Thickness = on and 2 or 1
			stroke.Transparency = on and 0 or .2
		end
	end
	local function drop()
		hold, pressed = nil, nil
		if watch then
			watch:Disconnect()
			watch = nil
		end
		if lifted then
			lift(false)
			V.SaveQuickRailSpot()
		end
	end
	local function follow(position)
		local delta = Vector2.new(position.X - origin.X, position.Y - origin.Y)
		if not lifted then
			-- A finger that slides away before the hold completes is neither a tap nor a move.
			if delta.Magnitude > 12 then
				button:SetAttribute("SuppressQuickTap", true)
				drop()
			end
			return
		end
		local camera = workspace.CurrentCamera
		if not camera then return end
		local viewport = camera.ViewportSize
		local center = start + delta
		V.quickSpots.emotes[key] = {x = math.clamp(center.X / viewport.X, 0, 1), y = math.clamp(center.Y / viewport.Y, 0, 1)}
		V.LayoutMobileQuick(viewport)
	end
	button.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
		drop()
		-- A press on the lock badge belongs to the badge: no tap, no pick-up.
		local badge = button:FindFirstChild("QuickLock")
		if badge then
			local p, a, size = input.Position, badge.AbsolutePosition, badge.AbsoluteSize
			if p.X >= a.X and p.X <= a.X + size.X and p.Y >= a.Y and p.Y <= a.Y + size.Y then
				button:SetAttribute("SuppressQuickTap", true)
				return
			end
		end
		button:SetAttribute("SuppressQuickTap", false)
		if V.state.languageChoosing or V.modal then return end
		pressed, origin = input, input.Position
		start = Vector2.new(button.Position.X.Offset, button.Position.Y.Offset)
		if input.UserInputType == Enum.UserInputType.Touch then
			watch = input.Changed:Connect(function(property)
				if pressed ~= input then return end
				if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
					drop()
				elseif property == "Position" then follow(input.Position) end
			end)
		end
		local token = {}
		hold = token
		task.delay(QUICK_HOLD, function()
			if hold ~= token or pressed ~= input or V.quickSpots.locks[key] or not button.Parent or not V.Alive() then return end
			button:SetAttribute("SuppressQuickTap", true)
			lift(true)
		end)
	end)
	-- The mouse (and any touch whose own updates stop) is followed through the screen-wide events as well.
	local moved = UserInputService.InputChanged:Connect(function(input)
		if not pressed then return end
		if input == pressed and input.UserInputType == Enum.UserInputType.Touch and watch then return end
		if input == pressed or (pressed.UserInputType == Enum.UserInputType.MouseButton1
				and input.UserInputType == Enum.UserInputType.MouseMovement) then follow(input.Position) end
	end)
	local ended = UserInputService.InputEnded:Connect(function(input) if input == pressed then drop() end end)
	local touchEnded = UserInputService.TouchEnded:Connect(function(input) if input == pressed then drop() end end)
	button.Destroying:Connect(function()
		drop()
		moved:Disconnect()
		ended:Disconnect()
		touchEnded:Disconnect()
	end)
end
-- The lock badge on a shortcut's top-right corner: tap to lock or unlock that one button.
function V.BuildQuickLock(button, key)
	local badge = V.Make("TextButton", {
		Name = "QuickLock", Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(.5, .5),
		Position = UDim2.new(1, -4, 0, 4), Size = UDim2.fromOffset(QUICK_LOCK_SIZE, QUICK_LOCK_SIZE),
		BorderSizePixel = 0, ZIndex = button.ZIndex + 3
		}, button)
	V.Round(badge, QUICK_LOCK_SIZE / 2)
	V.Make("UIStroke", {Color = V.T.stroke, Thickness = 1, Transparency = .2}, badge)
	V.DrawQuickLock(badge, V.quickSpots.locks[key] == true)
	badge.Activated:Connect(function()
		V.quickSpots.locks[key] = not V.quickSpots.locks[key] or nil
		V.DrawQuickLock(badge, V.quickSpots.locks[key] == true)
		V.SaveQuickRailSpot()
	end)
end
function V.RefreshMobileQuick()
	local layer = V.mobileQuickRail
	if not (layer and layer.Parent) then return end
	for _, child in ipairs(layer:GetChildren()) do if child:IsA("GuiObject") then child:Destroy() end end
	local entries = {}
	for id, item in pairs(V.MobileQuick) do entries[#entries + 1] = {id = tonumber(id), name = item.name} end
	table.sort(entries, function(a, b) return a.id < b.id end)
	for index, item in ipairs(entries) do
		local key = tostring(item.id)
		local button = V.Button(layer, "", function(clicked)
			if not clicked:GetAttribute("SuppressQuickTap") and not V.state.languageChoosing and not V.modal then V.TogglePlay(item.id) end
			end, QUICK_SIZE)
		button.Name = "QuickEmote_" .. key
		button.LayoutOrder = index
		button.AnchorPoint = Vector2.new(.5, .5)
		button.Size = UDim2.fromOffset(QUICK_SIZE, QUICK_SIZE)
		button.ZIndex = 16
		button.BackgroundColor3 = V.T.raised
		button:SetAttribute("EmoteId", item.id)
		button:SetAttribute("EmoteName", item.name)
		V.Round(button, 14)
		local stroke = V.Stroke(button)
		local image = V.Make("ImageLabel", {
			Name = "EmoteThumbnail", BackgroundTransparency = 1, Position = UDim2.fromOffset(3, 3),
			Size = UDim2.fromOffset(46, 46), Image = "rbxthumb://type=Asset&id=" .. key .. "&w=150&h=150",
			ScaleType = Enum.ScaleType.Fit, ZIndex = 17
			}, button)
		V.Round(image, 11)
		V.BuildQuickLock(button, key)
		V.AttachQuickDrag(button, key, stroke)
	end
	V.LayoutMobileQuick()
	if V.filters and V.filters.keys then V.filters.keys.Text = V.UsesTouchShortcuts() and V.Txt("Quick access") or V.L.keys end
end
-- A transparent full-screen layer: each shortcut inside it is placed on its own.
function V.BuildMobileQuickUI()
	V.mobileQuickRail = V.Make("Frame", {
		Name = "MobileQuickEmotes", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 15
		}, V.gui)
	V.RefreshMobileQuick()
end
function V.ShowMobileQuickManager()
	V.Modal(V.Txt("Quick access"), function(panel, close)
		local scroll = V.Make("ScrollingFrame", {
			Name = "MobileQuickManager", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 330),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3
			}, panel)
		V.Stack(scroll, 8)
		if not next(V.MobileQuick) then
			V.Label(scroll, V.Txt("Use Quick access in the card menu to add or remove a shortcut."), 13, true).TextWrapped = true
		end
		for id, item in pairs(V.MobileQuick) do
			local row = V.Row(scroll, 56)
			local label = V.Label(row, item.name, 13)
			label.Position = UDim2.fromOffset(10, 16)
			label.Size = UDim2.new(1, -110, 0, 24)
			local remove = V.Button(row, V.L.delete, function()
				V.ToggleMobileQuick(tonumber(id), item.name)
				close()
				V.ShowMobileQuickManager()
				end, 80)
			V.Right(remove)
		end
		end, {width = 450, height = 440})
end
local touchMode = V.UsesTouchShortcuts()
track(UserInputService.LastInputTypeChanged:Connect(function()
	local mode = V.UsesTouchShortcuts()
	if mode ~= touchMode then
		touchMode = mode
		V.RefreshMobileQuick()
		if V.content then V.RefreshCards() end
	end
end))

-- Automatic Cloud bootstrap. Public Roblox identity is a convenience identifier.
-- No password, email, profile code or shared service key is requested by the client.
local refreshingSession = false
local lastSessionAttempt = -math.huge
function V.RefreshSession(rejectedToken)
	if not V.Alive() then return false end
	if refreshingSession then
		refreshingSession.Wait()
		return V.Alive() and V.sessionRefreshOK == true
	end
	if rejectedToken and V.GetToken() ~= rejectedToken then return true end
	if os.clock() - lastSessionAttempt < 5 then return false end
	lastSessionAttempt = os.clock()
	local gate = V.Gate()
	refreshingSession = gate
	local ok, result = V.Try("session.refresh", function()
		local token = V.GetToken()
		if type(token) ~= "string" or not token:match("^vx1_%x+$") or #token ~= 68 then
			token = "vx1_" .. HttpService:GenerateGUID(false):gsub("-", ""):lower() .. HttpService:GenerateGUID(false):gsub("-", ""):lower()
		end
		return V.Api("POST", "/auth/automatic", {userId = player.UserId, username = player.Name, token = token})
	end)
	V.sessionRefreshOK = ok and V.Alive() and type(result) == "table" and result.ok == true and type(result.token) == "string"
	if V.sessionRefreshOK then V.token = result.token end
	refreshingSession = false
	gate.Open()
	if V.sessionRefreshOK then V.SaveCredentials() end
	return V.sessionRefreshOK
end
function V.Register()
	return V.RefreshSession() and V.RegisterAccount()
end
function V.StartLoops()
	if V.cloudLoopsStarted then return end
	V.cloudLoopsStarted = true
	V.RunCloudLoops()
end

-- Update notes and the automatic version check.
-- Server: GET /api/updates/latest?lang=XX (public). The last seen release is kept in the Vexro Cloud settings (lastSeenUpdate).
V.ClientVersion = "6.3.3"
V.UpdateScriptUrl = SITE_URL .. "/vexroemotes.luau"

V.DefineCopy("update", {
	title = "Update Notes", ok = "OK", newVersion = "New version available", restarting = "Restarting the script...",
	version = "Version", new = "New", fix = "Fix", improve = "Improved"
})
V.UpdateTagColors = {new = Color3.fromRGB(84, 201, 126), fix = Color3.fromRGB(255, 171, 64), improve = Color3.fromRGB(96, 165, 255)}

function V.UpdateText()
	return V.CopyFor("update")
end

-- "6.10.0" > "6.9.0": versions are compared numerically.
function V.CompareVersions(a, b)
	local function parts(value)
		local out = {}
		for piece in tostring(value or "0"):gmatch("%d+") do out[#out + 1] = tonumber(piece) or 0 end
		return out
	end
	local left, right = parts(a), parts(b)
	for index = 1, math.max(#left, #right) do
		local diff = (left[index] or 0) - (right[index] or 0)
		if diff ~= 0 then return diff > 0 and 1 or -1 end
	end
	return 0
end

-- Server data is untrusted: types, lengths and the id format are checked.
function V.NormalizeRelease(data)
	if type(data) ~= "table" or data.ok ~= true then return nil end
	local id = type(data.id) == "string" and data.id:match("^[%w%._%-]+$") and #data.id <= 64 and data.id or nil
	local version = type(data.version) == "string" and data.version:match("^%d[%d%.]*$") and data.version or nil
	local clientVersion = type(data.clientVersion) == "string" and data.clientVersion:match("^%d[%d%.]*$") and data.clientVersion or nil
	if not (id and version and clientVersion) or type(data.items) ~= "table" then return nil end
	local items = {}
	for _, item in ipairs(data.items) do
		if #items >= 12 then break end
		if type(item) == "table" and type(item.text) == "string" and item.text ~= "" then
			local kind = V.UpdateTagColors[item.type] and item.type or "new"
			items[#items + 1] = {type = kind, text = item.text:sub(1, 480)}
		end
	end
	if #items == 0 then return nil end
	return {id = id, version = version, clientVersion = clientVersion, title = type(data.title) == "string"
			and data.title:sub(1, 160) or "", items = items,
		date = type(data.publishedAt) == "string" and data.publishedAt:match("^%d%d%d%d%-%d%d%-%d%d") or nil}
end

function V.FetchLatestRelease(language)
	for attempt = 1, 2 do
		local data, status = V.Api("GET", "/updates/latest?lang=" .. tostring(language or "EN"))
		local release = status == 200 and V.NormalizeRelease(data) or nil
		if release then return release end
		if attempt == 1 then task.wait(1.5) end
	end
	return nil
end

-- The downloaded source must declare exactly the version the release announced. This keeps a stale cache, an
-- error page or an unrelated script from being run, and stops restart loops on a mismatched release.
-- It is not a signature: whoever controls the site controls the script, the same as for the first download.
function V.SourceDeclaresVersion(source, version)
	local declared = source:match('\nV%.ClientVersion = "([%d%.]+)"')
	return declared ~= nil and declared == version
end

function V.FetchScriptSource(expectedVersion)
	local url = V.UpdateScriptUrl .. "?v=" .. tostring(os.time())
	local ok, source = V.Try("update.download", game.HttpGet, game, url)
	if not (ok and type(source) == "string") and HttpFunc then
		local hok, res = V.Try("update.download", HttpFunc, {Url = url, Method = "GET"})
		source = hok and res and res.Body or nil
	end
	if type(source) ~= "string" or #source < 20000 or not source:find("VexroEmotesCleanup", 1, true) then return nil end
	if expectedVersion and not V.SourceDeclaresVersion(source, expectedVersion) then
		V.ReportError("update.version", "downloaded source does not declare version " .. tostring(expectedVersion))
		return nil
	end
	return source
end

-- Opens a dialog without V.Modal's automatic "Cancel" button (the only way out is OK).
local function openUpdateModal(title, build, options)
	V.Modal(title, build, options)
	local panel = V.modal and V.modal:FindFirstChild("Panel")
	local cancel = panel and panel:FindFirstChild("ModalCancel")
	if cancel then cancel.Visible = false end
end

function V.OpenUpdateNotes(release)
	local copy = V.UpdateText()
	local rtl = V.Settings.language == "AR"
	local align = rtl and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
	local acknowledged = false
	openUpdateModal("VEXRO  /  " .. copy.title, function(panel, close)
		local body = V.Make("Frame", {Name = "UpdateNotes", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 312)}, panel)
		local pill = V.Make("TextLabel", {Name = "VersionPill", BackgroundColor3 = V.T.accent, BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = V.T.onAccent
				or Color3.new(),
			Text = copy.version .. " " .. release.version, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 24), AnchorPoint = Vector2.new(rtl
					and 1 or 0, 0), Position = UDim2.new(rtl and 1 or 0, 0, 0, 0)}, body)
		V.Round(pill, 12)
		V.Make("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, pill)
		if release.date then
			local date = V.Label(body, release.date, 11, true)
			date.Name = "ReleaseDate"
			date.Size = UDim2.new(1, -130, 0, 24)
			date.Position = UDim2.fromOffset(rtl and 0 or 130, 0)
			date.TextXAlignment = Enum.TextXAlignment.Left
		end
		V.Make("TextLabel", {Name = "ReleaseTitle", BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 20, TextColor3 = V.T.text, TextWrapped = true, TextXAlignment = align, TextYAlignment = Enum.TextYAlignment.Top,
			Text = release.title, Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 0, 54)}, body)
		local list = V.Make("ScrollingFrame", {Name = "UpdateItems", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 94), Size = UDim2.new(1, 0, 0, 164),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3, ScrollBarImageColor3 = V.T.dim}, body)
		V.Make("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, list)
		for index, item in ipairs(release.items) do
			local row = V.Make("Frame", {
				Name = "Item" .. index, LayoutOrder = index, BackgroundColor3 = V.T.raised, BorderSizePixel = 0,
				AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, -8, 0, 0)
				}, list)
			V.Round(row, 10)
			V.Make("UIPadding", {PaddingBottom = UDim.new(0, 10)}, row)
			local tag = V.Make("TextLabel", {Name = "Tag", BackgroundColor3 = V.UpdateTagColors[item.type], BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(16, 16, 16),
				Text = copy[item.type]
					or item.type, TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = Vector2.new(rtl and 1
						or 0, 0), Position = UDim2.new(rtl and 1 or 0, rtl and -10
						or 10, 0, 10), Size = UDim2.fromOffset(84, 22)}, row)
			V.Round(tag, 11)
			V.Make("TextLabel", {Name = "Text", BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = V.T.text, TextWrapped = true, TextXAlignment = align, TextYAlignment = Enum.TextYAlignment.Top,
				AutomaticSize = Enum.AutomaticSize.Y, Text = item.text, Position = UDim2.fromOffset(rtl and 10
						or 104, 10), Size = UDim2.new(1, -114, 0, 0)}, row)
		end
		local confirm = V.Button(body, copy.ok, function()
			if acknowledged then return end
			acknowledged = true
			V.Settings.lastSeenUpdate = release.id
			V.SaveData()
			close()
		end)
		confirm.Name = "ConfirmUpdateNotes"
		confirm.Position = UDim2.fromOffset(0, 268)
		confirm.Size = UDim2.new(1, 0, 0, 42)
		confirm.BackgroundColor3 = V.T.accent
		confirm.TextColor3 = V.T.onAccent or Color3.new()
		end, {width = 580, height = 410})
end

function V.ShowUpdateRestart()
	local copy = V.UpdateText()
	openUpdateModal("VEXRO  /  " .. copy.newVersion, function(panel)
		local body = V.Make("Frame", {Name = "UpdateRestart", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 70)}, panel)
		local label = V.Label(body, copy.restarting, 15)
		label.Name = "RestartText"
		label.Size = UDim2.new(1, 0, 0, 40)
		label.Position = UDim2.fromOffset(0, 10)
		label.TextWrapped = true
		label.TextTruncate = Enum.TextTruncate.None
		label.TextXAlignment = V.Settings.language == "AR" and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
		end, {width = 460, height = 170})
end

-- When a newer version is released, download the script again and start it. Tried once per version per session
-- (loop protection).
function V.RestartForUpdate(release)
	local genv = _genv()
	if genv.VexroUpdateRestartFor == release.clientVersion or not loadstring then return false end
	local source = V.FetchScriptSource(release.clientVersion)
	if not source or not V.Alive() then return false end
	genv.VexroUpdateRestartFor = release.clientVersion
	V.ShowUpdateRestart()
	task.wait(2.6)
	if not V.Alive() then return true end
	local chunk, compileError = loadstring(source)
	if type(chunk) ~= "function" then
		V.ReportError("update.compile", compileError)
		if V.modal then V.modal:Destroy() end
		return false
	end
	-- The new script cleans up this instance first (VexroEmotesCleanup).
	task.spawn(chunk)
	return true
end

function V.CheckForUpdates()
	if not V.Alive() or V.updateCheckStarted then return end
	V.updateCheckStarted = true
	local release = V.FetchLatestRelease(V.Settings.language or "EN")
	if not release or not V.Alive() then return end
	if V.CompareVersions(release.clientVersion, V.ClientVersion) > 0 and V.RestartForUpdate(release) then return end
	if V.Settings.lastSeenUpdate == release.id then return end
	local deadline = os.clock() + 60
	while V.Alive() and ((V.modal and V.modal.Parent) or V.state.languageChoosing) and os.clock() < deadline do task.wait(.25) end
	if not V.Alive() or (V.modal and V.modal.Parent) or V.Settings.lastSeenUpdate == release.id then return end
	V.OpenUpdateNotes(release)
end

-- Refreshes the small texts that are not rebuilt when the language changes at runtime.
V.DefineCopy("usage", {label = "Using Vexro"})
function V.UsingVexroText()
	return V.CopyFor("usage").label
end
function V.RefreshExtraTexts()
	if not V.Alive() then return end
	if V.packFilters then
		for _, key in ipairs({"all", "favorites"}) do
			local button = V.packFilters:FindFirstChild("PackFilter_" .. key)
			if button then button.Text = V.L[key] end
		end
	end
	if V.importButton then V.importButton.Text = V.Txt("Import") end
	if V.exportButton then V.exportButton.Text = V.Txt("Export") end
	if V.sharedButton then V.sharedButton.Text = V.Txt("Play together") end
	local caption = V.window and V.window:FindFirstChild("Caption", true)
	if caption and caption.Parent and caption.Parent.Name == "ActiveUsage" then caption.Text = V.UsingVexroText() end
end

-- Advanced playback: start position, emote weight, fade in/out, stopping other animations, focus and focus blur.
-- Opened from one row in the Settings tab; the values are stored in the Vexro Cloud settings.
local LightingService = game:GetService("Lighting")
for _, staleName in ipairs({"VexroFocusDOF", "VexroReflexBloom", "VexroReflexColor"}) do
	local stale = LightingService:FindFirstChild(staleName)
	if stale then stale:Destroy() end
end

V.PlaybackDefaults = {
	playStart = 0, playWeight = 1, playFadeIn = .1, playFadeOut = .1, stopOthers = false, focusCamera = false,
	focusBlur = false, reflexos = false
}
V.PlaybackLimits = {playStart = {0, 10}, playWeight = {.1, 1}, playFadeIn = {0, 2}, playFadeOut = {0, 2}}

V.DefineCopy("playback", {
	done = "Done", reflexos = "Reflections", title = "Advanced playback", hint = "Applied while an emote plays.",
	reset = "Reset to defaults", stopOthers = "Stop other animations", focusCamera = "Focus", focusBlur = "Focus blur",
	playStart = "Start position", playWeight = "Emote weight", playFadeIn = "Fade in", playFadeOut = "Fade out", on = "On",
	off = "Off", sec = "s"
})

function V.PlaybackText(key)
	return V.CopyFor("playback")[key] or key
end

-- Default when nothing is saved; numbers are clamped to their limits (against broken or old cloud data).
function V.PlaySetting(key)
	local value = V.Settings[key]
	local limits = V.PlaybackLimits[key]
	if limits then
		value = tonumber(value)
		if not value or value ~= value then value = V.PlaybackDefaults[key] end
		return math.clamp(value, limits[1], limits[2])
	end
	if value == nil then return V.PlaybackDefaults[key] end
	return value == true
end

function V.PlaybackValues()
	return V.PlaySetting("playFadeIn"), V.PlaySetting("playWeight"), V.PlaySetting("playStart")
end

function V.PlaybackFadeOut() return V.PlaySetting("playFadeOut") end

-- Before a new emote starts, optionally stops the other playing animations (except the emote's own track).
function V.PrepareEmoteTrack(animator, emoteTrack)
	if not V.PlaySetting("stopOthers") then return end
	pcall(function()
		for _, other in ipairs(animator:GetPlayingAnimationTracks()) do
			if other ~= emoteTrack then other:Stop(V.PlaySetting("playFadeIn")) end
		end
	end)
end

-- Focus: a DepthOfField effect that keeps the character sharp and blurs the background while an emote plays.
local function focusActive()
	return V.state.current ~= nil and (V.PlaySetting("focusCamera") or V.PlaySetting("focusBlur"))
end
task.spawn(function()
	local effect
	while V.Alive() do
		local want = focusActive()
		if want and not effect then
			effect = Instance.new("DepthOfFieldEffect")
			effect.Name = "VexroFocusDOF"
			effect.Parent = LightingService
		elseif not want and effect then
			effect:Destroy()
			effect = nil
		end
		if effect then
			local strong = V.PlaySetting("focusBlur")
			effect.FarIntensity = strong and 1 or .45
			effect.NearIntensity = strong and .35 or 0
			effect.InFocusRadius = strong and 8 or 18
			local camera = workspace.CurrentCamera
			local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if camera and root then effect.FocusDistance = (camera.CFrame.Position - root.Position).Magnitude end
			RunService.Heartbeat:Wait()
		else
			task.wait(.15)
		end
	end
	if effect then effect:Destroy() end
end)

-- Reflections: adds a light bloom and color correction to Lighting. Removed when turned off or when the script stops.
task.spawn(function()
	local bloom, color
	local function clear()
		if bloom then
			bloom:Destroy()
			bloom = nil
		end
		if color then
			color:Destroy()
			color = nil
		end
	end
	while V.Alive() do
		if V.PlaySetting("reflexos") then
			if not (bloom and bloom.Parent) then
				bloom = Instance.new("BloomEffect")
				bloom.Name = "VexroReflexBloom"
				bloom.Intensity = .22
				bloom.Size = 18
				bloom.Threshold = .88
				bloom.Parent = LightingService
			end
			if not (color and color.Parent) then
				color = Instance.new("ColorCorrectionEffect")
				color.Name = "VexroReflexColor"
				color.Contrast = .1
				color.Saturation = .04
				color.Parent = LightingService
			end
		else
			clear()
		end
		task.wait(.3)
	end
	clear()
end)

-- One On/Off row of the advanced playback dialog.
function V.PlaybackToggleRow(list, key, ctx)
	local row = V.Row(list, 48)
	row.Name = "Toggle_" .. key
	row.LayoutOrder = ctx.nextOrder()
	local title = V.Label(row, V.PlaybackText(key), 14)
	title.Position = UDim2.fromOffset(14, 12)
	title.Size = UDim2.new(1, -130, 0, 24)
	title.TextXAlignment = ctx.rtl and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
	local function paint(button)
		local on = V.PlaySetting(key)
		button.Text = on and V.PlaybackText("on") or V.PlaybackText("off")
		button.BackgroundColor3 = on and V.T.accent or V.T.raised
		button.TextColor3 = on and (V.T.onAccent or Color3.new()) or V.T.text
	end
	local button = V.Button(row, "", function(self)
		V.Settings[key] = not V.PlaySetting(key)
		paint(self)
		end, 96)
	V.Right(button)
	paint(button)
	ctx.painters[#ctx.painters + 1] = function() paint(button) end
end

-- One slider row of the advanced playback dialog; the value is rounded to `decimals` places.
function V.PlaybackSliderRow(list, key, decimals, ctx)
	local limits = V.PlaybackLimits[key]
	local low, high = limits[1], limits[2]
	local row = V.Row(list, 60)
	row.Name = "Slider_" .. key
	row.LayoutOrder = ctx.nextOrder()
	local title = V.Label(row, V.PlaybackText(key), 13)
	title.Position = UDim2.fromOffset(14, 8)
	title.Size = UDim2.new(1, -110, 0, 20)
	title.TextXAlignment = ctx.rtl and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
	local valueLabel = V.Label(row, "", 13)
	valueLabel.Name = "Value"
	valueLabel.AnchorPoint = Vector2.new(1, 0)
	valueLabel.Position = UDim2.new(1, -14, 0, 8)
	valueLabel.Size = UDim2.fromOffset(86, 20)
	valueLabel.TextXAlignment = Enum.TextXAlignment.Right
	valueLabel.TextColor3 = V.T.accent
	local rail = V.Make("TextButton", {
		Name = "Rail", Text = "", AutoButtonColor = false, BackgroundColor3 = V.T.raised, BorderSizePixel = 0,
		Position = UDim2.new(0, 14, 0, 40), Size = UDim2.new(1, -28, 0, 8)
		}, row)
	V.Round(rail, 4)
	local fill = V.Make("Frame", {
		Name = "Fill", BackgroundColor3 = V.T.accent, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1)
		}, rail)
	V.Round(fill, 4)
	local knob = V.Make("Frame", {
		Name = "Knob", BackgroundColor3 = V.T.text, BorderSizePixel = 0, AnchorPoint = Vector2.new(.5, .5),
		Position = UDim2.fromScale(0, .5), Size = UDim2.fromOffset(16, 16)
		}, rail)
	V.Round(knob, 8)
	local function paint()
		local value = V.PlaySetting(key)
		local ratio = (value - low) / (high - low)
		fill.Size = UDim2.fromScale(ratio, 1)
		knob.Position = UDim2.fromScale(ratio, .5)
		valueLabel.Text = string.format("%." .. decimals .. "f", value) .. (key == "playWeight" and ""
				or (" " .. V.PlaybackText("sec")))
	end
	local function setFromX(x)
		local width = math.max(rail.AbsoluteSize.X, 1)
		local ratio = math.clamp((x - rail.AbsolutePosition.X) / width, 0, 1)
		local step = 10^-decimals
		V.Settings[key] = math.clamp(math.floor((low + (high - low) * ratio) / step + .5) * step, low, high)
		paint()
		if key == "playWeight" then ctx.applyWeight() end
	end
	local dragging = false
	rail.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			setFromX(input.Position.X)
		end
	end)
	local moved = UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
				or input.UserInputType == Enum.UserInputType.Touch) then
			setFromX(input.Position.X)
		end
	end)
	local released = UserInputService.InputEnded:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
		end
	end)
	row.Destroying:Connect(function()
		moved:Disconnect()
		released:Disconnect()
	end)
	paint()
	ctx.painters[#ctx.painters + 1] = paint
	row:SetAttribute("SetValue", key)
end

function V.ShowPlaybackSettings()
	local rtl = V.Settings.language == "AR"
	-- The values are saved when the dialog opens: Cancel restores them, Done keeps them. Only Done writes to Vexro Cloud.
	local snapshot = {}
	for key in pairs(V.PlaybackDefaults) do snapshot[key] = V.Settings[key] end
	local confirmed, finished = false, false
	local painters = {}
	local function applyWeight()
		if V.anim.track then pcall(function() V.anim.track:AdjustWeight(V.PlaySetting("playWeight")) end) end
	end
	V.Modal("VEXRO  /  " .. V.PlaybackText("title"), function(panel, close)
		local hint = V.Label(panel, V.PlaybackText("hint"), 12, true)
		hint.Name = "PlaybackHint"
		local list = V.Make("ScrollingFrame", {
			Name = "PlaybackList", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 416),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollBarThickness = 3,
			ScrollBarImageColor3 = V.T.dim
			}, panel)
		V.Stack(list, 8)
		local order = 0
		local function nextOrder()
			order += 1
			return order
		end
		local ctx = {rtl = rtl, nextOrder = nextOrder, painters = painters, applyWeight = applyWeight}
		V.PlaybackToggleRow(list, "stopOthers", ctx)
		V.PlaybackToggleRow(list, "focusCamera", ctx)
		V.PlaybackToggleRow(list, "focusBlur", ctx)
		V.PlaybackToggleRow(list, "reflexos", ctx)
		V.PlaybackSliderRow(list, "playStart", 2, ctx)
		V.PlaybackSliderRow(list, "playWeight", 2, ctx)
		V.PlaybackSliderRow(list, "playFadeIn", 2, ctx)
		V.PlaybackSliderRow(list, "playFadeOut", 2, ctx)
		local reset = V.Button(list, V.PlaybackText("reset"), function()
			for key, value in pairs(V.PlaybackDefaults) do V.Settings[key] = value end
			applyWeight()
			for _, paint in ipairs(painters) do paint() end
			end, 200)
		reset.Name = "ResetPlayback"
		reset.LayoutOrder = nextOrder()
		reset.Size = UDim2.new(1, -2, 0, 40)
		-- Done: saves and closes. (The modal's own Cancel button is below; it restores the values through onClose.)
		local doneButton = V.Button(panel, V.PlaybackText("done"), function()
			if finished then return end
			confirmed = true
			V.SaveData()
			close()
			V.RefreshHUD()
			end, 200)
		doneButton.Name = "DonePlayback"
		doneButton.Size = UDim2.new(1, 0, 0, 40)
		doneButton.BackgroundColor3 = V.T.accent
		doneButton.TextColor3 = V.T.onAccent or Color3.new()
		end, {width = 500, height = 610, onClose = function()
			if finished then return end
			finished = true
			if not confirmed then
				for key in pairs(V.PlaybackDefaults) do V.Settings[key] = snapshot[key] end
				applyWeight()
			end
	end})
end

-- Search trends: the list opens under the empty search box. A search is only reported when the player
-- actually plays an emote found by it, so half-typed words never become trends.
local TREND_ICON = "rbxthumb://type=Asset&id=129818530869054&w=150&h=150"
local TREND_LIMIT = 5
local TREND_REFRESH = 60
local ROW_HEIGHT = 32
V.Trends = {items = {}, fetchedAt = -math.huge, reported = {}}

local function trendLength(text)
	return utf8.len(text) or #text
end

-- Single letters and unfinished words are never sent; short codes such as "r6" are fine.
function V.TrendQuery(raw)
	local query = tostring(raw or ""):lower():gsub("%s+", " "):match("^%s*(.-)%s*$")
	if trendLength(query) > 24 or (trendLength(query) < 3 and not query:match("^%a%d$")) then return nil end
	return query
end

function V.RecordSearch()
	if V.state.tab ~= "emotes" then return end
	local query = V.TrendQuery(V.state.query)
	if not query or V.Trends.reported[query] then return end
	V.Trends.reported[query] = true
	task.spawn(function() V.Call("POST", "/emote/search/record", {query = query}) end)
end

function V.PlayFromCard(id)
	local stopping = V.state.current and V.state.current.id == id
	if not stopping then V.RecordSearch() end
	V.TogglePlay(id)
end

-- Server data is untrusted: only short plain words are shown.
function V.CleanTrends(list)
	local clean = {}
	if type(list) ~= "table" then return clean end
	for _, item in ipairs(list) do
		if #clean < TREND_LIMIT and type(item) == "string" and utf8.len(item) and not item:find("%p") and V.TrendQuery(item) == item then
			clean[#clean + 1] = item
		end
	end
	return clean
end

function V.HideTrends()
	if V.trendPanel then
		V.trendPanel:Destroy()
		V.trendPanel = nil
	end
end

local function canShowTrends()
	return V.Alive() and V.window and V.search and V.search.Parent and V.state.tab == "emotes" and V.search.Text == ""
		and not V.modal and not V.state.languageChoosing
end

function V.DrawTrends()
	V.HideTrends()
	local items = V.Trends.items
	if #items == 0 or not canShowTrends() then return end
	local panel = V.Make("Frame", {
		Name = "SearchTrends", Active = true, Position = UDim2.fromOffset(V.ChromeMetrics and V.ChromeMetrics().left or 208, V.ChromeMetrics and V.ChromeMetrics().search + 40 or 104), BackgroundColor3 = V.T.overlay or V.T.panel,
		BorderSizePixel = 0, Size = UDim2.new(1, -398, 0, 36 + #items * ROW_HEIGHT), ZIndex = 15
	}, V.window)
	V.Round(panel, 10)
	V.Stroke(panel)
	local title = V.Label(panel, V.L.trend, 11, true)
	title.Position = UDim2.fromOffset(14, 6)
	title.Size = UDim2.new(1, -28, 0, 22)
	title.ZIndex = 16
	for index, query in ipairs(items) do
		local row = V.Button(panel, query, function()
			V.HideTrends()
			V.search.Text = query
		end, 100)
		row.Name = "Trend" .. index
		row.Position = UDim2.fromOffset(6, 30 + (index - 1) * ROW_HEIGHT)
		row.Size = UDim2.new(1, -12, 0, ROW_HEIGHT - 2)
		row.BackgroundTransparency = 1
		row.TextXAlignment = Enum.TextXAlignment.Left
		row.TextTruncate = Enum.TextTruncate.AtEnd
		row.ZIndex = 16
		V.Make("UIPadding", {PaddingLeft = UDim.new(0, 34)}, row)
		V.Make("ImageLabel", {
			Name = "TrendIcon", BackgroundTransparency = 1, Image = TREND_ICON, ImageColor3 = V.T.accent,
			Position = UDim2.new(0, -24, 0.5, -8), Size = UDim2.fromOffset(16, 16), ZIndex = 17
		}, row)
	end
	V.trendPanel = panel
end

-- Shows the cached list at once, then refreshes it at most once a minute.
function V.ShowTrends()
	if not canShowTrends() then return end
	V.DrawTrends()
	if os.clock() - V.Trends.fetchedAt < TREND_REFRESH then return end
	V.Trends.fetchedAt = os.clock()
	task.spawn(function()
		local data = V.Api("GET", "/emote/search/trending")
		if not (V.Alive() and type(data) == "table" and data.ok) then return end
		V.Trends.items = V.CleanTrends(data.trending)
		if V.search and V.search.Parent and V.search:IsFocused() then V.DrawTrends() end
	end)
end

function V.AttachTrends()
	V.trendPanel = nil
	local search = V.search
	search.Focused:Connect(V.ShowTrends)
	search.FocusLost:Connect(function()
		-- A click on a trend row takes the focus first, so the list closes a moment later.
		task.delay(0.2, function()
			if V.search == search and not search:IsFocused() then V.HideTrends() end
		end)
	end)
	search:GetPropertyChangedSignal("Text"):Connect(function()
		if search.Text ~= "" then V.HideTrends() elseif search:IsFocused() then V.ShowTrends() end
	end)
end

-- Compact layout for phones and other short screens. The desktop layout (menu + preview + chat, 1276x740)
-- would be scaled to about half size there and its text becomes unreadable. In compact mode the side panels
-- are hidden and the menu becomes a smaller panel (icon rail, three card columns) that the player can drag
-- around by the logo. The interface size setting (Small ... Large) applies here too.
local COMPACT_BELOW = .7      -- desktop scale under which the compact layout is used
local COMPACT_HEIGHT = 402        -- header, one full row of compact cards and the playback bar
local COMPACT_WIDTH = 680         -- icon rail and three card columns
local COMPACT_SCALE = .75         -- default size on a phone; the interface size setting multiplies it
local RAIL = 72                   -- width of the icon-only sidebar
V.compact = false

function V.IsCompact(viewport)
	local L = V.Layout
	local desktopFit = math.min((viewport.X - L.screenMarginX) / (L.windowWidth + L.panelGap + L.sideWidth),
		(viewport.Y - L.screenMarginY) / L.windowHeight)
	return desktopFit < COMPACT_BELOW
end

-- Vertical offsets of the browse chrome in both layouts.
function V.ChromeMetrics()
	if V.compact then
		-- Without the playback bar the content and the page row move down into its place.
		local hud = V.hud == nil or V.HudVisible()
		return {left = RAIL + 16, search = 12, filters = 58, contentShift = 120, chromeTop = 56,
			contentBottom = hud and 104 or 42, footer = hud and -100 or -38, hud = -70}
	end
	return {left = 208, search = 64, filters = 116, contentShift = 64, contentBottom = 140, footer = -124, hud = -82}
end

function V.ActionWidth()
	return (V.compact and V.state.tab == "emotes") and 44 or 134
end

function V.ApplyCompactLayout()
	if not (V.window and V.window.Parent and V.searchRow) then return end
	local compact, m = V.compact, V.ChromeMetrics()
	V.heading.Visible = not compact
	local width = -(m.left + 24)
	V.searchRow.Position = UDim2.fromOffset(m.left, m.search)
	-- In compact mode the search row shares the top line with the minimize/close buttons.
	V.searchRow.Size = UDim2.new(1, width - (compact and 98 or 0), 0, 44)
	for _, bar in ipairs({V.filterBar, V.playlistBar}) do
		if bar then
			bar.Position = UDim2.fromOffset(m.left, m.filters)
			bar.Size = UDim2.new(1, width, 0, bar.Size.Y.Offset)
		end
	end
	V.footer.Position = UDim2.new(0, m.left, 1, m.footer)
	V.footer.Size = UDim2.new(1, width, 0, 30)
	V.hud.Position = UDim2.new(0, m.left, 1, m.hud)
	V.hud.Size = UDim2.new(1, width, 0, 64)
	local handle = V.window:FindFirstChild("TitleBar")
	if handle then
		handle.Position = UDim2.fromOffset(compact and 0 or 172, 0)
		handle.Size = compact and UDim2.fromOffset(RAIL, 78) or UDim2.new(1, -262, 0, 82)
	end
	local rule = V.window:FindFirstChild("SidebarRule")
	if rule then rule.Position = UDim2.new(0, compact and RAIL - 1 or 183, 0, 18) end
	local sidebar = V.window:FindFirstChild("Sidebar")
	if sidebar then
		-- Phones: an icon-only rail; the labels come back on a large screen.
		sidebar.Size = UDim2.new(0, compact and RAIL or 184, 1, 0)
		if V.workspaceCaption then V.workspaceCaption.Visible = not compact end
		for _, name in ipairs({"BrandName", "BrandVersion"}) do
			local item = sidebar:FindFirstChild(name)
			if item then item.Visible = not compact end
		end
		local logo = sidebar:FindFirstChild("BrandLogo")
		if logo then logo.Position = UDim2.fromOffset(compact and 16 or 20, 24) end
		local tabWidth = compact and 48 or 160
		if V.navSelection then V.navSelection.Size = UDim2.fromOffset(tabWidth, 44) end
		local index = 0
		for _, name in ipairs({"emotes", "playlists", "settings"}) do
			local b = V.tabButtons[name]
			if b then
				b.Position = UDim2.fromOffset(12, compact and 84 + index * 46 or 137 + index * 52)
				b.Size = UDim2.fromOffset(tabWidth, 44)
				b.TextTransparency = compact and 1 or 0
				index += 1
			end
		end
		local current = V.tabButtons[V.state.tab]
		if current and V.navSelection then
			-- A running tab tween would move the highlight back to the old layout's position.
			V.Motion.Stop(V.navSelection)
			V.Motion.Stop(V.navMarker)
			V.navSelection.Position = current.Position
			V.navMarker.Position = UDim2.fromOffset(0, current.Position.Y.Offset + 12)
		end
		-- The users card and profile do not fit next to the tabs on a short screen.
		for _, name in ipairs({"ActiveUsage", "ProfileAvatar", "ProfileName"}) do
			local item = sidebar:FindFirstChild(name)
			if item then item.Visible = not compact end
		end
		if V.stats then V.stats.Visible = not compact end
	end
	if V.copyAction then V.LayoutCopyAction(false, true) end
	V.HideTrends()
	V.RefreshHUD()
	V.contentRest = nil
	V.UpdateBrowseChrome()
	V.RefreshCards()
end

-- Called from V.UpdateScale. Returns true when the compact layout placed the window itself.
function V.UpdateCompactScale(viewport)
	local compact = V.IsCompact(viewport)
	if compact ~= V.compact then
		V.compact = compact
		-- Back on a large screen the window starts centred again instead of at the phone position.
		if not compact then V.window.Position = UDim2.fromScale(.5, .5) end
		V.compactEntered = compact
		V.ApplyCompactLayout()
	end
	if V.open then V.open.Visible = not V.state.booting and not (compact and V.windowRequestedVisible) end
	if not compact then
		V.window.Size = UDim2.fromOffset(V.Layout.windowWidth, V.Layout.windowHeight)
		return false
	end
	-- Stay below Roblox's own top bar (menu and chat buttons), which is taller on phones.
	local ok, inset = pcall(function() return game:GetService("GuiService"):GetGuiInset() end)
	local top = ok and inset and inset.Y or 36
	local usable = viewport.Y - top - 12
	local preferred = COMPACT_SCALE * math.clamp(tonumber(V.uiScale) or 1, .65, 1.15)
	local fit = math.clamp(math.min((viewport.X - 16) / COMPACT_WIDTH, usable / COMPACT_HEIGHT, preferred), .4, 1)
	V.window.Size = UDim2.fromOffset(COMPACT_WIDTH, COMPACT_HEIGHT)
	V.scale.Scale = fit * V.windowZoom.Value
	-- The panel stays where the player dragged it, but always fully on screen and below the top bar.
	if V.compactEntered then
		V.compactEntered = false
		V.window.Position = UDim2.fromOffset(viewport.X / 2, top + (viewport.Y - top) / 2)
	end
	local halfW, halfH = COMPACT_WIDTH * fit / 2, COMPACT_HEIGHT * fit / 2
	local pos = V.window.Position
	local x = pos.X.Scale * viewport.X + pos.X.Offset
	local y = pos.Y.Scale * viewport.Y + pos.Y.Offset
	x = math.clamp(x, 8 + halfW, math.max(8 + halfW, viewport.X - 8 - halfW))
	y = math.clamp(y, top + 4 + halfH, math.max(top + 4 + halfH, viewport.Y - 4 - halfH))
	V.window.Position = UDim2.fromOffset(x, y)
	V.previewPanel.Visible = false
	return true
end

-- Loading screen. The menu stays hidden until the emote and animation catalogs (3 files) and the Vexro Cloud
-- settings are in, so it never opens empty or rebuilds itself in front of the player. A hard timeout opens it anyway.
local LOADING_STEPS = 4          -- three catalog files + Vexro Cloud
local LOADING_TIMEOUT = 25
V.loading = {steps = 0, catalog = false, cloud = false}


function V.ShowLoadingScreen()
	if V.loadingGui then V.loadingGui:Destroy() end
	-- The menu has not been built yet, so V.T (its colours) may not exist: resolve the saved theme here.
	if not V.T then V.T = table.clone(V.Themes[V.ResolveThemeName(V.Settings.theme)] or V.Themes.Dark) end
	local gui = V.Make("ScreenGui", {
		Name = "VexroLoading", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 110,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		}, playerGui)
	V.loadingGui = gui
	local card = V.Make("Frame", {
		Name = "Card", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(320, 196),
		BackgroundColor3 = V.T.bg, BorderSizePixel = 0
		}, gui)
	V.Round(card, 18)
	V.Stroke(card, V.T.modalStroke or V.T.stroke)
	local scale = V.Make("UIScale", {Scale = 1}, card)
	local logo = V.Make("Frame", {
		Name = "Logo", AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 0, 24), Size = UDim2.fromOffset(52, 52),
		BackgroundColor3 = V.T.accent, BorderSizePixel = 0
		}, card)
	V.Round(logo, 14)
	local logoScale = V.Make("UIScale", {Scale = 1}, logo)
	-- A text mark: icons download later and only the menu is refreshed when they arrive, not this screen.
	V.Make("TextLabel", {
		Name = "Mark", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Text = "J",
		Font = Enum.Font.GothamBlack, TextSize = 34, TextColor3 = V.T.onAccent
		}, logo)
	local brand = V.Label(card, "4KT", 20)
	brand.Font = Enum.Font.GothamBold
	brand.TextXAlignment = Enum.TextXAlignment.Center
	brand.Position = UDim2.fromOffset(0, 86)
	brand.Size = UDim2.new(1, 0, 0, 26)
	local version = V.Label(card, "EMOTE PACK", 10, true)
	version.TextXAlignment = Enum.TextXAlignment.Center
	version.Position = UDim2.fromOffset(0, 112)
	version.Size = UDim2.new(1, 0, 0, 16)
	local status = V.Label(card, V.L.loading, 12, true)
	status.Name = "Status"
	status.TextXAlignment = Enum.TextXAlignment.Center
	status.Position = UDim2.fromOffset(20, 140)
	status.Size = UDim2.new(1, -40, 0, 18)
	local rail = V.Make("Frame", {
		Name = "Progress", Position = UDim2.new(0, 40, 0, 168), Size = UDim2.new(1, -80, 0, 4),
		BackgroundColor3 = V.T.progress or V.T.raised, BorderSizePixel = 0, ClipsDescendants = true
		}, card)
	V.Round(rail, 2)
	local fill = V.Make("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = V.T.accent, BorderSizePixel = 0}, rail)
	V.Round(fill, 2)
	local started = os.clock()
	local shown = 0
	V.loadingConn = RunService.Heartbeat:Connect(function(dt)
		if not gui.Parent then return end
		local cam = workspace.CurrentCamera
		if cam then scale.Scale = math.clamp(math.min((cam.ViewportSize.X - 32) / 320, (cam.ViewportSize.Y - 32) / 196, 1), .6, 1) end
		local target = V.loading.steps / LOADING_STEPS
		shown += (target - shown) * math.min(1, dt * 6)
		fill.Size = UDim2.fromScale(math.max(.04, shown), 1)
		local reduced = V.Motion and V.Motion.Reduced()
		logoScale.Scale = reduced and 1 or 1 + .04 * math.sin((os.clock() - started) * 4)
		status.Text = V.loading.catalog and V.CloudText and V.CloudText().checking or V.L.loading
	end)
	track(V.loadingConn)
end

-- Called whenever a loading step finishes; opens the menu (or the first-run language picker) when everything is in.
function V.LoadingStep(kind)
	local l = V.loading
	if kind == "file" then l.steps = math.min(LOADING_STEPS - 1, l.steps + 1) end
	if kind == "catalog" then l.catalog = true end
	if kind == "cloud" and not l.cloud then
		l.cloud = true
		l.steps += 1
	end
	if l.finished then return end
	local ready = l.catalog and (l.cloud or V.state.languageChoosing)
	if ready or kind == "timeout" then V.FinishLoading() end
end

function V.FinishLoading()
	local l = V.loading
	if l.finished or not V.Alive() then return end
	l.finished = true
	l.steps = LOADING_STEPS
	V.state.booting = false
	if V.loadingConn then V.loadingConn:Disconnect() end
	local gui = V.loadingGui
	V.loadingGui = nil
	if gui then
		local card = gui:FindFirstChild("Card")
		if card and V.Motion and not V.Motion.Reduced() then
			V.Motion.To(card.UIScale, {Scale = card.UIScale.Scale * .96}, V.Motion.tokens.exit)
		end
		task.delay(.2, function() gui:Destroy() end)
	end
	if V.open then V.open.Visible = not (V.compact and not V.state.languageChoosing) end
	if V.state.languageChoosing and not l.pickerOpened then
		l.pickerOpened = true
		-- The picker restores this visibility when it closes: the menu opens right after the language is chosen.
		V.windowRequestedVisible = true
		V.OpenLanguagePicker(true)
	elseif not V.state.languageChoosing then
		V.SetWindowVisible(true, true)
	end
end

function V.HideForLoading()
	if V.state.booting and V.window then
		V.windowRequestedVisible = false
		V.window.Visible = false
		if V.open then V.open.Visible = false end
	end
end

task.delay(LOADING_TIMEOUT, function()
	if V.Alive() and not V.loading.finished then V.LoadingStep("timeout") end
end)

-- Right Shift opens the menu. While the menu is open in first person (or with a centre-locked mouse) the cursor
-- is freed, and the game gets its lock back when the menu closes.
do
	local STEP, ACTION = "VexroFreeMouse", "VexroMenuKey"
	local free = {active = false}

	-- Works with Roblox's own camera and with games that drive a custom first person camera.
	function V.IsFirstPerson()
		if player.CameraMode == Enum.CameraMode.LockFirstPerson then return true end
		local camera = workspace.CurrentCamera
		local character = player.Character
		local head = character and character:FindFirstChild("Head")
		if not camera or not head then return false end
		local near = (camera.CFrame.Position - head.Position).Magnitude
		if near <= 1.5 then return true end
		if near > 3 then return false end
		-- The camera sits a little off the head: also require a hidden head or a fully zoomed in camera.
		return (head.LocalTransparencyModifier or 0) >= .9 or (camera.CFrame.Position - camera.Focus.Position).Magnitude <= 1
	end

	-- Right Shift stays with the player when they gave it to an emote or to "cancel emote".
	function V.RightShiftOpensMenu()
		return V.Keybinds.CancelEmote ~= "RightShift" and not (V.KeyToEmote and V.KeyToEmote.RightShift)
	end

	-- Once the player has picked a key, only that key opens the menu. Until then it is L and Right Shift.
	function V.IsMenuKey(key)
		if V.Settings.menuKeyPrompt == "chosen" then return key == (V.Keybinds.OpenMenu or "L") end
		return key == (V.Keybinds.OpenMenu or "L") or (key == "RightShift" and V.RightShiftOpensMenu())
	end

	-- The key the interface tells the player about.
	function V.MenuKeyName()
		local key = V.Keybinds.OpenMenu or "L"
		if V.Settings.menuKeyPrompt == "chosen" or key ~= "L" then return key end
		return V.RightShiftOpensMenu() and "RightShift" or key
	end

	local DIGITS = {Zero = "0", One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9"}
	function V.KeyLabel(name)
		return DIGITS[name] or (tostring(name):gsub("(%l)(%u)", "%1 %2"))
	end

	-- Keys the game or Roblox needs, and keys already used by an emote, cannot open the menu.
	local BLOCKED = {Unknown = true, Escape = true, Slash = true, Space = true, Return = true, Backspace = true}
	function V.MenuKeyProblem(key)
		if BLOCKED[key] or V.IsMovementKey(key) or key == (V.Keybinds.CancelEmote or "X") then return true end
		for _, bind in pairs(V.Keybinds) do
			if type(bind) == "table" and bind.key == key then return true end
		end
		return false
	end

	function V.ChooseMenuKey(firstTime)
		local selected = V.MenuKeyName()
		local preview, status
		local function handle(key)
			if key == "Unknown" or not preview then return end
			if V.MenuKeyProblem(key) then
				status.Text = V.Txt("That key cannot be used. Choose another one.")
				return
			end
			selected = key
			preview.Text = V.KeyLabel(key)
			status.Text = V.Txt("Press a key to select it.")
		end
		V.Modal(V.Txt("Menu key"), function(panel, close)
			local body = V.Label(panel, V.Txt("Choose the key that opens the menu. You can change it later in Settings."), 13, true)
			body.Size = UDim2.new(1, 0, 0, 38)
			body.TextWrapped = true
			body.TextTruncate = Enum.TextTruncate.None
			preview = V.Button(panel, V.KeyLabel(selected), function() end, 354)
			preview.Name = "MenuKeyPreview"
			preview.Size = UDim2.fromOffset(354, 52)
			preview.TextSize = 20
			status = V.Label(panel, V.Txt("Press a key to select it."), 12, true)
			status.Name = "MenuKeyStatus"
			status.Size = UDim2.new(1, 0, 0, 32)
			status.TextWrapped = true
			status.TextTruncate = Enum.TextTruncate.None
			status.TextXAlignment = Enum.TextXAlignment.Center
			local save = V.Button(panel, V.Txt("Save"), function()
				V.Keybinds.OpenMenu = selected
				V.Settings.menuKeyPrompt = "chosen"
				V.SaveData()
				close()
				if V.state.tab == "settings" then V.RenderSettings() end
			end, 354)
			save.Name = "SaveMenuKey"
			save.BackgroundColor3 = V.T.accent
			save.TextColor3 = V.T.onAccent
		end, {height = 310, onClose = function() if V.menuKeyPicker == handle then V.menuKeyPicker = nil end end})
		V.menuKeyPicker = handle
		local cancel = V.modal and V.modal:FindFirstChild("ModalCancel", true)
		if firstTime and cancel then
			cancel.Text = V.Txt("Skip")
			cancel.Activated:Connect(function()
				if V.Settings.menuKeyPrompt == nil then
					V.Settings.menuKeyPrompt = "skipped"
					V.SaveData()
				end
			end)
		end
	end

	-- Asked once per account, only with a keyboard. Returns when the dialog is gone.
	function V.AskMenuKeyOnStart()
		while V.Alive() and (V.state.booting or V.state.languageChoosing) do task.wait(.2) end
		if not V.Alive() or not UserInputService.KeyboardEnabled then return end
		if V.Settings.menuKeyPrompt ~= nil or (V.Keybinds.OpenMenu or "L") ~= "L" then return end
		V.ChooseMenuKey(true)
		local dialog = V.modal
		while V.Alive() and dialog and dialog.Parent do task.wait(.2) end
	end

	-- A hint above the users card. Only where it is true: a keyboard, the desktop layout and a free Right Shift.
	function V.RefreshMenuHint()
		local sidebar = V.window and V.window.Parent and V.window:FindFirstChild("Sidebar")
		if not sidebar then return end
		local hint = sidebar:FindFirstChild("MenuHint")
		if not hint then
			hint = V.Make("Frame", {
				Name = "MenuHint", BackgroundTransparency = 1, Position = UDim2.new(0, 16, 1, -232), Size = UDim2.fromOffset(152, 22)
				}, sidebar)
			local keycap = V.Make("TextLabel", {
				Name = "Key", Text = "", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = V.T.text,
				BackgroundColor3 = V.T.raised, BorderSizePixel = 0, Size = UDim2.fromOffset(70, 22), TextScaled = true
				}, hint)
			V.Make("UITextSizeConstraint", {MaxTextSize = 10, MinTextSize = 7}, keycap)
			V.Round(keycap, 6)
			V.Stroke(keycap)
			local action = V.Label(hint, "", 11, true)
			action.Name = "Action"
			action.Position = UDim2.fromOffset(76, 0)
			action.Size = UDim2.new(1, -76, 1, 0)
			-- long translations shrink instead of being cut off
			action.TextScaled = true
			V.Make("UITextSizeConstraint", {MaxTextSize = 11, MinTextSize = 7}, action)
		end
		hint.Visible = not V.compact and UserInputService.KeyboardEnabled == true
		hint.Key.Text = V.KeyLabel(V.MenuKeyName())
		hint.Action.Text = V.Txt("Open menu")
	end

	local function menuOpen()
		if V.cleaned or not V.state or V.state.booting then return false end
		return V.windowRequestedVisible == true or V.state.languageChoosing == true
	end

	-- A visible "Modal" button makes the engine stop the camera from using the mouse, even if a game re-locks it.
	local function modalButton()
		local button = free.button
		if not (button and button.Parent == V.gui) then
			if button then button:Destroy() end
			button = V.Make("TextButton", {
				Name = "MouseRelease", Modal = true, Visible = false, Size = UDim2.fromOffset(0, 0),
				BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false
				}, V.gui)
			free.button = button
		end
		return button
	end

	function V.RestoreMouse()
		if free.button then free.button.Visible = false end
		if not free.active then return end
		free.active = false
		UserInputService.MouseIconEnabled = free.icon
		-- Roblox's camera and most games lock again by themselves. Only a lock that was set once is put back,
		-- and only if the player is still in the same view as when it was taken.
		if free.lock and not free.reasserted and V.IsFirstPerson() == free.lockFirst then
			UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
		end
	end

	-- Runs after the camera (render step) and again on Heartbeat, after scripts that lock on RenderStepped.
	local function apply(rendering)
		if not (UserInputService.MouseEnabled and V.gui and menuOpen()) then
			V.RestoreMouse()
			return
		end
		local locked = UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter
		local first = V.IsFirstPerson()
		if locked or first then
			if not free.active then
				free.active, free.icon = true, UserInputService.MouseIconEnabled
				free.lock, free.reasserted = false, false
			end
			if locked then
				if free.lock then free.reasserted = true else free.lock, free.lockFirst = true, first end
			end
			free.needed = true
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			UserInputService.MouseIconEnabled = true
		end
		if rendering then
			modalButton().Visible = free.needed == true
			free.needed = false
		end
	end

	pcall(function() RunService:UnbindFromRenderStep(STEP) end)
	pcall(function()
		RunService:BindToRenderStep(STEP, Enum.RenderPriority.Last.Value + 10, function() apply(true) end)
	end)
	track(RunService.Heartbeat:Connect(function()
		apply(false)
		if not V.cleaned then V.RefreshMenuHint() end
	end))

	-- Right Shift is also a Roblox shift lock key and the menu key of many hubs. It is kept away from them only
	-- when the player picked it as their own menu key.
	pcall(function()
		game:GetService("ContextActionService"):BindActionAtPriority(ACTION, function()
			local mine = V.Settings.menuKeyPrompt == "chosen" and V.Keybinds.OpenMenu == "RightShift"
			return mine and Enum.ContextActionResult.Sink or Enum.ContextActionResult.Pass
		end, false, 3000, Enum.KeyCode.RightShift)
	end)

	function V.CleanupMouse()
		pcall(function() RunService:UnbindFromRenderStep(STEP) end)
		pcall(function() game:GetService("ContextActionService"):UnbindAction(ACTION) end)
		V.RestoreMouse()
	end
end

function V.Cleanup(restarting)
	if V.cleaned then return end
	V.cleaned = true
	V.CleanupGlass()
	V.CleanupMouse()
	V.StopPlaylist()
	V.anim.playRequest = (V.anim.playRequest or 0) + 1
	V.CleanupPreview()
	if V.anim.track then
		pcall(function()
			V.anim.track:Stop(0.1)
			V.anim.track:Destroy()
		end)
	end
	V.DisableCopy()
	for _, conn in ipairs(V.conns) do conn:Disconnect() end
	if V.dragMove then V.dragMove:Disconnect() end
	if V.dragEnd then V.dragEnd:Disconnect() end
	if V.openDragMove then V.openDragMove:Disconnect() end
	if V.openDragEnd then V.openDragEnd:Disconnect() end
	if V.orbitMove then V.orbitMove:Disconnect() end
	if V.orbitEnd then V.orbitEnd:Disconnect() end
	if V.gui then V.gui:Destroy() end
	if V.loadingGui then V.loadingGui:Destroy() end
	if V.loadingConn then V.loadingConn:Disconnect() end
	for _, animation in pairs(V.anim.cache) do pcall(function() animation:Destroy() end) end
	-- Wake startup threads that wait on these, so they see the script is gone and end.
	if V.languageGate then V.languageGate.Open() end
	if V.catalogGate then V.catalogGate.Open() end
	if _genv().VexroSessionToken == mySessionToken then _genv().VexroSessionToken = nil end
	if not restarting then task.spawn(function() V.Call("POST", "/session/disconnect", {}) end) end
end
_genv().VexroEmotesCleanup = V.Cleanup

V.LoadLocal()
V.LoadMobileQuick()
V.LoadQuickRailSpot()
local needsLanguageChoice = not V.IsLanguage(V.Settings.language)
V.SetLanguage(V.Settings.language or ((player.LocaleId or ""):sub(1, 2) == "tr" and "TR" or "EN"))
if not V.Alive() then return end
V.RebuildFavSet()
V.RebuildKeyMap()
V.state.booting = true
V.ShowLoadingScreen()
V.BuildUI()
V.HideForLoading()
-- First run: the language picker opens once loading has finished (V.FinishLoading).
if needsLanguageChoice then V.state.languageChoosing = true end
-- Opens when the first-run language choice is done (right away when no choice is needed).
V.languageGate = V.Gate()
if not needsLanguageChoice then V.languageGate.Open() end
-- Opens when the catalogs are in (or their download gave up).
V.catalogGate = V.Gate()

track(UserInputService.InputBegan:Connect(function(input, processed)
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
	if UserInputService:GetFocusedTextBox() then return end
	if V.menuKeyPicker then
		V.menuKeyPicker(input.KeyCode.Name)
		return
	end
	if V.state.languageChoosing then return end
	local key = input.KeyCode.Name
	if V.captureKey then
		V.HandleCapturedKey(key)
		return
	end
	local menuKey = V.IsMenuKey(key)
	-- Right Shift is taken by shift lock (and by our own sink), so it arrives as "processed".
	if processed and not (menuKey and key == "RightShift") then return end
	if menuKey then
		V.SetWindowVisible(not V.windowRequestedVisible, true)
	elseif key == (V.Keybinds.CancelEmote or "X") then
		V.StopEmote(false)
	elseif V.KeyToEmote[key] then V.TogglePlay(V.KeyToEmote[key]) end
end))
track(player.CharacterAdded:Connect(function()
	V.StopEmote(true)
	if V.Settings.animationPackId then
		task.delay(1, function()
			if not V.Alive() then return end
			for _, pack in ipairs(V.AnimationPacks) do
				if pack.id == V.Settings.animationPackId then
					V.EquipPack(pack, V.Settings.animationPackSlot or "all")
					break
				end
			end
		end)
	end
end))
track(RunService.Heartbeat:Connect(function()
	V.UpdateScale()
end))

V.state.loadingCatalog = true
task.spawn(function()
	V.Try("catalog.load", V.LoadCatalog)
	V.state.loadingCatalog = false
	V.catalogGate.Open()
	if V.Alive() then
		V.RefreshCards()
		V.LoadingStep("catalog")
	end
end)
task.spawn(function()
	V.languageGate.Wait()
	if not V.Alive() then return end
	local startupLanguage = V.state.startupLanguage
	local registered = V.Register()
	if not V.Alive() then return end
	V.SetLanguage(startupLanguage or V.Settings.language or "EN")
	V.RebuildFavSet()
	V.RebuildKeyMap()
	V.ApplyCopySetting()
	V.BuildUI()
	if not V.Alive() then return end
	V.HideForLoading()
	V.RefreshCards()
	V.LoadingStep("cloud")
	if registered then
		V.ApplyFriendSyncSetting(V.Settings.syncEmote ~= false)
		V.StartLoops()
	else V.Notify(V.Txt("Offline mode"), V.L.netFail) end
	if startupLanguage then
		V.SaveData()
		V.state.startupLanguage = nil
	end
	-- Cloud can answer before the catalogs: the counts and the saved animation pack only exist once they are in.
	task.spawn(function()
		V.catalogGate.Wait()
		if not V.Alive() then return end
		if registered then
			V.Notify("4kt", "4kt emote pack loaded")
		end
		if V.Settings.animationPackId then
			for _, pack in ipairs(V.AnimationPacks) do
				if pack.id == V.Settings.animationPackId then
					V.EquipPack(pack, V.Settings.animationPackSlot or "all")
					break
				end
			end
		end
	end)
	-- After the language is chosen and the cloud settings are in: restart into a newer version, or show the update notes once.
	-- The menu key question comes first; the update dialog never opens on top of it.
	task.spawn(function()
		V.Try("startup.menuKey", V.AskMenuKeyOnStart)
		if V.Alive() then V.Try("startup.updates", V.CheckForUpdates) end
	end)
end)



-- end of recovered source
-- Script Recovered by Leviyanho as of 12/5/2026 Time: 5 in the evening.