-- Jojolion Stands

local soft_and_wet = {
    name = "soft_and_wet",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "jojolion",
    themes = { core = { jojoker.themes.ENHANCEMENT_EATERS } },
    conflicts = { sword_of_luck_and_pluck = "strips_the_lucky_enhancement_sword", caesar = "strips_the_stone_cards_these", stone_free = "strips_the_stone_cards_these", angelo = "strips_the_stone_cards_these", wall_eyes = "strips_the_stone_cards_these", spice_girl = "strips_the_enhancements_spice_girl", metallica = "strips_the_metal_cards_metallica", steven_steel = "strips_the_steel_cards_steven_steel", bastet = "strips_the_steel_cards_bastet" },
    similar = { jojoker.similar.ENHANCEMENT_STRIPPERS },
    blueprint_compat = false,
    config = { extra = { mult = 0, mult_mod = 10 } },
    loc_vars = function(self, info_queue, center)
     return {vars = {center.ability.extra.mult, center.ability.extra.mult_mod}}
   end,
    calculate = function(self, card, context)
        local m_count = 0
        local popped = false

        -- Apply mult
        if context.cardarea == G.jokers and context.before and not context.blueprint then
            local enhanced = {}
            local mult_centers = {
                [G.P_CENTERS.m_mult] = true,
                [G.P_CENTERS.m_wild] = true,
                [G.P_CENTERS.m_bonus] = true,
                [G.P_CENTERS.m_stone] = true,
                [G.P_CENTERS.m_steel] = true,
                [G.P_CENTERS.m_glass] = true,
                [G.P_CENTERS.m_gold] = true,
                [G.P_CENTERS.m_lucky] = true,
            }
            for k,v in ipairs(context.scoring_hand) do
                if v.config.center ~= G.P_CENTERS.c_base and not v.debuff and not v.vampired then
                    enhanced[#enhanced+1] = v
                    v.vampired = true
                    
                    if mult_centers[v.config.center] then
                        m_count = m_count + 1
                        popped = true
                        v:set_ability(G.P_CENTERS.c_base, nil, true)
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                v:juice_up()
                                v.vampired = nil
                                return true
                            end
                        }))
                    end
                end
            end

            if #enhanced > 0 and m_count > 0 then
                card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_mod * m_count
            end
            jojoker.debug("Soft & Wet removed " .. #enhanced .. " enhancements. Mult is now " .. card.ability.extra.mult)

            if popped then
                popped = false
                return {
                    message = localize("sound_pop")
                }
            end
        end

        -- Sound effect
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main then
                return {
                    message = localize{type = 'variable', key = 'a_mult', vars = {card.ability.extra.mult}},
                    colour = G.C.MULT,
                    mult_mod = card.ability.extra.mult
                }
            end
        end
    end
}

local paper_moon_king = {
    name = "paper_moon_king",
    rarity = 2,
    cost = 5,
    jtype = "Stand",
    part = "jojolion",
    themes = { core = { jojoker.themes.ALL_QUEEN_DECK }, support = { jojoker.themes.FACE_CARDS, jojoker.themes.MELTING_FLESH } },
    similar = { jojoker.similar.VANILLA_JOKER_RULES },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = {} },
    loc_vars = function(self, info_queue, center)
      info_queue[#info_queue + 1] = { set = 'Joker', key = 'j_pareidolia', config = {} }
      return {vars = {}}
    end
}

