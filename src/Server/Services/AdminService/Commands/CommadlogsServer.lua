return function (context, player)
    local registry = context.Cmdr.Registry
    local targetLogs
    if player then
        targetLogs = registry.CommandLogs.Players[player.Name] or {}
    else
        targetLogs = registry.CommandLogs.Global
    end
    for i, log in ipairs(targetLogs) do
        context:Reply((log.Dated or "0:0:0") .. ": " .. (log.Executor.Name or "nil") .. ": " .. (log.Raw or "nil") .. " : " .. (log.Response ~= "" and log.Response or "(No return)"), Color3.fromRGB(255, 255, 255))
        -- context:Reply(log.Dated .. ": " .. log.Sender.Name .. ": " .. log.Message, Color3.fromRGB(255, 255, 255))
    end
    return "Logs shown successfully."
end