-- track
-- Username
-- June 19, 2022



return {
	Name = "track";
	Aliases = {"trackplayer"};
	Description = "Shows you where the target player(s) is/are";
	Group = "DefaultAdmin";
	Args = {
		{
			Type = "players";
			Name = "targets";
			Description = "The player(s) to track.";
		}
	};

	ClientRun = function(context, players)
		for _, plr in pairs(players) do
            local char = plr.Character
            if char and context.Executor.Character then
                task.defer(function()
                    local humanoid = context.Executor.Character:FindFirstChildOfClass("Humanoid")
                    local part = char:FindFirstChild("HumanoidRootPart")
                    local head = char:FindFirstChild("Head")
                    if part and head and humanoid then
                        local gui = Instance.new("BillboardGui")
                        gui.Parent = context.Executor.PlayerGui
                        gui.Name = plr.Name.."Tracker"
                        gui.Adornee = head
                        gui.AlwaysOnTop = true
                        gui.StudsOffset = Vector3.new(0, 2, 0)
                        gui.Size = UDim2.new(0, 100, 0, 40)

                        local beam = Instance.new("SelectionPartLasso")
                        beam.Parent = gui
                        beam.Part = part
                        beam.Humanoid = humanoid
                        beam.Color3 = plr.TeamColor.Color

                        local f = Instance.new("Frame")
                        f.Parent = gui
                        f.BackgroundTransparency = 1
                        f.Size = UDim2.new(1, 0, 1, 0)

                        local name = Instance.new("TextLabel")
                        name.Parent = f
                        name.Text = plr.Name == plr.DisplayName and "@"..plr.Name or plr.DisplayName.."\n(@"..plr.Name..")"
                        name.BackgroundTransparency = 1
                        name.Font = Enum.Font.Arial
                        name.TextColor3 = Color3.new(1, 1, 1)
                        name.TextStrokeColor3 = Color3.new(0, 0, 0)
                        name.TextStrokeTransparency = 0
                        name.Size = UDim2.new(1, 0, 0, 20)
                        name.TextScaled = true
                        name.TextWrapped = true
                        
                        local arrow = name:Clone()
                        arrow.Position = UDim2.new(0, 0, 0, 20)
                        arrow.Text = "v"
                        arrow.Parent = f

                        local teamChangeConn = plr:GetPropertyChangedSignal("TeamColor"):Connect(function()
                            if beam then beam.Color3 = plr.TeamColor.Color end
                        end)
                        local event; event = plr.CharacterRemoving:Connect(function()
                            if gui then
                                gui:Destroy()
                            end
                            event:Disconnect()
                            if teamChangeConn then teamChangeConn:Disconnect() end
                        end)
                    end
                end)
            end
        end
		return ("Tracked %d players."):format(#players)
	end
}