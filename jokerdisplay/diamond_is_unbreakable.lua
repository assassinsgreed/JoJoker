local jd_def = JokerDisplay.Definitions

jd_def["j_jojoker_voice_of_love"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult",  colour = G.C.MULT },
    },
    reminder_text = {
        { text = "Hearts only", colour = G.C.GREY, },
    },
}

jd_def["j_jojoker_shizuka"] = {
    text = {
        { text = "Secret hand", colour = G.C.GREEN }
    },
    reminder_text = {
        { text = "+", colour = G.C.GREY, },
        { ref_table = "card.ability.extra", ref_value = "levels", colour = G.C.GREY},
        { text = " levels when played", colour = G.C.GREY }
    },
}

jd_def["j_jojoker_red_hot_chili_pepper"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.joker_display_values", ref_value = "mult_given", retrigger_type = "mult_given",  colour = G.C.MULT },
    },
    calc_function = function(card)
        if G.GAME and G.GAME.dollars > 0 then
            card.joker_display_values.mult_given = card.ability.extra.mult_mod * G.GAME.dollars
        else
            card.joker_display_values.mult_given = 0
        end
    end
}

jd_def["j_jojoker_the_hand"] = {
    extra = {
        {
            { text = "Boosted ", colour = G.C.GREY },
            { ref_table = "card.ability.extra", ref_value = "buffed_rank_one", colour = G.C.GREEN},
            { text = " & ", colour = G.C.GREY },
            { ref_table = "card.ability.extra", ref_value = "buffed_rank_two", colour = G.C.GREEN},
        },
        {
            { text = "Debuffed ", colour = G.C.GREY, },
            { ref_table = "card.ability.extra", ref_value = "debuff_rank", colour = G.C.RED},
        },
        {
            { text = "+", colour = G.C.MULT },
            { ref_table = "card.ability.extra", ref_value = "mult_mod", retrigger_type = "mult_mod",  colour = G.C.MULT }
        }
    }
}

jd_def["j_jojoker_superfly"] = {
    text = {
        { text = "Disable boss blind", colour = G.C.GREY }
    },
    reminder_text = {
        { text = "When sold", colour = G.C.GREY, }
    }
}

jd_def["j_jojoker_crazy_diamond"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult",  colour = G.C.MULT },
    },
    reminder_text = {
        { text = "Diamonds only", colour = G.C.GREY, },
    },
}

jd_def["j_jojoker_bad_company"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table ="card.joker_display_values", ref_value = "mult", colour = G.C.MULT }
    },
    reminder_text = {
        { text = ">", colour = G.C.GREY, },
        { ref_table = "card.joker_display_values", ref_value = "starting_deck_size", retrigger_type = "starting_deck_size",  colour = G.C.GREY },
        { text = " in deck", colour = G.C.GREY, },
    },
    calc_function = function(card)
        card.joker_display_values.mult = get_bad_company_mult(card)
        card.joker_display_values.starting_deck_size = G.GAME.starting_deck_size
    end
}

jd_def["j_jojoker_cheap_trick"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    }
}

jd_def["j_jojoker_yoshikage_kira"] = {
    text = {
        { text = "+", colour = G.C.GREY },
        { ref_table = "card.ability.extra", ref_value = "hands", colour = G.C.GREY },
        { text = " hands", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_cinderella"] = {
    text = {
        { text = "First to Queen/King", colour = G.C.GREY }
    },
    reminder_text = {
        { text = "If not already", colour = G.C.GREY, }
    }
}

jd_def["j_jojoker_reimi"] = {
    text = {
        { text = "Random Spectral", colour = G.C.PURPLE }
    },
    reminder_text = {
        { text = "After boss blinds", colour = G.C.GREY, }
    },
}

jd_def["j_jojoker_angelo"] = {
    text = {
        { text = "Retrigger face & stone", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "(Needs both scoring)", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_hayato"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "xmult", retrigger_type = "exp" }
            }
        }
    },
    reminder_text = {
        { text = "(Per face down, none dead)", colour = G.C.GREY },
    },
    calc_function = function(card)
        local text, poker_hands = JokerDisplay.evaluate_hand()
        local hand_cards = poker_hands[text] and poker_hands[text][1]
        card.joker_display_values.xmult = hand_cards and get_hayato_xmult(card, hand_cards, JokerDisplay.current_hand) or 1
    end
}

jd_def["j_jojoker_kira_kosaku_kawajiri"] = {
    text = {
        { text = "+$", colour = G.C.GOLD },
        { ref_table = "card.joker_display_values", ref_value = "payout", retrigger_type = "mult", colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "(", colour = G.C.GREY },
        { ref_table = "card.ability.extra", ref_value = "faces", colour = G.C.GREY },
        { text = "+ faces discarded)", colour = G.C.GREY },
    },
    calc_function = function(card)
        -- Face down cards are left out so the display doesn't reveal them
        local visible_cards = {}
        for _, highlighted in ipairs(G.hand.highlighted) do
            if highlighted.facing ~= 'back' then visible_cards[#visible_cards + 1] = highlighted end
        end
        card.joker_display_values.payout = G.GAME.current_round.discards_left > 0 and get_kira_kosaku_kawajiri_payout(card, visible_cards) or 0
    end
}

jd_def["j_jojoker_atom_heart_father"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    }
}

jd_def["j_jojoker_surface"] = {
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "blueprint_compat", colour = G.C.GREY },
        { text = ")" }
    },
    calc_function = function(card)
        local copied_joker, copied_debuff = JokerDisplay.calculate_blueprint_copy(card)
        card.joker_display_values.blueprint_compat = localize('k_incompatible')
        JokerDisplay.copy_display(card, copied_joker, copied_debuff)
    end,
    get_blueprint_joker = function(card)
        return G.jokers.cards[1]
    end
}

