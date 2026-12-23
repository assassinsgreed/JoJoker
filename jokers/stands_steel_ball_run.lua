-- Steel Ball Run Stands

local mandom = {
    name = "mandom",
    rarity = 2,
    cost = 5,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.RETRIGGERS } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {extra = {retriggers = 1, card_max = 6, cards = 0}},
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.retriggers, center.ability.extra.card_max, center.ability.extra.card_max - center.ability.extra.cards}
        }
    end,
    calculate = function(self, card, context)
        if context.repetition and not context.end_of_round and context.cardarea == G.play and card.ability.extra.cards < card.ability.extra.card_max then
            if not context.blueprint then
                card.ability.extra.cards = card.ability.extra.cards + 1
            end
            return {
                message = localize('sound_tick'),
                repetitions = card.ability.extra.retriggers,
                card = card
            }
        end
        if context.end_of_round and not context.individual and not context.repetition then
            card.ability.extra.cards = 0
        end
    end
}

local chocolate_disco = {
    name = "chocolate_disco",
    rarity = 2,
    cost = 5,
    jtype = "Stand",
    part = "steel_ball_run",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {extra = {chips = 25, mult = 5}},
    loc_vars = function(self, info_queue, center)
        return {vars = {center.ability.extra.chips, center.ability.extra.mult}}
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and not context.other_card.debuff then
            local anteIsOdd = G.GAME.round_resets.blind_ante % 2 == 1
            if anteIsOdd then
                -- In odd antes, give scored odd cards chips
                jojoker.debug("Chocolate Disco: Adding "..card.ability.extra.chips.." chips to odd cards during odd ante.")
                if card_is_odd(context.other_card) then
                    return {
                        h_chips = card.ability.extra.chips,
                        card = card,
                    }
                end
            else
                -- In even antes, give scored even cards mult
                jojoker.debug("Chocolate Disco: Adding "..card.ability.extra.mult.." mult to even cards during even ante.")
                if card_is_even(context.other_card) then
                    return {
                        message = localize{type = 'variable', key = 'a_mult', vars = {card.ability.extra.mult}},
                        colour = G.C.MULT,
                        mult_mod = card.ability.extra.mult
                    }
                end
            end
        end
    end
}

local oh_lonesome_me = {
    name = "oh_lonesome_me",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.DEBUFFED_JOKERS }, support = { jojoker.themes.HAND_SIZE } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = false,
    config = {extra = {hand_size = 1}},
    loc_vars = function(self, info_queue, center)
        return {
            vars = {center.ability.extra.hand_size}
        }
    end,
    -- Effect persists while debuffed, so ignore add/remove calls that come from debuffing
    add_to_deck = function(self, card, from_debuff)
        if not from_debuff then
            G.hand:change_size(card.ability.extra.hand_size)
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if not from_debuff then
            G.hand:change_size(-card.ability.extra.hand_size)
        end
    end
}

local hey_ya = {
    name = "hey_ya",
    rarity = 3,
    cost = 9,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.LUCKY_CARDS }, support = { jojoker.themes.LUCK, jojoker.themes.ENHANCEMENT_EATERS } },
    similar = { jojoker.similar.CHANCE_TO_UPGRADE_SCORED_CARDS },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { numerator = 1, denominator = 10 } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.numerator, center.ability.extra.denominator }}
    end,
    calculate = function(self, card, context)
        -- If a lucky card is being scored, it always triggers
        if context.fix_probability then
            if context.identifier == 'lucky_mult' then
                return {
                    numerator = 1,
                    denominator = 1,
                }
            elseif context.identifier == 'lucky_money' then
                return {
                    numerator = 1,
                    denominator = 5,
                }
            end
        end
      
        -- For each scored card, potentially make it lucky if it doesn't have an enhancement
        if context.individual and context.cardarea == G.play and not context.other_card.debuff then
            if context.other_card.config.center == G.P_CENTERS.c_base then
                if SMODS.pseudorandom_probability(card, 'hey_ya', card.ability.extra.numerator, card.ability.extra.denominator, 'hey_ya') then
                    card:juice_up()
                    context.other_card:juice_up()
                    context.other_card:set_ability(G.P_CENTERS.m_lucky, nil, true)
                    jojoker.debug("Hey Ya: Scored card being set to lucky card")

                    return {
                        message = localize('k_upgrade_ex'),
                        colour = G.C.GOLD
                    }
                end
            end
        end
    end
}

