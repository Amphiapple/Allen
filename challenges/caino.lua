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
