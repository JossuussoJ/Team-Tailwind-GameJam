
--------------------------------------------------------------------------------
--mody--
--------------------------------------------------------------------------------

local composer = require("composer")
local scene = composer.newScene()

local screen = require("scripts.screen")
local ui = require("scripts.ui")

local ponytiled = require("com.ponywolf.ponytiled")
local json = require("json")

local playerModule = require("scripts.player")
local decorations = require("scripts.decorations")

local physics = require("physics")


--------------------------------------------------------------------------------
--fyke-settings--
--------------------------------------------------------------------------------

physics.start()
physics.setGravity(0, 9.8)
physics.setDrawMode("normal")


--------------------------------------------------------------------------------
--skene vars--
--------------------------------------------------------------------------------

local player
local isPaused = false
local levelCompleted = false

local goalLeft = 0
local goalRight = 0
local goalTop = 0
local goalBottom = 0


--------------------------------------------------------------------------------
--pause ja resume--
--------------------------------------------------------------------------------

local function pauseGame()

    if isPaused then
        return
    end

    isPaused = true

    --kontrollit vex ja spritet kans--
    if player then
        player:setPaused(true)
    end

    --fyket vex--
    physics.pause()

    --pausemenu näkkyy--
    composer.showOverlay("scenes.pause", {
        effect = "fade",
        time = 250,
        isModal = true
    })

end


local function resumeGame()

    if not isPaused then
        return
    end

    isPaused = false

    --fysiikat takas--
    physics.start()

    --kontrollit takas--
    if player then
        player:setPaused(false)
    end

    --pausevex--
    composer.hideOverlay("fade", 250)

end


--------------------------------------------------------------------------------
--näppisvalinnat--
--------------------------------------------------------------------------------

local function onKeyEvent(event)

    if event.keyName == "escape" and event.phase == "down" then

        if not isPaused then

            pauseGame()

        elseif composer.getSceneName("overlay") == "scenes.pause" then

            resumeGame()

        end

        return true
    end

    return false
end


--------------------------------------------------------------------------------
--goaldetect--
--------------------------------------------------------------------------------

local function checkGoal()

    if levelCompleted or isPaused or not player then
        return
    end

    local playerLeft = player.x - 50
    local playerRight = player.x + 50
    local playerTop = player.y - 110
    local playerBottom = player.y + 110

    if playerRight >= goalLeft and
       playerLeft <= goalRight and
       playerBottom >= goalTop and
       playerTop <= goalBottom then

        levelCompleted = true
        
        print("LEVEL COMPLETED!")
        
        -- Stop player controls and physics
        if player then
            player:setPaused(true)
        end
        
        physics.pause()
        isPaused = true

        composer.showOverlay("scenes.completed", {
             effect = "fade",
             time = 250,
             isModal = true
            })
     end
    end


--------------------------------------------------------------------------------
--resume--
--------------------------------------------------------------------------------

local function onResumeRequest(event)

    if event.name == "resumeGame" then
        resumeGame()
        return true
    end

    return false
end


--------------------------------------------------------------------------------
--skeneluonti--
--------------------------------------------------------------------------------

function scene:create(event)

    local sceneGroup = self.view

    -- Get the level name, or use tutorial.json by default
    local level = event.params and event.params.level or "tutorial.json"

    print("Loading level: " .. level)


    --------------------------------------------------------------------------------
    --mappilatinki--
    --------------------------------------------------------------------------------

    local mapData = json.decodeFile(
        system.pathForFile(
            "assets/" .. level,
            system.ResourceDirectory
        )
    )

    local map = ponytiled.new(mapData, "assets")

    sceneGroup:insert(map)

    map.x = -100
    map.y = 65


    --------------------------------------------------------------------------------
    --objekt--
    --------------------------------------------------------------------------------

    local levelGroup = map:findLayer("level")


    --------------------------------------------------------------------------------
    --uuni--
    --------------------------------------------------------------------------------

    decorations.create(levelGroup, 5100, 350)


    --------------------------------------------------------------------------------
    --hahmoluonti--
    --------------------------------------------------------------------------------

    local playerTiles = map:getAllTiles("id", "player")
    local goalTiles = map:getAllTiles("id", "goal")
    goalLeft = math.huge
    goalRight = -math.huge
    goalTop = math.huge
    goalBottom = -math.huge
    
    for i = 1, #goalTiles do
    local tile = goalTiles[i]

    goalLeft = math.min(goalLeft, tile.x - tile.width * 0.5)
    goalRight = math.max(goalRight, tile.x + tile.width * 0.5)

    goalTop = math.min(goalTop, tile.y - tile.height * 0.5)
    goalBottom = math.max(goalBottom, tile.y + tile.height * 0.5)

end

print("Goal area:", goalLeft, goalTop, goalRight, goalBottom)

if #playerTiles > 0 then
    player = playerModule.new(levelGroup, playerTiles[1], map)

        for i = 2, #playerTiles do
            display.remove(playerTiles[i])
        end
     end
end

local function onEnterFrame()

    checkGoal()

end


--------------------------------------------------------------------------------
--show--
--------------------------------------------------------------------------------

function scene:show(event)

    if event.phase == "did" then

        Runtime:addEventListener("key", onKeyEvent)
        Runtime:addEventListener("resumeGame", onResumeRequest)
        Runtime:addEventListener("enterFrame", onEnterFrame)

    end

end


--------------------------------------------------------------------------------
--hide--
--------------------------------------------------------------------------------

function scene:hide(event)

    if event.phase == "will" then

        Runtime:removeEventListener("key", onKeyEvent)
        Runtime:removeEventListener("resumeGame", onResumeRequest)
        Runtime:removeEventListener("enterFrame", onEnterFrame)

        if isPaused then

            isPaused = false
            physics.start()

            if player then
                player:setPaused(false)
            end

        end

    end

end


--------------------------------------------------------------------------------
--destr--
--------------------------------------------------------------------------------

function scene:destroy(event)

    if player then
        player:cleanup()
        display.remove(player)
        player = nil
    end

end


--------------------------------------------------------------------------------
--skenelistenerit--
--------------------------------------------------------------------------------

scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)


--------------------------------------------------------------------------------
--return--
--------------------------------------------------------------------------------

return scene