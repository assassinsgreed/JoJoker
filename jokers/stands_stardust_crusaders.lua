-- Stardust Crusaders Stands

local magician_red = {
    name = "magician_red",
    rarity = 1,
    cost = 3,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.SCORE_ON_FIRE }, support = { jojoker.themes.MONEY_HELD } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = false,
    config = { extra = { money_mod = 5 } },
    loc_vars = function(self, info_queue, center)
      return {vars = {center.ability.extra.money_mod}}
    end,
    calculate = function(self, card, context)
        -- Cache current hand score
        if context.cardarea == G.jokers and context.scoring_hand then
            if G.GAME.chips then
                G.GAME._chips_before_hand = G.GAME.chips
            end
        end

        -- If score catches fire, then earn $5
        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint then
            if not G.GAME.chips or not G.GAME.blind.chips then return end
            local start = G.GAME._chips_before_hand or 0 -- fallback if missing
            local hand_score = (G.GAME.chips or 0) - start
            jojoker.debug("Magician's Red: Recognized score at hand start as "..start)
            jojoker.debug("Magician's Red: Resulting chips are "..hand_score.." and blind chips are "..G.GAME.blind.chips)
            
            -- Give money on flaming score
            if hand_score > G.GAME.blind.chips then
                ease_dollars(card.ability.extra.money_mod)
                return {
                    message = localize('$')..card.ability.extra.money_mod,
                    colour = G.C.MONEY,
                    card = card
                }
            end
        end
    end
}

local yellow_temperance = {
    name = "yellow_temperance",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.JACKS, jojoker.themes.FACE_CARDS }, support = { jojoker.themes.RETRIGGERS } },
    similar = { jojoker.similar.RANK_RETRIGGERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = {retriggers = 1} },
    loc_vars = function(self, info_queue, center)
      return {vars = {}}
    end,
    calculate = function(self, card, context)
        -- Retrigger all scored face cards
        if context.repetition and not context.end_of_round and context.cardarea == G.play then
            if context.other_card:is_face() then
                return {
                    message = localize('k_again_ex'),
                    repetitions = card.ability.extra.retriggers,
                    card = card
                }
            end
        end
    end
}

local star_platinum = {
    name = "star_platinum",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.HANDS_PLAYED }, support = { jojoker.themes.LUCK } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { numerator = 1, denominator = 4 } },
    loc_vars = function(self, info_queue, center)
      return {vars = {center.ability.extra.numerator, center.ability.extra.denominator}}
    end,
    calculate = function(self, card, context)
        -- Potentially preserve hand when playing a hand (by adding 1 to remaining hands)
        if context.before and context.scoring_hand then
            if SMODS.pseudorandom_probability(card, 'star_platinum', card.ability.extra.numerator, card.ability.extra.denominator, 'star_platinum') then
                jojoker.debug("Star Platinum: Preserving hand on played hand")
                G.GAME.current_round.hands_left = G.GAME.current_round.hands_left + 1

                return {
                    message = localize("sound_time_moves")
                }
            end
        end
    end
}

local wheel_of_fortune = {
    name = "wheel_of_fortune",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.WHEEL_OF_FORTUNE } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { } },
    loc_vars = function(self, info_queue, center)
      return {vars = {}}
    end,
    calculate = function(self, card, context)
        -- Wheel of Fortune cards are guaranteed to trigger
        if context.fix_probability then
            if context.identifier == 'wheel_of_fortune' then
                jojoker.debug("Wheel of Fortune is guaranteeing Wheel of Fortune tarot effect (if possible)")
                return {
                    numerator = 1,
                    denominator = 1,
                }
            end
        end
    end
}