local milagro_man = {
    name = "milagro_man",
    rarity = 2,
    cost = 5,
    jtype = "Stand",
    part = "jojolion",
    themes = { core = { jojoker.themes.MONEY_HELD } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    calc_dollar_bonus = function(self, card)
        local doubled_up = G.GAME.interest_amount*math.min(math.floor(G.GAME.dollars/5), G.GAME.interest_cap/5)
        jojoker.debug("Milagro Man: Doubling interest to $"..doubled_up)
        return ease_joker_dollars(card, "Milagro Man", doubled_up, true)
	end
}

local i_am_a_rock = {
    name = "i_am_a_rock",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "jojolion",
    themes = { core = { jojoker.themes.STONE_CARDS, jojoker.themes.SCORE_EVERY_CARD }, support = { jojoker.themes.ENHANCEMENT_EATERS, jojoker.themes.STONE_STEEL_EATER } },
    conflicts = { roundabout = "turns_unscored_cards_into_stone", hanged_man = "turns_the_cards_pushed_out_of_scoring" },
    similar = { jojoker.similar.STONE_CARD_MAKERS },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- Set unscored cards to stone cards, if they don't have another enhancement
        if context.before and context.cardarea == G.jokers and not context.blueprint then
            for _, unscored_card in pairs(context.full_hand) do
                if not SMODS.in_scoring(unscored_card, context.scoring_hand) then
                    if unscored_card.config.center == G.P_CENTERS.c_base and not unscored_card.debuff and not unscored_card.vampired then
                        jojoker.debug("I Am A Rock: Unscored card being set to stone")
                        unscored_card:set_ability(G.P_CENTERS.m_stone, nil, true)
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                unscored_card:juice_up()
                                card:juice_up()
                                return {
                                    message = localize('k_upgrade_ex'),
                                    colour = G.C.GOLD
                                }
                            end
                        }))
                    end
                end
            end
        end
    end
}

local california_king_bed = {
    name = "california_king_bed",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "jojolion",
    themes = { support = { jojoker.themes.HANDS_PLAYED } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { Xmult_mod = 0.5, Xmult = 1, tracked_hands = {} } },
    loc_vars = function(self, info_queue, center)
     return {
        vars = {center.ability.extra.Xmult_mod, center.ability.extra.Xmult}
    }
    end,
    calculate = function(self, card, context)
        -- Before scoring, increase XMult if hand has not been played this round
        if context.cardarea == G.jokers and context.scoring_hand then
            if not context.blueprint then
                if context.before and card.ability.extra.tracked_hands[context.scoring_name] == nil then
                    card.ability.extra.tracked_hands[context.scoring_name] = true
                    card.ability.extra.Xmult = card.ability.extra.Xmult + card.ability.extra.Xmult_mod
                    jojoker.debug("California King Bed: Adding scoring hand '"..context.scoring_name.."' to tracked hands and increasing XMult")
                    return {
                        message = localize('k_upgrade_ex')
                    }
                end

                -- During scoring, give XMult
                if context.joker_main then
                    return {
                        message = localize{type = 'variable', key = 'a_xmult', vars = {card.ability.extra.Xmult}},
                        colour = G.C.XMULT,
                        Xmult_mod = card.ability.extra.Xmult
                    }
                end
            end
        end

        -- When blind ends, reset XMult and pool of tracked hands
        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint then
            card.ability.extra.Xmult = 1
            card.ability.extra.tracked_hands = {}
            jojoker.debug("California King Bed: Resetting joker at the end of the round.")
        end
    end
}

local doctor_wu = {
    name = "doctor_wu",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "jojolion",
    themes = { core = { jojoker.themes.STONE_CARDS }, support = { jojoker.themes.ENHANCEMENT_EATERS, jojoker.themes.STONE_STEEL_EATER, jojoker.themes.DECK_GROWING } },
    similar = { jojoker.similar.STONE_CARD_MAKERS, jojoker.similar.CARD_ADDED_EACH_BLIND },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- Add a stone card to the deck at the start of the blind
        if context.setting_blind then
            SMODS.add_card{ area = G.deck, set = "Enhanced", enhancement = "m_stone" }

            return {
                message = localize("stone_added")
            }
        end
    end
}

