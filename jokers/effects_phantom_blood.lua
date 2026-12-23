-- Phantom Blood Effects

local sword_of_luck_and_pluck = {
    name = "sword_of_luck_and_pluck",
    rarity = 3,
    cost = 5,
    jtype = "Effect",
    part = "phantom_blood",
    themes = { core = { jojoker.themes.LUCKY_CARDS } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { trigger_rate = 3 } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.trigger_rate }}
    end,
    calculate = function(self, card, context)
        -- Lucky cards have a 3x chance of triggering
        if context.fix_probability then
            if context.identifier == 'lucky_mult' or context.identifier == 'lucky_money' then
                return {
                    denominator = math.ceil(context.denominator / card.ability.extra.trigger_rate),
                }
            end
        end
    end
}

local thunder_cross_split_attack = {
    name = "thunder_cross_split_attack",
    rarity = 3,
    cost = 7,
    jtype = "Effect",
    part = "phantom_blood",
    conflicts = { red_hot_chili_pepper = "spends_your_money", milagro_man = "spends_your_money", hacca_howler = "spends_your_money" },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { money_loss = 2, Xmult_gain = 0.2, Xmult = 1 } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.money_loss, center.ability.extra.Xmult_gain, center.ability.extra.Xmult }}
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and not context.other_card.debuff then
            if G.GAME.dollars >= card.ability.extra.money_loss then
                jojoker.debug("Thunder Cross Split Attack: Removing money and giving Xmult")
                G.GAME.dollars = G.GAME.dollars - card.ability.extra.money_loss
                card.ability.extra.Xmult = card.ability.extra.Xmult + card.ability.extra.Xmult_gain
            end

            return {
                message = localize('sound_fell_for_it'),
                colour = G.C.GOLD
            }
        end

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

local vampiric_touch = {
    name = "vampiric_touch",
    rarity = 1,
    cost = 4,
    jtype = "Effect",
    part = "phantom_blood",
    themes = { support = { jojoker.themes.SELL_VALUE } },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { money_mod = 1, } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.money_mod }}
    end,
    calculate = function(self, card, context)
        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint then
            for _, joker in ipairs(G.jokers.cards) do
                local total_stolen = 0
                if joker ~= card and joker.sell_cost > 0 then
                    jojoker.debug("Vampiric Touch: Stealing money from another joker")

                    joker.ability.extra_value = joker.ability.extra_value or 0
                    if joker.sell_cost <= card.ability.extra.money_mod then
                        total_stolen = total_stolen + joker.sell_cost - 1
                        joker.ability.extra_value = joker.ability.extra_value - (joker.sell_cost - 1)
                    else
                        joker.ability.extra_value = joker.ability.extra_value - card.ability.extra.money_mod
                        total_stolen = total_stolen + card.ability.extra.money_mod
                    end
                end

                if total_stolen > 0 then
                    joker:set_cost()
                    card_eval_status_text(joker, 'extra', nil, nil, nil, {message = localize('sound_value_down'), colour = G.C.RED})
                    card.ability.extra_value = card.ability.extra_value or 0
                    card.ability.extra_value = card.ability.extra_value + total_stolen
                    card:set_cost()
                    card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize('sound_value_up')})
                end
            end
        end
    end
}

local roundabout = {
    name = "roundabout",
    rarity = 3,
    cost = 7,
    jtype = "Effect",
    part = "phantom_blood",
    themes = { core = { jojoker.themes.RETRIGGERS }, support = { jojoker.themes.HIGH_CARD } },
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = { extra = { retriggers_per = 1 } },
    loc_vars = function(self, info_queue, center)
      return {vars = { center.ability.extra.retriggers_per }}
    end,
    calculate = function(self, card, context)
        -- Each scored card retriggers for each unscored card in the played hand
        if context.repetition and not context.end_of_round and context.cardarea == G.play then
            local unscored = #context.full_hand - #context.scoring_hand
            if unscored > 0 then
                jojoker.debug("Roundabout: Retriggering scored card for " .. unscored .. " unscored cards")
                return {
                    message = localize('k_again_ex'),
                    repetitions = unscored * card.ability.extra.retriggers_per,
                    card = card
                }
            end
        end
    end
}

local hamon = {
    name = "hamon",
    rarity = 3,
    cost = 7,
    jtype = "Effect",
    part = "phantom_blood",
    themes = { support = { jojoker.themes.HANDS_PLAYED } },
    conflicts = { speedwagon = "cuts_your_discards_down_to", old_joseph_joestar = "cuts_your_discards_down_to", boku_no_rhythm_wo_kiitekure = "cuts_your_discards_down_to", toilet_pig = "cuts_your_discards_down_to", sons_of_dio = "cuts_your_discards_down_to", kira_kosaku_kawajiri = "cuts_your_discards_down_to", catch_the_rainbow = "cuts_your_discards_down_to" },
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    calculate = function(self, card, context)
        -- Converts every discard into a hand when the blind is selected
        if context.setting_blind and not context.blueprint then
            local discards = G.GAME.current_round.discards_left
            if discards > 0 then
                jojoker.debug("Hamon: Converting "..discards.." discards into hands")
                ease_discard(-discards, nil, true)
                ease_hands_played(discards)
                return {
                    message = localize{type = 'variable', key = 'a_hands', vars = {discards}},
                    colour = G.C.BLUE
                }
            end
        end
    end
}

return {
    name = "Phantom Blood Effect Jokers",
    list = { sword_of_luck_and_pluck, thunder_cross_split_attack, vampiric_touch, roundabout, hamon },
}