local the_lovers = {
    name = "the_lovers",
    rarity = 1,
    cost = 4,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.HEARTS }, support = { jojoker.themes.PERMANENT_BUFF_EATER, jojoker.themes.RED_CARDS } },
    similar = { jojoker.similar.PERMANENT_CARD_BUFFS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { mult_mod = 3 } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.mult_mod }}
    end,
    calculate = function(self, card, context)
        -- Permanently gives +3 mult to each scored heart card
        if context.individual and not context.end_of_round and context.cardarea == G.play then
            if context.other_card:is_suit("Hearts") then
                if context.other_card.debuff then
                    return {
                        message = localize("k_debuffed"),
                        colour = G.C.RED,
                        card = card,
                    }
                else
                    context.other_card.ability.perma_mult = (context.other_card.ability.perma_mult or 0) + card.ability.extra.mult_mod
                    context.other_card:juice_up()
                    jojoker.debug("The Lovers: Increasing multiplier of scored heart to "..tostring(context.other_card.ability.perma_mult))

                    return {
                        message = localize('k_upgrade_ex'),
                        colour = G.C.GOLD
                    }
                end
            end
        end
    end
}

local anubis = {
    name = "anubis",
    rarity = 2,
    cost = 4,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.SELLING_JOKERS } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips_mod = 30, chips = 0 } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.chips_mod, center.ability.extra.chips }}
    end,
    calculate = function(self, card, context)
        -- When a Joker is sold, gain 30 chips.
        if context.selling_card and not context.selling_self then
            jojoker.debug("Anubis: Gaining "..card.ability.extra.chips_mod.." chips from selling a joker")
            card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chips_mod

            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.GOLD
            }
        end

        -- Give accumulated chips when scoring a hand
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main and card.ability.extra.chips > 0 then
                return {
                    message = localize{type='variable', key='a_chips', vars={card.ability.extra.chips}},
                    colour = G.C.CHIPS,
                    chip_mod = card.ability.extra.chips,
                }
            end
        end
    end
}

local sethan = {
    name = "sethan",
    rarity = 3,
    cost = 7,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.HAND_LEVELS } },
    conflicts = { cream = "resets_played_hands_to_level_1" },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { Xmult_mod = 0.4, Xmult = 1 } },
    loc_vars = function(self, info_queue, center)
      return {
        vars = { center.ability.extra.Xmult_mod, center.ability.extra.Xmult }
    }
    end,
    calculate = function(self, card, context)
        -- When a hand is played, revert it's level to 1 then gain 0.4x multiplier for each level it used to have
        if context.before and context.scoring_hand then
            if not context.blueprint then
                local original_level = G.GAME.hands[context.scoring_name].level
                if original_level <= 1 then return end

                local downgraded_chips = G.GAME.hands[context.scoring_name].s_chips
                local downgraded_mult = G.GAME.hands[context.scoring_name].s_mult

                G.GAME.hands[context.scoring_name].level = 1
                G.GAME.hands[context.scoring_name].chips = downgraded_chips
                G.GAME.hands[context.scoring_name].mult = downgraded_mult

                local gained_xmult = (original_level - 1) * card.ability.extra.Xmult_mod
                card.ability.extra.Xmult = card.ability.extra.Xmult + gained_xmult
                jojoker.debug("Sethan: Reverting hand level from "..original_level.." to 1 and increasing xmult by "..gained_xmult)

                -- Update the in-game text
                G.hand_text_area.hand_level:juice_up()
                update_hand_text(
                    { sound = 'button', volume = 0.7, pitch = 1.1, delay = 0},
                    {mult = downgraded_mult, chips = downgraded_chips, handname = context.scoring_name, level = '1'})

                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.GOLD
                }
            end
        end

        -- Give accumulated xmult when scoring a hand
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main then
                return {
                    message = localize{type = 'variable', key = 'a_xmult', vars = {card.ability.extra.Xmult}},
                    colour = G.C.XMULT,
                    Xmult_mod = card.ability.extra.Xmult
                }
            end
        end
    end
}

