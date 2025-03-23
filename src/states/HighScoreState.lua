HighScoreState = Class{__includes = BaseState}

function HighScoreState:enter(params)
    self.highscores = params.highscores
end