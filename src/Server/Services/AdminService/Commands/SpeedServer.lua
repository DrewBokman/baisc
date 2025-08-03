return function (context, players, speed)
	for _, plr in pairs(players) do
		if plr.Character then
			local char = plr.Character
			local humanoid = char:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.WalkSpeed = speed
			end
		end
	end
	return "Set "..#players.." players' speed to "..speed.."."
end