local tattoo_you = {
    name = "tattoo_you",
    rarity = 2,
    cost = 7,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.JACK_DECK }, support = { jojoker.themes.JACKS, jojoker.themes.FACE_CARDS, jojoker.themes.MELTING_FLESH } },
    similar = { jojoker.similar.RANK_CHANGERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {extra = { }},
    loc_vars = function(self, info_queue, center)
        return {vars = { }}
    end,
    calculate = function(self, card, context)
        -- Convert a random scored non-Jack to a Jack
        if context.final_scoring_step and not context.blueprint then
            if context.scoring_hand then
                local non_jacks = {}
                for i = 1, #context.scoring_hand do
                    if context.scoring_hand[i]:get_id() ~= 11 then
                        non_jacks[#non_jacks + 1] = context.scoring_hand[i]
                    end
                end

                if #non_jacks == 0 then
                    jojoker.debug("TATTOO YOU!: No non-Jack cards in scored hand, cannot convert to Jack.")
                    return
                end

                local chosen_card = non_jacks[math.random(#non_jacks)]
                local suit_to_prefix = { Spades = 'S', Hearts = 'H', Clubs = 'C', Diamonds = 'D' }
                local suit_prefix = suit_to_prefix[chosen_card.base.suit]

                -- Trigger event to convert the chosen card to a Jack after scoring has completed
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0,
                    func = function()
                        chosen_card:set_base(G.P_CARDS[suit_prefix..'_J'])
                        chosen_card:juice_up()
                        jojoker.debug("TATTOO YOU!: Converted a non-Jack card to Jack.")
                        return true
                    end
                }))

                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.GOLD,
                    card = chosen_card
                }
            end
        end
    end
}

local civil_war = {
    name = "civil_war",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "steel_ball_run",
    conflicts = { in_a_silent_way = "rewards_skipping_booster_packs_instead" },
    similar = { jojoker.similar.BOOSTER_PACK_COUNTERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips_mod = 20, chips = 0 } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.chips_mod, center.ability.extra.chips }}
    end,
    calculate = function(self, card, context)
        -- When skipping a booster, gain chips
        if context.skipping_booster then
            jojoker.debug("Civil War: Gaining "..card.ability.extra.chips_mod.." chips for skipping booster.")
            card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chips_mod
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.CHIPS,
            }
        end

        -- Give chips during scorinng
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main then
                jojoker.debug("Civil War: Adding "..card.ability.extra.chips.." chips to hand during scoring.")
                return {
                    message = localize{type='variable', key='a_chips', vars={card.ability.extra.chips}},
                    colour = G.C.CHIPS,
                    chip_mod = card.ability.extra.chips,
                }
            end
        end
    end
}

local ball_breaker = {
    name = "ball_breaker",
    rarity = 2,
    cost = 8,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.ACES_AND_KINGS } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { mult = 8 } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.mult }}
    end,
    calculate = function(self, card, context)
       -- Each fibonnaci rank gives +8 mult
        local fibonnaci_ranks = { [2] = true, [3] = true, [5] = true, [8] = true, [13] = true, [14] = true } -- Ace (1) is rank 14
        if context.individual and not context.end_of_round and context.cardarea == G.play then
            if context.other_card and fibonnaci_ranks[context.other_card:get_id()] then
                if context.other_card.debuff then
                    return {
                        message = localize("k_debuffed"),
                        colour = G.C.RED,
                        card = card,
                    }
                else
                    jojoker.debug("Ball Breaker: Giving mult for scored card rank "..context.other_card:get_id())
                    return {
                        mult = card.ability.extra.mult,
                        card = card
                    }
                end
            end
        end
    end
}

