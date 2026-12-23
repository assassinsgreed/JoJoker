--#region Red Hot Chili Pepper

Balatest.TestPlay {
    name = 'red_hot_chili_pepper_gives_zero_mult_when_no_money',
    category = { 'jokers', 'diamond_is_unbreakable', 'red_hot_chili_pepper' },
    jokers = { 'j_jojoker_red_hot_chili_pepper' },
    dollars = 0,
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Red Hot Chili Pepper gave mult when no money held")
    end
}

Balatest.TestPlay {
    name = 'red_hot_chili_pepper_gives_mult_based_on_money',
    category = { 'jokers', 'diamond_is_unbreakable', 'red_hot_chili_pepper' },
    jokers = { 'j_jojoker_red_hot_chili_pepper' },
    dollars = 10,
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        local expected_chips = 7 * (G.jokers.cards[1].ability.extra.mult_mod * G.GAME.dollars + 1) -- Base 7 chips + (dollars * # mult per dollar + 1 from pair)
        Balatest.assert_chips(expected_chips, "Red Hot Chili Pepper didn't give mult based on money")
    end
}

Balatest.TestPlay {
    name = 'red_hot_chili_pepper_mult_does_not_go_stale_when_money_is_lost',
    category = { 'jokers', 'diamond_is_unbreakable', 'red_hot_chili_pepper' },
    jokers = { 'j_jojoker_red_hot_chili_pepper' },
    dollars = 10,
    execute = function()
        Balatest.play_hand { '2S' } -- 7 chips * (1 + 0.5 * $10) = 42
        Balatest.q(function()
            G.GAME.dollars = 0
            return true
        end)
        Balatest.play_hand { '2C' } -- 7 chips * 1 = 7
    end,
    assert = function()
        Balatest.assert_chips(49, "Red Hot Chili Pepper gave stale mult after money was lost")
    end
}

--#endregion
--#region The Hand

Balatest.TestPlay {
    name = 'the_hand_debuffs_a_rank_on_blind_start',
    category = { 'jokers', 'diamond_is_unbreakable', 'the_hand' },
    jokers = { 'j_jojoker_the_hand' },
    execute = function()
        local debuffed_card_rank = nil
        for k, v in pairs(G.playing_cards) do
            if v.debuff then
                debuffed_card_rank = shorthand_rank_string_from_id(v:get_id())
                break
            end
        end
        Balatest.play_hand { debuffed_card_rank..'S' }
    end,
    assert = function()
        Balatest.assert_chips(5, "The Hand didn't debuff the played card")
    end
}

-- Fix
Balatest.TestPlay {
    name = 'the_hand_buffs_rank_on_either_side_of_debuffed_rank',
    category = { 'jokers', 'diamond_is_unbreakable', 'the_hand' },
    jokers = { 'j_jojoker_the_hand' },
    execute = function()
        local ranks = {"2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K", "A"}
        local debuffed = G.jokers.cards[1].ability.extra.debuff_rank

        local debuffed_rank_index = nil
        for k, v in pairs(ranks) do
            if v == (debuffed:len() >= 3 and debuffed:sub(1, 1) or debuffed) then
                debuffed_rank_index = k
            break
            end
        end
        local low_rank = ranks[debuffed_rank_index - 1 >= 1 and debuffed_rank_index - 1 or #ranks]
        local high_rank = ranks[debuffed_rank_index + 1 <= #ranks and debuffed_rank_index + 1 or 1]
        Balatest.play_hand { low_rank..'S', low_rank..'C', high_rank..'D', high_rank..'H' }
    end,
    assert = function()
        Balatest.assert(G.GAME.chips > 1000, "The Hand didn't buff the ranks on either side of debuffed rank") -- Arbitrary assertion that scored chips exceed a threshold
    end
}

--#endregion
--#region Superfly

Balatest.TestPlay {
    name = 'superfly_disables_boss_blind_on_sell',
    category = { 'jokers', 'diamond_is_unbreakable', 'superfly' },
    jokers = { 'j_jojoker_superfly' },
    dollars = 10,
    blind = 'bl_wheel',
    execute = function()
        Balatest.assert_eq(G.GAME.blind.disabled, false, "Superfly didn't start on an enabled boss blind")
        Balatest.sell(function() return G.jokers.cards[1] end)
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.blind.disabled, true, "Superfly didn't disable boss blind on sell")
    end
}

--#endregion
--#region Crazy Diamond

Balatest.TestPlay {
    name = 'crazy_diamond_gives_no_mult_for_non_diamonds_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'crazy_diamond' },
    jokers = { 'j_jojoker_crazy_diamond' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Crazy Diamond incorrectly gave mult for non-diamonds card")
    end
}

Balatest.TestPlay {
    name = 'crazy_diamond_gives_mult_for_single_diamonds_card',
    category = { 'jokers', 'diamond_is_unbreakable', 'crazy_diamond' },
    jokers = { 'j_jojoker_crazy_diamond' },
    execute = function()
        Balatest.play_hand { '2D' }
    end,
    assert = function()
        Balatest.assert_chips(7 * (G.jokers.cards[1].ability.extra.mult + 1), "Crazy Diamond incorrectly gave mult for single diamonds card")
    end
}

Balatest.TestPlay {
    name = 'crazy_diamond_gives_mult_for_each_scored_diamonds_card',
    category = { 'jokers', 'diamond_is_unbreakable', 'crazy_diamond' },
    jokers = { 'j_jojoker_crazy_diamond' },
    execute = function()
        Balatest.play_hand { '2D', '3D', '5D', '7D', '8D' }
    end,
    assert = function()
        Balatest.assert_chips(60 * (G.jokers.cards[1].ability.extra.mult * 5 + 4), "Crazy Diamond incorrectly gave mult for multiple scored diamonds cards")
    end
}

--#endregion
--#region Bad Company

Balatest.TestPlay {
    name = 'bad_company_gives_no_mult_if_deck_size_is_same_as_starting_deck_size',
    category = { 'jokers', 'diamond_is_unbreakable', 'bad_company' },
    jokers = { 'j_jojoker_bad_company' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Bad Company incorrectly gave mult for deck size same as starting deck size")
    end
}

Balatest.TestPlay {
    name = 'bad_company_gives_mult_if_deck_size_exceeds_starting_deck_size',
    category = { 'jokers', 'diamond_is_unbreakable', 'bad_company' },
    jokers = { 'j_jojoker_bad_company' },
    execute = function()
        for i = 1, 2 do
            local copy = copy_card(G.hand.cards[1], nil, nil, G.playing_card)
            copy:add_to_deck()
            G.deck.config.card_limit = G.deck.config.card_limit + 1
            table.insert(G.playing_cards, copy)
            G.deck:emplace(copy)
        end
        Balatest.play_hand { '2D' }
    end,
    assert = function()
        Balatest.assert_chips(7 * (G.jokers.cards[1].ability.extra.mult * 2 + 1), "Bad Company did not give mult when deck size exceeded starting deck size")
    end
}

--#endregion
--#region Cheap Trick

Balatest.TestPlay {
    name = 'cheap_trick_gives_default_xmult_when_no_jokers_destroyed',
    category = { 'jokers', 'diamond_is_unbreakable', 'cheap_trick' },
    jokers = { 'j_jojoker_cheap_trick' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Cheap Trick did not give correct xmult when no jokers were destroyed")
    end
}

Balatest.TestPlay {
    name = 'cheap_trick_gives_xmult_for_each_joker_destroyed',
    category = { 'jokers', 'diamond_is_unbreakable', 'cheap_trick' },
    jokers = { 'j_jojoker_cheap_trick', 'j_jojoker_crazy_diamond' },
    execute = function()
        SMODS.destroy_cards(G.jokers.cards[2])
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(math.floor(7 * G.jokers.cards[1].ability.extra.Xmult), "Cheap Trick did not give correct xmult when a joker was destroyed")
    end
}

--#endregion
--#region Cinderella

Balatest.TestPlay {
    name = 'cinderella_converts_first_scored_card_into_queen_or_king',
    category = { 'jokers', 'diamond_is_unbreakable', 'cinderella' },
    jokers = { 'j_jojoker_cinderella' },
    deck = { cards = {
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        Balatest.play_hand { '5H' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        local queen_or_king_count = 0
        for _, v in pairs(G.deck.cards) do
            if v:get_id() == 12 or v:get_id() == 13 then
                queen_or_king_count = queen_or_king_count + 1
            end
        end
        Balatest.assert_eq(queen_or_king_count, 1, "Cinderella did not convert exactly one scored card into Queen or King")
    end
}

Balatest.TestPlay {
    name = 'cinderella_does_not_convert_first_scored_queen',
    category = { 'jokers', 'diamond_is_unbreakable', 'cinderella' },
    jokers = { 'j_jojoker_cinderella' },
    deck = { cards = {
        { r = 'Q', s = 'S' },
        { r = 'J', s = 'C' },
        { r = '2', s = 'H' } } },
    execute = function()
        Balatest.play_hand { 'QS' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        local queen_or_king_count = 0
        for _, v in pairs(G.deck.cards) do
            if v:get_id() == 12 or v:get_id() == 13 then
                queen_or_king_count = queen_or_king_count + 1
            end
        end
        Balatest.assert_eq(queen_or_king_count, 1, "Cinderella converted cards when only Queens or Kings were scored")
    end
}

Balatest.TestPlay {
    name = 'cinderella_does_not_convert_cards_on_subsequent_hands',
    category = { 'jokers', 'diamond_is_unbreakable', 'cinderella' },
    jokers = { 'j_jojoker_cinderella' },
    deck = { cards = {
        { r = 'Q', s = 'S' },
        { r = 'J', s = 'C' },
        { r = '2', s = 'H' } } },
    execute = function()
        Balatest.play_hand { 'QS' }
        Balatest.play_hand { '2H' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        local queen_or_king_count = 0
        for _, v in pairs(G.deck.cards) do
            if v:get_id() == 12 or v:get_id() == 13 then
                queen_or_king_count = queen_or_king_count + 1
            end
        end
        Balatest.assert_eq(queen_or_king_count, 1, "Cinderella converted cards after first hand was played")
    end
}

--#endregion

--#region Atom Heart Father

Balatest.TestPlay {
    name = 'atom_heart_father_gives_xmult_for_each_seal_in_deck',
    category = { 'jokers', 'diamond_is_unbreakable', 'atom_heart_father' },
    jokers = { 'j_jojoker_atom_heart_father' },
    execute = function()
        G.hand.cards[1].seal = 'Red' -- Manually give non-gold seal to queen to test that gold seal is not given
        Balatest.wait()
    end,
    assert = function()
        local xmult = G.jokers.cards[1].ability.extra.Xmult
        Balatest.assert_eq(xmult, 1 + G.jokers.cards[1].ability.extra.Xmult_mod, "Atom Heart Father did not give correct XMult for each seal in deck")
    end
}

--#endregion

--#region Surface

Balatest.TestPlay {
    name = 'surface_copies_leftmost_compatible_joker',
    category = { 'jokers', 'diamond_is_unbreakable', 'surface', 'voice_of_love' },
    jokers = { 'j_jojoker_voice_of_love', 'j_jojoker_surface' },
    execute = function()
        Balatest.play_hand { '2H' }
    end,
    assert = function()
        local total_joker_mult = (2 * G.jokers.cards[1].ability.extra.mult) + 1 -- Base 1 from pair + (2 jokers * mult mod of copied joker)
        Balatest.assert_chips(7 * total_joker_mult, "Surface did not copy leftmost joker")
    end
}

Balatest.TestPlay {
    name = 'surface_does_not_copy_incompatible_joker',
    category = { 'jokers', 'diamond_is_unbreakable', 'surface', 'yoshikage_kira' },
    jokers = { 'j_jojoker_yoshikage_kira', 'j_jojoker_surface' },
    hands = 1,
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        local hands = G.GAME.current_round.hands_left
        Balatest.assert_eq(hands, 2, "Surface copied leftmost joker even though it was incompatible")
    end
}

Balatest.TestPlay {
    name = 'surface_does_nothing_when_in_first_position',
    category = { 'jokers', 'diamond_is_unbreakable', 'surface', 'voice of _love' },
    jokers = { 'j_jojoker_surface', 'j_jojoker_voice_of_love' },
    execute = function()
        Balatest.play_hand { '2H' }
    end,
    assert = function()
        local total_joker_mult = (1 * G.jokers.cards[2].ability.extra.mult) + 1 -- Base 1 from pair + (2 jokers * mult mod of copied joker)
        Balatest.assert_chips(7 * total_joker_mult, "Surface copied something when it was leftmost joker")
    end
}

--#endregion
--#region Killer Queen

Balatest.TestPlay {
    name = 'killer_queen_does_not_rewind_blind_that_is_not_a_boss',
    category = { 'jokers', 'diamond_is_unbreakable', 'killer_queen' },
    jokers = { 'j_jojoker_killer_queen' },
    blind = 'bl_small',
    execute = function()
        ease_ante(1)
        G.jokers.cards[1].ability.extra.numerator = G.jokers.cards[1].ability.extra.denominator -- Set probability to 100% to ensure that if it procs, it will be detected
        Balatest.next_round()
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.round_resets.ante, 2, "Killer Queen rewound a non-Boss blind")
    end
}
-- The way Balatest invokes blinds prevents boss blinds from being seen as bosses, so no test for rewinding...

--#endregion

--#region Heaven's Door

-- The way Balatest invokes blinds prevents boss blinds from being seen as bosses, so no test for tag generation...

--#endregion

--#region The Lock

Balatest.TestPlay {
    name = 'the_lock_increases_mult_for_any_first_hand',
    category = { 'jokers', 'diamond_is_unbreakable', 'the_lock' },
    jokers = { 'j_jojoker_the_lock' },
    blind = 'bl_small',
    execute = function()
        Balatest.play_hand { '3S', '3H' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.curr_mult, G.jokers.cards[1].ability.extra.mult_gain, "The Lock did not increase mult for the first hand")
    end
}

Balatest.TestPlay {
    name = 'the_lock_increases_mult_for_repeated_most_played_hand',
    category = { 'jokers', 'diamond_is_unbreakable', 'the_lock' },
    jokers = { 'j_jojoker_the_lock' },
    blind = 'bl_small',
    execute = function()
        Balatest.play_hand { '3S', '3H' }
        Balatest.play_hand { '2S', '2H' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.curr_mult, G.jokers.cards[1].ability.extra.mult_gain * 2, "The Lock did not increase mult for the first hand")
    end
}

Balatest.TestPlay {
    name = 'the_lock_resets_mult_when_not_playing_most_played_hand',
    category = { 'jokers', 'diamond_is_unbreakable', 'the_lock' },
    jokers = { 'j_jojoker_the_lock' },
    blind = 'bl_small',
    execute = function()
        Balatest.play_hand { '3S', '3H' }
        Balatest.play_hand { '2S', '2H' }
        Balatest.play_hand { '4S' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.curr_mult, 0, "The Lock did not reset mult when not playing the most played hand")
    end
}

--#endregion

--#region Harvest

Balatest.TestPlay {
    name = 'harvest_gives_money_for_each_spending_threshold_reached',
    category = { 'jokers', 'diamond_is_unbreakable', 'harvest' },
    jokers = { 'j_jojoker_harvest' },
    execute = function()
        Balatest.q(function() G.GAME.jojoker_shop_dollars_spent = 2 * G.jokers.cards[1].ability.extra.spend_per_payout + 1 end)
        Balatest.end_round()
        Balatest.cash_out()
    end,
    assert = function()
        Balatest.assert_dollars(2 * G.jokers.cards[1].ability.extra.money_mod, "Harvest did not give money for each spending threshold reached")
    end
}

Balatest.TestPlay {
    name = 'harvest_gives_nothing_below_the_spending_threshold',
    category = { 'jokers', 'diamond_is_unbreakable', 'harvest' },
    jokers = { 'j_jojoker_harvest' },
    execute = function()
        Balatest.q(function() G.GAME.jojoker_shop_dollars_spent = G.jokers.cards[1].ability.extra.spend_per_payout - 1 end)
        Balatest.end_round()
        Balatest.cash_out()
    end,
    assert = function()
        Balatest.assert_dollars(0, "Harvest gave money below the spending threshold")
    end
}
local harvest_bought_card

Balatest.TestPlay {
    name = 'harvest_tracks_money_spent_buying_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'harvest' },
    jokers = { 'j_jojoker_harvest' },
    dollars = 10,
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.buy(function()
            harvest_bought_card = G.shop_jokers.cards[1]
            return harvest_bought_card
        end)
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.jojoker_shop_dollars_spent, harvest_bought_card.cost, "Harvest did not track money spent buying a card")
    end
}

Balatest.TestPlay {
    name = 'harvest_tracks_money_spent_redeeming_vouchers',
    category = { 'jokers', 'diamond_is_unbreakable', 'harvest' },
    jokers = { 'j_jojoker_harvest' },
    dollars = 10,
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.redeem(function() return G.shop_vouchers.cards[1] end)
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.jojoker_shop_dollars_spent, 10 - G.GAME.dollars, "Harvest did not track money spent redeeming a voucher")
    end
}

Balatest.TestPlay {
    name = 'harvest_tracks_money_spent_opening_boosters',
    category = { 'jokers', 'diamond_is_unbreakable', 'harvest' },
    jokers = { 'j_jojoker_harvest' },
    dollars = 10,
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.open(function() return G.shop_booster.cards[1] end)
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.jojoker_shop_dollars_spent, 10 - G.GAME.dollars, "Harvest did not track money spent opening a booster")
    end
}

Balatest.TestPlay {
    name = 'harvest_does_not_track_money_spent_rerolling',
    category = { 'jokers', 'diamond_is_unbreakable', 'harvest' },
    jokers = { 'j_jojoker_harvest' },
    dollars = 10,
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.q(function() G.FUNCS.reroll_shop() end)
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert(G.GAME.dollars < 10, "Shop was not rerolled")
        Balatest.assert_eq(G.GAME.jojoker_shop_dollars_spent or 0, 0, "Harvest tracked money spent rerolling")
    end
}

Balatest.TestPlay {
    name = 'harvest_pays_for_spending_before_it_was_owned',
    category = { 'jokers', 'diamond_is_unbreakable', 'harvest' },
    dollars = 20,
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        -- Priced at exactly one threshold so the payout is nonzero regardless of the voucher rolled
        Balatest.redeem(function()
            local voucher = G.shop_vouchers.cards[1]
            voucher.cost = G.P_CENTERS.j_jojoker_harvest.config.extra.spend_per_payout
            return voucher
        end)
        Balatest.q(function()
            G.GAME.dollars = 0
            SMODS.add_card { key = 'j_jojoker_harvest' }
        end)
        Balatest.exit_shop()
        Balatest.start_round()
        Balatest.end_round()
        Balatest.cash_out()
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.jojoker_shop_dollars_spent, G.jokers.cards[1].ability.extra.spend_per_payout, "Voucher purchase was not tracked before Harvest was owned")
        Balatest.assert_dollars(G.jokers.cards[1].ability.extra.money_mod, "Harvest did not pay for spending from before it was owned")
    end
}

--#endregion
--#region Echoes Act 3

Balatest.TestPlay {
    name = 'echoes_act_3_destroys_queens_held_in_hand_and_gains_xmult',
    category = { 'jokers', 'diamond_is_unbreakable', 'echoes_act_3' },
    jokers = { 'j_jojoker_echoes_act_3' },
    deck = { cards = {
        { r = 'Q', s = 'H' },
        { r = 'Q', s = 'S' },
        { r = '2', s = 'C' },
        { r = '3', s = 'D' },
        { r = '4', s = 'S' },
        { r = '5', s = 'S' } } },
    execute = function()
        Balatest.play_hand { '2C' }
    end,
    assert = function()
        local echoes = G.jokers.cards[1]
        Balatest.assert_eq(#G.playing_cards, 4, "Echoes Act 3 did not destroy both Queens held in hand")
        Balatest.assert_eq(echoes.ability.extra.Xmult, 1 + 2 * echoes.ability.extra.Xmult_mod, "Echoes Act 3 did not gain Xmult for each destroyed Queen")
        Balatest.assert_chips(7 * echoes.ability.extra.Xmult, "Echoes Act 3 did not apply the gained Xmult to the hand that destroyed the Queens") -- High Card (5) + 2
    end
}

Balatest.TestPlay {
    name = 'echoes_act_3_does_not_destroy_played_queens',
    category = { 'jokers', 'diamond_is_unbreakable', 'echoes_act_3' },
    jokers = { 'j_jojoker_echoes_act_3' },
    deck = { cards = {
        { r = 'Q', s = 'H' },
        { r = '2', s = 'C' },
        { r = '3', s = 'D' } } },
    execute = function()
        Balatest.play_hand { 'QH' }
    end,
    assert = function()
        Balatest.assert_eq(#G.playing_cards, 3, "Echoes Act 3 destroyed a played Queen")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1, "Echoes Act 3 gained Xmult without destroying a Queen")
        Balatest.assert_chips(15, "Echoes Act 3 changed the score without destroying a Queen") -- High Card (5) + Queen (10)
    end
}

Balatest.TestPlay {
    name = 'echoes_act_3_copied_by_surface_only_scales_once',
    category = { 'jokers', 'diamond_is_unbreakable', 'echoes_act_3' },
    jokers = { 'j_jojoker_echoes_act_3', 'j_jojoker_surface' },
    deck = { cards = {
        { r = 'Q', s = 'H' },
        { r = 'Q', s = 'S' },
        { r = '2', s = 'C' },
        { r = '3', s = 'D' } } },
    execute = function()
        Balatest.play_hand { '2C' }
    end,
    assert = function()
        local echoes = G.jokers.cards[1]
        Balatest.assert_eq(echoes.ability.extra.Xmult, 1 + 2 * echoes.ability.extra.Xmult_mod, "Echoes Act 3 scaled more than once when copied by Surface")
        Balatest.assert_chips(7 * echoes.ability.extra.Xmult ^ 2, "Surface did not copy Echoes Act 3's Xmult")
    end
}

--#endregion
--#region Aqua Necklace

Balatest.TestPlay {
    name = 'aqua_necklace_does_not_give_chips_without_flush',
    category = { 'jokers', 'diamond_is_unbreakable', 'aqua_necklace' },
    jokers = { 'j_jojoker_aqua_necklace' },
    execute = function()
        Balatest.play_hand { '2S', '3S', '4S', '5S', '7H' }
    end,
    assert = function()
        Balatest.assert_chips(12, "Aqua Necklace gave chips for a hand without a Flush")
    end
}

Balatest.TestPlay {
    name = 'aqua_necklace_gives_chips_for_flush',
    category = { 'jokers', 'diamond_is_unbreakable', 'aqua_necklace' },
    jokers = { 'j_jojoker_aqua_necklace' },
    execute = function()
        Balatest.play_hand { '2S', '3S', '4S', '5S', '7S' }
    end,
    assert = function()
        Balatest.assert_chips(544, "Aqua Necklace did not give chips for a Flush")
    end
}

Balatest.TestPlay {
    name = 'aqua_necklace_gives_chips_for_straight_flush',
    category = { 'jokers', 'diamond_is_unbreakable', 'aqua_necklace' },
    jokers = { 'j_jojoker_aqua_necklace' },
    execute = function()
        Balatest.play_hand { '2S', '3S', '4S', '5S', '6S' }
    end,
    assert = function()
        Balatest.assert_chips(1600, "Aqua Necklace did not give chips for a hand containing a Flush")
    end
}

--#endregion
--#region Highway Star

Balatest.TestPlay {
    name = 'highway_star_absorbs_extra_chips_and_mult_from_scoring_card',
    category = { 'jokers', 'diamond_is_unbreakable', 'highway_star' },
    jokers = { 'j_jojoker_highway_star' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        local king = find_playing_card('King', 'Spades')
        king.ability.perma_bonus = 20
        king.ability.perma_mult = 3
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        local king = find_playing_card('King', 'Spades')
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 20, "Highway Star did not absorb the scoring card's extra chips")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.mult, 3, "Highway Star did not absorb the scoring card's extra mult")
        Balatest.assert_eq(king.ability.perma_bonus, 0, "Highway Star did not remove the scoring card's extra chips")
        Balatest.assert_eq(king.ability.perma_mult, 0, "Highway Star did not remove the scoring card's extra mult")
    end
}

Balatest.TestPlay {
    name = 'highway_star_scores_absorbed_bonuses_instead_of_the_card',
    category = { 'jokers', 'diamond_is_unbreakable', 'highway_star' },
    jokers = { 'j_jojoker_highway_star' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        local king = find_playing_card('King', 'Spades')
        king.ability.perma_bonus = 20
        king.ability.perma_mult = 3
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        -- High Card (5 + 10 King) + 20 absorbed chips, times (1 + 3 absorbed mult); counted once, not twice
        Balatest.assert_chips(140, "Highway Star did not score the absorbed chips and mult exactly once")
    end
}

Balatest.TestPlay {
    name = 'highway_star_absorbs_from_every_scoring_card',
    category = { 'jokers', 'diamond_is_unbreakable', 'highway_star' },
    jokers = { 'j_jojoker_highway_star' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = 'K', s = 'C' },
        { r = '2', s = 'C' } } },
    execute = function()
        find_playing_card('King', 'Spades').ability.perma_bonus = 10
        find_playing_card('King', 'Clubs').ability.perma_mult = 2
        Balatest.play_hand { 'KS', 'KC' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 10, "Highway Star did not absorb extra chips from the first scoring card")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.mult, 2, "Highway Star did not absorb extra mult from the second scoring card")
    end
}

Balatest.TestPlay {
    name = 'highway_star_does_not_absorb_from_unscored_card',
    category = { 'jokers', 'diamond_is_unbreakable', 'highway_star' },
    jokers = { 'j_jojoker_highway_star' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        find_playing_card('5', 'Hearts').ability.perma_bonus = 20
        Balatest.play_hand { 'KS', '5H' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 0, "Highway Star absorbed extra chips from an unscored card")
        Balatest.assert_eq(find_playing_card('5', 'Hearts').ability.perma_bonus, 20, "Highway Star removed extra chips from an unscored card")
    end
}

Balatest.TestPlay {
    name = 'highway_star_absorbs_chips_the_first_napkin_adds_before_scoring',
    category = { 'jokers', 'diamond_is_unbreakable', 'highway_star' },
    jokers = { 'j_jojoker_the_first_napkin', 'j_jojoker_highway_star' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[2].ability.extra.chips, 13, "Highway Star did not absorb the chips The First Napkin gave the King")
    end
}
--#endregion

--#region Enigma
Balatest.TestPlay {
    name = 'enigma_seals_one_card_when_the_blind_is_beaten',
    category = { 'jokers', 'diamond_is_unbreakable', 'enigma' },
    jokers = { 'j_jojoker_enigma' },
    execute = function()
        Balatest.play_hand { 'AS', 'AH', 'AC', 'AD' }
    end,
    assert = function()
        Balatest.assert_eq(count_sealed_playing_cards(), 1, "Enigma did not seal exactly one card on blind completion")
    end
}

Balatest.TestPlay {
    name = 'enigma_seals_a_card_for_each_blind_beaten',
    category = { 'jokers', 'diamond_is_unbreakable', 'enigma' },
    jokers = { 'j_jojoker_enigma' },
    execute = function()
        Balatest.play_hand { 'AS', 'AH', 'AC', 'AD' }
        Balatest.cash_out()
        Balatest.exit_shop()
        Balatest.start_round()
        Balatest.play_hand { 'AS', 'AH', 'AC', 'AD' }
    end,
    assert = function()
        Balatest.assert_eq(count_sealed_playing_cards(), 2, "Enigma did not seal a card for each blind beaten")
    end
}

Balatest.TestPlay {
    name = 'enigma_only_seals_unsealed_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'enigma' },
    jokers = { 'j_jojoker_enigma' },
    deck = { cards = {
        { r = 'A', s = 'S', g = 'Red' },
        { r = 'A', s = 'H', g = 'Red' },
        { r = 'A', s = 'C', g = 'Red' },
        { r = 'A', s = 'D', g = 'Red' },
        { r = '2', s = 'H' } } },
    execute = function()
        Balatest.play_hand { 'AS', 'AH', 'AC', 'AD' }
    end,
    assert = function()
        Balatest.assert_eq(count_sealed_playing_cards('Red'), 4, "Enigma replaced an existing seal")
        Balatest.assert_eq(count_sealed_playing_cards(), 5, "Enigma did not seal the only unsealed card")
    end
}

Balatest.TestPlay {
    name = 'enigma_does_nothing_when_every_card_is_sealed',
    category = { 'jokers', 'diamond_is_unbreakable', 'enigma' },
    jokers = { 'j_jojoker_enigma' },
    deck = { cards = {
        { r = 'A', s = 'S', g = 'Red' },
        { r = 'A', s = 'H', g = 'Red' },
        { r = 'A', s = 'C', g = 'Red' },
        { r = 'A', s = 'D', g = 'Red' },
        { r = '2', s = 'H', g = 'Red' } } },
    execute = function()
        Balatest.play_hand { 'AS', 'AH', 'AC', 'AD' }
    end,
    assert = function()
        Balatest.assert_eq(count_sealed_playing_cards('Red'), 5, "Enigma changed a seal when every card was already sealed")
    end
}

Balatest.TestPlay {
    name = 'enigma_does_not_seal_before_the_blind_ends',
    category = { 'jokers', 'diamond_is_unbreakable', 'enigma' },
    jokers = { 'j_jojoker_enigma' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'AS', 'AH', 'AC', 'AD' }
    end,
    assert = function()
        Balatest.assert_eq(count_sealed_playing_cards(), 0, "Enigma sealed a card before the blind was beaten")
    end
}
--#endregion

--#region Boy II Man
Balatest.TestPlay {
    name = 'boy_ii_man_debuffs_the_other_joker_on_blind_start',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_aqua_necklace' },
    execute = function()
        keep_blind_unbeaten()
    end,
    assert = function()
        Balatest.assert(G.jokers.cards[2].debuff, "Boy II Man did not debuff the other joker")
        Balatest.assert(not G.jokers.cards[1].debuff, "Boy II Man debuffed itself")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_debuffs_exactly_one_joker',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_aqua_necklace', 'j_jojoker_enigma', 'j_jojoker_the_hand' },
    execute = function()
        keep_blind_unbeaten()
    end,
    assert = function()
        local debuffed = 0
        for _, joker in ipairs(G.jokers.cards) do
            if joker.debuff then debuffed = debuffed + 1 end
        end
        Balatest.assert_eq(debuffed, 1, "Boy II Man did not debuff exactly one joker")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_steals_chips_for_a_common_joker',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_aqua_necklace' },
    execute = function()
        keep_blind_unbeaten()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(extra.chips, extra.chips_per_rarity, "Boy II Man did not steal chips for one rarity level")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_steals_chips_for_a_rare_joker',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_echoes_act_3' },
    execute = function()
        keep_blind_unbeaten()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(extra.chips, 3 * extra.chips_per_rarity, "Boy II Man did not steal chips for three rarity levels")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_steals_chips_for_a_legendary_joker',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_killer_queen' },
    execute = function()
        keep_blind_unbeaten()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(extra.chips, 4 * extra.chips_per_rarity, "Boy II Man did not steal chips for four rarity levels")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_scores_its_stolen_chips',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_highway_star' },
    execute = function()
        Balatest.play_hand { 'AS' }
    end,
    assert = function()
        Balatest.assert_chips(5 + 11 + 2 * G.jokers.cards[1].ability.extra.chips_per_rarity, "Boy II Man did not score chips for an uncommon joker")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_gives_nothing_without_another_joker',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man' },
    execute = function()
        Balatest.play_hand { 'AS' }
    end,
    assert = function()
        Balatest.assert(not G.jokers.cards[1].debuff, "Boy II Man debuffed itself with no other joker")
        Balatest.assert_chips(5 + 11, "Boy II Man gave chips without a joker to steal from")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_restores_the_joker_at_end_of_round',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_aqua_necklace' },
    execute = function()
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert(not G.jokers.cards[2].debuff, "Boy II Man's target stayed debuffed after the round ended")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 0, "Boy II Man kept its stolen chips after the round ended")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_steals_again_each_blind',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_aqua_necklace' },
    execute = function()
        Balatest.next_round()
        keep_blind_unbeaten()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(G.jokers.cards[2].debuff, "Boy II Man did not debuff a joker on the next blind")
        Balatest.assert_eq(extra.chips, extra.chips_per_rarity, "Boy II Man did not steal chips on the next blind")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_restores_the_joker_when_sold',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_aqua_necklace' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.sell(function() return G.jokers.cards[1] end)
    end,
    assert = function()
        Balatest.assert(not G.jokers.cards[1].debuff, "Boy II Man's target stayed debuffed after Boy II Man was sold")
    end
}

