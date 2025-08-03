-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "visible";
	Aliases = { "vis"};
	Description = "Makes the target player(s) visible.";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to make visible";
		};
	};
}