jd_def["j_jojoker_killer_queen"] = {
    text = {
        { ref_table = "card.ability.extra", ref_value = "numerator", retrigger_type = "numerator",  colour = G.C.GOLD },
        { text = " in ", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "denominator", retrigger_type = "denominator",  colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "Rewind blind after beating boss", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_heavens_door"] = {
    text = {
        { text = "Get random tag", colour = G.C.GREY }
    },
    reminder_text = {
        { text = "After beating boss", colour = G.C.GREY }
    },
}

jd_def["j_jojoker_the_lock"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "curr_mult", retrigger_type = "curr_mult",  colour = G.C.MULT },
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.joker_display_values", ref_value = "most_played_hand", colour = G.C.GREY },
        { text = ")" }
    },
    calc_function = function(card)
        card.joker_display_values.most_played_hand = get_most_played_hand_info().name
    end
}

jd_def["j_jojoker_harvest"] = {
    text = {
        { text = "+$", colour = G.C.GOLD },
        { ref_table = "card.joker_display_values", ref_value = "payout", colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "At end of round", colour = G.C.GREY },
    },
    calc_function = function(card)
        card.joker_display_values.payout = get_harvest_payout(card)
    end
}

jd_def["j_jojoker_echoes_act_3"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    }
}

jd_def["j_jojoker_aqua_necklace"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "chips",  colour = G.C.CHIPS },
    },
    reminder_text = {
        { text = "Flush", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_highway_star"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS },
        { text = " +", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT },
    },
}

jd_def["j_jojoker_enigma"] = {
    text = {
        { text = "Adds random seal", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "at end of round", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_ghost_girl_alley"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS },
        { text = " +", colour = G.C.MULT },
        { ref_table = "card.joker_display_values", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT },
    },
    reminder_text = {
        { text = "+$", colour = G.C.GOLD },
        { ref_table = "card.joker_display_values", ref_value = "payout", colour = G.C.GOLD },
        { text = " at end of round", colour = G.C.GREY },
    },
    calc_function = function(card)
        local antes = (G.GAME.jojoker_bosses_beaten or 0)
        card.joker_display_values.chips = antes * card.ability.extra.chips_mod
        card.joker_display_values.mult = antes * card.ability.extra.mult_mod
        card.joker_display_values.payout = antes * card.ability.extra.money_mod
    end
}

jd_def["j_jojoker_earth_wind_and_fire"] = {
    text = {
        { text = "Duplicates allowed", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_echoes_act_1"] = {
    text = {
        { text = "Retrigger held cards", colour = G.C.GREY },
    },
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        return held_in_hand and joker_card.ability.extra.retriggers or 0
    end,
}

jd_def["j_jojoker_boy_ii_man"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult", colour = G.C.CHIPS },
    },
}

jd_def["j_jojoker_ratt"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult", retrigger_type = "exp" }
            }
        }
    },
}

jd_def["j_jojoker_stray_cat"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "Xmult", retrigger_type = "exp" }
            }
        }
    },
    reminder_text = {
        { text = "(", colour = G.C.GREY },
        { ref_table = "card.joker_display_values", ref_value = "state", colour = G.C.GREY },
        { text = ")", colour = G.C.GREY },
    },
    calc_function = function(card)
        local asleep = card.ability.extra.asleep
        card.joker_display_values.Xmult = asleep and 1 or card.ability.extra.Xmult
        card.joker_display_values.state = localize(asleep and 'asleep' or 'awake')
    end
}
