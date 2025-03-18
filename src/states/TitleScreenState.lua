TitleScreenState = Class{__includes = BaseState}

local highlighted = 0

function TitleScreenState:init()
    
end

function TitleScreenState:update(dt)

end

function TitleScreenState:render()
    love.graphics.setFont(gFonts['huge'])
    love.graphics.setColor(250/255, 218/255, 94/255, 1)
    love.graphics.printf('Fortune-Flip', 0, VIRTUAL_HEIGHT/3, VIRTUAL_WIDTH, 'center')


end