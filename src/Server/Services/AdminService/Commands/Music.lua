-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "music";
	Aliases = {"song", "playsong", "sound"};
	Description = "Start playing a song";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "integer";
			Name = "id";
			Description = "The id of the song to play.";
		};
		{
			Type = "boolean";
			Name = "loop";
			Description = "Whether to loop the song.";
			Optional = true;
		};
		{
			Type = "number";
			Name = "pitch";
			Description = "The pitch of the song.";
			Optional = true;
		};
		{
			Type = "number";
			Name = "volume";
			Description = "The volume of the song.";
			Optional = true;
		};
	};
}