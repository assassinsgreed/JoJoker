local jd_def = JokerDisplay.Definitions

jd_def["j_jojoker_mandom"] = {
    text = {
        { ref_table = "card.joker_display_values", ref_value = "status", retrigger_type = "mult" },
        { text = " Left" },
    },
    text_config = { colour = G.C.GREY },
    calc_function = function(card)
        card.joker_display_values.status = card.ability.extra.card_max - card.ability.extra.cards
    end,
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        local remaining = joker_card.ability.extra.card_max - joker_card.ability.extra.cards
        if remaining >= #scoring_hand then return 1 end

        for i = 1, remaining do
            if playing_card == scoring_hand[i] then
                return 1
            end
        end
        return 0
    end,
}

jd_def["j_jojoker_the_fifth_lesson"] = {
    text = {
        { text = "Shortcut Active", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_chocolate_disco"] = {
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "ante_value", retrigger_type = "ante_value" },
    },
    reminder_text = {
        { ref_table = "card.joker_display_values", ref_value = "rank_type", retrigger_type = "rank_type", colour = G.C.GREY },
        { text = " this blind", colour = G.C.GREY }
    },
    calc_function = function(card)
        local isOddAnte = G.GAME.round_resets.blind_ante % 2 == 1

        if isOddAnte then
            card.joker_display_values.ante_value = card.ability.extra.chips
            card.joker_display_values.rank_type = "Odd"
        else
            card.joker_display_values.ante_value = card.ability.extra.mult
            card.joker_display_values.rank_type = "Even"
        end
    end,
    style_function = function(card, text, reminder_text, extra)
        local isOddAnte = G.GAME and G.GAME.round_resets.blind_ante % 2 == 1
        text.children[1].config.colour = isOddAnte and G.C.CHIPS or G.C.MULT
        if text and text.children[2] then
            text.children[2].config.colour = isOddAnte and G.C.CHIPS or G.C.MULT
        end
        return false
    end
}

jd_def["j_jojoker_oh_lonesome_me"] = {
    text = {
        { text = "+", colour = G.C.GREEN },
        { ref_table = "card.ability.extra", ref_value = "hand_size", retrigger_type = "hand_size", colour = G.C.GREEN },
    },
    reminder_text = {
        { text = "Hand Size", colour = G.C.GREY }
    },
}

jd_def["j_jojoker_hey_ya"] = {
    text = {
        { ref_table = "card.ability.extra", ref_value = "numerator", retrigger_type = "numerator",  colour = G.C.GOLD },
        { text = " in ", colour = G.C.GOLD },
        { ref_table = "card.ability.extra", ref_value = "denominator", retrigger_type = "denominator",  colour = G.C.GOLD },
    },
    reminder_text = {
        { text = "Convert Lucky Card", colour = G.C.GREY }
    },
}

jd_def["j_jojoker_tattoo_you"] = {
    text = {
        { text = "Convert 1 to ", colour = G.C.GREY },
        { text = "Jack", colour = G.C.GREEN },
    }
}

jd_def["j_jojoker_danny_sbr"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    }
}

jd_def["j_jojoker_turbo_eyes"] = {
    text = {
        { text = "+" },
        { ref_table = "card.joker_display_values", ref_value = "chips", retrigger_type = "mult" }
    },
    text_config = { colour = G.C.CHIPS },
    calc_function = function(card)
        local chips = 0
        if G.scan_view then
            for k, v in pairs(G.scan_view.cards) do
                chips = chips + joker_total_chips(v) * (v:get_seal() == 'Red' and 2 or 1)
            end
            card.joker_display_values.chips = chips
        else
            card.joker_display_values.chips = 0
        end
    end
}

jd_def["j_jojoker_the_true_mans_world"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    }
}

jd_def["j_jojoker_civil_war"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "chips", colour = G.C.CHIPS },
    }
}

jd_def["j_jojoker_the_first_napkin"] = {
    extra = {
        {
            { text = "+ Mult", colour = G.C.MULT },
            { text = " on first discard", colour = G.C.GREY },
        },
        {
            { text = "+ Chips", colour = G.C.CHIPS },
            { text = " on first play", colour = G.C.GREY },
        }
    }
}

jd_def["j_jojoker_slow_dancer"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT },
    },
    reminder_text = {
        { text = "Previous hand: ", colour = G.C.GREY },
        { ref_table = "card.ability.extra", ref_value = "previous_hand", retrigger_type = "previous_hand", colour = G.C.GREY },
        { text = " cards", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_valkyrie"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chip_payout", retrigger_type = "chip_payout", colour = G.C.CHIPS },
    },
    text_config = { colour = G.C.CHIPS },
    calc_function = function(card)
        if G.GAME then
            card.joker_display_values.chip_payout = #G.deck.cards * card.ability.extra.chips_per_card
        else
            card.joker_display_values.chip_payout = 0
        end
    end,
    reminder_text = {
        { text = "Scored cards remaining: ", colour = G.C.GREY },
        { ref_table = "card.ability.extra", ref_value = "scored_cards_remaining", retrigger_type = "scored_cards_remaining", colour = G.C.GREY }
    }
}

jd_def["j_jojoker_wavering_heart"] = {
    extra = {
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
        { text = "Upgrades on reroll", colour = G.C.GREY }
    }
}

