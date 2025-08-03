-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "pants";
	Aliases = {"givepants" };
	Description = "Give the target player(s) the pants that belongs to <ID>";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "target";
			Description = "The player(s) to give the pants to.";
		};
		{
			Type = "integer";
			Name = "id";
			Description = "The ID of the pants to give.";
		};
	};
}