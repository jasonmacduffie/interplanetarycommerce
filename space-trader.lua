
function newGame()
	player = {
		credits = 0,
		commodities = {
			ore = 0,
			medical = 0
		},
		ship = newShip("llama"),
		planet = planetList[1]
	}

	warp = nil
	cursor = nil
	
	changeCursor("buy")
end

function performAttack(ship1, ship2)
	local hitChance = 0.75
	if (math.random() < hitChance) then
		ship2.hullHealth = ship2.hullHealth - ship1.attack
	end
end

function newShip(shipId)
	local result = {}
	local proto = shipList[shipId]
	result.model = shipId
	result.hullHealth = proto.hullStrength
	result.hullStrength = proto.hullStrength
	result.attack = proto.attack
	result.speed = proto.speed
	result.fuel = proto.maxFuel
	result.maxFuel = proto.maxFuel
	return result
end

function purchaseServices()
	local action = getSelection(cursor, 2)
	local cost = serviceList[action].cost
	if (action == "Repair Ship") then
		player.ship.hullHealth = player.ship.hullStrength
		player.credits = player.credits - cost
	elseif (action == "Refuel Ship") then
		player.ship.fuel = player.ship.maxFuel
		player.credits = player.credits - cost
	end
end

function engageEnemy()
	local action = getSelection(cursor, 2)
	if (action == "Flee") then
		local flightChance = 1 - math.min(0.8, player.ship.speed / warp.enemyShip.speed)
		if (math.random() < flightChance) then
			continueWarp(true)
		else
			performAttack(warp.enemyShip, player.ship)
			if (player.ship.hullHealth <= 0) then
				changeCursor("gameOver")
				return
			end
		end
	elseif (action == "Surrender") then
		player.credits = player.credits * 0.1
		continueWarp(true)
	else
		performAttack(player.ship, warp.enemyShip)
		if (warp.enemyShip.hullHealth <= 0) then
			continueWarp(true)
		else
			performAttack(warp.enemyShip, player.ship)
			if (player.ship.hullHealth <= 0) then
				gameOverScreen()
				return
			end
		end
	end
end

function hasContraband(player)
	for i, stock in pairs(player.commodities) do
		if (stock > 0 and not commodityList[i].legal) then
			return true
		end
	end
	return false
end

function enterPirateCheck()
	warp.enemyShip = newShip("llama")
	cursor = {
		id = "pirate",
		level = 2,
		options = {
			{ "pirate" },
			{ "Flee", "Surrender", "Attack" },
			{ "pirate" }
		},
		selections = {
			1,
			1,
			1
		}
	}
end

function enterCopCheck()
	cursor = {
		id = "cop",
		level = 2,
		options = {
			{ "cop" },
			{ "Flee", "Surrender", "Attack" },
			{ "cop" }
		},
		selections = {
			1,
			1,
			1
		}
	}
end

function continueWarp(guaranteeSafe)
	local source = warp.source
	local target = warp.target
	local copCheckChance
	local pirateCheckChance
	if (guaranteeSafe) then
		copCheckChance = 0
		pirateCheckChance = 0
	else
		copCheckChance = math.max(source.lawfulRating, target.lawfulRating) * 0.25
		pirateCheckChance = (1 - math.min(source.lawfulRating, target.lawfulRating)) * 0.25
	end
	if (warp.iter <= warp.maxIters) then
		if (math.random() < copCheckChance and hasContraband(player)) then
			enterCopCheck()
		elseif (math.random() < pirateCheckChance) then
			enterPirateCheck()
		else
			cursor = nil
			player.ship.fuel = player.ship.fuel - 1
			warp.iter = warp.iter + 1
		end
	else
		changeCursor("buy")
		player.planet = target
		warp = nil
	end
end

function calculatePlanetDistance(planet1, planet2)
	local x1, y1, x2, y2
	x1 = planet1.coordinates.x
	y1 = planet1.coordinates.y
	x2 = planet2.coordinates.x
	y2 = planet2.coordinates.y
	return math.sqrt((y2-y1)*(y2-y1)+(x2-x1)*(x2-x1))
end

function initiateWarp()
	local planet = player.planet
	local id = getSelection(cursor, 3)
	local targetPlanet = planetList[id]
	local distance = calculatePlanetDistance(planet, targetPlanet)
	local maxIters = math.ceil(distance / 10)
	cursor = nil
	warp = {
		source=planet,
		target=targetPlanet,
		maxIters=maxIters,
		iter=1
	}
	continueWarp(true)
