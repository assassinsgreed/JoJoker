--#region Mandom

Balatest.TestPlay {
    name = 'mandom_retriggers_only_first_6_scored_cards',
    category = { 'jokers', 'steel_ball_run', 'mandom' },
    blind = 'bl_wheel',
    jokers = { 'j_jojoker_mandom' },
    execute = function()
        Balatest.play_hand { '2S', '2C', '2D', '2H' }
        Balatest.play_hand { '3S', '3C', '3D', '3H' }
    end,
    assert = function()
        Balatest.assert_chips(1078, "Mandom didn't retrigger cards and score the expected amount")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.cards, 0, "Mandom had retriggers remaining")
    end
}

--#endregion
--#region Chocolate Disco

Balatest.TestPlay {
    name = 'chocolate_disco_does_not_trigger_mult_for_even_card_on_odd_ante',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Chocolate Disco triggered mult on odd ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_does_not_trigger_chips_when_even_cards_played_on_odd_ante',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Chocolate Disco added chips when playing even card on odd ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_adds_chips_when_playing_odd_cards_on_odd_ante',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        Balatest.play_hand { '3S', '3C' }
    end,
    assert = function()
        Balatest.assert_chips(132, "Chocolate Disco did not add chips when playing odd cards on odd ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_does_not_trigger_chips_for_odd_card_on_even_ante',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        G.GAME.round_resets.blind_ante = 2
        Balatest.play_hand { '3S' }
    end,
    assert = function()
        Balatest.assert_chips(8, "Chocolate Disco triggered chips on even ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_does_not_trigger_mult_when_odd_cards_played_on_even_ante',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        G.GAME.round_resets.blind_ante = 2
        Balatest.play_hand { '3S' }
    end,
    assert = function()
        Balatest.assert_chips(8, "Chocolate Disco added mult when playing odd card on even ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_adds_mult_when_playing_even_cards_on_even_ante',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        G.GAME.round_resets.blind_ante = 2
        Balatest.play_hand { '2S', '2C' }
    end,
    assert = function()
        Balatest.assert_chips(168, "Chocolate Disco did not add mult when playing even cards on even ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_treats_aces_as_odd',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        Balatest.play_hand { 'AS' }
    end,
    assert = function()
        -- High card Ace on odd ante: (5 base + 11 ace + 25 from Chocolate Disco) * 1 mult
        Balatest.assert_chips(41, "Chocolate Disco did not give chips for an Ace on an odd ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_does_not_treat_aces_as_even',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        G.GAME.round_resets.blind_ante = 2
        Balatest.play_hand { 'AS' }
    end,
    assert = function()
        -- High card Ace on even ante: (5 base + 11 ace) * 1 mult, no bonus
        Balatest.assert_chips(16, "Chocolate Disco gave mult for an Ace on an even ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_does_not_count_face_cards_as_odd',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        -- High card King on odd ante: (5 base + 10 king) * 1 mult, no bonus
        Balatest.assert_chips(15, "Chocolate Disco gave chips for a King on an odd ante")
    end
}

Balatest.TestPlay {
    name = 'chocolate_disco_does_not_count_face_cards_as_even',
    category = { 'jokers', 'steel_ball_run', 'chocolate_disco' },
    jokers = { 'j_jojoker_chocolate_disco' },
    execute = function()
        G.GAME.round_resets.blind_ante = 2
        Balatest.play_hand { 'QS' }
    end,
    assert = function()
        -- High card Queen on even ante: (5 base + 10 queen) * 1 mult, no bonus
        Balatest.assert_chips(15, "Chocolate Disco gave mult for a Queen on an even ante")
    end
}

--#endregion
--#region Oh Lonesome Me

Balatest.TestPlay {
    name = 'oh_lonesome_me_increases_hand_size',
    category = { 'jokers', 'steel_ball_run', 'oh_lonesome_me' },
    jokers = { 'j_jojoker_oh_lonesome_me' },
    hand_size = 8,
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(G.hand.config.card_limit, 8 + G.jokers.cards[1].ability.extra.hand_size, "Oh Lonesome Me did not increase hand size correctly")
    end
}

Balatest.TestPlay {
    name = 'oh_lonesome_me_decreases_hand_size_when_sold',
    category = { 'jokers', 'steel_ball_run', 'oh_lonesome_me' },
    jokers = { 'j_jojoker_oh_lonesome_me' },
    hand_size = 8,
    execute = function()
        Balatest.sell(function() return G.jokers.cards[1] end)
    end,
    assert = function()
        Balatest.assert_eq(G.hand.config.card_limit, 8, "Oh Lonesome Me did not decrease hand size correctly when sold")
    end
}

Balatest.TestPlay {
    name = 'oh_lonesome_me_does_not_decrease_hand_size_when_debuffed',
    category = { 'jokers', 'steel_ball_run', 'oh_lonesome_me' },
    jokers = { 'j_jojoker_oh_lonesome_me' },
    hand_size = 8,
    execute = function()
        -- Use SMODS.debuff_card so the remove_from_deck(from_debuff) hook actually fires
        Balatest.q(function()
            SMODS.debuff_card(G.jokers.cards[1], true, 'balatest')
            return true
        end)
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].debuff, true, "Oh Lonesome Me was not debuffed during the test")
        Balatest.assert_eq(G.hand.config.card_limit, 8 + G.jokers.cards[1].ability.extra.hand_size, "Oh Lonesome Me decreased hand size when debuffed, but should not have")
    end
}

--#endregion
--#region Hey Ya!

Balatest.TestPlay {
    name = 'hey_ya_converts_scored_cards_to_lucky',
    category = { 'jokers', 'steel_ball_run', 'hey_ya' },
    jokers = { 'j_jojoker_hey_ya' },
    deck = { cards = {
        { r = 'Q', s = 'S' },
        { r = 'Q', s = 'C' },
        { r = '5', s = 'H' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = 1
        G.jokers.cards[1].ability.extra.denominator = 1
        Balatest.play_hand { 'QS' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        Balatest.assert_eq(G.deck.cards[1].config.center, G.P_CENTERS.m_lucky, "Hey Ya! didn't convert scored card to lucky edition")
    end
}

Balatest.TestPlay {
    name = 'hey_ya_converts_multiple_scored_cards_to_lucky',
    category = { 'jokers', 'steel_ball_run', 'hey_ya' },
    jokers = { 'j_jojoker_hey_ya' },
    deck = { cards = {
        { r = 'Q', s = 'S' },
        { r = 'Q', s = 'C' },
        { r = '5', s = 'H' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = 1
        G.jokers.cards[1].ability.extra.denominator = 1
        Balatest.play_hand { 'QS', 'QC' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        Balatest.assert_eq(G.deck.cards[1].config.center, G.P_CENTERS.m_lucky, "Hey Ya! didn't convert scored card to lucky edition")
        Balatest.assert_eq(G.deck.cards[2].config.center, G.P_CENTERS.m_lucky, "Hey Ya! didn't convert scored card to lucky edition")
    end
}

Balatest.TestPlay {
    name = 'hey_ya_does_not_convert_card_with_existing_center_to_lucky',
    category = { 'jokers', 'steel_ball_run', 'hey_ya' },
    jokers = { 'j_jojoker_hey_ya' },
    deck = { cards = {
        { r = 'Q', s = 'S', e = 'm_stone' },
        { r = 'Q', s = 'C' },
        { r = '5', s = 'H' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = 1
        G.jokers.cards[1].ability.extra.denominator = 1
        Balatest.play_hand { 'QS' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        Balatest.assert_eq(G.deck.cards[1].config.center, G.P_CENTERS.m_stone, "Hey Ya! converted scored stone card to lucky edition but should not have")
    end
}

Balatest.TestPlay {
    name = 'hey_ya_always_triggers_lucky_cards',
    category = { 'jokers', 'steel_ball_run', 'hey_ya' },
    jokers = { 'j_jojoker_hey_ya' },
    deck = { cards = {
        { r = 'Q', s = 'S', e = 'm_lucky' },
        { r = 'Q', s = 'C' },
        { r = '5', s = 'H' } } },
    execute = function()
        Balatest.play_hand { 'QS' }
    end,
    assert = function()
        Balatest.assert_chips(315, "Hey Ya! did not trigger mult bonus from lucky card")
    end
}

--#endregion

--#region TATTOO YOU!

Balatest.TestPlay {
    name = 'tattoo_you_converts_exactly_one_scored_non_jack_to_jack',
    category = { 'jokers', 'steel_ball_run', 'tattoo_you' },
    jokers = { 'j_jojoker_tattoo_you' },
    deck = { cards = {
        { r = '5', s = 'H' },
        { r = 'Q', s = 'S' },
        { r = '2', s = 'C' } } },
    execute = function()
        Balatest.play_hand { '5H', 'QS' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        local jack_count = 0
        for _, v in pairs(G.deck.cards) do
            if v:get_id() == 11 then
                jack_count = jack_count + 1
            end
        end
        Balatest.assert_eq(jack_count, 1, "TATTOO YOU! did not convert exactly one scored non-Jack to Jack")
    end
}

Balatest.TestPlay {
    name = 'tattoo_you_does_not_convert_when_only_jacks_scored',
    category = { 'jokers', 'steel_ball_run', 'tattoo_you' },
    jokers = { 'j_jojoker_tattoo_you' },
    deck = { cards = {
        { r = 'J', s = 'S' },
        { r = 'J', s = 'C' },
        { r = '2', s = 'H' } } },
    execute = function()
        Balatest.play_hand { 'JS', 'JC' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        local jack_count = 0
        for _, v in pairs(G.deck.cards) do
            if v:get_id() == 11 then
                jack_count = jack_count + 1
            end
        end
        Balatest.assert_eq(jack_count, 2, "TATTOO YOU! converted cards when only Jacks were scored")
    end
}

--#endregion

--#region Civil War

-- Can't skip boosters with Civil War so we just validate chip gain in match
Balatest.TestPlay {
    name = 'civil_war_gives_extra_chips_after_skipping_booster_pack',
    category = { 'jokers', 'steel_ball_run', 'civil_war' },
    jokers = { 'j_jojoker_civil_war' },
    execute = function()
        G.jokers.cards[1].ability.extra.chips = 20
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(27, "Civil War did not give extra chips after skipping booster pack")
    end
}

--#endregion

--#region Ball Breaker

Balatest.TestPlay {
    name = 'ball_breaker_gives_mult_for_fibonnaci_numbers',
    category = { 'jokers', 'steel_ball_run', 'ball_breaker' },
    jokers = { 'j_jojoker_ball_breaker' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7 * (1 + G.jokers.cards[1].ability.extra.mult), "Ball Breaker did not give mult for Fibonacci number")
    end
}

Balatest.TestPlay {
    name = 'ball_breaker_does_not_give_mult_for_non_fibonnaci_numbers',
    category = { 'jokers', 'steel_ball_run', 'ball_breaker' },
    jokers = { 'j_jojoker_ball_breaker' },
    execute = function()
        Balatest.play_hand { '4S' }
    end,
    assert = function()
        Balatest.assert_chips(9, "Ball Breaker gave mult for non-Fibonacci number")
    end
}

--#endregion

--#region Love Train

Balatest.TestPlay {
    name = 'love_train_prevents_glass_cards_from_shattering',
    category = { 'jokers', 'steel_ball_run', 'love_train' },
    jokers = { 'j_jojoker_love_train' },
    deck = { cards = {
        { r = 'A', s = 'S', e = 'm_glass' },
        { r = 'A', s = 'S', e = 'm_glass' },
        { r = 'A', s = 'S', e = 'm_glass' },
        { r = 'A', s = 'S', e = 'm_glass' },
        { r = 'A', s = 'S', e = 'm_glass' } } },
    execute = function()
        Balatest.play_hand { 'AS', 'AS', 'AS', 'AS', 'AS' } -- Would be crazy for all to not shatter if this wasn't working
    end,
    assert = function()
        Balatest.assert_eq(#G.deck.cards, 5, "Love Train did not prevent glass card from shattering")
    end
}

--#endregion

--#region In a Silent Way

Balatest.TestPlay {
    name = 'in_a_silent_way_gains_mult_when_booster_opened',
    category = { 'jokers', 'steel_ball_run', 'in_a_silent_way' },
    jokers = { 'j_jojoker_in_a_silent_way' },
    dollars = 10,
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.open(function() return G.shop_booster.cards[1] end)
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.current_mult, G.jokers.cards[1].ability.extra.mult_mod, "In a Silent Way did not gain mult for opened booster pack")
    end
}

--#endregion

--#region D4C

Balatest.TestPlay {
    name = 'd4c_spawns_an_eternal_negative_copy',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c' },
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(#G.jokers.cards, 2, "D4C did not spawn a copy")
        local copy = G.jokers.cards[2]
        Balatest.assert_eq(copy.config.center.key, 'j_jojoker_d4c', "D4C's copy was not D4C")
        Balatest.assert(copy.ability.extra.is_copy, "D4C's copy was not marked as the copy")
        Balatest.assert(copy.ability.eternal, "D4C's copy was not eternal")
        Balatest.assert(copy.edition and copy.edition.negative, "D4C's copy was not negative")
        Balatest.assert_eq(copy.ability.extra.pair_id, G.jokers.cards[1].ability.extra.pair_id, "D4C's copy was not paired to the original")
    end
}

Balatest.TestPlay {
    name = 'd4c_copy_removed_when_d4c_sold',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c' },
    execute = function()
        Balatest.wait()
        Balatest.sell(function() return G.jokers.cards[1] end)
        Balatest.wait(1)
    end,
    assert = function()
        Balatest.assert_eq(#G.jokers.cards, 0, "D4C's copy was not removed when D4C was sold")
    end
}

Balatest.TestPlay {
    name = 'd4c_copy_removed_when_d4c_destroyed',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c' },
    execute = function()
        Balatest.wait()
        Balatest.q(function() G.jokers.cards[1]:start_dissolve() end)
        Balatest.wait(1)
    end,
    assert = function()
        Balatest.assert_eq(#G.jokers.cards, 0, "D4C's copy was not removed when D4C was destroyed")
    end
}

Balatest.TestPlay {
    name = 'd4c_keeps_its_copy_after_reload',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c' },
    execute = function()
        Balatest.wait()
        Balatest.reload()
        Balatest.wait(1)
    end,
    assert = function()
        Balatest.assert_eq(#G.jokers.cards, 2, "D4C lost or duplicated its copy after a reload")
        local copy = G.jokers.cards[2]
        Balatest.assert(copy.ability.extra.is_copy, "D4C's copy was not marked as the copy after a reload")
        Balatest.assert(copy.ability.eternal, "D4C's copy was not eternal after a reload")
        Balatest.assert(copy.edition and copy.edition.negative, "D4C's copy was not negative after a reload")
        Balatest.assert_eq(get_d4c_partner(G.jokers.cards[1]), copy, "D4C was not paired to its copy after a reload")
    end
}

Balatest.TestPlay {
    name = 'd4c_copy_still_removed_after_reload_and_sell',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c' },
    execute = function()
        Balatest.wait()
        Balatest.reload()
        Balatest.sell(function() return G.jokers.cards[1] end)
        Balatest.wait(1)
    end,
    assert = function()
        Balatest.assert_eq(#G.jokers.cards, 0, "D4C lost track of its copy after a reload")
    end
}

Balatest.TestPlay {
    name = 'd4c_replaces_caught_joker_with_same_rarity_after_boss',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c', 'j_jojoker_mandom' },
    execute = function()
        Balatest.wait()
        end_boss_round()
    end,
    assert = function()
        Balatest.assert_eq(#G.jokers.cards, 3, "D4C changed the number of jokers")
        local replacement = G.jokers.cards[2]
        Balatest.assert_neq(replacement.config.center.key, 'j_jojoker_mandom', "D4C did not replace the caught joker")
        Balatest.assert_eq(replacement.config.center.rarity, 2, "D4C replaced the caught joker with a different rarity")
    end
}

Balatest.TestPlay {
    name = 'd4c_replaces_every_caught_joker_after_boss',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c', 'j_jojoker_tattoo_you', 'j_jojoker_in_a_silent_way' },
    execute = function()
        force_d4c_replacement('j_jojoker_civil_war')
        Balatest.wait()
        end_boss_round()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[2].config.center.key, 'j_jojoker_civil_war', "D4C did not replace the first caught joker")
        Balatest.assert_eq(G.jokers.cards[3].config.center.key, 'j_jojoker_civil_war', "D4C did not replace the second caught joker")
        Balatest.assert(G.jokers.cards[4].ability.extra.is_copy, "D4C's replacements were not kept in place")
    end
}

Balatest.TestPlay {
    name = 'd4c_does_not_replace_jokers_outside_the_pair',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_tattoo_you', 'j_jojoker_d4c' },
    execute = function()
        Balatest.wait()
        end_boss_round()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].config.center.key, 'j_jojoker_tattoo_you', "D4C replaced a joker outside the pair")
    end
}

Balatest.TestPlay {
    name = 'd4c_does_not_replace_after_non_boss_blind',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c', 'j_jojoker_tattoo_you' },
    execute = function()
        Balatest.wait()
        Balatest.end_round()
        Balatest.wait(1)
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[2].config.center.key, 'j_jojoker_tattoo_you', "D4C replaced a joker after a non-Boss blind")
    end
}

Balatest.TestPlay {
    name = 'd4c_replacement_keeps_edition_and_stickers',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c', 'j_jojoker_tattoo_you' },
    execute = function()
        force_d4c_replacement('j_jojoker_civil_war')
        Balatest.wait()
        Balatest.q(function()
            local caught = G.jokers.cards[2]
            caught:set_edition('e_foil', true, true)
            caught:set_perishable(true)
            caught.ability.perish_tally = 3
            caught:set_rental(true)
        end)
        end_boss_round()
    end,
    assert = function()
        local replacement = G.jokers.cards[2]
        Balatest.assert_eq(replacement.config.center.key, 'j_jojoker_civil_war', "D4C did not replace the caught joker")
        Balatest.assert(replacement.edition and replacement.edition.foil, "D4C's replacement did not keep the edition")
        Balatest.assert(replacement.ability.perishable, "D4C's replacement did not keep perishable")
        -- The boss round ticks the tally down before D4C swaps
        Balatest.assert_eq(replacement.ability.perish_tally, 2, "D4C's replacement did not keep the perish tally")
        Balatest.assert(replacement.ability.rental, "D4C's replacement did not keep rental")
    end
}

Balatest.TestPlay {
    name = 'd4c_replaces_eternal_jokers_and_keeps_eternal',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c', { id = 'j_jojoker_tattoo_you', eternal = true } },
    execute = function()
        force_d4c_replacement('j_jojoker_civil_war')
        Balatest.wait()
        end_boss_round()
    end,
    assert = function()
        local replacement = G.jokers.cards[2]
        Balatest.assert_eq(replacement.config.center.key, 'j_jojoker_civil_war', "D4C did not replace an eternal joker")
        Balatest.assert(replacement.ability.eternal, "D4C's replacement did not keep eternal")
    end
}

Balatest.TestPlay {
    name = 'd4c_replacement_drops_stickers_it_is_not_compatible_with',
    category = { 'jokers', 'steel_ball_run', 'd4c' },
    jokers = { 'j_jojoker_d4c', { id = 'j_jojoker_tattoo_you', eternal = true }, 'j_jojoker_in_a_silent_way' },
    execute = function()
        force_d4c_replacement('j_jojoker_black_sabbath')
        Balatest.wait()
        Balatest.q(function() G.jokers.cards[3]:set_perishable(true) end)
        end_boss_round()
    end,
    assert = function()
        Balatest.assert(not G.jokers.cards[2].ability.eternal, "D4C's replacement kept eternal despite not being eternal compatible")
        Balatest.assert(not G.jokers.cards[3].ability.perishable, "D4C's replacement kept perishable despite not being perishable compatible")
    end
}

--#endregion
--#region Tomb of the Boom

Balatest.TestPlay {
    name = 'tomb_of_the_boom_pulls_every_remaining_copy_over_hand_size',
    category = { 'jokers', 'steel_ball_run', 'tomb_of_the_boom' },
    jokers = { 'j_jojoker_tomb_of_the_boom' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 2,
    execute = function()
        Balatest.play_hand { '2S' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(#G.deck.cards, 0, "Tomb of the Boom did not pull every remaining 2 from the deck")
        Balatest.assert_eq(#G.hand.cards, 7, "Tomb of the Boom did not pull the 2s on top of a full hand")
    end
}

Balatest.TestPlay {
    name = 'tomb_of_the_boom_pulls_only_the_lowest_scored_rank',
    category = { 'jokers', 'steel_ball_run', 'tomb_of_the_boom' },
    jokers = { 'j_jojoker_tomb_of_the_boom' },
    deck = { cards = {
        { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' },
        { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' },
        { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' },
        { r = '5', s = 'D' } } },
    hand_size = 4,
    execute = function()
        Balatest.q(function()
            set_card_bases(G.hand, { 'S_3', 'H_3', 'S_2', 'H_2' })
            -- Bottom of the deck, so the refill draws 5s and leaves these behind
            set_card_bases(G.deck, { 'C_2', 'D_2', 'C_3', 'D_3' })
        end)
        Balatest.play_hand { '3S', '3H', '2S', '2H' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_cards_in_area(G.hand, 2), 2, "Tomb of the Boom did not pull the remaining 2s")
        Balatest.assert_eq(count_cards_in_area(G.deck, 3), 2, "Tomb of the Boom pulled a rank higher than the lowest scored rank")
    end
}

Balatest.TestPlay {
    name = 'tomb_of_the_boom_ignores_played_cards_that_do_not_score',
    category = { 'jokers', 'steel_ball_run', 'tomb_of_the_boom' },
    jokers = { 'j_jojoker_tomb_of_the_boom' },
    deck = { cards = {
        { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' },
        { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' } } },
    hand_size = 2,
    execute = function()
        Balatest.q(function()
            set_card_bases(G.hand, { 'S_K', 'S_2' })
            set_card_bases(G.deck, { 'C_2' })
        end)
        Balatest.play_hand { 'KS', '2S' } -- High Card, only the King scores
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_cards_in_area(G.deck, 2), 1, "Tomb of the Boom pulled a rank from a played card that did not score")
    end
}

Balatest.TestPlay {
    name = 'tomb_of_the_boom_only_pulls_on_the_first_hand',
    category = { 'jokers', 'steel_ball_run', 'tomb_of_the_boom' },
    jokers = { 'j_jojoker_tomb_of_the_boom' },
    deck = { cards = {
        { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' },
        { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' }, { r = '5', s = 'D' } } },
    hand_size = 2,
    execute = function()
        Balatest.q(function()
            set_card_bases(G.hand, { 'S_3', 'H_3' })
        end)
        Balatest.play_hand { '3S' }
        Balatest.q(function()
            set_card_bases(G.deck, { 'C_3' })
        end)
        Balatest.play_hand { '3H' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_cards_in_area(G.deck, 3), 1, "Tomb of the Boom pulled cards on a hand after the first")
    end
}

--#endregion
--#region Scary Monsters

Balatest.TestPlay {
    name = 'scary_monsters_gives_xmult_for_each_scored_card',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters' },
    execute = function()
        Balatest.play_hand { '2S', '2H' }
    end,
    assert = function()
        local xmult = G.jokers.cards[1].ability.extra.xmult
        Balatest.assert_chips(math.floor((10 + 2 + 2) * 2 * xmult * xmult))
    end
}

Balatest.TestPlay {
    name = 'scary_monsters_debuffs_cards_left_in_hand_after_a_hand',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert(#G.hand.cards > 0, "No cards were left in hand to debuff")
        Balatest.assert_eq(count_debuffed_cards(G.hand.cards), #G.hand.cards, "Scary Monsters did not debuff every card left in hand")
    end
}

Balatest.TestPlay {
    name = 'scary_monsters_does_not_debuff_newly_drawn_cards',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters' },
    deck = { cards = { { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 2,
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(#G.hand.cards, 2, "A new card was not drawn into the hand")
        Balatest.assert_eq(count_debuffed_cards(G.hand.cards), 1, "Scary Monsters did not debuff only the card that stayed in hand")
    end
}

Balatest.TestPlay {
    name = 'scary_monsters_debuffed_cards_score_nothing',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
        Balatest.play_hand { '2H' }
    end,
    assert = function()
        local xmult = G.jokers.cards[1].ability.extra.xmult
        Balatest.assert_chips(math.floor((5 + 2) * xmult) + 5)
    end
}

Balatest.TestPlay {
    name = 'scary_monsters_discarding_a_card_removes_its_debuff',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
        Balatest.discard { '3S' }
    end,
    assert = function()
        Balatest.assert_eq(count_debuffed_cards(G.discard.cards), 0, "Scary Monsters left a discarded or played card debuffed")
    end
}

Balatest.TestPlay {
    name = 'scary_monsters_does_not_debuff_on_discards',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters' },
    execute = function()
        Balatest.discard { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(count_debuffed_cards(G.hand.cards), 0, "Scary Monsters debuffed held cards after a discard")
    end
}

Balatest.TestPlay {
    name = 'scary_monsters_removes_debuffs_at_end_of_round',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_eq(count_debuffed_cards(G.playing_cards), 0, "Scary Monsters left cards debuffed after the round ended")
    end
}

Balatest.TestPlay {
    name = 'scary_monsters_removes_debuffs_when_sold',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
        Balatest.sell(function() return G.jokers.cards[1] end)
    end,
    assert = function()
        Balatest.assert_eq(count_debuffed_cards(G.playing_cards), 0, "Scary Monsters left cards debuffed after it was sold")
    end
}

Balatest.TestPlay {
    name = 'scary_monsters_does_not_debuff_cards_tenore_sax_shuffles_away',
    category = { 'jokers', 'steel_ball_run', 'scary_monsters' },
    jokers = { 'j_jojoker_scary_monsters', 'j_jojoker_tenore_sax' },
    deck = { cards = { { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 2,
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(count_debuffed_cards(G.playing_cards), 0, "Scary Monsters debuffed a card Tenore Sax shuffled back into the deck")
    end
}

--#endregion
--#region Boku no Rhythm wo Kiitekure

Balatest.TestPlay {
    name = 'boku_no_rhythm_wo_kiitekure_gives_an_extra_discard',
    category = { 'jokers', 'steel_ball_run', 'boku_no_rhythm_wo_kiitekure' },
    jokers = { 'j_jojoker_boku_no_rhythm_wo_kiitekure' },
    discards = 3,
    execute = function() end,
    assert = function()
        Balatest.assert_eq(G.GAME.current_round.discards_left, 3 + G.jokers.cards[1].ability.d_size, "Boku no Rhythm wo Kiitekure did not add a discard")
    end
}

Balatest.TestPlay {
    name = 'boku_no_rhythm_wo_kiitekure_removes_the_discard_when_sold',
    category = { 'jokers', 'steel_ball_run', 'boku_no_rhythm_wo_kiitekure' },
    jokers = { 'j_jojoker_boku_no_rhythm_wo_kiitekure' },
    discards = 3,
    execute = function()
        Balatest.sell(function() return G.jokers.cards[1] end)
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.current_round.discards_left, 3, "Boku no Rhythm wo Kiitekure kept its discard after being sold")
    end
}

Balatest.TestPlay {
    name = 'boku_no_rhythm_wo_kiitekure_destroys_one_discarded_card',
    category = { 'jokers', 'steel_ball_run', 'boku_no_rhythm_wo_kiitekure' },
    jokers = { 'j_jojoker_boku_no_rhythm_wo_kiitekure' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 5,
    execute = function()
        Balatest.discard { '2S', '2S', '2S' }
    end,
    assert = function()
        Balatest.assert_eq(#G.playing_cards, 9, "Boku no Rhythm wo Kiitekure did not destroy exactly one discarded card")
        Balatest.assert_eq(#G.discard.cards, 2, "Boku no Rhythm wo Kiitekure did not leave the other discarded cards in the discard pile")
    end
}

Balatest.TestPlay {
    name = 'boku_no_rhythm_wo_kiitekure_destroys_a_card_on_every_discard',
    category = { 'jokers', 'steel_ball_run', 'boku_no_rhythm_wo_kiitekure' },
    jokers = { 'j_jojoker_boku_no_rhythm_wo_kiitekure' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 5,
    discards = 3,
    execute = function()
        Balatest.discard { '2S', '2S' }
        Balatest.discard { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(#G.playing_cards, 8, "Boku no Rhythm wo Kiitekure did not destroy a card on each discard")
    end
}

Balatest.TestPlay {
    name = 'boku_no_rhythm_wo_kiitekure_does_not_destroy_played_cards',
    category = { 'jokers', 'steel_ball_run', 'boku_no_rhythm_wo_kiitekure' },
    jokers = { 'j_jojoker_boku_no_rhythm_wo_kiitekure' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 5,
    execute = function()
        Balatest.play_hand { '2S', '2S' }
    end,
    assert = function()
        Balatest.assert_eq(#G.playing_cards, 10, "Boku no Rhythm wo Kiitekure destroyed a played card")
        Balatest.assert_chips((10 + 2 + 2) * 2, "Boku no Rhythm wo Kiitekure changed the score of a played hand")
    end
}

--#endregion
--#region Wired

Balatest.TestPlay {
    name = 'wired_forces_cards_into_the_selection',
    category = { 'jokers', 'steel_ball_run', 'wired' },
    jokers = { 'j_jojoker_wired' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 5,
    execute = function() end,
    assert = function()
        Balatest.assert_eq(count_wired_cards(G.hand), G.jokers.cards[1].ability.extra.cards, "Wired did not wire the right number of cards")
        Balatest.assert_eq(#G.hand.highlighted, G.jokers.cards[1].ability.extra.cards, "Wired did not select its wired cards")
    end
}

Balatest.TestPlay {
    name = 'wired_cards_cannot_be_deselected',
    category = { 'jokers', 'steel_ball_run', 'wired' },
    jokers = { 'j_jojoker_wired' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 5,
    execute = function()
        Balatest.unhighlight_all()
    end,
    assert = function()
        Balatest.assert_eq(#G.hand.highlighted, G.jokers.cards[1].ability.extra.cards, "Wired cards were deselected")
    end
}

Balatest.TestPlay {
    name = 'wired_wires_new_cards_after_a_discard',
    category = { 'jokers', 'steel_ball_run', 'wired' },
    jokers = { 'j_jojoker_wired' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 3,
    execute = function()
        Balatest.discard {}
    end,
    assert = function()
        Balatest.assert_eq(#G.discard.cards, G.jokers.cards[1].ability.extra.cards, "Wired cards were not discarded")
        Balatest.assert_eq(count_wired_cards(G.hand), G.jokers.cards[1].ability.extra.cards, "Wired did not wire new cards after the discard")
        Balatest.assert_eq(count_wired_cards(G.discard), 0, "Discarded cards kept their wires")
    end
}

Balatest.TestPlay {
    name = 'wired_releases_its_cards_when_sold',
    category = { 'jokers', 'steel_ball_run', 'wired' },
    jokers = { 'j_jojoker_wired' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 5,
    execute = function()
        Balatest.sell(function() return G.jokers.cards[1] end)
        Balatest.unhighlight_all()
    end,
    assert = function()
        Balatest.assert_eq(count_wired_cards(G.hand), 0, "Wired left its cards wired after being sold")
        Balatest.assert_eq(#G.hand.highlighted, 0, "Wired left its cards stuck selected after being sold")
    end
}

Balatest.TestPlay {
    name = 'wired_gives_scored_wired_cards_mult_from_their_rank',
    category = { 'jokers', 'steel_ball_run', 'wired' },
    jokers = { 'j_jojoker_wired' },
    deck = { cards = {
        { r = 'K', s = 'S' }, { r = 'K', s = 'S' }, { r = 'K', s = 'S' }, { r = 'K', s = 'S' } } },
    hand_size = 2,
    execute = function()
        Balatest.play_hand {}
    end,
    assert = function()
        local multiplier = G.jokers.cards[1].ability.extra.rank_multiplier
        Balatest.assert_chips((10 + 10 + 10) * (2 + 13 * multiplier * 2), "Wired did not give mult from the rank of each wired King")
    end
}

Balatest.TestPlay {
    name = 'wired_counts_aces_as_rank_fourteen',
    category = { 'jokers', 'steel_ball_run', 'wired' },
    jokers = { 'j_jojoker_wired' },
    deck = { cards = {
        { r = 'A', s = 'S' }, { r = 'A', s = 'S' }, { r = 'A', s = 'S' }, { r = 'A', s = 'S' } } },
    hand_size = 2,
    execute = function()
        Balatest.play_hand {}
    end,
    assert = function()
        local multiplier = G.jokers.cards[1].ability.extra.rank_multiplier
        Balatest.assert_chips((10 + 11 + 11) * (2 + 14 * multiplier * 2), "Wired did not count Aces as rank 14")
    end
}

Balatest.TestPlay {
    name = 'wired_pays_out_when_only_one_wired_card_scores',
    category = { 'jokers', 'steel_ball_run', 'wired' },
    jokers = { 'j_jojoker_wired' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 2,
    execute = function()
        set_wired_card_bases({ 'S_K', 'H_2' }, 'S_2')
        Balatest.play_hand {} -- High Card, only the King scores
    end,
    assert = function()
        local multiplier = G.jokers.cards[1].ability.extra.rank_multiplier
        Balatest.assert_chips((5 + 10) * (1 + 13 * multiplier), "Wired did not pay out for the one wired card that scored")
    end
}

Balatest.TestPlay {
    name = 'wired_does_not_give_mult_to_unwired_cards',
    category = { 'jokers', 'steel_ball_run', 'wired' },
    jokers = { 'j_jojoker_wired' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' },
        { r = '2', s = 'S' } } },
    hand_size = 3,
    execute = function()
        set_wired_card_bases({ 'H_2', 'D_3' }, 'S_K')
        Balatest.play_hand { 'KS' } -- High Card, only the unwired King scores
    end,
    assert = function()
        Balatest.assert_chips(5 + 10, "Wired gave mult to an unwired card")
    end
}
--#endregion

--#region Cream Starter
Balatest.TestPlay {
    name = 'cream_starter_moves_a_rank_from_the_lowest_scored_card_to_the_highest',
    category = { 'jokers', 'steel_ball_run', 'cream_starter' },
    jokers = { 'j_jojoker_cream_starter' },
    execute = function()
        Balatest.play_hand { '3S', '5S', '7S', '9S', 'QS' }
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('3', 'Spades'), 0, "Cream Starter did not lower the lowest scored card")
        Balatest.assert_eq(count_playing_cards('2', 'Spades'), 2, "Cream Starter did not lower the lowest scored card by one rank")
        Balatest.assert_eq(count_playing_cards('Queen', 'Spades'), 0, "Cream Starter did not raise the highest scored card")
        Balatest.assert_eq(count_playing_cards('King', 'Spades'), 2, "Cream Starter did not raise the highest scored card by one rank")
        Balatest.assert_eq(count_playing_cards('5', 'Spades') + count_playing_cards('7', 'Spades') + count_playing_cards('9', 'Spades'), 3, "Cream Starter changed a scored card that was neither lowest nor highest")
    end
}

Balatest.TestPlay {
    name = 'cream_starter_changes_ranks_before_the_hand_scores',
    category = { 'jokers', 'steel_ball_run', 'cream_starter' },
    jokers = { 'j_jojoker_cream_starter' },
    execute = function()
        Balatest.play_hand { '3S', '5S', '7S', '9S', 'QS' }
    end,
    assert = function()
        -- Flush: the 3 scores as a 2 and the Queen as a King
        Balatest.assert_chips((35 + 2 + 5 + 7 + 9 + 10) * 4, "Cream Starter did not change ranks before the hand scored")
    end
}

Balatest.TestPlay {
    name = 'cream_starter_moves_every_card_tied_for_lowest_or_highest_rank',
    category = { 'jokers', 'steel_ball_run', 'cream_starter' },
    jokers = { 'j_jojoker_cream_starter' },
    execute = function()
        Balatest.play_hand { '3S', '3H', '9S', '9H' }
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('3'), 2, "Cream Starter did not lower every tied lowest card")
        Balatest.assert_eq(count_playing_cards('2'), 6, "Cream Starter did not lower the tied lowest cards to 2s")
        Balatest.assert_eq(count_playing_cards('9'), 2, "Cream Starter did not raise every tied highest card")
        Balatest.assert_eq(count_playing_cards('10'), 6, "Cream Starter did not raise the tied highest cards to 10s")
    end
}

Balatest.TestPlay {
    name = 'cream_starter_wraps_a_2_down_to_an_ace_and_an_ace_up_to_a_2',
    category = { 'jokers', 'steel_ball_run', 'cream_starter' },
    jokers = { 'j_jojoker_cream_starter' },
    execute = function()
        Balatest.play_hand { 'AS', '2H', '3S', '4S', '5S' }
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('Ace', 'Hearts'), 2, "Cream Starter did not wrap the lowest 2 down to an Ace")
        Balatest.assert_eq(count_playing_cards('2', 'Spades'), 2, "Cream Starter did not wrap the highest Ace up to a 2")
    end
}

Balatest.TestPlay {
    name = 'cream_starter_does_nothing_when_every_scored_card_shares_a_rank',
    category = { 'jokers', 'steel_ball_run', 'cream_starter' },
    jokers = { 'j_jojoker_cream_starter' },
    execute = function()
        Balatest.play_hand { '7S', '7H' }
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('7'), 4, "Cream Starter changed a hand of matching ranks")
    end
}

Balatest.TestPlay {
    name = 'cream_starter_ignores_played_cards_that_do_not_score',
    category = { 'jokers', 'steel_ball_run', 'cream_starter' },
    jokers = { 'j_jojoker_cream_starter' },
    execute = function()
        Balatest.play_hand { 'KS', '3S' } -- High Card, only the King scores
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('3', 'Spades'), 1, "Cream Starter lowered a played card that did not score")
        Balatest.assert_eq(count_playing_cards('King', 'Spades'), 1, "Cream Starter raised a lone scoring card")
    end
}

Balatest.TestPlay {
    name = 'cream_starter_skips_stone_cards',
    category = { 'jokers', 'steel_ball_run', 'cream_starter' },
    jokers = { 'j_jojoker_cream_starter' },
    deck = { cards = {
        { r = '2', s = 'S', e = 'm_stone' }, { r = '8', s = 'S' }, { r = 'K', s = 'S' }, { r = 'K', s = 'H' } } },
    execute = function()
        Balatest.play_hand { '2S', '8S' } -- High Card, the Stone card always scores
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('8', 'Spades'), 1, "Cream Starter treated a rankless Stone card as the lowest scored card")
    end
}
--#endregion

--#region Catch the Rainbow
Balatest.TestPlay {
    name = 'catch_the_rainbow_suspends_the_chips_of_every_discarded_card',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow' },
    execute = function()
        Balatest.discard { '3S', 'KS', 'AS' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 3 + 10 + 11, "Catch the Rainbow did not suspend the chips of each discarded card")
    end
}

Balatest.TestPlay {
    name = 'catch_the_rainbow_adds_suspended_chips_to_the_next_hand',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow' },
    execute = function()
        Balatest.discard { '3S', '4S' }
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(5 + 2 + 3 + 4, "Catch the Rainbow did not add the suspended chips to the played hand") -- High Card (5) + 2
    end
}

Balatest.TestPlay {
    name = 'catch_the_rainbow_stacks_chips_across_discards',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow' },
    discards = 3,
    execute = function()
        Balatest.discard { '3S' }
        Balatest.discard { '4S' }
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(5 + 2 + 3 + 4, "Catch the Rainbow did not stack chips from separate discards") -- High Card (5) + 2
    end
}

Balatest.TestPlay {
    name = 'catch_the_rainbow_spends_suspended_chips_on_one_hand_only',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.discard { '3S' }
        Balatest.play_hand { '2S' }
        Balatest.play_hand { '2H' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 0, "Catch the Rainbow kept its chips after a hand was played")
        Balatest.assert_chips((5 + 2 + 3) + (5 + 2), "Catch the Rainbow added its chips to more than one hand") -- High Card (5) + 2, twice
    end
}

Balatest.TestPlay {
    name = 'catch_the_rainbow_counts_bonus_chips_on_discarded_cards',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow' },
    deck = { cards = {
        { r = '2', s = 'S' }, { r = '3', s = 'S', e = 'm_bonus' }, { r = '5', s = 'C' } } },
    execute = function()
        Balatest.discard { '3S' }
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(5 + 2 + 3 + G.P_CENTERS.m_bonus.config.bonus, "Catch the Rainbow did not suspend the bonus chips of a discarded card") -- High Card (5) + 2
    end
}

Balatest.TestPlay {
    name = 'catch_the_rainbow_ignores_debuffed_discarded_cards',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow' },
    execute = function()
        Balatest.q(function() debuff_playing_cards('King', 'Spades') end)
        Balatest.discard { 'KS', '3S' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 3, "Catch the Rainbow suspended the chips of a debuffed card")
    end
}

Balatest.TestPlay {
    name = 'catch_the_rainbow_resets_at_the_end_of_the_round',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow' },
    execute = function()
        Balatest.discard { '3S' }
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 0, "Catch the Rainbow kept its chips after the round ended")
    end
}

Balatest.TestPlay {
    name = 'catch_the_rainbow_gives_nothing_without_a_discard',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(5 + 2, "Catch the Rainbow gave chips without a discard") -- High Card (5) + 2
    end
}

Balatest.TestPlay {
    name = 'catch_the_rainbow_still_pays_out_for_a_copy_to_its_right',
    category = { 'jokers', 'steel_ball_run', 'catch_the_rainbow' },
    jokers = { 'j_jojoker_catch_the_rainbow', 'j_jojoker_surface' },
    execute = function()
        Balatest.discard { '3S' }
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(5 + 2 + 3 * 2, "Catch the Rainbow spent or doubled its chips before Surface copied it") -- High Card (5) + 2
    end
}
--#endregion
