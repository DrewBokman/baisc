local DebugMode = true

local Module = DebugMode and game.ServerStorage:FindFirstChild("MainModule") or 0--to make

require(Module)()