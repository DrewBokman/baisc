-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "health";
	Aliases = {"sethealth"};
	Description = "Set the target player(s)'s health to <number>";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to set their health to.";
		};
		{
			Type = "integer";
			Name = "health";
			Description = "The health to set the target player(s) to.";
		};
	};
}