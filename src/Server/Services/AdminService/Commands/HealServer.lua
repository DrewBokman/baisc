return function (context, players)
	for _, plr in pairs(players) do
		local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.Health = hum.MaxHealth - 1
			task.wait()
			hum.Health = hum.MaxHealth
		else
			context:Reply("Couldnt find character of humanoid for " .. plr.Name)
		end
	end
	return "Healed " .. #players .. " players."
end