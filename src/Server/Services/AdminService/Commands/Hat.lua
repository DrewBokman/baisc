-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "hat";
	Aliases = {"givehat"};
	Description = "Give the target player(s) the hat that belongs to <ID>";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "target";
			Description = "The player(s) to give the hat to.";
		};
		{
			Type = "integer";
			Name = "id";
			Description = "The ID of the hat to give.";
		};
	};
}