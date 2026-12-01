-- ============================================================================
-- HanoiClient.luau
-- Клиентская логика Hanoi Simulator (LocalScript)
-- ============================================================================

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local HanoiGame = require(ReplicatedStorage.Shared.HanoiGame)
local GameConfig = require(ReplicatedStorage.Shared.GameConfig)

local player = Players.LocalPlayer
local stateEvent = ReplicatedStorage:WaitForChild("HanoiState")
local moveEvent = ReplicatedStorage:WaitForChild("HanoiMove")

-- Ссылки на UI (настроить в Studio)
local screenGui = player:WaitForChild("PlayerGui"):WaitForChild("HanoiUI")
local mainFrame = screenGui:WaitForChild("MainFrame")

local currentTowers = {{}, {}, {}}

-- Обновление состояния с сервера
stateEvent.OnClientEvent:Connect(function(towers)
	currentTowers = towers
	-- Здесь должна быть отрисовка башен и дисков
	print("Состояние обновлено:", towers)
end)

-- Функция хода
local function makeMove(from: number, to: number)
	if HanoiGame.canMove(currentTowers, from, to) then
		moveEvent:FireServer(from, to)
	else
		warn("Нельзя переместить диск с башни " .. from .. " на башню " .. to)
	end
end

-- Пример: привязка к кнопкам UI (настроить в Studio)
-- mainFrame.Tower1.Button.MouseButton1Click:Connect(function()
-- 	makeMove(1, 2)
-- end)

print("Hanoi Client инициализирован")