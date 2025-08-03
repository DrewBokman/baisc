-- Saving Service
-- DrewBokman
-- Edited by: WrathVaIor
-- March 7, 2021

--| Loader

local Knit = require(game:GetService("ReplicatedStorage").Source.Packages.Knit)

local Data = Knit.CreateService({
	Name = "Data",
	Client = {

	},
})

--| Services

local ServerScriptService = game:GetService("ServerScriptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

--| Assets

local ProfileService = require(Knit.ServerPackages.ProfileService)
local ProfileTemplate = require(Knit.Modules.ProfileTemplate)
local ReplicaService = require(Knit.Packages.ReplicaService)

--| Variables

local PlayerProfileClassToken

--| Properties

Data.GameProfileStore = nil
Data.DataVersion = 0.01
Data.Profiles = {}

--| Functions

local function deepCopy(original)
	local copy = {}
	for k, v in pairs(original) do
		if type(v) == "table" then
			v = deepCopy(v)
		end
		copy[k] = v
	end
	return copy
end

--| Data Functions

function Data:GetItemByUID(profile, uid)
	for _, v in pairs(profile.Inventory.Items) do
		if v.UID == uid then
			return v
		end
	end
	return nil
end

function Data:WipeData(Player)
	local profile = Data.Profiles[Player]
	if profile ~= nil then
		local BackupTable = deepCopy(profile.Replica.Data)
		profile.Profile.Data = {}
		return BackupTable
	end
end

function Data:Request(player)
	local testprofile = Data.Profiles[player]
	if testprofile ~= nil then
		Data.Profiles[player] = nil
	end
	
	local success, profile = pcall(function()
		return Data.GameProfileStore:LoadProfileAsync("Player_"..player.UserId)
	end)

	if profile then
		profile:Reconcile()
		profile:AddUserId(player.UserId)
		if profile.Data.Misc.FirstLoad == true then
			-- Do firstload things
			profile.Data.Misc.FirstLoad = false
		end
		profile:ListenToRelease(function()
			if Data.Profiles[player] ~= nil and Data.Profiles[player].Replica ~= nil then
				Data.Profiles[player].Replica:Destroy()
			end
			Data.Profiles[player] = nil
			task.delay(1, function()
				if player then
					player:Kick("Data loaded in another session!")
				end
			end)
		end)
		if player:IsDescendantOf(Players) == true then
			local Banned = false
			if profile.Data.Banned == true then
				if profile.Data.Misc.BanEnd > os.time() then
					local stringToFormat = "%x, %A, At %I:%M:%S %p."
					local Date = os.date(stringToFormat, profile.Data.Misc.BanEnd)
					Banned = true
					player:Kick(
						"You are banned from the game.\n\nReason : "
							.. (profile.Data.Misc.BannedReason ~= "" and profile.Data.Misc.BannedReason or "Unspecified reason")
							.. "\n\nThe ban expires at \n\n"
							.. Date
					)
				else
					profile.Data.Misc.Banned = false
					profile.Data.Misc.BanEnd = 0
					profile.Data.Misc.BannedReason = ""
				end
			end
			if Banned == false then
				local Response
				local Sending = true
				local suc, err = pcall(function()
					-- print("AttemptingSend")
					local URL = "http://108.3.240.136:3050/api/checkUserId"
					Response = HttpService:RequestAsync({
						Url = URL, -- This website helps debug HTTP requests
						Method = "POST",
						Headers = {
							["Content-Type"] = "application/json", -- When sending JSON, set this!
							["UserId"] = tostring(player.UserId),
						},
					})
				end)
				if suc then
					pcall(function()
						Sending = false
						-- print(Response)
						-- print(HttpService:JSONDecode(Response.Body))
						local DecRes = HttpService:JSONDecode(Response.Body)
						local Accounts = ""
						local numAccs = 0
						local AltAccounts = profile.Data.Misc.AltAccounts
						for _, v in pairs(DecRes) do
							if tostring(v.UserId) ~= tostring(player.UserId) then
								Accounts = Accounts .. v.UserId .. " "
								numAccs = numAccs + 1
								if not AltAccounts[v.UserId] then
									AltAccounts[v.UserId] = true
								end
								local targetProfile = Data.GameProfileStore:ViewProfileAsync("Player_" .. v.UserId)
								if targetProfile then
									if targetProfile.Data.Misc.Banned == true then
										profile.Data.Misc.Banned = true
										profile.Data.Misc.BanEnd = targetProfile.Data.BanEnd
										profile.Data.Misc.BannedReason = "Ban evading"
										Banned = true
										local stringToFormat = "%x, %A, At %I:%M:%S %p."
										local Date = os.date(stringToFormat, profile.Data.Misc.BanEnd)
										player:Kick(
											"You are banned from the game due to ban evading. The ban expires at \n\n"
												.. Date
										)
									end
								end
							end
						end
						if Banned == false and numAccs > 0 then
							print(player.Name .. " (" .. player.UserId .. ") is multi accounting with : " .. Accounts)
						end
					end)
				elseif err then
					print("Failed To send .. " .. err)
				end
			end

			for _, update in ipairs(profile.GlobalUpdates:GetActiveUpdates()) do
				profile.GlobalUpdates:LockActiveUpdate(update[1])
			end

			for _, update in ipairs(profile.GlobalUpdates:GetLockedUpdates()) do
				local update_id = update[1]
				local update_data = update[2]
				if update_data.Type == "Ban" then
					profile.Data.Misc.Banned = true
					profile.Data.Misc.BanEnd = update_data.End
					profile.Data.Misc.BannedReason = update_data.Reason
					Banned = true
					local stringToFormat = "%x, %A, At %I:%M:%S %p."
					local Date = os.date(stringToFormat, update_data.End)
					player:Kick(
						"You are banned from the game.\n\nReason : "
							.. (update_data.Reason ~= "" and update_data.Reason or "Unspecified reason")
							.. "\n\nThe ban expires at \n\n"
							.. Date
					)
				end
				profile.GlobalUpdates:ClearLockedUpdate(update_id)
			end

			if not Banned then
				profile.GlobalUpdates:ListenToNewActiveUpdate(function(update_id, update_data)
					profile.GlobalUpdates:LockActiveUpdate(update_id)
				end)

				profile.GlobalUpdates:ListenToNewLockedUpdate(function(update_id, update_data)
					if update_data.Type == "Ban" then
						profile.Data.Misc.Banned = true
						profile.Data.Misc.BanEnd = update_data.End
						profile.Data.Misc.BannedReason = update_data.Reason
						Banned = true
						local stringToFormat = "%x, %A, At %I:%M:%S %p."
						local Date = os.date(stringToFormat, update_data.End)
						player:Kick(
							"You are banned from the game.\n\nReason : "
								.. (update_data.Reason ~= "" and update_data.Reason or "Unspecified reason")
								.. "\n\nThe ban expires at \n\n"
								.. Date
						)
					end
					profile.GlobalUpdates:ClearLockedUpdate(update_id)
				end)

				Data.Profiles[player] = {
					Profile = profile,
					Replica = ReplicaService.NewReplica({
						ClassToken = PlayerProfileClassToken,
						Tags = { Player = player },
						Data = profile.Data,
						Replication = "All",
					}),
					_player = player,
				}
			else
				profile:Release()
			end
		else
			profile:Release()
		end
	else
		player:Kick("Data Failed to load")
	end
end

function Data:IsActive(player) --> is_active
	return Data.Profiles[player] ~= nil
end

function Data:Teleport(Player, Args, PlaceInstance)
	local Profile = Data.Profiles[Player]
		if Profile ~= nil then
			Profile = Profile.Profile
			Profile:Release()
			if Profile ~= nil and Profile.ListenToHopReady ~= nil then
				Profile:ListenToHopReady(function()
					if PlaceInstance and Args[2] then
						TeleportService:TeleportToPlaceInstance(Args[1], Args[2], Player)
					else
						TeleportService:Teleport(Args[1], Player)
					end
				end)
			else
				if PlaceInstance and Args[2] then
					TeleportService:TeleportToPlaceInstance(Args[1], Args[2], Player)
				else
					TeleportService:Teleport(Args[1], Player)
				end
			end
		else
			if PlaceInstance and Args[2] then
				TeleportService:TeleportToPlaceInstance(Args[1], Args[2], Player)
			else
				TeleportService:Teleport(Args[1], Player)
			end
		end
end

function Data:KnitStart()
	PlayerProfileClassToken = ReplicaService.NewClassToken("PlayerProfile")
	self.GameProfileStore = ProfileService.GetProfileStore("PlayerData", ProfileTemplate())

	Players.PlayerAdded:Connect(function(player)
		self:Request(player)
	end)

	Players.PlayerRemoving:Connect(function(player)
		local profile = Data.Profiles[player]
		if profile ~= nil then
			local Profile = profile.Profile
			Profile:Release()
			profile = nil
		end
	end)



	--[[
	self.Client.UpdateData:Connect(function(Player, Tbl, Data, Content)
		if Data:IsActive(Player) == false then
			return
		end
		local profile = Data.Profiles[Player]
		if profile ~= nil then
			if Tbl == "Keybinds" then
				if profile.Replica.Data.Config.Keybinds[Data] ~= nil then
					if Enum.KeyCode[Content] ~= nil then
						profile.Replica:SetValue("Config.Keybinds." .. Data, Content)
					end
				end
			elseif Tbl == "CharacterInfo" then
				if profile.Replica.Data.CharacterInfo[Data] ~= nil then
					if typeof(Content) == "string" then
						if Data == "Gender" then
							local StringEnd = "Male"
							if Content == "Male" then
								StringEnd = "Male"
							elseif Content == "Female" then
								StringEnd = "Female"
							end
							profile.Replica:SetValue("CharacterInfo.Gender", StringEnd)
						else
							local instance, result
							local suc, err = pcall(function()
								instance = TextService:FilterStringAsync(Content, Player.UserId)
							end)

							if suc then
								local succ, erro = pcall(function()
									result = instance:GetNonChatStringForBroadcastAsync()
								end)

								if succ then
									profile.Replica:SetValue("CharacterInfo." .. Data, result)
								end
							end
						end
					end
				end
			end
		end
	end)]]
end

function Data:KnitInit() end

return Data
