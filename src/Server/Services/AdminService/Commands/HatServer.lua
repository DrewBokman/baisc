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
	if not ClothingId then
		return "Argument missing or nil"
	end

	local id = ClothingId

	if not tonumber(id) then
		local built = {
			teapot = 1055299,
		}

		if built[string.lower(ClothingId)] then
			id = built[string.lower(ClothingId)]
		end
	end

	if not tonumber(id) then
		return "Invalid ID"
	end

	local itemId = id
	local productInfo = assert(select(2, xpcall(MarketplaceService.GetProductInfo, function() return nil end, MarketplaceService, itemId)), "Invalid asset ID")
	--// Roblox doesn't expose a good way to insert into a HumanoidDescription from the Enum.AssetType, so we're mapping them out instead.
	local AssetTypeToSingleHumanoidDescription = {
		[2] = "GraphicTShirt",
		[11] = "Shirt",
		[12] = "Pants",
		[17] = "Head",
		[18] = "Face",
		[27] = "Torso",
		[28] = "RightArm",
		[29] = "LeftArm",
		[30] = "LeftLeg",
		[31] = "RightLeg",
		[48] = "ClimbAnimation",
		[49] = "DeathAnimation",
		[50] = "FallAnimation",
		[51] = "IdleAnimation",
		[52] = "JumpAnimation",
		[53] = "RunAnimation",
		[54] = "SwimAnimation",
		[55] = "WalkAnimation",
	}
	local AssetTypeToMutilHumanoidDescription = { -- AssetTypes that are comma-seperated 
		[8] = "HatAccessory",
		[41] = "HairAccessory",
		[42] = "FaceAccessory",
		[43] = "NeckAccessory",
		[44] = "ShouldersAccessory",
		[45] = "FrontAccessory",
		[46] = "BackAccessory",
		[47] = "WaistAccessory",
	}
	local LayeredAccessorysHumanoidDescriptionEnum = {
		[64] = Enum.AccessoryType.TShirt,
		[65] = Enum.AccessoryType.Shirt,
		[66] = Enum.AccessoryType.Pants,
		[67] = Enum.AccessoryType.Jacket,
		[68] = Enum.AccessoryType.Sweater,
		[69] = Enum.AccessoryType.Shorts,
		[70] = Enum.AccessoryType.LeftShoe,
		[71] = Enum.AccessoryType.RightShoe,
		[72] = Enum.AccessoryType.DressSkirt,
	}
	for _, plr in pairs(players) do
		local humanoid: Humanoid? = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			local humanoidDesc: HumanoidDescription = humanoid:GetAppliedDescription()
			if AssetTypeToSingleHumanoidDescription[productInfo.AssetTypeId] then
				humanoidDesc[AssetTypeToSingleHumanoidDescription[productInfo.AssetTypeId]] = itemId
			elseif AssetTypeToMutilHumanoidDescription[productInfo.AssetTypeId] then
				humanoidDesc[AssetTypeToMutilHumanoidDescription[productInfo.AssetTypeId]] ..= ","..itemId
			elseif productInfo.AssetTypeId == 61 then
				humanoidDesc:AddEmote(productInfo.Name, itemId)
			elseif LayeredAccessorysHumanoidDescriptionEnum[productInfo.AssetTypeId] then
				local accessories = humanoidDesc:GetAccessories(true)
				table.insert(accessories, {
					Order = #accessories,
					AssetId = itemId,
					AccessoryType = LayeredAccessorysHumanoidDescriptionEnum[productInfo.AssetTypeId]
				})
				humanoidDesc:SetAccessories(accessories, true)
			else
				error("Item not supported")
			end
			humanoid:ApplyDescription(humanoidDesc)
		end
	end
end