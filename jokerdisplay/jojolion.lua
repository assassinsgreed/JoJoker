local jd_def = JokerDisplay.Definitions

jd_def["j_jojoker_soft_and_wet"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult",  colour = G.C.MULT },
    }
}

jd_def["j_jojoker_paper_moon_king"] = {
    text = {
        { text = "Pareidolia enabled", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_josuke_higashikata_jjl"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "chips",  colour = G.C.CHIPS },
    },
    reminder_text = {
        { text = "Two Pair", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_milagro_man"] = {
    text = {
        { text = "Doubles interest", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_higashikata_house"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "chips",  colour = G.C.CHIPS },
    },
    reminder_text = {
        { text = "Full House", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_higashikata_fruit_parlor"] = {
    text = {
        { text = "$", colour = G.C.MONEY },
        { ref_table = "card.ability.extra", ref_value = "pair_money", retrigger_type = "pair_money",  colour = G.C.MONEY },
        { text = " / $", colour = G.C.MONEY },
        { ref_table = "card.ability.extra", ref_value = "two_pair_money", retrigger_type = "two_pair_money",  colour = G.C.MONEY },
    },
    reminder_text = {
        { text = "Pair / Two Pair", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_wall_eyes"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "chips", colour = G.C.CHIPS },
    },
    reminder_text = {
        { text = "Stone cards", colour = G.C.GREY },
    },
    calc_function = function(card)
        card.joker_display_values.chips = get_wall_eyes_chips(card)
    end
}

jd_def["j_jojoker_i_am_a_rock"] = {
    text = {
        { text = "Unscored to Stone", colour = G.C.GREY }
    },
}

jd_def["j_jojoker_california_king_bed"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    }
}

jd_def["j_jojoker_doctor_wu"] = {
    text = {
        { text = "Stone card on blind", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_wonder_of_u"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    },
    reminder_text = {
        { ref_table = "card.ability.extra", ref_value = "rounds_left", retrigger_type = "rounds_left",  colour = G.C.GREY },
        { text = " rounds remaining", colour = G.C.GREY }
    }
}

jd_def["j_jojoker_paisley_park"] = {
    text = {
        { text = "+", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "booster_limit", retrigger_type = "booster_limit",  colour = G.C.GOLD },
        { text = " booster packs", colour = G.C.GOLD }
    },
    reminder_text = {
        { text = "In Shops", colour = G.C.GREY }
    }
}

jd_def["j_jojoker_space_trucking"] = {
    text = {
        { ref_table = "card.ability.extra", ref_value = "numerator", retrigger_type = "numerator",  colour = G.C.GOLD },
        { text = " in ", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "denominator", retrigger_type = "denominator",  colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "Make held consumable negative", colour = G.C.GREY, },
    },
}

jd_def["j_jojoker_fun_fun_fun"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult_mod", retrigger_type = "mult_mod",  colour = G.C.MULT },
    },
    reminder_text = {
        { text = "To discarded held card", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_blue_hawaii"] = {
    text = {
        { text = "Spreads enhancement", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_speed_king"] = {
    text = {
        { ref_table = "card.joker_display_values", ref_value = "heat", colour = G.C.RED },
    },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "status", colour = G.C.GREY },
    },
    calc_function = function(card)
        if card.ability.extra.unlocked then
            card.joker_display_values.heat = "Joker lost"
            card.joker_display_values.status = "Until next blind"
        elseif card.ability.extra.blocked_by_eternal then
            card.joker_display_values.heat = "Can't heat"
            card.joker_display_values.status = "Eternal to the right"
        elseif jojoker_speed_king_target(card) then
            card.joker_display_values.heat = card.ability.extra.heat.."/"..card.ability.extra.burnout_rounds.." rounds"
            card.joker_display_values.status = "Until burnout"
        else
            card.joker_display_values.heat = "Unlocked"
            card.joker_display_values.status = "Locks on blind start"
        end
    end
}

jd_def["j_jojoker_awaking_iii_leaves"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "chips",  colour = G.C.CHIPS },
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "last_hand", colour = G.C.FILTER },
        { text = ")" }
    },
    calc_function = function(card)
        local recent = G.GAME.jojoker_recent_hand_types or {}
        card.joker_display_values.last_hand = recent[#recent] and localize(recent[#recent], 'poker_hands') or localize('none_used')
    end
}

jd_def["j_jojoker_doggy_style"] = {
    text = {
        { text = "Share upgrades", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "(Left & Right)" }
    },
}

jd_def["j_jojoker_ozon_baby"] = {
    text = {
        { text = "X", colour = G.C.MONEY },
        { ref_table = "card.ability.extra", ref_value = "payout_mult", colour = G.C.MONEY },
        { text = " cash out", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_vitamin_c"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult", retrigger_type = "exp" }
            }
        }
    },
}
