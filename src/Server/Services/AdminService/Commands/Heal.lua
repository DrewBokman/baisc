-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "heal";
	Aliases = {"mend"};
	Description = "Heals the target player(s) (Regens their health)";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to heal.";
		};
	};
}