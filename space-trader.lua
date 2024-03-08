
myPlayer = {
	credits = 0,
	commodities = {
		ore = 0,
		medical = 0
	}
}

myShip = {
	model = "llama",
	hullHealth = 25,
	hullStrength = 25,
	attack = 10,
	speed = 10,
	fuel = 10,
	maxFuel = 10
}

myPlanetList = {{
	name = "Sol",
	credits = 1e100,
	commodityRates = {
		ore = 1.1,
		medical = 2.5
	},
	commodityList = { "ore", "medical" },
	commodities = {
		ore = 10,
		medical = 10
	},
	shipyard = { "llama", "vulture", "hydra" },
	outfitter = { "gun1", "gun2" },
	coordinates = { x = 100, y = 100 },
	lawfulRating = 0.75
}, {
	name = "Proxima",
	credits = 1e100,
	commodityRates = {
		ore = 1.9,
		medical = 9.5
	},
	commodityList = { "ore", "medical" },
	commodities = {
		ore = 20,
		medical = 50
	},
	shipyard = { "llama", "vulture", "hydra" },
	outfitter = { "gun1", "gun2" },
	coordinates = { x = 120, y = 110 },
	lawfulRating = 0.75
}, {
	name = "Alfasen",
	credits = 1e100,
	commodityRates = {
		ore = 1.1,
		medical = 2.5
	},
	commodityList = { "ore", "medical" },
	commodities = {
		ore = 10,
		medical = 10
	},
	shipyard = { "llama", "vulture", "hydra" },
	outfitter = { "gun1", "gun2" },
	coordinates = { x = 170, y = 130 },
	lawfulRating = 0.75
}}

for i, planet in pairs(myPlanetList) do
	myPlanetList[planet.name] = planet
end

myPlanetConnections = {
	{ "Sol", "Proxima" },
	{ "Proxima", "Alfasen" }
}

myPlanet = myPlanetList[1]

commodityList = {
	{
		id = "ore",
		name = "Ore",
		baseCost = 100,
		legal = true
	},
	{
		id = "medical",
		name = "Medical Supplies",
		baseCost = 1000,
		legal = true
	}
}

for i, commodity in pairs(commodityList) do
	commodityList[commodity.id] = commodity
end

serviceList = {
	{
		id = "Repair Ship",
		cost = 100
	},
	{
		id = "Refuel Ship",
		cost = 102
	}
}

for i, service in pairs(serviceList) do
	serviceList[service.id] = service
end

resaleFactor = 0.5

globalState = {
	planet = myPlanet,
	player = myPlayer,
	planets = myPlanetList,
	ship = myShip,
	planetConnections = myPlanetConnections
}

math.randomseed(12345)

function gameOverScreen()
	print("THE GAME IS OVER")
end

function performAttack(ship1, ship2)
	local hitChance = 0.75
	if (math.random() < hitChance) then
		ship2.hullHealth = ship2.hullHealth - ship1.attack
	end
end

function purchaseServices(globalState)
	local cursor = globalState.cursor
	local action = getSelection(cursor, 2)
	local cost = serviceList[action].cost
	if (action == "Repair Ship") then
		globalState.ship.hullHealth = globalState.ship.hullStrength
		globalState.player.credits = globalState.player.credits - cost
	elseif (action == "Refuel Ship") then
		globalState.ship.fuel = globalState.ship.maxFuel
		globalState.player.credits = globalState.player.credits - cost
	end
end

function engageEnemy(globalState)
	local cursor = globalState.cursor
	local action = getSelection(cursor, 2)
	if (action == "Flee") then
		local flightChance = 1 - math.min(0.8, globalState.ship.speed / globalState.enemyShip.speed)
		if (math.random() < flightChance) then
			continueWarp(globalState, true)
		else
			performAttack(globalState.enemyShip, globalState.ship)
			if (globalState.ship.hullHealth <= 0) then
				gameOverScreen()
				return
			end
		end
	elseif (action == "Surrender") then
		globalState.player.credits = globalState.player.credits * 0.1
		continueWarp(globalState, true)
	else
		performAttack(globalState.ship, globalState.enemyShip)
		if (globalState.enemyShip.hullHealth <= 0) then
			continueWarp(globalState, true)
		else
			performAttack(globalState.enemyShip, globalState.ship)
			if (globalState.ship.hullHealth <= 0) then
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
	globalState.enemyShip = {
		model = "llama",
		hullHealth = 25,
		hullStrength = 25,
		attack = 10,
		speed = 10
	}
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
			globalState.ship.fuel = globalState.ship.fuel - 1
			globalState.warp.iter = globalState.warp.iter + 1
		end
	else
		changeCursor(globalState, "buy")
		globalState.planet = target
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

