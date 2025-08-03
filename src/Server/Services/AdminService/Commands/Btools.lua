-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "btools";
	Aliases = {"f3x", "buildtools", "buildingtools", "buildertools"};
	Description = "Gives the target player(s) F3X building tools.";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to give the btools to.";
		};
	};
}