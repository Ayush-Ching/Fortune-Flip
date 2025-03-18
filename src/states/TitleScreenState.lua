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
end

function TitleScreenState:render()
    love.graphics.setColor(250/255, 218/255, 94/255, 1)
    love.graphics.setFont(gFonts['gangsOfThree_huge'])
    love.graphics.printf('Fortune-Flip', 0, VIRTUAL_HEIGHT/3 - 50, VIRTUAL_WIDTH, 'center')

    
end