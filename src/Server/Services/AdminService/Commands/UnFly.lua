-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "unfly";
	Aliases = {"ground"};
	Description = "Lets the target player(s) fly";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to make fly.";
		};
	};
}