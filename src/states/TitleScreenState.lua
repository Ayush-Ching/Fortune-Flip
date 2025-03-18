TitleScreenState = Class{__includes = BaseState}

function TitleScreenState:init()
    
end

function TitleScreenState:update(dt)

end

function TitleScreenState:render()
    love.graphics.setFont(gFonts['huge'])
    love.graphics.printf('Fortune-Flip', 0, VIRTUAL_HEIGHT/3, VIRTUAL_WIDTH, 'center')
end