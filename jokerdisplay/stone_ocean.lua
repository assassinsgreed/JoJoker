local jd_def = JokerDisplay.Definitions

jd_def["j_jojoker_goo_goo_dolls"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.joker_display_values", ref_value = "mult", colour = G.C.MULT },
    },
    reminder_text = {
        { text = "<", colour = G.C.GREY, },
        { ref_table = "card.joker_display_values", ref_value = "starting_deck_size", colour = G.C.GREY },
        { text = " in deck", colour = G.C.GREY, },
    },
    calc_function = function(card)
        card.joker_display_values.mult = get_goo_goo_dolls_mult(card)
        card.joker_display_values.starting_deck_size = G.GAME.starting_deck_size
    end
}

jd_def["j_jojoker_stone_free"] = {
    text = {
        { text = "Retrigger stone", colour = G.C.GREY, },
    },
}

jd_def["j_jojoker_made_in_heaven"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    },
    reminder_text = {
        { text = "1 hand, max hand size", colour = G.C.GREY }
    }
}

jd_def["j_jojoker_dragons_dream"] = {
    extra = {
        {
            {
                border_nodes = {
                    { text = "X" },
                    { ref_table = "card.ability.extra", ref_value = "curr_Xmult" }
                }
            }
        },
        {
            { text = "+", colour = G.C.MONEY },
            { ref_table = "card.ability.extra", ref_value = "curr_money", retrigger_type = "curr_money",  colour = G.C.MONEY },
        },
        {
            { text = "+", colour = G.C.MULT },
            { ref_table = "card.ability.extra", ref_value = "curr_mult", retrigger_type = "curr_mult",  colour = G.C.MULT },
        },
        {
            { text = "+", colour = G.C.CHIPS },
            { ref_table = "card.ability.extra", ref_value = "curr_chips", retrigger_type = "curr_chips",  colour = G.C.CHIPS },
        }
    },
    reminder_text = {
        { text = "Changes when hand played", colour = G.C.GREY }
    }
}

jd_def["j_jojoker_green_green_grass_of_home"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xchips" }
            },
            border_colour = G.C.CHIPS
        }
    },
    reminder_text = {
        { text = "High Card", colour = G.C.GREY }
    }
}

jd_def["j_jojoker_survivor"] = {
    text = {
        { text = "Splash enabled", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_foo_fighters"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "chips",  colour = G.C.CHIPS },
    },
}

jd_def["j_jojoker_savage_garden"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    }
}

jd_def["j_jojoker_pucci"] = {
    text = {
        { text = "Retrigger primes", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "(2, 3, 5, 7, Jack, King)", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_white_snake"] = {
    text = {
        { text = "Convert Wild", colour = G.C.GREY }
    },
    reminder_text = {
        { ref_table = "card.ability.extra", ref_value = "numerator", retrigger_type = "numerator",  colour = G.C.GOLD },
        { text = " in ", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "denominator", retrigger_type = "denominator",  colour = G.C.GOLD },
    },
}

jd_def["j_jojoker_burning_down_the_house"] = {
    text = {
        { text = "Prevents Death", colour = G.C.GREY }
    },
    reminder_text = {
        { text = "Is destroyed after", colour = G.C.GREY }
    },
}

jd_def["j_jojoker_limp_bizkit"] = {
    text = {
        { ref_table = "card.ability.extra", ref_value = "numerator", retrigger_type = "numerator",  colour = G.C.GOLD },
        { text = " in ", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "denominator", retrigger_type = "denominator",  colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "Destroyed -> Negative", colour = G.C.GREY, },
    },
}

jd_def["j_jojoker_marilyn_manson"] = {
    text = {
        { text = "Up to ", colour = G.C.GREY },
        { text = "$", colour = G.C.MONEY },
        { ref_table = "card.ability.extra", ref_value = "debt", retrigger_type = "debt",  colour = G.C.MONEY },
        { text = " in debt", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "+$", colour = G.C.MONEY },
        { ref_table = "card.ability.extra", ref_value = "debt_repay", retrigger_type = "debt_repay",  colour = G.C.MONEY },
        { text = " if 0 discards", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_c_moon"] = {
    text = {
        { text = "Equalizes ", colour = G.C.GREY },
        { text = "chips", colour = G.C.CHIPS },
        { text = " & ", colour = G.C.GREY },
        { text = "mult", colour = G.C.MULT },
    }
}

jd_def["j_jojoker_planet_waves"] = {
    text = {
        { ref_table = "card.ability.extra", ref_value = "numerator", retrigger_type = "numerator",  colour = G.C.GOLD },
        { text = " in ", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "denominator", retrigger_type = "denominator",  colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "Duplicate planet cards", colour = G.C.GREY, },
    },
}

jd_def["j_jojoker_kiss"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "chips",  colour = G.C.CHIPS },
    },
}

jd_def["j_jojoker_jumpin_jack_flash"] = {
    text = {
        { text = "Retrigger Jacks", colour = G.C.GREY },
    },
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        return playing_card:get_id() == 11 and joker_card.ability.extra.retriggers or 0
    end,
}

jd_def["j_jojoker_under_world"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS },
    },
    calc_function = function(card)
        local chips = 0
        local _, _, scoring_hand = JokerDisplay.evaluate_hand()
        for _, scoring_card in pairs(scoring_hand) do
            if not scoring_card.debuff then
                chips = chips + get_under_world_card_chips(card, scoring_card) * JokerDisplay.calculate_card_triggers(scoring_card, scoring_hand)
            end
        end
        card.joker_display_values.chips = chips
    end
}

