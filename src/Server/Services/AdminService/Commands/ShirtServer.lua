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

local MarketplaceService = game:GetService("MarketplaceService")
return function (context, players, ClothingId)
	local AssetIdType = game:GetService("MarketplaceService"):GetProductInfo(ClothingId).AssetTypeId
	local Shirt = AssetIdType == 11 and Insert(ClothingId) or AssetIdType == 1 and CreateClothingFromImageId("Shirt", ClothingId) or error("Item ID passed has invalid item type")
	if Shirt then
		for _, plr in pairs(players) do
			if plr.Character then
				for _, k in pairs(plr.Character:GetChildren()) do
					if k:IsA("Shirt") then
						k:Destroy()
					end
				end
				Shirt:Clone().Parent = plr.Character
			end
		end
	else
		return "Unexpected error occured. Clothing is missing"
	end
end