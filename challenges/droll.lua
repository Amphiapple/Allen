Allen.Challenge_stakes.c_allen_jolly = 4

SMODS.Challenge { --Droll Joker
    key = 'droll',
    loc_txt = {
        name = 'Clogged Toilet'
    },  
    rules = {
        custom = {
            {id = 'droll'},
            {id = 'black_stake'},
            {id = 'checkered_deck'},
            {id = 'clogged_toilet'},
        },
    },
    deck = {
        type = 'Checkered Deck',
        cards = {
            {s='H',r='2',},{s='H',r='3',},{s='H',r='4',},{s='H',r='5',},{s='H',r='6',},{s='H',r='7',},{s='H',r='8',},{s='H',r='9',},{s='H',r='T',},{s='H',r='J',},{s='H',r='Q',},{s='H',r='K',},{s='H',r='A',},
            {s='H',r='2',},{s='H',r='3',},{s='H',r='4',},{s='H',r='5',},{s='H',r='6',},{s='H',r='7',},{s='H',r='8',},{s='H',r='9',},{s='H',r='T',},{s='H',r='J',},{s='H',r='Q',},{s='H',r='K',},{s='H',r='A',},
            {s='S',r='2',},{s='S',r='3',},{s='S',r='4',},{s='S',r='5',},{s='S',r='6',},{s='S',r='7',},{s='S',r='8',},{s='S',r='9',},{s='S',r='T',},{s='S',r='J',},{s='S',r='Q',},{s='S',r='K',},{s='S',r='A',},
            {s='S',r='2',},{s='S',r='3',},{s='S',r='4',},{s='S',r='5',},{s='S',r='6',},{s='S',r='7',},{s='S',r='8',},{s='S',r='9',},{s='S',r='T',},{s='S',r='J',},{s='S',r='Q',},{s='S',r='K',},{s='S',r='A',},
        }
    },

    calculate = function(self, context)
        if context.before then
            local flush = true
            for k, v in ipairs(context.scoring_hand) do
                if SMODS.has_no_suit(v) or (k > 1 and not SMODS.has_any_suit(v) and not SMODS.has_any_suit(context.scoring_hand[k-1]) and v.base.suit ~= context.scoring_hand[k-1].base.suit) then
                    flush = false
                    break
                end
            end
            if flush then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    func = function()
                        G.STATE = G.STATES.GAME_OVER
                        G.STATE_COMPLETE = false
                        return true
                    end
                }))
            end
        end
    end
}
