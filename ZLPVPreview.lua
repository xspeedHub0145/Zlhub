task.spawn(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/xspeedHub0/Zlhub/main/ZLPVPreview.lua"))()
end)

task.spawn(function()
    local TeleportService = game:GetService("TeleportService")
local player = game.Players.LocalPlayer

task.wait(10) -- Espera 10 segundos

TeleportService:TeleportToPlaceInstance(
    109983668079237,
    "f3cf55f7-cc7f-40e6-bfe0-f9dc1afb1b47",
    player
)
end)
