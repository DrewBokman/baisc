return function (context, players)
	for _, plr in pairs(players) do
		if plr.Character then
			for a, obj in ipairs(plr.Character:GetChildren()) do
				if obj:IsA("BasePart") and obj.Name~="HumanoidRootPart" then
					obj.Transparency = 0
					if obj:FindFirstChild("face") then
						obj.face.Transparency = 0
					end
				elseif obj:IsA("Accoutrement") and obj:FindFirstChild("Handle") then
					obj.Handle.Transparency = 0
				elseif obj:IsA("ForceField") and obj.Name ~="ADONIS_FULLGOD" then
					obj.Visible = true
				elseif obj.Name == "Head" then
					local face = obj:FindFirstChildOfClass("Decal")
					if face then
						face.Transparency = 0
					end
				end
			end
		end
	end
	return "Made " .. #players .. " players visible."
end