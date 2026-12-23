--#region Magician's Red

Balatest.TestPlay {
    name = 'magician_red_gives_no_money_when_score_does_not_catch_fire',
    category = { 'jokers', 'stardust_crusaders', 'magician_red' },
    jokers = { 'j_jojoker_magician_red' },
    execute = function()
        Balatest.play_hand { '4S', '4C', '4H', '5H', '5C' }
    end,
    assert = function()
        Balatest.assert_dollars(0, "Magician's Red incorrectly gave money when score did not catch fire")
    end
}

Balatest.TestPlay {
    name = 'magician_red_gives_correct_money_when_score_catches_fire',
    category = { 'jokers', 'stardust_crusaders', 'magician_red' },
    jokers = { 'j_jojoker_magician_red' },
    execute = function()
        Balatest.play_hand { '4S', '5S', '6S', '7S', '8S' }
    end,
    assert = function()
        Balatest.assert_dollars(5, "Magician's Red did not give expected money when score caught fire")
    end
}

--#endregion
--#region Yellow Temperance

Balatest.TestPlay {
    name = 'yellow_temperance_retriggers_scored_face_cards',
    category = { 'jokers', 'stardust_crusaders', 'yellow_temperance' },
    jokers = { 'j_jojoker_yellow_temperance' },
    execute = function()
        Balatest.play_hand { 'KS', 'KC' }
    end,
    assert = function()
        Balatest.assert_chips(100, "Yellow Temperance did not retrigger scored face cards")
    end
}

Balatest.TestPlay {
    name = 'yellow_temperance_does_not_retrigger_unscored_face_cards',
    category = { 'jokers', 'stardust_crusaders', 'yellow_temperance' },
    jokers = { 'j_jojoker_yellow_temperance' },
    execute = function()
        Balatest.play_hand { 'AS', 'KC' }
    end,
    assert = function()
        Balatest.assert_chips(16, "Yellow Temperance retrigger unscored face cards")
    end
}

Balatest.TestPlay {
    name = 'yellow_temperance_does_not_retrigger_non_face_cards',
    category = { 'jokers', 'stardust_crusaders', 'yellow_temperance' },
    jokers = { 'j_jojoker_yellow_temperance' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Yellow Temperance retriggered scored non-face cards")
    end
}

--#endregion
--#region Star Platinum

Balatest.TestPlay {
    name = 'star_platinum_gives_one_extra_hand_when_triggered',
    category = { 'jokers', 'stardust_crusaders', 'star_platinum' },
    jokers = { 'j_jojoker_star_platinum' },
    hands = 3,
    execute = function()
        G.jokers.cards[1].ability.extra.denominator = G.jokers.cards[1].ability.extra.numerator
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.current_round.hands_left, 3, "Star Platinum did not give a hand when triggering")
    end
}

--#endregion
--#region Wheel of Fortune

Balatest.TestPlay {
    name = 'wheel_of_fortune_guarantees_tarot_effect',
    category = { 'jokers', 'stardust_crusaders', 'wheel_of_fortune' },
    jokers = { 'j_jojoker_wheel_of_fortune' },
    consumeables = { 'c_wheel_of_fortune' },
    execute = function()
        Balatest.use(G.consumeables.cards[1])
    end,
    assert = function()
        local has_edition = G.jokers.cards[1].edition.key ~= nil -- Could be multiple effects
        Balatest.assert(has_edition, "Wheel of Fortune did not guarantee tarot effect")
    end
}

--#endregion
--#region The Lovers

