-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "face";
	Aliases = {"giveface"};
	Description = "Give the target player(s) the face that belongs to <id>";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "target";
			Description = "The player(s) to give the face to.";
		};
		{
			Type = "integer";
			Name = "id";
			Description = "The ID of the face to give.";
		};
	};
}