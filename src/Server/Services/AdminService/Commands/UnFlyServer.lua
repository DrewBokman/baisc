return function (context, players)
	for _, plr in pairs(players) do
		local part = plr.Character:FindFirstChild("HumanoidRootPart")
		if part then
			local oldp = part:FindFirstChild("ADONIS_FLIGHT_POSITION")
			local oldg = part:FindFirstChild("ADONIS_FLIGHT_GYRO")
			local olds = part:FindFirstChild("ADONIS_FLIGHT")
			if oldp then
				oldp:Destroy()
			end
			if oldg then
				oldg:Destroy()
			end
			if olds then
				olds:Destroy()
			end
		end
	end
	return "Made " .. #players .. " players stop flying."
end