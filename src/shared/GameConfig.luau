-- ============================================================================
-- GameConfig.luau
-- Конфигурация игры Hanoi Simulator
-- ============================================================================

local GameConfig = {}

-- Количество дисков
GameConfig.DiskCount = 3

-- Размеры дисков (от smallest к largest)
GameConfig.DiskSizes = {20, 40, 60, 80, 100}

-- Цвета дисков (BrickColor имена)
GameConfig.DiskColors = {
	"Bright red",
	"Bright orange",
	"Bright yellow",
	"Bright green",
	"Bright blue",
}

-- Скорость анимации перемещения (в секундах)
GameConfig.MoveSpeed = 0.4

-- Звуки
GameConfig.Sounds = {
	Click = "rbxassetid://0", -- замени на свой ID
	Move = "rbxassetid://0",
	Win = "rbxassetid://0",
	Error = "rbxassetid://0",
}

return GameConfig