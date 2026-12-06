-- TYÖN ALLA --

-- comp --
local composer = require( "composer" )

-- objektit --
local scene = composer.newScene()
local screen = require( "scripts.screen" )
local ui = require( "scripts.ui" )
local widget = require( "widget" )
local levelData = require( "data.levels" )
local sound = audio.loadSound( "assets/audio/sfx/nappi.wav" )

local buttonLevel = {}
local buttonBack

---------------------------------------------------------------------
-- Funcs --
---------------------------------------------------------------------

local function buttonEvent( event )
	if ( "ended" == event.phase ) then
		audio.play(sound) -- Viipaleen "nappi-ääni" --
		local id = event.target.id
		print( id )

		if id == "back" then
			audio.play(sound) -- Viipaleen "nappi-ääni" --
			composer.gotoScene( "scenes.menu", { effect = "fade", time = 500 } )
		
		else
			composer.gotoScene( "scenes.game", { effect = "fade", time = 500,
				params = {
					level = id
				}
			} )
		end
	end
end

--------------------------------------------------------------------------------------
-- scene event -funktiot:
--------------------------------------------------------------------------------------

-- create: kutsutaan kun scene luodaan ensimmäistä kertaa,
-- tai jos se on poistettu ja sitä luodaan uudelleen.
function scene:create( event )
	local sceneGroup = self.view
	-- Tämä koodi ajetaan kun scene on luotu,
	-- mutta sitä ei vielä näytetä ruudulla.

	local background = display.newImage(
		sceneGroup, "assets/images/backgrounds/menu.png",
		screen.centerX,
		screen.centerY
	)

	-- Skaalataan taustakuva peittämään koko ruutu.
	local scale = math.max( screen.width/background.width, screen.height/background.height )
	background.xScale, background.yScale = scale, scale

	local title = ui.newTitle({
		parent = sceneGroup,
		text = "Ready?",
		fontSize = 70,
		rgb = { 1, 1, 1 },
	})
	title.x = screen.centerX
	title.y = screen.minY + title.height*0.5 + 10

	buttonBack = widget.newButton(
		{
			x = 50,
			y = screen.maxY - 40,
			id = "back",
			label = "Back",
			labelColor = { default={ 0.9 }, over={ 1 } },
			onEvent = buttonEvent,
			fontSize = 40,
			font = "assets/fonts/tst.ttf",
			width = 240,
			shape = "rect",
			fillColor = { default={ 0, 0.7 }, over={ 0, 0.9 } },
			isEnabled = false,
		}
	)
	sceneGroup:insert( buttonBack )

		for i = 1, #levelData do
		buttonLevel[i] = widget.newButton(
			{
				x = 610,
				y = 360,
				id = levelData[i].filename,
				label = "X",
				labelColor = { default={ 0,0.01 }, over={ 1 } },
				onEvent = buttonEvent,
				fontSize = 120,
				font = "assets/fonts/tst.ttf",
				width = 0.1,
				shape = "rect",
				fillColor = { default={ 0, 0.000000001 }, over={ 0, 0.000000001 } },
				isEnabled = false,
			}
		)
		sceneGroup:insert( buttonLevel[i] )
	end
end

-- show: kutsutaan kun scene on luotu mutta ei vielä näytetty.
function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase

	if ( phase == "will" ) then
		-- Ajetaan ennen kuin scene tulee näkyviin.


	elseif ( phase == "did" ) then
		-- Ajetaan heti kun scene näkyy pelaajalle.
		buttonBack:setEnabled( true )
		for i = 1, #buttonLevel do
			buttonLevel[i]:setEnabled( true )
		end

	end
end


-- hide: kutsutaan kun näkyvä scene halutaan piilottaa.
function scene:hide( event )
	local sceneGroup = self.view
	local phase = event.phase

	if ( phase == "will" ) then
		-- Ajetaan ennen kuin scene katoaa näkyvistä.
		buttonBack:setEnabled( false )
		for i = 1, #buttonLevel do
			buttonLevel[i]:setEnabled( false )
		end


	elseif ( phase == "did" ) then
		-- Ajetaan heti kun scene on piilotettu.


	end
end


-- destroy: kutsutaan kun scene halutaan poistaa kokonaan.
-- Täällä siivotaan kaikki objektit ja resurssit.
function scene:destroy( event )
	local sceneGroup = self.view
	-- Ajetaan juuri ennen kuin scene tuhotaan.
end


--------------------------------------------------------------------------------------
-- Scene event -listenerit:
-- Voit valita mitä eventtejä haluat kuunnella. Jos et esimerkiksi koskaan
-- poista sceneä, niin silloin "destroy" ei välttämättä ole tarpeellinen.
--------------------------------------------------------------------------------------
scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )
--------------------------------------------------------------------------------------

-- Lopuksi palautetaan scene, jolloin tiedosto toimii Lua-moduulina.
return scene
