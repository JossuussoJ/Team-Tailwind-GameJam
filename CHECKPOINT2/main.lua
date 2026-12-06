display.setStatusBar( display.HiddenStatusBar )
display.setDefault("magTextureFilter", "nearest")
display.setDefault("minTextureFilter", "nearest")

------------------------------------------------------------

-- pelin asetukset & userdata --
local loadsave = require( "scripts.loadsave" )
local userdata = loadsave.load( "userdata.json" )

-- incase ei userdataa--
if not userdata then
	userdata = require( "data.defaultSettings" )
	loadsave.save( userdata, "userdata.json" )
end

-- userdata loadsave-moduuliin --
loadsave.userdata = {}
for k, v in pairs( userdata ) do
	loadsave.userdata[k] = v
end

local sfx = require( "scripts.sfx" )
sfx.update()

if loadsave.userdata["fullscreen"] then
	native.setProperty( "windowMode", "fullscreen" )
else
	native.setProperty( "windowMode", "normal" )
end

------------------------------------------------------------

-- menuuuun --
local composer = require( "composer" )

-- scenejen välille automaattinen muistinhallinta --
composer.recycleOnSceneChange = true
-- composer.gotoScene( "scenes.menu", { effect = "fade", time = 500 } )

-- Testataan suoraan pelinäkymää:
composer.gotoScene( "scenes.game", {
	effect = "fade",
	time = 0, -- Ladataan kenttä heti.
	params = {
		level = "tutorial.json"
	}
})
