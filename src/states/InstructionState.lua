InstructionState = Class{__includes = BaseState}

function InstructionState:update(dt)
    if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter') then
        gStateMachine:change('title')
    end
end

function InstructionState:render()
    love.graphics.draw(gTextures['background'])

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['go3v2_large'])
    love.graphics.printf('HOW TO PLAY', 0, 50, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setFont(gFonts['droid-bold_med-smol'])

    instructions = 'The objective of the game is to achieve high scores by flipping some cards.\nThe game does contain some RNG but using a good strategy will lead to consistent high scores.\n'

    love.graphics.printf(instructions, 20, 140, VIRTUAL_WIDTH - 20, 'center')

    love.graphics.printf('Press Enter to go back', 0, 650, VIRTUAL_WIDTH, 'center')
end