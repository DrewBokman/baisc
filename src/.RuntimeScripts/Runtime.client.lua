local start = tick()

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Version = ReplicatedStorage:WaitForChild("Version").Value

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

Knit.Packages = ReplicatedStorage.Source.Packages
Knit.Modules = ReplicatedStorage.Source.Client.Modules
Knit.Shared = ReplicatedStorage.Source
Knit.Controllers = {}

for _,v in ipairs(ReplicatedStorage.Source.Client.Controllers:GetDescendants()) do
    if v:IsA("ModuleScript") and v.Name:match("Controller$") then
        if Version == "DEVELOPMENT" then
            print("Loading : " .. v.Name)
        end
        Knit.Controllers[v.Name] = require(v)
    end
end


Knit.Start():andThen(function()
    print("Knit started in " .. tick() - start .. " seconds")
end):catch(warn)