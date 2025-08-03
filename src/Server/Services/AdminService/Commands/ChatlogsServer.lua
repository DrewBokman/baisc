return function (context, player)
    local registry = context.Cmdr.Registry
    local targetLogs
    if player then
        targetLogs = registry.ChatLogs.Players[player.Name] or {}
    else
        targetLogs = registry.ChatLogs.Global
    end
    for i, log in ipairs(targetLogs) do
        context:Reply(log.Dated .. ": " .. log.Sender.Name .. ": " .. log.Message, Color3.fromRGB(255, 255, 255))
    end
    return "Logs shown successfully."
end