
--------------------------------------------------------------------------------
-- 1. DISPLAY SETTINGS
--------------------------------------------------------------------------------

-- Hide the operating system status bar
display.setStatusBar(display.HiddenStatusBar)

-- Use sharp pixel-style textures
display.setDefault("magTextureFilter", "nearest")
display.setDefault("minTextureFilter", "nearest")


--------------------------------------------------------------------------------
-- 2. LOAD PLAYER SETTINGS
--------------------------------------------------------------------------------

local loadsave = require("scripts.loadsave")

-- Load saved user settings
local userdata = loadsave.load("userdata.json")

-- Create default settings if no saved data exists
if not userdata then

    userdata = require("data.defaultSettings")
    loadsave.save(userdata, "userdata.json")

end

-- Copy settings into the loadsave module
loadsave.userdata = {}

for key, value in pairs(userdata) do
    loadsave.userdata[key] = value
end


--------------------------------------------------------------------------------
-- 3. SOUND SETTINGS
--------------------------------------------------------------------------------

local sfx = require("scripts.sfx")

-- Apply saved sound settings
sfx.update()


--------------------------------------------------------------------------------
-- 4. WINDOW SETTINGS
--------------------------------------------------------------------------------

-- Set the window mode using the saved preference

if loadsave.userdata["fullscreen"] then

    native.setProperty("windowMode", "fullscreen")

else

    native.setProperty("windowMode", "normal")

end

--------------------------------------------------------------------------------
-- 5. COMPOSER SETTINGS
--------------------------------------------------------------------------------

local composer = require("composer")

-- Automatically recycle scenes when changing scenes
composer.recycleOnSceneChange = true


--------------------------------------------------------------------------------
-- 6. START GAME
--------------------------------------------------------------------------------

-- Start directly in the tutorial level
composer.gotoScene("scenes.menu", {
    effect = "fade",
    time = 0,

    params = {
        level = "tutorial.json"
    }
})