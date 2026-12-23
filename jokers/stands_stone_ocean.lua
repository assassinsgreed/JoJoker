-- Stone Ocean Stands

local goo_goo_dolls = {
    name = "goo_goo_dolls",
    rarity = 1,
    cost = 4,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.DECK_SHRINKING } },
    conflicts = { bad_company = "wants_a_thinner_deck", doctor_wu = "wants_a_thinner_deck", empress = "wants_a_thinner_deck" },
    similar = { jojoker.similar.DECK_SIZE_COUNTERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { mult = 4 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.mult, G.GAME.starting_deck_size, get_goo_goo_dolls_mult(center)}
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local mult_given = get_goo_goo_dolls_mult(card)
            if mult_given > 0 then
                jojoker.debug("Goo Goo Dolls: Giving "..mult_given.." mult based on current deck size of "..#G.playing_cards..".")
                return {
                    message = localize{type = 'variable', key = 'a_mult', vars = {mult_given}},
                    colour = G.C.MULT,
                    mult_mod = mult_given
                }
            end
        end
    end
}

local stone_free = {
    name = "stone_free",
    rarity = 2,
    cost = 4,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { support = { jojoker.themes.STONE_CARDS, jojoker.themes.RETRIGGERS } },
    similar = { jojoker.similar.RANK_RETRIGGERS },
    blueprint_compat = true,
    config = {extra = {retriggers = 1}},
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.retriggers}
        }
    end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            if context.other_card.config.center == G.P_CENTERS.m_stone then
                jojoker.debug("Stone Free: Retriggering stone card")
                return {
                    message = localize('k_again_ex'),
                    repetitions = card.ability.extra.retriggers,
                    card = card
                }
            end
        end
    end
}

local made_in_heaven = {
    name = "made_in_heaven",
    rarity = 4,
    cost = 10,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.MADE_IN_HEAVEN }, support = { jojoker.themes.HAND_SIZE } },
    conflicts = { horus = "cuts_your_hands_down_to", the_true_mans_world = "cuts_your_hands_down_to", speedwagon_bt = "cuts_your_hands_down_to", california_king_bed = "cuts_your_hands_down_to", star_platinum = "cuts_your_hands_down_to", under_world = "cuts_your_hands_down_to", speedwagon = "cuts_your_discards_down_to", old_joseph_joestar = "cuts_your_discards_down_to", boku_no_rhythm_wo_kiitekure = "cuts_your_discards_down_to", toilet_pig = "cuts_your_discards_down_to", hamon = "cuts_your_discards_down_to", sons_of_dio = "cuts_your_discards_down_to", kira_kosaku_kawajiri = "cuts_your_discards_down_to", catch_the_rainbow = "cuts_your_discards_down_to" },
    blueprint_compat = false,
    perishable_compat = false,
    eternal_compat = false,
    config = {extra = {hands = 1, discards = 0, Xmult = 1, Xmult_mod = 1}},
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.hands, center.ability.extra.discards, center.ability.extra.Xmult, center.ability.extra.Xmult_mod}
        }
    end,
    calculate = function(self, card, context)
        -- Reduce hands to 1, discards to 0, and increase hand size to deck size. Gains 0.5x mult per hand and discard lost
        if context.setting_blind and not context.blueprint then
            local hands_mult = card.ability.extra.Xmult_mod * (G.GAME.current_round.hands_left - 1)
            local discards_mult = card.ability.extra.Xmult_mod * G.GAME.current_round.discards_left
            -- Floor at X1 so entering a blind with nothing to lose (e.g. The Needle) can't zero out scores
            card.ability.extra.Xmult = math.max(1, hands_mult + discards_mult)
            jojoker.debug("Made In Heaven: Setting Xmult to "..card.ability.extra.Xmult)

            if G.hand.config.card_limit < #G.deck.cards then
                G.hand:change_size(#G.deck.cards)
                G.GAME.round_resets.temp_handsize = #G.deck.cards
            end
            ease_discard(-G.GAME.current_round.discards_left, nil, true)
            if G.GAME.blind.name ~= "The Needle" then
                ease_hands_played(-G.GAME.current_round.hands_left + 1)
            end
        end

        if context.joker_main then
            return {
                message = localize{type = 'variable', key = 'a_xmult', vars = {card.ability.extra.Xmult}},
                colour = G.C.XMULT,
                Xmult_mod = card.ability.extra.Xmult
            }
        end
    end
}

