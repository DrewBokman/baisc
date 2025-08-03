-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "unview";
	Aliases = {"unwatch", "unnsa", "unviewplayer"};
	Description = "Makes your view reset";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "player";
			Name = "target";
			Description = "The player to unwatch.";
			Optional = true;
		}
	};

	ClientRun = function(context, player)
		workspace.CurrentCamera.CameraSubject = context.Executor.Character.Humanoid
		return "You are no longer watching anyone."
	end
}