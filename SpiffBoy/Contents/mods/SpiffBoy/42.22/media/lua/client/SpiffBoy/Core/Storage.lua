-- SpiffBoy (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"SpiffBoy/Core/Core"

SpiffBoy.Storage=SpiffBoy.Storage or{}
local a=SpiffBoy.Storage

function a.writer(name)
return getFileWriter(name,true,false)
end

function a.reader(name)
return getFileReader(name,false)
end
