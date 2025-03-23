CreditState = Class{__includes = BaseState}

function CreditState:update(dt)
    if love.keyboard.wasPressed('return') then
        gStateMachine:change('title')
    end
end

function CreditState:render()
    love.graphics.draw(love.graphics.newImage('sprites/background.png'))

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['go3v2_large'])
    love.graphics.printf('Credits', 0, 50, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setFont(gFonts['droid-bold_medium'])
    
    CreditState:renderNames('Ayush Singh', 'The Programmer', 150)

    
    CreditState:renderNames('Agrima Verma', 'Background Artist', 200)
    CreditState:renderNames('Anant Aggarwal', 'PlayTester', 250)
    CreditState:renderNames('Ronit Butolia', 'PlayTester', 300)
    CreditState:renderNames('P Uday Charan', 'PlayTester', 350)
    CreditState:renderNames('Bhavishya Lalwani', 'PlayTester', 400)
    CreditState:renderNames('Shubham Anand', 'PlayTester', 450)
end

function CreditState:renderNames(name, work, y)
    love.graphics.printf(name .. ': ', 0, y, VIRTUAL_WIDTH/2, 'right')
    love.graphics.printf(' ' .. work, VIRTUAL_WIDTH/2, y, VIRTUAL_WIDTH/2, 'left')
end