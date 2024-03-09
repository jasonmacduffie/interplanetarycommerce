
function renderPage(pageId)
	if (page.id == "buy") then
		return 1
	elseif (page.id == "warp") then
		return 2
	elseif (page.id == "services") then
		return 3
	end
end

t=0

function TIC()
	if btnp(0) then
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

	renderPage()

	if (exitGame) then
		exit()
	end

	t=t+1
end
