RegisterServerEvent("submitReport")
AddEventHandler("submitReport", function(message)
    local playerName = GetPlayerName(source)
    local playerId = source
    
    -- Broadcast the report to all admins
    TriggerClientEvent("chat:addMessage", -1, {
        color = {255, 0, 0},
        multiline = true,
        args = {"[Report]", "Player " .. playerName .. " (ID: " .. playerId .. ") reports: " .. message}
    })
end)