-- SpiffBoy (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"SpiffBoy/Core/Core"

SpiffBoy.Storage=SpiffBoy.Storage or{}
local a=SpiffBoy.Storage

function a.writer(name)
return getModStorage():writer(name)
end

function a.reader(name)
return getModStorage():reader(name)
end
