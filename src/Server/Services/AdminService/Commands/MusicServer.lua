return function (context, id, looped, pitch, volume)
	local mp = game:GetService("MarketplaceService")
	local name = "#Invalid ID"
	local looped = looped or true
	local pitch = pitch or 1
	local volume = volume or 1

	if id ~= 0 and id ~= "off" then
		pcall(function()
			if tonumber(id) and mp:GetProductInfo(id).AssetTypeId == 3 then
				name = "Now playing " .. mp:GetProductInfo(id).Name
			end
		end)

		if name == "#Invalid ID" then
			return "Invalid audio ID"
		end

		for _, v in pairs(workspace:GetChildren()) do
			if v:IsA("Sound") and v.Name == "ADONIS_SOUND" then
				v:Destroy()
			end
		end

		local s = Instance.new("Sound")
		s.Name = "ADONIS_SOUND"
		s.SoundId = "http://www.roblox.com/asset/?id=" .. id
		s.Volume = volume
		s.Pitch = pitch
		s.Looped = looped
		s.Archivable = false
		s.Parent = workspace
		task.wait(0.5)
		s:Play()
	elseif id == "off" or id == 0 then
		for _, v in pairs(workspace:GetChildren()) do
			if v:IsA("Sound") and v.Name == "ADONIS_SOUND" then
				v:Destroy()
			end
		end
	end
end