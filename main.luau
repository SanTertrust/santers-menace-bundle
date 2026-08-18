local a={cache={}}do do local function __modImpl()local b={}local c function b.
hold(d)if c then error(
"Tried to hold Local Player but it's already being holded",2)end c=d end
function b.get()return c end return b end function a.a()local b=a.cache.a if not
b then b={c=__modImpl()}a.cache.a=b end return b.c end end do local function
__modImpl()local b=game:GetService'Players'local c=game:GetService'BadgeService'
local d=game:GetService'ReplicatedStorage'local e=game:GetService'RunService'
local f=a.a().get()local g=(f:FindFirstChild'PlayerGui')local h=(g:
FindFirstChild'AwesomeGUI')local i=(workspace:FindFirstChild'Characters')local j
=(i:FindFirstChild'Trader')local k=(d:FindFirstChild'AccessoryHandle')local l=(d
:FindFirstChild'TeleportRemote')local m=(d:FindFirstChild'UseCode')local n=(((j:
FindFirstChild'Head')):FindFirstChild'RemoteEvent')local o=(h.Trade_Frame.
Trinket2.AccessName)local p=(h.TeleportFrame.Mod_Choose.ArrayM)local q=(
workspace:FindFirstChild'Map3')local r=(q:FindFirstChild'Lockpick')local s=
'1.18.2'local t=CFrame.new(297.053253,0.499999881,-335.234741,0.999997377,-
1.9224634299999999E-8,-2.30112369E-3,1.91470146e-8,1,-3.37535155E-8,
0.00230112369,3.3709366e-8,0.999997377)local u=CFrame.new(266.589569,0.49999994,
-341.50174,0.66399318,3.8047499399999998e-8,-0.747738659,-6.74071288E-8,1,-
8.97422314E-9,0.747738659,5.63617384e-8,0.66399318)local v={'CARDS',
'arduous_update','new code'}local w={}local x=false function w.init()end
function w.isSubwayBadgeOwned()return h.Shop.Badges.Array:WaitForChild
'3997104159229662':GetAttribute'Badge_Not_Owned'~=true end function w.
isTrainFriendsBadgeOwned()return h.Shop.Badges.Array:WaitForChild
'890409060943147':GetAttribute'Badge_Not_Owned'~=true end function w.
getLongWayHomeBadge()k:FireServer'Train'end function w.getEveryoneIsHereBadge()k
:FireServer'Train 2'end function w.getTicketDialogue()workspace.Characters.
Advice.RemoteEvent:FireServer'Object'end function w.getFakeTicket()f:
SetAttribute('Trinket3','Ticket')end function w.getPowerGems()k:FireServer
'Trinket_Gems'end function w.activateLockpick()if r then local y=(r.prompt)y.
HoldDuration=0 local z=f.Character.HumanoidRootPart.CFrame f.Character.
HumanoidRootPart.CFrame=y.Parent.CFrame task.wait(0.3)fireproximityprompt(y)task
.wait(0.3)f.Character.HumanoidRootPart.CFrame=z end end function w.
toggleNoRewards()l:FireServer('SetModifier',{'Rewards Disabled'})end
local function isRodActive(y)return y.Handle.Main.RopeConstraint.Length>=3 end
local y local z=false local A local B=false function w.toggleAutofishing()if B
then return end B=true if not z then y:SetValue(false)local C=f.Character if C
then local D=(C:FindFirstChild'Fishing Rod')if D then C.HumanoidRootPart.CFrame=
t z=true y:SetValue(true)A=task.defer(function()task.wait(1)D.Script.Enabled=
false while task.wait()do C.HumanoidRootPart.CFrame=t task.wait(0.5)if not
isRodActive(D)then D:Activate()end D.RemoteEvent:FireServer(true)task.wait(2)end
end)end end else z=false if A then task.cancel(A)end end B=false end function w.
setAutofishingToggler(C)y=C end function w.teleportToFishingRod()f.Character.
HumanoidRootPart.CFrame=CFrame.new(266.589569,0.49999994,-341.50174,0.66399318,
3.8047499399999998e-8,-0.747738659,-6.74071288E-8,1,-8.97422314E-9,0.747738659,
5.63617384e-8,0.66399318)end function w.activateEveryCode()for C,D in v do m:
FireServer(D)task.wait(1)end end local C function w.rerollTrinket(D,E,F,G)if not
C then C=task.spawn(function()for H=1,500 do if o.Text==D then G.value=false F:
SetText'Loop reroll'task.cancel(C)return end n:FireServer'reroll'o.Changed:Wait(
)task.wait(E)end end)else warn
'Called Lobby.rerollTrinket when already rerolling!'end end function w.
unRollTrinket()if C then task.cancel(C)C=nil else warn
'Called Lobby.rerollTrinket when not rerolling!'end end function w.
toggleMultipleModifiers()if not x then x=true for D,E in p:GetChildren()do if E.
Name=='Multiple'then E.Name='ClearlyNotMultiple'end end else x=false for D,E in
p:GetChildren()do if E.Name=='ClearlyNotMultiple'then E.Name='Multiple'end end
end end local D=false d.Folder.FX.OnClientEvent:Connect(function(E,F)if E==
'Fish_Data'and D then local G={}for H,I in F do table.insert(G,H)end k:
FireServer('Sell Fish',G[math.random(1,#G)])end end)function w.toggleAutosell()D
=not D end local function isAltTabOpened()return((h.Shop.TowerArray.Frame.
Alternate)).Visible end function w.switchAltVisible()((h.Shop.TowerArray.SWITCH)
).Visible=true end function w.toggleAltUnits()if not isAltTabOpened()then return
end for E,F in((h.Shop.TowerArray.Array)):GetChildren()do if F:GetAttribute'ID'
then F:SetAttribute('Status',5)F:SetAttribute('Visible',true);((F:FindFirstChild
'Locked')).Visible=false end end end return w end function a.b()local b=a.cache.
b if not b then b={c=__modImpl()}a.cache.b=b end return b.c end end do
local function __modImpl()local b={}function b.cleanText(c)local d=string.gsub(c
,'\u{d7}','*')d=string.gsub(d,'\u{f7}','/')d=string.gsub(d,'\u{221a}(%d+)',
'math.sqrt(%1)')d=string.gsub(d,'\u{221a}%(','math.sqrt(')d=string.gsub(d,
'\u{2179}','x')d=string.gsub(d,'[^%w()%+*%-/%.%^=]','')d=string.gsub(d,'(%d)x',
'%1*x')d=string.gsub(d,'x(%d)','x*%1')d=string.gsub(d,'(%d)%(','%1*(')d=string.
gsub(d,'x%(','x*(')d=string.gsub(d,'%)(%d)',')*%1')d=string.gsub(d,'%)x',')*x')d
=string.gsub(d,'%)%(',')*(')return d end function b.solveLinearEquation(c)local
d,e=string.match(c,'(.+)=(.+)')if not d or not e then return nil,
'thats not an equation'end local function evaluateWithX(f,g)local h=`local x = {
g}; return {f}`local i,j=loadstring(h)if not i then return nil,j end local k,l=
pcall(i)if not k then return nil,l end return l end local f,g=evaluateWithX(d,0)
if not f then return nil,`left part error with x=0: {g}`end local h,i=
evaluateWithX(d,1)if not h then return nil,`left part error with x=1: {i}`end
local j,k=evaluateWithX(e,0)if not j then return nil,`right part error with x=0: {
k}`end local l,m=evaluateWithX(e,1)if not l then return nil,`right part error with x=1: {
m}`end local n=f local o=h-f local p=j local q=l-j local r=o-q local s=p-n if
math.abs(r)<1e-10 then if math.abs(s)<1e-10 then return nil,'too much solutions'
else return nil,'no solution'end end local t=s/r if math.abs(t-math.floor(t+0.5)
)<1e-9 then t=math.floor(t+0.5)end return t,nil end return b end function a.c()
local b=a.cache.c if not b then b={c=__modImpl()}a.cache.c=b end return b.c end
end do local function __modImpl()local b=(_G.wtd or{})return{macro_filename=b.
macro_filename,autoplay=b.autoplay==true,autovote=b.autovote,autorestart=b.
autorestart==true,ignore_checks=b.ignore_checks==true,use_preloaded_obsidian=b.
use_preloaded_obsidian==true}end function a.d()local b=a.cache.d if not b then b
={c=__modImpl()}a.cache.d=b end return b.c end end do local function __modImpl()
local b={}local c function b.UI_setThrowNotify(d)c=d end local d=a.c()local e=a.
d()local f=game:GetService'ReplicatedStorage'local g=game:GetService'Lighting'
local h=game:GetService'Players'local i='Cannot_See'local j='Cannot_Inspect'
local k='No_Info'local l=a.a().get()local m=(l:FindFirstChild'PlayerGui')local n
=(workspace:FindFirstChild'BluTeamZombies')local o=(workspace:FindFirstChild
'BluTeamUnits')local p=(g:WaitForChild('GameStuff',5))local q=(p:WaitForChild
'GameState')local r=(f:FindFirstChild'Died')local s=(f:FindFirstChild
'AccessoryHandle')local t=(f:FindFirstChild'ChangeUnitTargetting')local u=(f:
FindFirstChild'VoteMap')local v=(f:FindFirstChild'END_LOSE')local w=(f:
FindFirstChild'END_WIN')local x=(r:FindFirstChild'RestartGame')local y=t~=nil
local z=false local A=(m:FindFirstChild'AwesomeGUI')local B=(A:FindFirstChild
'UnitGUI')local C if B then C=(B:FindFirstChild'Object')else if y then z=true
end end local D=false local function bypassInspect_impl(E,F)E:SetAttribute(F,nil
)E:GetAttributeChangedSignal(F):Once(function()E:SetAttribute(F,nil)end)end
local E={k=1000,m=1000000,b=1000000000,t=1000000000000}local function
parseNumber(F)F=F:gsub(',','')local G,H=F:match'^([%d%.]+)(%a)$'if G then local
I=tonumber(G)if not I then return-1 end local J=E[string.lower(H)]if not J then
return-1 end return math.floor(I*J+0.5)end local I=tonumber(F)if not I then
return-1 end return math.floor(I+0.5)end local function parseStored(F)local G,H=
string.match(F,'Stored:%s*%$([%d%.]+%a?)/%$([%d%.]+%a?)')if not G or not H then
return nil end return{stored=parseNumber(G),max=parseNumber(H)}end function b.
toggleBypassInspect()if not D then D=true for F,G in o:GetChildren()do G:
SetAttribute(k,nil)G:SetAttribute(i,nil)G:SetAttribute(j,nil)end else D=false
end end function b.getGameState()return q end function b.fullbright()g.
OutdoorAmbient=Color3.fromRGB(255,255,255)g.Brightness=2 g.Ambient=Color3.
fromRGB(255,255,255)end function b.solveMath()local F='Answer: ???'local G=(A:
FindFirstChild'Mathematician')if not G then return'no mathematician frame'end
local H=(G:FindFirstChild'Frame')if not H then return'no frame'end local I=(H:
FindFirstChild'Question')if not I then return'no question'end local J=d.
cleanText(I.Text)local K=loadstring(`return {J}`)if K then local L=K()F=`Answer: {
L}`s:FireServer('Math',tostring(L))else return`couldn't compile 'return {J}' to Luau!!`
end return F end function b.getSelectedUnitObject()return C end local F={}
function b.onSelectionChanged(G)table.insert(F,G)end function b.init()if not f:
FindFirstChild'admin'then error
[[Couldn't find admin remote. Are you sure you're in survival place]]end o.
ChildAdded:Connect(function(G)if D then bypassInspect_impl(G,k)
bypassInspect_impl(G,i)bypassInspect_impl(G,j)end end)if C then local G=C G.
Changed:Connect(function()local H=(G.Value)for I,J in F do J(H)end end)end end
function b.isArchive()return z end local G=false function b.loadConfig()if not G
then G=true local function closure()task.wait(0.5)x:FireServer()end local H=e.
autovote if H then u:FireServer(H)task.wait(0.5)u:FireServer'StartNow'end if e.
autorestart then v.OnClientEvent:Connect(closure)w.OnClientEvent:Connect(closure
)end else warn'Double called Survival.loadConfig??? how???'warn(debug.traceback(
))end end return b end function a.e()local b=a.cache.e if not b then b={c=
__modImpl()}a.cache.e=b end return b.c end end do local function __modImpl()
local b={}local c=false local d={'bridge_interfaceLogsPrint',
'bridge_interfaceLogsError','bridge_interfaceLogsWarn',
'bridge_interfaceLogsTrash','bridge_interfaceLogsSuccess'}local function
defaultStub(e)return function(f)warn(`Interface didn't bridge '{e}'! Check StatesBridge.isInterfaceLoaded() before calling.`
)end end for e,f in d do b[f]=defaultStub(f)end function b.isInterfaceLoaded()
return c end function b.enableInterface()c=true end return b end function a.f()
local b=a.cache.f if not b then b={c=__modImpl()}a.cache.f=b end return b.c end
end do local function __modImpl()local b=a.f()local c={}local d={}local e={}
local f={}local function dispatch(g,h,i)if b.isInterfaceLoaded()then h(g)else
table.insert(i,'[PRE-UI] '..g)end end local function flushBuffer(g)for h,i in
ipairs(g)do c.print(i)end end function c.print(g)dispatch(g,b.
bridge_interfaceLogsPrint,d)end function c.warn(g)dispatch(g,b.
bridge_interfaceLogsWarn,e)end function c.error(g)dispatch(g,b.
bridge_interfaceLogsError,f)end function c.flushStock()if b.isInterfaceLoaded()
then flushBuffer(d)flushBuffer(e)flushBuffer(f)d={}e={}f={}else warn
'Interface is not loaded, unable to flush stock.'end end return c end function a
.g()local b=a.cache.g if not b then b={c=__modImpl()}a.cache.g=b end return b.c
end end do local function __modImpl()local b={}function b.attach(c,d)local e e=
hookfunction(c,(function(...)local f={...}if d.onEnter then d.onEnter(f)end
local g={(e)(table.unpack(f))}if d.onLeave then d.onLeave(g)end return table.
unpack(g)end))return c end function b.detach(c)restorefunction(c)end return b
end function a.h()local b=a.cache.h if not b then b={c=__modImpl()}a.cache.h=b
end return b.c end end do local function __modImpl()local b='TESTING_WTD'local c
=game:GetService'ReplicatedStorage'local d=game:GetService'RunService'local e=a.
h()local f=a.g()local g={}g.hookfunction={}g.hookmetamethod={}g.
identityManipulation={}g.filesystem={}local h=(getgenv())local i=hookfunction~=
nil local j=hookmetamethod~=nil local k=getthreadidentity~=nil and
setthreadidentity~=nil local function assert(l,m)if not l then error(m)end end
local function assert_silent(l,m)if not l then f.print(m)end end function g.
ableToRecord()return(i or j)and k end function g.getEnv()return h end function g
.isCoresploit()if not getthreadidentity then return false end if
getthreadidentity()==3 then return true end local l=pcall(require,c:
FindFirstChild'GUI_Module')return l end local l='very cool dummy return value'
local m='very UNCOOL dummy return value'local function DUMMY(n)return l,n.
iamacoolkey end function g.hookfunction.isAvailable()return i end function g.
hookfunction.test()if not i then return end if h.skip_advanced_tests then warn
'env.skip_advanced_tests is true. Skipped hooking tests.'return end e.attach(
DUMMY,{onEnter=function(n)n.iamacoolkey='im uncol'end,onLeave=function(n)n[1]=m
n[2]='im uncol'end})local n,o=DUMMY{iamacoolkey='im col'}if n~=m or o~=
'im uncol'then f.print(`Some script's functions may be unavailable. This executor fakes hookfunction? [1]: {
n} (expected {m}). [2]: {o} (expected "im uncol").`)i=false end end function g.
filesystem.test()assert(isfile and isfolder,'isfile/isfolder is nil.')assert(
makefolder,'makefolder is nil.')assert(writefile,'writefile is nil.')assert(
delfolder,'delfolder is nil.')assert(readfile,'readfile is nil.')assert(delfile,
'delfile is nil')writefile(b,'real test')assert(readfile(b)=='real test',
[[This executor fakes either writefile or readfile. In both cases it's terrible.]]
)assert(isfile(b),`{b} is clearly a file.`)delfile(b)assert(not isfile(b),
'This executor fakes delfile??')end function g.identityManipulation.isAvailable(
)return k end function g.identityManipulation.test()if k then k=false if h.
skip_advanced_tests then warn
'env.skip_advanced_tests is true. Skipped identity tests.'return end local n,o=
pcall(function()local n=getthreadidentity()assert(n~=1,
'Why current thread identity is 1?????')setthreadidentity(1)assert(
getthreadidentity()~=n,`I've changed thread identity to 1, but it's still {n}. Such a trash.`
)setthreadidentity(8)task.spawn(function()setthreadidentity(1)end)assert(
getthreadidentity()==8,
[[I've changed identity in other thread. It's changed in current thread. Bad.]])
return nil end)k=n if not n then f.error(`Identity test failed. {o}`)end end end
function g.hookmetamethod.isAvailable()return j end function g.hookmetamethod.
test()if not j then return end if h.skip_advanced_tests then warn
[[env.skip_advanced_tests is true. Skipped meta methods tests.]]end local n=
false local o o=hookmetamethod(game,'__namecall',function(...)if
getnamecallmethod()=='Shutdown'then n=true return...else if o then return o(...)
end end end)game:Shutdown()hookmetamethod(game,'__namecall',o)j=n end return g
end function a.i()local b=a.cache.i if not b then b={c=__modImpl()}a.cache.i=b
end return b.c end end do local function __modImpl()local b=8192 local function
_ensure(c,d)if c._offset+d>c._size then local e=c._size*2 while c._offset+d>e do
e*=2 end local f=buffer.create(e)buffer.copy(f,0,c._buf,0,c._offset)c._buf=f c.
_size=e end end local c={}function c.reset(d)d._offset=0 buffer.fill(d._buf,0,0,
d._size)end function c.seek(d,e)d._offset=e end function c.getOffset(d)return d.
_offset end function c.writeU8(d,e)_ensure(d,1)buffer.writeu8(d._buf,d._offset,e
)d._offset+=1 end function c.writeBool(d,e)_ensure(d,1)buffer.writeu8(d._buf,d.
_offset,e and 1 or 0)d._offset+=1 end function c.writeU16(d,e)_ensure(d,2)buffer
.writeu16(d._buf,d._offset,e)d._offset+=2 end function c.writeU32(d,e)_ensure(d,
4)buffer.writeu32(d._buf,d._offset,e)d._offset+=4 end function c.writeF32(d,e)
_ensure(d,4)buffer.writef32(d._buf,d._offset,e)d._offset+=4 end function c.
writeShortString(d,e)local f=string.len(e)if f>0 then _ensure(d,2+f)buffer.
writeu16(d._buf,d._offset,f)d._offset+=2 buffer.writestring(d._buf,d._offset,e)d
._offset+=f else _ensure(d,2)buffer.writeu16(d._buf,d._offset,0)d._offset+=2 end
end function c.writeVector3(d,e)_ensure(d,12)buffer.writef32(d._buf,d._offset,e.
X)buffer.writef32(d._buf,d._offset+4,e.Y)buffer.writef32(d._buf,d._offset+8,e.Z)
d._offset+=12 end function c.toBuffer(d)local e=buffer.create(d._offset)buffer.
copy(e,0,d._buf,0,d._offset)return e end function c.toString(d)return buffer.
tostring(c.toBuffer(d))end local d={}function d.new(e)local f=e or b return{_buf
=buffer.create(f),_offset=0,_size=f,reset=c.reset,seek=c.seek,getOffset=c.
getOffset,writeU8=c.writeU8,writeBool=c.writeBool,writeU16=c.writeU16,writeU32=c
.writeU32,writeF32=c.writeF32,writeShortString=c.writeShortString,writeVector3=c
.writeVector3,toBuffer=c.toBuffer,toString=c.toString}end return d end function
a.j()local b=a.cache.j if not b then b={c=__modImpl()}a.cache.j=b end return b.c
end end do local function __modImpl()local function _ensure(b,c)if b._offset+c>b
._size then error(`Buffer out of bounds! Size: {b._size}, offset: {b._offset} and ensure {
c} bytes`)end end local b={}function b.reset(c)c._offset=0 buffer.fill(c._buf,0,
0,c._size)end function b.seek(c,d)c._offset=d end function b.skip(c,d)c._offset=
c._offset+d end function b.getOffset(c)return c._offset end function b.readU8(c)
_ensure(c,1)local d=buffer.readu8(c._buf,c._offset)c._offset+=1 return d end
function b.readBool(c)_ensure(c,1)local d=buffer.readu8(c._buf,c._offset)c.
_offset+=1 return d==1 end function b.readU16(c)_ensure(c,2)local d=buffer.
readu16(c._buf,c._offset)c._offset+=2 return d end function b.readU32(c)_ensure(
c,4)local d=buffer.readu32(c._buf,c._offset)c._offset+=4 return d end function b
.readF32(c)_ensure(c,4)local d=buffer.readf32(c._buf,c._offset)c._offset+=4
return d end function b.readShortString(c)_ensure(c,2)local d=buffer.readu16(c.
_buf,c._offset)c._offset+=2 if d==0 then return''end _ensure(c,d)local e=buffer.
readstring(c._buf,c._offset,d)c._offset+=d return e end function b.readVector3(c
)_ensure(c,12)local d=buffer.readf32(c._buf,c._offset)local e=buffer.readf32(c.
_buf,c._offset+4)local f=buffer.readf32(c._buf,c._offset+8)c._offset+=12 return
Vector3.new(d,e,f)end function b.toBuffer(c)local d=buffer.create(c._offset)
buffer.copy(d,0,c._buf,0,c._offset)return d end function b.toString(c)return
buffer.tostring(b.toBuffer(c))end local c={}function c.new(d)return{_buf=d,
_offset=0,_size=buffer.len(d),reset=b.reset,seek=b.seek,skip=b.skip,getOffset=b.
getOffset,readU8=b.readU8,readBool=b.readBool,readU16=b.readU16,readU32=b.
readU32,readF32=b.readF32,readShortString=b.readShortString,readVector3=b.
readVector3,toBuffer=b.toBuffer,toString=b.toString}end return c end function a.
k()local b=a.cache.k if not b then b={c=__modImpl()}a.cache.k=b end return b.c
end end do local function __modImpl()local b=a.j()local c=a.k()local d=game:
GetService'Players'local e=game:GetService'RunService'local f=game:GetService
'EncodingService'local g=game:GetService'TweenService'local h=a.a().get()local i
={}local j=false local k=false local l=b.new(8192)function i.track()do error
'track movement is being improved'end if j then error
'Tried to call TrackMovement.track, but isTracking is true.'end local m=h.
Character or h.CharacterAdded:Wait()local n=m:WaitForChild'HumanoidRootPart'
local o=(m:WaitForChild'Humanoid')if not n:IsA'Part'then error
"The character's HumanoidRootPart is somehow not Part.."end j=true l:reset()l:
writeU16(1)local p=os.clock()l:writeF32(p)l:writeVector3(n.Position)local q=n.
Position local r r=e.Heartbeat:Connect(function()if not j and r then return r:
Disconnect()end local s=n.Position if(s-q).Magnitude>0.3 and not k and o:
GetState()~=Enum.HumanoidStateType.Jumping then k=true l:writeF32(os.clock()-p)l
:writeVector3(s)q=s k=false end end)end function i.dump(m)if not j then error
'Tried to call TrackMovement.dump, but isTracking is false.'end j=false while k
do e.Heartbeat:Wait()end local n=f:CompressBuffer(l:toBuffer(),Enum.
CompressionAlgorithm.Zstd,22)writefile(`wtd-macroses/{m}`,buffer.tostring(n))end
function i.playback(m)local n=`wtd-macroses/{m}`if not isfile(n)then return end
local o=h.Character or h.CharacterAdded:Wait()local p=(o:WaitForChild
'HumanoidRootPart')local q=(o:WaitForChild'Humanoid')local r=buffer.fromstring(
readfile(n))local s=f:DecompressBuffer(r,Enum.CompressionAlgorithm.Zstd)local t=
c.new(s)local u=t:readU16()local v=t:readF32()local w=t:readVector3()local x=p.
Anchored p.Anchored=false p.CFrame=CFrame.new(w)local y=0 while t:getOffset()+16
<=t._size do local z=t:readF32()local A=t:readVector3()local B=z-y y=z q:MoveTo(
A)task.wait(B)end p.Anchored=x end return i end function a.l()local b=a.cache.l
if not b then b={c=__modImpl()}a.cache.l=b end return b.c end end do
local function __modImpl()local b=3 local c=1835299959 local d=a.k()local e={}
function e.decodeMeta(f)local g=f:readU32()local h=f:readU16()local i=f:readU16(
)return{magic=g,version=h,actionsAmount=i}end function e.decodeLoadout(f)local g
=f:readShortString()local h=f:readShortString()local i=f:readU32()local j=f:
readU32()local k=f:readU32()local l=f:readU32()local m=f:readU32()return{map=g,
accessory=h,Tower1=i,Tower2=j,Tower3=k,Tower4=l,Tower5=m}end function e.
getEncodingVersion()return b end function e.getMagic()return c end return e end
function a.m()local b=a.cache.m if not b then b={c=__modImpl()}a.cache.m=b end
return b.c end end do local function __modImpl()local b=game:GetService'Players'
local c=a.a().get()local d=(c:WaitForChild'PlayerGui')local e=(d:WaitForChild
'AwesomeGUI')local f=(e:FindFirstChild'Towers')local g={}local h={Tower1=1,
Tower2=2,Tower3=3,Tower4=4,Tower5=5,Tower6=6,Tower7=7}local i={}for j,k in h do
i[k]=j end function g.fromName(j)return h[j]or 0 end function g.fromIndex(j)
return i[j]or''end function g.buttonFromName(j)return(f:FindFirstChild(j))end
function g.getSlotsNames()return h end function g.getPlayerTowers()return{Tower1
=(c:FindFirstChild'Tower1'),Tower2=(c:FindFirstChild'Tower2'),Tower3=(c:
FindFirstChild'Tower3'),Tower4=(c:FindFirstChild'Tower4'),Tower5=(c:
FindFirstChild'Tower5')}end function g.TowerList()return{[10]='Soldier',[20]=
'Destructor',[30]='Demoman',[40]='Businessman',[50]='Sniper',[60]='Engineer',[70
]='Cryomancer',[80]='Guerrilla',[90]='Dissolver',[100]='Blockbuster',[110]=
'Assassin',[120]='Recon',[130]='Juggernaut',[140]='Swordfighter',[150]='Reaper',
[160]='Farmer',[170]='Lookout',[180]='Glazier',[190]='Barrager',[200]='Turreter'
,[210]='Airstrike',[220]='Blaster',[230]='Noobfighter',[240]='Ignitor',[250]=
'Saboteur',[260]='Ninja',[270]='SWAT',[280]='Bank',[290]='Brawler',[300]='Tazer'
,[310]='Chesspiece',[320]='Aviator',[330]='Medic',[340]='Pulsar',[350]=
'Constructor',[360]='Mudsplatter',[370]='General',[380]='Rocker',[390]='Rifler',
[400]='Enchantress',[410]='Mecha',[420]='Mirror',[430]='Chef',[440]='Operative',
[450]='Pumpkin',[460]='Snowman',[470]='Toxicator',[480]='Ruler',[490]='Striker',
[500]='Bunny',[510]='Outlaw',[520]='Radar',[530]='Trapper',[540]='Converter',[
550]='Singer',[560]='Valkyrie',[570]='Blademaster',[580]='Factory',[590]=
'Gasoliner',[600]='Mimic',[610]='Blademaster',[620]='Beacon',[630]='Drafter',[
640]='Mortar',[650]='Cosmonaut',[660]='Sentry',[670]='Chainsaw',[680]='Dancer',[
690]='Illuminator',[700]='Switcher',[710]='Duelists',[720]='Joyous',[730]=
'Firebrand',[740]='Priest',[750]='Catgirl',[760]='Priestess',[10010]='Sargeant',
[10020]='Eradicator',[10030]='Incendiarier',[10040]='Agent',[10050]='Watchtower'
,[10060]='Artificer',[10070]='Verglasar',[10160]='Agronomist',[10190]='Wrecker',
[10240]='Kindler',[10280]='Reserve',[10290]='Spawner',[16660]='UNNAMED',[20000]=
'Cowboy'}end return g end function a.n()local b=a.cache.n if not b then b={c=
__modImpl()}a.cache.n=b end return b.c end end do local function __modImpl()
local b={RESERVED_0=0,PlaceIndexUnit=1,UpgradeIndexUnit=2,ChangeUnitTargetting=3
,DestroyUnit=4,ActivateSingleAbility=5,MultiAbilityAndFieldUpgrade=6,
ToggleMoving=7,PlaceUnitSpawner=8,ToggleAutoAbility=9}return table.freeze(b)end
function a.o()local b=a.cache.o if not b then b={c=__modImpl()}a.cache.o=b end
return b.c end end do local function __modImpl()local b=a.k()local c=a.o()local
d={[c.PlaceIndexUnit]={name='PlaceUnit',decode=function(d)return{slotIndex=d:
readU8(),spawnIndex=d:readU8(),position={x=d:readF32(),y=d:readF32(),z=d:
readF32()}}end,format=function(d)local e=d.position return string.format(
'PlaceUnit  slot=%d  spawnIndex=%d  pos=(%.2f, %.2f, %.2f)',d.slotIndex,d.
spawnIndex,e.x,e.y,e.z)end},[c.UpgradeIndexUnit]={name='UpgradeTower',decode=
function(d)return{slotIndex=d:readU8()}end,format=function(d)return string.
format('UpgradeTower  slot=%d',d.slotIndex)end},[c.ChangeUnitTargetting]={name=
'ChangeUnitTargetting',decode=function(d)return{target=d:readShortString(),
unitIndex=d:readU16()}end,format=function(d)return string.format(
'ChangeUnitTargetting  target=%s  index=%d',d.target,d.unitIndex)end},[c.
DestroyUnit]={name='DestroyUnit',decode=function(d)return{unitIndex=d:readU16()}
end,format=function(d)return string.format('DestroyUnit  unitindex=(%d)',d.
unitIndex)end},[c.ActivateSingleAbility]={name='ActivateSingleAbility',decode=
function(d)return{unitIndex=d:readU16()}end,format=function(d)return string.
format('ActivateSingleAbility  unitindex=%d',d.unitIndex)end},[c.
MultiAbilityAndFieldUpgrade]={name='MultiAbilityAndFieldUpgrade',decode=function
(d)return{unitIndex=d:readU16(),ability=d:readShortString(),upgrade=d:
readShortString()}end,format=function(d)local e=if#d.upgrade>0 then string.
format('  upgrade=%s',d.upgrade)else''return string.format(
'MultiAbilityAndFieldUpgrade  ability=%s%s  index=%d',d.ability,e,d.unitIndex)
end},[c.ToggleMoving]={name='ToggleMoving',decode=function(d)return{unitIndex=d:
readU16()}end,format=function(d)return string.format('ToggleMoving  index=%d',d.
unitIndex)end},[c.PlaceUnitSpawner]={name='PlaceUnitSpawner',decode=function(d)
return{characterName=d:readShortString(),spawnIndex=d:readU8()}end,format=
function(d)return string.format(
'PlaceUnitSpawner  characterName=%s  spawnIndex=%d',d.characterName,d.spawnIndex
)end},[c.ToggleAutoAbility]={name='ToggleAutoAbility',decode=function(d)return{
unitIndex=d:readU16(),abilName=d:readShortString(),enabled=d:readBool()}end,
format=function(d)return string.format(
'ToggleAutoAbility  unitIndex=%d  abilName=%s  enabled=%*',d.unitIndex,d.
abilName,d.enabled)end}}return table.freeze(d)end function a.p()local b=a.cache.
p if not b then b={c=__modImpl()}a.cache.p=b end return b.c end end do
local function __modImpl()local b=a.a().get()local c={}local d={}local e=false
local f local g=0 function c.startHolding()if not e then e=true if not f then
local h=(workspace:FindFirstChild'BluTeamUnits')assert(h,
'This place has no BluTeamUnits..')f=h.ChildAdded:Connect(function(i)if not e
then return end if not i:IsA'Model'then return end local j=(i:WaitForChild(
'Owner',2))if not j then return end if j.Value==b then if i:GetAttribute
'ActualName'~='DefinitelyUnit'and not i:GetAttribute'Summoned'then print(`added {
i.Name} to the holding`)g+=1 d[g]=i end end end)end else warn
[[Double-called UnitIndexHolder.startHolding (which should not have been done..). Please report:]]
warn(debug.traceback())end end function c.stopHolding()e=false g=0 table.clear(d
)end function c.getUnitIndexInTheHold(h)return table.find(d,h)end function c.
getUnitFromIndex(h)return d[h]end function c.getUnitFromIndexThrow(h)local i=d[h
]if not i then error(`There's no model for index {h}. Current max: {c.
getMaxIndex()}`,2)end return i end function c.getMaxIndex()return g end return c
end function a.q()local b=a.cache.q if not b then b={c=__modImpl()}a.cache.q=b
end return b.c end end do local function __modImpl()local b=a.q()local c={}local
d={}function d.toggleAutoAbilityByModel(e,f,g)print('IS toggling??',f)local h=c[
e]if f then if not h then print'NO REFERENCE'h={}c[e]=h end if not table.find(h,
g)then table.insert(h,g)print(c[e])print(c[e][1])end else if not h then return
end local i=table.find(h,g)if i then table.remove(h,i)end end end function d.
toggleAutoAbilityByIndex(e,f,g)d.toggleAutoAbilityByModel(b.
getUnitFromIndexThrow(e),f,g)end function d.isIn(e)return c[e]~=nil end function
d.isAbilityIn(e,f)return table.find(c[e],f)~=nil end function d.get()return c
end return d end function a.r()local b=a.cache.r if not b then b={c=__modImpl()}
a.cache.r=b end return b.c end end do local function __modImpl()local b=game:
GetService'Players'local c=game:GetService'ReplicatedStorage'local d=game:
GetService'RunService'local e=a.p()local f=a.o()local g=a.n()local h=a.q()local
i=a.r()local j=b.LocalPlayer or b.PlayerAdded:Wait()local k=(j:FindFirstChild
'PlayerGui')local l=(k:FindFirstChild'AwesomeGUI')local m=(c:FindFirstChild
'ChangeUnitTargetting')local n=(c:FindFirstChild'AbilityUnit')local o local p
local q local r local function getCash()if o and o.Parent then return o end
local s=j:FindFirstChild'CASH'if s and s:IsA'NumberValue'then o=s return s end
return nil end local function getRemote(s,t)if s and s.Parent then return s end
local u=c:FindFirstChild(t)if u and u:IsA'RemoteEvent'then return u end return
nil end local function getSpawnerRemote()if r and r.Parent then return r end
local s=l:FindFirstChild'Towers'local t=if s then s:FindFirstChild'RemoteEvent'
else nil if t and t:IsA'RemoteEvent'then r=t return t end return nil end
local function parsePrice(s)local t=s:match'%[%$([%d%.]+[kKmMbB]?)%]'if not t
then return nil end local u={k=1000,m=1000000,b=1000000000}local v=t:sub(-1):
lower()local w=u[v]local x=if w then t:sub(1,-2)else t local y=tonumber(x)if not
y then return nil end return y*(w or 1)end local s={[f.PlaceIndexUnit]=function(
s)local t=g.fromIndex(s.slotIndex)task.defer(function()local u=getCash()p=
getRemote(p,'SpawnUnit')if not u or not p then return end local v=g.
buttonFromName(t)local w=(v:FindFirstChild'Cooldown')local x=(v:FindFirstChild
'RealCost')while w.Value>0 do d.Heartbeat:Wait()end while u.Value<x.Value do u.
Changed:Wait()end local y=s.position p:FireServer('lol',v,s.spawnIndex,Vector3.
new(y.x,y.y,y.z))end)end,[f.UpgradeIndexUnit]=function(s)local t=g.fromIndex(s.
slotIndex)task.defer(function()local u=getCash()q=getRemote(q,'UpgradeTower')if
not u or not q then return end local v=g.buttonFromName(t)local w=(v:
FindFirstChild'UpCost')while u.Value<w.Value do u.Changed:Wait()end q:
FireServer('lol',v)end)end,[f.ChangeUnitTargetting]=function(s)if s.unitIndex==
65535 then m:FireServer(nil,'SetTarget',{s.target})return end local t=h.
getUnitFromIndex(s.unitIndex)if t then m:FireServer(t,'SetTarget',{s.target})
else warn(`[ChangeUnitTargetting] Index {s.unitIndex} is not in the hold!!`)end
end,[f.DestroyUnit]=function(s)local t=h.getUnitFromIndex(s.unitIndex)if t then
m:FireServer(t,true)else warn(`[DestroyUnit] Index {s.unitIndex} is not in the hold!!`
)end end,[f.ActivateSingleAbility]=function(s)local t=h.getUnitFromIndex(s.
unitIndex)if not t then warn(`[ActivateSingleAbility] Index {s.unitIndex} is not in the hold!!`
)return end local u=t:GetAttribute'AbilityTime'if type(u)=='number'then task.
wait(u)m:FireServer(t,'Ability')else warn
'[ActivateSingleAbility] Found unit without ability time!'end end,[f.
MultiAbilityAndFieldUpgrade]=function(s)local t=h.getUnitFromIndex(s.unitIndex)
if not t then warn
[[[MultiAbilityAndFieldUpgrade] Couldn't find closest unit to use ability!]]
return end task.defer(function()local u=getCash()if not u then return end if#s.
upgrade==0 then local v=t:GetAttribute(s.ability)if type(v)=='number'then task.
wait(v)else warn
[[[MultiAbilityAndFieldUpgrade] Found unit without ability time!]]end else local
v=(t:GetAttribute(s.upgrade))local w=parsePrice(v)if not w then error(`[MultiAbilityAndFieldUpgrade] Couldn't parse '{
v}' for {t.Name}`)end end n:FireServer(t,s.ability,s.upgrade)end)end,[f.
ToggleMoving]=function(s)local t=h.getUnitFromIndex(s.unitIndex)if t then m:
FireServer(t,'MOVE')else warn(`[ToggleMoving] Index {s.unitIndex} is not in the hold!!`
)end end,[f.PlaceUnitSpawner]=function(s)task.defer(function()local t=getCash()
local u=getSpawnerRemote()if not t or not u then return end local v=(l:
FindFirstChild'Towers')local w=v:FindFirstChild(s.characterName)if w then local
x=(w:FindFirstChild'Cooldown')local y=(w:FindFirstChild'RealCost')while x.Value>
0 do d.Heartbeat:Wait()end while t.Value<y.Value do t.Changed:Wait()end else
warn(`Could not find character {s.characterName} to track the cooldown and money..`
)end u:FireServer{'SpawnUnit',s.characterName,s.spawnIndex}end)end,[f.
ToggleAutoAbility]=function(s)i.toggleAutoAbilityByIndex(s.unitIndex,s.enabled,s
.abilName)end}return table.freeze(s)end function a.s()local b=a.cache.s if not b
then b={c=__modImpl()}a.cache.s=b end return b.c end end do local function
__modImpl()local b=a.k()local c=a.n()local d=a.m()local e=a.p()local f=a.s()
local g=a.a().get()local h=(game:GetService'TeleportService':
GetLocalPlayerTeleportData())or{'teleport data is nil'}local i=h[1]local j=c.
TowerList()local k={}function k.checkMeta(l)if l.magic~=d.getMagic()then error
'Magic mismatch! Provided file is likely not macros.'end if l.version~=d.
getEncodingVersion()then error'Version mismatch!'end end function k.checkLoadout
(l)local m=true if l.map~=i then warn(`Map should be {l.map}`)m=false end local
n=(c.getPlayerTowers())local o=l for p,q in n do if o[p]~=q.Value then warn(`{p} should be {
j[o[p] ]} (ID: {o[p]})`)m=false end end if l.accessory~=g:GetAttribute
'Accessory'then warn(`Accessory should be {l.accessory}`)m=false end if not m
then error
[[Your loadout doesn't match for this macros. Check console for details.]]end
end function k.process(l,m)local n=b.new(l)local o=d.decodeMeta(n)local p=d.
decodeLoadout(n)k.checkMeta(o)local q=o.actionsAmount print(`[Decoder] total actions: {
q}`)if not m then k.checkLoadout(p)end local r=-1 local s for t=1,q do local u=n
:readU16()local v=n:readF32()local w=n:readU16()local x=n:getOffset()local y=x+w
local z=e[u]local A=f[u]if not z or not A then warn(`Invalid opcode number {u}! Previous opcode is {
s and s.name or'nil'} ({r~=-1 and r or'nil'}). Skipping.`)n:seek(y)continue end
print(`decoding opcode {z.name}`)local B=z.decode(n)local C=n:getOffset()-x if C
~=w then warn(`Decoded {C}, expected {w}. May be wrong opcode version.`)n:seek(y
)if C>w then warn'Decoded length is more than expected!! Not executing.'continue
end end print(`have to wait {v} seconds..`)task.wait(v)print'executing..'A(B)r=u
s=z end print(`Successfully processed {q} actions!`)end return k end function a.
t()local b=a.cache.t if not b then b={c=__modImpl()}a.cache.t=b end return b.c
end end do local function __modImpl()local b=a.j()local c=a.r()local d=a.q()
local e=a.o()local f=a.n()local g={SpawnUnit={name='SpawnUnit',remoteName=
'SpawnUnit',matchArgs=function(g)return g[1]=='lol'end,encodeOpcode=function(g)g
:writeU16(e.PlaceIndexUnit)end,encode=function(g,h)g:writeU8(f.fromName(h[2].
Name))g:writeU8(h[3])g:writeVector3(h[4])end},DestroyUnit={name='DestroyUnit',
remoteName='ChangeUnitTargetting',matchArgs=function(g)return g[2]==true end,
canQueue=function(g)return d.getUnitIndexInTheHold((g[1]))~=nil end,encodeOpcode
=function(g)g:writeU16(e.DestroyUnit)end,encode=function(g,h)local i=(h[1])local
j=d.getUnitIndexInTheHold(i)if not j then warn(`Could not encode DestroyUnit cause {
i.Name} is not in the hold!!`)return end g:writeU16(j)end},UpgradeTower={name=
'UpgradeTower',remoteName='UpgradeTower',matchArgs=function(g)return g[1]=='lol'
end,encodeOpcode=function(g)g:writeU16(e.UpgradeIndexUnit)end,encode=function(g,
h)g:writeU8(f.fromName(h[2].Name))end},ChangeUnitTargetting={name=
'ChangeUnitTargetting',remoteName='ChangeUnitTargetting',matchArgs=function(g)
return g[2]=='SetTarget'end,canQueue=function(g)return d.getUnitIndexInTheHold((
g[1]))~=nil end,encodeOpcode=function(g)g:writeU16(e.ChangeUnitTargetting)end,
encode=function(g,h)local i=(h[1])local j if i then j=(d.getUnitIndexInTheHold(i
))if not j then warn(`Could not encode ChangeUnitTargetting cause {i.Name} is not in the hold!!`
)return end else j=65535 end local k=(h[3][1])g:writeShortString(k)g:writeU16(j)
end},ActivateSingleAbility={name='ActivateSingleAbility',remoteName=
'ChangeUnitTargetting',matchArgs=function(g)return g[2]=='Ability'end,canQueue=
function(g)return d.getUnitIndexInTheHold((g[1]))~=nil end,encodeOpcode=function
(g)g:writeU16(e.ActivateSingleAbility)end,encode=function(g,h)local i=(h[1])
local j=d.getUnitIndexInTheHold(i)if not j then warn(`Could not encode ActivateSingleAbility cause {
i.Name} is not in the hold!!`)return end g:writeU16(j)end},
MultiAbilityAndFieldUpgrade={name='MultiAbilityAndFieldUpgrade',remoteName=
'AbilityUnit',matchArgs=function(g)return true end,canQueue=function(g)local h=
false if d.getUnitIndexInTheHold(g[1])~=nil then h=true if c.isIn(g[1])and c.
isAbilityIn(g[1],g[2])then h=false end end return h end,encodeOpcode=function(g)
g:writeU16(e.MultiAbilityAndFieldUpgrade)end,encode=function(g,h)local i=(h[1])
local j=d.getUnitIndexInTheHold(i)if not j then warn(`Could not encode MultiAbilityAndFieldUpgrade cause {
i.Name} is not in the hold!!`)return end g:writeU16(j)g:writeShortString(h[2])g:
writeShortString(h[3]or'')end},ToggleMoving={name='ToggleMoving',remoteName=
'ChangeUnitTargetting',matchArgs=function(g)return g[2]=='MOVE'end,encodeOpcode=
function(g)g:writeU16(e.ToggleMoving)end,encode=function(g,h)local i=(h[1])local
j=d.getUnitIndexInTheHold(i)if not j then warn(`Could not encode ToggleMoving cause {
i.Name} is not in the hold!!`)return end g:writeU16(j)end},PlaceUnitSpawner={
name='PlaceUnitSpawner',remoteName='RemoteEvent',matchArgs=function(g)return g[1
][1]=='SpawnUnit'end,encodeOpcode=function(g)g:writeU16(e.PlaceUnitSpawner)end,
encode=function(g,h)g:writeShortString(h[1][2])g:writeU8(h[1][3])end},
ToggleAutoAbility={name='ToggleAutoAbility',remoteName='',matchArgs=function(g)
return false end,encodeOpcode=function(g)g:writeU16(e.ToggleAutoAbility)end,
encode=function(g,h)d.getUnitFromIndexThrow(h[1])g:writeU16(h[1])g:
writeShortString(h[2])g:writeBool(h[3])end}}return g end function a.u()local b=a
.cache.u if not b then b={c=__modImpl()}a.cache.u=b end return b.c end end do
local function __modImpl()local b=a.g()local c=a.j()local d=a.k()local e=a.l()
local f=a.m()local g=a.t()local h=a.u()local i=a.q()local j=game:GetService
'TeleportService'local k=game:GetService'ReplicatedStorage'local l=a.a().get()
local m=(j:GetLocalPlayerTeleportData())local n=(k:FindFirstChild'EquipTower')
local o=(k:FindFirstChild'AccessoryHandle')local p=(l:FindFirstChild'Tower1')
local q=(l:FindFirstChild'Tower2')local r=(l:FindFirstChild'Tower3')local s=(l:
FindFirstChild'Tower4')local t=(l:FindFirstChild'Tower5')local u={}local v=false
local w=false local x local y=c.new()local z=0 local A=os.clock()local B={}local
C=''local D={}local E=false local function installHook()if not E then E=true
local F=getrawmetatable(game)if F then x=hookfunction(F.__namecall,function(G,
...)if v then local H=getnamecallmethod()if H=='FireServer'then local I={...}
setthreadidentity(8)for J,K in h do if K.remoteName==G.Name and K.matchArgs(I)
then if K.canQueue and not K.canQueue(I)then continue end local L=os.clock()-A A
=os.clock()z+=1 table.insert(B,{handler=K,timeDelta=L,args=I})break end end
setthreadidentity(2)end end return x(G,...)end)end end end local function
removeHook()end function u.record(F)if v then return b.error'Already recording'
end y:reset()z=0 table.clear(B)A=os.clock()C=(l:GetAttribute'Accessory')D={p.
Value,q.Value,r.Value,s.Value,t.Value}i.startHolding()installHook()v=true b.
print'Started recording!'if F then w=true e.track()end end function u.stop(F)if
not v then return b.error'Not recording currently'end if F==''then return b.
error"File name shouldn't be blank"end removeHook()v=false if w then w=false e.
dump(`{F}.track`)end y:writeU32(1835299959)y:writeU16(3)y:writeU16(0)y:
writeShortString(m[1])y:writeShortString(C)y:writeU32(D[1])y:writeU32(D[2])y:
writeU32(D[3])y:writeU32(D[4])y:writeU32(D[5])for G,H in B do H.handler.
encodeOpcode(y)y:writeF32(H.timeDelta)y:writeU16(0)local I=y:getOffset()H.
handler.encode(y,H.args)local J=y:getOffset()-I y:seek(I-2)y:writeU16(J)y:seek(I
+J)end local G=y:getOffset()y:seek(6)y:writeU16(z)y:seek(G)local H=`wtd-macroses/{
F}`writefile(H,y:toString())b.print(`Dumped macro as {H}.`)i.stopHolding()y:
reset()z=0 table.clear(B)end function u.play(F,G,H)local I=`wtd-macroses/{F}`if
not isfile(I)then error(`{F} is not a file..`)end local J=readfile(I)b.print(`Processing {
F}..`)i.startHolding()if H then task.spawn(e.playback,`{F}.track`)task.wait()end
g.process(buffer.fromstring(J),G)i.stopHolding()end function u.queueEntry(F,G)if
not v then return end local H=os.clock()-A A=os.clock()z+=1 table.insert(B,{
handler=F,timeDelta=H,args=G})end function u.isRecording()return v end function
u.equipLoadout(F)local G=`wtd-macroses/{F}`if not isfile(G)then error(`{F} is not a file..`
)end local H=d.new(buffer.fromstring(readfile(G)))local I=f.decodeMeta(H)if I.
magic~=f.getMagic()then error(`Not a macros file.`)end local J=f.decodeLoadout(H
)local K=J for L=1,5 do n:FireServer('Unequip',`Tower{L}`)task.wait(0.5)end task
.wait(1)for L=1,5 do n:FireServer('Equip',K[`Tower{L}`])task.wait(0.5)end o:
FireServer('Equip',J.accessory)end return u end function a.v()local b=a.cache.v
if not b then b={c=__modImpl()}a.cache.v=b end return b.c end end do
local function __modImpl()local b='santer_abilty'local c=game:GetService
'RunService'local d=game:GetService'ReplicatedStorage'local e=a.r()local f=a.q()
local g=a.v()local h=a.u()local i=a.a().get()local j=(((((((i:FindFirstChild
'PlayerGui')):FindFirstChild'AwesomeGUI')):FindFirstChild'UnitGUI')):
FindFirstChild'Object')local k=(d:FindFirstChild'AbilityUnit')local l local m={}
local function objectChanged(n)if not l then error('where is my scroll',2)end
for o,p in l:GetChildren()do if not p:IsA'UIListLayout'then p:Destroy()end end
if n and n:IsA'Model'then local o=0 for p=1,100 do local q=`Abilty{p}`local r=(n
:GetAttribute(q))if not r then break end o+=1 local s=Instance.new'TextButton'
local function updateButton()s.BackgroundColor3=n:GetAttribute(`{b}{p}`)and
Color3.fromRGB(0,255,0)or Color3.fromRGB(255,255,255)end s.Size=UDim2.fromScale(
1,0.09)s.TextScaled=true s.Text=`Toggle auto ability {p}`s.
BackgroundTransparency=(o%2==0)and 0.87 or 0.9 s.TextXAlignment=Enum.
TextXAlignment.Center s.Font=Enum.Font.GothamMedium s.TextStrokeTransparency=0 s
.TextColor3=Color3.new(1,1,1)s.Parent=l s.LayoutOrder=o s.Activated:Connect(
function()local t=n:GetAttribute(`{b}{p}`)n:SetAttribute(`{b}{p}`,not t)
updateButton()e.toggleAutoAbilityByModel(n,not t,q)local u=f.
getUnitIndexInTheHold(n)if u then g.queueEntry(h.ToggleAutoAbility,{u,q,not t})
end end)updateButton()end end end local function beat(n)for o,p in e.get()do for
q,r in p do local s=(o:GetAttribute(r))if s and s<=0 then k:FireServer(o,r)end
end end end local n local o function m.init(p)if n or l or o then error(
'Already inited Features',2)end l=p n=j.Changed:Connect(objectChanged)o=c.
Heartbeat:Connect(beat)end return m end function a.w()local b=a.cache.w if not b
then b={c=__modImpl()}a.cache.w=b end return b.c end end do local function
__modImpl()local b="this toggle shouldn't ever be disabled"local c=a.v()local d=
a.f()local e=a.i()local f=a.d()local g=a.w()local h if not f.
use_preloaded_obsidian then local i=request{Url=
[[https://raw.githubusercontent.com/deividcomsono/Obsidian/main/Library.lua]],
Method='GET'}.Body local j,k=loadstring(i)assert(j,`Obsidian UI Library failed to compile: {
k}`)local l,m=pcall(j)assert(l,`Couldn't run Obsidian Library: {m}`)assert(m,
[[Obsidian library is nil after running a chunk. Thats. Cool. Or maybe not. Depends on if you wanted to run the script. Try to rerun the script. Yeah.]]
)h=m else if not getgenv().Library then error
[[Run Obsidian source firstly. Or disable _G.wtd.use_preloaded_obsidian flag.]]
end h=(getgenv().Library)end local i={}local j=false local function traceback(k)
debug.traceback(k)end function i.init()d.bridge_interfaceLogsPrint=function(k)h:
Notify{Title='Informer Bridge',Description=k,Time=8}end d.
bridge_interfaceLogsError=function(k)warn(`StatesBridge.Error: {k}`)warn(debug.
traceback())h:Notify{Title='Informer Error',Description=k,Time=10}end d.
bridge_interfaceLogsWarn=function(k)warn(`StatesBridge.Warn: {k}`)warn(debug.
traceback())h:Notify{Title='Informer Warning',Description=k,Time=10}end end
local function Interface_settingsTab(k)local l=k:AddTab('Settings','wrench')do
local m=l:AddLeftGroupbox('UI Settings','wrench')do m:AddLabel'Menu bind':
AddKeyPicker('MenuKeybind',{Default='RightShift',NoUI=true,Text='Menu keybind',
ChangedCallback=function(n)if n:IsA'KeyCode'then h.ToggleKeybind=n end end})m:
AddButton('Unload',function()h:Unload()end)end end h.ToggleKeybind=Enum.KeyCode.
RightShift end function i.startSurvival()assert(not j,
[[You double called `Interface.start*`. Which obviously should not ever happen.]]
)j=true d.enableInterface()local k=a.e()k.UI_setThrowNotify(function(l,m,n)h:
Notify{Title=l,Description=m,Time=n}end)local l=h.Options local m=h:CreateWindow
{Title="santer's menace",Footer='branch: main',Icon='95816097006870',NotifySide=
'Right',Center=true,ShowCustomCursor=false,AutoShow=not f.autoplay}local n=m:
AddTab('Main','user')do local o=n:AddLeftGroupbox('Bypasses','boxes')do o:
AddToggle('ToggleNoInspect',{Text='Bypass no inspect',Tooltip=
[[Allows you to see and inspect units info when you normally cannot.
(for an example, using a Knowledge Crystal)]]
,DisabledTooltip="This executor doesn't support this feature.",Disabled=false,
Default=false,Visible=true,Risky=false,Callback=k.toggleBypassInspect})o:
AddDivider()o:AddButton{Text='Fullbright',Tooltip='future is bright',Func=k.
fullbright}end local p=n:AddRightGroupbox('Math','square-sigma')do local q=p:
AddLabel'Answer: click button below'p:AddButton{Text='Solve math',Tooltip=
"Solves current Mathematician's problem.",Func=function()local r=k.solveMath()or
'Answer: ???'q:SetText(r)end}end if not k.isArchive()then local q=n:
AddRightGroupbox('Selected','boxes')do local r=Instance.new'ScrollingFrame'r.
Size=UDim2.fromScale(1,1)r.BackgroundTransparency=1 r.ScrollBarThickness=4 r.
AutomaticCanvasSize=Enum.AutomaticSize.Y r.CanvasSize=UDim2.new()local s=
Instance.new('UIListLayout',r)s.SortOrder=Enum.SortOrder.LayoutOrder s.Padding=
UDim.new(0,6)q:AddUIPassthrough('MacroExplorer',{Instance=r,Height=150,Visible=
true})g.init(r)end end end local o=m:AddTab('Macros','user')do local p=o:
AddLeftGroupbox('Record','boxes')do p:AddInput('InputMacrosName',{Text=
'Macro file name',Tooltip=
[[Name to save actions on stop.
It will be saved in workspace/wtd-macroses folder.
You can share it with other players i guess?]]
,Placeholder='desert-casual.wtdm',ClearTextOnFocus=false})p:AddDivider()local q
p:AddButton{Text='Start recording',Tooltip=
[[Starts recording your actions
Consider to use auto recorder instead of this. (timing problems)
Recording may be unstable and you may see some bugs, so it's pretty much WIP]]
,Disabled=not e.ableToRecord(),DisabledTooltip='Your executor is too poor.',Func
=function()c.record(q.Value)end}p:AddButton{Text='Stop',Tooltip=
[[Stops the recording and dumps your action to file to play it after]],Disabled=
not e.ableToRecord(),DisabledTooltip=
[[You can't even start the recording so why do you need to stop it]],Func=
function()local r=(l.InputMacrosName)c.stop(r.Value)end}p:AddDivider()q=p:
AddToggle('ToggleTrackMovementRecord',{Text='Track movement',Tooltip=
[[Macro will generate '%your-file-name%.track' file that encodes your player position while recording.]]
,Default=false,DisabledTooltip=b})task.spawn(function()local r=p:AddToggle(
'ToggleAutoRecord',{Text='Auto start recording',Tooltip=
[[Auto starts recording on GameState change
(when you select mode and game starts)]]
,DisabledTooltip=not e.ableToRecord()and'Your executor is too poor.'or
'Already triggered auto record',Disabled=not e.ableToRecord()})local s=k.
getGameState()s.Changed:Wait()s.Changed:Wait()if r.Value then c.record(q.Value)r
:SetValue(false)r:SetDisabled(true)end end)end local q=o:AddRightGroupbox(
'Playing','boxes')do local r=q:AddInput('InputPlayMacrosName',{Text=
'Macro file name',Tooltip=
[[Macro to play.
File should be in workspace/wtd-macroses folder.]],Placeholder=
'desert-casual.wtdm',Default=f.macro_filename or'',ClearTextOnFocus=false})q:
AddDivider()q:AddLabel'Select macro'do local s=Instance.new'ScrollingFrame's.
Size=UDim2.fromScale(1,1)s.BackgroundTransparency=1 s.ScrollBarThickness=4 s.
AutomaticCanvasSize=Enum.AutomaticSize.Y s.CanvasSize=UDim2.new()local t={}
local function updateOrder()for u,v in t do v:Destroy()end table.clear(t)local u
=listfiles'wtd-macroses'local v=0 for w,x in ipairs(u)do local y=string.gsub(x,
'wtd%-macroses[/\\]','')if string.sub(y,-6)=='.track'then continue end v+=1
local z=Instance.new'TextButton'z.Size=UDim2.fromScale(1,0.09)z.TextScaled=true
z.Text=y z.BackgroundTransparency=(v%2==0)and 0.8 or 0.9 z.TextXAlignment=Enum.
TextXAlignment.Center z.Font=Enum.Font.GothamMedium z.TextStrokeTransparency=0 z
.TextColor3=Color3.new(1,1,1)z.Parent=s z.MouseButton1Click:Connect(function()r:
SetValue(z.Text)end)local A=Instance.new'UICorner'A.CornerRadius=UDim.new(0,4)A.
Parent=z table.insert(t,z)end end local u=Instance.new('UIListLayout',s)u.
SortOrder=Enum.SortOrder.LayoutOrder u.Padding=UDim.new(0,6)q:AddUIPassthrough(
'MacroExplorer',{Instance=s,Height=150,Visible=true})q:AddButton{Text=
'Update list',Func=function()updateOrder()end}updateOrder()end q:AddDivider()
local s local t q:AddButton{Text='Play macros',Tooltip=
[[Consider to use auto start play instead of this. (timing problems)]],Func=
function()local u,v=xpcall(function()c.play(r.Value,s.Value,t.Value)return nil
end,traceback)if not u then h:Notify{Title='Macros crashed',Description=v or
'CHECK CONSOLE.',Time=14}warn(`Interface.startSurvival: Macros.play has CRASHED: {
v or'unknown reason'}`)end end}q:AddDivider()s=q:AddToggle('ToggleIgnoreChecks',
{Text='Ignore loadout check',Tooltip=
[[Macro will proceed to play even if your loadout doesn't match.
I have no idea why would you enable this, but ok?]]
,Default=f.ignore_checks or false,DisabledTooltip=b})t=q:AddToggle(
'ToggleTrackMovementPlay',{Text='Track movement',Tooltip=
[[Macro will try to find the '%your-file-name%.track' file to replicate movement.]]
,Default=false,DisabledTooltip=b})task.spawn(function()local u=q:AddToggle(
'ToggleAutoPlay',{Text='Auto start play',Tooltip=
'Auto starts playing on GameState change',Default=f.autoplay,DisabledTooltip=
'Already triggered auto play'})local v=k.getGameState()v.Changed:Wait()v.Changed
:Wait()if not u.Value then return end u:SetValue(false)u:SetDisabled(true)local
w,x=xpcall(function()c.play(r.Value,s.Value,t.Value)return nil end,traceback)if
not w then h:Notify{Title='Auto Macros crashed',Description=x or
"idk, there's no result, check console",Time=14}warn(`Interface.startSurvival: Macros.play has CRASHED on auto play: {
x or'unknown reason'}`)return end end)task.defer(k.loadConfig)end end
Interface_settingsTab(m)end function i.startLobby()assert(not j,
[[You double called `Interface.start*`. Which obviously should not ever happen.]]
)j=true d.enableInterface()local k=a.b()local l=h.Options local m=h:CreateWindow
{Title='another wtd script',Footer='version: 1.0',Icon='95816097006870',
NotifySide='Right',Center=true,ShowCustomCursor=false}local n=m:AddTab('Main',
'user')do local o=n:AddLeftGroupbox('Badges','award')do local p=o:AddLabel
'Loading Badges info..'task.defer(function()local q q=o:AddButton{Text=
"Get 'Long Way Home' badge",Tooltip=
[[Giving you a free badge.
You can collect 10k credz, 2 trophies and 25 tokens
in the badges section.]]
,Func=function()q:SetDisabled(true)k.getLongWayHomeBadge()end,Disabled=k.
isSubwayBadgeOwned(),DisabledTooltip=
'You already own this badge. Nothing will change.'}local r r=o:AddButton{Text=
"Get 'Everyone Is Here' badge",Tooltip=
[[Giving you a free badge.
You can collect 33.33k credz, 2 trophies and 75 tokens
in the badges section.]]
,Func=function()r:SetDisabled(true)k.getEveryoneIsHereBadge()end,Disabled=k.
isTrainFriendsBadgeOwned(),DisabledTooltip=
'You already own this badge. Nothing will change.'}p:SetVisible(false)end)end
local p=n:AddRightGroupbox('Items','shovel')do do p:AddButton{Text=
'Get Subway ticket code',Tooltip=
[[Advice's dialogue will be shown on click.
Input in the 'codes' the code she says.]]
,Func=k.getTicketDialogue}p:AddButton{Text='Get Power gems',Tooltip=
'You will get five gems, needed for Auditor.',Func=k.getPowerGems}p:AddButton{
Text='Activate known codes',Func=k.activateEveryCode}p:AddButton{Text=
'Pickup lockpick',Tooltip=
[[Needed to open 10 trophies door (if you have less)
or to open and enter the Doors mode.]]
,Func=k.activateLockpick}end p:AddDivider()do p:AddButton{Text=
'Unlock switch button',Tooltip=
[[Making visible Switch button in the shop one time.
Please consider just to get 25 trophy...]]
,Func=k.switchAltVisible}p:AddButton{Text='Unlock alt units',Tooltip=
[[Allows you to equip every alt unit excluding sargeant.
Before clicking this switch to the alt units tab.
Not sure if this will work if you already OWNED sargeant...]]
,Func=k.toggleAltUnits}end end local q=n:AddLeftGroupbox('Autofarm','tractor')do
do k.setAutofishingToggler(q:AddToggle('ToggleAutoFish',{Text='Autofish',Tooltip
=
[[Auto farming fish.
Equip Fishing Rod (not the weak one) firstly to start fishing.
Just dont forget about 20 min idle kick.
Get some autocliker clicking on some GUI element (like settings button) to prevent idling.
(do not click on the screen cause it will mostly will interrupt auto fishing).]]
,Callback=k.toggleAutofishing}))q:AddToggle('ToggleAutoSell',{Text='Autosell',
Tooltip=
[[Sells random fish in your inventory on inventory update while enabled.
Talk to the Aquaticus to start while enabled.]]
,Callback=k.toggleAutosell})q:AddButton('Teleport to the Fishing Rod',k.
teleportToFishingRod)end q:AddDivider()do q:AddInput('InputTrinketValue',{Text=
'Trinket to reroll',Tooltip=
[[Script will try 500 times to roll this trinket.
Enter full trinket name.]],
Placeholder='Forbidden Floors',ClearTextOnFocus=false})local r=q:AddSlider(
'SliderTrinketRerollSpeed',{Text='Reroll delay',Tooltip=
[[Delay between rerolling.
Increase delay if loop skipping needed trinket.
(I wouldnt recommend <0.05s)]]
,Default=0.08,Min=0,Max=0.5,Suffix='s',Rounding=2})local s={value=false}local t
t=q:AddButton{Text='Loop reroll',Func=function()if not s.value then s.value=true
t:SetText'Click to stop rerolling'local u=(l.InputTrinketValue)k.rerollTrinket(u
.Value,r.Value,t,s)else s.value=false t:SetText'Loop reroll'k.unRollTrinket()end
end}end end local r=n:AddRightGroupbox('Teleporter','boxes')do r:AddButton{Text=
'Toggle no rewards modifier',Tooltip=
[[Babygoo semi-patched this.
You have to be a teleporter owner to toggle.
On maps like Duels, if you have more than one modificator - server will manually enable no rewards modifiers.
Allows you to enable Event maps rewards.
Or disable rewards on any other map.. if you want so.]]
,Func=k.toggleNoRewards}r:AddToggle('ToggleMultipleModifiers',{Text=
'Allow multiple modifiers',Tooltip=
[[Allows you to activate more than 1 modifiers with same effect.
(for an example, you can activate both Healthy & Superhealth modifier together)]]
,Callback=k.toggleMultipleModifiers})end end local o=m:AddTab('Macros','wrench')
do local p=o:AddLeftGroupbox('Loadout','boxes')do local q=p:AddInput(
'InputMacrosName',{Text='Macros file name',Tooltip=
'idk what do you want me to say',Placeholder='desert-casual.wtdm',
ClearTextOnFocus=false})p:AddDivider()p:AddButton{Text='Equip macros loadout',
Tooltip=
[[Unequips ALL your units and replacing it with units based on macros.
Same thing for accessory.]]
,Func=function()local r,s=xpcall(function()c.equipLoadout(q.Value)return nil end
,traceback)if not r then h:Notify{Title='Failed to equip loadout',Description=s
or'unknown reason',Time=14}end end}end end Interface_settingsTab(m)end return i
end function a.x()local b=a.cache.x if not b then b={c=__modImpl()}a.cache.x=b
end return b.c end end end local b=a.a()local c=game:IsLoaded()or game.Loaded:
Wait()local d=game:GetService'Players'.LocalPlayer or game:GetService'Players'.
PlayerAdded:Wait()b.hold(d)d:WaitForChild'DoneLoadingClient'd:WaitForChild
'DoneLoading'local e=5656754541 local f=91351027949480 local g=game.PlaceId==e
or game.PlaceId==f local h if g then h=a.b()else h=a.e()end local i=a.g()local j
=a.i()local k=a.x()local l,m=pcall(function()j.identityManipulation.test()j.
hookmetamethod.test()j.hookfunction.test()j.filesystem.test()if h then h.init()
else error'Logic is nil!'end k.init()return end)if not l then error(`Failed to init script: {
m}`)end print'Done initing modules, trying to start interface..'makefolder
'wtd-macroses'if g then k.startLobby()else k.startSurvival()end i.flushStock()