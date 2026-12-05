-- SpiffBoy (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"OptionScreens/MainOptions"
require"SpiffBoy/Core/Core"
require"SpiffBoy/Core/KeyBinds"

local b=SpiffBoy.KeyBinds

local function d(id)
for c,a in ipairs(keyBinding)do
if a.value==id then
return a
end
end
error("SpiffBoy key bind missing from the key binding table: "..id)
end

local function e()
local f=getCore()
for h,g in ipairs(b.ORDER)do
local a=b.BINDS[g]
if a.movement then
local c=f:getKey(a.movement)
d(a.id).key=c
if SpiffBoy.isDevBuild()then
SpiffBoy.log("key "..a.id.." defaults to "..a.movement..": "..tostring(c))
end
end
end
end

local a=MainOptions.loadKeys

MainOptions.loadKeys=function(...)
a(...)
e()
return a(...)
end

Events.OnGameStart.Add(MainOptions.loadKeys)
