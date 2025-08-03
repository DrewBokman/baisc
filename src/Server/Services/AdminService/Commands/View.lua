-- track
-- DrewBokman
-- June 19, 2022



return {
	Name = "view";
	Aliases = {"watch", "nsa", "viewplayer"};
	Description = "Makes you view the target player";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "player";
			Name = "target";
			Description = "The player to watch.";
		}
	};

	ClientRun = function(context, player)
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		    workspace.CurrentCamera.CameraSubject = player.Character.Humanoid
        end
		return ("You are now watching %s."):format(player.Name)
	end
}