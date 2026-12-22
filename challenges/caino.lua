Allen.Challenge_stakes.c_allen_caino = 8

SMODS.Challenge { --Canio
    key = 'caino',
    loc_txt = {
        name = 'Face Destroyer'
    },
    rules = {
        custom = {
            {id = 'caino'},
            {id = 'gold_stake'},
            {id = 'face_destroyer_1'},
            {id = 'face_destroyer_2'},
        },
    },
    restrictions = {
        banned_other = {
            {id = 'bl_plant', type = 'blind'}
        }
    },
    deck = {
        type = 'Challenge Deck',
        cards = {
            {s='D',r='2',},{s='D',r='3',},{s='D',r='4',},{s='D',r='5',},{s='D',r='6',},{s='D',r='7',},{s='D',r='8',},{s='D',r='9',},{s='D',r='T',},{s='D',r='J',},{s='D',r='Q',},{s='D',r='K',},{s='D',r='A',},
            {s='D',r='J',},{s='D',r='Q',},{s='D',r='K',},
            {s='C',r='2',},{s='C',r='3',},{s='C',r='4',},{s='C',r='5',},{s='C',r='6',},{s='C',r='7',},{s='C',r='8',},{s='C',r='9',},{s='C',r='T',},{s='C',r='J',},{s='C',r='Q',},{s='C',r='K',},{s='C',r='A',},
            {s='C',r='J',},{s='C',r='Q',},{s='C',r='K',},
            {s='H',r='2',},{s='H',r='3',},{s='H',r='4',},{s='H',r='5',},{s='H',r='6',},{s='H',r='7',},{s='H',r='8',},{s='H',r='9',},{s='H',r='T',},{s='H',r='J',},{s='H',r='Q',},{s='H',r='K',},{s='H',r='A',},
            {s='H',r='J',},{s='H',r='Q',},{s='H',r='K',},
            {s='S',r='2',},{s='S',r='3',},{s='S',r='4',},{s='S',r='5',},{s='S',r='6',},{s='S',r='7',},{s='S',r='8',},{s='S',r='9',},{s='S',r='T',},{s='S',r='J',},{s='S',r='Q',},{s='S',r='K',},{s='S',r='A',},
            {s='S',r='J',},{s='S',r='Q',},{s='S',r='K',},
        }
    },

    calculate = function(self, context)
        if context.final_scoring_step then
            local faces = 0
            for k, v in ipairs(context.scoring_hand) do
                if v:is_face() and not v.debuff then
                    faces = faces + 1
                end
            end
            local temp_sound
            if faces > 0 then
                temp_sound = "multhit2"
            else
                temp_sound = "timpani"
            end
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound(temp_sound, 1)
                    attention_text({
                        scale = 1.4,
                        text = "Faces!",
                        color = G.C.MULT,
                        hold = 1.4,
                        align = "cm",
                        offset = { x = 0, y = -2.7 },
                        major = G.play,
                    })
                    return true
                end,
            }))
            return {
                Xmult = faces
            }
        elseif context.destroying_card then
            local first_card = nil
            for k, v in ipairs(context.scoring_hand) do
                if v:is_face() and not v.debuff then
                    first_card = v
                    break
                end
            end
            if context.destroying_card == first_card then
                return {remove = true}
            end
            return nil
        end
    end
}
