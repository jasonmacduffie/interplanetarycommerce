
shipList = {{
		model = "llama",
		cost = 10000,
		hullStrength = 25,
		attack = 10,
		speed = 10,
		maxFuel = 10,
		code = 1
}}

for i, ship in ipairs(shipList) do
	shipList[ship.model] = ship
end

commodityList = {
	{
		name = "Water",
		baseCost = 50,
		baseStock = 30,
		legal = true
	},
	{
		name = "Furs",
		baseCost = 300,
		baseStock = 30,
		legal = true
	},
	{
		name = "Food",
		baseCost = 100,
		baseStock = 60,
		legal = true
	},
	{
		name = "Ore",
		baseCost = 500,
		baseStock = 30,
		legal = true
	},
	{
		name = "Games",
		baseCost = 200,
		baseStock = 10,
		legal = true
	},
	{
		name = "Guns",
		baseCost = 900,
		baseStock = 30,
		legal = true
	},
	{
		name = "Medicine",
		baseCost = 500,
		baseStock = 30,
		legal = true
	},
	{
		name = "Computers",
		baseCost = 800,
		baseStock = 60,
		legal = true
	},
	{
		name = "Narcotics",
		baseCost = 2500,
		baseStock = 10,
		legal = true
	},
	{
		name = "Machinery",
		baseCost = 1000,
		baseStock = 30,
		legal = true
	}
}

for i, commodity in ipairs(commodityList) do
	commodityList[commodity.name] = commodity
	commodity.code = i
end

serviceList = {
	{
		name = "Repair Ship",
		cost = 100
	},
	{
		name = "Refuel Ship",
		cost = 102
	},
	{
		name = "Sleep 1 Night",
		cost = 1
	},
	{
		name = "Sleep 10 Nights",
		cost = 10
	}
}

for i, service in ipairs(serviceList) do
	serviceList[service.name] = service
end

sun = {
	name = "Sun",
	coordinates = { x = 79, y = 79 }
}

planetList = {
{
	name = "Mercury",
	shipyard = { "llama", "vulture", "hydra" },
	startingCoordinates = { x = 100, y = 100 },
	lawfulRating = 0.5,
	code = 1,
	yearTime = 88
},
{
	name = "Venus",
	shipyard = { "llama", "vulture", "hydra" },
	startingCoordinates = { x = 122, y = 122 },
	lawfulRating = 0.75,
	code = 2,
	yearTime = 225
}, 
{
	name = "Earth",
	shipyard = { "llama", "vulture", "hydra" },
	startingCoordinates = { x = 140, y = 140 },
	lawfulRating = 0.9,
	code = 3,
	yearTime = 365
},
{
	name = "Mars",
	shipyard = { "llama", "vulture", "hydra" },
	startingCoordinates = { x = 174, y = 174 },
	lawfulRating = 0.85,
	code = 4,
	yearTime = 687
},
{
	name = "Jupiter",
	shipyard = { "llama", "vulture", "hydra" },
	startingCoordinates = { x = 416, y = 416 },
	lawfulRating = 0.5,
	code = 5,
	yearTime = 4333
},
{
	name = "Saturn",
	shipyard = { "llama", "vulture", "hydra" },
	startingCoordinates = { x = 800, y = 800 },
	lawfulRating = 0.3,
	code = 6,
	yearTime = 10756
}
}

for i, planet in ipairs(planetList) do
	planetList[planet.name] = planet
	planet.credits = 1e100
	planet.coordinates = {}
	planet.coordinates.x = planet.startingCoordinates.x
	planet.coordinates.y = planet.startingCoordinates.y
	planet.commodityList = {}
	planet.commodities = {}
	planet.commodityRates = {}
	for j, commodity in ipairs(commodityList) do
		table.insert(planet.commodityList, commodity.name)
		planet.commodityRates[commodity.name] = 1
		planet.commodities[commodity.name] = commodity.baseStock
	end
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

commodityResaleFactor = 0.5
shipResaleFactor = 0.5
