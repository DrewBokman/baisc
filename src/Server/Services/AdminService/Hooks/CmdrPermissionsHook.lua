local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService('ReplicatedStorage')

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

local Janitor = require(Knit.Packages.Janitor)

local Janitors = {}

return function (registry)
	registry:RegisterHook("BeforeRun", function(context)
		if (context.Group == "DefaultAdmin" or context.Group == "DefaultDebug") and (context.Executor.UserId ~= game.CreatorId and not (context.Executor:GetRankInGroup(9946538) >= 251) and not game:GetService("RunService"):IsStudio()) then
			return "You don't have permission to run this command"
		end
	end)

	if RunService:IsServer() and not registry.Cmdr.PlaceName then
		registry.ChatLogs = {Players = {}, Global = {}}
		registry.CommandLogs = {Players = {}, Global = {}}

		Players.PlayerAdded:Connect(function(Player)
			local janitor = Janitor.new()
			Janitors[Player] = janitor
			janitor:Add(Player.Chatted:Connect(function(message)
				registry.ChatLogs.Players[Player.Name] = registry.ChatLogs.Players[Player.Name] or {}

				local log = {
					Sender = Player,
					Message = message,
					Time = os.time(),
					Dated = os.date("%X")
				}

				table.insert(registry.ChatLogs.Global, log)
				table.insert(registry.ChatLogs.Players[Player.Name], log)
			end))
		end)

		Players.PlayerRemoving:Connect(function(Player)
			Janitors[Player]:Destroy()
			Janitors[Player] = nil
		end)

		registry:RegisterHook("AfterRun", function(context)
			registry.CommandLogs.Players[context.Executor.Name] = registry.CommandLogs.Players[context.Executor.Name] or {}
			local log = {
				Executor = context.Executor,
				Group = context.Group,
				Command = context.Command,
				Arguments = context.Arguments,
				Raw = context.RawText,
				Response = context.Response,
				Time = os.time(),
				Dated = os.date("%X")
			}
			table.insert(registry.CommandLogs.Global, log)
			table.insert(registry.CommandLogs.Players[context.Executor.Name], log)
		end)
	end
end