Balatest.TestPlay {
    name = 'boy_ii_man_does_not_restore_jokers_debuffed_by_others',
    category = { 'jokers', 'diamond_is_unbreakable', 'boy_ii_man' },
    jokers = { 'j_jojoker_boy_ii_man', 'j_jojoker_aqua_necklace' },
    execute = function()
        Balatest.q(function() SMODS.debuff_card(G.jokers.cards[2], true, 'balatest') end)
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert(G.jokers.cards[2].debuff, "Boy II Man lifted a debuff it did not cause")
    end
}
--#endregion

--#region Echoes Act 1
Balatest.TestPlay {
    name = 'echoes_act_1_retriggers_a_steel_card_held_in_hand',
    category = { 'jokers', 'diamond_is_unbreakable', 'echoes_act_1' },
    jokers = { 'j_jojoker_echoes_act_1' },
    deck = { cards = {
        { r = '2', s = 'S' },
        { r = '3', s = 'H', e = 'm_steel' },
        { r = '5', s = 'C' } } },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(math.floor(7 * 1.5 ^ 2), "Echoes Act 1 did not retrigger the held Steel card") -- High Card (5) + 2
    end
}

Balatest.TestPlay {
    name = 'echoes_act_1_retriggers_every_steel_card_held_in_hand',
    category = { 'jokers', 'diamond_is_unbreakable', 'echoes_act_1' },
    jokers = { 'j_jojoker_echoes_act_1' },
    deck = { cards = {
        { r = '2', s = 'S' },
        { r = '3', s = 'H', e = 'm_steel' },
        { r = '4', s = 'H', e = 'm_steel' },
        { r = '5', s = 'C' } } },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(math.floor(7 * 1.5 ^ 4), "Echoes Act 1 did not retrigger each held Steel card") -- High Card (5) + 2
    end
}

