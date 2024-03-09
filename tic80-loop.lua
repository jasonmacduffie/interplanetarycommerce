
t=0

function TIC()
	if btnp(0) then
		onButtonpress("up")
	elseif btnp(1) then
		onButtonpress("down")
	elseif btnp(2) then
		onButtonpress("left")
	elseif btnp(3) then
		onButtonpress("right")
	elseif btnp(4) then
		onButtonpress("a")
	elseif btnp(5) then
		onButtonpress("b")
	elseif btnp(6) then
		onButtonpress("x")
	elseif btnp(7) then
		onButtonpress("y")
	end

	if (page.id == "buy") then
		renderPlanetBuyScreen()
	elseif (page.id == "warp") then
		renderPlanetWarpScreen()
	elseif (page.id == "services") then
		renderPlanetServicesScreen()
	end

	if (exitGame) then
		exit()
	end

	t=t+1
end