local the_world = {
    name = "the_world",
    rarity = 4,
    cost = 10,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.TAROT_CARDS } },
    similar = { jojoker.similar.UNIQUE_CONSUMABLES },
    blueprint_compat = false,
    perishable_compat = false,
    eternal_compat = false,
    config = { extra = { Xmult_mod = 1, Xmult = 1, known_consumeables = {} } },
    loc_vars = function(self, info_queue, card)
      return {vars = {card.ability.extra.Xmult_mod, card.ability.extra.Xmult }}
    end,
    calculate = function(self, card, context)
        -- If a consumable tarot card is used and isn't known, add it to the list and display flavor text
        if context.using_consumeable then
            if context.consumeable.ability.set == 'Tarot' and not card.ability.extra.known_consumeables[context.consumeable.ability.name] then
                card.ability.extra.known_consumeables[context.consumeable.ability.name] = true
                jojoker.debug("The World: Recognized use of new tarot card "..context.consumeable.ability.name..", increasing xmult by "..card.ability.extra.Xmult_mod)

                return {
                    message = localize('sound_za_warudo'),
                    colour = G.C.GOLD
                }
            end
        end

        -- For each unique tarot card played, gains XMult
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main then
                return {
                    message = localize{type = 'variable', key = 'a_xmult', vars = {card.ability.extra.Xmult}},
                    colour = G.C.XMULT,
                    Xmult_mod = card.ability.extra.Xmult
                }
            end
        end
    end,
    update = function(self, card, dt)
        if G.STAGE == G.STAGES.RUN then
            local tarot_cards_used = 0
            for k, v in pairs(G.GAME.consumeable_usage) do
                if v.set == 'Tarot' then tarot_cards_used = tarot_cards_used + 1 end
            end
            card.ability.extra.Xmult = 1 + tarot_cards_used * card.ability.extra.Xmult_mod
        end
    end
}

local death_thirteen = {
    name = "death_thirteen",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.SELL_VALUE }, support = { jojoker.themes.JOKER_DESTRUCTION } },
    similar = { jojoker.similar.DESTROY_JOKERS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { mult_mod = 2, mult = 1 } },
    loc_vars = function(self, info_queue, card)
      return {vars = {card.ability.extra.mult_mod, card.ability.extra.mult }}
    end,
    calculate = function(self, card, context)
        -- At the start of blinds, destroy the joker to the left (if any) and add 2x it's sell value to this card's mult
        if context.setting_blind and not card.getting_sliced and not context.blueprint then
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then my_pos = i; break end
            end

            if my_pos and G.jokers.cards[my_pos-1] and not card.getting_sliced and not G.jokers.cards[my_pos-1].ability.eternal and not G.jokers.cards[my_pos-1].getting_sliced then 
                local sliced_card = G.jokers.cards[my_pos - 1]
                jojoker_joker_destroyed_by_joker(sliced_card, card)
                sliced_card.getting_sliced = true
                card.ability.extra.mult = card.ability.extra.mult + sliced_card.sell_cost * card.ability.extra.mult_mod
                jojoker.debug("Death Thirteen: Destroying card to the left with sell value "..sliced_card.sell_cost.." and increasing mult to "..card.ability.extra.mult)

                G.GAME.joker_buffer = G.GAME.joker_buffer - 1
                G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.joker_buffer = 0
                    card:juice_up(0.8, 0.8)
                    sliced_card:start_dissolve({ HEX("57ecab") }, nil, 1.6)
                    play_sound('slice1', 0.96 + math.random() * 0.08)
                    return true
                end
                }))

                return {
                    message = localize("sound_lali_ho"),
                    colour = G.C.RED,
                    no_juice = true
                }
            end
        end

        -- Give mult during scoring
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