jd_def["j_jojoker_dark_determination"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "Xmult" }
            }
        }
    },
    reminder_text = {
        { text = "Upgrades when not rerolled", colour = G.C.GREY }
    }
}

jd_def["j_jojoker_ball_breaker"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "mult", retrigger_type = "mult", colour = G.C.MULT },
    },
    reminder_text = {
        { text = "[Ace, 2, 3, 5, 8, or King]", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_left_side_ataxia"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "current_chips", retrigger_type = "current_chips", colour = G.C.CHIPS },
    },
}

jd_def["j_jojoker_love_train"] = {
    text = {
        { text = "Glass never shatters", colour = G.C.GREY }
    },
}

jd_def["j_jojoker_in_a_silent_way"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.ability.extra", ref_value = "current_mult", retrigger_type = "current_mult", colour = G.C.MULT },
    },
}

jd_def["j_jojoker_d4c"] = {
    text = {
        { ref_table = "card.joker_display_values", ref_value = "caught", colour = G.C.FILTER },
        { text = " Caught", colour = G.C.GREY },
    },
    calc_function = function(card)
        card.joker_display_values.caught = #get_d4c_caught_jokers(card)
    end,
}

jd_def["j_jojoker_tomb_of_the_boom"] = {
    text = {
        { ref_table = "card.joker_display_values", ref_value = "status", colour = G.C.GREY },
    },
    calc_function = function(card)
        local first_hand = G.GAME and G.GAME.current_round.hands_played == 0
        card.joker_display_values.status = first_hand and "Active" or "Inactive"
    end,
}

jd_def["j_jojoker_scary_monsters"] = {
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.ability.extra", ref_value = "xmult" }
            }
        }
    },
    reminder_text = {
        { text = "Per scoring card", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_boku_no_rhythm_wo_kiitekure"] = {
    text = {
        { text = "+", colour = G.C.RED },
        { ref_table = "card.ability", ref_value = "d_size", colour = G.C.RED },
        { text = " Discard", colour = G.C.GREY },
    },
    reminder_text = {
        { text = "(Destroys 1 random discarded card)", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_wired"] = {
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.joker_display_values", ref_value = "first_mult", colour = G.C.MULT },
        { text = " / ", colour = G.C.GREY },
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.joker_display_values", ref_value = "second_mult", colour = G.C.MULT },
    },
    calc_function = function(card)
        local mults = {}
        for _, hand_card in ipairs(G.hand and G.hand.cards or {}) do
            if hand_card.ability.jojoker_wired then
                local scores = not hand_card.debuff and not SMODS.has_no_rank(hand_card)
                mults[#mults + 1] = scores and hand_card:get_id() * card.ability.extra.rank_multiplier or 0
            end
        end
        card.joker_display_values.first_mult = mults[1] or 0
        card.joker_display_values.second_mult = mults[2] or 0
    end,
}

jd_def["j_jojoker_cream_starter"] = {
    text = {
        { text = "Lowest ", colour = G.C.GREY },
        { text = "-", colour = G.C.FILTER },
        { ref_table = "card.ability.extra", ref_value = "ranks", colour = G.C.FILTER },
        { text = " / Highest ", colour = G.C.GREY },
        { text = "+", colour = G.C.FILTER },
        { ref_table = "card.ability.extra", ref_value = "ranks", colour = G.C.FILTER },
    },
    reminder_text = {
        { text = "(Rank)", colour = G.C.GREY },
    },
}

jd_def["j_jojoker_sugar_mountain"] = {
    text = {
        { text = "$", colour = G.C.MONEY },
        { ref_table = "card.ability.extra", ref_value = "spend_left", retrigger_type = "spend_left", colour = G.C.MONEY },
    },
    reminder_text = {
        { text = "Left to spend", colour = G.C.GREY },
    }
}

jd_def["j_jojoker_johnny_joestar"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.joker_display_values", ref_value = "chips", colour = G.C.CHIPS },
    },
    reminder_text = {
        { text = "(", colour = G.C.GREY },
        { ref_table = "card.joker_display_values", ref_value = "rank", colour = G.C.FILTER },
        { text = ")", colour = G.C.GREY },
    },
    calc_function = function(card)
        local rank = card.ability.extra.rank
        local _, _, scoring_hand = JokerDisplay.evaluate_hand()
        local count = 0
        for _, v in pairs(scoring_hand) do
            if v:get_id() == rank and not v.debuff then
                count = count + JokerDisplay.calculate_card_triggers(v, scoring_hand)
            end
        end
        card.joker_display_values.chips = count * card.ability.extra.chips
        card.joker_display_values.rank = rank == 14 and localize('Ace', 'ranks') or tostring(rank)
    end
}

jd_def["j_jojoker_steven_steel"] = {
    text = {
        { text = "$", colour = G.C.MONEY },
        { ref_table = "card.joker_display_values", ref_value = "dollars", colour = G.C.MONEY },
    },
    reminder_text = {
        { text = "At end of round", colour = G.C.GREY },
    },
    calc_function = function(card)
        card.joker_display_values.dollars = get_steven_steel_payout(card)
    end
}

jd_def["j_jojoker_catch_the_rainbow"] = {
    text = {
        { text = "+", colour = G.C.CHIPS },
        { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "chips", colour = G.C.CHIPS },
    },
}
