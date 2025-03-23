TitleScreenState = Class{__includes = BaseState}

local highlighted = 1

function TitleScreenState:init()
    
end

function TitleScreenState:update(dt)
    if love.keyboard.wasPressed('up') then
        highlighted = math.max(1, highlighted - 1)
    end

    if love.keyboard.wasPressed('down') then
        highlighted = math.min(4, highlighted + 1)
    end

    if (love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter')) and highlighted == 1 then
        gStateMachine:change('play', {
            level = 1,
            score = 0,
        })
    end

    if (love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter')) and highlighted == 2 then
        gStateMachine:change('instructions')
    end

    if (love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter')) and highlighted == 3 then
        gStateMachine:change('high-score', {
            highscores = getHighScores()
        })
    end

    if (love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter')) and highlighted == 4 then
        gStateMachine:change('credits')
    end
end

function TitleScreenState:render()
    love.graphics.draw(love.graphics.newImage('sprites/background.png'))

    love.graphics.setColor(ROYAL_YELLOW, 1)
    love.graphics.setFont(gFonts['go3v2_huge'])
    love.graphics.printf('Fortune-Flip', 0, VIRTUAL_HEIGHT/4 - 60, VIRTUAL_WIDTH, 'center')

    love.graphics.setFont(gFonts['go3v2_medium'])

    TitleScreenState:renderOption(1, 'PLAY', VIRTUAL_HEIGHT/3 + 60)
    TitleScreenState:renderOption(2, 'INSTRUCTIONS', VIRTUAL_HEIGHT/3 + 140)
    TitleScreenState:renderOption(3, 'HIGH SCORES', VIRTUAL_HEIGHT/3 + 220)
    TitleScreenState:renderOption(4, 'CREDITS', VIRTUAL_HEIGHT/3 + 300)
end

function TitleScreenState:renderOption(value, text, y)
    love.graphics.setColor(ROYAL_RED_transparent)
    
    if  highlighted == value then
        love.graphics.setColor(ROYAL_YELLOW)
    end
    love.graphics.printf(text, 0, y, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setColor(ROYAL_RED_transparent)
end