local tenore_sax = {
    name = "tenore_sax",
    rarity = 1,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { support = { jojoker.themes.FRESH_HANDS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- After scoring, shuffle all cards back into the deck and draw a new hand
        if context.after then
            jojoker.debug("Tenore Sax: Shuffling all unplayed cards back into the deck")
            -- Iterate backwards since cards are removed from the hand; emplace alone leaves them listed in both areas
            for i = #G.hand.cards, 1, -1 do
                local hand_card = G.hand.cards[i]
                if not hand_card.highlighted then
                    G.hand:remove_card(hand_card)
                    G.deck:emplace(hand_card)
                end
            end
            G.deck:shuffle('jojoker_tenore_sax'..G.GAME.round_resets.ante)
        end
    end
}

local khnum = {
    name = "khnum",
    rarity = 3,
    cost = 10,
    jtype = "Stand",
    part = "stardust_crusaders",
    similar = { jojoker.similar.COPY_A_JOKER },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- Copies rightmost joker, if possible
        local other_joker = G.jokers.cards[#G.jokers.cards]
        local other_joker_ret = SMODS.blueprint_effect(card, other_joker, context)
        if other_joker_ret then
            return other_joker_ret
        end
    end
}

local hierophant_green = {
    name = "hierophant_green",
    rarity = 1,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { rank_diff = 2, mult = 15 } },
    loc_vars = function(self, info_queue, card)
      return {vars = {card.ability.extra.rank_diff, card.ability.extra.mult }}
    end,
    calculate = function(self, card, context)
        -- During scoring, if all scored cards are within 2 ranks of each other, give +x mult.
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main then
                if #context.scoring_hand > 1 then
                    local lowest = context.scoring_hand[1]:get_id()
                    local highest = context.scoring_hand[1]:get_id()

                    for i = 1, #context.scoring_hand do
                        local new_id = context.scoring_hand[i]:get_id()
                        if new_id < lowest then lowest = new_id end
                        if new_id > highest then highest = new_id end
                    end

                    -- Handle Aces
                    local diff_threshold = card.ability.extra.rank_diff
                    if lowest == 14 or highest == 14 then
                        diff_threshold = 12 -- Cover gap from 2 to A (12)
                    end

                    jojoker.debug("Hierophant Green: Lowest card rank is "..lowest.." and highest is "..highest.. " with gap tolerance of "..diff_threshold)
                    if highest - lowest <= diff_threshold then
                        return {
                            message = localize{type = 'variable', key = 'a_mult', vars = {card.ability.extra.mult}},
                            colour = G.C.MULT,
                            mult_mod = card.ability.extra.mult
                        }
                    end
                end
            end
        end
    end
}

local the_fool = {
    name = "the_fool",
    rarity = 3,
    cost = 10,
    jtype = "Stand",
    part = "stardust_crusaders",
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { is_the_fool = true } },
    custom_values_to_keep = {"is_the_fool"},
    calculate = function(self, card, context)
        -- When blind starts, transform into another joker
        if context.setting_blind then
            local joker_key = get_random_joker_key('j_jojoker_the_fool')
            jojoker.debug("The Fool: Transforming into "..joker_key)
            transform_joker(card, joker_key)
            return {
                message = localize('sound_transforming')
            }
        end

        -- Converted back in Lua function added to gameplay_functions.toml
    end,
    -- Prevent the object from being spawned by Judgement specifically
    in_pool = function(self, args)
        return not args or args.source ~= "jud"
    end
}

local thoth = {
    name = "thoth",
    rarity = 2,
    cost = 8,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { support = { jojoker.themes.PLANET_CARDS, jojoker.themes.TAROT_CARDS, jojoker.themes.BOOSTER_PACKS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = {} },
    loc_vars = function(self, info_queue, card)
      return {vars = {}}
    end,
    calculate = function(self, card, context)
        if context.starting_shop and not context.blueprint then
            thoth_preroll_shop_boosters()
        end
    end,
    -- Bought mid-shop, so the packs already on display need their contents rolled
    add_to_deck = function(self, card, from_debuff)
        if G.STATE == G.STATES.SHOP then
            thoth_preroll_shop_boosters()
        end
    end
}

local the_sun = {
    name = "the_sun",
    rarity = 1,
    cost = 5,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.PAIRS } },
    similar = { jojoker.similar.HAND_TYPE_MULT },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips = 80 } },
    loc_vars = function(self, info_queue, card)
      return {vars = {card.ability.extra.chips }}
    end,
    calculate = function(self, card, context)
        -- Give chips when the scored hand is a Pair
        if context.cardarea == G.jokers and context.scoring_hand then
            if context.joker_main and context.scoring_name == 'Pair' then
                jojoker.debug("Giving 80 chips for scoring a Pair with The Sun")
                return {
                    message = localize{type='variable', key='a_chips', vars={card.ability.extra.chips}},
                    colour = G.C.CHIPS,
                    chip_mod = card.ability.extra.chips,
                }
            end
        end
    end
}

