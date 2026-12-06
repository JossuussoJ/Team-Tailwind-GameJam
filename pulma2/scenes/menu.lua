-- TYÖN ALLA --

-- comp --
local composer = require( "composer" )

-- objektit --
local scene = composer.newScene()
local screen = require( "scripts.screen" )
local ui = require( "scripts.ui" )
local widget = require( "widget" )

local bgm = audio.loadStream( "assets/audio/music/theme.mp3" )
local sound = audio.loadSound( "assets/audio/sfx/nappi.wav" )

local buttonPlay
local buttonOptions
local buttonExit

---------------------------------------------------------------------
-- Funcs --
---------------------------------------------------------------------

local function menuListener( event )
	if event.phase == "ended" then
		local id = event.target.id
		-- print( id )

		if id == "play" then
			audio.play(sound) -- Viipaleen "nappi-ääni" --
			composer.gotoScene( "scenes.levelSelect", { effect = "fade", time = 500 } )
			

		elseif id == "options" then
			audio.play(sound) -- Viipaleen "nappi-ääni" --
			composer.showOverlay( "scenes.options", {
				isModal = true,
				effect = "fade",
				time = 250
			} )

		elseif id == "exit" then
			audio.play(sound) -- Viipaleen "nappi-ääni" --
			native.requestExit()

		end
	end
	return true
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

	-- Taustan sommittelu --
	local scale = math.max( screen.width/background.width, screen.height/background.height )
	background.xScale, background.yScale = scale, scale

	local title = ui.newTitle({
		parent = sceneGroup,
		text = "- RUN FOR IT -",
		fontSize = 70,
		rgb = { 1, 1, 1 },
	})
	title.x = screen.centerX
	title.y = screen.minY + title.height*0.5 + 10

		-- Menun napit --
	buttonPlay = widget.newButton(
		{
			x = 610,
			y = 360,
			id = "play",
			label = "X",
			labelColor = { default={ 0,0.01 }, over={ 1 } },
			onEvent = menuListener,
			fontSize = 120,
			font = "assets/fonts/tst.ttf",
			shape = 0.1,
			fillColor = { default={ 0, 0.000000001 }, over={ 0, 0.000000001 } },
			isEnabled = false,
		}
	)
	sceneGroup:insert( buttonPlay )

	buttonOptions = widget.newButton(
		{
			x = 980,
			y = 480,
			id = "options",
			label = "⚙",
			labelColor = { default={ 0.9 }, over={ 1 } },
			onEvent = menuListener,
			fontSize = 70,
			font = "assets/fonts/tst.ttf",
			shape = "rect",
			fillColor = { default={ 0, 0 }, over={ 0, 0.9 } },
			isEnabled = false,
		}
	)
	sceneGroup:insert( buttonOptions )

	buttonExit = widget.newButton(
		{
			x = 980,
			y = 600,
			id = "exit",
			label = "➜]",
			labelColor = { default={ 0.9 }, over={ 1 } },
			onEvent = menuListener,
			fontSize = 70,
			font = "assets/fonts/tst.ttf",
			shape = "rect",
			fillColor = { default={ 0, 0 }, over={ 0, 0.9 } },
			isEnabled = false,
		}
	)
	sceneGroup:insert( buttonExit )

end

-- show: kutsutaan kun scene on luotu mutta ei vielä näytetty.
function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase

	if ( phase == "will" ) then
		-- Ajetaan ennen kuin scene tulee näkyviin.


	elseif ( phase == "did" ) then
		-- Ajetaan heti kun scene näkyy pelaajalle.
		buttonPlay:setEnabled( true )
		buttonOptions:setEnabled( true )
		buttonExit:setEnabled( true )

		-- Jos taustamusiikki oli päällä ennen menua, niin jatketaan sen soittamista.
		local isBGMPlaying = audio.isChannelPlaying( 1 )
		if not isBGMPlaying then
			audio.play( bgm, { channel=1, loops=-1 } )
		end
	end
end


-- hide: kutsutaan kun näkyvä scene halutaan piilottaa.
function scene:hide( event )
	local sceneGroup = self.view
	local phase = event.phase

	if ( phase == "will" ) then
		-- ennen skenen katoamista --
		buttonPlay:setEnabled( false )
		buttonOptions:setEnabled( false )
		buttonExit:setEnabled( false )


	elseif ( phase == "did" ) then
		-- kun skene katoaa --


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
