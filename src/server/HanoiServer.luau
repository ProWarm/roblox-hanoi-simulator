-- ============================================================================
-- HanoiServer.luau
-- Серверная логика Hanoi Simulator
-- ============================================================================

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local HanoiGame = require(ReplicatedStorage.Shared.HanoiGame)
local GameConfig = require(ReplicatedStorage.Shared.GameConfig)

-- Состояние игр: игрок -> состояние башен
local gameStates = {}

-- RemoteEvent для синхронизации состояния
local stateEvent = Instance.new("RemoteEvent")
stateEvent.Name = "HanoiState"
stateEvent.Parent = ReplicatedStorage

local moveEvent = Instance.new("RemoteEvent")
moveEvent.Name = "HanoiMove"
moveEvent.Parent = ReplicatedStorage

-- Инициализация игры для игрока
Players.PlayerAdded:Connect(function(player)
	local towers = HanoiGame.new(GameConfig.DiskCount)
	gameStates[player.UserId] = towers
	stateEvent:FireClient(player, towers)
end)

-- Обработка хода от клиента
moveEvent.OnServerEvent:Connect(function(player, fromTower, toTower)
	local towers = gameStates[player.UserId]
	if not towers then return end

	if HanoiGame.move(towers, fromTower, toTower) then
		stateEvent:FireClient(player, towers)

		if HanoiGame.isWon(towers, GameConfig.DiskCount) then
			-- Победа
			print(player.Name .. " выиграл!")
		end
	else
		-- Недопустимый ход
		warn(player.Name .. ": недопустимый ход с " .. fromTower .. " на " .. toTower)
	end
end)

-- Очистка при выходе
Players.PlayerRemoving:Connect(function(player)
	gameStates[player.UserId] = nil
end)