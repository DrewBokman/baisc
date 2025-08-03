return function (context, players, tools)
	local F3X = Instance.new("Tool")
	F3X.GripPos = Vector3.new(0, 0, 0.4)
	F3X.CanBeDropped = false
	F3X.ManualActivationOnly = false
	F3X.ToolTip = "Building Tools by F3X"
	F3X.Name = "Building Tools"

	do
		local clonedDeps = script:FindFirstChild("F3X Deps"):Clone()
		for _, BaseScript in ipairs(clonedDeps:GetDescendants()) do
			if BaseScript:IsA("BaseScript") then
				BaseScript.Disabled = false
			end
		end
		for _, Child in ipairs(clonedDeps:GetChildren()) do
			Child.Parent = F3X
		end
		clonedDeps:Destroy()
	end

	for _, plr in pairs(players) do
		local Backpack = plr:FindFirstChildOfClass("Backpack")

		if Backpack then
			F3X:Clone().Parent = Backpack
		end
	end
	return "Gave btools to "..#players.." players."
end