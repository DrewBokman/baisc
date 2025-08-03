return function (context, players)
	for _, plr in pairs(players) do
		if plr.Character then
			for _, obj in next, plr.Character:GetChildren() do
				if obj:IsA("BasePart") then
					obj.Transparency = 1
					if obj:FindFirstChild("face") then
						obj.face.Transparency = 1
					end
				elseif obj:IsA("Accoutrement") and obj:FindFirstChild("Handle") then
					obj.Handle.Transparency = 1
				elseif obj:IsA("ForceField") then
					obj.Visible = false
				elseif obj.Name == "Head" then
					local face = obj:FindFirstChildOfClass("Decal")
					if face then
						face.Transparency = 1
					end
				end
			end
		end
	end
	return "Made " .. #players .. " players invisible."
end