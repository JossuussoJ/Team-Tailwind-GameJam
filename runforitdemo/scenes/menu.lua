local composer = require("composer")
local scene = composer.newScene()

local screen = require("scripts.screen")
local ui = require("scripts.ui")
local widget = require("widget")

-- Audio --
local bgm = audio.loadStream("assets/audio/music/theme.mp3")
local buttonSound = audio.loadSound("assets/audio/sfx/nappi.wav")

-- Menu buttons --
local buttonPlay
local buttonOptions
local buttonExit


--------------------------------------------------------------------------------
--menunapin kuulokanta--
--------------------------------------------------------------------------------

local function menuListener(event)

    if event.phase == "ended" then

        local id = event.target.id

        -- Play button
        if id == "play" then

            audio.play(buttonSound)

            audio.fadeOut({
                channel = 1,
                time = 1500
            })

			composer.gotoScene("scenes.levelSelect", {
				effect = "fade",
				time = 500
			})

        --opti--
        elseif id == "options" then

            audio.play(buttonSound)

            composer.showOverlay("scenes.options", {
                isModal = true,
                effect = "fade",
                time = 250
            })

        --Exit button--
        elseif id == "exit" then

            audio.play(buttonSound)
            native.requestExit()

        end
    end

    return true
end


--------------------------------------------------------------------------------
--menuskene--
--------------------------------------------------------------------------------

function scene:create(event)

    local sceneGroup = self.view

    --Background--
    local background = display.newImage(
        sceneGroup,
        "assets/images/backgrounds/menu.png",
        screen.centerX,
        screen.centerY
    )

    local scale = math.max(
        screen.width / background.width,
        screen.height / background.height
    )

    background.xScale = scale
    background.yScale = scale


    --Title--
    local title = ui.newTitle({
        parent = sceneGroup,
        text = "- RUN FOR IT -",
        fontSize = 70,
        rgb = { 1, 1, 1 }
    })

    title.x = screen.centerX
    title.y = screen.minY + title.height * 0.5 + 10


    --Play button--
    buttonPlay = widget.newButton({
        x = 610,
        y = 360,
        id = "play",
        label = "X",
        labelColor = {
            default = { 0, 0.01 },
            over = { 1 }
        },
        onEvent = menuListener,
        fontSize = 120,
        font = "assets/fonts/tst.ttf",
        shape = 0.1,
        fillColor = {
            default = { 0, 0.000000001 },
            over = { 0, 0.000000001 }
        },
        isEnabled = false
    })

    sceneGroup:insert(buttonPlay)


    --Options button--
    buttonOptions = widget.newButton({
        x = 990,
        y = 480,
        id = "options",
        label = "⚙",
        labelColor = {
            default = { 0.9 },
            over = { 1 }
        },
        onEvent = menuListener,
        fontSize = 70,
        font = "assets/fonts/tst.ttf",
        shape = "rect",
        fillColor = {
            default = { 0, 0 },
            over = { 0, 0.9 }
        },
        isEnabled = false
    })

    sceneGroup:insert(buttonOptions)


    --Exit button--
    buttonExit = widget.newButton({
        x = 980,
        y = 600,
        id = "exit",
        label = "➜]",
        labelColor = {
            default = { 0.9 },
            over = { 1 }
        },
        onEvent = menuListener,
        fontSize = 70,
        font = "assets/fonts/tst.ttf",
        shape = "rect",
        fillColor = {
            default = { 0, 0 },
            over = { 0, 0.9 }
        },
        isEnabled = false
    })

    sceneGroup:insert(buttonExit)

end


--------------------------------------------------------------------------------
--menyyy--
--------------------------------------------------------------------------------

function scene:show(event)

    if event.phase == "did" then

        buttonPlay:setEnabled(true)
        buttonOptions:setEnabled(true)
        buttonExit:setEnabled(true)

        -- Restart background music
        audio.stop(1)

        audio.play(bgm, {
            channel = 1,
            loops = -1
        })

    end

end


--------------------------------------------------------------------------------
--EN NÄÄ--
--------------------------------------------------------------------------------

function scene:hide(event)

    if event.phase == "will" then

        -- Disable buttons before leaving the menu
        buttonPlay:setEnabled(false)
        buttonOptions:setEnabled(false)
        buttonExit:setEnabled(false)

    end

end


--------------------------------------------------------------------------------
--menutuho--
--------------------------------------------------------------------------------

function scene:destroy(event)

end

scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

return scene