local dragons_dream = {
    name = "dragons_dream",
    rarity = 2,
    cost = 7,
    jtype = "Stand",
    part = "stone_ocean",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {extra = {
        chip_mod = 15,
        mult_mod = 5,
        money_mod = 1,
        xmult_mod = 0.2,
        curr_chips = 15,
        curr_mult = 5,
        curr_money = 1,
        curr_Xmult = 1}},
    loc_vars = function(self, info_queue, center)
        return {
            vars = {
                center.ability.extra.chip_mod,
                center.ability.extra.mult_mod,
                center.ability.extra.money_mod,
                center.ability.extra.xmult_mod,
                center.ability.extra.curr_chips,
                center.ability.extra.curr_mult,
                center.ability.extra.curr_money,
                center.ability.extra.curr_Xmult}
            }
    end,
    calculate = function(self, card, context)
        -- When hand played, randomly change values
        if context.before and context.scoring_hand then
            if not context.blueprint then
                local chosenValue = math.random(0, 3)
                local add_remove = math.random(0, 1) == 0 and -1 or 1
                local modValue = nil
                local modText = nil
                
                if (chosenValue == 0) then
                    modValue = add_remove * card.ability.extra.chip_mod
                    card.ability.extra.curr_chips = math.max(0, card.ability.extra.curr_chips + modValue)
                    modText = (add_remove == 1 and "+" or "-")..math.abs(modValue).." "..localize("chips")
                    jojoker.debug("Dragon's Dream: Changing chips by "..modValue..", new value: "..card.ability.extra.curr_chips)
                elseif (chosenValue == 1) then
                    modValue = add_remove * card.ability.extra.mult_mod
                    card.ability.extra.curr_mult = math.max(0, card.ability.extra.curr_mult + modValue)
                    modText = (add_remove == 1 and "+" or "-")..math.abs(modValue).." "..localize("k_mult")
                    jojoker.debug("Dragon's Dream: Changing mult by "..modValue..", new value: "..card.ability.extra.curr_mult)
                elseif (chosenValue == 2) then
                    modValue = add_remove * card.ability.extra.money_mod
                    card.ability.extra.curr_money = math.max(0, card.ability.extra.curr_money + modValue)
                    modText = (add_remove == 1 and "+" or "-")..localize('$')..math.abs(modValue)
                    jojoker.debug("Dragon's Dream: Changing money by "..modValue..", new value: "..card.ability.extra.curr_money)
                elseif (chosenValue == 3) then
                    modValue = add_remove * card.ability.extra.xmult_mod
                    card.ability.extra.curr_Xmult = math.max(0, card.ability.extra.curr_Xmult + modValue)
                    modText = (add_remove == 1 and "+" or "-")..math.abs(modValue).." "..localize("xmult")
                    jojoker.debug("Dragon's Dream: Changing Xmult by "..modValue..", new value: "..card.ability.extra.curr_Xmult)
                end

                card:juice_up()
                ease_dollars(card.ability.extra.curr_money)
                return {
                    message = localize(add_remove == 1 and 'sound_lucky' or 'sound_unlucky').." "..modText,
                }
            end
        end

        -- Print out result on joker application
        if context.joker_main then
            return {
                message = localize('sound_neutral'),
                chip_mod = card.ability.extra.curr_chips,
                mult_mod = card.ability.extra.curr_mult,
                Xmult_mod = card.ability.extra.curr_Xmult,
            }
        end
    end
}

