
myPlayer = {
	credits = 0,
	commodities = {
		ore = 0,
		medical = 0
	}
}

myPlanet = {
	credits = 1e100,
	commodityRates = {
		ore = 1.1,
		medical = 2.5
	},
	commodities = {
		ore = 10,
		medical = 10
	},
	shipyard = { "llama", "vulture", "hydra" },
	outfitter = { "gun1", "gun2" }
}

commodityList = {
	{
		id = "ore",
		name = "Ore",
		baseCost = 100
	},
	{
		id = "medical",
		name = "Medical Supplies",
		baseCost = 1000
	}
}

resaleFactor = 0.5

myBuyScreen = {
	cursor = {
		index = 1,
		id = "ore",
		action = "Buy All"
	},
	planet = myPlanet
}

function renderPlanetBuyScreen(buyScreen)
	local planet = buyScreen["planet"]
	local cursor = buyScreen["cursor"]
	for i, commodity in pairs(commodityList) do
		local commodityId = commodity["id"]
		print(commodity["name"])
		print("===")
		print("Stock: " .. planet["commodities"][commodityId])
		print("Cost: " .. planet["commodityRates"][commodityId] * commodity["baseCost"])
		print()
	end
end

function buyCommodity(buyScreen, player)
	local planet = buyScreen["planet"]
	local cursor = buyScreen["cursor"]
	local commodityId = cursor["id"]
	local amount
	if (cursor["action"] == "Buy 1") then
		amount = 1
	else
		amount = planet["commodities"][commodityId]
	end
	genericBuyCommodity(commodityId, amount, planet["commodityRates"][commodityId], player, planet)
end

function genericBuyCommodity(id, amount, unitCost, buyer, seller)
	buyer["commodities"][id] = buyer["commodities"][id] + amount
	seller["commodities"][id] = seller["commodities"][id] - amount
	buyer["credits"] = buyer["credits"] - unitCost * amount
	seller["credits"] = seller["credits"] + unitCost * amount
end

renderPlanetBuyScreen(myBuyScreen)
buyCommodity(myBuyScreen, myPlayer)
renderPlanetBuyScreen(myBuyScreen)
