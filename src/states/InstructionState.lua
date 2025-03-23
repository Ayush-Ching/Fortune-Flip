InstructionState = Class{__includes = BaseState}

function InstructionState:update(dt)
    if love.keyboard.wasPresses('return') or love.keyboard.wasPressed('kpenter') then
        gStateMachine:change('title')
    end
end