local green_green_grass_of_home = {
    name = "green_green_grass_of_home",
    rarity = 1,
    cost = 3,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.HIGH_CARD } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {extra = { Xchips = 2 }},
    loc_vars = function(self, info_queue, center)
        return {
            vars = { center.ability.extra.Xchips }
        }
    end,
    calculate = function(self, card, context)
       -- When high card is played, double earned chips
       if context.cardarea == G.jokers and context.scoring_hand and context.scoring_name == "High Card" then
            if context.joker_main then
                jojoker.debug("Green, Green Grass of Home: Doubling chips for high card")
                hand_chips = hand_chips * card.ability.extra.Xchips

                return {
                    message = localize('sound_gaa')
                }
            end
        end
    end
}

local survivor = {
    name = "survivor",
    rarity = 1,
    cost = 3,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.SCORE_EVERY_CARD } },
    conflicts = { roundabout = "makes_every_played_card_score" },
    similar = { jojoker.similar.VANILLA_JOKER_RULES },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = {} },
    loc_vars = function(self, info_queue, center)
      info_queue[#info_queue + 1] = { set = 'Joker', key = 'j_splash', config = {} }
      return {vars = {}}
    end
}

local foo_fighters = {
    name = "foo_fighters",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "stone_ocean",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips_mod = 5, chips = 0 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.chips_mod, center.ability.extra.chips}
        }
    end,
    calculate = function(self, card, context)
        -- When high card is played, double earned chips
       if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main then
                jojoker.debug("Foo Fighters: Giving chips based on unique cards played this ante. Chips to add: "..card.ability.extra.chips)

                return {
                    message = localize{type='variable', key='a_chips', vars={card.ability.extra.chips}},
                    colour = G.C.CHIPS,
                    chip_mod = card.ability.extra.chips,
                }
            end
        end
    end,
    update = function(self, card, dt)
        if G.STAGE == G.STAGES.RUN then
            local unique_cards_played_this_ante = 0
            for k, v in ipairs(G.playing_cards) do
                unique_cards_played_this_ante = unique_cards_played_this_ante + (v.ability.played_this_ante and 1 or 0)
            end
            card.ability.extra.chips = card.ability.extra.chips_mod * unique_cards_played_this_ante
        end
    end
}

local white_snake = {
    name = "white_snake",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { support = { jojoker.themes.LUCK, jojoker.themes.HEARTS, jojoker.themes.DIAMONDS, jojoker.themes.CLUBS, jojoker.themes.SPADES, jojoker.themes.RED_CARDS, jojoker.themes.SUIT_VARIETY, jojoker.themes.FLUSHES, jojoker.themes.ENHANCEMENT_EATERS } },
    similar = { jojoker.similar.CHANCE_TO_UPGRADE_SCORED_CARDS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { numerator = 1, denominator = 3 } },
    loc_vars = function(self, info_queue, center)
      return {
        vars = { center.ability.extra.numerator, center.ability.extra.denominator }
    }
    end,
    calculate = function(self, card, context)
        -- For each scored queen, card, potentially make it wild if it doesn't have an enhancement
        if context.individual and context.cardarea == G.play and not context.other_card.debuff then
            if context.other_card.config.center == G.P_CENTERS.c_base then
                if SMODS.pseudorandom_probability(card, 'white_snake', card.ability.extra.numerator, card.ability.extra.denominator, 'white_snake') then
                    card:juice_up()
                    context.other_card:juice_up()
                    context.other_card:set_ability(G.P_CENTERS.m_wild, nil, true)
                    jojoker.debug("White Snake: Scored card being set to wild")

                    return {
                        message = localize('k_upgrade_ex'),
                        colour = G.C.GOLD
                    }
                end
            end
        end
    end
}

