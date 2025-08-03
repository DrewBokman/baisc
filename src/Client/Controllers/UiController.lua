-------------------------------------
-- Services
-------------------------------------

local ReplicatedStorage = game:GetService('ReplicatedStorage')
local RunService = game:GetService("RunService")

-------------------------------------
-- Dependencies
-------------------------------------

local Knit = require(ReplicatedStorage.Source.Packages.Knit)
local Janitor = require(Knit.Packages.Janitor)
local Cmdr = require(ReplicatedStorage:WaitForChild("CmdrClient"))

-------------------------------------
-- Defines
-------------------------------------

local UiController = Knit.CreateController {
    Name = "UiController"
}
Cmdr:SetActivationKeys({ Enum.KeyCode.F2 })
pcall(function() Cmdr:SetPlaceName(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name) end)

-------------------------------------
-- Methods
-------------------------------------

function UiController:KnitStart()
    
end


function UiController:KnitInit()
    
end

return UiController
