
local composer = require("composer")
local scene = composer.newScene()

local screen = require("scripts.screen")
local ui = require("scripts.ui")
local widget = require("widget")

local buttonSound = audio.loadSound("assets/audio/sfx/nappi.wav")

local buttonMenu
local buttonNext
local buttonSound = audio.loadSound("assets/audio/sfx/nappi.wav")
local victorySound = audio.loadSound("assets/audio/sfx/win.wav")

local function buttonEvent(event)

    if event.phase == "ended" then

        local id = event.target.id

        audio.play(buttonSound)

        if id == "menu" then

            composer.hideOverlay("fade", 250)

            composer.gotoScene("scenes.menu", {
                effect = "fade",
                time = 500
            })

        elseif id == "next" then

            print("NEXT LEVEL COMING SOON!")

        end
    end

    return true
end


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


function scene:create(event)

    local sceneGroup = self.view

    local background = display.newRect(
        sceneGroup,
        screen.centerX,
        screen.centerY,
        screen.width,
        screen.height
    )

    background:setFillColor(0, 0.5)

    local window = display.newRect(
        sceneGroup,
        screen.centerX,
        screen.centerY,
        600,
        600
    )

    window:setFillColor(0, 0.9)

    local title = ui.newTitle({
        parent = sceneGroup,
        text = "SUCCESS!",
        fontSize = 48,
        rgb = { 1, 0.8, 0.2 }
    })

    title.x = screen.centerX
    title.y = window.y - window.height * 0.5 + title.height * 0.5 + 10

    buttonNext = createButton(
        sceneGroup,
        "next",
        "Next Level",
        screen.centerY - 30
    )

    buttonMenu = createButton(
        sceneGroup,
        "menu",
        "Main Menu",
        screen.centerY + 70
    )

end


function scene:show(event)

    if event.phase == "did" then

        audio.play(victorySound)

        buttonNext:setEnabled(true)
        buttonMenu:setEnabled(true)

    end

end


function scene:hide(event)

    if event.phase == "will" then

        buttonNext:setEnabled(false)
        buttonMenu:setEnabled(false)

    end

end


function scene:destroy(event)
end


scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

return scene
