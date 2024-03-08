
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
	print("Hull Condition: " .. string.format("%d", math.floor(100 * globalState.player.ship.hullHealth / globalState.player.ship.hullStrength)) .. "%")
	print("Fuel: " .. tostring(globalState.player.ship.fuel) .. " / " .. tostring(globalState.player.ship.maxFuel))
	print("Service Cost: " .. tostring(serviceCost))
	print("Credits: " .. globalState.player.credits)
end

function renderPlanetWarpScreen(globalState)
	local id = getSelection(globalState.cursor, 3)
	local targetPlanet = planetList[id]
	local distance = calculatePlanetDistance(globalState.player.planet, targetPlanet)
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

function processInput()
	local cursor = globalState.cursor
	if (globalState.warp == nil) then
		print(globalState.player.planet.name)
		print("===")
	end
	if (cursor.id == "buy") then
		renderPlanetBuyScreen(cursor, globalState.player.planet, globalState.player)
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
			transactCommodity(cursor, globalState.player.planet, globalState.player)
		elseif (cursor.id == "warp") then
			initiateWarp(cursor, globalState.player.planet, globalState.player)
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