jd_def["j_jojoker_loccobarocco_and_charlotte"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS },
    },
    reminder_text = {
        { text = "Debuffed cards", colour = G.C.GREY },
    },
    calc_function = function(card)
        local _, _, scoring_hand = JokerDisplay.evaluate_hand()
        card.joker_display_values.chips = get_loccobarocco_chips(card, scoring_hand)
    end
}

jd_def["j_jojoker_anasui_m"] = {
    text = {
        { text = "+", colour = G.C.BLUE },
        { ref_table = "card.ability.extra", ref_value = "hands", colour = G.C.BLUE },
        { text = " hands", colour = G.C.BLUE },
    },
    reminder_text = {
        { ref_table = "card.ability.extra", ref_value = "discards", colour = G.C.RED },
        { text = " discard", colour = G.C.RED },
    },
}

jd_def["j_jojoker_anasui_f"] = {
    text = {
        { text = "+", colour = G.C.RED },
        { ref_table = "card.ability.extra", ref_value = "discards", colour = G.C.RED },
        { text = " discards", colour = G.C.RED },
    },
    reminder_text = {
        { ref_table = "card.ability.extra", ref_value = "hands", colour = G.C.BLUE },
        { text = " hand", colour = G.C.BLUE },
    },
}

jd_def["j_jojoker_dios_bone"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    },
    reminder_text = {
        { text = "Remaining: ", colour = G.C.GREY },
        { ref_table = "card.ability.extra", ref_value = "scored_cards_remaining", colour = G.C.GREY }
    },
    calc_function = function(card)
        local _, _, scoring_hand = JokerDisplay.evaluate_hand()
        local activates = #scoring_hand > 0 and #scoring_hand >= card.ability.extra.scored_cards_remaining
        card.joker_display_values.xmult = activates and card.ability.extra.Xmult or 1
    end
}

jd_def["j_jojoker_jailhouse_lock"] = {
    text = {
        { text = "+", colour = G.C.FILTER },
        { ref_table = "card.joker_display_values", ref_value = "levels", colour = G.C.FILTER },
        { text = " Lv", colour = G.C.FILTER },
    },
    reminder_text = {
        { text = "(", colour = G.C.GREY },
        { ref_table = "card.joker_display_values", ref_value = "tracked_hands", colour = G.C.GREY },
        { text = ")", colour = G.C.GREY },
    },
    calc_function = function(card)
        local text = JokerDisplay.evaluate_hand()
        local levels_up = jailhouse_lock_tracks(text) and not jailhouse_lock_blocks(text, card.ability.extra.hand_types)
        card.joker_display_values.levels = levels_up and card.ability.extra.levels or 0
        card.joker_display_values.tracked_hands = get_jailhouse_tracked_hands_text(card.ability.extra.hand_types)
    end
}

jd_def["j_jojoker_weather_report"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    },
    reminder_text = {
        { text = "(", colour = G.C.GREY },
        { ref_table = "card.ability.extra", ref_value = "numerator", colour = G.C.GOLD },
        { text = " in ", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "denominator", colour = G.C.GOLD },
        { text = " Heavy Weather)", colour = G.C.GREY },
    },
    calc_function = function(card)
        card.joker_display_values.xmult = card.ability.extra.Xmult ^ #SMODS.find_card('j_jojoker_snail')
    end
}

jd_def["j_jojoker_diver_down"] = {
    text = {
        { text = "Copy random rank & suit", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "after scoring", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_highway_to_hell"] = {
    text = {
        { ref_table = "card.ability.extra", ref_value = "numerator", retrigger_type = "numerator",  colour = G.C.GOLD },
        { text = " in ", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "denominator", retrigger_type = "denominator",  colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "Debuffed -> Negative", colour = G.C.GREY, },
    },
}

jd_def["j_jojoker_johngalli_a"] = {
    text = {
        { text = "Flipped Jokers", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "(In shop, gains edition when bought)", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_sons_of_dio"] = {
    text = {
        { text = "Level up discard", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "(Three of a Kind)", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_snail"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "chips", colour = G.C.CHIPS },
    },
    calc_function = function(card)
        card.joker_display_values.chips = card.ability.extra.chips + card.ability.extra.chips_mod
    end
}
