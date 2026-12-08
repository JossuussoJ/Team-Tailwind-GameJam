
--------------------------------------------------------------------------------
-- 1. IMPORTS AND SETUP
--------------------------------------------------------------------------------

local composer = require("composer")
local scene = composer.newScene()

local screen = require("scripts.screen")
local ui = require("scripts.ui")
local widget = require("widget")

local buttonSound = audio.loadSound("assets/audio/sfx/nappi.wav")

local buttonResume
local buttonOptions
local buttonMainMenu


--------------------------------------------------------------------------------
-- 2. BUTTON EVENTS
--------------------------------------------------------------------------------

local function buttonEvent(event)

    if event.phase == "ended" then

        local id = event.target.id

        audio.play(buttonSound)

        if id == "resume" then

            Runtime:dispatchEvent({
                name = "resumeGame"
            })

        elseif id == "options" then

            composer.showOverlay("scenes.options", {
                effect = "fade",
                time = 250,
                isModal = true
            })

        elseif id == "mainMenu" then

            composer.hideOverlay("fade", 250)

            composer.gotoScene("scenes.menu", {
                effect = "fade",
                time = 500
            })

        end
    end

    return true
end


--------------------------------------------------------------------------------
-- 3. CREATE BUTTON
--------------------------------------------------------------------------------

local function createButton(parent, id, label, y)

    local button = widget.newButton({

        x = screen.centerX,
        y = y,

        id = id,
        label = label,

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

    parent:insert(button)

    return button
end


--------------------------------------------------------------------------------
-- 4. CREATE PAUSE SCENE
--------------------------------------------------------------------------------

function scene:create(event)

    local sceneGroup = self.view

    -- Dark background overlay
    local background = display.newRect(
        sceneGroup,
        screen.centerX,
        screen.centerY,
        screen.width,
        screen.height
    )

    background:setFillColor(0, 0.5)


    -- Pause window
    local window = display.newRect(
        sceneGroup,
        screen.centerX,
        screen.centerY,
        600,
        600
    )

    window:setFillColor(0, 0.9)


    -- Title
    local title = ui.newTitle({
        parent = sceneGroup,
        text = "PAUSED",
        fontSize = 48,
        rgb = { 1, 0.8, 0.2 }
    })

    title.x = screen.centerX
    title.y = window.y - window.height * 0.5 + title.height * 0.5 + 10


    -- Buttons
    buttonResume = createButton(
        sceneGroup,
        "resume",
        "Resume",
        screen.centerY - 30
    )

    buttonOptions = createButton(
        sceneGroup,
        "options",
        "Options",
        screen.centerY + 70
    )

    buttonMainMenu = createButton(
        sceneGroup,
        "mainMenu",
        "Main Menu",
        screen.centerY + 170
    )

end


--------------------------------------------------------------------------------
-- 5. SHOW PAUSE SCENE
--------------------------------------------------------------------------------

function scene:show(event)
print("PAUSE MENU IS VISIBLE AGAIN")
    if event.phase == "did" then

        buttonResume:setEnabled(true)
        buttonOptions:setEnabled(true)
        buttonMainMenu:setEnabled(true)

    end

end


--------------------------------------------------------------------------------
-- 6. HIDE PAUSE SCENE
--------------------------------------------------------------------------------

function scene:hide(event)
print("PAUSE MENU IS BEING HIDDEN")
    if event.phase == "will" then

        buttonResume:setEnabled(false)
        buttonOptions:setEnabled(false)
        buttonMainMenu:setEnabled(false)

    end

end


--------------------------------------------------------------------------------
-- 7. DESTROY PAUSE SCENE
--------------------------------------------------------------------------------

function scene:destroy(event)

    -- No additional cleanup needed.

end


--------------------------------------------------------------------------------
-- 8. SCENE EVENT LISTENERS
--------------------------------------------------------------------------------

scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)


--------------------------------------------------------------------------------
-- 9. RETURN SCENE
--------------------------------------------------------------------------------

return scene