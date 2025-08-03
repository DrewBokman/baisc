-- track
-- Username
-- June 19, 2022



return {
	Name = "untrack";
	Aliases = {"untrack", "untrace", "unfind", "unlocate", "notrack"};
	Description = "Stops tracking the target player(s)";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to track.";
		}
	};

	ClientRun = function(context, players)
		for _, plr in pairs(players) do
            if context.Executor.PlayerGui:FindFirstChild(plr.Name.."Tracker") then
                context.Executor.PlayerGui:FindFirstChild(plr.Name.."Tracker"):Destroy()
            end
        end
		return ("Tracked %d players."):format(#players)
	end
}