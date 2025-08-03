-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "invisible";
	Aliases = {"invis"};
	Description = "Makes the target player(s) invisible.";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to make invisible";
		};
	};
}