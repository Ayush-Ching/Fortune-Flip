PlayState = Class{__includes = BaseState}

function PlayState:init()
    self.card1 = Card(100, 100, 1)
    self.card2 = Card(200, 100, 2)
    self.card3 = Card(100, 200, 3)
    self.card4 = Card(200, 200, 3)
    self.card1.highlighted = true
    self.card2.hidden = true
    self.card4.hidden = true
    self.card4.highlighted = true

    self.guideCard = GuideCard(300, 100, 2, 3)
end

function PlayState:update(dt)

end

function PlayState:render()
    self.card1:render()
    self.card2:render()
    self.card3:render()
    self.card4:render()
    self.guideCard:render()
end