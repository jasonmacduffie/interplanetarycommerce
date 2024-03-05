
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

function renderPlanetBuyScreen(planet)
	print("Hello")
end

renderPlanetBuyScreen(myPlanet)