local burning_down_the_house = {
    name = "burning_down_the_house",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { support = { jojoker.themes.EMPEROR } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = false,
    config = { extra = { } },
    loc_vars = function(self, info_queue, center)
      return {
    }
    end,
    calculate = function(self, card, context)
        -- If held on loss, is destroyed and skips blind without entering the shop
        if context.end_of_round and context.main_eval and context.game_over then
            jojoker.debug("Burning Down The House: Preventing loss, destroying self, and skipping blind. ")

            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.8,
                blockable = false, 
                func = function()
                    -- Destroy Burning Down The House
                    G.GAME.joker_buffer = 0
                    card:start_dissolve({ HEX("57ecab") }, nil, 1.6)
                    play_sound('slice1', 0.96 + math.random() * 0.08)
                    remove(self, card, context)
                    return true
                end
            }))

            return {
                message = localize('k_saved_ex'),
                saved = 'sound_saved_by_bdth',
            }
        end
    end
}

local limp_bizkit = {
    name = "limp_bizkit",
    rarity = 2,
    cost = 8,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.JOKER_DESTRUCTION }, support = { jojoker.themes.LUCK, jojoker.themes.EXTRA_JOKERS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { numerator = 1, denominator = 2 } },
    loc_vars = function(self, info_queue, center)
      return {
        vars = {center.ability.extra.numerator, center.ability.extra.denominator}
      }
    end,
    calculate = function(self, card, context)
        -- Potentially convert joker to negative on destruction
        if context.joker_type_destroyed then
            if SMODS.pseudorandom_probability(card, 'limp_bizkit', card.ability.extra.numerator, card.ability.extra.denominator, 'limp_bizkit') then
                jojoker.debug("Limp Bizkit: Joker being recreated as Negative")
                card:juice_up()

                local reborn_card = SMODS.add_card {
                    key = context.card.config.center.key,
                    edition = "e_negative",
                }
                jojoker_card_duplicated(reborn_card)

                return {
                    message = localize('k_copied_ex'),
                    reborn = 'sound_limp_bizkit_reborn'
                }
            end
        end
    end
}

local marilyn_manson = {
    name = "marilyn_manson",
    rarity = 1,
    cost = 3,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.DISCARDS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { debt = 15, debt_repay = 2 } },
    loc_vars = function(self, info_queue, center)
      return {
        vars = {center.ability.extra.debt, center.ability.extra.debt_repay}
      }
    end,
    calc_dollar_bonus = function(self, card)
        if G.GAME.current_round.discards_left == 0 then
            jojoker.debug("Marilyn Manson: Giving $"..card.ability.extra.debt_repay.." because 0 discards remain.")
            return ease_joker_dollars(card, "Marilyn Manson", card.ability.extra.debt_repay, true)
        end
    end,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.bankrupt_at = G.GAME.bankrupt_at - card.ability.extra.debt
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.bankrupt_at = G.GAME.bankrupt_at + card.ability.extra.debt
    end,
}

local c_moon = {
    name = "c_moon",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "stone_ocean",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    loc_vars = function(self, info_queue, center)
        return {
        }
    end,
    calculate = function(self, card, context)
        if context.final_scoring_step then
            jojoker.debug("C-Moon: Equalizing chips and mult")
            local total = hand_chips + mult
            hand_chips = math.floor(total / 2)
            mult = math.floor(total / 2)
            update_hand_text({delay = 0}, {mult = mult, chips = hand_chips})

            G.E_MANAGER:add_event(Event({
                func = (function()
                    local text = localize('k_balanced')
                    play_sound('gong', 0.94, 0.3)
                    play_sound('gong', 0.94*1.5, 0.2)
                    play_sound('tarot1', 1.5)
                    ease_colour(G.C.UI_CHIPS, {0.8, 0.45, 0.85, 1})
                    ease_colour(G.C.UI_MULT, {0.8, 0.45, 0.85, 1})
                    attention_text({
                        scale = 1.4, text = text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                    })
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        blockable = false,
                        blocking = false,
                        delay =  4.3,
                        func = (function() 
                                ease_colour(G.C.UI_CHIPS, G.C.BLUE, 2)
                                ease_colour(G.C.UI_MULT, G.C.RED, 2)
                            return true
                        end)
                    }))
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        blockable = false,
                        blocking = false,
                        no_delete = true,
                        delay =  6.3,
                        func = (function() 
                            G.C.UI_CHIPS[1], G.C.UI_CHIPS[2], G.C.UI_CHIPS[3], G.C.UI_CHIPS[4] = G.C.BLUE[1], G.C.BLUE[2], G.C.BLUE[3], G.C.BLUE[4]
                            G.C.UI_MULT[1], G.C.UI_MULT[2], G.C.UI_MULT[3], G.C.UI_MULT[4] = G.C.RED[1], G.C.RED[2], G.C.RED[3], G.C.RED[4]
                            return true
                        end)
                    }))
                    return true
                end)
            }))

            delay(0.6)
        end
    end
}