local hermit_purple = {
    name = "hermit_purple",
    rarity = 2,
    cost = 7,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { support = { jojoker.themes.HAND_LEVELS, jojoker.themes.HIGHEST_HAND_LEVEL } },
    similar = { jojoker.similar.RANDOM_HAND_LEVEL_UPS },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { level_change_up = 2, level_change_down = 1, chosen_hand_type = "High Card" } },
    loc_vars = function(self, info_queue, card)
      return {vars = {card.ability.extra.level_change_up, card.ability.extra.level_change_down, card.ability.extra.chosen_hand_type }}
    end,
    calculate = function(self, card, context)
        -- When blind starts, choose a new hand
        if context.setting_blind then
            card.ability.extra.chosen_hand_type = pick_random_hand_type().handname
            jojoker.debug("Hermit Purple: Chose a new hand type of "..card.ability.extra.chosen_hand_type)
        end

        if context.cardarea == G.jokers and context.scoring_hand then
            if context.before then
                if context.scoring_name == card.ability.extra.chosen_hand_type then
                    jojoker.debug("Hermit Purple: Leveling up hand "..card.ability.extra.chosen_hand_type)
                    SMODS.upgrade_poker_hands({hands = {card.ability.extra.chosen_hand_type}, level_up = card.ability.extra.level_change_up, from = card})
                    return {
                        message = localize('k_upgrade_ex'),
                        colour = G.C.GOLD
                    }
                else
                    if G.GAME.hands[card.ability.extra.chosen_hand_type].level > 1 then
                        jojoker.debug("Hermit Purple: Leveling down hand "..card.ability.extra.chosen_hand_type)
                        SMODS.upgrade_poker_hands({hands = {card.ability.extra.chosen_hand_type}, level_up = -card.ability.extra.level_change_down, from = card})
                        return {
                            message = localize('k_downgrade_ex'),
                            colour = G.C.GOLD
                        }
                    else
                        jojoker.debug("Hermit Purple: Cannot level hand below level 1")
                    end
                end
            end
        end
    end,
    add_to_deck = function(self, card, from_debuff)
        -- When added, choose a random hand type (only "visible" ones are chosen, i.e. ones the player can/has played)
        card.ability.extra.chosen_hand_type = pick_random_hand_type().handname
        jojoker.debug("Hermit Purple: Chose a new hand type of "..card.ability.extra.chosen_hand_type)
    end
}

local atum = {
    name = "atum",
    rarity = 3,
    cost = 7,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { support = { jojoker.themes.LUCK, jojoker.themes.SEALS } },
    similar = { jojoker.similar.CHANCE_TO_UPGRADE_SCORED_CARDS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { numerator = 1, denominator = 10 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = { center.ability.extra.numerator, center.ability.extra.denominator }
        }
    end,
    calculate = function(self, card, context)
        -- For each scored card, potentially give it a random seal if it doesn't have one
        if context.individual and context.cardarea == G.play and not context.other_card.debuff then
            if not context.other_card.seal then
                if SMODS.pseudorandom_probability(card, 'atum', card.ability.extra.numerator, card.ability.extra.denominator, 'atum') then
                    card:juice_up()
                    context.other_card:juice_up()
                    context.other_card:set_seal(SMODS.poll_seal({ guaranteed = true, key = 'atum_seal' }), nil, true)
                    jojoker.debug("Atum: Scored card being given a seal")

                    return {
                        message = localize('k_upgrade_ex'),
                        colour = G.C.GOLD
                    }
                end
            end
        end
    end
}

local horus = {
    name = "horus",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { support = { jojoker.themes.HANDS_PLAYED } },
    conflicts = { esidisi = "resets_when_your_score_catches", magician_red = "resets_when_your_score_catches" },
    similar = { jojoker.similar.STREAK_SCALING },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips_mod = 30, chips = 30 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = { center.ability.extra.chips_mod, center.ability.extra.chips }
        }
    end,
    -- Show accumulated chips
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                message = localize{type='variable', key='a_chips', vars={card.ability.extra.chips}},
                colour = G.C.CHIPS,
                chip_mod = card.ability.extra.chips,
            }
        end

        -- Checked after scoring so the fire check sees the hand's final score
        if context.after and not context.blueprint then
            local caught_fire = SMODS.calculate_round_score() > G.GAME.blind.chips
            -- Queued so JokerDisplay doesn't update before the scoring animation shows the chips given
            G.E_MANAGER:add_event(Event({
                func = function()
                    if caught_fire then
                        card.ability.extra.chips = card.ability.extra.chips_mod
                        jojoker.debug("Horus: Score caught fire, resetting chips to "..card.ability.extra.chips)
                    else
                        -- Earn chips for each hand played that doesn't catch fire
                        card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chips_mod
                        jojoker.debug("Horus: Hand played, increasing chips to "..card.ability.extra.chips)
                    end
                    return true
                end
            }))

            return {
                message = caught_fire and localize('k_reset') or localize('k_upgrade_ex'),
                colour = G.C.CHIPS
            }
        end
    end
}

