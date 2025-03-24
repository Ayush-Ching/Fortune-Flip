CreditState = Class{__includes = BaseState}

function CreditState:update(dt)
    if love.keyboard.wasPressed('return') or love.keyboard.wasPressed('kpenter') then
        gSounds['menu-select']:stop()
        gSounds['menu-select']:play()
        gStateMachine:change('title')
    end
end

function CreditState:render()
    love.graphics.draw(gTextures['credits-bg'], 0, 0, 0,  VIRTUAL_WIDTH/gTextures['play-bg']:getWidth(), VIRTUAL_HEIGHT/gTextures['play-bg']:getHeight())

    love.graphics.setColor(ROYAL_YELLOW)
    love.graphics.setFont(gFonts['go3v2_large'])
    love.graphics.printf('Credits', 0, 20, VIRTUAL_WIDTH, 'center')
    
    love.graphics.setFont(gFonts['droid-bold_medium'])
    
    CreditState:renderNames('Ayush Singh', 'The Programmer', 120)
    
    love.graphics.setFont(gFonts['droid-bold_med-smol'])
    
    CreditState:renderNames('Agrima Verma', 'Background Artist', 180)
    CreditState:renderNames('Anant Aggarwal', 'PlayTester', 230)
    CreditState:renderNames('Ronit Butolia', 'PlayTester', 280)
    CreditState:renderNames('P Uday Charan', 'PlayTester', 330)
    CreditState:renderNames('Bhavishya Lalwani', 'PlayTester', 380)
    CreditState:renderNames('Shubham Anand', 'PlayTester', 430)

    love.graphics.printf('Thanks LÖVE2D', 0, 520, VIRTUAL_WIDTH, 'center')
    love.graphics.printf('Thanks bfxr', 0, 560, VIRTUAL_WIDTH, 'center')

    love.graphics.printf('Press Enter to go back', 0, 650, VIRTUAL_WIDTH, 'center')
end

function CreditState:renderNames(name, work, y)
    love.graphics.printf(name .. ' : ', 0, y, VIRTUAL_WIDTH/2, 'right')
    love.graphics.printf(' ' .. work, VIRTUAL_WIDTH/2, y, VIRTUAL_WIDTH/2, 'left')
end