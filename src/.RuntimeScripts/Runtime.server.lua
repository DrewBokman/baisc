local start = tick()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Version = ReplicatedStorage:WaitForChild("Version").Value

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

Knit.Packages = ReplicatedStorage.Source.Packages
Knit.ServerPackages = ServerStorage.Source.ServerPackages
Knit.Modules = ServerStorage.Source.Modules
Knit.Shared = ReplicatedStorage.Source
Knit.Services = {}

for _,v in ipairs(ServerStorage.Source.Services:GetDescendants()) do
    if v:IsA("ModuleScript") and v.Name:match("Service$") then
        if Version == "DEVELOPMENT" then
            print("Loading : " .. v.Name)
        end
        Knit.Services[v.Name] = require(v)
    end
end

Knit.Start():andThen(function()
    print("Knit started in " .. tick() - start .. " seconds")
end):catch(warn)