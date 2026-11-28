local display = false

function toggleReportPanel()
    display = not display
    SendNUIMessage({
        type = "ui",
        display = display
    })
end

RegisterCommand("report", toggleReportPanel, false)

RegisterNUICallback("close", function(data, cb)
    toggleReportPanel()
    cb({})
end)

RegisterNUICallback("submit", function(data, cb)
    TriggerServerEvent("submitReport", data.message)
    cb({})
end)