end

function getNeighbors(planetId)
	local result = {}
	for i, con in pairs(planetConnections) do
		if (con[1] == planetId) then
			table.insert(result, con[2])
		elseif (con[2] == planetId) then
			table.insert(result, con[1])
		end
	end
	return result
end

function changeCursor(pageId)
	if (pageId == "buy") then
		cursor = {
			id = "buy",
			level = 1,
			options = {
				{ "buy", "warp", "services" },
				{ "Buy All", "Buy 1", "Sell All", "Sell 1" },
				player.planet.commodityList
			},
			selections = {
				1,
				1,
				1
			}
		}
	elseif (pageId == "warp") then
		cursor = {
			id = "warp",
			level = 1,
			options = {
				{ "buy", "warp", "services" },
				{ "Warp Here" },
				getNeighbors(player.planet.name)
			},
			selections = {
				2,
				1,
				1
			}
		}
	elseif (pageId == "services") then
		cursor = {
			id = "services",
			level = 1,
			options = {
				{ "buy", "warp", "services" },
				{ "Repair Ship", "Refuel Ship" }
			},
			selections = {
				3,
				1
			}
		}
	else
		cursor = {
			id = "gameOver",
			level = 1,
			options = {
				{ "gameOver" },
				{ "Try Again" }
			},
			selections = {
				1,
				1
			}
		}
	end
end

function getSelection(cursor, level)
	local options = cursor.options[level]
	return options[cursor.selections[level]]
end

function transactCommodity()
	local planet = player.planet
	local id = getSelection(cursor, 3)
	local action = getSelection(cursor, 2)
	local amount, buyer, seller, unitCost
	if (action == "Buy 1") then
		amount = 1
		buyer = player
		seller = planet
		unitCost = planet.commodityRates[id] * commodityList[id].baseCost
	elseif (action == "Buy All") then
		amount = planet.commodities[id]
		buyer = player
		seller = planet
		unitCost = planet.commodityRates[id] * commodityList[id].baseCost
	elseif (action == "Sell 1") then
		amount = 1
		buyer = planet
		seller = player
		unitCost = planet.commodityRates[id] * commodityList[id].baseCost * resaleFactor
	else
		amount = player.commodities[id]
		buyer = planet
		seller = player
		unitCost = planet.commodityRates[id] * commodityList[id].baseCost * resaleFactor
	end
	buyer.commodities[id] = buyer.commodities[id] + amount
	seller.commodities[id] = seller.commodities[id] - amount
	buyer.credits = buyer.credits - unitCost * amount
	seller.credits = seller.credits + unitCost * amount
end

function onButtonPress(inputCommand)
	if (inputCommand == "exit") then
		exitGame = true
	elseif (inputCommand == "up") then
		if (cursor.level < #cursor.options) then
			cursor.level = cursor.level + 1
		end
	elseif (inputCommand == "down") then
		if (cursor.level > 1) then
			cursor.level = cursor.level - 1
		end
	elseif (inputCommand == "left") then
		if (cursor.selections[cursor.level] > 1) then
			cursor.selections[cursor.level] = cursor.selections[cursor.level] - 1
		else
			cursor.selections[cursor.level] = #cursor.options[cursor.level]
		end
		if (cursor.level == 1) then
			changeCursor(cursor.options[1][cursor.selections[1]])
		end
	elseif (inputCommand == "right") then
		if (cursor.selections[cursor.level] < #cursor.options[cursor.level]) then
			cursor.selections[cursor.level] = cursor.selections[cursor.level] + 1
		else
			cursor.selections[cursor.level] = 1
		end
		if (cursor.level == 1) then
			changeCursor(cursor.options[1][cursor.selections[1]])
		end
	elseif (inputCommand == "a" and cursor.level == 2) then
		if (cursor.id == "buy") then
			transactCommodity()
		elseif (cursor.id == "warp") then
			initiateWarp()
		elseif (cursor.id == "pirate" or cursor.id == "cop") then
			engageEnemy()
		elseif (cursor.id == "services") then
			purchaseServices()
		end
	elseif (inputCommand == "b") then
		exitGame = false
	elseif (inputCommand == "x") then
		exitGame = false
	elseif (inputCommand == "y") then
		exitGame = false
	end
end

newGame()
math.randomseed(12345)
exitGame = false
