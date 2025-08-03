-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "speed";
	Aliases = {"setspeed","ws","walkspeed"};
	Description = "Sets the speed of the target player(s).";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "player";
			Description = "The player you want to ban.";
		};
		{
			Type = "integer";
			Name = "speed";
			Description = "The speed you want to set the target player(s) to.";
		};
	};
}