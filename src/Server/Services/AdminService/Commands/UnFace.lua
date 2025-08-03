-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "unface";
	Aliases = {"removeface"};
	Description = "Removes the target player(s) fake head.";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "target";
			Description = "The player(s) to remove the fake head from.";
		};
	};
}