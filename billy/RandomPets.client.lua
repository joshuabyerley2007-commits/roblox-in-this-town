-- StarterPlayerScripts / LocalScript. Run in a blank Studio place.
local run = game:GetService("RunService")
if not run:IsStudio() then return end
local cam = workspace.CurrentCamera
local oldType, oldFrame, oldFov = cam.CameraType, cam.CFrame, cam.FieldOfView
local V, C, rgb = Vector3.new, CFrame.new, Color3.fromRGB
local root = Instance.new("Folder",workspace)
root.Name = "BillyPreview"
local function box(parent,size,pos,color)
    local part = Instance.new("Part")
    part.Anchored, part.CanCollide, part.CanQuery = true,false,false
    part.Size, part.CFrame, part.Color = size,C(pos),color
    part.Parent = parent
    return part
end
local function actor(name)
    local m = Instance.new("Model",root)
    m.Name = name
    m.WorldPivot = C()
    return m
end
local dark, gold, white = rgb(32,25,46),rgb(255,179,44),rgb(255,250,234)
local function kid(name,shirt)
    local m = actor(name)
    box(m,V(2,2,1),V(0,2.5,0),shirt)
    box(m,V(2,1.8,1.6),V(0,4.4,0),gold)
    box(m,V(2.2,.45,1.8),V(0,5.2,0),dark)
    for _,i in ipairs({-1,1}) do
        box(m,V(.94,1.5,1),V(.5*i,.75,0),dark)
        box(m,V(.85,2,1),V(1.44*i,2.5,0),shirt)
        box(m,V(.18,.35,.1),V(.43*i,4.48,.81),dark)
    end
    box(m,V(.48,.14,.1),V(0,4,.81),dark)
    return m
end
local billy = kid("Billy",rgb(238,62,50))
local jake = kid("Jake",rgb(50,145,247))
local dragon, bird = actor("Dragon"),actor("Chicken")
local violet = rgb(112,67,201)
box(dragon,V(5,4,4),V(0,2,0),violet)
box(dragon,V(3,1.4,2),V(0,1.6,2.4),violet)
box(bird,V(1.4,1.5,1.4),V(0,.75,0),white)
box(bird,V(.48,.32,.45),V(0,.72,.84),gold)
box(bird,V(.35,.45,.65),V(0,1.7,0),rgb(226,45,45))
for _,i in ipairs({-1,1}) do
    box(dragon,V(.8,1,.15),V(i*1.45,2.9,2),gold)
    box(dragon,V(.7,2,.7),V(i*1.8,4.6,0),white)
    box(dragon,V(3,.8,2),V(i*3.6,2.5,-1),violet)
    box(bird,V(.16,.24,.1),V(.38*i,1,.7),dark)
end
box(root,V(120,1,120),V(0,99.5,0),rgb(98,194,121))
local gui = Instance.new("ScreenGui",game.Players.LocalPlayer:WaitForChild("PlayerGui"))
local label = Instance.new("TextLabel",gui)
label.Size, label.Position = UDim2.fromScale(.88,.09),UDim2.fromScale(.06,.73)
label.BackgroundTransparency, label.TextScaled = 1,true
label.Font, label.TextColor3, label.TextStrokeTransparency = Enum.Font.GothamBlack,white,0
local cues = {{0,"In this world,"},{1,"everyone gets a random pet."},{3,"Jake rolled a dragon."},{5,"Billy got..."},{6,"a chicken."},{7.5,"The dragon took one look..."},{10,"FINAL BOSS  •  LV 999,999"},{12,"and ran."}}
local function frame(t)
    local function rise(start,duration)
        return math.clamp((t-start)/duration,0,1)
    end
    local flee = rise(12,1.3)
    local shake = t>7.5 and t<12 and .15*math.sin(t*52) or 0
    billy:PivotTo(C(-2,100,0)*CFrame.Angles(0,.28*rise(5,1),0))
    jake:PivotTo(C(2,100,0))
    dragon:PivotTo(C(1+shake+22*flee,100+15*(1-rise(2,1)^2),-4)*CFrame.Angles(0,1.5*flee,0))
    bird:PivotTo(C(-1,97+3*rise(5.6,.4)+.45*math.abs(math.sin(t*5)),2))
    local x = -2+3*rise(1,2)-2*rise(4,2)
    local zoom = rise(5,1)-rise(7,1)+rise(9,1)-rise(11,1)
    cam.CFrame = CFrame.lookAt(V(x,105-3*zoom,16-10*zoom),V(x,103-2*zoom,1))
    for _,cue in ipairs(cues) do
        if t>=cue[1] then label.Text=cue[2] end
    end
end
cam.CameraType, cam.FieldOfView = Enum.CameraType.Scriptable,70
local started = os.clock()
local ok, err = pcall(function()
    repeat
        frame(os.clock()-started)
        run.RenderStepped:Wait()
    until os.clock()-started>=14
end)
cam.CameraType, cam.CFrame, cam.FieldOfView = oldType,oldFrame,oldFov
gui:Destroy()
root:Destroy()
if not ok then warn(err) end
