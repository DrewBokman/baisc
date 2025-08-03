return function (context, players)
	for _, plr in pairs(players) do
		local Head = plr.Character:FindFirstChild("facep")

		if Head then
			Head:Destroy()
		end
	end
end