LevelMaker = Class{}

function LevelMaker.createMap(level)
    local cards = {}
    local guideCards = {}
    local highestCard = level<=3 and 2 or 3
    local no0 = false
    local no2 = false
    local no3 = false

    count = {
        ['0'] = 0,
        ['1'] = 0,
        ['2'] = 0,
        ['3'] = 0
    }

    
    for i = 0, 24, 1 do
        local value = math.random(1, highestCard)

        if no0 and value == 0 then
            value = value + 1
        end

        if no2 and value == 2 then
            value = value - 1
        end

        if no3 and value == 3 then
            value = value - 2
        end

        local index = tostring(value)
        cards[i] = Card((i%5)*100 + 340, math.floor(i/5)*100 + 60, value)
        count[index] = count[index] + 1

        if count['0'] > 8 then
            no0 = true
        end

        if count['2'] > 7 then
            no2 = true
        end

        if count['3'] > 5 then
            no3 = true
        end

        cards[i].hidden = false
    end

    for i = 1, 5, 1 do
        
    end
end