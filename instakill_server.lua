-- Insta Kill NPCs por proximidade (SERVER)
-- Jogo próprio / acesso ao server

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local DISTANCIA = 10 -- distância em studs
local NPC_FOLDER_NAME = "NPCs" -- se não existir, usa o workspace

local npcFolder = workspace:FindFirstChild(NPC_FOLDER_NAME) or workspace

RunService.Heartbeat:Connect(function()
	for _, player in ipairs(Players:GetPlayers()) do
		local char = player.Character
		if not char then continue end

		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then continue end

		for _, npc in ipairs(npcFolder:GetChildren()) do
			if npc:IsA("Model") and npc ~= char then
				local humanoid = npc:FindFirstChildOfClass("Humanoid")
				local root = npc:FindFirstChild("HumanoidRootPart")

				if humanoid and root and humanoid.Health > 0 then
					if (hrp.Position - root.Position).Magnitude <= DISTANCIA then
						humanoid:TakeDamage(9999999)
					end
				end
			end
		end
	end
end)
