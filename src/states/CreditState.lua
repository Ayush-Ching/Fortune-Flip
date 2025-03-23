CreditState = Class{__includes = BaseState}

function CreditState:update(dt)
    if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter') then
        gStateMachine:change('title')
    end
end

function CreditState:render()
    love.graphics.draw(gTextures['background'])

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['go3v2_large'])
    love.graphics.printf('Credits', 0, 50, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setFont(gFonts['droid-bold_medium'])
    
    CreditState:renderNames('Ayush Singh', 'The Programmer', 150)
    
    love.graphics.setFont(gFonts['droid-bold_med-smol'])
    
    CreditState:renderNames('Agrima Verma', 'Background Artist', 210)
    CreditState:renderNames('Anant Aggarwal', 'PlayTester', 260)
    CreditState:renderNames('Ronit Butolia', 'PlayTester', 310)
    CreditState:renderNames('P Uday Charan', 'PlayTester', 360)
    CreditState:renderNames('Bhavishya Lalwani', 'PlayTester', 410)
    CreditState:renderNames('Shubham Anand', 'PlayTester', 460)

    love.graphics.printf('Thanks LÖVE2D', 0, 530, VIRTUAL_WIDTH, 'center')
    love.graphics.printf('Thanks bfxr', 0, 580, VIRTUAL_WIDTH, 'center')

    love.graphics.printf('Press Enter to go back', 0, 650, VIRTUAL_WIDTH, 'center')
end

function CreditState:renderNames(name, work, y)
    love.graphics.printf(name .. ': ', 0, y, VIRTUAL_WIDTH/2, 'right')
    love.graphics.printf(' ' .. work, VIRTUAL_WIDTH/2, y, VIRTUAL_WIDTH/2, 'left')
end