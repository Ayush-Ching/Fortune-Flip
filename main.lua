require 'src/Dependencies'

function love.load()
    love.graphics.setDefaultFilter('nearest', 'nearest')

    math.randomseed(os.time())

    love.window.setTitle('Fortune-Flip')

    push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {
        vsync = true,
        fullscreen = true,
        resizable = true
    })

    gFonts = {
        ['go3v2_huge'] = love.graphics.newFont('fonts/go3v2.ttf', 120),
        ['go3v2_medium'] = love.graphics.newFont('fonts/go3v2.ttf', 69),
        ['shazam_medium'] = love.graphics.newFont('fonts/Shazam.ttf', 69),
    }

    gStateMachine = StateMachine {
        ['title'] = function() return TitleScreenState() end,
        ['play'] = function() return PlayState() end,
    }
    gStateMachine:change('title')

    love.keyboard.keysPressed = {}

end

function love.resize(w, h)
    push:resize(w, h)
end

function love.keypressed(key)
    love.keyboard.keysPressed[key] = true

    if key == 'escape' then
        love.event.quit()
    end
end

function love.keyboard.wasPressed(key)
    if love.keyboard.keysPressed[key] then
        return true
    else
        return false
    end
end

function love.update(dt)
    gStateMachine:update(dt)

    love.keyboard.keysPressed = {}
    -- love.graphics.setBackgroundColor(205/255, 7/255, 30/255, 1)
end

function love.draw()
    push:start()

    push:setBorderColor(205/255, 7/255, 30/255)
       
    gStateMachine:render()

    push:finish()
end