local emperor = {
    name = "emperor",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.EMPEROR } },
    conflicts = { darby_brothers = "has_a_run_ending_chance_that" },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { Xmult = 5, numerator = 1, denominator = 6 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = { center.ability.extra.Xmult, center.ability.extra.numerator, center.ability.extra.denominator }
        }
    end,
    calculate = function(self, card, context)
        -- Gives massive xmult but can end the run instantly
        if context.joker_main and not context.blueprint then
            -- Backfires as a lost round rather than an instant game over, so Burning Down the House can still save the run
            if SMODS.pseudorandom_probability(card, 'emperor', card.ability.extra.numerator, card.ability.extra.denominator, 'emperor') then
                G.GAME.jojoker_emperor_backfired = true
                jojoker.debug("Emperor: Backfired, ending the run")
                return {
                    message = localize('k_bang_ex'),
                    colour = G.C.RED
                }
            end

            return {
                message = localize{type = 'variable', key = 'a_xmult', vars = {card.ability.extra.Xmult}},
                colour = G.C.XMULT,
                Xmult_mod = card.ability.extra.Xmult
            }
        end
    end
}

local cream = {
    name = "cream",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.HIGHEST_HAND_LEVEL } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { mult_per_level = 5, mult_per_black_hole = 20 } },
    loc_vars = function(self, info_queue, center)
        info_queue[#info_queue+1] = G.P_CENTERS.c_black_hole
        return {
            vars = { center.ability.extra.mult_per_level, center.ability.extra.mult_per_black_hole, get_cream_mult(center) }
        }
    end,
    -- Gives mult based on highest hand level and black holes used this run.
    calculate = function(self, card, context)
        if context.joker_main then
            local mult_given = get_cream_mult(card)
            jojoker.debug("Cream: Giving "..mult_given.." mult from highest hand level and "..(G.GAME.jojoker_black_holes_used or 0).." Black Holes used this run.")
            return {
                message = localize{type = 'variable', key = 'a_mult', vars = {mult_given}},
                colour = G.C.MULT,
                mult_mod = mult_given
            }
        end
    end
}

