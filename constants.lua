
shipList = {
{
		model = "Llama",
		cost = 10000,
		hullStrength = 25,
		attack = 10,
		speed = 10,
		maxFuel = 10,
		code = 1
},
{
		model = "Schroedinger",
		cost = 15000,
		hullStrength = 25,
		attack = 5,
		speed = 11,
		maxFuel = 30,
		code = 2
},
{
		model = "Hyena",
		cost = 21000,
		hullStrength = 64,
		attack = 3,
		speed = 0,
		maxFuel = 10,
		code = 3
},
{
		model = "Shark",
		cost = 25000,
		hullStrength = 77,
		attack = 4,
		speed = 0,
		maxFuel = 10,
		code = 4
},
{
		model = "Vendetta",
		cost = 30000,
		hullStrength = 93,
		attack = 5,
		speed = 0,
		maxFuel = 10,
		code = 5
},
{
		model = "Koala",
		cost = 37000,
		hullStrength = 112,
		attack = 6,
		speed = 0,
		maxFuel = 10,
		code = 6
},
{
		model = "Lancelot",
		cost = 45000,
		hullStrength = 135,
		attack = 7,
		speed = 0,
		maxFuel = 10,
		code = 7
},
{
		model = "Ancestor",
		cost = 53000,
		hullStrength = 163,
		attack = 9,
		speed = 0,
		maxFuel = 10,
		code = 8
},
{
		model = "Gawain",
		cost = 64000,
		hullStrength = 196,
		attack = 10,
		speed = 0,
		maxFuel = 10,
		code = 9
},
{
		model = "Quicksilver",
		cost = 78000,
		hullStrength = 237,
		attack = 13,
		speed = 0,
		maxFuel = 10,
		code = 10
},
{
		model = "Phalanx",
		cost = 94000,
		hullStrength = 285,
		attack = 15,
		speed = 0,
		maxFuel = 10,
		code = 11
},
{
		model = "Mule",
		cost = 110000,
		hullStrength = 344,
		attack = 19,
		speed = 0,
		maxFuel = 10,
		code = 12
},
{
		model = "Admonisher",
		cost = 130000,
		hullStrength = 414,
		attack = 22,
		speed = 0,
		maxFuel = 10,
		code = 13
},
{
		model = "Rhino",
		cost = 160000,
		hullStrength = 499,
		attack = 27,
		speed = 0,
		maxFuel = 10,
		code = 14
},
{
		model = "Starbridge",
		cost = 200000,
		hullStrength = 601,
		attack = 33,
		speed = 0,
		maxFuel = 10,
		code = 15
},
{
		model = "Pacifier",
		cost = 240000,
		hullStrength = 724,
		attack = 40,
		speed = 0,
		maxFuel = 10,
		code = 16
},
{
		model = "Vigilance",
		cost = 290000,
		hullStrength = 873,
		attack = 48,
		speed = 0,
		maxFuel = 10,
		code = 17
},
{
		model = "Zebra",
		cost = 340000,
		hullStrength = 1052,
		attack = 58,
		speed = 1,
		maxFuel = 10,
		code = 18
},
{
		model = "Kestrel",
		cost = 420000,
		hullStrength = 1267,
		attack = 70,
		speed = 1,
		maxFuel = 10,
		code = 19
}
}

for i, ship in ipairs(shipList) do
	shipList[ship.model] = ship
end

commodityList = {
	{
		name = "Water",
		baseCost = 50,
		baseStock = 30,
		legal = true,
		expensiveText = "I have heard there is a drought on %s.",
		cheapText = "I have heard there is a new reserve of water found on %s."
	},
	{
		name = "Furs",
		baseCost = 300,
		baseStock = 30,
		legal = true,
		expensiveText = "It is predicted that the climate on %s will become colder.",
		cheapText = "It is predicted that the climate on %s will become warmer."
	},
	{
		name = "Food",
		baseCost = 100,
		baseStock = 60,
		legal = true,
		expensiveText = "There are rumors of a famine on %s.",
		cheapText = "There was a high crop yield this season on %s."
	},
	{
		name = "Ore",
		baseCost = 500,
		baseStock = 30,
		legal = true,
		expensiveText = "There are rumors of war on %s.",
		cheapText = "The governments of %s are predicted to sign a peace agreement."
	},
	{
		name = "Games",
		baseCost = 200,
		baseStock = 10,
		legal = true,
		expensiveText = "The birth rate on %s has increased recently.",
		cheapText = "The birth rate on %s is steadily decreasing."
	},
	{
		name = "Guns",
		baseCost = 900,
		baseStock = 30,
		legal = true,
		expensiveText = "Terrorism on %s is on the rise.",
		cheapText = "It looks like terrorism on %s is being successfully stamped out."
	},
	{
		name = "Medicine",
		baseCost = 500,
		baseStock = 30,
		legal = true,
		expensiveText = "I heard about a terrible plague spreading on %s.",
		cheapText = "It seems that %s has successfully controlled the recent virus outbreak."
	},
	{
		name = "Computers",
		baseCost = 800,
		baseStock = 60,
		legal = true,
		expensiveText = "There was a technological collapse on %s.",
		cheapText = "I have heard about a technological boom on %s."
	},
	{
		name = "Narcotics",
		baseCost = 2500,
		baseStock = 10,
		legal = true,
		expensiveText = "Drugs addiction rates are high on %s.",
		cheapText = "Local governments have successfully managed drug addiction on %s."
	},
	{
		name = "Machinery",
		baseCost = 1000,
		baseStock = 30,
		legal = true,
		expensiveText = "The governments of %s are attempting to rapidly industrialize.",
		cheapText = "The governments of %s are focusing resources on agriculture instead of industry."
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
	shipyard = { "Llama", "Hyena", "Shark" },
	startingCoordinates = { x = 100, y = 100 },
	lawfulRating = 0.5,
	code = 1,
	yearTime = 88
},
{
	name = "Venus",
	shipyard = { "Llama", "Hyena", "Shark" },
	startingCoordinates = { x = 122, y = 122 },
	lawfulRating = 0.75,
	code = 2,
	yearTime = 225
}, 
{
	name = "Earth",
	shipyard = { "Llama", "Hyena", "Shark" },
	startingCoordinates = { x = 140, y = 140 },
	lawfulRating = 0.9,
	code = 3,
	yearTime = 365
},
{
	name = "Mars",
	shipyard = { "Llama", "Hyena", "Shark" },
	startingCoordinates = { x = 174, y = 174 },
	lawfulRating = 0.85,
	code = 4,
	yearTime = 687
},
{
	name = "Jupiter",
	shipyard = { "Llama", "Hyena", "Shark" },
	startingCoordinates = { x = 416, y = 416 },
	lawfulRating = 0.5,
	code = 5,
	yearTime = 4333
},
{
	name = "Saturn",
	shipyard = { "Llama", "Hyena", "Shark" },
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