local love_train = {
    name = "love_train",
    rarity = 3,
    cost = 7,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.GLASS_CARDS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- Glass cards never shatter
        if context.fix_probability then
            if context.identifier == 'glass' then
                return {
                    numerator = 0
                }
            end
        end
    end
}

local in_a_silent_way = {
    name = "in_a_silent_way",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.BOOSTER_PACKS } },
    similar = { jojoker.similar.BOOSTER_PACK_COUNTERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { mult_mod = 3, current_mult = 0 } },
    loc_vars = function(self, info_queue, center)
      return {
        vars = { center.ability.extra.mult_mod, center.ability.extra.current_mult }
    }
    end,
    calculate = function(self, card, context)
        -- Gains 3 mult whenever a booster pack is opened
        if context.open_booster then
            jojoker.debug("In a Silent Way: Adding "..card.ability.extra.mult_mod.." on opened booster pack.")
            card.ability.extra.current_mult = card.ability.extra.current_mult + card.ability.extra.mult_mod
        end

        -- During scoring, give mult
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main then
                return {
                    message = localize{type = 'variable', key = 'a_mult', vars = {card.ability.extra.current_mult}},
                    colour = G.C.MULT,
                    mult_mod = card.ability.extra.current_mult
                }
            end
        end
    end
}

local d4c = {
    name = "d4c",
    rarity = 4,
    cost = 10,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { support = { jojoker.themes.EXTRA_JOKERS } },
    blueprint_compat = false,
    perishable_compat = false,
    eternal_compat = false,
    config = { extra = { pair_id = 0, is_copy = false } },
    add_to_deck = function(self, card, from_debuff)
        if from_debuff or card.ability.extra.is_copy then return end
        G.E_MANAGER:add_event(Event({
            func = function()
                if not card.removed then jojoker_spawn_d4c_copy(card) end
                return true
            end
        }))
    end,
    remove_from_deck = function(self, card, from_debuff)
        if from_debuff or card.ability.extra.is_copy or G.in_delete_run then return end
        local copy = get_d4c_partner(card)
        if copy then
            jojoker.debug("D4C: Removing copy for pair "..card.ability.extra.pair_id)
            copy:start_dissolve()
        end
    end,
    calculate = function(self, card, context)
        -- Only the original swaps, so each pair replaces its caught jokers once per boss
        if context.end_of_round and context.main_eval and context.beat_boss and not context.blueprint and not card.ability.extra.is_copy then
            local caught = get_d4c_caught_jokers(card)
            if #caught == 0 then return end

            -- Deferred so the joker row is not reordered while end of round effects iterate it
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _, joker in ipairs(caught) do
                        if not joker.removed then jojoker_replace_joker_same_rarity(joker) end
                    end
                    return true
                end
            }))
            return {
                message = localize('sound_dojyaaan'),
                colour = G.C.PURPLE,
            }
        end
    end
}

local tomb_of_the_boom = {
    name = "tomb_of_the_boom",
    rarity = 1,
    cost = 4,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.JACK_DECK } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { pull_rank = nil } },
    calculate = function(self, card, context)
        if context.before and G.GAME.current_round.hands_played == 0 then
            card.ability.extra.pull_rank = get_lowest_scored_rank_id(context.scoring_hand)
        end

        -- Pulled after the hand is drawn regularly, so the matching cards are added on top of a full hand
        if context.hand_drawn and card.ability.extra.pull_rank then
            local pulled = jojoker_pull_rank_from_deck(card.ability.extra.pull_rank)
            card.ability.extra.pull_rank = nil
            if pulled > 0 then
                jojoker.debug("Tomb of the Boom: Pulled "..pulled.." cards from the deck.")
                return {
                    message = localize('sound_attracted'),
                    colour = G.C.FILTER,
                }
            end
        end

        if context.end_of_round and context.main_eval then
            card.ability.extra.pull_rank = nil
        end
    end
}

