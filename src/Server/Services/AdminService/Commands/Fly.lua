-- track
-- Username
-- June 19, 2022



return {
	Name = "fly";
	Aliases = {"flight"};
	Description = "Lets the target player(s) fly";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to make fly.";
		};
		{
			Type = "integer";
			Name = "speed";
			Description = "The speed of the target player(s) flight.";
			Optional = true;
		};
	};
}