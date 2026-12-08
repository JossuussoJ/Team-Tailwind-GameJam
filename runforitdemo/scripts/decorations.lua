
local decorations = {}

--------------------------------------------------------------------------------
--tulta saatanaaaaa--
--------------------------------------------------------------------------------

local flameSheet = graphics.newImageSheet(
    "assets/images/effects/flame.png",
    {
        width = 250,
        height = 400,
        numFrames = 16
    }
)

--böön--
local flameAnimation = {
    {
        name = "burning",
        start = 1,
        count = 16,
        time = 1000,
        loopCount = 0
    }
}


--------------------------------------------------------------------------------
--nyt tehdään tulta--
--------------------------------------------------------------------------------

--napalmikoordit--
function decorations.create(parent, x, y)

    local flame = display.newSprite(
        parent,
        flameSheet,
        flameAnimation
    )

    flame.x = x
    flame.y = y

    flame:setSequence("burning")
    flame:play()

    return flame
end

return decorations