local planet_waves = {
    name = "planet_waves",
    rarity = 3,
    cost = 7,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { support = { jojoker.themes.LUCK, jojoker.themes.DUPLICATION } },
    similar = { jojoker.similar.CONSUMABLE_DUPLICATORS },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { numerator = 1, denominator = 3 } },
    loc_vars = function(self, info_queue, center)
      return {vars = {center.ability.extra.numerator, center.ability.extra.denominator}}
    end,
    calculate = function(self, card, context)
        if context.using_consumeable then
            if context.consumeable.ability.set == 'Planet' then
                if SMODS.pseudorandom_probability(card, 'planet_waves', card.ability.extra.numerator, card.ability.extra.denominator, 'planet_waves') then
                    jojoker.debug("Planet Waves: Duplicating played planet card")

                    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
                        local _card = SMODS.create_card({
                            set = "Planet",
                            area = G.consumeables,
                            key = context.consumeable.config.center.key
                        })
                        _card:add_to_deck()
                        G.consumeables:emplace(_card)
                        jojoker_card_duplicated(_card)
                        return true end })
                    )

                    return {
                        message = localize('k_copied_ex')
                    }
                end
            end
        end
    end
}

local kiss = {
    name = "kiss",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.DUPLICATION } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips_mod = 30, chips = 0 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.chips_mod, center.ability.extra.chips}
        }
    end,
    calculate = function(self, card, context)
        -- Permanently gain chips each time a card is duplicated
        if context.jojoker_card_duplicated and not context.blueprint then
            card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chips_mod
            jojoker.debug("Kiss: Card duplicated, gaining "..card.ability.extra.chips_mod.." chips. New total: "..card.ability.extra.chips)
            card:juice_up()

            return {
                message = localize{type='variable', key='a_chips', vars={card.ability.extra.chips}},
                colour = G.C.CHIPS
            }
        end

        if context.joker_main then
            return {
                message = localize{type='variable', key='a_chips', vars={card.ability.extra.chips}},
                colour = G.C.CHIPS,
                chip_mod = card.ability.extra.chips,
            }
        end
    end
}

local jumpin_jack_flash = {
    name = "jumpin_jack_flash",
    rarity = 1,
    cost = 4,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.JACKS }, support = { jojoker.themes.RETRIGGERS } },
    similar = { jojoker.similar.RANK_RETRIGGERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { retriggers = 2 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.retriggers}
        }
    end,
    calculate = function(self, card, context)
        if context.repetition and not context.end_of_round and context.cardarea == G.play then
            if context.other_card and context.other_card:get_id() == 11 then
                jojoker.debug("Jumpin' Jack Flash: Retriggering scored Jack")
                return {
                    message = localize('k_again_ex'),
                    repetitions = card.ability.extra.retriggers,
                    card = card
                }
            end
        end
    end
}

