PlayState = Class{__includes = BaseState}

function PlayState:init()
    self.cards = LevelMaker.createCards(1)
end

function PlayState:update(dt)

end

function PlayState:render()
    for k, card in pairs(self.cards) do
        card:render()
    end
end