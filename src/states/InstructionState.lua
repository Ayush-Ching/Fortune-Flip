InstructionState = Class{__includes = BaseState}

function InstructionState:update(dt)
    if love.keyboard.wasPresses('return') or love.keyboard.wasPressed('kpenter') then
        gStateMachine:change('title')
    end
end

function InstructionState:render()
    love.graphics.draw(gTextures['background'])

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['go3v2_large'])
    love.graphics.printf('HOW TO PLAY', 0, 50, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setFont(gFonts['go3v2_med-smol'])

    love.graphics.printf('Press Enter to go back', 0, 650, VIRTUAL_WIDTH, 'center')
end