local under_world = {
    name = "under_world",
    rarity = 3,
    cost = 9,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.HANDS_PLAYED }, support = { jojoker.themes.ALL_QUEEN_DECK, jojoker.themes.JACK_DECK } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { xchips_mod = 2, rank_hands = {} } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.xchips_mod},
            main_end = center.area == G.jokers and {
                { n = G.UIT.C, config = { align = "cm", padding = 0.03 }, nodes = get_under_world_rank_table(center) }
            } or nil
        }
    end,
    calculate = function(self, card, context)
        -- multiplies each scored card's chips by the number of hands that contained it in this round
        if context.individual and context.cardarea == G.play then
            local chips = get_under_world_card_chips(card, context.other_card)
            if chips > 0 then
                jojoker.debug("Under World: Scored rank replayed earlier this round, adding "..chips.." chips")
                return {
                    chips = chips,
                }
            end
        end

        -- Queued so the tally, and JokerDisplay with it, only moves once this hand's chips have scored
        if context.after and not context.blueprint then
            local ids = get_distinct_scored_rank_ids(context.scoring_hand)
            G.E_MANAGER:add_event(Event({ func = function()
                for _, id in ipairs(ids) do
                    card.ability.extra.rank_hands[id] = (card.ability.extra.rank_hands[id] or 0) + 1
                end
                return true
            end }))
        end

        if context.ante_change and not context.blueprint then
            jojoker.debug("Under World: Ante changed, forgetting played ranks")
            card.ability.extra.rank_hands = {}
        end
    end
}

local jailhouse_lock = {
    name = "jailhouse_lock",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { core = { jojoker.themes.REPEAT_HAND }, support = { jojoker.themes.HAND_LEVELS, jojoker.themes.HIGHEST_HAND_LEVEL } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { levels = 2, hand_types = 3 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.levels, center.ability.extra.hand_types, get_jailhouse_tracked_hands_text(center.ability.extra.hand_types)}
        }
    end,
    calculate = function(self, card, context)
        -- Remember 3 most recent hands. When played, level them up by 2 before scoring. When not, debuff the hand and push it into the 3 most recent hands.
        if context.debuff_hand and not context.blueprint and jailhouse_lock_blocks(context.scoring_name, card.ability.extra.hand_types) then
            if not context.check then
                jojoker.debug("Jailhouse Lock: "..context.scoring_name.." is not one of the last "..card.ability.extra.hand_types.." hand types, debuffing")
            end
            return {
                debuff = true,
                debuff_text = localize{type='variable', key='jailhouse_lock_debuff', vars={card.ability.extra.hand_types}},
            }
        end

        -- A hand type's first play only starts tracking it
        if context.before and jailhouse_lock_tracks(context.scoring_name) then
            jojoker.debug("Jailhouse Lock: Leveling up "..context.scoring_name.." by "..card.ability.extra.levels)
            SMODS.smart_level_up_hand(card, context.scoring_name, nil, card.ability.extra.levels)
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.GOLD
            }
        end
    end
}

