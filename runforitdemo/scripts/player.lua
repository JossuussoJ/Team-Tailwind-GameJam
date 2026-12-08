
local player = {}
local physics = require("physics")
local jumpSound = audio.loadSound("assets/audio/sfx/jump.wav")

--------------------------------------------------------------------------------
--pelaaja-animasun--
--------------------------------------------------------------------------------

--idl--
local idleSheet = graphics.newImageSheet(
    "assets/images/characters/idle.png",
    {
        width = 250,
        height = 400,
        numFrames = 48
    }
)

local idleAnimation = {
    {
        name = "idle",
        start = 1,
        count = 48,
        time = 1600,
        loopCount = 0
    }
}

--juok--
local runSheet = graphics.newImageSheet(
    "assets/images/characters/run.png",
    {
        width = 250,
        height = 400,
        numFrames = 12
    }
)

local runAnimation = {
    {
        name = "run",
        start = 1,
        count = 12,
        time = 800,
        loopCount = 0
    }
}

--hyp--
local jumpSheet = graphics.newImageSheet(
    "assets/images/characters/jump.png",
    {
        width = 250,
        height = 400,
        numFrames = 22
    }
)

local jumpAnimation = {
    {
        name = "jump",
        start = 1,
        count = 22,
        time = 800,
        loopCount = 1
    }
}

--put--
local fallSheet = graphics.newImageSheet(
    "assets/images/characters/fall.png",
    {
        width = 250,
        height = 400,
        numFrames = 23
    }
)

local fallAnimation = {
    {
        name = "fall",
        start = 1,
        count = 23,
        time = 800,
        loopCount = 0
    }
}


--------------------------------------------------------------------------------
--hahmoluonti (ds)--
--------------------------------------------------------------------------------

