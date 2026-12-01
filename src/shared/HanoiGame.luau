-- ============================================================================
-- HanoiGame.luau
-- Логика головоломки Ханойские башни (сервер + клиент shared)
-- ============================================================================

local HanoiGame = {}

-- Состояние башен: каждая башня — это массив дисков (от меньшего к большему сверху)
type Tower = {number}

-- Создать начальное состояние
function HanoiGame.new(diskCount: number): {Tower}
	local towers = {{}, {}, {}}
	for i = diskCount, 1, -1 do
		table.insert(towers[1], i)
	end
	return towers
end

-- Проверить, можно ли переместить диск с fromTower на toTower
function HanoiGame.canMove(towers: {Tower}, from: number, to: number): boolean
	if #towers[from] == 0 then
		return false
	end
	if #towers[to] == 0 then
		return true
	end
	return towers[from][#towers[from]] < towers[to][#towers[to]]
end

-- Выполнить ход
function HanoiGame.move(towers: {Tower}, from: number, to: number): boolean
	if not HanoiGame.canMove(towers, from, to) then
		return false
	end
	local disk = table.remove(towers[from])
	table.insert(towers[to], disk)
	return true
end

-- Проверить победу (все диски на 3-й башне)
function HanoiGame.isWon(towers: {Tower}, diskCount: number): boolean
	return #towers[3] == diskCount
end

-- Получить копию состояния (для отправки клиенту)
function HanoiGame.clone(towers: {Tower}): {Tower}
	local copy = {}
	for i, tower in ipairs(towers) do
		copy[i] = {}
		for _, disk in ipairs(tower) do
			table.insert(copy[i], disk)
		end
	end
	return copy
end

return HanoiGame