Balatest.TestPlay {
    name = 'echoes_act_1_retriggers_gold_cards_held_at_end_of_round',
    category = { 'jokers', 'diamond_is_unbreakable', 'echoes_act_1' },
    jokers = { 'j_jojoker_echoes_act_1' },
    deck = { cards = {
        { r = '2', s = 'S' },
        { r = '3', s = 'H', e = 'm_gold' },
        { r = '5', s = 'C' } } },
    execute = function()
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_dollars(2 * G.P_CENTERS.m_gold.config.h_dollars, "Echoes Act 1 did not retrigger the held Gold card at end of round")
    end
}

Balatest.TestPlay {
    name = 'echoes_act_1_retriggers_joker_effects_on_held_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'echoes_act_1' },
    jokers = { 'j_jojoker_echoes_act_1', 'j_jojoker_wall_eyes' },
    deck = { cards = {
        { r = '2', s = 'S' },
        { r = '3', s = 'H', e = 'm_stone' },
        { r = '5', s = 'C' } } },
    execute = function()
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_dollars(2 * G.jokers.cards[2].ability.extra.dollars, "Echoes Act 1 did not retrigger Wall Eyes' payout for the held Stone card")
    end
}

Balatest.TestPlay {
    name = 'echoes_act_1_does_not_retrigger_scored_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'echoes_act_1' },
    jokers = { 'j_jojoker_echoes_act_1' },
    deck = { cards = {
        { r = '2', s = 'S' },
        { r = '3', s = 'H' },
        { r = '5', s = 'C' } } },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Echoes Act 1 retriggered a scored card") -- High Card (5) + 2
    end
}
--#endregion

