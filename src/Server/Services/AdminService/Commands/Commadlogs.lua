return {
    Name = "commandlogs";
	Aliases = {"logs", "log"};
	Description = "View the command logs for the server or a specific player";
	Group = "DefaultAdmin";
	Args = {
        {
            Type = "player";
            Name = "target";
            Description = "The player(s) to display the command logs for.";
            Optional = true;
        };
	};
}