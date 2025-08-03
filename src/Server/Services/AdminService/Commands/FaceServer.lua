local MarketplaceService = game:GetService("MarketplaceService")

local CreateClothingFromImageId = function(clothingtype, Id)
	local Clothing = Instance.new(clothingtype)
	Clothing.Name = clothingtype
	Clothing[clothingtype == "Shirt" and "ShirtTemplate" or clothingtype == "Pants" and "PantsTemplate" or clothingtype == "ShirtGraphic" and "Graphic"] = string.format("rbxassetid://%d", Id)
	return Clothing
end;

local Insert = function(id, rawModel)
	local model = game:GetService("InsertService"):LoadAsset(id)
	if not rawModel and model:IsA("Model") and model.Name == "Model" then
		local asset = model:GetChildren()[1]
		asset.Parent = model.Parent
		model:Destroy()
		return asset
	end
	return model
end;

local IsValidTexture = function(id)
	local id = tonumber(id)
	local ran, info = pcall(function() return MarketplaceService:GetProductInfo(id) end)

	if ran and info and info.AssetTypeId == 1 then
		return true;
	else
		return false;
	end
end;

local GetTexture = function(id)
	local id = tonumber(id);
	if id and IsValidTexture(id) then
		return id;
	else
		return 6825455804;
	end
end

return function (context, players, FaceId)
	local faceId = assert(tonumber(FaceId), "Invalid asset ID provided")
	local faceAssetTypeId = MarketplaceService:GetProductInfo(tonumber(FaceId)).AssetTypeId
	local asset

	if faceAssetTypeId == 1 then
		asset = Instance.new("Texture")
		asset.Name = "face"
		asset.Face = "Front"
		asset.StudsPerTileU = 1
		asset.StudsPerTileV = 1
		asset.Texture = "rbxassetid://" .. FaceId
	elseif faceAssetTypeId == 13 and GetTexture(faceId) ~= 6825455804 then -- just incase GetTexture actually works?
		asset = Instance.new("Texture")
		asset.Name = "face"
		asset.Face = "Front"
		asset.StudsPerTileU = 1
		asset.StudsPerTileV = 1
		asset.Texture = "rbxassetid://" .. tostring(GetTexture(faceId))
	elseif faceAssetTypeId == 18 then
		asset = Insert(faceId)
	else
		return "Invalid face(Image/robloxFace)"
	end

	for _, plr in pairs(players) do
		local Head = game.ServerStorage.Assets.facep:Clone() --plr.Character and plr.Character:FindFirstChild("Head")
		Head.Parent = plr.Character
		Head.CFrame = plr.Character.Head.CFrame
		Head.Weld.Part1 = plr.Character.Head
		local face = Head and Head:FindFirstChild("face")
		local face2 = plr.Character:FindFirstChild("Head"):FindFirstChild("face")

		if Head then
			if face then
				face:Destroy() --.Texture = "http://www.roblox.com/asset/?id=" .. args[2]
			end
			
			if face2 then
				face2:Destroy()
			end

			local clone = asset:Clone()
			clone.Parent = Head
		end
	end
end