local judgement = {
    name = "judgement",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { support = { jojoker.themes.PERMANENT_BUFF_EATER } },
    conflicts = { the_lovers = "can_wipe_permanent_card_buffs", santana = "can_wipe_permanent_card_buffs", joestar_birthmark = "can_wipe_permanent_card_buffs", the_first_napkin = "can_wipe_permanent_card_buffs", fun_fun_fun = "can_wipe_permanent_card_buffs" },
    similar = { jojoker.similar.PERMANENT_CARD_BUFFS },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips_mod = 5, mult_mod = 2, numerator = 1, denominator = 3 } },
    loc_vars = function(self, info_queue, center)
        return {
            vars = { center.ability.extra.numerator, center.ability.extra.denominator, center.ability.extra.chips_mod, center.ability.extra.mult_mod }
        }
    end,
    calculate = function(self, card, context)
        -- Before scoring each scored card, has a 1 in 3 chance to either increase chips, increase mult, or reset both to 0.
        if context.before and context.scoring_hand then
            if SMODS.get_probability_vars(card, card.ability.extra.numerator, card.ability.extra.denominator, 'judgement') <= 0 then return end

            local judged_any = false
            for _, scored_card in ipairs(context.scoring_hand) do
                if not scored_card.debuff then
                    judged_any = true
                    local roll = pseudorandom('judgement')
                    if roll < 1 / 3 then
                        scored_card.ability.perma_bonus = (scored_card.ability.perma_bonus or 0) + card.ability.extra.chips_mod
                        jojoker.debug("Judgement: Increasing chips of scored card to "..scored_card.ability.perma_bonus)
                        card_eval_status_text(scored_card, 'extra', nil, nil, nil, {message = localize('k_plus_chips'), colour = G.C.CHIPS})
                    elseif roll < 2 / 3 then
                        scored_card.ability.perma_mult = (scored_card.ability.perma_mult or 0) + card.ability.extra.mult_mod
                        jojoker.debug("Judgement: Increasing mult of scored card to "..scored_card.ability.perma_mult)
                        card_eval_status_text(scored_card, 'extra', nil, nil, nil, {message = localize('k_plus_mult'), colour = G.C.MULT})
                    else
                        scored_card.ability.perma_bonus = 0
                        scored_card.ability.perma_mult = 0
                        jojoker.debug("Judgement: Resetting chips and mult of scored card")
                        card_eval_status_text(scored_card, 'extra', nil, nil, nil, {message = localize('k_reset'), colour = G.C.RED})
                    end
                end
            end

            if judged_any then
                return { message = localize('sound_hail_2_u'), colour = G.C.GOLD }
            end
        end
    end
}

local silver_chariot = {
    name = "silver_chariot",
    rarity = 3,
    cost = 7,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.STEEL_GOLD_CARDS } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { Xmult = 2 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        return {vars = {card.ability.extra.Xmult}}
    end,
    calculate = function(self, card, context)
        -- Played steel cards give xmult when scored
        if context.individual and context.cardarea == G.play
            and SMODS.has_enhancement(context.other_card, 'm_steel') then
            jojoker.debug("Silver Chariot: Giving X"..card.ability.extra.Xmult.." for a scored steel card")
            return { x_mult = card.ability.extra.Xmult }
        end

        -- Shed the armor once the hand's score has caught fire
        if context.after and not context.blueprint then
            if SMODS.calculate_round_score() > G.GAME.blind.chips then
                -- Queued so JokerDisplay doesn't update before the scoring animation shows the mult given
                G.E_MANAGER:add_event(Event({
                    func = function()
                        jojoker.debug("Silver Chariot: Score caught fire, transforming into Silver Chariot (Armorless)")
                        transform_joker(card, "j_jojoker_silver_chariot_armorless")
                        return true
                    end
                }))
                return { message = localize('sound_armor_off') }
            end
        end
    end
}

local silver_chariot_armorless = {
    name = "silver_chariot_armorless",
    rarity = 3,
    cost = 7,
    jtype = "Stand",
    part = "stardust_crusaders",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { Xmult = 3 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        return {vars = {card.ability.extra.Xmult}}
    end,
    calculate = function(self, card, context)
        -- Played steel cards give even more xmult when scored
        if context.individual and context.cardarea == G.play
            and SMODS.has_enhancement(context.other_card, 'm_steel') then
            jojoker.debug("Silver Chariot (Armorless): Giving X"..card.ability.extra.Xmult.." for a scored steel card")
            return { x_mult = card.ability.extra.Xmult }
        end
    end,
    -- Only obtained from Silver Chariot changing form
    in_pool = function(self, args)
        return false
    end
}

local osiris = {
    name = "osiris",
    rarity = 3,
    cost = 8,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.JOKER_EDITIONS } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { chips_mod = 50, mult_mod = 10, Xmult_mod = 0.5, chips = 0, mult = 0, Xmult = 1 } },
    loc_vars = function(self, info_queue, center)
        local extra = center.ability.extra
        return {
            vars = { extra.chips_mod, extra.mult_mod, extra.Xmult_mod, extra.chips, extra.mult, extra.Xmult }
        }
    end,
    calculate = function(self, card, context)
        -- Absorbs editions from other jokers at the end of the round, giving chips, mult, and xmult
        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint then
            if osiris_absorb_editions(card) then
                jojoker.debug("Osiris: Absorbed editions, now at +"..card.ability.extra.chips.." chips, +"..card.ability.extra.mult.." mult, X"..card.ability.extra.Xmult)
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.DARK_EDITION
                }
            end
        end

        if context.joker_main then
            local extra = card.ability.extra
            return {
                chips = extra.chips > 0 and extra.chips or nil,
                mult = extra.mult > 0 and extra.mult or nil,
                xmult = extra.Xmult > 1 and extra.Xmult or nil,
            }
        end
    end
}

