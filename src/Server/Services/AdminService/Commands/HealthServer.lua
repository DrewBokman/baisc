return function (context, players, health)
	for _, plr in pairs(players) do
		local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.MaxHealth = health
			hum.Health = hum.MaxHealth
		else
			context:Reply("Couldnt find character of humanoid for " .. plr.Name)
		end
	end
	return "Set " .. #players .. " players health to " .. health .. "."
end