
function writeSave()
	local saveVals = {}

	saveVals[1] = 101
	saveVals[2] = player.credits
	for i=3,11 do
		local commodityId = commodityList[i-2].name
		saveVals[i] = player.commodities[commodityId]
	end

	saveVals[12] = shipList[player.ship.model].code
	saveVals[13] = player.planet.code
	saveVals[14] = absoluteDay

	for i, val in ipairs(saveVals) do
		pmem(i, val)
	end
end

function getCommoditySprite(code)
	if (code >= 1 and code <= 8) then
		return 2 * code + 254
	else
		return 2 * code + 270
	end
end

function renderPage(pageId)
	cls(13)

	if (page == nil) then return end

	local lrArrowHeight
	if (page.level == 1) then
		lrArrowHeight = 110
	elseif (page.level == 2) then
		lrArrowHeight = 85
	else
		lrArrowHeight = 60
	end

	spr(481, 20, lrArrowHeight, 0, 2, 0, 0, 1, 1)
	spr(480, 36, lrArrowHeight, 0, 2, 0, 0, 1, 1)
	spr(480, 188, lrArrowHeight, 0, 2, 1, 0, 1, 1)

	local maxOptions = #page.options
	for i=maxOptions, 1, -1 do
		local optionList = page.options[i]
		if (i == 1) then
			print(optionList[page.selections[i]], 68, 116)
		elseif (i == 2) then
			print(optionList[page.selections[i]], 68, 91)
		elseif (i == 3) then
			print(optionList[page.selections[i]], 68, 66)
		end
	end

	if (warp == nil) then
		print("Planet: " .. player.planet.name, 150, 10)
	end

	if (actionError ~= nil) then
		print("Error: " .. actionError, 68, 48)
	end

	if (page.id == "Commodities") then
		local commodityId = getSelection(page, 3)
		local commodity = commodityList[commodityId]
		print("Stock: " .. player.planet.commodities[commodityId], 10, 10)
		print("Unit Cost: " .. player.planet.commodityRates[commodityId] * commodity.baseCost, 10, 20)
		print("In Inventory: " .. player.commodities[commodityId], 10, 30)
		print("Credits: " .. string.format("%d", math.floor(player.credits)), 10, 40)
		spr(getCommoditySprite(commodity.code), 138, 60, 0, 1, 0, 0, 2, 2)
	elseif (page.id == "Warp") then
		local id = getSelection(page, 3)
		local targetPlanet = planetList[id]
		local distance = calculatePlanetDistance(player.planet, targetPlanet)
		print("Distance: " .. string.format("%d", math.floor(distance)) .. "m Miles", 10, 10)
		print("Fuel: " .. tostring(player.ship.fuel) .. " / " .. tostring(player.ship.maxFuel), 10, 20)
		print("Fuel Cost: " .. string.format("%d", math.floor(distance / 10)), 10, 30)
	elseif (page.id == "Services") then
		local serviceId = getSelection(page, 2)
		local serviceCost = serviceList[serviceId].cost
		print("Hull Condition: " .. string.format("%d", math.floor(100 * player.ship.hullHealth / player.ship.hullStrength)) .. "%", 10, 10)
		print("Fuel: " .. tostring(player.ship.fuel) .. " / " .. tostring(player.ship.maxFuel), 10, 20)
		print("Service Cost: " .. tostring(serviceCost), 10, 30)
		print("Credits: " .. string.format("%d", math.floor(player.credits)), 10, 40)
	end
end

t=0

function TIC()
	if (not gameLoaded) then
		local initVals = {}
		for i=1,13 do
			initVals[i] = pmem(i)
		end
		tryContinueGame(initVals)
		gameLoaded = true
	end

	if (exitGame) then
		exit()
	end

	renderPage()

	if (warp ~= nil and page == nil) then
		continueWarp(false)
	elseif btnp(0) then
		onButtonPress("up")
	elseif btnp(1) then
		onButtonPress("down")
	elseif btnp(2) then
		onButtonPress("left")
	elseif btnp(3) then
		onButtonPress("right")
	elseif btnp(4) then
		onButtonPress("a")
	elseif btnp(5) then
		onButtonPress("b")
	elseif btnp(6) then
		onButtonPress("x")
	elseif btnp(7) then
		onButtonPress("y")
	end

	t=t+1
end
