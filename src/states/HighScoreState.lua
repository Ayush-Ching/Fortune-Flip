HighScoreState = Class{__includes = BaseState}

function HighScoreState:enter(params)
    self.highscores = params.highscores
end

function HighScoreState:update(dt)
    if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter') then
        gSounds['menu-select']:stop()
        gSounds['menu-select']:play()
        gStateMachine:change('title')
    end
    love.graphics.setBackgroundColor(ROYAL_RED)
end

function HighScoreState:render()
    love.graphics.draw(gTextures['credits-bg'], 0, 0, 0,  VIRTUAL_WIDTH/gTextures['play-bg']:getWidth(), VIRTUAL_HEIGHT/gTextures['play-bg']:getHeight())

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['go3v2_large'])
    love.graphics.printf('HIGH SCORES', 0, 20, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setFont(gFonts['go3v2_med-smol'])

    for k, score in pairs(self.highscores) do
        love.graphics.printf(tostring(k) .. '. ', 0, k * 50 + 70, VIRTUAL_WIDTH/2, 'right')
        love.graphics.printf(' ' .. tostring(score), VIRTUAL_WIDTH/2, k * 50 + 70, VIRTUAL_WIDTH/2, 'left')
    end

    love.graphics.printf('Press Enter to go back', 0, 650, VIRTUAL_WIDTH, 'center')
end