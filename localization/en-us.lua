-- This is for English (US) localization.
-- This is the default file; if other localizations do not have a key, the value from this file will be used.

local loc = {
    descriptions = {
        Joker = {
            -- Part 1: Phantom Blood
            j_jojoker_danny = {
                name = "Danny",
                text = {
                    "Gives {C:mult}+#1#{}.",
                    "{S:1.1,C:red,E:2}Self destructs{} if score catches fire."
                }
            },
            j_jojoker_baron_zeppeli = {
                name = "Baron Zeppeli",
                text = {
                    "During final scoring, cuts scored {C:chips}chips{} in half.",
                    "Adds {C:mult}mult{} equal to {C:attention}20%{} of original chips."
                }
            },
            j_jojoker_speedwagon = {
                name = "Robert E. O. Speedwagon",
                text = {
                    "Gives {C:money}$#1#{} per used discard."
                }
            },
            j_jojoker_zombies = {
                name = "Zombies",
                text = {
                    "Gives {C:mult}#1#^[number of zombies]{} for each {C:attention}Zombie{} joker held.",
                    "Has a {C:attention}#3# in #4#{} chance to create another {C:attention}Zombie{}",
                    "at the end of small and big blinds, if there is room.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:mult}+#2#"
                }
            },
            j_jojoker_straizo = {
                name = "Straizo",
                text = {
                    "Gives {C:chips}+#1#{} for each",
                    "played {C:attention}Straight{}.",
                    "Gives {C:chips}+#2#{} for each",
                    "played {C:attention}Straight / Royal Flush{}."
                }
            },
            j_jojoker_george_joestar = {
                name = "George Joestar",
                text = {
                    "Gives {C:money}$#1#{} per held joker",
                    "at the end of the round."
                }
            },
            j_jojoker_dario_brando = {
                name = "Dario Brando",
                text = {
                    "Steals up to {C:money}$#1#{} for each hand played into sell value.",
                    "At the end of the round, multiplies extra sell value by {C:attention}#2#{},",
                    "but has a {C:attention}#3# in #4#{} chance to be {S:1.1,C:red,E:2}destroyed{}."
                }
            },
            j_jojoker_erina = {
                name = "Erina Pendleton",
                text = {
                    "Gives {C:mult}+#1#{} for each {C:attention}Character{} joker held."
                }
            },
            j_jojoker_jonathan_joestar = {
                name = "Jonathan Joestar",
                text = {
                    "Gives {C:chips}+#1#{} for each {C:attention}unique suit{} scored.",
                    "{C:attention}Wild Cards{} contribute up to a limit of {C:attention}4{} unique suits."
                }
            },
            j_jojoker_sword_of_luck_and_pluck = {
                name = "Sword of Luck & Pluck",
                text = {
                    "All {C:attention}Lucky Card{} effects are {C:attention}#1#x{} more likely to occur."
                }
            },
            j_jojoker_dio_brando = {
                name = "Dio Brando",
                text = {
                    "Drains base chips before scoring cards, adding {C:attention}#1#%{} to {C:mult}Xmult{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2#{} "
                }
            },
            j_jojoker_thunder_cross_split_attack = {
                name = "Thunder Cross Split Attack",
                text = {
                    "Removes {C:money}$#1#{} per {C:attention}scored card{}, then",
                    "gains {X:mult,C:white} X#2# {} for each.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#3# {}"
                }
            },
            j_jojoker_poco = {
                name = "Poco",
                text = {
                    "If scored chips are {C:attention}<= #1#%{} of the",
                    "blind's requirement, gain {C:money}$#2#{}."
                }
            },
            j_jojoker_vampiric_touch = {
                name = "Vampiric Touch",
                text = {
                    "At the end of blinds, drains up to {C:money}$#1#{} from",
                    "each joker, adding it to this joker's {C:money}sell value{}."
                }
            },
            j_jojoker_tarkus = {
                name = "Tarkus",
                alt_name = "Tarukus",
                text = {
                    "When exiting a shop without buying anything, gains {X:mult,C:white} X#2# {}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:attention}#1#"
                }
            },
            j_jojoker_roundabout = {
                name = "Roundabout",
                text = {
                    "{C:attention}Scored cards{} retrigger {C:attention}#1#{} time",
                    "for each {C:attention}unscored card{} in played hand."
                }
            },
            j_jojoker_wang_chan = {
                name = "Wang Chan",
                text = {
                    "Creates the {C:planet}Planet{} card for the",
                    "{C:attention}poker hand{} that beats the {C:attention}blind{}.",
                    "{C:inactive}(Must have room){}",
                }
            },
            j_jojoker_jack_the_ripper = {
                name = "Jack the Ripper",
                text = {
                    "At end of round, destroys a random",
                    "{C:blue}Common{} or {C:green}Uncommon{} Joker",
                    "and earns {C:money}$#1#{}.",
                }
            },
            j_jojoker_bruford = {
                name = "Bruford",
                alt_name = "Blueford",
                text = {
                    "At end of round, drains {C:money}$#1#{} of sell value",
                    "from each Joker, gaining {C:mult}+#2#{} for each.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:mult}+#3#{}"
                }
            },
            j_jojoker_hamon = {
                name = "Hamon",
                text = {
                    "When {C:attention}Blind{} is selected,",
                    "converts all {C:red}discards{} into {C:blue}hands{}.",
                }
            },
            -- Part 2: Battle Tendency
            j_jojoker_joseph_joestar = {
                name = "Joseph Joestar",
                text = {
                    "When {C:attention}Blind{} is selected, picks",
                    "a random {C:attention}poker hand{}.",
                    "Levels up that hand if played.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:attention}#1#"
                }
            },
            j_jojoker_esidisi = {
                name = "Esidisi",
                text = {
                    "Gains {X:mult,C:white} X#2# {} whenever",
                    "score catches fire before Esidisi triggers.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#1# {}"
                }
            },
            j_jojoker_german_engineering = {
                name = "German Engineering",
                text = {
                    "If scoring hand is a single {C:attention}9{},",
                    "adds a duplicate to the deck",
                    "and levels up {C:attention}High Card{}."
                }
            },
            j_jojoker_speedwagon_bt = {
                name = "Robert E. O. Speedwagon",
                text = {
                    "Gives {C:money}$#1#{} per played hand."
                }
            },
            j_jojoker_caesar = {
                name = "Caesar Zeppeli",
                text = {
                    "Gives each scored {C:attention}stone{} card",
                    "{X:mult,C:white} X#1# {} mult, then {S:1.1,C:red,E:2}destroys{} them."
                }
            },
            j_jojoker_kars_ultimate_lifeform = {
                name = "Kars (Ultimate Lifeform)",
                text = {
                    "Gains {X:mult,C:white} X#1# {} for each unique",
                    "{C:planet}planet card{} played this game.",
                    "Stops thinking after {C:attention}#2#{} rounds.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#3#",
                    "{C:attention}#4# round(s) left",
                }
            },
            j_jojoker_kars_stopped_thinking = {
                name = "Kars (Ultimate Lifeform)",
                text = {
                    "{C:inactive}Stopped thinking{}",
                }
            },
            j_jojoker_suzi_q = {
                name = "Suzi Q",
                alt_name = "Suzie Q",
                text = {
                    "Scored {C:attention}Queens{} are given a",
                    "{C:attention}Gold Seal{} if it has no other seals."
                }
            },
            j_jojoker_nypd = {
                name = "N.Y.P.D",
                text = {
                    "Each scored {C:clubs}Club{} card",
                    "gives {C:mult}+#1#{}.",
                }
            },
            j_jojoker_santana = {
                name = "Santana",
                alt_name = "Santviento",
                text = {
                    "Each scored {C:attention}face card{} permanently gains {C:chips}+#1#{}."
                }
            },
            j_jojoker_stroheim = {
                name = "Rudol Von Stroheim",
                text = {
                    "Gives {C:chips}+#1#{}, but loses {C:chips}#2#{} per played hand.",
                    "{C:inactive}Something may happen once they run out..?{}",
                },
                in_play_text = {
                    "{C:inactive}Remaining: {C:chips}+#3#"
                }
            },
            j_jojoker_stroheim_german_engineering = {
                name = "Rudol Von Stroheim (German Engineering)",
                text = {
                    "Gives {C:mult}+#1#{}, and gains {C:mult}+#2#{} per cleared blind.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:mult}+#3#"
                }
            },
            j_jojoker_smokey = {
                name = "Smokey Brown",
                text = {
                    "After clearing the {C:attention}Small Blind{},",
                    "a random {C:attention}card{} or {C:attention}Booster Pack{}",
                    "in the shop is {C:money}free{}."
                }
            },
            j_jojoker_tequila_joseph = {
                name = "Tequila Joseph",
                text = {
                    "All {C:attention}face cards{} are",
                    "considered {C:attention}Queens{}."
                }
            },
            j_jojoker_wamuu = {
                name = "Wamuu",
                text = {
                    "Gives {C:chips}+#1#{} and {C:mult}+#2#{} for each",
                    "empty {C:attention}consumable{} slot.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#3#{C:inactive} and {C:mult}+#4#"
                }
            },
            j_jojoker_messina_and_loggins = {
                name = "Messina and Loggins",
                alt_name = "Meshina and Loggs",
                text = {
                    "Gives {X:mult,C:white} X#1# {} when played",
                    "hand is a {C:attention}Pair{}.",
                }
            },
            j_jojoker_lisa_lisa = {
                name = "Lisa Lisa",
                text = {
                    "Adds a random {C:attention}Enhanced{} card",
                    "to the deck at the end of blinds.",
                }
            },
            j_jojoker_clacker_balls = {
                name = "Clacker Balls",
                text = {
                    "If scored hand is {C:attention}#1#{} cards or fewer,",
                    "each scored card retriggers."
                }
            },
            j_jojoker_tommy_gun = {
                name = "Tommy Gun",
                text = {
                    "Each scored {C:attention}Ace{} or {C:attention}King{} gives {C:chips}+#1#{}."
                }
            },
            -- Part 3: Stardust Crusaders
            j_jojoker_magician_red = {
                name = "Magician's Red",
                text = {
                    "Earns {C:money}$#1#{} if",
                    "score catches fire."
                }
            },
            j_jojoker_yellow_temperance = {
                name = "Yellow Temperance",
                text = {
                    "Retriggers all scored {C:attention}face{} cards."
                }
            },
            j_jojoker_ndoul = {
                name = "N'Doul",
                alt_name = "N'Dool",
                text = {
                    "Applies {C:attention}Smeared{}."
                }
            },
            j_jojoker_star_platinum = {
                name = "Star Platinum",
                text = {
                    "{C:attention}#1# in #2#{} chance to not consume",
                    "a hand when playing one."
                }
            },
            j_jojoker_wheel_of_fortune = {
                name = "Wheel of Fortune",
                text = {
                    "{C:attention}Wheel of Fortune{} tarot cards always trigger."
                }
            },
            j_jojoker_the_lovers = {
                name = "Lovers",
                text = {
                    "Each scored {C:hearts}Heart{} card permanently",
                    "gains {C:mult}+#1#{} after scoring."
                }
            },
            j_jojoker_old_joseph_joestar = {
                name = "Old Joseph Joestar",
                text = {
                    "Has a {C:attention}#1# in #2#{} chance to quip on discard.",
                    "Gives {X:mult,C:white} X#3# {} per quip.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#4#"
                }
            },
            j_jojoker_anubis = {
                name = "Anubis",
                text = {
                    "Gains {C:chips}#1#{} whenever a joker is sold.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}#2#"
                }
            },
            j_jojoker_sethan = {
                name = "Sethan",
                alt_name = "Set",
                text = {
                    "Reverts level of played hand to {C:attention}Level 1{},",
                    "then gains {X:mult,C:white} X#1# {} per level lost.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2#"
                }
            },
            j_jojoker_the_world = {
                name = "The World",
                text = {
                    "Gains {X:mult,C:white} X#1# {} for each unique",
                    "{C:tarot}tarot card{} played this game.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2#",
                }
            },
            j_jojoker_death_thirteen = {
                name = "Death Thirteen",
                text = {
                    "At the start of blinds, {S:1.1,C:red,E:2}destroys{} the joker to the",
                    "left and gains {C:attention}#1#x{} it's {C:attention}sell value{} as {C:mult}mult{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:mult}#2#",
                }
            },
            j_jojoker_tenore_sax = {
                name = "Tenore Sax",
                text = {
                    "After scoring, {C:attention}shuffles all unplayed cards{} back",
                    "into the deck and draws a {C:attention} new hand."
                }
            },
            j_jojoker_khnum = {
                name = "Khnum",
                text = {
                    "Copies ability of rightmost {C:attention}Joker{}."
                }
            },
            j_jojoker_hol_horse = {
                name = "Hol Horse",
                text = {
                    "If played hand is a {C:attention}Pair{}, all unscored",
                    "cards give their {C:attention}rank{} as {C:mult}mult{}."
                }
            },
            j_jojoker_darby_brothers = {
                name = "D'Arby Brothers",
                text = {
                    "Doubles all {C:attention}listed{} {C:green}probabilities{}.",
                    "{C:inactive}(ex: {C:green}1 in 3 -> 2 in 3{C:inactive})"
                }
            },
            j_jojoker_hierophant_green = {
                name = "Hierophant Green",
                text = {
                    "If all scored cards' ranks and are within",
                    "{C:attention}#1#{} ranks of each other, gives {C:mult}+#2#{}.",
                    "{C:inactive}(ex: [4, 4, 4, 6, 6] or [6, 6, 8, 8])",
                    "{C:inactive}(Does not work for high card)"
                }
            },
            j_jojoker_the_fool = {
                name = "The Fool",
                text = {
                    "Transforms into a {C:attention}random Joker{} at the start of each blind.",
                }
            },
            j_jojoker_thoth = {
                name = "Thoth",
                text = {
                    "Hover over a {C:attention}Booster Pack{} in the shop",
                    "to preview the cards inside."
                }
            },
            j_jojoker_joestar_birthmark = {
                name = "The Joestar Birthmark",
                text = {
                    "Scored cards permanently gain {C:chips}+#1#{} and {C:mult}+#2#{}."
                }
            },
            j_jojoker_the_sun = {
                name = "The Sun",
                text = {
                    "Gives {C:chips}+#1#{} when scored hand name is {C:attention}Pair{}."
                }
            },
            j_jojoker_enya = {
                name = "Enya",
                alt_name = "Enyaba",
                text = {
                    "{C:attention}Arcana Packs{} always contain the",
                    "{C:tarot}Tarot{} card used most this run.",
                },
                in_play_text = {
                    "{C:inactive}Most used: #1#"
                }
            },
            j_jojoker_hat_hair = {
                name = "Hat Hair",
                text = {
                    "Randomly gives {C:chips}+#1#{} or {C:mult}+#2#{}."
                }
            },
            j_jojoker_speedwagon_foundation_submarine = {
                name = "Speedwagon Foundation Submarine",
                text = {
                    "Earn {C:money}$#1#{} when skipping a {C:attention}Blind{}.",
                    "Visit the {C:attention}shop{} after skipping."
                }
            },
            j_jojoker_toilet_pig = {
                name = "Toilet Pig",
                text = {
                    "Gives a random {C:attention}tag{} for",
                    "every {C:attention}#1#{} cards discarded.",
                },
                in_play_text = {
                    "{C:inactive}Remaining: {C:attention}#2# {C:inactive}cards{}"
                }
            },
            j_jojoker_hermit_purple = {
                name = "Hermit Purple",
                text = {
                    "Picks a random hand type at the start of blinds.",
                    "When played, hand {C:attention}gains #1# levels.",
                    "When not, hand {C:attention}loses #2# level{} if above 1.",
                },
                in_play_text = {
                    "{C:inactive}Chosen Hand: #3#"
                }
            },
            j_jojoker_atum = {
                name = "Atum",
                text = {
                    "Scored cards have a {C:attention}#1# in #2#{}",
                    "chance to gain a random {C:attention}seal{} if",
                    "they do not have one."
                }
            },
            j_jojoker_horus = {
                name = "Horus",
                text = {
                    "Gains {C:chips}+#1#{} per hand played.",
                    "Resets to {C:chips}+#1#{} if score catches fire.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#2#{}"
                }
            },
            j_jojoker_emperor = {
                name = "Emperor",
                text = {
                    "Gives {X:mult,C:white} X#1# {}.",
                    "Has a {C:green}#2# in #3#{} chance to {C:red}end the run immediately{}."
                }
            },
            j_jojoker_cream = {
                name = "Cream",
                text = {
                    "{C:mult}+#1#{} per level of your",
                    "highest-level {C:attention}poker hand{}.",
                    "{C:mult}+#2#{} per {C:spectral}Black Hole{} used this run.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:mult}+#3#{}"
                }
            },
            j_jojoker_judgement = {
                name = "Judgement",
                text = {
                    "Each scored card has a chance to permanently",
                    "gain {C:chips}+#3#{} or {C:mult}+#4#{}, or {C:red}lose{}",
                    "all bonus {C:chips}chips{} and {C:mult}mult{}.",
                }
            },
            j_jojoker_silver_chariot = {
                name = "Silver Chariot",
                text = {
                    "Each scored {C:attention}Steel{} card gives {X:mult,C:white} X#1# {} Mult.",
                    "Transforms when the score catches {C:attention}fire{}.",
                }
            },
            j_jojoker_silver_chariot_armorless = {
                name = "Silver Chariot (Armorless)",
                text = {
                    "Each scored {C:attention}Steel{} card gives {X:mult,C:white} X#1# {} Mult.",
                }
            },
            j_jojoker_osiris = {
                name = "Osiris",
                text = {
                    "At end of round, strips {C:dark_edition}editions{} from",
                    "other Jokers. Gains {C:chips}+#1#{} per Foil, {C:mult}+#2#{}",
                    "per Holographic and {X:mult,C:white} X#3# {} per Polychrome.",
                    "Can become {C:dark_edition}Negative{} if it is not already.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#4#{} {C:mult}+#5#{} {X:mult,C:white} X#6# {}"
                }
            },
            j_jojoker_hanged_man = {
                name = "Hanged Man",
                text = {
                    "Only {C:attention}unscored{} cards score.",
                    "Cards that would have scored give",
                    "their {C:attention}rank{} as {C:mult}Mult{} instead.",
                }
            },
            j_jojoker_bastet = {
                name = "Bastet",
                text = {
                    "Each scored {C:attention}Steel{} card has a {C:attention}#1# in #2#{}",
                    "chance to turn a random unenhanced",
                    "card held in hand into {C:attention}Steel{}.",
                }
            },
            j_jojoker_empress = {
                name = "Empress",
                text = {
                    "Adds a random {C:attention}unenhanced{} card",
                    "to the deck at the end of blinds.",
                }
            },
            j_jojoker_avdol = {
                name = "Muhammad Avdol",
                text = {
                    "Creates a random {C:tarot}Tarot{} card when",
                    "added and when {C:attention}blind{} is selected.",
                    "{C:inactive}(Must have room){}",
                }
            },
            -- Part 4: Diamond is Unbreakable
            j_jojoker_voice_of_love = {
                name = "Voice of Love",
                text = {
                    "Each scored {C:hearts}Heart{} card",
                    "gives {C:mult}+#1#{}.",
                }
            },
            j_jojoker_shizuka = {
                name = "Shizuka Joestar",
                text = {
                    "Picks a random {C:attention}poker hand{}.",
                    "Levels up that hand {C:attention}#1# times{} if played,",
                    "then picks a new one.",
                },
                in_play_text = {
                    "{C:inactive}Tried: [#2#]"
                }
            },
            j_jojoker_red_hot_chili_pepper = {
                name = "Red Hot Chili Pepper",
                alt_name = "Chili Pepper",
                text = {
                    "{C:mult}+#1#{} per {C:money}$#2#{} held."
                }
            },
            j_jojoker_the_hand = {
                name = "The Hand",
                text = {
                    "Picks a random {C:attention}rank{} to debuff.",
                    "The rank on either side gives {C:mult}+#1#{}.",
                    "Chosen rank changes each round.",
                },
                in_play_text = {
                    "{C:inactive}Chosen rank: {C:attention}#2#",
                    "{C:inactive}Buffed ranks: {C:attention}#3#{} and {C:attention}#4#{}"
                }
            },
            j_jojoker_superfly = {
                name = "Superfly",
                text = {
                    "When sold, disables the {C:attention}active boss blind{}.",
                    "Only works on boss blinds."
                }
            },
            j_jojoker_crazy_diamond = {
                name = "Crazy Diamond",
                alt_name = "Shining Diamond",
                text = {
                    "Each scored {C:diamonds}Diamond{} card",
                    "gives {C:mult}+#1#{}.",
                }
            },
            j_jojoker_bad_company = {
                name = "Bad Company",
                alt_name = "Worse Company",
                text = {
                    "Gives {C:mult}+#1#{} for each card",
                    "over {C:attention}#2#{} in the deck.",
                }
            },
            j_jojoker_cheap_trick = {
                name = "Cheap Trick",
                alt_name = "Cheap Trap",
                text = {
                    "Gains {X:mult,C:white} X#1# {} whenever a joker is {S:1.1,C:red,E:2}destroyed{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2# {}"
                }
            },
            j_jojoker_yoshikage_kira = {
                name = "Yoshikage Kira",
                text = {
                    "Gives {C:attention}+#1# hands{}.",
                }
            },
            j_jojoker_cinderella = {
                name = "Cinderella",
                alt_name = "Fashionista",
                text = {
                    "Transforms the first scored card of the blind into either",
                    "a {C:attention}Queen{} or {C:attention}King{}, if it is not already either rank."
                }
            },
            j_jojoker_reimi = {
                name = "Reimi Sugimoto",
                text = {
                    "Creates a random {C:spectral}Spectral{} card at the end of {C:attention}boss blinds{}."
                }
            },
            j_jojoker_angelo = {
                name = "Angelo",
                text = {
                    "If scoring hand has a {C:attention}face{} card and a {C:attention}Stone{} card,",
                    "retrigger all {C:attention}face{} and {C:attention}Stone{} cards {C:attention}#1#{} times."
                }
            },
            j_jojoker_hayato = {
                name = "Hayato",
                text = {
                    "Every second card drawn is {C:attention}face down{}.",
                    "Gives {X:mult,C:white} X#1# {} per played {C:attention}face down{} card, if every one",
                    "contributes to the played {C:attention}poker hand{} (excluding {C:attention}High Card{}).",
                }
            },
            j_jojoker_kira_kosaku_kawajiri = {
                name = "Kira (Kosaku Kawajiri)",
                text = {
                    "Gives {C:money}$#1#{} if {C:attention}#2#{} or more",
                    "{C:attention}face{} cards are discarded at once.",
                }
            },
            j_jojoker_atom_heart_father = {
                name = "Atom Heart Father",
                alt_name = "Heart Father",
                text = {
                    "Gains {X:mult,C:white} X#1# {} for each card with a {C:attention}seal{} in the deck.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2#"
                }
            },
            j_jojoker_surface = {
                name = "Surface",
                alt_name = "Show Off",
                text = {
                    "Copies ability of leftmost {C:attention}Joker{}."
                }
            },
            j_jojoker_killer_queen = {
                name = "Killer Queen",
                alt_name = "Deadly Queen",
                text = {
                    "{C:attention}#1# in #2#{} chance to rewind blind when defeating a boss."
                }
            },
            j_jojoker_heavens_door = {
                name = "Heaven's Door",
                text = {
                    "Gives a random {C:attention}tag{} at the end of {C:attention}boss blinds{}."
                }
            },
            j_jojoker_the_lock = {
                name = "The Lock",
                text = {
                    "Gains {C:mult}+#1#{} each time your most played hand is played.",
                    "When not played, resets.",
                },
                in_play_text = {
                    "{C:inactive}Most Played: {C:attention}#3#",
                    "{C:inactive}Currently: {C:mult}+#2#",
                }
            },
            j_jojoker_harvest = {
                name = "Harvest",
                text = {
                    "Earn {C:money}$#1#{} at end of round for every",
                    "{C:money}$#2#{} spent on purchases in the {C:attention}shop{} this run.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:money}$#3#{}"
                }
            },
            j_jojoker_echoes_act_3 = {
                name = "Echoes Act 3",
                alt_name = "Reverb Act 3",
                text = {
                    "Destroys every {C:attention}Queen{} held in hand before scoring.",
                    "Gains {X:mult,C:white} X#1# {} for each {C:attention}Queen{} destroyed.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2#"
                }
            },
            j_jojoker_aqua_necklace = {
                name = "Aqua Necklace",
                text = {
                    "Gives {C:chips}+#1#{} if played",
                    "hand contains a {C:attention}Flush{}."
                }
            },
            j_jojoker_highway_star = {
                name = "Highway Star",
                alt_name = "Highway Go Go",
                text = {
                    "Before scoring, drains all bonus {C:chips}chips{}",
                    "and {C:mult}mult{} from scoring cards.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#1#{} {C:mult}+#2#{}"
                }
            },
            j_jojoker_enigma = {
                name = "Enigma",
                alt_name = "Misterioso",
                text = {
                    "When a blind ends, adds a random {C:attention}seal{}",
                    "to a random unsealed card in your deck.",
                }
            },
            j_jojoker_ghost_girl_alley = {
                name = "Ghost Girl Alley",
                text = {
                    "{C:chips}+#1#{}, {C:mult}+#2#{}, and {C:money}$#3#{} at end of round",
                    "for each {C:attention}Ante{} cleared this run.",
                    "Destroyed if the {C:attention}Ante{} is reversed.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#4#{C:inactive}, {C:mult}+#5#{C:inactive}, {C:money}$#6#{}"
                }
            },
            j_jojoker_earth_wind_and_fire = {
                name = "Earth, Wind, and Fire",
                alt_name = "Terra Ventus",
                text = {
                    "{C:attention}Joker{}, {C:tarot}Tarot{}, {C:planet}Planet{},",
                    "and {C:spectral}Spectral{} cards may appear",
                    "multiple times.",
                },
            },
            j_jojoker_boy_ii_man = {
                name = "Boy II Man",
                alt_name = "Boys Man Man",
                text = {
                    "Each blind, {C:red}debuffs{} a random {C:attention}Joker{}",
                    "and steals {C:chips}+#1#{} per {C:attention}rarity{} level.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#2#{}"
                }
            },
            j_jojoker_echoes_act_1 = {
                name = "Echoes Act 1",
                alt_name = "Reverb Act 1",
                text = {
                    "Retriggers all effects of",
                    "cards {C:attention}held in hand{}."
                }
            },
            j_jojoker_ratt = {
                name = "Ratt",
                alt_name = "Ratz",
                text = {
                    "Scored {C:attention}face cards{} melt down",
                    "{C:attention}1{} rank after scoring.",
                    "Gains {X:mult,C:white} X#1# {} for each.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2# {}"
                }
            },
            j_jojoker_stray_cat = {
                name = "Stray Cat",
                alt_name = "Feral Cat",
                text = {
                    "Gains {X:mult,C:white} X#1# {} for each scored {C:hearts}Heart{} or {C:diamonds}Diamond{}.",
                    "Falls asleep if a {C:spades}Spade{} or {C:clubs}Club{} scores,",
                    "giving no Mult until the next blind.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2# {C:inactive} (#3#)"
                }
            },
            -- Part 5: Golden Wind
            j_jojoker_sex_pistols = {
                name = "Sex Pistols",
                alt_name = "Six Bullets",
                text = {
                    "When {C:attention}Blind{} is selected, randomly picks from",
                    "{C:attention}[Ace, 2, 3, 5, 6, 7]{}.",
                    "Increases mult by rank the first time it is scored per blind.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:mult}+#1#",
                    "{C:inactive}Chosen rank: {C:attention}#2#",
                }
            },
            j_jojoker_grateful_dead = {
                name = "The Grateful Dead",
                alt_name = "The Thankful Dead",
                text = {
                    "Starts with {C:mult}+#1#{}.",
                    "{C:mult}-#2#{} at the end of each blind.",
                },
                in_play_text = {
                    "{C:inactive}Remaining: {C:mult}+#3#",
                }
            },
            j_jojoker_spice_girl = {
                name = "Spice Girl",
                alt_name = "Spicy Lady",
                text = {
                    "Removes scored {C:attention}stone card{}",
                    "enhancement and gains {C:chips}+#1#{}.",
                    "Removes scored {C:attention}steel card{}",
                    "enhancement and gains {X:mult,C:white} X#2# {}.",
                },
                in_play_text = {
                    "{C:inactive}Current chips: {C:chips}+#3#{}",
                    "{C:inactive}Current mult: {X:mult,C:white} X#4# {}",
                }
            },
            j_jojoker_sticky_fingers = {
                name = "Sticky Fingers",
                alt_name = "Zipper Man",
                text = {
                    "Applies {C:attention}Four Fingers{}."
                }
            },
            j_jojoker_leaky_eye_luca = {
                name = "Leaky Eye Luca",
                text = {
                    "Each scored {C:spades}Spade{} card",
                    "gives {C:mult}+#1#{}.",
                }
            },
            j_jojoker_mista = {
                name = "Mista",
                text = {
                    "Each scored {C:attention}4{}: {C:chips}+#1#{} and {C:mult}+#2#{}",
                    "{C:attention}Four of a Kind{}: {C:chips}+#3#{} and {C:mult}+#4#{}",
                    "{C:attention}Four 4s{}: {C:chips}+#5#{} and {C:mult}+#6#{}",
                    "{C:red}Debuffed{} until end of round after triggering",
                }
            },
            j_jojoker_coco_jumbo = {
                name = "Coco Jumbo",
                alt_name = "Coco Large",
                text = {
                    "{C:attention}+#1#{} consumable slot",
                }
            },
            j_jojoker_polpo = {
                name = "Polpo",
                text = {
                    "Creates a random {C:attention}consumable{}",
                    "after each {C:attention}Big Blind{}.",
                }
            },
            j_jojoker_gold_experience = {
                name = "Gold Experience",
                alt_name = "Golden Wind",
                text = {
                    "Scored cards have a {C:attention}#1# in #2#{}",
                    "chance to become {C:dark_edition}Polychrome{} if",
                    "they do not have an edition."
                }
            },
            j_jojoker_gold_experience_requiem = {
                name = "Gold Experience Requiem",
                alt_name = "Golden Wind Requiem",
                text = {
                    "Disables all {C:attention}active boss blinds{}."
                }
            },
            j_jojoker_king_crimson = {
                name = "King Crimson",
                alt_name = "Emperor Crimson",
                text = {
                    "Gains {X:mult,C:white} X#1# {} for each skipped blind.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2#",
                }
            },
            j_jojoker_epitaph = {
                name = "Epitaph",
                alt_name = "Eulogy",
                text = {
                    "Shows the next {C:attention}#1#{} cards in",
                    "the deck as a prediction, then adds their",
                    "total {C:chips}chips{} to the scoring hand.",
                }
            },
            j_jojoker_moody_blues = {
                name = "Moody Blues",
                alt_name = "Moody Jazz",
                text = {
                    "Scored cards have a {C:attention}#1# in #2#{}",
                    "chance to retrigger."
                }
            },
            j_jojoker_baby_face = {
                name = "Baby Face",
                alt_name = "Baby Head",
                text = {
                    "After blinds, has a {C:attention}#1# in #2#{} chance",
                    "to spawn a {C:dark_edition}Negative{} {C:blue}Common{} Joker."
                }
            },
            j_jojoker_little_feet = {
                name = "Little Feet",
                alt_name = "Tiny Feet",
                text = {
                    "Each scored {C:attention}2-5{} gives {X:mult,C:white} X#1# {}.",
                    "{C:attention}Face cards{} are debuffed."
                }
            },
            j_jojoker_black_sabbath = {
                name = "Black Sabbath",
                alt_name = "Shadow Sabbath",
                text = {
                    "Gives {C:chips}+#1#{} and {C:mult}+#2#{}. If score catches fire,",
                    "becomes {C:attention}Perishable{} and gives {C:chips}+#3#{} and {C:mult}+#4#{} instead."
                }
            },
            j_jojoker_rolling_stones = {
                name = "Rolling Stones",
                alt_name = "Prophecy Stones",
                text = {
                    "Gives {X:mult,C:white} X#1# {}, but all",
                    "{C:green}probabilities{} are set to {C:green}0{}."
                }
            },
            j_jojoker_notorious_big = {
                name = "Notorious B.I.G.",
                alt_name = "Notorious Chase",
                text = {
                    "When {C:attention}destroyed{} by a {C:attention}Joker{},",
                    "that Joker permanently",
                    "gains {X:mult,C:white} X#1# {} Mult"
                }
            },
            j_jojoker_white_album = {
                name = "White Album",
                alt_name = "White Ice",
                text = {
                    "{C:attention}Jokers{} in the shop and packs",
                    "can't be {C:attention}Perishable{}.",
                    "{C:attention}Perishable{} countdowns are",
                    "frozen while this is held."
                }
            },
            j_jojoker_aerosmith = {
                name = "Aerosmith",
                alt_name = "Li'l Bomber",
                text = {
                    "If played hand is a {C:attention}High Card{}, gives",
                    "{X:mult,C:white} X1 {} Mult plus {X:mult,C:white} X#1# {} per {C:attention}unscored{} card"
                }
            },
            j_jojoker_purple_haze = {
                name = "Purple Haze",
                alt_name = "Purple Smoke",
                text = {
                    "When {C:attention}Blind{} is selected, makes a random",
                    "{C:attention}Joker{} {C:attention}Perishable{}. Each time an infected",
                    "{C:attention}Joker{} scores, it gains {C:chips}+#1#{} and {C:mult}+#2#{}."
                }
            },
            j_jojoker_talking_head = {
                name = "Talking Head",
                alt_name = "Talking Mouth",
                text = {
                    "Used {C:attention}consumables{} have a {C:attention}#1# in #2#{} chance to be duplicated.",
                    "{C:inactive}(Must have room){}"
                }
            },
            j_jojoker_metallica = {
                name = "Metallica",
                alt_name = "Metallic",
                text = {
                    "Gains {X:mult,C:white} X#1# {} for each scored",
                    "{C:attention}Steel{} or {C:attention}Gold{} card.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2# {}"
                }
            },
            j_jojoker_silver_chariot_requiem = {
                name = "Silver Chariot Requiem",
                text = {
                    "Randomize {C:attention}enhancements{} on the highest-ranked played",
                    "cards, then {C:attention}randomize{} the rank of every played card."
                }
            },
            j_jojoker_green_day = {
                name = "Green Day",
                alt_name = "Green Tea",
                text = {
                    "Scored cards below the {C:attention}highest scored rank{}",
                    "lose up to {C:attention}#1#{} base {C:chips}chips{}.",
                    "Gains {X:mult,C:white} X#2# {} per chip lost.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#3# {}"
                }
            },
            j_jojoker_man_in_the_mirror = {
                name = "Man in the Mirror",
                alt_name = "Mirror Man",
                text = {
                    "Scored cards give the base {C:chips}chips{} of their {C:attention}opposite{} rank.",
                    "{C:inactive}(Ace and 2, King and 3, etc.)"
                }
            },
            j_jojoker_seven_page_muda = {
                name = "Seven Page Muda",
                text = {
                    "The first {C:attention}scored 7{} of the blind {C:attention}retriggers 7 times{}."
                }
            },
            -- Part 6: Stone Ocean
            j_jojoker_goo_goo_dolls = {
                name = "Goo Goo Dolls",
                alt_name = "G.G. Dolls",
                text = {
                    "{C:mult}+#1#{} for each card",
                    "below {C:attention}#2#{} in your {C:attention}full deck{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:mult}+#3#{}"
                }
            },
            j_jojoker_stone_free = {
                name = "Stone Free",
                alt_name = "Stone Ocean",
                text = {
                    "Retriggers each scored",
                    "{C:attention}Stone{} card.",
                }
            },
            j_jojoker_made_in_heaven = {
                name = "Made in Heaven",
                alt_name = "Maiden Heaven",
                text = {
                    "Reduces hands to {C:attention}#1#{} and discards to {C:attention}#2#{},",
                    "increases hand size to the {C:attention}size of your deck{}.",
                    "Gains {X:mult,C:white} X#4# {} for each lost hand and discard.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#3#"
                }
            },
            j_jojoker_dragons_dream = {
                name = "Dragon's Dream",
                alt_name = "Drake's Dream",
                text = {
                    "Randomly gains or loses {C:chips}+/- #1#{}, {C:mult}+/- #2#{},",
                    "{C:money} +/- $#3#{}, or {X:mult,C:white} X#4# {} mult per played hand.",
                    "All values cannot drop below 0.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#5#{}, {C:mult}+#6#{}, {C:money}$#7#{}, {X:mult,C:white} X#8# {}",
                }
            },
            j_jojoker_green_green_grass_of_home = {
                name = "Green, Green Grass of Home",
                alt_name = "Green, Green, Green Home",
                text = {
                    "Doubles scored {C:chips}chips{} if a {C:attention}High Card{} is played.",
                }
            },
            j_jojoker_survivor = {
                name = "Survivor",
                text = {
                    "Applies {C:attention}Splash{}."
                }
            },
            j_jojoker_foo_fighters = {
                name = "Foo Fighters",
                alt_name = "F.F.",
                text = {
                    "Gives {C:chips}+#1#{} for each {C:attention}unique card played{} this ante.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}#2#{}"
                }
            },
            j_jojoker_savage_garden = {
                name = "Savage Garden",
                alt_name = "Savage Guardian",
                text = {
                    "Gives {X:mult,C:white} X#1# {} on the {C:attention}final hand{} of round."
                }
            },
            j_jojoker_pucci = {
                name = "Father Pucci",
                text = {
                    "Scored cards with a {C:attention}prime rank{} are retriggered.",
                    "{C:inactive}Prime ranks: [2, 3, 5, 7, Jack, King]"
                }
            },
            j_jojoker_white_snake = {
                name = "White Snake",
                alt_name = "Pale Snake",
                text = {
                    "Scored cards have a {C:attention}#1# in #2#{}",
                    "chance to become {C:dark_edition}Wild{} if",
                    "they do not have an enhancement."
                }
            },
            j_jojoker_burning_down_the_house = {
                name = "Burning Down the House",
                alt_name = "Burn the House Down",
                text = {
                    "On loss, is {S:1.1,C:red,E:2}destroyed{}, then skips",
                    "the current blind."
                }
            },
            j_jojoker_limp_bizkit = {
                name = "Limp Bizkit",
                alt_name = "Flaccid Pancake", -- I know the latest official one is Limp Viscuit, but this is a fan favorite and it would be insane not to use it
                text = {
                    "Whenever a Joker is {S:1.1,C:red,E:2}destroyed{}, has",
                    "a {C:attention}#1# in #2#{} chance to be recreated as {C:dark_edition}Negative{}."
                }
            },
            j_jojoker_marilyn_manson = {
                name = "Marilyn Manson",
                alt_name = "Mary Lynn Manson",
                text = {
                    "Go up to {C:money}$#1#{} in debt.",
                    "Earn {C:money}$#2#{} after blind if 0 discards remain."
                }
            },
            j_jojoker_c_moon = {
                name = "C-Moon",
                alt_name = "See Moon",
                text = {
                    "Equalizes scored {C:chips}chips{} and {C:mult}mult{}.",
                }
            },
            j_jojoker_planet_waves = {
                name = "Planet Waves",
                alt_name = "Starlight Waves",
                text = {
                    "Played {C:planet}planet cards{} have a {C:attention}#1# in #2#{} chance to be duplicated."
                }
            },
            j_jojoker_kiss = {
                name = "Kiss",
                alt_name = "Smack",
                text = {
                    "Gains {C:chips}+#1#{} whenever a {C:attention}card{} is {C:attention}duplicated{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#2#{}"
                }
            },
            j_jojoker_jumpin_jack_flash = {
                name = "Jumpin' Jack Flash",
                alt_name = "Jumping Jack Spark",
                text = {
                    "Retrigger each played {C:attention}Jack{} {C:attention}#1#{} times."
                }
            },
            j_jojoker_under_world = {
                name = "Under World",
                alt_name = "Netherworld",
                text = {
                    "Scored cards' base {C:chips}chips{} are {X:chips,C:white} X#1# {}",
                    "for each hand this ante they scored in.",
                },
                in_play_text = {
                    "{C:inactive}Hands per rank this ante:{}"
                }
            },
            j_jojoker_loccobarocco_and_charlotte = {
                name = "Loccobarocco and Charlotte",
                text = {
                    "Scored {C:red}debuffed{} cards give",
                    "{C:attention}X#1#{} their {C:chips}chips{}."
                }
            },
            j_jojoker_anasui_m = {
                name = "Anasui",
                text = {
                    "{C:blue}+#1#{} hands,",
                    "{C:red}-#2#{} discard.",
                }
            },
            j_jojoker_anasui_f = {
                name = "Anasui",
                text = {
                    "{C:red}+#2#{} discards,",
                    "{C:blue}-#1#{} hand.",
                }
            },
            j_jojoker_johngalli_a = {
                name = "Johngalli A",
                text = {
                    "Shop {C:attention}Jokers{} are {C:attention}face down{}.",
                    "Bought {C:attention}Jokers{} gain a random",
                    "non-{C:dark_edition}Negative{} {C:dark_edition}edition{}",
                    "if they have none.",
                }
            },
            j_jojoker_sons_of_dio = {
                name = "Sons of DIO",
                text = {
                    "If discarded hand contains a",
                    "{C:attention}Three of a Kind{}, upgrade it",
                    "and shuffle the cards back into the {C:attention}deck{}.",
                }
            },
            j_jojoker_dios_bone = {
                name = "DIO's Bone",
                text = {
                    "Every {C:attention}#1#{} scored cards,",
                    "gives {X:mult,C:white} X#2#{}.",
                },
                in_play_text = {
                    "{C:inactive}Scored cards remaining: {C:attention}#3#{C:inactive}",
                }
            },
            j_jojoker_jailhouse_lock = {
                name = "Jailhouse Lock",
                text = {
                    "Replayed hand types gain {C:attention}+#1#{} levels.",
                    "Only the last {C:attention}#2#{} unique hand",
                    "types played can score.",
                },
                in_play_text = {
                    "{C:inactive}Tracked: {C:attention}#3#{}"
                }
            },
            j_jojoker_weather_report = {
                name = "Weather Report",
                alt_name = "Weather Forecast",
                text = {
                    "{C:attention}#1# in #2#{} chance to turn all other",
                    "Jokers into {C:attention}Snails{} after blinds.",
                    "{X:mult,C:white} X#3# {} for each {C:attention}Snail{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#4# {}"
                }
            },
            j_jojoker_diver_down = {
                name = "Diver Down",
                alt_name = "Diver Drive",
                text = {
                    "After scoring, turns all scored cards",
                    "into the {C:attention}rank{} and {C:attention}suit{} of a random one.",
                },
            },
            j_jojoker_highway_to_hell = {
                name = "Highway to Hell",
                alt_name = "Highway to Death",
                text = {
                    "{C:red}Debuffs{} a random non-{C:dark_edition}Negative{} {C:attention}Joker{}.",
                    "{C:attention}#1# in #2#{} chance after blinds to make it",
                    "{C:dark_edition}Negative{}, then {S:1.1,C:red,E:2}destroy{} itself.",
                },
            },
            j_jojoker_snail = {
                name = "Snail",
                text = {
                    "Gains {C:chips}+#1#{} per hand played.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#2#{}"
                }
            },
            -- Part 7: Steel Ball Run
            j_jojoker_mandom = {
                name = "Mandom",
                alt_name = "Mando",
                text = {
                    "Retrigger the first {C:attention}#2#{}",
                    "cards scored each round.",
                },
                in_play_text = {
                    "{C:inactive}Remaining: {C:attention}#3# {C:inactive}times{}"
                }
            },
            j_jojoker_the_fifth_lesson = {
                name = "The Fifth Lesson",
                text = {
                    "Applies {C:attention}Shortcut{}."
                }
            },
            j_jojoker_chocolate_disco = {
                name = "Chocolate Disco",
                text = {
                    "On {C:attention}odd{} antes, {C:attention}odd ranks{} give {C:chips}+25{} chips.",
                    "On {C:attention}even{} antes, {C:attention}even ranks{} give {C:mult}+5{} mult."
                }
            },
            j_jojoker_oh_lonesome_me = {
                name = "Oh! Lonesome Me",
                alt_name = "Lasso Blues",
                text = {
                    "Increases {C:attention}hand size{} by {C:attention}#1#{}.",
                    "Effect persists while debuffed."
                }
            },
            j_jojoker_hey_ya = {
                name = "Hey Ya!",
                text = {
                    "Scored cards have a {C:attention}#1# in #2#{}",
                    "chance to become {C:attention}Lucky Cards{} if",
                    "they do not have an enhancement.",
                    "{C:attention}Lucky Cards{} always trigger {C:mult}mult{} bonus,",
                    "and {C:money}money{} bonus becomes {C:attention}1 in 5{}."
                }
            },
            j_jojoker_tattoo_you = {
                name = "TATTOO YOU!",
                text = {
                    "Converts one scored card that is not a {C:attention}Jack{}",
                    "into a {C:attention}Jack{} after hand is scored."
                }
            },
            j_jojoker_danny_sbr = {
                name = "Danny",
                text = {
                    "When added, {S:1.1,C:red,E:2}destroys{} a {C:attention}random joker{}.",
                    "Gives {X:mult,C:white} X#1# {}.",
                }
            },
            j_jojoker_turbo_eyes = {
                name = "Turbo Eyes",
                text = {
                    "Shows the next {C:attention}#1#{} cards in",
                    "the deck as a prediction, then adds their",
                    "total {C:chips}chips{} to the scoring hand.",
                }
            },
            j_jojoker_the_true_mans_world = {
                name = "The True Man's World",
                text = {
                    "Gains {X:mult,C:white} X#1# {} for each",
                    "hand played, but resets on discard.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2# {}"
                }
            },
            j_jojoker_civil_war = {
                name = "Civil War",
                text = {
                    "Gains {C:chips}+#1#{} for each {C:attention}skipped Booster Pack{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}#2#{}"
                }
            },
            j_jojoker_the_first_napkin = {
                name = "The First Napkin",
                text = {
                    "When first hand is {C:chips}played{}, played cards permanently",
                    "gain {C:chips}chips{} equal to {C:attention}highest played rank{}.",
                    "When first hand is {C:mult}discarded{}, discarded cards permanently",
                    "gain {C:mult}mult{} equal to {C:attention}lowest discarded rank{}.",
                }
            },
            j_jojoker_slow_dancer = {
                name = "Slow Dancer",
                text = {
                    "If scored cards in hand is greater than previous hand",
                    "(excluding 0), give {C:mult}+#1#{} for each additional card.",
                },
                in_play_text = {
                    "{C:inactive}Previous hand: {C:attention}#2#{C:inactive} cards"
                }
            },
            j_jojoker_valkyrie = {
                name = "Valkyrie",
                text = {
                    "After every {C:attention}#1#{} scored cards, gives {C:chips}+#2#{}",
                    "for each card remaining in the deck.",
                },
                in_play_text = {
                    "{C:inactive}Scored cards remaining: {C:attention}#3#{C:inactive}",
                    "{C:inactive}Chips paid out: {C:chips}#4#{C:inactive}"
                }
            },
            j_jojoker_wavering_heart = {
                name = "Wavering Heart",
                text = {
                    "Gains {C:chips}+#1#{} and {C:mult}+#2#{} every time the shop is {C:attention}rerolled{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#3#{C:inactive} and {C:mult}+#4#{}",
                }
            },
            j_jojoker_dark_determination = {
                name = "Dark Determination",
                text = {
                    "Gains {X:mult,C:white} X#2# {} for every shop left without {C:attention}rerolling{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#1# {}",
                }
            },
            j_jojoker_ball_breaker = {
                name = "Ball Breaker",
                text = {
                    "Each scored {C:attention}Ace, 2, 3, 5, 8, or King{} gives {C:mult}+#1#{}."
                }
            },
            j_jojoker_left_side_ataxia = {
                name = "Left Side Ataxia",
                text = {
                    "Debuffs each joker to it's left, giving {C:chips}+#1#{} for each.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#2#{}"
                }
            },
            j_jojoker_love_train = {
                name = "Love Train",
                text = {
                    "Glass cards {C:attention}never shatter{}."
                }
            },
            j_jojoker_in_a_silent_way = {
                name = "In a Silent Way",
                alt_name = "Silent Ways",
                text = {
                    "Gains {C:mult}+#1#{} for each opened {C:attention}Booster Pack{}.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:mult}+#2#{}"
                }
            },
            j_jojoker_sugar_mountain = {
                name = "Sugar Mountain",
                alt_name = "Snow Mountain",
                text = {
                    "Gives {C:money}$#1#{} when entering shops. If exactly",
                    "that amount is not spent or joker is sold in shop,",
                    "is {S:1.1,C:red,E:2}destroyed{} and sets money to {C:money}$0{}."
                }
            },
            j_jojoker_d4c = {
                name = "D4C",
                text = {
                    "Creates an {C:dark_edition}Eternal Negative{} copy, removed",
                    "when this is {C:attention}sold{} or {C:red}destroyed{}. After {C:attention}Boss Blinds{},",
                    "jokers {C:attention}between{} the two are {C:attention}replaced{} by",
                    "a random joker of the {C:attention}same rarity{}."
                }
            },
            j_jojoker_tomb_of_the_boom = {
                name = "Tomb of the Boom",
                alt_name = "Tomb of the Noise",
                text = {
                    "On {C:attention}first scored hand{}, draws",
                    "all cards matching the {C:attention}lowest scored rank{}",
                    "from the deck {C:attention}drawn{} into the hand."
                }
            },
            j_jojoker_scary_monsters = {
                name = "Scary Monsters",
                alt_name = "Frightening Monsters",
                text = {
                    "Gives {X:mult,C:white} X#1# {} per scored card.",
                    "Cards left in hand after a hand is played",
                    "are {C:red}debuffed{} until {C:attention}discarded{} or {C:attention}played{}."
                }
            },
            j_jojoker_boku_no_rhythm_wo_kiitekure = {
                name = "Boku no Rhythm wo Kiitekure",
                alt_name = "Tic Tac Boom",
                text = {
                    "{C:red}+#1#{} discard.",
                    "Each {C:attention}discard{} destroys",
                    "{C:attention}1{} random discarded card."
                }
            },
            j_jojoker_wired = {
                name = "Wired",
                alt_name = "Roped",
                text = {
                    "Forces {C:attention}#1#{} random cards in hand",
                    "to stay {C:attention}selected{}. When scored, they",
                    "give {C:mult}+#2#x{} their {C:attention}rank{} as mult."
                }
            },
            j_jojoker_cream_starter = {
                name = "Cream Starter",
                text = {
                    "Before scoring, the {C:attention}lowest{} ranked scored",
                    "cards give {C:attention}#1#{} rank to the {C:attention}highest{}.",
                }
            },
            j_jojoker_johnny_joestar = {
                name = "Johnny Joestar",
                text = {
                    "Each scored {C:attention}#2#{} gives {C:chips}+#1#{}. Rank decreases",
                    "per scoring hand containing it until {C:attention}Ace{} then resets.",
                }
            },
            j_jojoker_steven_steel = {
                name = "Steven Steel",
                text = {
                    "Earn {C:money}$#1#{} per {C:attention}Steel{} card in your",
                    "full deck at end of round {C:inactive}(Max {C:money}$#2#{C:inactive}){}",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:money}$#3#{}"
                }
            },
            j_jojoker_catch_the_rainbow = {
                name = "Catch the Rainbow",
                text = {
                    "Suspends the {C:chips}chips{} of {C:attention}discarded{} cards,",
                    "then adds them all to the next {C:attention}played hand{}.",
                    "Resets at the end of the round.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#1#{}"
                }
            },
            -- Part 8: Jojolion
            j_jojoker_soft_and_wet = {
                name = "Soft & Wet",
                text = {
                    "Removes scoring card enhancements.",
                    "Gain {C:mult}+#2#{} for each.",
                },
                in_play_text = {
                    "{C:inactive}Currently {C:mult}+#1#"
                }
            },
            j_jojoker_paper_moon_king = {
                name = "Paper Moon King",
                text = {
                    "Applies {C:attention}Pareidolia{}."
                }
            },
            j_jojoker_josuke_higashikata_jjl = {
                name = "Josuke Higashikata",
                text = {
                    "Gives {C:chips}+#1#{} if scoring hand",
                    "contains a {C:attention}Two Pair{}."
                }
            },
            j_jojoker_milagro_man = {
                name = "Milagro Man",
                text = {
                    "Doubles earned {C:attention}interest{}."
                }
            },
            j_jojoker_higashikata_house = {
                name = "Higashikata House",
                text = {
                    "Gives {C:chips}+#1#{} for each",
                    "played {C:attention}Full House{}."
                }
            },
            j_jojoker_higashikata_fruit_parlor = {
                name = "Higashikata Fruit Parlor",
                text = {
                    "Gives {C:money}$#1#{} for each played {C:attention}Pair{}.",
                    "Gives {C:money}$#2#{} for each played {C:attention}Two Pair{}.",
                }
            },
            j_jojoker_wall_eyes = {
                name = "Wall Eyes",
                text = {
                    "{C:chips}+#1#{} for each {C:attention}Stone{} card in the full deck.",
                    "{C:attention}Stone{} cards held in hand give {C:money}$#2#{} at end of round.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#3#{}"
                }
            },
            j_jojoker_i_am_a_rock = {
                name = "I Am a Rock",
                alt_name = "I, Rock",
                text = {
                    "Converts unscored cards to {C:attention}stone{} cards.",
                }
            },
            j_jojoker_california_king_bed = {
                name = "California King Bed",
                alt_name = "King Bed",
                text = {
                    "Before scoring, gains {X:mult,C:white} X#1# {} for each {C:attention}unique hand type{}",
                    "played this round. Resets at the end of the round.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2#"
                }
            },
            j_jojoker_doctor_wu = {
                name = "Doctor Wu",
                text = {
                    "Adds a {C:attention}Stone{} card to the deck at the start of blinds."
                }
            },
            j_jojoker_wonder_of_u = {
                name = "Wonder of U",
                text = {
                    "After {C:attention}#1#{} blinds, {S:1.1,C:red,E:2}destroys{} all other jokers",
                    "(including eternal) then gains {X:mult,C:white} X#2# {} for each joker.",
                },
                in_play_text = {
                    "{C:attention}#3#{}{C:inactive} rounds remaining",
                    "{C:inactive}Currently: {X:mult,C:white} X#4# {}"
                }
            },
            j_jojoker_paisley_park = {
                name = "Paisley Park",
                alt_name = "Flower Park",
                text = {
                    "Increases {C:attention}booster pack{} limit in shops by {C:attention}#1#{}.",
                    "{C:attention}Booster packs{} have {C:attention}#2#{} more card in them."
                }
            },
            j_jojoker_space_trucking = {
                name = "Space Trucking",
                text = {
                    "When entering the shop, has a {C:attention}#1# in #2#{} chance",
                    "to make a random held consumable {C:dark_edition}Negative{}."
                }
            },
            j_jojoker_fun_fun_fun = {
                name = "Fun Fun Fun",
                text = {
                    "When a hand is played, {C:attention}discards{} a random card",
                    "held in hand and permanently gives it {C:mult}+#1#{}."
                }
            },
            j_jojoker_blue_hawaii = {
                name = "Blue Hawaii",
                text = {
                    "The first scored {C:attention}enhanced{} card copies its",
                    "enhancement to up to {C:attention}#1#{} random unenhanced",
                    "scored cards, then {C:red}loses{} its enhancement."
                }
            },
            j_jojoker_speed_king = {
                name = "Speed King",
                text = {
                    "Locks Joker to the right on blind start.",
                    "{C:attention}Retriggers{} it every hand and",
                    "{C:red}destroys{} it after {C:attention}#1#{} rounds.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:attention}#2#{C:inactive}/#1# rounds"
                }
            },
            j_jojoker_awaking_iii_leaves = {
                name = "Awaking III Leaves",
                text = {
                    "Gains {C:chips}+#1#{} when the last played",
                    "{C:attention}poker hand{} is played again.",
                    "Resets on a different hand.",
                },
                in_play_text = {
                    "{C:inactive}Last hand: {C:attention}#3#",
                    "{C:inactive}Currently: {C:chips}+#2#",
                }
            },
            j_jojoker_doggy_style = {
                name = "Doggy Style",
                text = {
                    "Ties the {C:attention}leftmost{} and {C:attention}rightmost{} scored cards.",
                    "Each copies the other's {C:attention}enhancement{}, {C:attention}seal{}",
                    "and {C:dark_edition}edition{} if it has none.",
                }
            },
            j_jojoker_ozon_baby = {
                name = "Ozon Baby",
                text = {
                    "Blinds require {C:attention}X#1#{} score.",
                    "Earn {C:money}X#2#{} money at {C:attention}cash out{}.",
                }
            },
            j_jojoker_vitamin_c = {
                name = "Vitamin C",
                text = {
                    "Before scoring, permanently {C:attention}halves{}",
                    "the base {C:chips}chips{} of scored cards.",
                    "Gains {X:mult,C:white} X#1# {} per chip lost.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#2# {}"
                }
            },
            -- Part 9: THE JOJOLands
            j_jojoker_smooth_operator = {
                name = "Smooth Operators",
                text = {
                    "Shuffles the order of each card {C:attention}played{},",
                    "then gives {C:chips}+#1#{} for each {C:attention}scored{} card."
                }
            },
            j_jojoker_jodio_joestar = {
                name = "Jodio Joestar",
                text = {
                    "Scored {C:attention}gold cards{} give {C:money}$#1#{} when played."
                }
            },
            j_jojoker_john_rod = {
                name = "\"John Rod\"",
                text = {
                    "After scoring, {C:attention}destroys{} the highest ranked",
                    "scored card and gains {X:mult,C:white} X#1# {} Mult",
                    "({X:mult,C:white} X#2# {} if it was a {C:attention}Glass{} card).",
                },
                in_play_text = {
                    "{C:inactive}Currently: {X:mult,C:white} X#3# {}"
                }
            },
            j_jojoker_november_rain = {
                name = "November Rain",
                text = {
                    "The {C:attention}middle{} scored card gives",
                    "{X:mult,C:white} X#1# {} Mult, then is {C:attention}destroyed{}.",
                    "{C:inactive}(Leftmost on even hands)",
                }
            },
            j_jojoker_hacca_howler = {
                name = "Hacca Howler",
                text = {
                    "{C:chips}+#1#{} for every {C:money}$#2#{} held.",
                },
                in_play_text = {
                    "{C:inactive}Currently: {C:chips}+#3#{}"
                }
            },
        },
        Other = {
            scan_cards = {
                name = "Scan",
                text = {
                    "View top cards",
                    "of your deck"
                }
            },
            jojoker_only_tooltip = {
                name = "JoJoker Only",
                text = {
                    "Only {C:attention}JoJoker{} jokers will appear"
                }
            },
            part1_tooltip = {
                name = "Phantom Blood Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}Phantom Blood{} will appear"
                }
            },
            part2_tooltip = {
                name = "Battle Tendency Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}Battle Tendency{} will appear"
                }
            },
            part3_tooltip = {
                name = "Stardust Crusaders Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}Stardust Crusaders{} will appear"
                }
            },
            part4_tooltip = {
                name = "Diamond is Unbreakable Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}Diamond is Unbreakable{} will appear"
                }
            },
            part5_tooltip = {
                name = "Golden Wind Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}Golden Wind{} will appear"
                }
            },
            part6_tooltip = {
                name = "Stone Ocean Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}Stone Ocean{} will appear"
                }
            },
            part7_tooltip = {
                name = "Steel Ball Run Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}Steel Ball Run{} will appear"
                }
            },
            part8_tooltip = {
                name = "JoJolion Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}JoJolion{} will appear"
                }
            },
            part9_tooltip = {
                name = "THE JOJOLands Enabled",
                text = {
                    "{C:attention}JoJoker{} jokers from",
                    "{C:blue}THE JOJOLands{} will appear"
                }
            },
            -- Misc Tooltips
            jojoker_only_collection_tooltip = {
                name = "JoJoker Only Collection",
                text = {
                    "Only {C:attention}JoJoker{} jokers will",
                    "appear in the collection"
                }
            },
            use_localized_names_tooltip = {
                name = "Use Localized Names",
                text = {
                    "Display joker cards with their",
                    "localized names, whenever possible."
                }
            },
            custom_title_screen_tooltip = {
                name = "JoJoker Title Screen",
                text = {
                    "Replace the {C:attention}title screen{} logo and",
                    "card with {C:attention}JoJoker{} versions"
                }
            },
            developer_mode_tooltip = {
                name = "Developer Mode",
                text = {
                    "Enables {C:attention}debug messages{} and loads",
                    "{C:attention}Balatest{} tests {C:inactive}(tests require a restart){}"
                }
            },
        }
    },
    misc = {
        dictionary = {
            sound_pop = "Pop!",
            sound_ora = "Ora Ora Ora!", -- TODO: Use this somewhere?
            sound_yip = "Yip!",
            sound_ozon_baby = "Pressurized!",
            sound_prediction = "Your next line is...",
            sound_nice = "Naaaaiiiiiccceeee!",
            sound_mista = "Miiiistaaa!",
            sound_tick = "Tick",
            sound_hey_baby = "Hey, baby!",
            sound_gaa = "Gaa!",
            sound_time_moves = "Time has started to move...",
            sound_stopped_thinking = "Eventually Kars stopped thinking",
            sound_armor_off = "Armor off!",
            sound_grr = "Grr!",
            sound_burnt_out = "Burnt out!",
            sound_lucky = "Lucky!",
            sound_unlucky = "Unlucky...",
            sound_neutral = "I'm neutral, remember?",
            sound_attracted = "Attracted!",
            sound_retired = "Retired!",
            sound_perished = "Perished!",
            sound_joseph_quip_oh_my_god = "Oh my gawwwd!",
            sound_joseph_quip_oh_no = "Oh nooooo!",
            sound_joseph_quip_holy_shit = "Holy shiiiittt!",
            sound_joseph_quip_son_of_a_bitch = "Sonuva biiittch!",
            sound_yes_i_am = "Yes! I Am!",
            sound_saved_by_bdth = "This room belongs in the past...",
            sound_baby_face_spawn = "Simple is best!",
            sound_calamity_approaches = "Calamity approaches...",
            sound_wonder_of_u = "Wonder of U!",
            sound_heavy_weather = "Heavy Weather!",
            sound_german_engineering = "German Science is the world's finest!",
            sound_ho_ho_ho = "Ho ho ho...",
            sound_left_napkin = "I choose the left napkin!",
            sound_right_napkin = "I choose the right napkin!",
            sound_za_warudo = "Za Warudo!",
            sound_do_not_shoot = "Do not shoot...",
            sound_lali_ho = "Lali Ho!",
            sound_wry = "Wryyyy!!",
            sound_fell_for_it = "You fell for it, fool!",
            sound_bites_the_dust = "Bites za dusto!",
            sound_transforming = "Transforming!",
            sound_reverting = "Reverting!",
            sound_rewriting = "Rewriting!",
            sound_use_it_all = "Use it all up!",
            sound_boom = "Boom!",
            sound_lose_everything = "Lose Everything!",
            sound_muda = "Muda Muda Muda!",
            sound_value_down = "Value down!",
            sound_value_up = "Value up!",
            sound_dojyaaan = "Dojyaaan~",
            sound_kill_da_hoe = "Let's kill da hoe!",
            sound_beeeetch = "Beeeetch!",
            sound_yo_angelo = "Yo, Angelo.",
            sound_hail_2_u = "Hail 2 U!",
            sound_reshaped = "Reshaped!",
            sound_suspended = "Suspended!",
            sound_melted = "Melted!",
            sound_zzz = "Zzz...",
            sound_meow = "Meow!",

            -- Common strings
            a_hand = "a hand",
            undecided = "undecided",
            none_used = "none",
            asleep = "asleep",
            awake = "awake",
            shuffled = "Shuffled!",
            chips = "chips",
            xmult = "Xmult",
            stone_added = "Stone Added",
            card_added = "Card Added",
            k_downgrade_ex = "Downgrade!",
            k_free_ex = "Free!",
            k_bang_ex = "Bang!",
            k_dive_ex = "Dive!",
            k_plus_chips = "+Chips",
            k_plus_mult = "+Mult",
            k_plus_tag = "+Tag",

            -- Joker badges
            joker_type_stand_badge = "Stand",
            joker_type_character_badge = "Character",
            joker_type_effect_badge = "Effect",

            -- Config Menu
            jojoker_settings_header_norestart = "No Restart Required:",
            jojoker_settings_header_restart = "Restart Required:",
            jojoker_settings_jojoker_only = "JoJoker Only?",
            jojoker_settings_part_1_enabled = "Phantom Blood Enabled?",
            jojoker_settings_part_2_enabled = "Battle Tendency Enabled?",
            jojoker_settings_part_3_enabled = "Stardust Crusaders Enabled?",
            jojoker_settings_part_4_enabled = "Diamond is Unbreakable Enabled?",
            jojoker_settings_part_5_enabled = "Golden Wind Enabled?",
            jojoker_settings_part_6_enabled = "Stone Ocean Enabled?",
            jojoker_settings_part_7_enabled = "Steel Ball Run Enabled?",
            jojoker_settings_part_8_enabled = "JoJolion Enabled?",
            jojoker_settings_part_9_enabled = "THE JOJOLands Enabled?",

            -- Misc config options
            jojoker_settings_jojoker_only_collection = "Only JoJoker Jokers in Collection?",
            jojoker_settings_use_localized_names = "Use Localized Joker Names?",
            jojoker_settings_custom_title_screen = "JoJoker Title Screen?",
            jojoker_settings_developer_mode = "Developer Mode?",
            -- Updater
            jojoker_settings_header_version = "Mod Version:",
            jojoker_update_installed = "Installed:",
            jojoker_update_checking = "Checking for new version...",
            jojoker_update_no_release = "No releases published yet",
            jojoker_update_unreachable = "Couldn't reach GitHub",
            jojoker_update_downloading = "Updating...",
            jojoker_update_failed = "Update failed, see log",
            jojoker_update_developer_mode = "Updates disabled in Developer Mode",
        },
        v_dictionary = {
            jojoker_notorious_badge = "Notorious Activated X#1#",
            jojoker_purple_haze_badge = "Infected +#1#/+#2#",
            jailhouse_lock_debuff = "Only the last #1# hand types score",
            jojoker_update_latest = "Latest: #1#",
            jojoker_update_to_release = "Update to #1# and restart",
        },
        quips = {
            jojoker_lose_quip1 = {"You thought you could beat me?", "Yare yare daze...",},
            jojoker_lose_quip2 = {"Is that all you've got?", "Ora ora ora!",},
            jojoker_lose_quip3 = {"Muda muda muda muda muda!",},
            jojoker_lose_quip4 = {"Another one bites the dust!",},
            jojoker_lose_quip5 = {"This must be the work of", "an enemy stand!",},
            jojoker_lose_quip6 = {"You were two steps too late.",},
            jojoker_lose_quip7 = {"Oh nooooo!",},
            jojoker_lose_quip8 = {"Oh? You're approaching me?",},
            jojoker_lose_quip9 = {"Eat shit, asshole!", "Fall off your horse!",},
            jojoker_lose_quip10 = {"No one can escape the fate", "that was chosen for them.",},
            jojoker_win_quip1 = {"Welcome to the true man's world!",},
            jojoker_win_quip2 = {"You got your negative back to zero!",},
            jojoker_win_quip3 = {"The goddess of victory is", "already riding on my saddle!",},
            jojoker_win_quip4 = {"Yours might be the", "'Righteous Path!'"},
            jojoker_win_quip5 = {"Walking the path of justice", "is true fate!",},
            jojoker_win_quip6 = {"My heart and actions are", "utterly unclouded!",},
            jojoker_win_quip7 = {"If your heart is wavering,", "don't shoot.",},
            jojoker_win_quip8 = {"Arrivederci!",},
            jojoker_win_quip9 = {"Yes, I am!",},
            jojoker_win_quip10 = {"The shortest path was a detour.",},
        },
    }
}

-- When in play, show a line break and the data relevant to the current game state (current scaling on jokers, highest hand played, etc.).
local in_play = {}
for key, entry in pairs(loc.descriptions.Joker) do
    if entry.in_play_text then
        local text = {}
        for _, line in ipairs(entry.text) do text[#text + 1] = line end
        text[#text + 1] = "{br:2}line break"
        for _, line in ipairs(entry.in_play_text) do text[#text + 1] = line end
        in_play[key..'_in_play'] = {name = entry.name, alt_name = entry.alt_name, text = text}
    end
end
for key, entry in pairs(in_play) do
    loc.descriptions.Joker[key] = entry
end

-- When localized names are on, show the alternate names instead, when they are present
local alts = {}
for key, entry in pairs(loc.descriptions.Joker) do
    if entry.alt_name then
        alts[key..'_alt'] = {name = entry.alt_name, text = entry.text}
    end
end
for key, entry in pairs(alts) do
    loc.descriptions.Joker[key] = entry
end

return loc