local wonder_of_u = {
    name = "wonder_of_u",
    rarity = 4,
    cost = 10,
    jtype = "Stand",
    part = "jojolion",
    themes = { support = { jojoker.themes.JOKER_DESTRUCTION } },
    conflicts = { george_joestar = "destroys_all_other_jokers", baby_face = "destroys_all_other_jokers", d4c = "destroys_all_other_jokers", bruford = "destroys_all_other_jokers", boy_ii_man = "destroys_all_other_jokers", highway_to_hell = "destroys_all_other_jokers" },
    blueprint_compat = false,
    perishable_compat = false,
    eternal_compat = false,
    config = { extra = { fresh_rounds = 3, Xmult_mod = 3, rounds_left = 3, Xmult = 1 } },
    loc_vars = function(self, info_queue, card)
      return {vars = {card.ability.extra.fresh_rounds, card.ability.extra.Xmult_mod, card.ability.extra.rounds_left, card.ability.extra.Xmult }}
    end,
    calculate = function(self, card, context)
        -- On hand scored, give XMult
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main then
                return {
                    message = localize{type = 'variable', key = 'a_xmult', vars = {card.ability.extra.Xmult}},
                    colour = G.C.XMULT,
                    Xmult_mod = card.ability.extra.Xmult
                }
            end
        end

        -- At end of round, decrease rounds left. If 0, reset counter, destroy all jokers, and increase XMult
        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint then
            card.ability.extra.rounds_left = card.ability.extra.rounds_left - 1
            jojoker.debug("Wonder of U: Decreasing rounds left to " .. card.ability.extra.rounds_left)

            if card.ability.extra.rounds_left <= 0 then
                card.ability.extra.rounds_left = card.ability.extra.fresh_rounds
                local jokers_to_destroy = {}
                for _, joker in ipairs(G.jokers.cards) do
                    if joker ~= card then
                        jokers_to_destroy[#jokers_to_destroy + 1] = joker
                    end
                end

                jojoker.debug("Wonder of U: Destroying " .. #jokers_to_destroy .. " jokers and increasing XMult by " .. card.ability.extra.Xmult_mod * #jokers_to_destroy)
                for _, joker in ipairs(jokers_to_destroy) do
                    joker.ability.eternal = false
                    jojoker_joker_destroyed_by_joker(joker, card)
                    G.GAME.joker_buffer = 0
                    joker:start_dissolve({ HEX("57ecab") }, nil, 1.6)
                    play_sound('slice1', 0.96 + math.random() * 0.08)
                    remove(self, joker, context)
                    card.ability.extra.Xmult = card.ability.extra.Xmult + card.ability.extra.Xmult_mod
                end

                return {
                    message = localize("sound_wonder_of_u"),
                    colour = G.C.GOLD,
                }
            else
                return {
                    message = localize("sound_calamity_approaches"),
                    colour = G.C.GOLD
                }
            end
        end
    end
}

local paisley_park = {
    name = "paisley_park",
    rarity = 3,
    cost = 7,
    jtype = "Stand",
    part = "jojolion",
    themes = { core = { jojoker.themes.BOOSTER_PACKS }, support = { jojoker.themes.PLANET_CARDS, jojoker.themes.TAROT_CARDS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { booster_limit = 1, extra_choices = 1 } },
    loc_vars = function(self, info_queue, card)
      return {
        vars = { card.ability.extra.booster_limit, card.ability.extra.extra_choices }
    }
    end,
    add_to_deck = function(self, card, from_debuff)
        SMODS.change_booster_limit(card.ability.extra.booster_limit)
        G.GAME.extra_booster_picks = (G.GAME.extra_booster_picks or 0) + card.ability.extra.extra_choices
    end,
    remove_from_deck = function(self, card, from_debuff)
        SMODS.change_booster_limit(-card.ability.extra.booster_limit)
        G.GAME.extra_booster_picks = (G.GAME.extra_booster_picks or 0) - card.ability.extra.extra_choices
    end,
}

local space_trucking = {
    name = "space_trucking",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "jojolion",
    themes = { support = { jojoker.themes.LUCK, jojoker.themes.CONSUMABLE_SLOTS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { numerator = 1, denominator = 2 } },
    loc_vars = function(self, info_queue, center)
      return {vars = {center.ability.extra.numerator, center.ability.extra.denominator}}
    end,
    calculate = function(self, card, context)
        -- Potentially make one random held consumeable negative at the start of the shop
        if context.starting_shop then
            local candidates = {}
            for _, consumeable in ipairs(G.consumeables.cards) do
                if not consumeable.edition or not consumeable.edition.negative then
                    candidates[#candidates + 1] = consumeable
                end
            end
            if #candidates > 0 and SMODS.pseudorandom_probability(card, 'space_trucking', card.ability.extra.numerator, card.ability.extra.denominator, 'space_trucking') then
                local consumeable = pseudorandom_element(candidates, pseudoseed('space_trucking'))
                jojoker.debug("Space Trucking: Making held consumeable negative")
                consumeable:juice_up()
                consumeable:set_edition('e_negative')
                play_sound('negative', 1.5, 0.4)
            end
        end
    end
}

local fun_fun_fun = {
    name = "fun_fun_fun",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "jojolion",
    themes = { support = { jojoker.themes.PERMANENT_BUFF_EATER } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { mult_mod = 3 } },
    loc_vars = function(self, info_queue, center)
      return {vars = {center.ability.extra.mult_mod}}
    end,
    calculate = function(self, card, context)
        -- Discard a random held card and permanently increase its mult before scoring
        if context.before and context.cardarea == G.jokers and not context.blueprint then
            local held_cards = {}
            for _, held_card in ipairs(G.hand.cards) do
                if not held_card.fun_fun_fun_discarding then
                    held_cards[#held_cards + 1] = held_card
                end
            end
            if #held_cards == 0 then return end

            local target = pseudorandom_element(held_cards, 'jojoker_fun_fun_fun')
            target.fun_fun_fun_discarding = true
            target.ability.perma_mult = (target.ability.perma_mult or 0) + card.ability.extra.mult_mod
            jojoker.debug("Fun Fun Fun: Discarding held card and increasing its multiplier to "..tostring(target.ability.perma_mult))

            card_eval_status_text(target, 'extra', nil, nil, nil, { message = localize('k_upgrade_ex'), colour = G.C.MULT })
            draw_card(G.hand, G.discard, 90, 'down', false, target)
            G.E_MANAGER:add_event(Event({
                func = function()
                    target.fun_fun_fun_discarding = nil
                    return true
                end
            }))
        end
    end
}

local blue_hawaii = {
    name = "blue_hawaii",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "jojolion",
    themes = { support = { jojoker.themes.ENHANCEMENT_EATERS, jojoker.themes.LUCKY_CARDS, jojoker.themes.GLASS_CARDS, jojoker.themes.STEEL_GOLD_CARDS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { max_targets = 2 } },
    loc_vars = function(self, info_queue, center)
      return {vars = {center.ability.extra.max_targets}}
    end,
    calculate = function(self, card, context)
        -- Spread the first scored enhancement to unenhanced scored cards, stripping it from the source
        if context.before and context.cardarea == G.jokers and not context.blueprint then
            local source = nil
            local unenhanced = {}
            for _, scored_card in ipairs(context.scoring_hand) do
                if not scored_card.debuff and not scored_card.vampired then
                    if scored_card.config.center == G.P_CENTERS.c_base then
                        unenhanced[#unenhanced + 1] = scored_card
                    elseif not source then
                        source = scored_card
                    end
                end
            end
            if not source or #unenhanced == 0 then return end

            -- Find target(s)
            local enhancement = source.config.center
            for _ = 1, math.min(card.ability.extra.max_targets, #unenhanced) do
                local target, index = pseudorandom_element(unenhanced, pseudoseed('jojoker_blue_hawaii'))
                table.remove(unenhanced, index)
                target:set_ability(enhancement, nil, true)
                G.E_MANAGER:add_event(Event({
                    func = function()
                        target:juice_up()
                        return true
                    end
                }))
            end
            -- Set enhancement
            source:set_ability(G.P_CENTERS.c_base, nil, true)
            G.E_MANAGER:add_event(Event({
                func = function()
                    source:juice_up()
                    return true
                end
            }))
            jojoker.debug("Blue Hawaii: Spreading "..enhancement.key.." from the first enhanced scored card")

            return {
                message = localize('k_copied_ex'),
                colour = G.C.SECONDARY_SET.Enhanced
            }
        end
    end
}

local speed_king = {
    name = "speed_king",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "jojolion",
    themes = { support = { jojoker.themes.JOKER_DESTRUCTION } },
    similar = { jojoker.similar.DESTROY_JOKERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { retriggers = 1, burnout_rounds = 3, heat = 0 } },
    loc_vars = function(self, info_queue, center)
      return {vars = {center.ability.extra.burnout_rounds, center.ability.extra.heat}}
    end,
    calculate = function(self, card, context)
        -- Retrigger the joker it has locked to the right
        local target = jojoker_speed_king_target(card)
        if not target then return end

        if context.retrigger_joker_check and not context.retrigger_joker and context.other_card == target then
            return {
                message = localize('k_again_ex'),
                repetitions = card.ability.extra.retriggers,
                card = card
            }
        end

        -- Accumulate heat after every round, destroying the locked joker at 3 heat
        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint and not context.retrigger_joker then
            card.ability.extra.heat = card.ability.extra.heat + 1
            if card.ability.extra.heat < card.ability.extra.burnout_rounds then
                jojoker.debug("Speed King: Heated "..target.ability.name.." to "..card.ability.extra.heat)
                return { message = localize('k_upgrade_ex'), colour = G.C.RED }
            end

            jojoker.debug("Speed King: "..target.ability.name.." burnt out")
            card.ability.extra.heat = 0
            card.ability.extra.target_id = nil
            card.ability.extra.unlocked = true
            if SMODS.is_eternal(target) then return end
            jojoker_joker_destroyed_by_joker(target, card)
            target.getting_sliced = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    card_eval_status_text(target, 'extra', nil, nil, nil, {message = localize('sound_burnt_out'), colour = G.C.RED})
                    target:start_dissolve({ G.C.RED }, nil, 1.6)
                    play_sound('slice1', 0.96 + math.random() * 0.08)
                    return true
                end
            }))
        end
    end,
    update = function(self, card, dt)
        if G.STAGE == G.STAGES.RUN and card.area == G.jokers then
            jojoker_update_speed_king(card)
        end
    end,
}

local awaking_iii_leaves = {
    name = "awaking_iii_leaves",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "jojolion",
    themes = { core = { jojoker.themes.REPEAT_HAND } },
    similar = { jojoker.similar.STREAK_SCALING },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips_mod = 30, chips = 0 } },
    loc_vars = function(self, info_queue, center)
        local recent = G.GAME and G.GAME.jojoker_recent_hand_types or {}
        return {
            vars = { center.ability.extra.chips_mod, center.ability.extra.chips, recent[#recent] and localize(recent[#recent], 'poker_hands') or localize('none_used') }
        }
    end,
    calculate = function(self, card, context)
        -- Gives +30 chips per replayed hand type, resetting if it changes
        -- The run tracker records a hand only after it scores, so its newest entry is still the previous hand here
        if context.before and context.cardarea == G.jokers and not context.blueprint then
            local recent = G.GAME.jojoker_recent_hand_types or {}
            if context.scoring_name == recent[#recent] then
                card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chips_mod
                jojoker.debug("Awaking III Leaves: "..context.scoring_name.." replayed, chips now "..card.ability.extra.chips)
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.CHIPS
                }
            elseif card.ability.extra.chips > 0 then
                card.ability.extra.chips = 0
                jojoker.debug("Awaking III Leaves: "..context.scoring_name.." differs from the last hand, resetting chips")
                return {
                    message = localize('k_reset'),
                    colour = G.C.RED
                }
            end
        end

        if context.joker_main and card.ability.extra.chips > 0 then
            return {
                message = localize{type='variable', key='a_chips', vars={card.ability.extra.chips}},
                colour = G.C.CHIPS,
                chip_mod = card.ability.extra.chips,
            }
        end
    end
}

local doggy_style = {
    name = "doggy_style",
    rarity = 2,
    cost = 8,
    jtype = "Stand",
    part = "jojolion",
    themes = { support = { jojoker.themes.ENHANCEMENT_EATERS, jojoker.themes.SEALS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- Ties the outermost scored cards together, filling each one's empty enhancement, seal and edition from the other
        if context.before and context.cardarea == G.jokers and not context.blueprint then
            local leftmost = context.scoring_hand[1]
            local rightmost = context.scoring_hand[#context.scoring_hand]
            if leftmost == rightmost or leftmost.debuff or rightmost.debuff then return end

            local left_tied = copy_missing_card_properties(rightmost, leftmost)
            local right_tied = copy_missing_card_properties(leftmost, rightmost)
            if not left_tied and not right_tied then return end

            jojoker.debug("Doggy Style: Tied the leftmost and rightmost scored cards together")
            for _, tied in ipairs({ leftmost, rightmost }) do
                G.E_MANAGER:add_event(Event({
                    func = function()
                        tied:juice_up()
                        return true
                    end
                }))
            end
            return {
                message = localize('k_copied_ex'),
                colour = G.C.SECONDARY_SET.Enhanced
            }
        end
    end
}

local ozon_baby = {
    name = "ozon_baby",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "jojolion",
    themes = { core = { jojoker.themes.MONEY_HELD } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { blind_mult = 2, payout_mult = 2 } },
    loc_vars = function(self, info_queue, center)
        return {vars = {center.ability.extra.blind_mult, center.ability.extra.payout_mult}}
    end,
    calculate = function(self, card, context)
        -- Raises each blind's score requirement; the cash-out doubling is patched into G.FUNCS.evaluate_round
        if context.setting_blind and not context.blueprint then
            G.GAME.blind.chips = G.GAME.blind.chips * card.ability.extra.blind_mult
            G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
            jojoker.debug("Ozon Baby: Blind requirement raised to "..G.GAME.blind.chips)
            return {
                message = localize('sound_ozon_baby'),
                colour = G.C.RED
            }
        end
    end
}

local vitamin_c = {
    name = "vitamin_c",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "jojolion",
    conflicts = { dio_brando = "drains_the_same_base_chips", green_day = "drains_the_same_base_chips" },
    similar = { jojoker.similar.CHIPS_INTO_MULT },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { Xmult_mod = 0.05, Xmult = 1 } },
    loc_vars = function(self, info_queue, center)
        return {vars = {center.ability.extra.Xmult_mod, center.ability.extra.Xmult}}
    end,
    calculate = function(self, card, context)
        -- Permanently halves the base chips of each scored card, adding xmult per removed chip
        if context.before and not context.blueprint then
            local total_drained = 0
            for _, scoring_card in ipairs(context.scoring_hand) do
                if not SMODS.has_no_rank(scoring_card) and not scoring_card.debuff then
                    local remaining = scoring_card.base.nominal - (scoring_card.ability.nominal_drain or 0)
                    local drained = math.max(0, math.floor(remaining / 2))
                    scoring_card.ability.nominal_drain = (scoring_card.ability.nominal_drain or 0) + drained
                    total_drained = total_drained + drained
                end
            end
            if total_drained > 0 then
                card.ability.extra.Xmult = card.ability.extra.Xmult + card.ability.extra.Xmult_mod * total_drained
                jojoker.debug("Vitamin C: Drained "..total_drained.." chips from scored cards. Xmult is now "..card.ability.extra.Xmult)
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.MULT
                }
            end
        end

        if context.joker_main and card.ability.extra.Xmult > 1 then
            return {
                message = localize{type = 'variable', key = 'a_xmult', vars = {card.ability.extra.Xmult}},
                Xmult_mod = card.ability.extra.Xmult
            }
        end
    end
}

return {
    name = "Jojolion Stands Jokers",
    list = { soft_and_wet, paper_moon_king, milagro_man, i_am_a_rock, california_king_bed, doctor_wu, wonder_of_u, paisley_park, space_trucking, fun_fun_fun, blue_hawaii, speed_king, awaking_iii_leaves, doggy_style, ozon_baby, vitamin_c },
}