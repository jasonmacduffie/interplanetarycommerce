
myPlayer = {
	credits = 0,
	commodities = {
		ore = 0,
		medical = 0
	}
}

myPlanetList = {{
	name = "Sol",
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
}, {
	name = "Proxima",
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
}, {
	name = "Alfasen",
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
}}

myPlanet = myPlanetList[1]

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

myPlanetScreen = {
	cursor = {
		index = 1,
		id = "ore",
		action = "Buy All"
	},
	planet = myPlanet
}

function renderPlanetBuyScreen(planetScreen)
	local planet = planetScreen["planet"]
	local cursor = planetScreen["cursor"]
	for i, commodity in pairs(commodityList) do
		local commodityId = commodity["id"]
		print(commodity["name"])
		print("===")
		print("Stock: " .. planet["commodities"][commodityId])
		print("Cost: " .. planet["commodityRates"][commodityId] * commodity["baseCost"])
		print()
	end
end

function transactCommodity(planetScreen, player)
	local planet = planetScreen["planet"]
	local cursor = planetScreen["cursor"]
	local id = cursor["id"]
	local amount, buyer, seller, unitCost
	if (cursor["action"] == "Buy 1") then
		amount = 1
		buyer = player
		seller = planet
		unitCost = planet["commodityRates"][id]
	elseif (cursor["action"] == "Buy All") then
		amount = planet["commodities"][id]
		buyer = player
		seller = planet
		unitCost = planet["commodityRates"][id]
	elseif (cursor["action"] == "Sell 1") then
		amount = 1
		buyer = planet
		seller = player
		unitCost = planet["commodityRates"][id] * resaleFactor
	else
		amount = player["commodities"][id]
		buyer = planet
		seller = player
		unitCost = planet["commodityRates"][id] * resaleFactor
	end
	buyer["commodities"][id] = buyer["commodities"][id] + amount
	seller["commodities"][id] = seller["commodities"][id] - amount
	buyer["credits"] = buyer["credits"] - unitCost * amount
	seller["credits"] = seller["credits"] + unitCost * amount
end

renderPlanetBuyScreen(myPlanetScreen)
transactCommodity(myPlanetScreen, myPlayer)
renderPlanetBuyScreen(myPlanetScreen)
