-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "ban";
	Aliases = {"gameban","pban","globalban"};
	Description = "Bans target player from the game.";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "playerId";
			Name = "player";
			Description = "The player you want to ban.";
		};
		{
			Type = "duration";
			Name = "BanDuration";
			Description = "The length of the ban.";
		};
		{
			Type = "string";
			Name = "Reason";
			Description = "The reason for the ban.";
		};
	};
}