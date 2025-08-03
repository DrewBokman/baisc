-- Admin Service
-- DrewBokman
-- March 13, 2021

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

local AdminService = Knit.CreateService {
	Name = "AdminService",
	Client = {}
}

local CmdrObj = Knit.ServerPackages.Cmdr

local utility = Knit.ServerPackages:WaitForChild("_Index"):FindFirstChild("cmdr",true).BuiltInCommands.Utility
utility.var:Destroy()
utility.varServer:Destroy()

local Cmdr = require(CmdrObj)

Cmdr:RegisterDefaultCommands()
Cmdr:RegisterHooksIn(script.Hooks)
Cmdr:RegisterCommandsIn(script.Commands)
Cmdr:RegisterTypesIn(script.Types)

function AdminService:KnitStart()
	
end

function AdminService:KnitInit()

end

return AdminService