local scary_monsters = {
    name = "scary_monsters",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.FRESH_HANDS }, support = { jojoker.themes.DEBUFFED_CARDS } },
    conflicts = { echoes_act_1 = "debuffs_cards_left_in_hand", catch_the_rainbow = "debuffs_cards_before_they_are_discarded" },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { xmult = 1.5 } },
    loc_vars = function(self, info_queue, center)
        return { vars = { center.ability.extra.xmult } }
    end,
    remove_from_deck = function(self, card, from_debuff)
        restore_scary_monsters_cards(G.playing_cards or {})
    end,
    calculate = function(self, card, context)
        -- Each scored card gives XMult, but cards left standing in hand after a hand are debuffed until they move
        if context.individual and context.cardarea == G.play and not context.other_card.debuff then
            jojoker.debug("Scary Monsters: Giving X"..card.ability.extra.xmult.." for a moving scored card.")
            return { x_mult = card.ability.extra.xmult }
        end
        if context.blueprint then return end

        if context.after then
            restore_scary_monsters_cards(context.full_hand)
            -- A winning hand ends the round, so its held cards never stood still
            if SMODS.calculate_round_score() >= G.GAME.blind.chips then return end
            -- Deferred so cards other jokers move out of the hand this hand are not caught standing still
            G.E_MANAGER:add_event(Event({
                func = function()
                    if #G.hand.cards == 0 then return true end
                    for _, held_card in ipairs(G.hand.cards) do
                        SMODS.debuff_card(held_card, true, 'jojoker_scary_monsters')
                    end
                    jojoker.debug("Scary Monsters: Debuffed "..#G.hand.cards.." cards that stood still in hand.")
                    card_eval_status_text(card, 'extra', nil, nil, nil, { message = localize('sound_grr'), colour = G.C.RED })
                    return true
                end
            }))
        end

        if context.discard then
            restore_scary_monsters_cards({ context.other_card })
        end

        if context.end_of_round and context.main_eval then
            restore_scary_monsters_cards(G.playing_cards)
        end
    end
}

