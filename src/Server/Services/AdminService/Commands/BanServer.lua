local ReplicatedStorage = game:GetService('ReplicatedStorage')

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

return function (context, playerId, duration, reason)
	local savingSerice = Knit.Services.DataService
	local Player = game:GetService("Players"):GetPlayerByUserId(playerId)
	if Player then
		local profile = savingSerice.Profiles[Player]
		if profile then
			profile.Profile.Data.Misc.BanStatus.Banned = true
			profile.Profile.Data.Misc.BanStatus.BanEnd = os.time() + duration
			profile.Profile.Data.Misc.BanStatus.BannedReason = reason
			local stringToFormat = "%x, %A, At %I:%M:%S %p."
			local Date = os.date(stringToFormat,os.time() + duration)
			Player:Kick("You are banned from the game.\n\nReason : "..(reason ~= "" and reason or "Unspecified reason").."\n\nThe ban expires at \n\n"..Date )
			return "Successfully banned " .. playerId .. " for " .. duration .. " seconds."
		end
	end
	local response = savingSerice.GameProfileStore:GlobalUpdateProfileAsync(
		"Player_"..playerId,
		function(global_updates)
			global_updates:AddActiveUpdate({
				Type = "Ban",
				Reason = reason,
				End = os.time() + duration,
			})
		end
	)
	if response then
		return "Successfully banned "..playerId.." for "..duration.." seconds."
	else
		return "Failed to ban "..playerId.."."
	end
end