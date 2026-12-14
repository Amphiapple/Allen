Allen.Challenge_stakes.c_allen_egg = 8

SMODS.Challenge { --Egg
    key = 'egg',
    loc_txt = {
        name = 'Hard Boiled'
    },
    rules = {
        custom = {
            {id = 'egg'},
            {id = 'gold_stake'},
        },
    },
    jokers = {
        {id = 'j_egg', eternal = true, rental = true}
    },
    consumeables = {
        {id = 'c_temperance'},
        {id = 'c_temperance'},
    },
    deck = {
        type = 'Challenge Deck',
    },
}
