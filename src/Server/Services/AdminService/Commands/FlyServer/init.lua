return function (context, players, speed)
	speed = tonumber(speed) or 2
	local scr = script.Fly:Clone()
	local sVal = Instance.new("NumberValue")
	sVal.Name = "Speed"
	sVal.Value = speed
	sVal.Parent = scr
	local NoclipVal = Instance.new("BoolValue")
	NoclipVal.Name = "Noclip"
	NoclipVal.Value = false
	NoclipVal.Parent = scr

	scr.Name = "ADONIS_FLIGHT"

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

			local new = scr:Clone()
			local flightPosition = Instance.new("BodyPosition")
			local flightGyro = Instance.new("BodyGyro")

			flightPosition.Name = "ADONIS_FLIGHT_POSITION"
			flightPosition.MaxForce = Vector3.new(0, 0, 0)
			flightPosition.Position = part.Position
			flightPosition.Parent = part

			flightGyro.Name = "ADONIS_FLIGHT_GYRO"
			flightGyro.MaxTorque = Vector3.new(0, 0, 0)
			flightGyro.CFrame = part.CFrame
			flightGyro.Parent = part

			new.Parent = part
			new.Disabled = false
		end
	end
	return "Made " .. #players .. " players fly."
end