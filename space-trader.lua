
function newGame()
	local player = {
		credits = 0,
		commodities = {
			ore = 0,
			medical = 0
		},
		ship = newShip("llama"),
		planet = planetList[1]
	}

	globalState = {
		player = player,
		warp = nil,
		cursor = nil
	}
	
	changeCursor(globalState, "buy")
end

function gameOverScreen()
	print("THE GAME IS OVER")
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

function purchaseServices(globalState)
	local cursor = globalState.cursor
	local action = getSelection(cursor, 2)
	local cost = serviceList[action].cost
	if (action == "Repair Ship") then
		globalState.player.ship.hullHealth = globalState.player.ship.hullStrength
		globalState.player.credits = globalState.player.credits - cost
	elseif (action == "Refuel Ship") then
		globalState.player.ship.fuel = globalState.player.ship.maxFuel
		globalState.player.credits = globalState.player.credits - cost
	end
end

function engageEnemy(globalState)
	local cursor = globalState.cursor
	local action = getSelection(cursor, 2)
	if (action == "Flee") then
		local flightChance = 1 - math.min(0.8, globalState.player.ship.speed / globalState.warp.enemyShip.speed)
		if (math.random() < flightChance) then
			continueWarp(globalState, true)
		else
			performAttack(globalState.warp.enemyShip, globalState.player.ship)
			if (globalState.player.ship.hullHealth <= 0) then
				gameOverScreen()
				return
			end
		end
	elseif (action == "Surrender") then
		globalState.player.credits = globalState.player.credits * 0.1
		continueWarp(globalState, true)
	else
		performAttack(globalState.player.ship, globalState.warp.enemyShip)
		if (globalState.warp.enemyShip.hullHealth <= 0) then
			continueWarp(globalState, true)
		else
			performAttack(globalState.warp.enemyShip, globalState.player.ship)
			if (globalState.player.ship.hullHealth <= 0) then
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

function enterPirateCheck(globalState)
	globalState.warp.enemyShip = newShip("llama")
	globalState.cursor = {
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

function enterCopCheck(globalState)
	globalState.cursor = {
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

function continueWarp(globalState, guaranteeSafe)
	local warp = globalState.warp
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
	if (globalState.warp.iter <= globalState.warp.maxIters) then
		if (math.random() < copCheckChance and hasContraband(globalState.player)) then
			enterCopCheck(globalState)
		elseif (math.random() < pirateCheckChance) then
			enterPirateCheck(globalState)
		else
			globalState.cursor = nil
			globalState.player.ship.fuel = globalState.player.ship.fuel - 1
			globalState.warp.iter = globalState.warp.iter + 1
		end
	else
		changeCursor(globalState, "buy")
		globalState.player.planet = target
		globalState.warp = nil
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

function initiateWarp(globalState)
	local cursor = globalState.cursor
	local planet = globalState.player.planet
	local player = globalState.player
	local id = getSelection(cursor, 3)
	local targetPlanet = planetList[id]
	local distance = calculatePlanetDistance(planet, targetPlanet)
	local maxIters = math.ceil(distance / 10)
	globalState.cursor = nil
	globalState.warp = {
		source=planet,
		target=targetPlanet,
		maxIters=maxIters,
		iter=1
	}
	continueWarp(globalState, true)
end

function getNeighbors(globalState, planetId)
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

function changeCursor(globalState, pageId)
	if (pageId == "buy") then
		globalState.cursor = {
			id = "buy",
			level = 1,
			options = {
				{ "buy", "warp", "services" },
				{ "Buy All", "Buy 1", "Sell All", "Sell 1" },
				globalState.player.planet.commodityList
			},
			selections = {
				1,
				1,
				1
			}
		}
	elseif (pageId == "warp") then
		globalState.cursor = {
			id = "warp",
			level = 1,
			options = {
				{ "buy", "warp", "services" },
				{ "Warp Here" },
				getNeighbors(globalState, globalState.player.planet.name)
			},
			selections = {
				2,
				1,
				1
			}
		}
	else
		globalState.cursor = {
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
	end
end

function getSelection(cursor, level)
	local options = cursor.options[level]
	return options[cursor.selections[level]]
end

function transactCommodity(globalState)
	local cursor = globalState.cursor
	local planet = globalState.player.planet
	local player = globalState.player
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

newGame()

math.randomseed(12345)

local exitGame = false
