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
        ['go3v2_giant'] = love.graphics.newFont('fonts/go3v2.ttf', 200),
        ['go3v2_huge'] = love.graphics.newFont('fonts/go3v2.ttf', 120),
        ['go3v2_large'] = love.graphics.newFont('fonts/go3v2.ttf', 80),
        ['go3v2_medium'] = love.graphics.newFont('fonts/go3v2.ttf', 69),
        ['go3v2_med-smol'] = love.graphics.newFont('fonts/go3v2.ttf', 50),
        ['go3v2_small'] = love.graphics.newFont('fonts/go3v2.ttf', 35),

        ['droid-bold_large'] = love.graphics.newFont('fonts/DroidSerif-Bold.ttf', 80),
        ['droid-bold_medium'] = love.graphics.newFont('fonts/DroidSerif-Bold.ttf', 50),
        ['droid-bold_med-smol'] = love.graphics.newFont('fonts/DroidSerif-Bold.ttf', 45),
        ['droid-bold_small'] = love.graphics.newFont('fonts/DroidSerif-Bold.ttf', 35),
        ['droid-bold_smol'] = love.graphics.newFont('fonts/DroidSerif-Bold.ttf', 20),
    }

    gTextures = {
        ['background'] = love.graphics.newImage('sprites/background.png'),
        ['blue-card'] = love.graphics.newImage('sprites/blue_card.png'),
        ['green-card'] = love.graphics.newImage('sprites/green_card.png'),
        ['red-card'] = love.graphics.newImage('sprites/red_card.png'),
        ['heart-empty'] = love.graphics.newImage('sprites/heart_empty.png'),
        ['heart-filled'] = love.graphics.newImage('sprites/heart_filled.png'),
        ['play-bg'] = love.graphics.newImage('sprites/play_bg.png'),
        ['instructions-bg'] = love.graphics.newImage('sprites/instructions_bg.png'),
        ['credits-bg'] = love.graphics.newImage('sprites/credits_bg.png'),
    }

    gSounds = {
        ['menu-nav'] = love.audio.newSource('sounds/menu_nav.wav', 'static'),
        ['menu-nav-2'] = love.audio.newSource('sounds/menu_nav_2.wav', 'static'),
        ['menu-select'] = love.audio.newSource('sounds/menu_select.wav', 'static'),
        ['play-nav'] = love.audio.newSource('sounds/play_nav.wav', 'static'),
        ['play-select'] = love.audio.newSource('sounds/play_select.wav', 'static'),
        ['play-select-2'] = love.audio.newSource('sounds/play_select_2.wav', 'static'),
        ['play-select-0'] = love.audio.newSource('sounds/play_select_0.wav', 'static'),
        ['game-over'] = love.audio.newSource('sounds/gameOver.wav', 'static'),
        ['victory'] = love.audio.newSource('sounds/victory.wav', 'static'),

        ['menu-bgm'] = love.audio.newSource('sounds/menu_bgm.wav', 'static'),
        ['play-bgm'] = love.audio.newSource('sounds/play_bgm.wav', 'static'),
    }

    gSounds['menu-bgm']:setLooping(true)
    gSounds['play-bgm']:setLooping(true)

    gStateMachine = StateMachine {
        ['title'] = function() return TitleScreenState() end,
        ['play'] = function() return PlayState() end,
        ['high-score'] = function() return HighScoreState() end,
        ['instructions'] = function() return InstructionState() end,
        ['credits'] = function() return CreditState() end,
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
    -- love.graphics.setBackgroundColor(ROYAL_RED)
end

function love.draw()
    push:start()

    -- push:setBorderColor(ROYAL_RED)
       
    gStateMachine:render()

    push:finish()
end