--#region Ratt
Balatest.TestPlay {
    name = 'ratt_melts_each_scored_face_card_down_a_rank',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KS', 'KH' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('King'), 2, "Ratt did not melt both scored Kings")
        Balatest.assert_eq(count_playing_cards('Queen'), 6, "Ratt did not turn the scored Kings into Queens")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1 + 2 * G.jokers.cards[1].ability.extra.Xmult_mod, "Ratt did not gain XMult for each melted card")
    end
}

Balatest.TestPlay {
    name = 'ratt_melts_jacks_into_tens',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'JS' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('10', 'Spades'), 2, "Ratt did not melt the scored Jack into a 10")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1 + 1 * G.jokers.cards[1].ability.extra.Xmult_mod, "Ratt did not gain XMult for the melted Jack")
    end
}

Balatest.TestPlay {
    name = 'ratt_scores_its_gain_from_the_next_hand',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KS', 'KH' }
        Balatest.play_hand { '10S', '10H' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_chips(60 + 72, "Ratt did not score its XMult from the hand after the melt") -- Pair (10 + 20) x 2, then the same x 1.2
    end
}

Balatest.TestPlay {
    name = 'ratt_ignores_number_cards_and_aces',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '10S', '10H', 'AS', 'AH' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('10'), 4, "Ratt melted a 10")
        Balatest.assert_eq(count_playing_cards('Ace'), 4, "Ratt melted an Ace")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1, "Ratt gained XMult without melting a face card")
    end
}