local weather_report = {
    name = "weather_report",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "stone_ocean",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { Xmult = 1.75, numerator = 1, denominator = 3 } },
    loc_vars = function(self, info_queue, center)
        info_queue[#info_queue + 1] = G.P_CENTERS.j_jojoker_snail
        return {
            vars = { center.ability.extra.numerator, center.ability.extra.denominator, center.ability.extra.Xmult, center.ability.extra.Xmult ^ #SMODS.find_card('j_jojoker_snail') }
        }
    end,
    calculate = function(self, card, context)
        -- Gives xmult per snail in the roster
        if context.joker_main then
            local snails = #SMODS.find_card('j_jojoker_snail')
            if snails > 0 then
                local xmult = card.ability.extra.Xmult ^ snails
                jojoker.debug("Weather Report: Giving X"..xmult.." mult for "..snails.." snails")
                return {
                    message = localize{type = 'variable', key = 'a_xmult', vars = {xmult}},
                    colour = G.C.MULT,
                    Xmult_mod = xmult,
                }
            end
        end

        -- 1 in 3 chance for Heavy Weather to occur, turning every other joker into a Snail
        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint then
            if SMODS.pseudorandom_probability(card, 'weather_report', card.ability.extra.numerator, card.ability.extra.denominator, 'weather_report') then
                local converted = 0
                for _, joker in ipairs(G.jokers.cards) do
                    if joker ~= card and joker.config.center.key ~= 'j_jojoker_snail' then
                        transform_joker(joker, 'j_jojoker_snail')
                        converted = converted + 1
                    end
                end

                if converted > 0 then
                    jojoker.debug("Weather Report: Heavy Weather turned "..converted.." jokers into snails")
                    return {
                        message = localize('sound_heavy_weather'),
                        colour = G.C.GREEN
                    }
                end
            end
        end
    end
}

local diver_down = {
    name = "diver_down",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { support = { jojoker.themes.PAIRS, jojoker.themes.FLUSHES } },
    conflicts = { jonathan_joestar = "turns_scored_cards_into_one_suit", straizo = "turns_scored_cards_into_one_rank" },
    similar = { jojoker.similar.RANK_CHANGERS },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- Dives into a random scored card, then gives every other scored card its rank and suit after scoring
        if context.before and not context.blueprint then
            local ranked = get_ranked_cards(context.scoring_hand)
            card.jojoker_diver_down_target = #ranked > 0 and pseudorandom_element(ranked, 'jojoker_diver_down') or nil
        end

        if context.individual and context.cardarea == G.play and not context.blueprint
            and context.other_card == card.jojoker_diver_down_target then
            return {
                message = localize('k_dive_ex'),
                colour = G.C.SECONDARY_SET.Spectral,
                message_card = context.other_card,
            }
        end

        if context.after and not context.blueprint and card.jojoker_diver_down_target then
            local source = card.jojoker_diver_down_target
            card.jojoker_diver_down_target = nil
            local converted = {}
            for _, scored_card in ipairs(get_ranked_cards(context.scoring_hand)) do
                -- Cards destroyed during scoring are still in scoring_hand
                if scored_card ~= source and not scored_card.getting_sliced then
                    converted[#converted + 1] = scored_card
                end
            end
            if #converted == 0 then return end

            jojoker.debug("Diver Down: Turning "..#converted.." scored cards into the "..source.base.value.." of "..source.base.suit)
            SMODS.calculate_effect({ message = localize('sound_reshaped'), colour = G.C.SECONDARY_SET.Spectral }, card)
            flip_and_change_bases(converted, source.base.suit, source.base.value)
        end
    end
}

local highway_to_hell = {
    name = "highway_to_hell",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stone_ocean",
    themes = { support = { jojoker.themes.LUCK, jojoker.themes.DEBUFFED_JOKERS, jojoker.themes.JOKER_DESTRUCTION, jojoker.themes.EXTRA_JOKERS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = false,
    config = { extra = { numerator = 1, denominator = 3 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = { center.ability.extra.numerator, center.ability.extra.denominator }
        }
    end,
    calculate = function(self, card, context)
        -- Debuffs a random joker, with a chance after each blind to make it Negative and destroy itself
        if context.end_of_round and context.main_eval and not context.game_over and not context.blueprint then
            local target = jojoker_highway_to_hell_target(card)
            if not target then return end
            if SMODS.pseudorandom_probability(card, 'highway_to_hell', card.ability.extra.numerator, card.ability.extra.denominator, 'highway_to_hell') then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        jojoker_finish_highway_to_hell(self, card, context)
                        return true
                    end
                }))
                return {
                    message = localize{type = 'name_text', set = 'Edition', key = 'e_negative'},
                    colour = G.C.DARK_EDITION,
                    message_card = target,
                }
            end
        end
    end,
    update = function(self, card, dt)
        if G.STAGE == G.STAGES.RUN and card.area == G.jokers then
            jojoker_update_highway_to_hell(card)
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        jojoker_release_highway_to_hell_target(card)
    end
}

return {
    name = "Stone Ocean Stands Jokers",
    list = { goo_goo_dolls, stone_free, made_in_heaven, dragons_dream, green_green_grass_of_home, survivor, foo_fighters, white_snake, burning_down_the_house, limp_bizkit, marilyn_manson, c_moon, planet_waves, kiss, jumpin_jack_flash, under_world, jailhouse_lock, weather_report, diver_down, highway_to_hell },
}