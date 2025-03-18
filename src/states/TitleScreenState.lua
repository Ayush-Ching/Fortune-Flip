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
    love.graphics.setFont(gFonts['go3v2_huge'])
    love.graphics.printf('Fortune-Flip', 0, VIRTUAL_HEIGHT/4 - 60, VIRTUAL_WIDTH, 'center')

    love.graphics.setFont(gFonts['go3v2_medium'])

    renderOption(1, 'PLAY', VIRTUAL_HEIGHT/3 + 60)
    renderOption(2, 'INSTRUCTIONS', VIRTUAL_HEIGHT/3 + 140)
    renderOption(3, 'HIGH SCORES', VIRTUAL_HEIGHT/3 + 220)
    renderOption(4, 'CREDITS', VIRTUAL_HEIGHT/3 + 300)
end

function renderOption(value, text, y)
    love.graphics.setColor(205/255, 7/255, 30/255, 0.69)
    
    if  highlighted == value then
        love.graphics.setColor(250/255, 218/255, 94/255, 1)
    end
    love.graphics.printf(text, 0, y, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setColor(205/255, 7/255, 30/255, 0.69)
end