Balatest.TestPlay {
    name = 'ratt_ignores_unscored_face_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S', '2H', 'KS' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('King'), 4, "Ratt melted an unscored King")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1, "Ratt gained XMult from an unscored King")
    end
}

Balatest.TestPlay {
    name = 'ratt_ignores_debuffed_face_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt' },
    execute = function()
        Balatest.q(function() debuff_playing_cards('King', 'Spades') end)
        keep_blind_unbeaten()
        Balatest.play_hand { 'KS' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('King'), 4, "Ratt melted a debuffed King")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1, "Ratt gained XMult from a debuffed King")
    end
}

Balatest.TestPlay {
    name = 'ratt_melts_number_cards_with_paper_moon_king',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt', 'j_jojoker_paper_moon_king' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '5S', '5H' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('4'), 6, "Ratt did not melt number cards counted as face cards")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1 + 2 * G.jokers.cards[1].ability.extra.Xmult_mod, "Ratt did not gain XMult for melted number cards")
    end
}

Balatest.TestPlay {
    name = 'ratt_does_not_melt_twos_with_paper_moon_king',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt', 'j_jojoker_paper_moon_king' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S', '2H' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('2'), 4, "Ratt melted a 2")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1, "Ratt gained XMult from a 2")
    end
}

Balatest.TestPlay {
    name = 'ratt_does_not_melt_stone_cards_with_paper_moon_king',
    category = { 'jokers', 'diamond_is_unbreakable', 'ratt' },
    jokers = { 'j_jojoker_ratt', 'j_jojoker_paper_moon_king' },
    deck = { cards = {
        { r = 'K', s = 'C', e = 'm_stone' }, { r = '2', s = 'D' }, { r = '2', s = 'D' } } },
    hand_size = 3,
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KC' }
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(count_playing_cards('King'), 1, "Ratt melted a Stone card")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1, "Ratt gained XMult from a Stone card")
    end
}
--#endregion

