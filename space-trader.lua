
myPlayer = {
	credits = 0,
	commodities = {
		ore = 0,
		medical = 0
	}
}

myPlanet = {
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

--{"ore", "medical"}

myBuyScreen = {
	cursor = {
		index = 1,
		action = "Buy 1"
	},
	planet = myPlanet
}

function renderPlanetBuyScreen(buyScreen)
	local planet = buyScreen["planet"]
	local cursor = buyScreen["cursor"]
	for i, commodity in pairs(commodityList) do
		local commodityId = commodity["id"]
		print(commodity["name"])
		print("Stock: " .. planet["commodities"][commodityId])
		print("Cost: " .. planet["commodityRates"][commodityId] * commodity["baseCost"])
	end
end

renderPlanetBuyScreen(myBuyScreen)