local hanged_man = {
    name = "hanged_man",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    conflicts = { caesar = "stops_every_card_that_would_score", angelo = "stops_every_card_that_would_score", stone_free = "stops_every_card_that_would_score", survivor = "stops_every_card_that_would_score", diver_down = "stops_every_card_that_would_score" },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = {} },
    calculate = function(self, card, context)
        -- Swaps which played cards score; Always-scoring cards like Stone count as would-be scorers
        if context.modify_scoring_hand and not context.blueprint then
            if SMODS.in_scoring(context.other_card, context.scoring_hand) or SMODS.always_scores(context.other_card) then
                return { remove_from_hand = true }
            end
            return { add_to_hand = true }
        end

        if context.joker_main then
            local reflections, total = get_hanged_man_reflections(context.full_hand, context.scoring_hand)
            if total > 0 then
                jojoker.debug("Hanged Man: Giving "..total.." mult from the ranks of cards that would have scored")
                local effect
                for i = #reflections, 1, -1 do
                    effect = { mult = reflections[i].mult, message_card = reflections[i].card, extra = effect }
                end
                return effect
            end
        end
    end
}

local bastet = {
    name = "bastet",
    rarity = 2,
    cost = 6,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { core = { jojoker.themes.STEEL_GOLD_CARDS }, support = { jojoker.themes.LUCK } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { numerator = 1, denominator = 3 } },
    loc_vars = function(self, info_queue, center)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        return {
            vars = { center.ability.extra.numerator, center.ability.extra.denominator }
        }
    end,
    calculate = function(self, card, context)
        -- Each scored Steel card has a chance to magnetize a random unenhanced card held in hand into Steel
        if context.individual and context.cardarea == G.play and not context.other_card.debuff
            and SMODS.has_enhancement(context.other_card, 'm_steel') then
            local unenhanced = {}
            for _, held_card in ipairs(G.hand.cards) do
                if held_card.config.center == G.P_CENTERS.c_base then
                    unenhanced[#unenhanced + 1] = held_card
                end
            end
            if #unenhanced == 0 then return end

            if SMODS.pseudorandom_probability(card, 'bastet', card.ability.extra.numerator, card.ability.extra.denominator, 'bastet') then
                local target = pseudorandom_element(unenhanced, pseudoseed('bastet'))
                target:set_ability(G.P_CENTERS.m_steel, nil, true)
                jojoker.debug("Bastet: Held card magnetized into a steel card")
                G.E_MANAGER:add_event(Event({
                    func = function()
                        target:juice_up()
                        return true
                    end
                }))
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.GREY,
                    message_card = target,
                }
            end
        end
    end
}

local empress = {
    name = "empress",
    rarity = 1,
    cost = 4,
    jtype = "Stand",
    part = "stardust_crusaders",
    themes = { support = { jojoker.themes.DECK_GROWING } },
    similar = { jojoker.similar.CARD_ADDED_EACH_BLIND },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- Adds a random unenhanced card to the deck at the end of blinds
        if context.end_of_round and context.main_eval then
            local added = SMODS.add_card{ area = G.deck, set = "Base", key_append = "empress" }
            jojoker.debug("Empress: Added "..added.base.name.." to the deck")

            return {
                message = localize("card_added")
            }
        end
    end
}

return {
    name = "Stardust Crusaders Stand Jokers",
    list = { magician_red, yellow_temperance, star_platinum, wheel_of_fortune, the_lovers, anubis, sethan, the_world, death_thirteen, tenore_sax, khnum, hierophant_green, the_fool, thoth, the_sun, hermit_purple, atum, horus, emperor, cream, judgement, silver_chariot, silver_chariot_armorless, osiris, hanged_man, bastet, empress },
}