local ReplicatedStorage = game:GetService('ReplicatedStorage')

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

return function (context, playerId)
	local savingSerice = Knit.Services.SavingService
	local profile = savingSerice.GameProfileStore:LoadProfileAsync("Player_" .. playerId, "ForceLoad")
	if profile ~= nil then
		profile:Reconcile()
		profile.Data.Misc.BanStatus.Banned = false
		profile.Data.Misc.BanStatus.BanEnd = 0
		profile.Data.Misc.BanStatus.BannedReason = ""
		profile:Release()
		return "Successfully unbaned " .. playerId .. "."
	end
	return "Failed to unban " .. playerId .. "."
end