local composer = require("composer")
local scene = composer.newScene()

local screen = require("scripts.screen")
local ui = require("scripts.ui")
local widget = require("widget")
local loadsave = require("scripts.loadsave")
local sfx = require("scripts.sfx")

local buttonSound = audio.loadSound("assets/audio/sfx/nappi.wav")

local buttonBack


--------------------------------------------------------------------------------
--vut ton--
--------------------------------------------------------------------------------

local function buttonEvent(event)

    if event.phase == "ended" then

        local id = event.target.id

        -- paskapäämenubuttonpaska --
        if id == "back" then

    audio.play(buttonSound)

    composer.hideOverlay("fade", 250)

    timer.performWithDelay(300, function()

        if composer.getSceneName("current") == "scenes.game" then

            composer.showOverlay("scenes.pause", {
                effect = "fade",
                time = 250,
                isModal = true
            })

        end

    end)

end
    end

    return true
end


--------------------------------------------------------------------------------
--vola--
--------------------------------------------------------------------------------

local function sliderListener(event)

    if event.phase == "ended" then

        local id = event.target.id
        local value = event.value

        -- Save the new volume setting
        loadsave.userdata[id] = value
        loadsave.save(loadsave.userdata, "userdata.json")

        -- Apply the new audio volumes
        sfx.update()

    end
end

--------------------------------------------------------------------------------
--optifine--
--------------------------------------------------------------------------------

function scene:create(event)

    local sceneGroup = self.view

    --overlay bg--
    local background = display.newRect(
        sceneGroup,
        screen.centerX,
        screen.centerY,
        screen.width,
        screen.height
    )

    background:setFillColor(0, 0.5)


    -- Options window --
    local window = display.newRect(
        sceneGroup,
        screen.centerX,
        screen.centerY,
        600,
        600
    )

    window:setFillColor(0, 0.9)


    -- Title --
    local title = ui.newTitle({
        parent = sceneGroup,
        text = "Options",
        fontSize = 48,
        rgb = { 1, 0.8, 0.2 }
    })

    title.x = screen.centerX
    title.y = window.y - window.height * 0.5 + title.height * 0.5 + 10


    --------------------------------------------------------------------------------
    -- colym
    --------------------------------------------------------------------------------

    -- master--
    local sliderMasterVolume = widget.newSlider({
        x = display.contentCenterX,
        y = 180,
        id = "masterVolume",
        width = 320,
        value = loadsave.userdata["masterVolume"],
        listener = sliderListener
    })

    sceneGroup:insert(sliderMasterVolume)

    local titleMasterVolume = ui.newTitle({
        parent = sceneGroup,
        text = "Master Volume",
        fontSize = 32,
        rgb = { 1, 1, 1 }
    })

    titleMasterVolume.x = screen.centerX
    titleMasterVolume.y = sliderMasterVolume.y - sliderMasterVolume.height - 6


    -- Musa --
    local sliderMusicVolume = widget.newSlider({
        x = display.contentCenterX,
        y = sliderMasterVolume.y + sliderMasterVolume.height + 70,
        id = "musicVolume",
        width = 320,
        value = loadsave.userdata["musicVolume"],
        listener = sliderListener
    })

    sceneGroup:insert(sliderMusicVolume)

    local titleMusicVolume = ui.newTitle({
        parent = sceneGroup,
        text = "Music Volume",
        fontSize = 32,
        rgb = { 1, 1, 1 }
    })

    titleMusicVolume.x = screen.centerX
    titleMusicVolume.y = sliderMusicVolume.y - sliderMusicVolume.height - 6


    -- SFX --
    local sliderSFXVolume = widget.newSlider({
        x = display.contentCenterX,
        y = sliderMusicVolume.y + sliderMusicVolume.height + 70,
        id = "sfxVolume",
        width = 320,
        value = loadsave.userdata["sfxVolume"],
        listener = sliderListener
    })

    sceneGroup:insert(sliderSFXVolume)

    local titleSFXVolume = ui.newTitle({
        parent = sceneGroup,
        text = "SFX Volume",
        fontSize = 32,
        rgb = { 1, 1, 1 }
    })

    titleSFXVolume.x = screen.centerX
    titleSFXVolume.y = sliderSFXVolume.y - sliderSFXVolume.height - 6

    --------------------------------------------------------------------------------
    -- bäkkii --
    --------------------------------------------------------------------------------

    buttonBack = widget.newButton({
        x = display.contentCenterX,
        y = window.y + window.height * 0.5 - 40,
        id = "back",
        label = "Back",
        labelAlign = "center",
        labelColor = {
            default = { 1, 0.8, 0.2 },
            over = { 1, 0.9, 0.4 }
        },
        onEvent = buttonEvent,
        fontSize = 40,
        font = "assets/fonts/tst.ttf",
        shape = "rect",
        fillColor = {
            default = { 0, 0, 0, 0 },
            over = { 1, 0.8, 0.2, 0.2 }
        },
        isEnabled = false
    })

    sceneGroup:insert(buttonBack)

end


--------------------------------------------------------------------------------
-- opjans--
--------------------------------------------------------------------------------

function scene:show(event)

    if event.phase == "did" then

        buttonBack:setEnabled(true)

        print("OPTIONS OVERLAY IS VISIBLE")

    end

end


--------------------------------------------------------------------------------
-- piilooonn --
--------------------------------------------------------------------------------

function scene:hide(event)

    if event.phase == "will" then

        buttonBack:setEnabled(false)

        print("OPTIONS OVERLAY IS CLOSING")

    end

end


function scene:destroy(event)

    -- No additional cleanup is currently needed.

end

scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

return scene