-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "shirt";
	Aliases = {"giveshirt"};
	Description = "Give the target player(s) the shirt that belongs to <ID>";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "target";
			Description = "The player(s) to give the shirt to.";
		};
		{
			Type = "integer";
			Name = "id";
			Description = "The ID of the shirt to give.";
		};
	};
}