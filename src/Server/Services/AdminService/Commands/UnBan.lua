return {
	Name = "unban";
	Aliases = {"ungameban","unpban","unglobalban"};
	Description = "Unbans target player from the game.";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "playerId";
			Name = "player";
			Description = "The player you want to ban.";
		};
	};
}