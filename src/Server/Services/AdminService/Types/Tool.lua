local Tools = game:GetService("ReplicatedStorage")--:WaitForChild("Assets"):WaitForChild("Tools") -- when we got tools

local Cmdr = game.ReplicatedStorage:WaitForChild("CmdrClient")
local Util = require(Cmdr:WaitForChild("Shared"):WaitForChild("Util"))

local toolType = {
	Transform = function (text)
		local findTool = Util.MakeFuzzyFinder(Tools:GetChildren())

		return findTool(text)
	end;

	Validate = function (tools)
		return #tools > 0, "No tool with that name could be found."
	end;

	Autocomplete = function (tools)
		return Util.GetNames(tools)
	end;

	Parse = function (tools)
		return tools[1];
	end;
}

return function (cmdr)
	cmdr:RegisterType("tool", toolType)
	cmdr:RegisterType("tools", Util.MakeListableType(toolType))
end