Balatest.TestPlay {
    name = 'the_lovers_increases_multiplier_of_scored_heart_cards',
    category = { 'jokers', 'stardust_crusaders', 'the_lovers' },
    jokers = { 'j_jojoker_the_lovers' },
    deck = { cards = {
        { r = 'Q', s = 'H' },
        { r = 'Q', s = 'H' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        Balatest.play_hand { 'QH', 'QH', '5H' } -- Play all and check the deck afterward
        Balatest.end_round() -- Get all cards back into the deck for comparision
            
    end,
    assert = function()
        local firstQueenPermaMult = G.deck.cards[1].ability.perma_mult
        local secondQueenPermaMult = G.deck.cards[2].ability.perma_mult
        local fivePermaMult = G.deck.cards[3].ability.perma_mult
        Balatest.assert_eq(firstQueenPermaMult, 3, "The Lovers did not permanently increase mult of first scored heart.")
        Balatest.assert_eq(secondQueenPermaMult, 3, "The Lovers did not permanently increase mult of second scored heart.")
        Balatest.assert_eq(fivePermaMult, 0, "The Lovers incorrectly increased mult of non-scored heart card.")
    end
}

Balatest.TestPlay {
    name = 'the_lovers_further_increases_multiplier_of_already_increased_heart_cards',
    category = { 'jokers', 'stardust_crusaders', 'the_lovers' },
    jokers = { 'j_jojoker_the_lovers' },
    deck = { cards = {
        { r = 'Q', s = 'H' },
        { r = 'Q', s = 'H' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        Balatest.play_hand { 'QH', 'QH', '5H' } -- Play all and check the deck afterward
        Balatest.next_round()
        Balatest.play_hand { 'QH', 'QH', '5H' } -- Play all and check the deck afterward
        Balatest.end_round() -- Get all cards back into the deck for comparision
    end,
    assert = function()
        local firstQueenPermaMult = G.deck.cards[1].ability.perma_mult
        local secondQueenPermaMult = G.deck.cards[2].ability.perma_mult
        local fivePermaMult = G.deck.cards[3].ability.perma_mult
        Balatest.assert_eq(firstQueenPermaMult, 6, "The Lovers did not permanently increase mult of first scored heart.")
        Balatest.assert_eq(secondQueenPermaMult, 6, "The Lovers did not permanently increase mult of second scored heart.")
        Balatest.assert_eq(fivePermaMult, 0, "The Lovers incorrectly increased mult of non-scored heart card.")
    end
}

Balatest.TestPlay {
    name = 'the_lovers_does_not_increase_multiplier_of_non_heart_cards',
    category = { 'jokers', 'stardust_crusaders', 'the_lovers' },
    jokers = { 'j_jojoker_the_lovers' },
    deck = { cards = {
        { r = 'Q', s = 'C' },
        { r = 'Q', s = 'C' },
        { r = '5', s = 'C' },
        { r = '2', s = 'C' } } },
    execute = function()
        Balatest.play_hand { 'QC', 'QC', '5C' } -- Play all and check the deck afterward
        Balatest.end_round() -- Get all cards back into the deck for comparision
    end,
    assert = function()
        local firstQueenPermaMult = G.deck.cards[1].ability.perma_mult
        local secondQueenPermaMult = G.deck.cards[2].ability.perma_mult
        local fivePermaMult = G.deck.cards[3].ability.perma_mult
        Balatest.assert_eq(firstQueenPermaMult, 0, "The Lovers incorrectly increased mult of first non-heart card.")
        Balatest.assert_eq(secondQueenPermaMult, 0, "The Lovers incorrectly increased mult of second non-heart card.")
        Balatest.assert_eq(fivePermaMult, 0, "The Lovers incorrectly increased mult of third non-heart card.")
    end
}

--#endregion
--#region Anubis

Balatest.TestPlay {
    name = 'anubis_does_not_give_chips_when_no_jokers_sold',
    category = { 'jokers', 'stardust_crusaders', 'anubis' },
    jokers = { 'j_jojoker_anubis' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Anubis incorrectly gave extra chips when no jokers were sold")
    end
}

Balatest.TestPlay {
    name = 'anubis_gives_additional_chips_when_a_joker_is_sold',
    category = { 'jokers', 'stardust_crusaders', 'anubis' },
    jokers = { 'j_jojoker_anubis', 'j_jojoker_old_joseph_joestar' },
    execute = function()
        Balatest.sell(function() return G.jokers.cards[2] end)
        G.jokers.cards[1].ability.extra.chips = G.jokers.cards[1].ability.extra.chips_mod -- Set chips to gain for easier assertion; Balatest sell does not proc selling_card context
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7 + G.jokers.cards[1].ability.extra.chips, "Anubis did not give extra chips when a joker was sold")
        Balatest.assert_neq(7, "Anubis did not give extra chips when a joker was sold")
    end
}

--#endregion
--#region Sethan

Balatest.TestPlay {
    name = 'sethan_reduces_level_of_played_hand_to_1_and_gains_xmult_for_each_level_drained',
    category = { 'jokers', 'stardust_crusaders', 'sethan' },
    jokers = { 'j_jojoker_sethan' },
    consumeables = { 'c_pluto', 'c_pluto' },
    execute = function()
        Balatest.use(G.consumeables.cards[1])
        Balatest.use(G.consumeables.cards[2])
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        local highCardLevel = G.GAME.hands["High Card"].level
        local expectedXmult = G.jokers.cards[1].ability.extra.Xmult_mod * 2 + 1
        Balatest.assert_eq(highCardLevel, 1, "Sethan did not reduce the level of the played hand to 1")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, expectedXmult, "Sethan did not gain expected xmult for each level drained")
    end
}

--#endregion
--#region The World

Balatest.TestPlay {
    name = 'the_world_gives_1x_mult_by_default',
    category = { 'jokers', 'stardust_crusaders', 'the_world' },
    jokers = { 'j_jojoker_the_world' },
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1, "The World does not start with 1x mult")
    end
}

Balatest.TestPlay {
    name = 'the_world_gives_xmult_boost_once_with_duplicate_tarots_played',
    category = { 'jokers', 'stardust_crusaders', 'the_world' },
    jokers = { 'j_jojoker_the_world' },
    consumeables = { 'c_strength', 'c_strength' },
    execute = function()
        Balatest.use(G.consumeables.cards[1])
        Balatest.use(G.consumeables.cards[2])
    end,
    assert = function()
        local expectedXmult = G.jokers.cards[1].ability.extra.Xmult_mod * 1 + 1
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, expectedXmult, "The World did not give expected xmult for duplicate tarot cards")
    end
}

Balatest.TestPlay {
    name = 'the_world_gives_xmult_boost_for_each_unique_played_tarot',
    category = { 'jokers', 'stardust_crusaders', 'the_world' },
    jokers = { 'j_jojoker_the_world' },
    consumeables = { 'c_strength', 'c_chariot' },
    execute = function()
        Balatest.use(G.consumeables.cards[1])
        Balatest.use(G.consumeables.cards[2])
    end,
    assert = function()
        local expectedXmult = G.jokers.cards[1].ability.extra.Xmult_mod * 2 + 1
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, expectedXmult, "The World did not give expected xmult for unique tarot cards")
    end
}

--#endregion
--#region Death Thirteen

Balatest.TestPlay {
    name = 'death_thirteen_mult_does_not_increase_when_in_slot_1',
    category = { 'jokers', 'stardust_crusaders', 'death_thirteen' },
    jokers = { 'j_jojoker_death_thirteen' },
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.mult, 1, "Death Thirteen mult increased when in slot 1")
    end
}

Balatest.TestPlay {
    name = 'death_thirteen_mult_increases_by_2x_sell_value_of_left_joker',
    category = { 'jokers', 'stardust_crusaders', 'death_thirteen' },
    jokers = { 'j_jojoker_sex_pistols', 'j_jojoker_death_thirteen' },
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        local expected_mult = 1 + 2 * 2  -- sex_pistols sell_cost = floor(5/2) = 2
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.mult, expected_mult, "Death Thirteen mult did not increase by 2x sell value of left joker")
        Balatest.assert_eq(#G.jokers.cards, 1, "Death Thirteen did not destroy the left joker")
    end
}

--#endregion

--#region Tenore Sax

local tenore_sax_original_hand = {}

Balatest.TestPlay {
    name = 'tenore_sax_shuffles_unplayed_cards_back_into_deck',
    category = { 'jokers', 'stardust_crusaders', 'tenore_sax' },
    jokers = { 'j_jojoker_tenore_sax' },
    hand_size = 10,
    execute = function()
        tenore_sax_original_hand = table.shallow_copy(G.hand.cards)
        local first_card_rank = shorthand_rank_string_from_id(tenore_sax_original_hand[1]:get_id())
        local first_card_suit = tenore_sax_original_hand[1].base.suit:sub(1, 1) -- Strip full suit name to just first char
        Balatest.play_hand { first_card_rank..first_card_suit }
        Balatest.wait_for_input(G.STATES.SELECTING_HAND)
    end,
    assert = function()
        local new_hand = table.shallow_copy(G.hand.cards)
        local are_hands_the_same = true
        for i = 1, #G.hand.cards do
            if (new_hand[i]:get_id() ~= tenore_sax_original_hand[i]:get_id()) or (new_hand[i].base.suit ~= tenore_sax_original_hand[i].base.suit) then
                are_hands_the_same = false
                break
            end
        end

        Balatest.assert_eq(are_hands_the_same, false, "Tenore Sax did not shuffle unplayed cards back into the deck")
    end
}

Balatest.TestPlay {
    name = 'tenore_sax_removes_shuffled_cards_from_the_hand',
    category = { 'jokers', 'stardust_crusaders', 'tenore_sax' },
    jokers = { 'j_jojoker_tenore_sax' },
    deck = { cards = { { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' }, { r = '2', s = 'S' } } },
    hand_size = 2,
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(#G.hand.cards + #G.deck.cards, 3, "Tenore Sax left a shuffled card listed in both the hand and the deck")
    end
}

--#endregion

--#region Khnum

Balatest.TestPlay {
    name = 'khnum_copies_rightmost_compatible_joker',
    category = { 'jokers', 'stardust_crusaders', 'khnum', 'voice_of_love' },
    jokers = { 'j_jojoker_khnum', 'j_jojoker_voice_of_love' },
    execute = function()
        Balatest.play_hand { '2H' }
    end,
    assert = function()
        local total_joker_mult = (2 * G.jokers.cards[2].ability.extra.mult) + 1 -- Base 1 from pair + (2 jokers * mult mod of copied joker)
        Balatest.assert_chips(7 * total_joker_mult, "khnum did not copy rightmost joker")
    end
}

Balatest.TestPlay {
    name = 'khnum_does_not_copy_incompatible_joker',
    category = { 'jokers', 'stardust_crusaders', 'khnum', 'yoshikage_kira' },
    jokers = { 'j_jojoker_khnum', 'j_jojoker_yoshikage_kira' },
    hands = 1,
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        local hands = G.GAME.current_round.hands_left
        Balatest.assert_eq(hands, 2, "khnum copied rightmost joker even though it was incompatible")
    end
}

Balatest.TestPlay {
    name = 'khnum_does_nothing_when_in_last_position',
    category = { 'jokers', 'stardust_crusaders', 'khnum', 'voice of _love' },
    jokers = { 'j_jojoker_voice_of_love', 'j_jojoker_khnum' },
    execute = function()
        Balatest.play_hand { '2H' }
    end,
    assert = function()
        local total_joker_mult = (1 * G.jokers.cards[1].ability.extra.mult) + 1 -- Base 1 from pair + (2 jokers * mult mod of copied joker)
        Balatest.assert_chips(7 * total_joker_mult, "khnum copied something when it was rightmost joker")
    end
}

--#endregion
--#region Hierophant Green

Balatest.TestPlay {
    name = 'hierophant_green_does_not_give_mult_when_exceeding_rank_diff',
    category = { 'jokers', 'stardust_crusaders', 'hierophant_green' },
    jokers = { 'j_jojoker_hierophant_green' },
    execute = function()
        Balatest.play_hand { '2H', '3H', '4H', '5H', '6H' }
    end,
    assert = function()
        Balatest.assert_chips(960, "Hierophant Green gave mult when it should not have")
    end
}

Balatest.TestPlay {
    name = 'hierophant_green_does_not_give_mult_when_single_card',
    category = { 'jokers', 'stardust_crusaders', 'hierophant_green' },
    jokers = { 'j_jojoker_hierophant_green' },
    execute = function()
        Balatest.play_hand { '2H' }
    end,
    assert = function()
        Balatest.assert_chips(7, "Hierophant Green gave mult for single card")
    end
}

Balatest.TestPlay {
    name = 'hierophant_green_gives_mult_for_pair',
    category = { 'jokers', 'stardust_crusaders', 'hierophant_green' },
    jokers = { 'j_jojoker_hierophant_green' },
    execute = function()
        Balatest.play_hand { '2H', '2C' }
    end,
    assert = function()
        Balatest.assert_chips(238, "Hierophant Green did not give mult for pair")
    end
}

Balatest.TestPlay {
    name = 'hierophant_green_gives_mult_for_cards_within_threshold',
    category = { 'jokers', 'stardust_crusaders', 'hierophant_green' },
    jokers = { 'j_jojoker_hierophant_green' },
    execute = function()
        Balatest.play_hand { '2H', '2C', '4H', '4C', '4S' }
    end,
    assert = function()
        Balatest.assert_chips(1064, "Hierophant Green did not give mult for full house within threshold")
    end
}

Balatest.TestPlay {
    name = 'hierophant_green_gives_mult_for_cards_across_two_and_ace_gap',
    category = { 'jokers', 'stardust_crusaders', 'hierophant_green' },
    jokers = { 'j_jojoker_hierophant_green' },
    execute = function()
        Balatest.play_hand { '2H', '2C', 'AH', 'AC' }
    end,
    assert = function()
        Balatest.assert_chips(782, "Hierophant Green did not give mult for cards within threshold with ace gap")
    end
}

--#endregion

--#region The Fool

Balatest.TestPlay {
    name = 'the_fool_transforms_on_blind_start',
    category = { 'jokers', 'stardust_crusaders', 'the_fool' },
    jokers = { 'j_jojoker_the_fool' },
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        local is_the_fool = G.jokers.cards[1].config.center == G.P_CENTERS['j_jojoker_the_fool']
        Balatest.assert_eq(is_the_fool, false, "The Fool did not transform on blind start")
    end
}

Balatest.TestPlay {
    name = 'the_fool_reverts_when_entering_the_shop',
    category = { 'jokers', 'stardust_crusaders', 'the_fool' },
    jokers = { 'j_jojoker_the_fool' },
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
    end,
    assert = function()
        local is_the_fool = G.jokers.cards[1].config.center == G.P_CENTERS['j_jojoker_the_fool']
        Balatest.assert_eq(is_the_fool, true, "The Fool did not revert when entering the shop")
    end
}

Balatest.TestPlay {
    name = 'the_fool_transformation_pool_excludes_copy_and_evolved_jokers',
    category = { 'jokers', 'stardust_crusaders', 'the_fool' },
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        local excluded = {
            ['j_jojoker_khnum'] = true,
            ['j_jojoker_surface'] = true,
            ['j_jojoker_the_fool'] = true,
            ['j_jojoker_kars_stopped_thinking'] = true,
            ['j_jojoker_stroheim_german_engineering'] = true,
        }
        for i = 1, 50 do
            local key = get_random_joker_key('balatest_the_fool_' .. i)
            Balatest.assert(key ~= nil, "get_random_joker_key returned nil")
            Balatest.assert(not excluded[key], "get_random_joker_key returned banned key " .. tostring(key))
        end
    end
}

--#endregion
--#region Thoth

Balatest.TestPlay {
    name = 'thoth_prerolls_contents_of_shop_booster_packs',
    category = { 'jokers', 'stardust_crusaders', 'thoth' },
    jokers = { 'j_jojoker_thoth' },
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
    end,
    assert = function()
        Balatest.assert(#G.shop_booster.cards > 0, "Shop had no booster packs to preroll")
        for _, booster in ipairs(G.shop_booster.cards) do
            Balatest.assert_eq(#(booster.ability.thoth_contents or {}), thoth_booster_size(booster), "Thoth did not preroll every card in "..booster.config.center.key)
        end
    end
}

Balatest.TestPlay {
    name = 'thoth_does_not_preroll_booster_packs_when_not_owned',
    category = { 'jokers', 'stardust_crusaders', 'thoth' },
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
    end,
    assert = function()
        for _, booster in ipairs(G.shop_booster.cards) do
            Balatest.assert_eq(booster.ability.thoth_contents, nil, "Booster pack was prerolled without Thoth")
        end
    end
}

Balatest.TestPlay {
    name = 'thoth_prerolls_booster_packs_when_bought_mid_shop',
    category = { 'jokers', 'stardust_crusaders', 'thoth' },
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.q(function() SMODS.add_card({ key = 'j_jojoker_thoth' }) end)
    end,
    assert = function()
        for _, booster in ipairs(G.shop_booster.cards) do
            Balatest.assert_eq(#(booster.ability.thoth_contents or {}), thoth_booster_size(booster), "Thoth did not preroll booster packs already in the shop")
        end
    end
}
local thoth_previewed_keys = {}

Balatest.TestPlay {
    name = 'thoth_opened_booster_pack_matches_preview',
    category = { 'jokers', 'stardust_crusaders', 'thoth' },
    jokers = { 'j_jojoker_thoth' },
    dollars = 20,
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.q(function()
            thoth_show_booster_preview(G.shop_booster.cards[1])
            thoth_previewed_keys = {}
            for i, card in ipairs(G.thoth_booster_preview.cards) do thoth_previewed_keys[i] = card.config.center_key..(card.config.card_key or '') end
        end)
        Balatest.open(function() return G.shop_booster.cards[1] end)
        Balatest.wait(3)
    end,
    assert = function()
        Balatest.assert(#thoth_previewed_keys > 0, "Thoth did not show a preview for the hovered booster pack")
        Balatest.assert_eq(#G.pack_cards.cards, #thoth_previewed_keys, "Opened booster pack had a different number of cards than previewed")
        for i, card in ipairs(G.pack_cards.cards) do
            Balatest.assert_eq(card.config.center_key..(card.config.card_key or ''), thoth_previewed_keys[i], "Opened booster pack card "..i.." did not match the preview")
        end
    end
}

Balatest.TestPlay {
    name = 'thoth_prerolled_contents_survive_reload',
    category = { 'jokers', 'stardust_crusaders', 'thoth' },
    jokers = { 'j_jojoker_thoth' },
    dollars = 20,
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.q(function()
            thoth_previewed_keys = {}
            for i, saved in ipairs(G.shop_booster.cards[1].ability.thoth_contents) do thoth_previewed_keys[i] = saved.save_fields.center..(saved.save_fields.card or '') end
        end)
        Balatest.reload()
        Balatest.open(function() return G.shop_booster.cards[1] end)
        Balatest.wait(3)
    end,
    assert = function()
        Balatest.assert_eq(#G.pack_cards.cards, #thoth_previewed_keys, "Opened booster pack had a different number of cards than prerolled before reload")
        for i, card in ipairs(G.pack_cards.cards) do
            Balatest.assert_eq(card.config.center_key..(card.config.card_key or ''), thoth_previewed_keys[i], "Opened booster pack card "..i.." did not match the prerolled card after reload")
        end
    end
}

Balatest.TestPlay {
    name = 'thoth_preview_hides_when_hover_stops',
    category = { 'jokers', 'stardust_crusaders', 'thoth' },
    jokers = { 'j_jojoker_thoth' },
    execute = function()
        Balatest.end_round()
        Balatest.cash_out()
        Balatest.q(function()
            thoth_show_booster_preview(G.shop_booster.cards[1])
            G.shop_booster.cards[1]:stop_hover()
        end)
    end,
    assert = function()
        Balatest.assert_eq(G.thoth_booster_preview, nil, "Thoth preview stayed visible after hover stopped")
    end
}

--#endregion

--#region The Sun

Balatest.TestPlay {
    name = 'the_sun_gives_chips_for_pair',
    category = { 'jokers', 'stardust_crusaders', 'the_sun' },
    jokers = { 'j_jojoker_the_sun' },
    execute = function()
        Balatest.play_hand { '2S', '2C' }
    end,
    assert = function()
        Balatest.assert_chips(188, "The Sun did not give chips for scored Pair")
    end
}

Balatest.TestPlay {
    name = 'the_sun_does_not_give_chips_for_non_pair',
    category = { 'jokers', 'stardust_crusaders', 'the_sun' },
    jokers = { 'j_jojoker_the_sun' },
    execute = function()
        Balatest.play_hand { '2S', '2C', '2H' }
    end,
    assert = function()
        Balatest.assert_chips(108, "The Sun gave chips for hand containing Pair")
    end
}

--#endregion

--#region Hermit Purple

Balatest.TestPlay {
    name = 'hermit_purple_does_not_level_down_hand_below_one',
    category = { 'jokers', 'stardust_crusaders', 'hermit_purple' },
    jokers = { 'j_jojoker_hermit_purple' },
    execute = function()
        G.jokers.cards[1].ability.extra.chosen_hand_type = "Two Pair"
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        local two_pair_hand_level = G.GAME.hands["Two Pair"].level
        Balatest.assert_eq(two_pair_hand_level, 1, "Two Pair hand wasn't level 1")
    end
}

Balatest.TestPlay {
    name = 'hermit_purple_levels_up_hand_when_correct_hand_played',
    category = { 'jokers', 'stardust_crusaders', 'hermit_purple' },
    jokers = { 'j_jojoker_hermit_purple' },
    execute = function()
        G.jokers.cards[1].ability.extra.chosen_hand_type = "Two Pair"
        Balatest.play_hand { '2S', '2C', '7H', '7D' }
    end,
    assert = function()
        local two_pair_hand_level = G.GAME.hands["Two Pair"].level
        Balatest.assert_eq(two_pair_hand_level, 1 + G.jokers.cards[1].ability.extra.level_change_up, "Hermit Purple didn't level up 2 pair hand after it was played")
    end
}

Balatest.TestPlay {
    name = 'hermit_purple_levels_up_hand_multiple_times_per_blind',
    category = { 'jokers', 'stardust_crusaders', 'hermit_purple' },
    jokers = { 'j_jojoker_hermit_purple' },
    execute = function()
        G.jokers.cards[1].ability.extra.chosen_hand_type = "High Card"
        Balatest.play_hand { '2S' }
        Balatest.play_hand { '2D' }
    end,
    assert = function()
        local two_pair_hand_level = G.GAME.hands["High Card"].level
        Balatest.assert_eq(two_pair_hand_level, 1 + 2 * G.jokers.cards[1].ability.extra.level_change_up, "Hermit Purple didn't level up two pair hand to level 3, after it was played twice")
    end
}

Balatest.TestPlay {
    name = 'hermit_purple_does_not_level_up_two_pair_contained_in_full_house',
    category = { 'jokers', 'stardust_crusaders', 'hermit_purple' },
    jokers = { 'j_jojoker_hermit_purple' },
    execute = function()
        G.jokers.cards[1].ability.extra.chosen_hand_type = "Two Pair"
        G.jokers.cards[1].ability.extra.jokerdisplay_hand_type = "Two Pair" -- Purely for viewer sanity; this does not matter for the test
        Balatest.play_hand { '2S', '2C', '7H', '7D', '7S' }
    end,
    assert = function()
        local two_pair_hand_level = G.GAME.hands["Two Pair"].level
        Balatest.assert_eq(two_pair_hand_level, 1, "Hermit Purple leveled up Two Pair hand when Full House was played, but should not have")
    end
}

Balatest.TestPlay {
    name = 'hermit_purple_levels_down_chosen_hand_if_different_hand_played',
    category = { 'jokers', 'stardust_crusaders', 'hermit_purple' },
    jokers = { 'j_jojoker_hermit_purple' },
    execute = function()
        G.GAME.hands["Two Pair"].level = 5
        G.jokers.cards[1].ability.extra.chosen_hand_type = "Two Pair"
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        local two_pair_hand_level = G.GAME.hands["Two Pair"].level
        Balatest.assert_eq(two_pair_hand_level, 5 - G.jokers.cards[1].ability.extra.level_change_down, "Hermit Purple did not level down Two Pair hand when different hand was played")
    end
}

--#endregion--#region Atum

Balatest.TestPlay {
    name = 'atum_gives_seal_to_scored_card_without_seal',
    category = { 'jokers', 'stardust_crusaders', 'atum' },
    jokers = { 'j_jojoker_atum' },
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
        Balatest.assert(G.deck.cards[1].seal ~= nil, "Atum didn't give a seal to scored card with no seal")
    end
}

Balatest.TestPlay {
    name = 'atum_gives_seal_to_multiple_scored_cards_without_seal',
    category = { 'jokers', 'stardust_crusaders', 'atum' },
    jokers = { 'j_jojoker_atum' },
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
        Balatest.assert(G.deck.cards[1].seal ~= nil, "Atum didn't give a seal to scored card with no seal")
        Balatest.assert(G.deck.cards[2].seal ~= nil, "Atum didn't give a seal to scored card with no seal")
    end
}

Balatest.TestPlay {
    name = 'atum_does_not_replace_existing_seal',
    category = { 'jokers', 'stardust_crusaders', 'atum' },
    jokers = { 'j_jojoker_atum' },
    deck = { cards = {
        { r = 'Q', s = 'S' },
        { r = 'Q', s = 'C' },
        { r = '5', s = 'H' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = 1
        G.jokers.cards[1].ability.extra.denominator = 1
        G.hand.cards[1].seal = 'Red'
        Balatest.play_hand { 'QS' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        Balatest.assert_eq(G.deck.cards[1].seal, 'Red', "Atum replaced the existing seal on a scored card")
    end
}

Balatest.TestPlay {
    name = 'atum_does_not_give_seal_to_unscored_card',
    category = { 'jokers', 'stardust_crusaders', 'atum' },
    jokers = { 'j_jojoker_atum' },
    deck = { cards = {
        { r = 'Q', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = 1
        G.jokers.cards[1].ability.extra.denominator = 1
        Balatest.play_hand { 'QS', '5H' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        local sealed_cards = 0
        for _, deck_card in ipairs(G.deck.cards) do
            if deck_card.seal then sealed_cards = sealed_cards + 1 end
        end
        Balatest.assert_eq(sealed_cards, 1, "Atum gave a seal to a card that was played but not scored")
    end
}

Balatest.TestPlay {
    name = 'atum_does_not_give_seal_when_chance_fails',
    category = { 'jokers', 'stardust_crusaders', 'atum' },
    jokers = { 'j_jojoker_atum' },
    deck = { cards = {
        { r = 'Q', s = 'S' },
        { r = 'Q', s = 'C' },
        { r = '5', s = 'H' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = 0
        Balatest.play_hand { 'QS' }
        Balatest.end_round() -- End round to return cards to deck
    end,
    assert = function()
        Balatest.assert_eq(G.deck.cards[1].seal, nil, "Atum gave a seal even though the chance was 0")
    end
}

--#endregion
--#region Horus

Balatest.TestPlay {
    name = 'horus_gives_starting_chips',
    category = { 'jokers', 'stardust_crusaders', 'horus' },
    jokers = { 'j_jojoker_horus' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(37, "Horus did not give its starting chips") -- 5 from High Card + 2 from card + 30 from Horus
    end
}

Balatest.TestPlay {
    name = 'horus_gains_chips_after_hand_played',
    category = { 'jokers', 'stardust_crusaders', 'horus' },
    jokers = { 'j_jojoker_horus' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(extra.chips, 2 * extra.chips_mod, "Horus did not gain chips after a hand was played")
    end
}

Balatest.TestPlay {
    name = 'horus_gains_chips_for_each_hand_played',
    category = { 'jokers', 'stardust_crusaders', 'horus' },
    jokers = { 'j_jojoker_horus' },
    execute = function()
        Balatest.play_hand { '2S' }
        Balatest.play_hand { '3S' }
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(extra.chips, 3 * extra.chips_mod, "Horus did not gain chips for each hand played")
    end
}

Balatest.TestPlay {
    name = 'horus_resets_chips_when_score_catches_fire',
    category = { 'jokers', 'stardust_crusaders', 'horus' },
    jokers = { 'j_jojoker_horus' },
    execute = function()
        G.jokers.cards[1].ability.extra.chips = 90
        Balatest.play_hand { '4S', '5S', '6S', '7S', '8S' }
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(extra.chips, extra.chips_mod, "Horus did not reset its chips when score caught fire")
    end
}

Balatest.TestPlay {
    name = 'horus_does_not_reset_chips_when_score_does_not_catch_fire',
    category = { 'jokers', 'stardust_crusaders', 'horus' },
    jokers = { 'j_jojoker_horus' },
    execute = function()
        G.jokers.cards[1].ability.extra.chips = 90
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(extra.chips, 90 + extra.chips_mod, "Horus reset its chips when score did not catch fire")
    end
}

Balatest.TestPlay {
    name = 'horus_gives_scaled_chips',
    category = { 'jokers', 'stardust_crusaders', 'horus' },
    jokers = { 'j_jojoker_horus' },
    execute = function()
        G.jokers.cards[1].ability.extra.chips = 90
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(97, "Horus did not give its scaled chips") -- 5 from High Card + 2 from card + 90 from Horus
    end
}

--#endregion

--#region Emperor

Balatest.TestPlay {
    name = 'emperor_gives_xmult_when_it_does_not_backfire',
    category = { 'jokers', 'stardust_crusaders', 'emperor' },
    jokers = { 'j_jojoker_emperor' },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = 0
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7 * G.jokers.cards[1].ability.extra.Xmult, "Emperor did not give its Xmult") -- 5 from High Card + 2 from card
    end
}

Balatest.TestPlay {
    name = 'emperor_ends_the_run_when_it_backfires',
    category = { 'jokers', 'stardust_crusaders', 'emperor' },
    jokers = { 'j_jojoker_emperor' },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = G.jokers.cards[1].ability.extra.denominator
        Balatest.play_hand({ '2S' }, true)
    end,
    assert = function()
        Balatest.assert_eq(G.STATE, G.STATES.GAME_OVER, "Emperor did not end the run when it backfired")
    end
}

Balatest.TestPlay {
    name = 'emperor_ends_the_run_even_when_the_hand_beats_the_blind',
    category = { 'jokers', 'stardust_crusaders', 'emperor' },
    jokers = { 'j_jojoker_emperor' },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = G.jokers.cards[1].ability.extra.denominator
        Balatest.q(function() G.GAME.blind.chips = 1 end)
        Balatest.play_hand({ '2S' }, true)
    end,
    assert = function()
        Balatest.assert_eq(G.STATE, G.STATES.GAME_OVER, "Emperor did not end the run when the backfiring hand beat the blind")
    end
}

Balatest.TestPlay {
    name = 'emperor_rolls_again_on_every_hand',
    category = { 'jokers', 'stardust_crusaders', 'emperor' },
    jokers = { 'j_jojoker_emperor' },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = 0
        Balatest.play_hand { '2S' }
        Balatest.q(function() G.jokers.cards[1].ability.extra.numerator = G.jokers.cards[1].ability.extra.denominator end)
        Balatest.play_hand({ '3S' }, true)
    end,
    assert = function()
        Balatest.assert_eq(G.STATE, G.STATES.GAME_OVER, "Emperor did not roll again on a later hand")
    end
}

Balatest.TestPlay {
    name = 'emperor_backfire_is_survived_with_burning_down_the_house',
    category = { 'jokers', 'stardust_crusaders', 'emperor' },
    jokers = { 'j_jojoker_emperor', 'j_jojoker_burning_down_the_house' },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = G.jokers.cards[1].ability.extra.denominator
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        -- If the run was not saved, this assertion could not run
        Balatest.assert_eq(#G.jokers.cards, 1, "Burning Down the House was not destroyed saving the run from Emperor")
        Balatest.assert_eq(G.jokers.cards[1].config.center.key, "j_jojoker_emperor", "Emperor did not survive its backfire")
        Balatest.assert_eq(G.GAME.jojoker_emperor_backfired, nil, "Emperor's backfire carried over past the saved round")
    end
}

Balatest.TestPlay {
    name = 'emperor_never_backfires_with_rolling_stones',
    category = { 'jokers', 'stardust_crusaders', 'emperor' },
    jokers = { 'j_jojoker_emperor', 'j_jojoker_rolling_stones' },
    execute = function()
        G.jokers.cards[1].ability.extra.numerator = G.jokers.cards[1].ability.extra.denominator
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7 * G.jokers.cards[1].ability.extra.Xmult * G.jokers.cards[2].ability.extra.XMult, "Emperor backfired despite Rolling Stones")
    end
}

--#endregion

--#region Cream

Balatest.TestPlay {
    name = 'cream_gives_mult_per_level_of_the_highest_hand',
    category = { 'jokers', 'stardust_crusaders', 'cream' },
    jokers = { 'j_jojoker_cream' },
    execute = function()
        Balatest.q(function() G.GAME.hands['Flush'].level = 4 end)
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7 * (1 + 4 * G.jokers.cards[1].ability.extra.mult_per_level), "Cream did not give mult for the highest hand level") -- 5 from High Card + 2 from card
    end
}

Balatest.TestPlay {
    name = 'cream_gives_mult_for_level_1_with_no_levelled_hands',
    category = { 'jokers', 'stardust_crusaders', 'cream' },
    jokers = { 'j_jojoker_cream' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7 * (1 + G.jokers.cards[1].ability.extra.mult_per_level), "Cream did not give mult for level 1")
    end
}

Balatest.TestPlay {
    name = 'cream_gains_mult_per_black_hole_used',
    category = { 'jokers', 'stardust_crusaders', 'cream' },
    jokers = { 'j_jojoker_cream' },
    consumeables = { 'c_black_hole', 'c_black_hole' },
    execute = function()
        Balatest.use(G.consumeables.cards[1])
        Balatest.use(G.consumeables.cards[1])
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(G.GAME.jojoker_black_holes_used, 2, "Cream did not count each Black Hole used")
        -- High Card at level 3: 5 + 2 * 10 chips + 2 from card, 1 + 2 * 1 mult
        Balatest.assert_chips(27 * (3 + 3 * extra.mult_per_level + 2 * extra.mult_per_black_hole), "Cream did not add mult for Black Holes on top of the highest level")
    end
}

Balatest.TestPlay {
    name = 'cream_counts_black_holes_used_before_it_was_owned',
    category = { 'jokers', 'stardust_crusaders', 'cream' },
    consumeables = { 'c_black_hole' },
    execute = function()
        Balatest.use(G.consumeables.cards[1])
        Balatest.q(function() SMODS.add_card { key = 'j_jojoker_cream' } end)
    end,
    assert = function()
        local extra = G.jokers.cards[1].ability.extra
        Balatest.assert_eq(get_cream_mult(G.jokers.cards[1]), 2 * extra.mult_per_level + extra.mult_per_black_hole, "Cream did not count a Black Hole used before it was owned")
    end
}

Balatest.TestPlay {
    name = 'cream_does_not_count_other_planets_as_black_holes',
    category = { 'jokers', 'stardust_crusaders', 'cream' },
    jokers = { 'j_jojoker_cream' },
    consumeables = { 'c_pluto' },
    execute = function()
        Balatest.use(G.consumeables.cards[1])
    end,
    assert = function()
        Balatest.assert_eq(G.GAME.jojoker_black_holes_used, nil, "Cream counted a Pluto as a Black Hole")
        Balatest.assert_eq(get_cream_mult(G.jokers.cards[1]), 2 * G.jokers.cards[1].ability.extra.mult_per_level, "Cream did not use Pluto's level for the highest hand")
    end
}

--#endregion

--#region Judgement

Balatest.TestPlay {
    name = 'judgement_gives_scored_card_permanent_chips_on_low_roll',
    category = { 'jokers', 'stardust_crusaders', 'judgement' },
    jokers = { 'j_jojoker_judgement' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.1)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        local king = find_playing_card('King', 'Spades')
        Balatest.assert_eq(king.ability.perma_bonus, G.jokers.cards[1].ability.extra.chips_mod, "Judgement did not permanently give the scored card chips")
        Balatest.assert_eq(king.ability.perma_mult or 0, 0, "Judgement gave the scored card mult alongside chips")
    end
}

Balatest.TestPlay {
    name = 'judgement_gives_scored_card_permanent_mult_on_middle_roll',
    category = { 'jokers', 'stardust_crusaders', 'judgement' },
    jokers = { 'j_jojoker_judgement' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.5)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        local king = find_playing_card('King', 'Spades')
        Balatest.assert_eq(king.ability.perma_mult, G.jokers.cards[1].ability.extra.mult_mod, "Judgement did not permanently give the scored card mult")
        Balatest.assert_eq(king.ability.perma_bonus or 0, 0, "Judgement gave the scored card chips alongside mult")
    end
}

Balatest.TestPlay {
    name = 'judgement_resets_scored_card_bonuses_on_high_roll',
    category = { 'jokers', 'stardust_crusaders', 'judgement' },
    jokers = { 'j_jojoker_judgement' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        local king = find_playing_card('King', 'Spades')
        king.ability.perma_bonus = 20
        king.ability.perma_mult = 3
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.9)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        local king = find_playing_card('King', 'Spades')
        Balatest.assert_eq(king.ability.perma_bonus, 0, "Judgement did not reset the scored card's bonus chips")
        Balatest.assert_eq(king.ability.perma_mult, 0, "Judgement did not reset the scored card's bonus mult")
    end
}

Balatest.TestPlay {
    name = 'judgement_rolls_for_every_scored_card_but_not_unscored_ones',
    category = { 'jokers', 'stardust_crusaders', 'judgement' },
    jokers = { 'j_jojoker_judgement' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = 'K', s = 'C' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.1)
        Balatest.play_hand { 'KS', 'KC', '5H' }
    end,
    assert = function()
        restore_pseudorandom()
        local chips_mod = G.jokers.cards[1].ability.extra.chips_mod
        Balatest.assert_eq(find_playing_card('King', 'Spades').ability.perma_bonus, chips_mod, "Judgement did not roll for the first scored card")
        Balatest.assert_eq(find_playing_card('King', 'Clubs').ability.perma_bonus, chips_mod, "Judgement did not roll for the second scored card")
        Balatest.assert_eq(find_playing_card('5', 'Hearts').ability.perma_bonus or 0, 0, "Judgement rolled for an unscored card")
    end
}

Balatest.TestPlay {
    name = 'judgement_does_not_roll_for_debuffed_cards',
    category = { 'jokers', 'stardust_crusaders', 'judgement' },
    jokers = { 'j_jojoker_judgement' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        debuff_playing_cards('King', 'Spades')
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.1)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        Balatest.assert_eq(find_playing_card('King', 'Spades').ability.perma_bonus or 0, 0, "Judgement gave a debuffed card chips")
    end
}

Balatest.TestPlay {
    name = 'judgement_outcome_is_not_skewed_by_darby_brothers',
    category = { 'jokers', 'stardust_crusaders', 'judgement', 'darby_brothers' },
    jokers = { 'j_jojoker_judgement', 'j_jojoker_darby_brothers' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.5)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        local king = find_playing_card('King', 'Spades')
        Balatest.assert_eq(king.ability.perma_mult, G.jokers.cards[1].ability.extra.mult_mod, "Darby Brothers changed which outcome Judgement picked")
        Balatest.assert_eq(king.ability.perma_bonus or 0, 0, "Darby Brothers let Judgement give more than one outcome")
    end
}

Balatest.TestPlay {
    name = 'judgement_does_nothing_with_rolling_stones',
    category = { 'jokers', 'stardust_crusaders', 'judgement', 'rolling_stones' },
    jokers = { 'j_jojoker_judgement', 'j_jojoker_rolling_stones' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        local king = find_playing_card('King', 'Spades')
        king.ability.perma_bonus = 20
        king.ability.perma_mult = 3
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.9)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        local king = find_playing_card('King', 'Spades')
        Balatest.assert_eq(king.ability.perma_bonus, 20, "Judgement reset chips despite Rolling Stones zeroing its odds")
        Balatest.assert_eq(king.ability.perma_mult, 3, "Judgement reset mult despite Rolling Stones zeroing its odds")
    end
}

Balatest.TestPlay {
    name = 'judgement_chips_score_on_the_hand_they_are_gained',
    category = { 'jokers', 'stardust_crusaders', 'judgement' },
    jokers = { 'j_jojoker_judgement' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.1)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        -- High Card: 5 + 10 for the King + Judgement's chips
        Balatest.assert_chips(15 + G.jokers.cards[1].ability.extra.chips_mod, "Judgement's chips did not score on the hand they were gained")
    end
}

Balatest.TestPlay {
    name = 'judgement_mult_scores_on_the_hand_it_is_gained',
    category = { 'jokers', 'stardust_crusaders', 'judgement' },
    jokers = { 'j_jojoker_judgement' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.5)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        -- High Card: 5 + 10 for the King, times 1 + Judgement's mult
        Balatest.assert_chips(15 * (1 + G.jokers.cards[1].ability.extra.mult_mod), "Judgement's mult did not score on the hand it was gained")
    end
}

Balatest.TestPlay {
    name = 'judgement_reset_removes_bonuses_before_they_score',
    category = { 'jokers', 'stardust_crusaders', 'judgement' },
    jokers = { 'j_jojoker_judgement' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '5', s = 'H' },
        { r = '2', s = 'C' } } },
    execute = function()
        local king = find_playing_card('King', 'Spades')
        king.ability.perma_bonus = 20
        king.ability.perma_mult = 3
        restore_pseudorandom = force_pseudorandom_roll('judgement', 0.9)
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        restore_pseudorandom()
        -- High Card: 5 + 10 for the King, with its bonuses already wiped
        Balatest.assert_chips(15, "Judgement's reset did not take effect before the card scored")
    end
}
--#endregion

--#region Silver Chariot

Balatest.TestPlay {
    name = 'silver_chariot_gives_xmult_for_scored_steel_card',
    category = { 'jokers', 'stardust_crusaders', 'silver_chariot' },
    jokers = { 'j_jojoker_silver_chariot' },
    deck = { cards = {
        { r = '2', s = 'S' },
        { r = '3', s = 'C', e = 'm_steel' } } },
    execute = function()
        Balatest.play_hand { '3C' }
    end,
    assert = function()
        local xmult = G.jokers.cards[1].ability.extra.Xmult
        -- High Card: 5 + 3
        Balatest.assert_chips(math.floor(8 * xmult), "Silver Chariot did not multiply for a scored steel card")
    end
}

Balatest.TestPlay {
    name = 'silver_chariot_gives_xmult_for_each_scored_steel_card',
    category = { 'jokers', 'stardust_crusaders', 'silver_chariot' },
    jokers = { 'j_jojoker_silver_chariot' },
    deck = { cards = {
        { r = '3', s = 'C', e = 'm_steel' },
        { r = '3', s = 'S', e = 'm_steel' },
        { r = '2', s = 'H' } } },
    execute = function()
        Balatest.play_hand { '3C', '3S' }
    end,
    assert = function()
        local xmult = G.jokers.cards[1].ability.extra.Xmult
        -- Pair: (10 + 3 + 3) chips, X2 base mult
        Balatest.assert_chips(math.floor(16 * 2 * xmult * xmult), "Silver Chariot did not multiply for each scored steel card")
    end
}

Balatest.TestPlay {
    name = 'silver_chariot_ignores_steel_card_held_in_hand',
    category = { 'jokers', 'stardust_crusaders', 'silver_chariot' },
    jokers = { 'j_jojoker_silver_chariot' },
    deck = { cards = {
        { r = '2', s = 'S' },
        { r = '3', s = 'C', e = 'm_steel' } } },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        -- High Card: 5 + 2, with only the held steel card's own X1.5
        Balatest.assert_chips(math.floor(7 * 1.5), "Silver Chariot multiplied for a steel card that was held instead of scored")
    end
}

Balatest.TestPlay {
    name = 'silver_chariot_stays_armored_when_score_does_not_catch_fire',
    category = { 'jokers', 'stardust_crusaders', 'silver_chariot' },
    jokers = { 'j_jojoker_silver_chariot' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].config.center, G.P_CENTERS['j_jojoker_silver_chariot'], "Silver Chariot transformed although the score did not catch fire")
    end
}

Balatest.TestPlay {
    name = 'silver_chariot_becomes_armorless_when_score_catches_fire',
    category = { 'jokers', 'stardust_crusaders', 'silver_chariot' },
    jokers = { 'j_jojoker_silver_chariot' },
    execute = function()
        Balatest.play_hand { '4S', '5S', '6S', '7S', '8S' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].config.center, G.P_CENTERS['j_jojoker_silver_chariot_armorless'], "Silver Chariot did not become armorless when the score caught fire")
    end
}

Balatest.TestPlay {
    name = 'silver_chariot_armorless_gives_xmult_for_scored_steel_card',
    category = { 'jokers', 'stardust_crusaders', 'silver_chariot' },
    jokers = { 'j_jojoker_silver_chariot_armorless' },
    deck = { cards = {
        { r = '2', s = 'S' },
        { r = '3', s = 'C', e = 'm_steel' } } },
    execute = function()
        Balatest.play_hand { '3C' }
    end,
    assert = function()
        local xmult = G.jokers.cards[1].ability.extra.Xmult
        Balatest.assert_chips(math.floor(8 * xmult), "Silver Chariot (Armorless) did not multiply for a scored steel card")
    end
}

Balatest.TestPlay {
    name = 'silver_chariot_armorless_is_not_in_pool',
    category = { 'jokers', 'stardust_crusaders', 'silver_chariot' },
    execute = function()
        Balatest.wait()
    end,
    assert = function()
        Balatest.assert_eq(G.P_CENTERS['j_jojoker_silver_chariot_armorless']:in_pool(), false, "Silver Chariot (Armorless) was in the shop and Judgement pool")
    end
}
--#endregion

--#region Osiris
Balatest.TestPlay {
    name = 'osiris_absorbs_foil_into_chips',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris', 'j_jojoker_the_sun' },
    execute = function()
        set_joker_edition(2, 'e_foil')
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, G.jokers.cards[1].ability.extra.chips_mod, "Osiris did not gain chips from a Foil joker")
        Balatest.assert(G.jokers.cards[2].edition == nil, "Osiris left the Foil edition on the other joker")
    end
}

Balatest.TestPlay {
    name = 'osiris_absorbs_holographic_into_mult',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris', 'j_jojoker_the_sun' },
    execute = function()
        set_joker_edition(2, 'e_holo')
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.mult, G.jokers.cards[1].ability.extra.mult_mod, "Osiris did not gain mult from a Holographic joker")
        Balatest.assert(G.jokers.cards[2].edition == nil, "Osiris left the Holographic edition on the other joker")
    end
}

Balatest.TestPlay {
    name = 'osiris_absorbs_polychrome_into_xmult',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris', 'j_jojoker_the_sun' },
    execute = function()
        set_joker_edition(2, 'e_polychrome')
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.Xmult, 1 + G.jokers.cards[1].ability.extra.Xmult_mod, "Osiris did not gain xmult from a Polychrome joker")
        Balatest.assert(G.jokers.cards[2].edition == nil, "Osiris left the Polychrome edition on the other joker")
    end
}

Balatest.TestPlay {
    name = 'osiris_absorbs_every_joker_edition_and_keeps_growing',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris', 'j_jojoker_the_sun', 'j_jojoker_hierophant_green' },
    execute = function()
        set_joker_edition(2, 'e_foil')
        set_joker_edition(3, 'e_foil')
        Balatest.end_round()
        Balatest.next_round()
        set_joker_edition(2, 'e_foil')
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 3 * G.jokers.cards[1].ability.extra.chips_mod, "Osiris did not absorb every Foil joker across both rounds")
    end
}

Balatest.TestPlay {
    name = 'osiris_takes_negative_without_changing_joker_slots',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris', 'j_jojoker_the_sun' },
    execute = function()
        set_joker_edition(2, 'e_negative')
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert(G.jokers.cards[1].edition and G.jokers.cards[1].edition.negative, "Osiris did not take the Negative edition")
        Balatest.assert(G.jokers.cards[2].edition == nil, "Osiris left the Negative edition on the other joker")
        Balatest.assert_eq(G.jokers.config.card_limit, 6, "Taking Negative changed the joker slot count")
    end
}

Balatest.TestPlay {
    name = 'osiris_leaves_negative_alone_once_it_is_negative',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris', 'j_jojoker_the_sun' },
    execute = function()
        set_joker_edition(1, 'e_negative')
        set_joker_edition(2, 'e_negative')
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert(G.jokers.cards[2].edition and G.jokers.cards[2].edition.negative, "Osiris stripped a second Negative it could not use")
        Balatest.assert_eq(G.jokers.config.card_limit, 7, "Osiris cost a joker slot by absorbing a second Negative")
    end
}

Balatest.TestPlay {
    name = 'osiris_absorbs_its_own_edition_when_taking_negative',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris', 'j_jojoker_the_sun' },
    execute = function()
        set_joker_edition(1, 'e_foil')
        set_joker_edition(2, 'e_negative')
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert(G.jokers.cards[1].edition and G.jokers.cards[1].edition.negative, "Osiris did not take the Negative edition")
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, G.jokers.cards[1].ability.extra.chips_mod, "Osiris lost its own Foil instead of absorbing it")
    end
}

Balatest.TestPlay {
    name = 'osiris_does_not_absorb_before_the_round_ends',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris', 'j_jojoker_the_sun' },
    execute = function()
        keep_blind_unbeaten()
        set_joker_edition(2, 'e_foil')
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(G.jokers.cards[1].ability.extra.chips, 0, "Osiris absorbed an edition before the round ended")
        Balatest.assert(G.jokers.cards[2].edition and G.jokers.cards[2].edition.foil, "Osiris stripped an edition before the round ended")
    end
}

Balatest.TestPlay {
    name = 'osiris_scores_nothing_extra_before_absorbing',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        -- High Card: 5 + 2
        Balatest.assert_chips(7, "Osiris added to the score before absorbing any edition")
    end
}

Balatest.TestPlay {
    name = 'osiris_scores_absorbed_chips_mult_and_xmult',
    category = { 'jokers', 'stardust_crusaders', 'osiris' },
    jokers = { 'j_jojoker_osiris' },
    execute = function()
        local extra = G.jokers.cards[1].ability.extra
        extra.chips = 50
        extra.mult = 10
        extra.Xmult = 1.5
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        -- High Card: (5 + 2 + 50) chips, (1 + 10) mult, X1.5
        Balatest.assert_chips(math.floor(57 * 11 * 1.5), "Osiris did not score its absorbed chips, mult and xmult")
    end
}
--#endregion

--#region Hanged Man
Balatest.TestPlay {
    name = 'hanged_man_scores_unscored_cards_and_turns_scorers_into_rank_mult',
    category = { 'jokers', 'stardust_crusaders', 'hanged_man' },
    jokers = { 'j_jojoker_hanged_man' },
    execute = function()
        Balatest.play_hand { 'KS', 'KC', '2S', '5S', '9S' }
    end,
    assert = function()
        -- Pair: (10 + 2 + 5 + 9) * (2 + 13 + 13)
        Balatest.assert_chips(26 * 28, "Hanged Man did not score the unscored cards and give the Kings' ranks as mult")
    end
}

Balatest.TestPlay {
    name = 'hanged_man_gives_rank_mult_when_every_card_would_score',
    category = { 'jokers', 'stardust_crusaders', 'hanged_man' },
    jokers = { 'j_jojoker_hanged_man' },
    execute = function()
        Balatest.play_hand { 'AS' }
    end,
    assert = function()
        -- High Card: 5 * (1 + 14), the Ace gives no chips
        Balatest.assert_chips(5 * 15, "Hanged Man did not give the Ace's rank as mult in place of its chips")
    end
}

Balatest.TestPlay {
    name = 'hanged_man_lets_unscored_cards_trigger_scoring_effects',
    category = { 'jokers', 'stardust_crusaders', 'hanged_man', 'silver_chariot' },
    jokers = { 'j_jojoker_hanged_man', 'j_jojoker_silver_chariot' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = 'K', s = 'C' },
        { r = '2', s = 'S', e = 'm_steel' },
        { r = '3', s = 'H' } } },
    execute = function()
        Balatest.play_hand { 'KS', 'KC', '2S' }
    end,
    assert = function()
        -- Pair: (10 + 2) * (2 * Silver Chariot's XMult as the Steel 2 scores, then + 13 + 13 from Hanged Man)
        -- Read from the center, since the score catching fire turns Silver Chariot Armorless before assert
        local xmult = G.P_CENTERS.j_jojoker_silver_chariot.config.extra.Xmult
        Balatest.assert_chips(math.floor(12 * (2 * xmult + 26)), "Hanged Man did not let the unscored Steel card score")
    end
}

Balatest.TestPlay {
    name = 'hanged_man_pushes_stone_cards_out_of_scoring',
    category = { 'jokers', 'stardust_crusaders', 'hanged_man' },
    jokers = { 'j_jojoker_hanged_man' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '2', s = 'C', e = 'm_stone' },
        { r = '3', s = 'H' } } },
    execute = function()
        Balatest.play_hand { 'KS', '2C' }
    end,
    assert = function()
        -- High Card: 5 * (1 + 13), the rankless Stone card gives nothing
        Balatest.assert_chips(5 * 14, "Hanged Man let a Stone card score or gave it rank mult")
    end
}

Balatest.TestPlay {
    name = 'hanged_man_gives_no_rank_mult_for_debuffed_cards',
    category = { 'jokers', 'stardust_crusaders', 'hanged_man' },
    jokers = { 'j_jojoker_hanged_man' },
    execute = function()
        Balatest.q(function()
            debuff_playing_cards('King', 'Spades')
            return true
        end)
        Balatest.play_hand { 'KS', '2S' }
    end,
    assert = function()
        -- High Card: (5 + 2) * 1
        Balatest.assert_chips(7, "Hanged Man gave rank mult for a debuffed card")
    end
}

Balatest.TestPlay {
    name = 'hanged_man_overrides_survivor_splash',
    category = { 'jokers', 'stardust_crusaders', 'hanged_man', 'survivor' },
    jokers = { 'j_jojoker_hanged_man', 'j_jojoker_survivor' },
    execute = function()
        Balatest.play_hand { 'KS', 'KC', '2S' }
    end,
    assert = function()
        -- Pair: (10 + 2) * (2 + 13 + 13)
        Balatest.assert_chips(12 * 28, "Survivor's Splash let the Pair score through Hanged Man")
    end
}
--#endregion

--#region Bastet
Balatest.TestPlay {
    name = 'bastet_turns_a_held_card_into_steel_when_a_steel_card_scores',
    category = { 'jokers', 'stardust_crusaders', 'bastet' },
    jokers = { 'j_jojoker_bastet' },
    deck = { cards = {
        { r = 'K', s = 'S', e = 'm_steel' },
        { r = '2', s = 'H' },
        { r = '3', s = 'D' },
        { r = '4', s = 'C' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.denominator = G.jokers.cards[1].ability.extra.numerator
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        Balatest.assert_eq(count_enhanced_playing_cards('m_steel'), 2, "Bastet did not turn a held card into steel when a steel card scored")
    end
}

Balatest.TestPlay {
    name = 'bastet_turns_a_held_card_into_steel_for_each_scored_steel_card',
    category = { 'jokers', 'stardust_crusaders', 'bastet' },
    jokers = { 'j_jojoker_bastet' },
    deck = { cards = {
        { r = 'K', s = 'S', e = 'm_steel' },
        { r = 'K', s = 'H', e = 'm_steel' },
        { r = '2', s = 'H' },
        { r = '3', s = 'D' },
        { r = '4', s = 'C' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.denominator = G.jokers.cards[1].ability.extra.numerator
        Balatest.play_hand { 'KS', 'KH' }
    end,
    assert = function()
        Balatest.assert_eq(count_enhanced_playing_cards('m_steel'), 4, "Bastet did not turn a held card into steel for each scored steel card")
    end
}

Balatest.TestPlay {
    name = 'bastet_only_turns_unenhanced_held_cards_into_steel',
    category = { 'jokers', 'stardust_crusaders', 'bastet' },
    jokers = { 'j_jojoker_bastet' },
    deck = { cards = {
        { r = 'K', s = 'S', e = 'm_steel' },
        { r = '2', s = 'H', e = 'm_bonus' },
        { r = '3', s = 'D', e = 'm_gold' },
        { r = '4', s = 'C' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.denominator = G.jokers.cards[1].ability.extra.numerator
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        Balatest.assert_eq(count_enhanced_playing_cards('m_steel'), 2, "Bastet did not turn the unenhanced held card into steel")
        Balatest.assert_eq(count_enhanced_playing_cards('m_bonus'), 1, "Bastet overwrote a held bonus card")
        Balatest.assert_eq(count_enhanced_playing_cards('m_gold'), 1, "Bastet overwrote a held gold card")
    end
}

Balatest.TestPlay {
    name = 'bastet_ignores_scored_cards_that_are_not_steel',
    category = { 'jokers', 'stardust_crusaders', 'bastet' },
    jokers = { 'j_jojoker_bastet' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = '2', s = 'H' },
        { r = '3', s = 'D' },
        { r = '4', s = 'C' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.denominator = G.jokers.cards[1].ability.extra.numerator
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        Balatest.assert_eq(count_enhanced_playing_cards('m_steel'), 0, "Bastet turned a held card into steel without a scored steel card")
    end
}

Balatest.TestPlay {
    name = 'bastet_ignores_played_steel_cards_that_do_not_score',
    category = { 'jokers', 'stardust_crusaders', 'bastet' },
    jokers = { 'j_jojoker_bastet' },
    deck = { cards = {
        { r = 'K', s = 'S' },
        { r = 'K', s = 'H' },
        { r = '2', s = 'C', e = 'm_steel' },
        { r = '3', s = 'D' },
        { r = '4', s = 'C' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.denominator = G.jokers.cards[1].ability.extra.numerator
        Balatest.play_hand { 'KS', 'KH', '2C' }
    end,
    assert = function()
        Balatest.assert_eq(count_enhanced_playing_cards('m_steel'), 1, "Bastet turned a held card into steel for an unscored steel card")
    end
}

Balatest.TestPlay {
    name = 'bastet_steel_card_scores_while_held_the_same_hand',
    category = { 'jokers', 'stardust_crusaders', 'bastet' },
    jokers = { 'j_jojoker_bastet' },
    deck = { cards = {
        { r = 'K', s = 'S', e = 'm_steel' },
        { r = '2', s = 'H' },
        { r = '3', s = 'D' },
        { r = '4', s = 'C' } } },
    execute = function()
        G.jokers.cards[1].ability.extra.denominator = G.jokers.cards[1].ability.extra.numerator
        Balatest.play_hand { 'KS' }
    end,
    assert = function()
        -- High Card: 5 + 10, with the newly held steel card's X1.5
        Balatest.assert_chips(math.floor(15 * 1.5), "Bastet's new steel card did not give X1.5 while held")
    end
}
--#endregion

--#region Empress
Balatest.TestPlay {
    name = 'empress_adds_an_unenhanced_card_to_the_deck_at_the_end_of_a_blind',
    category = { 'jokers', 'stardust_crusaders', 'empress' },
    jokers = { 'j_jojoker_empress' },
    execute = function()
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_eq(#G.playing_cards, 53, "Empress did not add a card to the deck at the end of the blind")
        Balatest.assert_eq(count_enhanced_playing_cards(), 0, "Empress added an enhanced card")
    end
}

Balatest.TestPlay {
    name = 'empress_adds_a_card_at_the_end_of_every_blind',
    category = { 'jokers', 'stardust_crusaders', 'empress' },
    jokers = { 'j_jojoker_empress' },
    execute = function()
        Balatest.next_round()
        Balatest.end_round()
    end,
    assert = function()
        Balatest.assert_eq(#G.playing_cards, 54, "Empress did not add a card at the end of each of two blinds")
        Balatest.assert_eq(count_enhanced_playing_cards(), 0, "Empress added an enhanced card")
    end
}

Balatest.TestPlay {
    name = 'empress_does_not_add_a_card_when_a_hand_is_played_mid_blind',
    category = { 'jokers', 'stardust_crusaders', 'empress' },
    jokers = { 'j_jojoker_empress' },
    execute = function()
        keep_blind_unbeaten()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_eq(#G.playing_cards, 52, "Empress added a card before the blind ended")
    end
}
--#endregion