local boku_no_rhythm_wo_kiitekure = {
    name = "boku_no_rhythm_wo_kiitekure",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { support = { jojoker.themes.DISCARDS, jojoker.themes.DECK_SHRINKING } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { d_size = 1, extra = { target_index = nil } },
    loc_vars = function(self, info_queue, center)
        return {vars = { center.ability.d_size }}
    end,
    calculate = function(self, card, context)
        -- Destroys a random discarded card per discard
        -- Pick the target before cards are discarded one at a time, so exactly one is destroyed
        if context.pre_discard and not context.hook and not context.blueprint then
            card.ability.extra.target_index = pseudorandom('jojoker_boku_no_rhythm_wo_kiitekure', 1, #context.full_hand)
        end

        if context.discard and not context.blueprint and card.ability.extra.target_index
            and context.other_card == context.full_hand[card.ability.extra.target_index] then
            card.ability.extra.target_index = nil
            jojoker.debug("Boku no Rhythm wo Kiitekure: Destroying a random discarded card.")
            return {
                remove = true,
                message = localize('sound_boom'),
                colour = G.C.RED,
            }
        end
    end
}

local wired = {
    name = "wired",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "steel_ball_run",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { cards = 2, rank_multiplier = 2 } },
    loc_vars = function(self, info_queue, center)
        return {vars = { center.ability.extra.cards, center.ability.extra.rank_multiplier }}
    end,
    remove_from_deck = function(self, card, from_debuff)
        release_wired_cards()
    end,
    calculate = function(self, card, context)
        -- 2 cards are forcibly picked
        if context.hand_drawn and not context.blueprint then
            local newly_wired = wire_hand_cards(card.ability.extra.cards)
            if newly_wired > 0 then
                jojoker.debug("Wired: Forced "..newly_wired.." cards into the selection.")
            end
        end

        -- When either wired card scores, it gives 2x it's rank as mult.
        if context.individual and context.cardarea == G.play and context.other_card.ability.jojoker_wired
            and not context.other_card.debuff and not SMODS.has_no_rank(context.other_card) then
            local mult = context.other_card:get_id() * card.ability.extra.rank_multiplier
            jojoker.debug("Wired: Giving "..mult.." mult to a wired card.")
            return {
                mult = mult,
                card = card
            }
        end
    end
}

local cream_starter = {
    name = "cream_starter",
    rarity = 2,
    cost = 7,
    jtype = "Stand",
    part = "steel_ball_run",
    conflicts = { tommy_gun = "shifts_scored_cards_out_of_the_ranks", little_feet = "shifts_scored_cards_out_of_the_ranks", man_in_the_mirror = "shifts_scored_cards_out_of_the_ranks" },
    similar = { jojoker.similar.RANK_CHANGERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { ranks = 1 } },
    loc_vars = function(self, info_queue, center)
        return { vars = { center.ability.extra.ranks } }
    end,
    calculate = function(self, card, context)
        -- Before scoring, the lowest ranked scored cards give rank to the highest ranked scored cards
        if context.before then
            local ranked = {}
            local lowest_id, highest_id
            for _, scored in ipairs(context.scoring_hand) do
                if not scored.debuff and not SMODS.has_no_rank(scored) then
                    local id = scored:get_id()
                    ranked[#ranked + 1] = { card = scored, id = id }
                    lowest_id = math.min(lowest_id or id, id)
                    highest_id = math.max(highest_id or id, id)
                end
            end
            if not lowest_id or lowest_id == highest_id then return end

            -- Ids are read up front so a card that wraps cannot be moved twice
            for _, entry in ipairs(ranked) do
                if entry.id == lowest_id then
                    SMODS.modify_rank(entry.card, -card.ability.extra.ranks)
                    entry.card:juice_up()
                elseif entry.id == highest_id then
                    SMODS.modify_rank(entry.card, card.ability.extra.ranks)
                    entry.card:juice_up()
                end
            end
            jojoker.debug("Cream Starter: Moved rank from the lowest scored cards to the highest.")
            return {
                message = localize('sound_reshaped'),
                colour = G.C.FILTER,
            }
        end
    end
}

local catch_the_rainbow = {
    name = "catch_the_rainbow",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "steel_ball_run",
    themes = { core = { jojoker.themes.DISCARDS } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips = 0 } },
    loc_vars = function(self, info_queue, center)
        return { vars = { center.ability.extra.chips } }
    end,
    calculate = function(self, card, context)
        -- Suspends the chips of discarded cards, then adds them all to the next played hand
        if context.pre_discard and not context.blueprint then
            local suspended = 0
            for _, discarded in ipairs(context.full_hand) do
                if not discarded.debuff then
                    suspended = suspended + joker_total_chips(discarded)
                end
            end
            if suspended == 0 then return end

            card.ability.extra.chips = card.ability.extra.chips + suspended
            jojoker.debug("Catch the Rainbow: Suspended "..suspended.." chips from discarded cards.")
            return {
                message = localize('sound_suspended'),
                colour = G.C.CHIPS,
            }
        end

        if context.joker_main and card.ability.extra.chips > 0 then
            jojoker.debug("Catch the Rainbow: Giving "..card.ability.extra.chips.." suspended chips.")
            return {
                message = localize{type = 'variable', key = 'a_chips', vars = {card.ability.extra.chips}},
                colour = G.C.CHIPS,
                chip_mod = card.ability.extra.chips,
            }
        end

        -- Spent after scoring rather than on payout, so copies to the right still pay
        if (context.after or (context.end_of_round and context.main_eval)) and not context.blueprint then
            card.ability.extra.chips = 0
        end
    end
}

return {
    name = "Steel Ball Run Stand Jokers",
    list = { mandom, chocolate_disco, oh_lonesome_me, hey_ya, tattoo_you, civil_war, ball_breaker, love_train, in_a_silent_way, d4c, tomb_of_the_boom, scary_monsters, boku_no_rhythm_wo_kiitekure, wired, cream_starter, catch_the_rainbow },
}