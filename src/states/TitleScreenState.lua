TitleScreenState = Class{__includes = BaseState}

local highlighted = 1

function TitleScreenState:init()
    gSounds['play-bgm']:stop()
    gSounds['menu-bgm']:play()
end

function TitleScreenState:update(dt)
    if love.keyboard.wasPressed('up') then
        if highlighted == 1 then
            gSounds['menu-nav']:stop()
            gSounds['menu-nav-2']:stop()
            gSounds['menu-nav-2']:play()
        else
            gSounds['menu-nav']:stop()
            gSounds['menu-nav-2']:stop()
            gSounds['menu-nav']:play()
        end
        highlighted = math.max(1, highlighted - 1)
    end

    if love.keyboard.wasPressed('down') then
        if highlighted == 4 then
            gSounds['menu-nav']:stop()
            gSounds['menu-nav-2']:stop()
            gSounds['menu-nav-2']:play()
        else
            gSounds['menu-nav']:stop()
            gSounds['menu-nav-2']:stop()
            gSounds['menu-nav']:play()
        end
        highlighted = math.min(4, highlighted + 1)
    end

    if (love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter')) and highlighted == 1 then
        gSounds['menu-select']:stop()
        gSounds['menu-select']:play()
        gStateMachine:change('play', {
            level = 1,
            score = 0,
            health = 3
        })
    end

    if (love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter')) and highlighted == 2 then
        gSounds['menu-select']:stop()
        gSounds['menu-select']:play()
        gStateMachine:change('instructions')
    end

    if (love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter')) and highlighted == 3 then
        gSounds['menu-select']:stop()
        gSounds['menu-select']:play()
        gStateMachine:change('high-score', {
            highscores = getHighScores()
        })
    end

    if (love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter')) and highlighted == 4 then
        gSounds['menu-select']:stop()
        gSounds['menu-select']:play()
        gStateMachine:change('credits')
    end
end

function TitleScreenState:render()
    love.graphics.draw(gTextures['background'])

    love.graphics.setColor(ROYAL_RED)
    love.graphics.setFont(gFonts['go3v2_huge'])
    love.graphics.printf('Fortune-Flip', 0, VIRTUAL_HEIGHT/4 - 110, VIRTUAL_WIDTH, 'center')

    love.graphics.setFont(gFonts['go3v2_medium'])

    TitleScreenState:renderOption(1, 'PLAY', VIRTUAL_HEIGHT/3 + 30)
    TitleScreenState:renderOption(2, 'HOW TO PLAY', VIRTUAL_HEIGHT/3 + 110)
    TitleScreenState:renderOption(3, 'HIGH SCORES', VIRTUAL_HEIGHT/3 + 190)
    TitleScreenState:renderOption(4, 'CREDITS', VIRTUAL_HEIGHT/3 + 270)

    love.graphics.setFont(gFonts['droid-bold_small'])
    love.graphics.setColor(ROYAL_RED)
    love.graphics.printf('Press escape key to exit.', 0, VIRTUAL_HEIGHT - 40, VIRTUAL_WIDTH, 'right')
    love.graphics.printf('Use arrow keys to navigate.', 0, VIRTUAL_HEIGHT - 40, VIRTUAL_WIDTH, 'left')
end

function TitleScreenState:renderOption(value, text, y)
    love.graphics.setColor(ROYAL_YELLOW)
    
    if  highlighted == value then
        love.graphics.setColor(ORANGE)
    end
    love.graphics.printf(text, 0, y, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setColor(ROYAL_YELLOW)
end