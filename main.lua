require 'src/Dependencies'

function love.load()
    love.graphics.setDefaultFilter('nearest', 'nearest')

    math.randomseed(os.time())

    love.window.setTitle('Fortune-Flip')

    push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {
        vsync = true,
        fullscreen = false,
        resizable = true
    })

    gFonts = {
        ['small'] = love.graphics.newFont('fonts/font.ttf', 8),
        ['medium'] = love.graphics.newFont('fonts/font.ttf', 16),
        ['large'] = love.graphics.newFont('fonts/font.ttf', 32),
        ['huge'] = love.graphics.newFont('fonts/font.ttf', 64),
        ['traditional_huge'] = love.graphics.newFont('fonts/Traditional.ttf', 64),
        ['gangsOfThree_huge'] = love.graphics.newFont('fonts/go3v2.ttf', 64),
    }

    gStateMachine = StateMachine {
        ['title'] = function() return TitleScreenState() end,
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