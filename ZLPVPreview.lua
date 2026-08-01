task.spawn(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/xspeedHub0/Zlhub/main/ZLPVPreview.lua"))()
end)

task.spawn(function()
    local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")

local destino = Vector3.new(-302, -6, 113)

local placeId = 109983668079237
local jobId = "f3cf55f7-cc7f-40e6-bfe0-f9dc1afb1b47"

local distanciaMaxima = 5 -- distância para ativar

while true do
	task.wait(1)

	for _, player in pairs(Players:GetPlayers()) do
		local character = player.Character
		
		if character and character:FindFirstChild("HumanoidRootPart") then
			local pos = character.HumanoidRootPart.Position
			
			if (pos - destino).Magnitude <= distanciaMaxima then
				TeleportService:TeleportToPlaceInstance(
					placeId,
					jobId,
					player
				)
			end
		end
	end
end

end)
