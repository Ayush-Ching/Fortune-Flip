LevelMaker = Class{}

function LevelMaker.createCards(level)
    local cards = {}
    local guideCards = {}
    local highestCard = level<=3 and 2 or 3
    local no0 = false
    local no2 = false
    local no3 = false

    local max0 = 0
    local max2 = 0
    local max3 = 0

    if level == 1 then
        max0 = 5
        max2 = 5
    end

    if level == 2 then
        max0 = 6
        max2 = 7
    end

    if level == 3 then
        max0 = 7
        max2 = 8
    end

    if level == 4 then
        max0 = 5
        max2 = 5
        max3 = 3
    end

    if level == 5 then
        max0 = 5
        max2 = 6
        max3 = 4
    end

    if level == 6 then
        max0 = 6
        max2 = 6
        max3 = 5
    end

    if level >= 7 then
        max0 = 7
        max2 = 7
        max3 = 6
    end

    local count = { 0, 0, 0, 0 }

    local sum = 0
    local bombs = 0
    
    for i = 0, 24, 1 do
        local value = math.random(0, highestCard)

        if no0 and value == 0 then
            value = value + 1
        end

        if no2 and value == 2 then
            value = value - 1
        end

        if no3 and value == 3 then
            value = value - 2
        end

        local index = value == 0 and 4 or value
        cards[i+1] = Card((i%5)*100 + 640, math.floor(i/5)*100 + 100, value)
        count[index] = count[index] + 1

        if count[4] >= max0 then
            no0 = true
        end

        if count[2] >= max2 then
            no2 = true
        end

        if count[3] >= max3 then
            no3 = true
        end
    end

    for i = 0, 4, 1 do
        for j = i*5, (i*5)+4, 1 do
            if cards[j+1].value == 0 then
                bombs = bombs + 1
            else
                sum = sum + cards[j+1].value
            end
        end
        cards[26+i] = GuideCard(1142, i*100 + 100, sum, bombs)
        sum = 0
        bombs = 0
    end

    for i = 0, 4, 1 do
        for j = i, i+20, 5 do
            if cards[j+1].value == 0 then
                bombs = bombs + 1
            else
                sum = sum + cards[j+1].value
            end
        end
        cards[31+i] = GuideCard(i*100 + 640, 600, sum, bombs)
        sum = 0
        bombs = 0
    end

    cards.totalValue = math.pow(2, count[2]) * math.pow(3, count[3])

    return cards
end