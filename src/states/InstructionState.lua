InstructionState = Class{__includes = BaseState}

function InstructionState:update(dt)
    if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter') then
        gSounds['menu-select']:stop()
        gSounds['menu-select']:play()
        gStateMachine:change('title')
    end
end

function InstructionState:render()
    love.graphics.draw(gTextures['instructions-bg'], 0, 0, 0,  VIRTUAL_WIDTH/gTextures['play-bg']:getWidth(), VIRTUAL_HEIGHT/gTextures['play-bg']:getHeight())

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['go3v2_large'])
    love.graphics.printf('HOW TO PLAY', 0, 20, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setFont(gFonts['droid-bold_small'])

    instructions = 'The objective of the game is to achieve high scores by flipping cards.\nThe game does contain some RNG but using a good strategy will lead to consistent high scores.\nUse WASD or arrow keys to move and use enter/space to flip the cards you want. Each card may contain 0, 1, 2 or 3.\nFlipping a 0 means your current round\'s points will be set to 0 and you will lose one health. The game ends at 0 health.\nThe panels on the right and the bottom are there to assist you. The number on top of each panel is the sum of the cards on that row or column.\nThe bottom number on each panel is the number of 0\'s in that row or column.'

    love.graphics.printf(instructions, 20, 120, VIRTUAL_WIDTH - 20, 'left')

    love.graphics.printf('Press Enter to go back', 0, 650, VIRTUAL_WIDTH, 'center')
end