function player.new(parent, reference, cameraGroup)

    --GPS--
    local x = reference.x
    local y = reference.y + 93

    --hus--
    display.remove(reference)

    --idle--
    local newPlayer = display.newSprite(idleSheet, idleAnimation)

    newPlayer.x = x
    newPlayer.y = y
    newPlayer.id = "player"

    parent:insert(newPlayer)

    --juoksu--
    local runSprite = display.newSprite(runSheet, runAnimation)

    runSprite.x = newPlayer.x
    runSprite.y = newPlayer.y
    runSprite.isVisible = false

    parent:insert(runSprite)
    runSprite:toFront()

    runSprite:setSequence("run")
    runSprite:play()

    --hybbel--
    local jumpSprite = display.newSprite(jumpSheet, jumpAnimation)

    jumpSprite.x = newPlayer.x
    jumpSprite.y = newPlayer.y
    jumpSprite.isVisible = false

    parent:insert(jumpSprite)
    jumpSprite:toFront()

    jumpSprite:setSequence("jump")

    --putoamisen taito--
    local fallSprite = display.newSprite(fallSheet, fallAnimation)

    fallSprite.x = newPlayer.x
    fallSprite.y = newPlayer.y
    fallSprite.isVisible = false

    parent:insert(fallSprite)
    fallSprite:toFront()

    fallSprite:setSequence("fall")


    --------------------------------------------------------------------------------
    --fyket ruumiil--
    --------------------------------------------------------------------------------

    physics.addBody(newPlayer, "dynamic", {
        box = {
            halfWidth = 50,
            halfHeight = 110,
            x = 20,
            y = 0
        },

        friction = 0.3,
        density = 0.5,
        bounce = 0
    })

    newPlayer.isFixedRotation = true

    newPlayer:setSequence("idle")
    newPlayer:play()


    --------------------------------------------------------------------------------
    --pelaajan asetukset--
    --------------------------------------------------------------------------------

    local moveSpeed = 400
    local jumpSpeed = -350

    local isGrounded = false
    local isJumping = false
	local isPaused = false

    local keys = {
        left = false,
        right = false
    }


    --------------------------------------------------------------------------------
    --coll detec--
    --------------------------------------------------------------------------------

    local function onCollision(event)

        if event.phase == "began" then

            local _, velocityY = newPlayer:getLinearVelocity()

            --putooks se--
            if velocityY >= 0 then

                isGrounded = true
                isJumping = false

                --hide ja jump stop--
                jumpSprite:pause()
                jumpSprite.isVisible = false

                fallSprite:pause()
                fallSprite.isVisible = false

                --kumpi ja kampi--
                if keys.left ~= keys.right then

                    newPlayer.isVisible = false
                    runSprite.isVisible = true
                    runSprite.xScale = newPlayer.xScale

                else

                    newPlayer.isVisible = true
                    runSprite.isVisible = false

                end
            end
        end

        return false
    end

    newPlayer:addEventListener("collision", onCollision)


    --------------------------------------------------------------------------------
    --näppis--
    --------------------------------------------------------------------------------

    local function onKeyEvent(event)

		if isPaused then  -- ei liikettä pausen aikana --
			return true
		end

        --scpace jump--
        if event.keyName == "space" and event.phase == "down" then

            if isGrounded and not isJumping then

                isJumping = true
                isGrounded = false

                newPlayer:setLinearVelocity(0, jumpSpeed)
				audio.play(jumpSound)

                --shh--
                newPlayer.isVisible = false
                runSprite.isVisible = false
                fallSprite.isVisible = false

                --hyppy näkyy--
                jumpSprite.isVisible = true
                jumpSprite.xScale = newPlayer.xScale
                jumpSprite:play()

            end
        end

        --vaasen ja oikee nuoli--
        if event.keyName == "left" then

            keys.left = (event.phase == "down")

        elseif event.keyName == "right" then

            keys.right = (event.phase == "down")

        end


        --------------------------------------------------------------------------------
        --I don't see enough movement--
        --------------------------------------------------------------------------------

        local velocityX = 0

        if keys.left and not keys.right then

            velocityX = -moveSpeed
            newPlayer.xScale = -1

        elseif keys.right and not keys.left then

            velocityX = moveSpeed
            newPlayer.xScale = 1

        end

        --hypätessä ei oo vastusta--
        local _, velocityY = newPlayer:getLinearVelocity()

        if not isJumping then
            velocityY = 0
        end

        newPlayer:setLinearVelocity(velocityX, velocityY)


        --------------------------------------------------------------------------------
        --juoksu ja idle--
        --------------------------------------------------------------------------------

        if not isJumping then

            if keys.left ~= keys.right then

                newPlayer.isVisible = false
                runSprite.isVisible = true
                runSprite.xScale = newPlayer.xScale

            else

                newPlayer.isVisible = true
                runSprite.isVisible = false

            end
        end

        return false
    end

    Runtime:addEventListener("key", onKeyEvent)


    --------------------------------------------------------------------------------
    --spritet ja kamera ajan tasalla--
    --------------------------------------------------------------------------------

    local cameraThreshold = display.contentCenterX

    local function updatePlayerSprites()

		if isPaused then -- ei sprite updatei pauseen --
			return
		end

        local _, velocityY = newPlayer:getLinearVelocity() --pelaajan vert--
	

	--------------------------------------------------------------------------------
    --paussi ja resume--
    --------------------------------------------------------------------------------

    function newPlayer:setPaused(paused)

        isPaused = paused

        if isPaused then

            --vapauta näpppis--
            keys.left = false
            keys.right = false

            --liikettä ei mut sutinaa--
            local _, velocityY = self:getLinearVelocity()
            self:setLinearVelocity(0, velocityY)

            --animaatiopaussi--
            newPlayer:pause()
            runSprite:pause()
            jumpSprite:pause()
            fallSprite:pause()

        else

            --jatko animaatiolle--
            if newPlayer.isVisible then
                newPlayer:play()
            elseif runSprite.isVisible then
                runSprite:play()
            elseif jumpSprite.isVisible then
                jumpSprite:play()
            elseif fallSprite.isVisible then
                fallSprite:play()
            end

        end
    end


        --------------------------------------------------------------------------------
        --putous 2013--
        --------------------------------------------------------------------------------

        if isJumping and velocityY > 0 and not fallSprite.isVisible then

            jumpSprite:pause()
            jumpSprite.isVisible = false

            fallSprite.isVisible = true
            fallSprite.xScale = newPlayer.xScale
            fallSprite:play()

        end


        --------------------------------------------------------------------------------
        --kamera seuraa (x)--
        --------------------------------------------------------------------------------

        local screenPlayerX = newPlayer:localToContent(0, 0)

        if screenPlayerX > cameraThreshold then

            cameraGroup.x = cameraGroup.x + (cameraThreshold - screenPlayerX)

        elseif screenPlayerX < cameraThreshold then

            -- Only follow left after the camera has started moving
            if cameraGroup.x < -100 then

                cameraGroup.x = cameraGroup.x + (cameraThreshold - screenPlayerX)

            end
        end


        --------------------------------------------------------------------------------
        --animaatiot seuraa--
        --------------------------------------------------------------------------------

        runSprite.x = newPlayer.x
        runSprite.y = newPlayer.y

        jumpSprite.x = newPlayer.x
        jumpSprite.y = newPlayer.y
        jumpSprite.xScale = newPlayer.xScale

        fallSprite.x = newPlayer.x
        fallSprite.y = newPlayer.y
        fallSprite.xScale = newPlayer.xScale

    end

    Runtime:addEventListener("enterFrame", updatePlayerSprites)

    --------------------------------------------------------------------------------
    --siivo--
    --------------------------------------------------------------------------------

    function newPlayer:cleanup()

        Runtime:removeEventListener("enterFrame", updatePlayerSprites) -- takaisin mainmenuun hevonpaskaa --
        Runtime:removeEventListener("key", onKeyEvent)

    end

    return newPlayer
end

return player