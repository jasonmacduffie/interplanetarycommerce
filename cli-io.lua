
function printCursor(page)
	local maxOptions = #page.options
	for i=maxOptions, 1, -1 do
		local optionList = page.options[i]
		if (i == page.level) then
			io.write("O  < ")
		else
			io.write("   < ")
		end
		io.write(optionList[page.selections[i]])
		print(" >")
	end
end

function renderPlanetServicesScreen()
	local serviceId = getSelection(page, 2)
	local serviceCost = serviceList[serviceId].cost
	print("Hull Condition: " .. string.format("%d", math.floor(100 * player.ship.hullHealth / player.ship.hullStrength)) .. "%")
	print("Fuel: " .. tostring(player.ship.fuel) .. " / " .. tostring(player.ship.maxFuel))
	print("Service Cost: " .. tostring(serviceCost))
	print("Credits: " .. player.credits)
end

function renderPlanetWarpScreen()
	local id = getSelection(page, 3)
	local targetPlanet = planetList[id]
	local distance = calculatePlanetDistance(player.planet, targetPlanet)
	print("Distance: " .. tostring(distance) .. " Miles")
end

function renderPlanetBuyScreen(page, planet, player)
	local commodityId = getSelection(page, 3)
	local commodity = commodityList[commodityId]
	print("Stock: " .. planet.commodities[commodityId])
	print("Unit Cost: " .. planet.commodityRates[commodityId] * commodity.baseCost)
	print("In Inventory: " .. player.commodities[commodityId])
	print("Credits: " .. player.credits)
end

function processInput()
	if (warp == nil) then
		print(player.planet.name)
		print("===")
	end
	if (page.id == "buy") then
		renderPlanetBuyScreen(page, player.planet, player)
	elseif (page.id == "warp") then
		renderPlanetWarpScreen()
	elseif (page.id == "services") then
		renderPlanetServicesScreen()
	end
	printCursor(page)
	io.write("> ")
	local inputCommand = io.read()
	onButtonPress(inputCommand)
end

repeat
	if (warp ~= nil and page == nil) then
		continueWarp(false)
	else
		processInput()
	end
until (exitGame)
