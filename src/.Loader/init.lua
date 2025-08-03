return function()
	local Verison = "DEVELOPMENT"
	print("Verison : " .. Verison)
	local SourceClient = script.SourceClient:Clone()
	local SourceShared = script.SourceShared:Clone()
	local SourceServer = script.SourceServer:Clone()
	
	local RuntimeClient = script.Runtime:FindFirstChildOfClass("LocalScript")
	local RuntimeServer = script.Runtime:FindFirstChildOfClass("Script")


	local VersionObj = Instance.new("StringValue")
	VersionObj.Name = "Version"
	VersionObj.Value = Verison
	VersionObj.Parent = game.ReplicatedStorage
	
	--[[ Until we get assets

	local DebugMode = true

	local Module = DebugMode and game.ReplicatedStorage:FindFirstChild("MainModule") or 9904120874
	
	require(Module)()
	
	]]--

	--Shared
	SourceShared.Parent = game:GetService("ReplicatedStorage")
	SourceShared.Name = "Source"

	--Server
	SourceServer.Parent = game:GetService("ServerStorage")
	SourceServer.Name = "Source"
	RuntimeServer.Parent = game:GetService("ServerScriptService")

	--Client
	SourceClient.Parent = SourceShared
	SourceClient.Name = "Client"
	RuntimeClient.Parent = game:GetService("StarterPlayer").StarterPlayerScripts
	
	for _,v in pairs(game.Players:GetPlayers()) do
		if v:FindFirstChild("PlayerScripts") then
			if not v.PlayerScripts:FindFirstChild("Source") then
				local Clone = script.SourceClient:Clone()
				Clone.Parent = v.PlayerScripts
			end
			if not v.PlayerScripts:FindFirstChild("GameAnalyticsClient") then
				local Clone = script.GameAnalyticsClient:Clone()
				Clone.Parent = v.PlayerScripts
			end
			if v.Character and not v:FindFirstChild("CompassClient") then
				local eCompass = script.CompassClient:Clone()
				eCompass.Parent = game:GetService("StarterPlayer").StarterCharacterScripts
				eCompass.Disabled = false
			end
		end
	end
end
