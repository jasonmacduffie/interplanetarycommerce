
shipList = {{
		model = "llama",
		cost = 10000,
		hullStrength = 25,
		attack = 10,
		speed = 10,
		maxFuel = 10
}}

for i, ship in pairs(shipList) do
	shipList[ship.model] = ship
end

planetList = {{
	name = "Mercury",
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
	coordinates = { x = 100, y = 100 },
	lawfulRating = 0.5
}, {
	name = "Venus",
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
	coordinates = { x = 122, y = 122 },
	lawfulRating = 0.75
}, 
{
	name = "Earth",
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
	coordinates = { x = 140, y = 140 },
	lawfulRating = 0.9
},
{
	name = "Mars",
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
	coordinates = { x = 174, y = 174 },
	lawfulRating = 0.85
},
{
	name = "Jupiter",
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
	coordinates = { x = 416, y = 416 },
	lawfulRating = 0.5
},
{
	name = "Saturn",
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
	coordinates = { x = 800, y = 800 },
	lawfulRating = 0.3
}
}

for i, planet in pairs(planetList) do
	planetList[planet.name] = planet
end

local planetConnections = {
	{ "Mercury", "Venus" },
	{ "Mercury", "Earth" },
	{ "Mercury", "Mars" },
	{ "Venus", "Earth" },
	{ "Venus", "Mars" },
	{ "Earth", "Mars" },
	{ "Mars", "Jupiter" },
	{ "Jupiter", "Saturn" }
}

commodityList = {
	{
		name = "Water",
		baseCost = 100,
		legal = true
	},
	{
		name = "Furs",
		baseCost = 100,
		legal = true
	},
	{
		name = "Food",
		baseCost = 100,
		legal = true
	},
	{
		name = "Ore",
		baseCost = 100,
		legal = true
	},
	{
		name = "Games",
		baseCost = 100,
		legal = true
	},
	{
		name = "Guns",
		baseCost = 100,
		legal = true
	},
	{
		name = "Medicine",
		baseCost = 100,
		legal = true
	},
	{
		name = "Technology",
		baseCost = 100,
		legal = true
	},
	{
		name = "Narcotics",
		baseCost = 100,
		legal = true
	},
	{
		name = "Robots",
		baseCost = 100,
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

commodityResaleFactor = 0.5
shipResaleFactor = 0.5
