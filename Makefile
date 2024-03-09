
all: build/tic80spacetrader.lua

clean:
	rm build/tic80spacetrader.lua

build/tic80spacetrader.lua: header.lua constants.lua space-trader.lua tic80-loop.lua data.lua
	echo "Building tic80spacetrader.lua"
	mkdir -p build
	cat header.lua constants.lua space-trader.lua tic80-loop.lua data.lua > build/tic80spacetrader.lua

install:
	cp build/tic80spacetrader.lua ~/.local/share/com.nesbox.tic/TIC-80/tic80spacetrader.lua

cli: build/cli-game.lua

build/cli-game.lua: constants.lua space-trader.lua cli-io.lua
	echo "Building cli-game.lua"
	mkdir -p build
	cat constants.lua space-trader.lua cli-io.lua > build/cli-game.lua
