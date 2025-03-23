CreditState = Class{__includes = BaseState}

function CreditState:update(dt)
    if love.keyboard.wasPressed('return') then
        gStateMachine:change('title')
    end
end

function CreditState:render()
    -- love.graphics.set
end