return {
    Name = "chatlogs";
	Aliases = {"cl", "chats", "chathistory"};
	Description = "Displays the current chat logs for the server or a specific player";
	Group = "DefaultAdmin";
	Args = {
        {
            Type = "player";
            Name = "target";
            Description = "The player(s) to display the chat logs for.";
            Optional = true;
        };
	};
}