function initiateWarp(cursor, planet, player)
	local id = getSelection(cursor, 3)
	local targetPlanet = globalState.planets[id]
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
	for i, con in pairs(globalState.planetConnections) do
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
				globalState.planet.commodityList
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
				getNeighbors(globalState, globalState.planet.name)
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

function printCursor(cursor)
	local maxOptions = #cursor.options
	for i=maxOptions, 1, -1 do
		local optionList = cursor.options[i]
		if (i == cursor.level) then
			io.write("O  < ")
		else
			io.write("   < ")
		end
		io.write(optionList[cursor.selections[i]])
		print(" >")
	end
end

function renderPlanetServicesScreen(globalState)
	local serviceId = getSelection(globalState.cursor, 2)
	local serviceCost = serviceList[serviceId].cost
	print("Hull Condition: " .. string.format("%d", math.floor(100 * globalState.ship.hullHealth / globalState.ship.hullStrength)) .. "%")
	print("Fuel: " .. tostring(globalState.ship.fuel) .. " / " .. tostring(globalState.ship.maxFuel))
	print("Service Cost: " .. tostring(serviceCost))
	print("Credits: " .. globalState.player.credits)
end

function renderPlanetWarpScreen(globalState)
	local id = getSelection(globalState.cursor, 3)
	local targetPlanet = globalState.planets[id]
	local distance = calculatePlanetDistance(globalState.planet, targetPlanet)
	print("Distance: " .. tostring(distance) .. " Miles")
end

function renderPlanetBuyScreen(cursor, planet, player)
	local commodityId = getSelection(cursor, 3)
	local commodity = commodityList[commodityId]
	print("Stock: " .. planet.commodities[commodityId])
	print("Unit Cost: " .. planet.commodityRates[commodityId] * commodity.baseCost)
	print("In Inventory: " .. player.commodities[commodityId])
	print("Credits: " .. player.credits)
end

function transactCommodity(cursor, planet, player)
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

local exitGame = false
changeCursor(globalState, "buy")

function processInput()
	local cursor = globalState.cursor
	if (globalState.warp == nil) then
		print(globalState.planet.name)
		print("===")
	end
	if (cursor.id == "buy") then
		renderPlanetBuyScreen(cursor, globalState.planet, globalState.player)
	elseif (cursor.id == "warp") then
		renderPlanetWarpScreen(globalState)
	elseif (cursor.id == "services") then
		renderPlanetServicesScreen(globalState)
	end
	printCursor(globalState.cursor)
	io.write("> ")
	local inputCommand = io.read()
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
			changeCursor(globalState, cursor.options[1][cursor.selections[1]])
		end
	elseif (inputCommand == "right") then
		if (cursor.selections[cursor.level] < #cursor.options[cursor.level]) then
			cursor.selections[cursor.level] = cursor.selections[cursor.level] + 1
		else
			cursor.selections[cursor.level] = 1
		end
		if (cursor.level == 1) then
			changeCursor(globalState, cursor.options[1][cursor.selections[1]])
		end
	elseif (inputCommand == "a" and cursor.level == 2) then
		if (cursor.id == "buy") then
			transactCommodity(cursor, globalState.planet, globalState.player)
		elseif (cursor.id == "warp") then
			initiateWarp(cursor, globalState.planet, globalState.player)
		elseif (cursor.id == "pirate" or cursor.id == "cop") then
			engageEnemy(globalState)
		elseif (cursor.id == "services") then
			purchaseServices(globalState)
		end
	elseif (inputCommand == "b") then
		exitGame = false
	elseif (inputCommand == "x") then
		exitGame = false
	elseif (inputCommand == "y") then
		exitGame = false
	end
end

repeat
	if (globalState.warp ~= nil and globalState.cursor == nil) then
		continueWarp(globalState, false)
	else
		processInput()
	end
until (exitGame)
