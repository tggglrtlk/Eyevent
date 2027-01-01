--!native
--!optimize 2
-- Eyevent Pro. Запуск по ключу
local a,b,c,d,e,f,g=bit32.band,bit32.bor,bit32.bxor,bit32.lrotate,bit32.rrotate,
bit32.rshift,bit32.lshift local h,i,j,k=buffer.readu32,buffer.writeu32,buffer.
readu8,buffer.writeu8 local l=os.clock()local function breathe()if os.clock()-l>
0.025 then task.wait()l=os.clock()end end local m={0x428a2f98,0x71374491,
0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,
0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
0xe49b69c1,0xefbe4786,0xfc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,
0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,
0x6ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,
0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,
0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,
0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,
0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function 
sha256(n)local o=#n local p=math.ceil((o+9)/64)*64 local q=buffer.create(p)
buffer.writestring(q,0,n)k(q,o,128)i(q,p-4,bit32.byteswap(o*8%4294967296))i(q,p-
8,bit32.byteswap(math.floor(o/536870912)))local r,s,t,u,v,w,x,y=0x6a09e667,
0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19
local z=table.create(64,0)for A=0,p-1,64 do for B=1,16 do z[B]=bit32.byteswap(h(
q,A+B*4-4))end for B=17,64 do local C,D=z[B-15],z[B-2]z[B]=(z[B-16]+c(e(C,7),e(C
,18),f(C,3))+z[B-7]+c(e(D,17),e(D,19),f(D,10)))%4294967296 end local B,C,D,E,F,G
,H,I=r,s,t,u,v,w,x,y for J=1,64 do local K=I+c(e(F,6),e(F,11),e(F,25))+c(a(F,G),
a(bit32.bnot(F),H))+m[J]+z[J]local L=c(e(B,2),e(B,13),e(B,22))+c(a(B,C),a(B,D),
a(C,D))I,H,G,F,E,D,C,B=H,G,F,(E+K)%4294967296,D,C,B,(K+L)%4294967296 end r,s,t,u
=(r+B)%4294967296,(s+C)%4294967296,(t+D)%4294967296,(u+E)%4294967296 v,w,x,y=(v+
F)%4294967296,(w+G)%4294967296,(x+H)%4294967296,(y+I)%4294967296 end return
string.pack('>I4I4I4I4I4I4I4I4',r,s,t,u,v,w,x,y)end local function hex(n)return(
n:gsub('.',function(o)return string.format('%02x',o:byte())end))end local 
function unhex(n)return(n:gsub('%x%x',function(o)return string.char(tonumber(o,
16))end))end local function chacha(n,o,p,q)local r={string.unpack(
'<I4I4I4I4I4I4I4I4',p)}local s,t,u=string.unpack('<I4I4I4',q)local v,w,x,y,z,A,B
,C=r[1],r[2],r[3],r[4],r[5],r[6],r[7],r[8]local D=buffer.create(64)local E=
4294967296 for F=0,o-1,64 do local G=F/64+1 local H,I,J,K,L,M,N,O=0x61707865,
0x3320646e,0x79622d32,0x6b206574,v,w,x,y local P,Q,R,S,T,U,V,W=z,A,B,C,G,s,t,u
for X=1,10 do H=a(H+L)T=d(c(T,H),16)P=a(P+T)L=d(c(L,P),12)H=a(H+L)T=d(c(T,H),8)P
=a(P+T)L=d(c(L,P),7)I=a(I+M)U=d(c(U,I),16)Q=a(Q+U)M=d(c(M,Q),12)I=a(I+M)U=d(c(U,
I),8)Q=a(Q+U)M=d(c(M,Q),7)J=a(J+N)V=d(c(V,J),16)R=a(R+V)N=d(c(N,R),12)J=a(J+N)V=
d(c(V,J),8)R=a(R+V)N=d(c(N,R),7)K=a(K+O)W=d(c(W,K),16)S=a(S+W)O=d(c(O,S),12)K=a(
K+O)W=d(c(W,K),8)S=a(S+W)O=d(c(O,S),7)H=a(H+M)W=d(c(W,H),16)R=a(R+W)M=d(c(M,R),
12)H=a(H+M)W=d(c(W,H),8)R=a(R+W)M=d(c(M,R),7)I=a(I+N)T=d(c(T,I),16)S=a(S+T)N=d(
c(N,S),12)I=a(I+N)T=d(c(T,I),8)S=a(S+T)N=d(c(N,S),7)J=a(J+O)U=d(c(U,J),16)P=a(P+
U)O=d(c(O,P),12)J=a(J+O)U=d(c(U,J),8)P=a(P+U)O=d(c(O,P),7)K=a(K+L)V=d(c(V,K),16)
Q=a(Q+V)L=d(c(L,Q),12)K=a(K+L)V=d(c(V,K),8)Q=a(Q+V)L=d(c(L,Q),7)end local X=o-F
local Y,Z=n,F if X<64 then buffer.fill(D,0,0,64)buffer.copy(D,0,n,F,X)Y,Z=D,0
end i(Y,Z,c(h(Y,Z),(H+0x61707865)%E))i(Y,Z+4,c(h(Y,Z+4),(I+0x3320646e)%E))i(Y,Z+
8,c(h(Y,Z+8),(J+0x79622d32)%E))i(Y,Z+12,c(h(Y,Z+12),(K+0x6b206574)%E))i(Y,Z+16,
c(h(Y,Z+16),(L+v)%E))i(Y,Z+20,c(h(Y,Z+20),(M+w)%E))i(Y,Z+24,c(h(Y,Z+24),(N+x)%E)
)i(Y,Z+28,c(h(Y,Z+28),(O+y)%E))i(Y,Z+32,c(h(Y,Z+32),(P+z)%E))i(Y,Z+36,c(h(Y,Z+36
),(Q+A)%E))i(Y,Z+40,c(h(Y,Z+40),(R+B)%E))i(Y,Z+44,c(h(Y,Z+44),(S+C)%E))i(Y,Z+48,
c(h(Y,Z+48),(T+G)%E))i(Y,Z+52,c(h(Y,Z+52),(U+s)%E))i(Y,Z+56,c(h(Y,Z+56),(V+t)%E)
)i(Y,Z+60,c(h(Y,Z+60),(W+u)%E))if X<64 then buffer.copy(n,F,D,0,X)end if F%16384
==0 then breathe()end end return n end local n=table.create(256,0)do local o=
[[0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+,./:;<=>?@^_|~]]
for p=1,85 do n[o:byte(p)]=p-1 end end local function un85(o)local p=#o local q=
math.floor(p/5)local r=p-q*5 local s=buffer.create(q*4+4)local t,u,v=n,string.
byte,0 for w=1,q*5,5 do local x,y,z,A,B=u(o,w,w+4)i(s,v,bit32.byteswap((((t[x]*
85+t[y])*85+t[z])*85+t[A])*85+t[B]))v+=4 if v%65536==0 then breathe()end end
local w=q*4 if r>0 then local x={u(o,q*5+1,p)}local y=0 for z=1,5 do y=y*85+(x[z
]and t[x[z] ]or 84)end local z=string.pack('>I4',y%4294967296):sub(1,r-1)buffer.
writestring(s,w,z)w+=r-1 end return s,w end local function inflate(o,p,q)local r
=buffer.create(q)local s,t,u,v=0,0,0,0 local function need(w)while u<w do t+=(s<
p and j(o,s)or 0)*2^u s+=1 u+=8 end local x=t%2^w t=(t-x)/2^w u-=w return x end
local w=10 local function tree(x,y)local z,A,B={},{},{}for C=0,15 do z[C]=0 end
for C=0,y-1 do z[x[C] ]+=1 end z[0]=0 local C,D=0,0 for E=1,15 do C=(C+z[E-1])*2
A[E],B[E]=C,D D+=z[E]end local E,F,G=table.clone(B),{},table.create(2^w,0)for H=
0,y-1 do local I=x[H]if I>0 then local J=E[I]F[J],E[I]=H,J+1 if I<=w then local
K,L=A[I]+J-B[I],0 for M=1,I do L=L*2+K%2 K=math.floor(K/2)end for M=L,2^w-1,2^I
do G[M+1]=H*16+I end end end end return{G,z,A,B,F}end local x={3,4,5,6,7,8,9,10,
11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258}local y={0,
0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0}local z={1,2,3,4,5,7,9,
13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,
12289,16385,24577}local A={0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,
11,12,12,13,13}local function read(B)while u<15 do t+=(s<p and j(o,s)or 0)*2^u s
+=1 u+=8 end local C=B[1][t%1024+1]if C>0 then local D=C%16 t=math.floor(t/2^D)u
-=D return(C-D)/16 end local D,E,F,G=0,B[2],B[3],B[4]for H=1,15 do local I=t%2 t
=(t-I)/2 u-=1 D=D*2+I if D-F[H]<E[H]then return B[5][G[H]+D-F[H] ]end end error(
'\u{431}\u{438}\u{442}\u{44b}\u{439} \u{444}\u{430}\u{439}\u{43b}')end local B,C
repeat local D,E=need(1),need(2)if E==0 then need(u%8)s-=u/8 t,u=0,0 local F=j(o
,s)+j(o,s+1)*256 s+=4 buffer.copy(r,v,o,s,F)s+=F v+=F else local F,G if E==1
then if not B then local H,I={},{}for J=0,287 do H[J]=J<144 and 8 or J<256 and 9
or J<280 and 7 or 8 end for J=0,29 do I[J]=5 end B,C=tree(H,288),tree(I,30)end F
,G=B,C elseif E==2 then local H,I,J=need(5)+257,need(5)+1,need(4)+4 local K={16,
17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15}local L={}for M=0,18 do L[M]=0 end
for M=1,J do L[K[M] ]=need(3)end local M=tree(L,19)local N,O={},0 while O<H+I do
local P=read(M)if P<16 then N[O]=P O+=1 else local Q,R=0,0 if P==16 then Q,R=N[O
-1],3+need(2)elseif P==17 then R=3+need(3)else R=11+need(7)end for S=1,R do N[O]
=Q O+=1 end end end local P={}for Q=0,I-1 do P[Q]=N[H+Q]end F,G=tree(N,H),tree(P
,I)else error('\u{431}\u{438}\u{442}\u{44b}\u{439} \u{444}\u{430}\u{439}\u{43b}'
)end local H=F[1]while true do while u<15 do t+=(s<p and j(o,s)or 0)*2^u s+=1 u
+=8 end local I=H[t%1024+1]local J if I>0 then local K=I%16 t=math.floor(t/2^K)u
-=K J=(I-K)/16 else J=read(F)end if J<256 then k(r,v,J)v+=1 elseif J==256 then
break else J-=256 local K=x[J]+(y[J]>0 and need(y[J])or 0)local L=read(G)+1
local M=z[L]+(A[L]>0 and need(A[L])or 0)if M>=K then buffer.copy(r,v,r,v-M,K)v+=
K else for N=1,K do k(r,v,j(r,v-M))v+=1 end end end if v%4096<4 then breathe()
end end end until D==1 return r,v end local o,p=
'https://raw.githubusercontent.com/tggglrtlk/Eyevent/pro/',
[[loadstring(game:HttpGet("https://raw.githubusercontent.com/tggglrtlk/Eyevent/pro/run.lua"))()]]
local q='Eyevent'local r=type(getgenv)=='function'and getgenv()or _G if r.
EYEVENT_BUSY and os.clock()-r.EYEVENT_BUSY<40 then return end r.EYEVENT_BUSY=os.
clock()local s,t,u=game:GetService('Players'),game:GetService('TweenService'),
game:GetService('UserInputService')local v=game:GetService('HttpService')if not
game:IsLoaded()then game.Loaded:Wait()end local w=s.LocalPlayer while not w do
task.wait()w=s.LocalPlayer end local x=false pcall(function()local y=game:
GetService('LocalizationService').RobloxLocaleId:lower()x=not(y:find('ru')or y:
find('uk'))end)local function say(y,z)return x and z or y end local y=type(
readfile)=='function'and type(writefile)=='function'and type(isfile)=='function'
local z=y and(type(getcustomasset)=='function'or type(getsynasset)=='function')
local function read(A)if not y then return nil end local B,C=pcall(function()
return isfile(q..'/'..A)and readfile(q..'/'..A)or nil end)return B and C or nil
end local function save(A,B)if y then pcall(function()if type(isfolder)==
'function'and type(makefolder)=='function'and not isfolder(q)then makefolder(q)
end writefile(q..'/'..A,B)end)end end local function wipe(A)if type(delfile)==
'function'then pcall(delfile,q..'/'..A)end end local function list(A)local B={}
if type(listfiles)=='function'then pcall(function()for C,D in ipairs(listfiles(A
))do B[#B+1]=D:match('([^/\\]+)$')or D end end)end return B end local A,B,C=
Color3.fromRGB(13,14,22),Color3.fromRGB(240,243,255),Color3.fromRGB(150,157,184)
local D,E,F=Color3.fromRGB(122,92,255),Color3.fromRGB(70,200,255),Color3.
fromRGB(255,104,120)local function mk(G,H,I)local J=Instance.new(G)for K,L in
pairs(H)do J[K]=L end J.Parent=I return J end local function round(G,H)mk(
'UICorner',{CornerRadius=UDim.new(0,H)},G)return G end local function glow(G)
return mk('UIGradient',{Color=ColorSequence.new(D,E)},G)end local function move(
G,H,I)local J=t:Create(G,TweenInfo.new(H,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),I)J:Play()return J end local G,H,I,J,K,L,M pcall(function()
local N=type(gethui)=='function'and gethui()or game:GetService('CoreGui')for O,P
in ipairs(N:GetChildren())do if P.Name=='EyeventLoader'then P:Destroy()end end G
=mk('ScreenGui',{Name='EyeventLoader',IgnoreGuiInset=true,ResetOnSpawn=false,
DisplayOrder=1000,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},N)end)if not G or
not G.Parent then G=mk('ScreenGui',{Name='EyeventLoader',IgnoreGuiInset=true,
ResetOnSpawn=false,DisplayOrder=1000},w:WaitForChild('PlayerGui'))end local N={
AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-44),Size=UDim2.
fromOffset(340,66)}local O={AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.
fromScale(0.5,0.42),Size=UDim2.fromOffset(372,226)}H=round(mk('Frame',{
BackgroundColor3=A,BackgroundTransparency=0.06,BorderSizePixel=0,
ClipsDescendants=true,AnchorPoint=N.AnchorPoint,Position=UDim2.new(0.5,0,1,90),
Size=N.Size},G),18)glow(mk('UIStroke',{Thickness=1.6,Color=Color3.new(1,1,1),
Transparency=0.25},H))local P=mk('UIScale',{},H)I=mk('TextLabel',{
BackgroundTransparency=1,Position=UDim2.fromOffset(18,10),Size=UDim2.fromOffset(
92,22),Font=Enum.Font.GothamBlack,TextSize=17,TextColor3=B,TextXAlignment=Enum.
TextXAlignment.Left,Text='Eyevent'},H)J=round(mk('TextLabel',{BackgroundColor3=
Color3.new(1,1,1),BorderSizePixel=0,Position=UDim2.fromOffset(94,13),Size=UDim2.
fromOffset(38,17),Font=Enum.Font.GothamBlack,TextSize=11,TextColor3=A,Text='PRO'
},H),8)glow(J)K=mk('TextLabel',{BackgroundTransparency=1,Position=UDim2.
fromOffset(18,31),Size=UDim2.new(1,-36,0,18),Font=Enum.Font.GothamMedium,
TextSize=13,TextColor3=C,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=
true,TextYAlignment=Enum.TextYAlignment.Top,Text=''},H)L=round(mk('Frame',{
BackgroundColor3=Color3.fromRGB(38,41,58),BorderSizePixel=0,AnchorPoint=Vector2.
new(0,1),Position=UDim2.new(0,18,1,-10),Size=UDim2.new(1,-36,0,4)},H),2)M=round(
mk('Frame',{BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Size=UDim2.
fromScale(0,1)},L),2)glow(M)local function fit()local Q=workspace.CurrentCamera
local R=Q and Q.ViewportSize or Vector2.new(1280,720)P.Scale=math.clamp(math.
min((R.X-24)/372,(R.Y-24)/300),0.6,R.Y>1000 and 1.3 or 1)end pcall(fit)move(H,
0.5,{Position=N.Position})local function show(Q,R,S)K.Text,K.TextColor3=Q,S or C
if R then move(M,0.6,{Size=UDim2.fromScale(R,1)})end task.wait()end local 
function close(Q)r.EYEVENT_BUSY=nil task.delay(Q or 0,function()move(H,0.4,{
Position=UDim2.new(0.5,0,1,90)})task.wait(0.45)G:Destroy()end)end local function 
fail(Q)show(Q,nil,F)move(H,0.3,{Size=UDim2.fromOffset(340,84)})warn('Eyevent: '
..Q)close(10)end local function get(Q,R,S)local T=type(request)=='function'and
request or type(http_request)=='function'and http_request or type(syn)=='table'
and syn.request for U=1,S or 3 do local V,W=pcall(function()return game:HttpGet(
Q)end)if V and type(W)=='string'and R(W)then return W end if T then local X,Y=
pcall(T,{Url=Q,Method='GET'})if X and type(Y)=='table'and type(Y.Body)=='string'
and R(Y.Body)then return Y.Body end end task.wait(U*0.7)end return nil end local 
function json(Q)local R,S=pcall(function()return v:JSONDecode(Q)end)return R and
type(S)=='table'and type(S.keys)=='table'and type(S.code)=='table'and S or nil
end if type(buffer)~='table'then return fail(say(
'\u{42d}\u{442}\u{43e}\u{442} \u{44d}\u{43a}\u{437}\u{435}\u{43a}\u{443}\u{442}\u{43e}\u{440} \u{441}\u{43b}\u{438}\u{448}\u{43a}\u{43e}\u{43c} \u{441}\u{442}\u{430}\u{440}\u{44b}\u{439}, \u{43e}\u{431}\u{43d}\u{43e}\u{432}\u{438} \u{435}\u{433}\u{43e}'
,'This executor is too old, please update it'))end show(say(
'\u{421}\u{432}\u{44f}\u{437}\u{44b}\u{432}\u{430}\u{44e}\u{441}\u{44c} \u{441} \u{441}\u{435}\u{440}\u{432}\u{435}\u{440}\u{43e}\u{43c}...'
,'Connecting...'),0.06)local Q=get(o..'pro.json?t='..math.floor(os.time()/30),
json,3)if Q then save('pro.json',Q)else Q=read('pro.json')end local R=Q and
json(Q)if not R then return fail(say(
'GitHub \u{43d}\u{435} \u{43e}\u{442}\u{432}\u{435}\u{447}\u{430}\u{435}\u{442}. \u{41f}\u{440}\u{43e}\u{432}\u{435}\u{440}\u{44c} \u{438}\u{43d}\u{442}\u{435}\u{440}\u{43d}\u{435}\u{442} \u{438} \u{437}\u{430}\u{43f}\u{443}\u{441}\u{442}\u{438} \u{435}\u{449}\u{451} \u{440}\u{430}\u{437}'
,'GitHub does not answer. Check your internet and try again'))end local function 
plain(S)S=tostring(S or''):upper():gsub('[^%w]',''):gsub('O','0'):gsub('[IL]',
'1')return(S:gsub('^EYE',''))end local function now()local S,T=pcall(function()
return workspace:GetServerTimeNow()end)return S and type(T)=='number'and T>1.7e9
and T or os.time()end local function open(S)local T=plain(S)if#T~=20 then return
nil,say(
'\u{412} \u{43a}\u{43b}\u{44e}\u{447}\u{435} 20 \u{437}\u{43d}\u{430}\u{43a}\u{43e}\u{432} \u{43f}\u{43e}\u{441}\u{43b}\u{435} EYE. \u{41f}\u{440}\u{43e}\u{432}\u{435}\u{440}\u{44c}, \u{432}\u{441}\u{451} \u{43b}\u{438} \u{432}\u{441}\u{442}\u{430}\u{432}\u{438}\u{43b}\u{43e}\u{441}\u{44c}'
,[[A key has 20 characters after EYE. Check that it is complete]])end local U=
false local V=hex(sha256('c|'..T..'|'..R.salt)):sub(1,16)for W,X in ipairs(R.
keys)do if X[1]==V then U=true for Y,Z in ipairs({w.Name:lower(),'*'})do local _
=T..'|'..Z..'|'..R.salt if hex(sha256('f|'.._)):sub(1,16)==X[2]then local aa=
unhex(X[3])local ab=buffer.fromstring(aa)chacha(ab,#aa,sha256('k|'.._),('\0'):
rep(12))local ac=buffer.tostring(ab)local ad=string.unpack('<I4',ac,33)if ad>0
and now()>ad then return nil,say(
'\u{421}\u{440}\u{43e}\u{43a} \u{44d}\u{442}\u{43e}\u{433}\u{43e} \u{43a}\u{43b}\u{44e}\u{447}\u{430} \u{432}\u{44b}\u{448}\u{435}\u{43b}'
,'This key has expired')end return ac:sub(1,32),ad end end end end if U then
return nil,say(
'\u{42d}\u{442}\u{43e}\u{442} \u{43a}\u{43b}\u{44e}\u{447} \u{43d}\u{430} \u{434}\u{440}\u{443}\u{433}\u{43e}\u{439} \u{43d}\u{438}\u{43a}. \u{422}\u{432}\u{43e}\u{439} \u{43d}\u{438}\u{43a}: '
,'This key is for another name. Your name: ')..w.Name end return nil,say(
'\u{422}\u{430}\u{43a}\u{43e}\u{433}\u{43e} \u{43a}\u{43b}\u{44e}\u{447}\u{430} \u{43d}\u{435}\u{442}. \u{41f}\u{440}\u{43e}\u{432}\u{435}\u{440}\u{44c} \u{431}\u{443}\u{43a}\u{432}\u{44b} \u{438} \u{446}\u{438}\u{444}\u{440}\u{44b}'
,'There is no such key. Check the letters and digits')end local aa=type(r.
EYEVENT_KEY)=='string'and r.EYEVENT_KEY or nil local ab=aa or read('key.txt')
local ac,ad if ab then show(say(
'\u{41f}\u{440}\u{43e}\u{432}\u{435}\u{440}\u{44f}\u{44e} \u{43a}\u{43b}\u{44e}\u{447}...'
,'Checking the key...'),0.12)ac,ad=open(ab)end if not ac then local S=ab and ad
or nil L.Visible=false I.Position,J.Position=UDim2.fromOffset(22,20),UDim2.
fromOffset(112,23)I.TextSize,I.Size=20,UDim2.fromOffset(100,24)K.Position,K.Size
=UDim2.fromOffset(22,50),UDim2.new(1,-44,0,36)H.AnchorPoint=O.AnchorPoint H.
Position,H.Size=UDim2.fromScale(0.5,0.5),O.Size move(H,0.45,{Position=O.Position
})local T=say(
'\u{412}\u{441}\u{442}\u{430}\u{432}\u{44c} \u{43a}\u{43b}\u{44e}\u{447}. \u{42d}\u{442}\u{43e} \u{43e}\u{434}\u{438}\u{43d} \u{440}\u{430}\u{437}: \u{434}\u{430}\u{43b}\u{44c}\u{448}\u{435} \u{441}\u{43a}\u{440}\u{438}\u{43f}\u{442} \u{43e}\u{442}\u{43a}\u{440}\u{44b}\u{432}\u{430}\u{435}\u{442}\u{441}\u{44f} \u{441}\u{430}\u{43c}'
,[[Paste your key. Only once: next time the script opens by itself]])show(S or T
,nil,S and F or C)local U=round(mk('Frame',{BackgroundColor3=Color3.fromRGB(25,
27,41),BorderSizePixel=0,Position=UDim2.fromOffset(22,96),Size=UDim2.new(1,-44,0
,46)},H),12)local V=mk('UIStroke',{Thickness=1.4,Color=Color3.fromRGB(64,69,98)}
,U)local W=type(getclipboard)=='function'and getclipboard or type(fromclipboard)
=='function'and fromclipboard or nil local X=mk('TextBox',{
BackgroundTransparency=1,Position=UDim2.fromOffset(14,0),Size=UDim2.new(1,W and-
100 or-28,1,0),Font=Enum.Font.GothamMedium,TextSize=14,TextColor3=B,
PlaceholderText='EYE-XXXXX-XXXXX-XXXXX-XXXXX',PlaceholderColor3=Color3.fromRGB(
92,98,126),Text='',ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.
Left,ClipsDescendants=true},U)if W then local Y=round(mk('TextButton',{
BackgroundColor3=Color3.fromRGB(46,50,74),BorderSizePixel=0,AnchorPoint=Vector2.
new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(80,30),Font=Enum
.Font.GothamBold,TextSize=12,TextColor3=B,Text=say(
'\u{412}\u{441}\u{442}\u{430}\u{432}\u{438}\u{442}\u{44c}','Paste')},U),9)Y.
Activated:Connect(function()local Z,_=pcall(W)if Z and type(_)=='string'then X.
Text=_:sub(1,60)end end)end local Y=round(mk('TextButton',{BackgroundColor3=
Color3.new(1,1,1),BorderSizePixel=0,Position=UDim2.fromOffset(22,156),Size=UDim2
.new(1,-44,0,46),Font=Enum.Font.GothamBlack,TextSize=15,TextColor3=A,
AutoButtonColor=true,Text=say(
'\u{41e}\u{442}\u{43a}\u{440}\u{44b}\u{442}\u{44c}','Open')},H),12)glow(Y)local
Z=mk('TextButton',{BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-12,0,12),Size=UDim2.fromOffset(34,34),Font=Enum.Font.
GothamBold,TextSize=18,TextColor3=C,Text='\u{d7}'},H)local _,ae=false,false X.
Focused:Connect(function()V.Color=D if u.TouchEnabled then move(H,0.3,{Position=
UDim2.new(0.5,0,0,125*P.Scale)})end end)local function try()if ae or _ or ac
then return end ae=true local af,ag=open(X.Text)if af then ac,ad,ab=af,ag,X.Text
else V.Color=F show(ag,nil,F)for ah=1,4 do move(H,0.06,{Position=O.Position+
UDim2.fromOffset(ah%2==0 and 9 or-9,0)})task.wait(0.06)end move(H,0.15,{Position
=O.Position})end ae=false end Y.Activated:Connect(try)X.FocusLost:Connect(
function(af)V.Color=Color3.fromRGB(64,69,98)move(H,0.3,{Position=O.Position})if
af then try()end end)Z.Activated:Connect(function()_=true end)while not ac and
not _ do r.EYEVENT_BUSY=os.clock()task.wait(0.1)end if _ then return close()end
U:Destroy()Y:Destroy()Z:Destroy()I.Position,J.Position=UDim2.fromOffset(18,10),
UDim2.fromOffset(94,13)I.TextSize,I.Size=17,UDim2.fromOffset(92,22)K.Position,K.
Size=UDim2.fromOffset(18,31),UDim2.new(1,-36,0,18)L.Visible=true H.AnchorPoint,H
.Size=N.AnchorPoint,N.Size H.Position=UDim2.new(0.5,0,0.5,60)move(H,0.5,{
Position=N.Position})end save('key.txt','EYE-'..plain(ab):gsub('(.....)','%1-'):
sub(1,23))local ae=R.code local function whole(af)return#af==ae.size end local
af=read(ae.file)if not af or not whole(af)then show(say(
'\u{421}\u{43a}\u{430}\u{447}\u{438}\u{432}\u{430}\u{44e} Pro '..R.v..'...',
'Downloading Pro '..R.v..'...'),0.3)af=get(o..ae.file,whole,4)if not af then
return fail(say(
'\u{421}\u{43a}\u{440}\u{438}\u{43f}\u{442} \u{43d}\u{435} \u{434}\u{43e}\u{43a}\u{430}\u{447}\u{430}\u{43b}\u{441}\u{44f}. \u{417}\u{430}\u{43f}\u{443}\u{441}\u{442}\u{438} \u{435}\u{449}\u{451} \u{440}\u{430}\u{437}'
,'The script was not fully downloaded. Run it again'))end for ag,ah in ipairs(
list(q))do if ah:match('^code_%w+%.txt$')and ah~=ae.file then wipe(ah)end end
save(ae.file,af)end show(say(
'\u{41e}\u{442}\u{43a}\u{440}\u{44b}\u{432}\u{430}\u{44e} \u{442}\u{432}\u{43e}\u{438}\u{43c} \u{43a}\u{43b}\u{44e}\u{447}\u{43e}\u{43c}...'
,'Opening with your key...'),0.45)local ag local ah=pcall(function()local ah,S=
un85(af)af=nil chacha(ah,S,ac,sha256(R.salt):sub(1,12))local T,U=inflate(ah,S,ae
.len)ag=U==ae.len and buffer.tostring(T)or nil end)if not ah or not ag or hex(
sha256(ag:sub(1,20000)..ag:sub(-20000))):sub(1,16)~=ae.sum then wipe(ae.file)
return fail(say(
'\u{424}\u{430}\u{439}\u{43b} \u{441}\u{43a}\u{440}\u{438}\u{43f}\u{442}\u{430} \u{438}\u{441}\u{43f}\u{43e}\u{440}\u{447}\u{435}\u{43d}. \u{417}\u{430}\u{43f}\u{443}\u{441}\u{442}\u{438} \u{435}\u{449}\u{451} \u{440}\u{430}\u{437}, \u{43e}\u{43d} \u{441}\u{43a}\u{430}\u{447}\u{430}\u{435}\u{442}\u{441}\u{44f} \u{437}\u{430}\u{43d}\u{43e}\u{432}\u{43e}'
,[[The script file is damaged. Run it again to download a new copy]]))end local
S='EYEVENT PICTURES END'local function sound(T,U)return type(T)=='string'and#T>U
.size*0.97 and T:sub(-300):find(S,1,true)~=nil end local function unpackFile(T)
local U=read(T.save)if not sound(U,T)then wipe(T.save)return nil end local V=
loadstring(U,'='..T.save)return V and V()or nil end local T={}for U,V in ipairs(
R.base)do T[#T+1]=V end for U,V in ipairs(R.art)do T[#T+1]=V end if z then local
U=read('pro_art.txt')or''local V,W,X={},{},false for Y,Z in U:gmatch(
'(%S+) (%S+)')do W[Y]=Z end for Y,Z in pairs(R.marks)do V[#V+1]=Y..' '..Z if W[Y
]~=Z then W[Y],X=false,true end end if X then for Y,Z in ipairs(list(q..'/cache'
))do local _=Z:match('^p18_([%w_]+)%.%w+$')while _ and _~=''do if W[_]==false
then wipe('cache/'..Z)break end _=_:match('^(.+)_[^_]*$')end end save(
'pro_art.txt',table.concat(V,'\n'))end local Y=false for Z,_ in ipairs(T)do
local ai=false pcall(function()ai=isfile(q..'/'.._.save)end)if not ai then show(
say(
'\u{41f}\u{435}\u{440}\u{432}\u{44b}\u{439} \u{437}\u{430}\u{43f}\u{443}\u{441}\u{43a}, \u{43a}\u{430}\u{440}\u{442}\u{438}\u{43d}\u{43a}\u{438}: '
..Z..' \u{438}\u{437} '..#T..' ('..math.ceil(_.size/1048576)..' \u{41c}\u{411})'
,'First run, pictures: '..Z..' of '..#T..' ('..math.ceil(_.size/1048576)..' MB)'
),0.5+0.45*Z/#T)local aj=get(_.url,function(aj)return sound(aj,_)end,Y and 1 or
3)if aj then local ak=_.save:match('^(.-)_%w+%.lua$')for al,am in ipairs(list(q)
)do if am:match('^(.-)_%w+%.lua$')==ak then wipe(am)end end save(_.save,aj)else
Y=true end end end end local ai={}local function art(aj)if not R.marks[aj]then
return nil end local ak=R.where[aj]if ai[ak]==nil then ai[ak]=unpackFile(R.art[
ak])or false task.delay(90,function()ai[ak]=nil end)end return ai[ak]and ai[ak][
aj]or nil end for aj,ak in ipairs(R.base)do local al r[ak.get]=function()al=nil
return setmetatable({},{__index=function(am,U)local V=art(U)if V then return V
end if al==nil then al=unpackFile(ak)or false task.delay(90,function()al=nil end
)end return al and al[U]or nil end})end end r.EYEVENT_LINE,r.EYEVENT_EDITION=p,
'Pro '..R.v show(say(
'\u{417}\u{430}\u{43f}\u{443}\u{441}\u{43a}\u{430}\u{44e}...','Starting...'),1)
local aj,ak=loadstring(ag,'=EyeventPro')ag=nil if not aj then return fail(say(
'\u{421}\u{43a}\u{440}\u{438}\u{43f}\u{442} \u{43d}\u{435} \u{437}\u{430}\u{43f}\u{443}\u{441}\u{442}\u{438}\u{43b}\u{441}\u{44f}: '
,'The script did not start: ')..tostring(ak):sub(1,90))end if ad and ad>0 then
local al=math.max(0,ad-now())show(al>86400 and say(
'\u{41a}\u{43b}\u{44e}\u{447} \u{440}\u{430}\u{431}\u{43e}\u{442}\u{430}\u{435}\u{442} \u{435}\u{449}\u{451} \u{434}\u{43d}\u{435}\u{439}: '
,'Days left: ')..math.floor(al/86400)or say(
'\u{41a}\u{43b}\u{44e}\u{447} \u{440}\u{430}\u{431}\u{43e}\u{442}\u{430}\u{435}\u{442} \u{435}\u{449}\u{451} \u{447}\u{430}\u{441}\u{43e}\u{432}: '
,'Hours left: ')..math.ceil(al/3600),1)close(2.5)else close(0.2)end return aj()