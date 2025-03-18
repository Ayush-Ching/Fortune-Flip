TitleScreenState = Class{__includes = BaseState}

local highlighted = 0

function TitleScreenState:init()
    
end

function TitleScreenState:update(dt)

end

function TitleScreenState:render()
    love.graphics.setColor(250/255, 218/255, 94/255, 1)
    love.graphics.setFont(gFonts['traditional_huge'])
    love.graphics.printf('Fortune-Flip', 0, VIRTUAL_HEIGHT/3 - 32, VIRTUAL_WIDTH, 'center')
    love.graphics.setFont(gFonts['gangsOfThree_huge'])
    love.graphics.printf('Fortune-Flip', 0, 2*VIRTUAL_HEIGHT/3 - 32, VIRTUAL_WIDTH, 'center')
end