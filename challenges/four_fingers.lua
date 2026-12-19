Allen.Challenge_stakes.c_allen_four_fingers = 8

SMODS.Challenge { --Four Fingers
    key = 'four_fingers',
    loc_txt = {
        name = 'Restricted Access'
    },
    rules = {
        custom = {
            {id = 'four_fingers'},
            {id = 'gold_stake'},
            {id = 'restricted_access_1'},
            {id = 'restricted_access_2'},
        },
    },
    restrictions = {
        banned_other = {
            {id = 'bl_psychic', type = 'blind'},
        }
    },
    deck = {
        type = 'Challenge Deck',
    },

    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                SMODS.change_play_limit(-1)
                SMODS.change_discard_limit(-1)
                G.hand.config.highlighted_limit = G.hand.config.highlighted_limit - 1
                return true
            end
        }))
    end
}
