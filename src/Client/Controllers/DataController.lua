local ReplicatedStorage = game:GetService('ReplicatedStorage')

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

local DataController = Knit.CreateController {
    Name = "DataController",
    ReplicaProfiles = {}
}

local ReplicaController = require(ReplicatedStorage.Source.Packages.ReplicaService)

function DataController:KnitStart()
    ReplicaController.RequestData()
end


function DataController:KnitInit()
    ReplicaController.ReplicaOfClassCreated("PlayerProfile", function(replica)
        self.ReplicaProfiles[replica.Tags.Player] = replica
    end)
end


return DataController