--#region Stray Cat
Balatest.TestPlay {
    name = 'stray_cat_gains_and_gives_xmult_for_each_scored_red_card',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KH', 'KD' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(extra.Xmult, 1 + extra.Xmult_mod + extra.Xmult_mod, "Stray Cat did not gain XMult for each scored red card")
        Balatest.assert_chips(63, "Stray Cat did not score its XMult") -- Pair (10 + 20) x 2 x 1.06, floored
    end
}

Balatest.TestPlay {
    name = 'stray_cat_falls_asleep_when_a_spade_scores',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KH', 'KS' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(extra.asleep, "Stray Cat did not fall asleep")
        Balatest.assert_eq(extra.Xmult, 1 + extra.Xmult_mod, "Stray Cat did not gain XMult from the red card scored alongside a Spade")
        Balatest.assert_chips(60, "Stray Cat gave XMult while asleep")
    end
}

Balatest.TestPlay {
    name = 'stray_cat_falls_asleep_when_a_club_scores',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KC' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(extra.asleep, "Stray Cat did not fall asleep")
    end
}

Balatest.TestPlay {
    name = 'stray_cat_stays_asleep_but_keeps_growing_for_the_rest_of_the_blind',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KH', 'KS' }
        Balatest.play_hand { 'QH', 'QD' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(extra.asleep, "Stray Cat woke up before the next blind")
        Balatest.assert_eq(extra.Xmult, 1 + extra.Xmult_mod + extra.Xmult_mod + extra.Xmult_mod, "Stray Cat did not gain XMult while asleep")
        Balatest.assert_chips(120, "Stray Cat gave XMult while asleep")
    end
}

Balatest.TestPlay {
    name = 'stray_cat_wakes_up_on_the_next_blind_with_its_xmult',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    execute = function()
        Balatest.play_hand { 'KH', 'KS' }
        Balatest.next_round()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KH', 'KD' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(not extra.asleep, "Stray Cat did not wake up on the next blind")
        Balatest.assert_eq(extra.Xmult, 1 + extra.Xmult_mod + extra.Xmult_mod + extra.Xmult_mod, "Stray Cat lost its XMult by sleeping")
        Balatest.assert_chips(65, "Stray Cat did not score its XMult after waking up") -- Pair (10 + 20) x 2 x 1.09, floored
    end
}

Balatest.TestPlay {
    name = 'stray_cat_ignores_unscored_black_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KH', 'KD', '2S' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(not extra.asleep, "Stray Cat fell asleep to an unscored Spade")
    end
}

Balatest.TestPlay {
    name = 'stray_cat_ignores_debuffed_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    execute = function()
        Balatest.q(function() debuff_playing_cards('King') end)
        keep_blind_unbeaten()
        Balatest.play_hand { 'KH', 'KS' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(not extra.asleep, "Stray Cat fell asleep to a debuffed Spade")
        Balatest.assert_eq(extra.Xmult, 1, "Stray Cat gained XMult from a debuffed Heart")
    end
}

Balatest.TestPlay {
    name = 'stray_cat_counts_wild_cards_as_red',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    deck = { cards = {
        { r = 'K', s = 'S', e = 'm_wild' }, { r = '2', s = 'D' }, { r = '2', s = 'D' } } },
    hand_size = 3,
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KS' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(not extra.asleep, "Stray Cat fell asleep to a Wild Card")
        Balatest.assert_eq(extra.Xmult, 1 + extra.Xmult_mod, "Stray Cat did not gain XMult from a Wild Card")
    end
}

Balatest.TestPlay {
    name = 'stray_cat_ignores_stone_cards',
    category = { 'jokers', 'diamond_is_unbreakable', 'stray_cat' },
    jokers = { 'j_jojoker_stray_cat' },
    deck = { cards = {
        { r = 'K', s = 'S', e = 'm_stone' }, { r = '2', s = 'D' }, { r = '2', s = 'D' } } },
    hand_size = 3,
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { 'KS' }
        Balatest.wait()
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert(not extra.asleep, "Stray Cat fell asleep to a Stone card")
        Balatest.assert_eq(extra.Xmult, 1, "Stray Cat gained XMult from a Stone card")
    end
}
--#endregion
