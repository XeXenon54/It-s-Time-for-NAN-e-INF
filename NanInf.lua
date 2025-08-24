--- Atlases

SMODS.Atlas{ key = 'PiJoker', path = 'Pi.png', px = 71, py = 95 } -- Atlas for the Pi Joker
SMODS.Atlas{ key = 'GoldenJoker', path = 'Finland.png', px = 71, py = 95 } -- Atlas for the Euler Joker
SMODS.Atlas{ key = 'Drum', path = 'SnareDrum.png', px = 71, py = 95 } -- Atlas for the Snare Drum
SMODS.Atlas{ key = 'LSD', path = 'LSD.png', px = 71, py = 95 } -- Atlas for the Crystal Temple
SMODS.Atlas{ key = 'Placeholder', path = 'Textureless.png', px = 71, py = 95 } -- Atlas for the Jokers
SMODS.Atlas{ key = 'Insane', path = 'Insane.png', px = 71, py = 95 } -- Atlas for the Insane Blueprint
SMODS.Atlas{ key = 'Judgement', path = 'Judgement.png', px = 71, py = 95 } -- Atlas for the Drum Kit
SMODS.Atlas{ key = 'c&t', path = 'c&t.png', px = 71, py = 95 } -- Atlas for Comedy & Tragedy
SMODS.Atlas{ key = 'Sleeve', path = 'Sleeve.png', px = 71, py = 95 } -- Atlas for Card Sleeve
SMODS.Atlas{ key = 'Wine', path = 'Wine.png', px = 71, py = 95 } -- Atlas for Wine
SMODS.Atlas{ key = 'Huntress', path = 'Huntress.png', px = 71, py = 95 } -- Atlas for Huntress Wizard
SMODS.Atlas{ key = 'Finn', path = 'Finn.png', px = 71, py = 95 } -- Atlas for Finn The Human
SMODS.Atlas{ key = 'Book', path = 'Enchiridion.png', px = 71, py = 95 } -- Atlas for The Enchiridion
SMODS.Atlas{ key = 'TimeRoom', path = 'TimeRoom.png', px = 71, py = 95 } -- Atlas for Prismo's Time Room
SMODS.Atlas{ key = 'Factorial', path = 'Factorial.png', px = 71, py = 95 } -- Atlas for Factorial
SMODS.Atlas{ key = 'FoF', path = 'FoF.png', px = 71, py = 95 } -- Atlas for First of Fours
SMODS.Atlas{ key = 'Grand', path = 'Grand.png', px = 71, py = 95 } -- Atlas for Grand Nain
SMODS.Atlas{ key = 'FinnSword', path = 'FinnSword.png', px = 71, py = 95 } -- Atlas for Finn's Arm
SMODS.Atlas{ key = 'Marceline', path = 'Marceline.png', px = 71, py = 95 } -- Atlas for Marceline
SMODS.Atlas{ key = 'Bitten', path = 'MarcyFace.png', px = 71, py = 95 } -- Atlas for Marcy Enhancement
--[[SMODS.Atlas{ key = 'Weezer', path = 'Weezer.png', px = 71, py = 95 } -- Atlas for the Weezer Blue Album
SMODS.Atlas{ key = 'BassDrum', path = 'SnareDrum.png', px = 71, py = 95 } -- Atlas for the Bass Drum
SMODS.Atlas{ key = 'Cube', path = 'Cube.png', px = 71, py = 95 } -- Atlas for the Drum Kit]]

--- Jokers 
-- experimenting with the Jen's Almanac blurbs thing
--[[function Card:speak(text, col)
	if type(text) == 'table' then text = text[math.random(#text)] end
	card_eval_status_text(self, 'extra', nil, nil, nil, {message = text, colour = col or G.C.FILTER})
end

local pad_quotes = {
    '90',
    '78',
    '56',
    '34',
    '12',
}]]
local TIME = love.timer.getTime()

local localize_ref = localize -- For End of Round Money
function localize(args, misc_cat)
    local ret = localize_ref(args, misc_cat) or ""
    -- Remove color codes from info_queue tooltip names
    if args and type(args) == 'table' and args.type == "name_text" then
        if string.len(ret) > 2 and string.sub(ret, string.len(ret) - 1, string.len(ret)) == "{}" then
            ret = string.sub(ret, 1, string.len(ret) - 2)
        end
        if string.sub(ret, 1, 3) == "{C:" then
            local _, _, _, real_name = string.find(ret, "{C:(.*)}(.*)")
            ret = real_name
        end
    end

    return ret
end

--- Credits to Eremel

-- In your code
loc_colour()
G.ARGS.LOC_COLOURS.inf_steel = HEX('71797E')
-- Ability cards (taken from Pink Focalors' Steven Universe Jokers)
SMODS.ConsumableType{
    key             = 'Ability',   -- must match set below
    collection_rows = {5,5},              -- pages in collection UI (optional)
    primary_colour  = G.C.RED,            -- badge background
    secondary_colour= G.C.BLACK,          -- badge outline/text
    loc_txt = {
      collection   = 'Ability Cards',   -- which collection it appears under
      name         = 'Ability',           -- name on the badge
      undiscovered = {
        name = 'Hidden Ability',      -- before it’s discovered
        text = { 'Obtain a Joker with this ability to unlock.' }
      },
    },
    shop_rate = 0    -- never shows up in normal shop
}

-- Enchiridion summon pool
SMODS.ObjectType({
    key = "inf_summon_at", -- The prefix is not added automatically so it's recommended to add it yourself
    default = "j_inf_huntress",
    cards = {
        j_inf_huntress = true,
        j_inf_finn = true,
        j_inf_marceline = true,
        --[[ planning to add these jokers
        j_inf_jake = true,
        j_inf_lady = true,
        j_inf_bubblegum = true,
        j_inf_simon = true,
        j_inf_ice_king = true,
        j_inf_gunther = true,
        j_inf_bmo = true,
        j_inf_lich = true,
        j_inf_prismo = true,

        ]]

    },
})

-- Everything summon pool
SMODS.ObjectType({
    key = "inf_summon", -- The prefix is not added automatically so it's recommended to add it yourself
    default = "j_inf_huntress",
    cards = {
        --j_inf_lsd = true,
        j_inf_huntress = true,
        j_inf_finn = true,
        j_inf_marceline = true,
        j_inf_expedition = true,
        j_inf_padparadscha = true,
        j_inf_reunited = true,
        j_inf_galaxy_warp = true,
        j_inf_cheese = true,
        j_inf_deceitful = true,
        j_inf_sorrowful = true,
        j_inf_abyss = true,
        j_inf_mockery = true,
        j_inf_440hz = true,
        j_inf_analog = true,
        j_inf_judge = true,
        j_inf_sleeve = true,
        j_inf_wine = true,
        j_inf_grand = true,
        j_inf_anti_smiley = true,
        j_inf_cymbal = true,
        j_inf_bass_drum = true,
        j_inf_wolfram = true,
        j_inf_weezer = true,
        j_inf_drum = true,
        j_inf_candt = true,
        j_inf_pi = true,
        j_inf_golden = true,
        j_inf_factorial = true,
        
        
    },
})

SMODS.Seal{
    key = 'bitten',
    atlas = 'Bitten',
    loc_txt = {
        name = '{C:red}Bitten',
        text = {
            '{C:red}-{C:money}$#2#{}',
        }
    },
    pos = { x = 0, y = 0 },
    credit = {
        art = "Adventure Time",
        code = "Pink Focalors",
        concept = "Pink Focalors"
    },
    config = { extra = { mult = 1.1, ouch_you_bit_me = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.mult, self.config.extra.ouch_you_bit_me } }
    end,   
    get_p_dollars = function(self, card)
        return (0 - card.ability.seal.extra.ouch_you_bit_me)
    end,
}

SMODS.Joker{
    key = 'marceline',
    loc_txt = {
        name = '{C:inf_steel}Marceline, The Vampire Queen',
        text = {
            'Played cards become {C:red}Bitten{}.',
            'Cards with the {C:red}Bitten{} seal',
            'each give {X:dark_edition,C:white}^#1#{} Mult when scored.',
            '{C:white,X:dark_edition}^Mult{} increases by {C:white,X:dark_edition}^#2#{} when',
            'a card with the {C:red}Bitten{} seal is scored.'
        }
    },
    atlas = 'Marceline',
    rarity = 4,
    cost = 25,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = { x = 0, y = 0 },
    credit = {
        art = "Adventure Time",
        code = "Pink Focalors",
        concept = "Pink Focalors"
    },
    config = { extra = { bitten = 1.11, bit = 0.01 } },
    loc_vars = function (self, info_queue, card)
        return {vars = {
            card.ability.extra.bitten, card.ability.extra.bit
        }}
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card.seal == 'inf_bitten' then
            card.ability.extra.bitten = card.ability.extra.bitten + card.ability.extra.bit
            return{
                message = localize('k_upgrade_ex'),
                e_mult = card.ability.extra.bitten
            }
        end
        if context.before and context.main_eval and not context.blueprint then
            for _, scored_card in ipairs(context.scoring_hand) do
                scored_card:set_seal('inf_bitten', nil, true)
            end
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_marceline' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Consumable{
    key = 'enchiridion',
    set = 'Tarot',
    atlas = 'Book',
    cost = 12,
    pos = { x = 0, y = 0 },
    loc_txt = {
        name = '{C:dark_edition}The Enchiridion',
        text = {
            'Summons a random {C:red}Adventure Time{} Joker.',
            '{C:inactive}(May overflow)'
        }
    },
    credit = {
        art = 'Adventure Time',
        code = 'Pink Focalors',
        concept = 'Pink Focalors',
    },
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('timpani')
                SMODS.add_card({ set = 'inf_summon_at' })
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return true
    end,
    in_pool = function(self, current_shop_cards, shop_level)
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Consumable{
    key = 'time_room',
    set = 'Spectral',
    atlas = 'TimeRoom',
    cost = 12,
    pos = { x = 0, y = 0 },
    loc_txt = {
        name = '{C:money}Prismo\'s Time Room',
        text = {
            'Summons any random {C:attention}modded{} Joker.',
            '{C:inactive}(May overflow)'
        }
    },
    credit = {
        art = 'Adventure Time',
        code = 'Pink Focalors',
        concept = 'Pink Focalors',
    },
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('timpani')
                SMODS.add_card({ set = 'inf_summon' })
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return true
    end,
    in_pool = function(self, current_shop_cards, shop_level)
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{
    key = 'finn',
    loc_txt = {
        name = '{C:blue}Finn The Human',
        text = {
            '{V:2}Steel{} cards give {C:white,X:chips}X#1#{} Chips',
            'when held in hand.',
            'If {V:1}Huntress Wizard{} is present:',
            '{V:2}Steel{} cards give {C:white,X:chips}X#2#{} Chips instead.'
        }
    },
    atlas = 'Finn',
    rarity = 3,
    cost = 12,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = { x = 0, y = 0},
    credit = {
        art = 'Adventure Time',
        code = 'Pink Focalors',
        concept = 'Pink Focalors',
    },
    config = { extra = { huntress = 1.5 } 
    },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.huntress, (card.ability.extra.huntress ^ 2), colours = { HEX('c64736'), HEX('71797E') }
        } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind then
            G.E_MANAGER:add_event(Event({ func = function()
                    SMODS.add_card{ key = "c_inf_finn_sword" } 
                return true 
            end}))
        end
        if context.individual 
        and context.cardarea == G.hand 
        and not context.end_of_round 
        and SMODS.has_enhancement(context.other_card, "m_steel") then
            if #SMODS.find_card('j_inf_huntress') > 0 then
                return {
                    x_chips = card.ability.extra.huntress ^ 2,
                }
            else
                return {
                    x_chips = card.ability.extra.huntress
                }
            end
        end
    end,
    add_to_deck = function (self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            delay = 0,
            func = function()
            SMODS.add_card{ key = "c_inf_finn_sword" }
            return true
        end}))
    end,
    remove_from_deck = function(self, card)
        for _, bm in ipairs(SMODS.find_card('c_inf_finn_sword')) do
            bm:start_dissolve()
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_finn' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Consumable{
    key = 'finn_sword',
    set = 'Ability',
    atlas = 'FinnSword',
    pos = { x = 0, y = 0},
    cost = 0,
    loc_txt = {
        name = '{C:gold}Finn\'s Sword',
        text = {
            'Applies the {C:inf_steel}Steel{} enhancement',
            'to up to {C:attention}#1#{} selected cards.',
            'Usable {C:attention}once per round{}.'
        }
    },
    credit = {
        art = 'Adventure Time',
        code = 'Pink Focalors',
        concept = 'Pink Focalors',
    },
    config = { extra = { cards = 2,} },
    loc_vars = function(self,info_queue, center)
        return {vars = {center.ability.extra.cards}} --displays configurable value: the #1# in the description is replaced with the configurable value
    end,
    can_use = function(self,card)
        if G and G.hand then
            if #G.hand.highlighted ~= 0 and #G.hand.highlighted <= card.ability.extra.cards then --if cards in hand highlighted are above 0 but below the configurable value then
                return true
            end
        end
        return false
    end,
    use = function(self,card,area,copier)
        for i = 1, #G.hand.highlighted do 
            G.hand.highlighted[i]:set_ability("m_steel")
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay   = 0.2 * (#G.hand.highlighted + 1),
            func    = function()
                G.hand:unhighlight_all()
                return true
            end
        }))

        -- keep in deck (don’t consume)
        delay(0.2 * (#G.hand.highlighted + 2))
    end,
    keep_on_use = function() return false 
    end,
    add_to_deck = function(self, card, from_debuff)
      if not from_debuff then
        local has_blood = (#SMODS.find_card('j_inf_finn') > 0)
        if not has_blood then
          card:start_dissolve()
        end
        if not from_debuff and next(SMODS.find_card('c_inf_finn_sword')) then
            card:start_dissolve()
        end  
      end
    end,
    in_pool = function() return false end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{
    key = 'huntress',
    loc_txt = {
        name = '{V:1}Huntress Wizard',
        text = {
            'Gives {C:white,X:money}$#1#{} at end of round.',
            'Amount given is doubled after',
            'defeating any {C:attention}boss blind{}.',
            'If {C:blue}Finn The Human{} is present:',
            'Gives {C:white,X:mult}X#1#{} Mult which is also doubled',
            'after defeating any {C:attention}boss blind{}.'
        }
    },
    atlas = 'Huntress',
    rarity = 3,
    cost = 12,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = { x = 0, y = 0},
    credit = {
        art = 'Adventure Time',
        code = 'Pink Focalors',
        concept = 'Pink Focalors',
    },
    config = { 
        extra = {
            finn = 2,
        } 
    },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.finn, colours = { HEX('c64736') }
        } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and G.GAME.blind.boss then
            card.ability.extra.finn = card.ability.extra.finn * 2
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.EDITION
            }
        end
        if #SMODS.find_card('j_inf_finn') > 0 then
            if context.cardarea == G.jokers and context.joker_main then
                return {
                    message = '...',
                    x_mult = card.ability.extra.finn,
                    colour = G.C.EDITION
                }, true
            end
        end
    end,
    calc_dollar_bonus = function(self, card)
        return card.ability.extra.finn
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_huntress' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{
    key = 'anchor',
    loc_txt = {
        name = '{C:inf_steel}Anchor',
        text = {
            '{C:green}Level up{} most played hand when',
            'most played hand is played.'
        }
    },
    atlas = 'Placeholder',
    rarity = 2,
    cost = 10,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = { x = 0, y = 0 },
    credit = {
        art = 'onyxenon_404',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    calculate = function(self, card, context)
        if context.before and context.main_eval 
        and context.scoring_name == G.GAME.current_round.most_played_poker_hand then
            return {
                level_up = true,
                message = localize('k_level_up_ex'),
                colour = G.C.EDITION
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_anchor' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{
    key = 'redo',
    loc_txt = {
        name = 'Redo Button',
        text = {
            '{C:attention}-#1#{} Ante when {C:green}sold{}.'
        }
    },
    atlas = 'Placeholder',
    rarity = 1,
    cost = 6,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = { x = 0, y = 0 },
    credit = {
        art = 'onyxenon_404',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            deduction = 1,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.deduction } }
    end,
    calculate = function(self, card, context)
        if context.selling_self then
            ease_ante(-card.ability.extra.deduction)
            G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante or G.GAME.round_resets.ante
            G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante - card.ability.extra.deduction
            -- Apply hand change (NOT)
            --G.GAME.round_resets.hands = G.GAME.round_resets.hands - card.ability.extra.deduction
            --ease_hands_played(-card.ability.extra.deduction)
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_redo' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ --For Those Who Come After (Expedition 33 reference)
    key = 'expedition',
    loc_txt = {
        name = '{C:dark_edition}For Those Who Come After',
        text = {
            '{C:attention}+#1# {C:red}Hands{} if played {C:attention}#2#{}',
            '#3#',

        }
    },
    atlas = 'Placeholder',
    rarity = 3,
    cost = 33,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'Pink Focalors',
    },
    config = {
        extra = {
            hands = 1,

        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.hands, 'poker hand', 'has already been played this round.' } }
    end,
    calculate = function(self, card, context)
        if context.joker_main
        and G.GAME.hands[context.scoring_name] 
        and G.GAME.hands[context.scoring_name].played_this_round > 1
        and not context.blueprint then
            G.E_MANAGER:add_event(Event({
                blocking = false,
                func = function()
                    G.GAME.round_resets.hands = G.GAME.round_resets.hands + card.ability.extra.hands
                    ease_hands_played(card.ability.extra.hands)
                    return true
                end
            }))
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_expedition' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}

SMODS.Joker { -- Padparadscha
    key = "padparadscha",
    unlocked = true,
    blueprint_compat = true,
    discovered = true,
    eternal_compat = true,
    perishable_compat = true,
    loc_txt = {
        name = '{V:1}Padparadscha',
        text = {
            '{C:attention}#2#{} the first two played cards.',
            '{V:1,s:0.8,E:1}Everyone, a wondrous prediction has come before me.',
        }
    },
    atlas = 'Placeholder',
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    rarity = 1,
    cost = 5,
    pos = { x = 0, y = 0 },
    config = { extra = { repetitions = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.repetitions, 'Retriggers', colours = { HEX('fe6142') } } }
    end,
    calculate = function(self, card, context)
        if context.repetition 
        and context.cardarea == G.play 
        and context.other_card == context.scoring_hand[1] then
            return {
                repetitions = card.ability.extra.repetitions,
                --Card.speak(pad_quotes, G.C.MONEY)
            }
        end
        if context.repetition 
        and context.cardarea == G.play 
        and context.other_card == context.scoring_hand[2] then
            return {
                repetitions = card.ability.extra.repetitions
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_padparadscha' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
        --[[badges[#badges + 2] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )]] -- just testing badges
    end,
}

SMODS.Joker{ --Reunited (Ruby & Sapphire's Wedding)
    key = 'reunited',
    loc_txt = {
        name = '{C:dark_edition}Reunited',
        text = {
            'Scored {C:hearts}#2#{} cards give {C:white,X:mult}X#1#{} Mult.',
            'Scored {C:clubs}#3#{} cards give {C:white,X:chips}X#1#{} Chips.',
            '{C:hearts,s:0.8,E:1}Then by the power vested in me',
            '{C:hearts,s:0.8,E:1}by the state of Delmarva,',
            '{C:hearts,s:0.8,E:1}I now pronounce you...',
            '{C:tarot,s:0.8,E:1}Garnet!',
            '{C:legendary,s:0.7,E:1}- From \"Reunited\"',
        }
    },
    atlas = 'Placeholder',
    rarity = 3,
    cost = 9,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'Pink Focalors',
    },
    config = {
        extra = {
            x_mult_chips = 2,
            suit = 'Hearts', 
            suit2 = 'Clubs', 
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.x_mult_chips,
        localize(card.ability.extra.suit, 'suits_singular'), 
        localize(card.ability.extra.suit2, 'suits_singular') } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and
            context.other_card:is_suit(card.ability.extra.suit) then
            return {
                x_mult = card.ability.extra.x_mult_chips
            }
        end
        if context.individual and context.cardarea == G.play and
            context.other_card:is_suit(card.ability.extra.suit2) then
            return {
                x_chips = card.ability.extra.x_mult_chips
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_reunited' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}

SMODS.Joker{ -- Galaxy Warp
    key = 'galaxy_warp',
    loc_txt = {
        name = '{C:dark_edition}Galaxy Warp',
        text = {
            '{C:white,X:mult}X#3#{} Mult.',
            '{C:green}#1# in #2#{} chance of creating a',
            '{C:edition,E:1}#4#{} voucher',
            'at end of round.',
            '{C:inactive,s:0.8}#4#:{} {C:attention,s:0.8}-#1#{} {C:inactive,s:0.8}Ante.'
        }
    },
    atlas = 'Placeholder',
    rarity = 3,
    cost = 7,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = "aaceofhearts",
        code = "Pink Focalors",
        concept = "Pink Focalors"
    },
    config = {
        extra = {
            odds = 10,
            max = 10000,
            min = 1,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { (
        G.GAME and G.GAME.probabilities.normal or 1),
        card.ability.extra.odds,
        pseudorandom('galaxy_warp2', card.ability.extra.min, card.ability.extra.max),
        'Warp Pad'
    } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if pseudorandom('galaxy_warp') < G.GAME.probabilities.normal / card.ability.extra.odds then
                G.E_MANAGER:add_event(Event({ func = function()
                    Card.apply_to_run(nil, G.P_CENTERS['v_inf_warp_glyph'])
                    return true
                end }))
                return { message = 'SWOOOOSH!' }
            end
        end
        if context.joker_main then
            return {
                x_mult = pseudorandom('galaxy_warp2', card.ability.extra.min, card.ability.extra.max),
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_galaxy_warp' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}
-- instead of making this the joker's ability, i just used VanillaRemade's Hieroglyph code
SMODS.Voucher {
    key = 'warp_glyph',
    atlas = 'Placeholder',
    credit = {
        art = "aaceofhearts",
        code = "Pink Focalors",
        concept = "Pink Focalors"
    },
    pos = { x = 0, y = 0 },
    config = { extra = { deduction = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.deduction } }
    end,
    --[[process_loc_text = function(self)
        --use another planet's loc txt instead
        local target_text = G.localization.descriptions[self.set]['v_hieroglyph'].text
        SMODS.Consumable.process_loc_text(self)
        G.localization.descriptions[self.set][self.key].text = target_text
    end,
    generate_ui = 0,]]
    loc_txt = {
        ['en-us'] = {
            name = '{C:dark_edition}Warp Pad',
            text = {
                '{C:attention}-#1#{} Ante',
            }
        }
    },
    redeem = function(self, card)
        -- Apply ante change
        ease_ante(-card.ability.extra.deduction)
        G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante or G.GAME.round_resets.ante
        G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante - card.ability.extra.deduction
        -- Apply hand change (NOT)
        --G.GAME.round_resets.hands = G.GAME.round_resets.hands - card.ability.extra.deduction
        --ease_hands_played(-card.ability.extra.deduction)
    end,
    in_pool = function()
        return false, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ --Cheese
    key = 'cheese',
    loc_txt = {
        name = '{C:diamonds}Cheese',
        text = {
            '{C:white,X:mult}X#1#{} Mult when a card of',
            '{V:1}#2#{} suit is scored.',
        }
    },
    atlas = 'Placeholder',
    rarity = 3,
    cost = 9,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            max = 1000,
            min = 1,
        }
    },
    loc_vars = function(self, info_queue, card)
        local suit = (G.GAME.current_round.vremade_ancient_card or {}).suit or 'Spades'
        return { vars = { pseudorandom('cheese', card.ability.extra.min, card.ability.extra.max), localize(suit, 'suits_singular'), colours = { G.C.SUITS[suit] } } } 
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_suit(G.GAME.current_round.vremade_ancient_card.suit) then
            return {
                x_mult = pseudorandom('cheese', card.ability.extra.min, card.ability.extra.max)
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_cheese' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}
local function reset_vremade_ancient_card() -- i'll admit, i got lazy with this one
    G.GAME.current_round.vremade_ancient_card = G.GAME.current_round.vremade_ancient_card or { suit = 'Spades' }
    local ancient_suits = {}
    for k, v in ipairs({ 'Spades', 'Hearts', 'Clubs', 'Diamonds' }) do
        if v ~= G.GAME.current_round.vremade_ancient_card.suit then ancient_suits[#ancient_suits + 1] = v end
    end
    local ancient_card = pseudorandom_element(ancient_suits, 'vremade_ancient' .. G.GAME.round_resets.ante)
    G.GAME.current_round.vremade_ancient_card.suit = ancient_card
end
SMODS.Joker{ --Deceitful Joker
    key = 'deceitful',
    loc_txt = {
        name = 'Deceitful Joker',
        text = {
            '{C:attention}-#1#{} {C:blue}Hands',
            '{C:white,X:mult}X#2#{} Mult if played hand',
            'contains a {C:attention}#3#{}.',
        }
    },
    atlas = 'Placeholder',
    rarity = 3,
    cost = 3,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            deduction = 1,
            x_mult = 3,
            type = 'Two Pair',
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.deduction, card.ability.extra.x_mult, localize(card.ability.extra.type, 'poker_hands') } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and next(context.poker_hands[card.ability.extra.type]) and not context.blueprint then
            return {
                x_mult = card.ability.extra.x_mult,
            }
        end
    end,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands - card.ability.extra.deduction
        ease_hands_played(-card.ability.extra.deduction)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + card.ability.extra.deduction
        ease_hands_played(card.ability.extra.deduction)
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_deceitful' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Sorrowful Joker
    key = 'sorrowful',
    loc_txt = {
        name = 'Sorrowful Joker',
        text = {
            '{C:attention}-#1#{} {C:red}Discards',
            '{C:white,X:dark_edition}^#2#{} Mult'
        }
    },
    atlas = 'Placeholder',
    rarity = 2,
    cost = 4,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            deduction = 4,
            e_mult = 4,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.deduction, card.ability.extra.e_mult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and not context.blueprint then
            return {
                e_mult = card.ability.extra.e_mult,
            }
        end
    end,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - card.ability.extra.deduction
        ease_discard(-card.ability.extra.deduction)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + card.ability.extra.deduction
        ease_discard(card.ability.extra.deduction)
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_sorrowful' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}
local abyss_death = 10000
SMODS.Joker{ -- used the code for Stopwatch from Astronomica
    key = 'abyss',
    loc_txt = {
        name = '{C:dark_edition}The Abyss',
        text = {
            'Gains {C:white,X:chips}X#2#{} chips {C:attention}every second{}.',
			--'{C:attention}second{} that the game has been open',
			'{C:inactive}(Currently {C:white,X:chips}X#1#{C:inactive} chips)',
            '{C:dark_edition,s:0.8,E:1}#3#{}',
            '{C:dark_edition}#4#'
        }
    },
    atlas = 'Placeholder',
    pos = {x = 0, y = 0},
	rarity = 4,
    cost = 25,
	blueprint_compat = true,
    unlocked = true,
    discovered = true,
    eternal_compat = true,
    perishable_compat = true,
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'maxwellthebrazilianguy',
    },
	config = {
		extra = {
			chips = 1,
			chip_mod = 0.01
		}
	},
	loc_vars = function(self, info_queue, card)
		return {
			vars = { card.ability.extra.chips,
            card.ability.extra.chip_mod,
            'Don\'t stare for too long...',
            abyss_death - love.timer.getTime()
        }
	}
	end,
	update = function(self, card, dt)
		local time_elapsed = love.timer.getTime() -- Get the time since the game started
		card.ability.extra.chips = ((math.floor(time_elapsed/1) * card.ability.extra.chip_mod) + 1)--/1 means per second, /60 would mean per minute
        if math.floor(time_elapsed/1) > abyss_death then 
            G.E_MANAGER:add_event(Event({
                blocking = false,
                func = function()
                    card:start_dissolve()
                    --[[G.GAME.chips = (0 - G.GAME.blind.chips)
                    G.STATE = G.STATES.HAND_PLAYED
                    G.STATE_COMPLETE = true
                    end_round()]]
                    return true
                end
            }))
            G.GAME.pool_flags.abyss_died = true
        end
        --[[if G.GAME.pool_flags.abyss_died then
            return {
                message = 'The Abyss Departs...',
                colour = G.C.DARK_EDITION
            }
        end]]
	end,
	calculate = function(self, card, context)
		if context.joker_main and card.ability.extra.chips > 0 then
			return {
				message = localize { type = 'variable', key = 'a_chips', vars = { card.ability.extra.chips } },
				x_chips = card.ability.extra.chips,
				colour = G.C.CHIPS
			}
		end
	end,
    in_pool = function(self, current_shop_jokers, shop_level)
        return not G.GAME.pool_flags.abyss_died
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Vicious Mockery
    key = 'mockery',
    loc_txt = {
        name = '{C:tarot}Vicious Mockery',
        text = {
            '{C:chips}+#1#{} Chips when a {C:attention}#2#{}',
            'of any suit is scored',
        }
    },
    atlas = 'Placeholder',
    rarity = 1,
    cost = 5,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            chips = 60,
            card_id = 5, 
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips, card.ability.extra.card_id } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if context.other_card:get_id() == card.ability.extra.card_id then
                return {
                    chips = card.ability.extra.chips,
                }
            end
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_mockery' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- 440 Hertz
    key = '440hz',
    loc_txt = {
        name = 'A=440 Hertz',
        text = {
            '{C:chips}+#1#{} Chips when an {C:attention}Ace',
            'is scored.',
        }
    },
    atlas = 'Placeholder',
    rarity = 1,
    cost = 7,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            chips = 40,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if context.other_card:get_id() == 14 then
                return {
                    chips = card.ability.extra.chips,
                }
            end
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_440hz' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}

SMODS.Joker{ -- Analog Horror
    key = 'analog',
    loc_txt = {
        name = '{C:tarot}Analog Horror',
        text = {
            '{C:chips}+#1#{} Chips when a {C:attention}6',
            'is scored.',
            --'{C:attention}blind{} is defeated.',
        }
    },
    atlas = 'Placeholder',
    rarity = 3,
    cost = 5,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            chips = 635,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if context.other_card:get_id() == 6 then
                return {
                    chips = card.ability.extra.chips,
                }
            end
        end
        if context.joker_main and G.GAME.pool_flags.abyss_died then
            return {
                e_chips = TIME * .01,
                e_mult = TIME,
                message = 'The Abyss is gone...?',
                colour = G.C.DARK_EDITION
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_analog' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}

SMODS.Joker{ -- Judgement Card
    key = 'judge',
    loc_txt = {
        name = '{C:dark_edition}Judgement Card',
        text = {
            'Adds the {C:attention}#1#{} edition',
            'to a random Joker when any',
            '{C:attention}#2#{} is defeated.',
        }
    },
    atlas = 'Judgement',
    rarity = 3,
    cost = 4,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { 'Polychrome', 'blind' } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round 
        and not context.repetition 
        and not context.individual 
        and not context.game_over then
            local pool = {}
            for _, j in ipairs(G.jokers.cards) do
                if not j.edition then
                    table.insert(pool, j)
                end
            end
            if #pool > 0 then
                local choice = pseudorandom_element(pool)
                choice:set_edition('e_polychrome', true)
                choice:juice_up(0.5, 0.5)
            end
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_judge' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Card Sleeve
    key = 'sleeve',
    loc_txt = {
        name = 'Card Sleeve',
        text = {
            '{C:white,X:mult}X1{} per Joker owned.',
            '{s:0.8}Card Sleeve Included',
            '{C:inactive}Currently{} {C:white,X:mult}X#1#{} {C:inactive}Mult.',
        }
    },
    atlas = 'Sleeve',
    rarity = 3,
    cost = 7,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'aaceofhearts',
    },
    config = {
        extra = {
            x_mult = 1,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { G.jokers and math.max(1, #G.jokers.cards + #SMODS.find_card("j_inf_sleeve", true)) or 1 } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                x_mult = math.max(1,
                    #G.jokers.cards + #SMODS.find_card("j_inf_sleeve", true))
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_sleeve' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}

SMODS.Joker{ -- Glass of Wine
    key = 'wine',
    loc_txt = {
        name = '{C:hearts}Glass of Wine',
        text = {
            '{C:mult}+#1#{} Mult when an',
            '{C:hearts}#2#{} is scored.',
        }
    },
    atlas = 'Wine',
    rarity = 1,
    cost = 4,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            mult = 2,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, 'Ace of Hearts' } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if context.other_card:get_id() == 14 and context.other_card:is_suit('Hearts') then
                return {
                    mult = card.ability.extra.mult,
                }
            end
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_wine' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Grand Nain
    key = 'grand',
    loc_txt = {
        name = '{C:green}Grand Nain',
        text = {
            '{C:white,X:mult}X#3#{} Mult',
            '{C:green}#1# in #2#{} chance of being destroyed.',
            'at end of round.',
        }
    },
    atlas = 'Grand',
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            odds = 500,
            x_mult = 6,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME and G.GAME.probabilities.normal or 1, card.ability.extra.odds, card.ability.extra.x_mult } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if pseudorandom('grand') < G.GAME.probabilities.normal / card.ability.extra.odds then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        -- This replicates the food destruction effect
                        -- If you want a simpler way to destroy Jokers, you can do card:start_dissolve() for a dissolving animation
                        -- or just card:remove() for no animation
                        play_sound('tarot1')
                        card.T.r = -0.2
                        card:juice_up(0.3, 0.4)
                        card.states.drag.is = true
                        card.children.center.pinch.x = true
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.3,
                            blockable = false,
                            func = function()
                                card:remove()
                                return true
                            end
                        }))
                        return true
                    end
                }))
                return {
                    message = localize('k_extinct_ex')
                }
            else
                return {
                    message = localize('k_safe_ex')
                }
            end
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.x_mult
            }
        end
    end,
    in_pool = function(self, args) -- equivalent to `yes_pool_flag = 'vremade_gros_michel_extinct'`
        return G.GAME.pool_flags.gros_michel_extinct
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Anti-Smiley Face
    key = 'anti_smiley',
    loc_txt = {
        name = 'Anti-Smiley Face',
        text = {
            '{C:attention}#2#{} cards each',
            'give {C:mult}+#1#{} Mult when scored.',
        },
    },
    atlas = 'Placeholder',
    rarity = 2,
    cost = 5,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            mult = 5,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, 'Numbered' } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            local v = context.other_card:get_id()
            if v >= 2 and v <= 10 then
                return {
                    mult = card.ability.extra.mult,
                }
            end
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_anti_smiley' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Cymbal
    key = 'cymbal',
    loc_txt = {
        name = 'Cymbal',
        text = {
            '{C:green}#1# in #2#{} chance of creating',
            'an {C:uncommon}Uncommon{} Joker',
            'at end of round.',
        },
    },
    atlas = 'Placeholder',
    rarity = 3,
    cost = 11,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            odds = 4,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME and G.GAME.probabilities.normal or 1, card.ability.extra.odds } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if pseudorandom('cymbal') < G.GAME.probabilities.normal / card. ability.extra.odds then
                local new_card = create_card('Joker', G.jokers, nil, "Uncommon", nil, nil, nil, 'jokers')
                new_card:add_to_deck()
                G.jokers:emplace(new_card)
                new_card:start_materialize()
                G.GAME.joker_buffer = 0
            end
            return {
                message = localize('k_plus_joker'),
                colour = G.C.UNCOMMON
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_cymbal' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Bass Drum
    key = 'bass_drum',
    loc_txt = {
        name = 'Bass Drum',
        text = {
            '{C:green}#1# in #2#{} chance of {C:white,X:chips}X#3#{} Chips',
            'when any card is scored.',
        }
    },
    atlas = 'Placeholder',
    rarity = 1,
    cost = 8,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            odds = 4,
            x_chips = 32,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME and G.GAME.probabilities.normal or 1, card.ability.extra.odds, card.ability.extra.x_chips } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if pseudorandom('drum') < G.GAME.probabilities.normal / card.ability.extra.odds then
                return {
                    x_chips = card.ability.extra.x_chips,
                }
            end
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_bass_drum' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Tungsten Cube
    key = 'wolfram',
    loc_txt = {
        name = '{C:enhanced}Tungsten Cube',
        text = {
            '{C:chips}+#1#{} Chips if played hand',
            'contains a {C:attention}#2#{}.',
        }
    },
    atlas = 'Placeholder',
    rarity = 1,
    cost = 12,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            chips = 150,
            type = 'Pair',
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips, localize(card.ability.extra.type, 'poker_hands') } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and next(context.poker_hands[card.ability.extra.type]) then
            return {
                chips = card.ability.extra.chips
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_wolfram' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}

SMODS.Joker{ -- Weezer Blue Album
    key = 'weezer',
    loc_txt = {
        name = '{C:blue}Weezer Blue Album',
        text = {
            'Played {C:attention}face{} cards give',
            '{C:white,X:mult}X#1#{} Mult when scored.',
        }
    },
    atlas = 'Placeholder',
    rarity = 1,
    cost = 3,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            x_mult = 4,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.x_mult } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_face() then
            return {
                x_mult = card.ability.extra.x_mult
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_bass_weezer' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- "Actually just LSD"
    key = 'lsd',
    loc_txt = {
        name = '{C:edition}Actually just LSD',
        text = {
            'Creates 50 random {C:dark_edition}negative{} {C:attention}Jokers{}.',
            'Creates 1 random {C:dark_edition}negative{} {C:attention}Joker{}',
            'after playing any hand.',
        }
    },
    atlas = 'LSD',
    rarity = 4,
    cost = 99,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    calculate = function(self, card, context)
        if context.joker_main then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    SMODS.add_card({ set = 'Joker', edition = 'e_negative' })
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            delay(0.6)
        end
    end,
    add_to_deck = function(self, card, context)
        G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.4,
        func = function()
            play_sound('timpani')

            -- Spawn 50 negative Jokers
            for i = 1, 50 do
                SMODS.add_card({
                    set     = 'Joker',
                    edition = 'e_negative'
                })
            end

            card:juice_up(0.3, 0.5)
            return true
        end
    }))
    delay(0.6)
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_lsd' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Snare Drum
    key = 'drum',
    loc_txt = {
        name = 'Snare Drum',
        text = {
            '{C:green}#1# in #2#{} chance of {C:chips}+#3#{} Chips',
            'when any card is {C:attention}scored{}.',
        },
    },
    atlas = 'Drum',
    rarity = 1,
    cost = 8,
    config = {
        extra = {
            odds = 4,
            chips = 32,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = {G.GAME and G.GAME.probabilities.normal or 1, card.ability.extra.odds, card.ability.extra.chips} }
    end,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if pseudorandom('drum') < G.GAME.probabilities.normal / card.ability.extra.odds then
                return {
                    chips = card.ability.extra.chips,
                }
            end
        end
        
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_drum' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Comedy and Tragedy (basically just use Gros Michel's code for the self destruction effect)
    key = 'candt',
    loc_txt = {
        name = '{C:edition}Comedy{} & {C:dark_edition}Tragedy',
        text = {
            '{C:green}#1# in #2#{} chance of {C:white,X:mult}X#3#{} Mult.',
            '{C:green}#1# in #2#{} chance of being destroyed',
            'at end of round.',
        }
    },
    atlas = 'c&t',
    rarity = 3,
    cost = 3,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            odds = 2,
            x_mult = 1000,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { (G.GAME and G.GAME.probabilities.normal or 1), card.ability.extra.odds, card.ability.extra.x_mult} }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            if pseudorandom('inf_c&t') < G.GAME.probabilities.normal / card.ability.extra.odds then
                return {
                    x_mult = card.ability.extra.x_mult,
                }
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if pseudorandom('inf_c&t') < G.GAME.probabilities.normal / card.ability.extra.odds then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        -- This replicates the food destruction effect
                        -- If you want a simpler way to destroy Jokers, you can do card:start_dissolve() for a dissolving animation
                        -- or just card:remove() for no animation
                        play_sound('tarot1')
                        card.T.r = -0.2
                        card:juice_up(0.3, 0.4)
                        card.states.drag.is = true
                        card.children.center.pinch.x = true
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.3,
                            blockable = false,
                            func = function()
                                card:remove()
                                return true
                            end
                        }))
                        return true
                    end
                }))
                G.GAME.pool_flags.broken_mask = true
                return {
                    message = 'Broken!'
                }
            else
                return {
                    message = 'Intact!'
                }
            end
        end
    end,
    in_pool = function(self, args) -- equivalent to `no_pool_flag = 'vremade_gros_michel_extinct'`
        return not G.GAME.pool_flags.broken_mask
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Pi Joker
    key = 'pi',
    loc_txt = {
        name = 'Pi Joker',
        text = {
            '{C:white,X:mult}X#1#{} Mult when a 3, Ace, 4, 5 or 9 is {C:attention}scored{}.',
        },
    },
    atlas = 'PiJoker',
    rarity = 2,
    cost = 7.28,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'onyxenon_404',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            x_mult = 3.14159,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.x_mult } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if context.other_card:get_id() == 3 or
               context.other_card:get_id() == 14 or
               context.other_card:get_id() == 4 or
               context.other_card:get_id() == 5 or
               context.other_card:get_id() == 9 then
                return {
                    x_mult = card.ability.extra.x_mult,
                }
            end
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_pi' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{ -- Golden Ratio
    key = 'golden',
    loc_txt = {
        name = '{C:money}Golden Ratio',
        text = {
            'Gains {C:white,X:mult}X#2#{} when a {C:gold}gold{} card is {C:attention}scored{}.',
            '{C:inactive}Currently {C:white,X:mult}X#1#{} {C:inactive}Mult.',
        },
    },
    atlas = 'Placeholder',
    rarity = 3,
    cost = 12,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'onyxenon_404',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            x_mult = 1,
            x_mult_gain = 1.61,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.x_mult, card.ability.extra.x_mult_gain } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card, 'm_gold') then
                card.ability.extra.x_mult = card.ability.extra.x_mult + card.ability.extra.x_mult_gain
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.MULT
                }
            end
        end
        if context.joker_main then
            return {
                x_mult = card.ability.extra.x_mult,
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_golden' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{
    key = 'factorial',
    loc_txt = {
        name = 'Factorial',
        text = {
            '{C:white,X:dark_edition}10!{} Mult'
        }
    },
    atlas = 'Factorial',
    rarity = 4,
    cost = 25,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = { x = 0, y = 0 },
    credit = {
        art = 'onyxenon_404',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },    
    config = { extra = { factorial = 3628800 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.factorial } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                message = '10!',
                x_mult = card.ability.extra.factorial
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        return true
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

SMODS.Joker{
    key = 'fof',
    loc_txt = {
        name = 'First of Fours',
        text = {
            '{C:green}#1# in #2#{} chance of creating a',
            '{C:tarot}Wheel of Fortune{} when',
            'defeating boss blind.',
            'Gains {C:white,X:mult}X#4#{} Mult when any',
            '{C:tarot}Wheel of Fortune{} {C:attention}fails{}.',
            '{C:inactive}Currently {C:white,X:mult}X#3#{} {C:inactive}Mult.'
        }
    },
    atlas = 'FoF',
    rarity = 3,
    cost = 10,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = { x = 0, y = 0 },
    credit = {
        art = 'creator.png',
        code = 'Pink Focalors',
        concept = 'creator.png',
    },    
    config = { extra = { odds = 4, mult = 1, mult_gain = 1.5 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { (G.GAME and G.GAME.probabilities.normal or 1), card.ability.extra.odds, card.ability.extra.mult, card.ability.extra.mult_gain } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round 
        and context.game_over == false 
        and context.main_eval and G.GAME.blind.boss then
            if pseudorandom('FoF') < G.GAME.probabilities.normal / card.ability.extra.odds then
                G.E_MANAGER:add_event(Event({ func = function()
                    SMODS.add_card{ key = "c_wheel_of_fortune", stickers = {"eternal"} }
                    return true
                end }))
                return { message = '!' }
            end
        end
        if context.using_consumeable and not context.blueprint
        and context.consumeable.ability.name == "The Wheel of Fortune" then
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_gain
            return {
                message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.mult } }
            }
        end
        if context.joker_main then
            return {
                x_mult = card.ability.extra.mult
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        return true
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}

function SMODS.current_mod.reset_game_globals(run_start)
    --reset_vremade_mail_rank()    -- See Mail-In Rebate
    reset_vremade_ancient_card() -- See Ancient Joker
    --reset_vremade_castle_card()  -- See Castle
    --reset_vremade_idol_card()    -- See The Idol
end

--- Code below this line is experimental and unstable.
--- 
--- 
--[[SMODS.Consumable {
    key = 'not_lsd',
    set = 'Spectral',
    atlas = 'Placeholder',
    cost = 99,
    pos = { x = 0, y = 0 },
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('timpani')

                -- Spawn 50 negative Jokers
                for i = 1, 50 do
                    SMODS.add_card({
                        set     = 'Joker',
                        edition = 'e_negative'
                    })
                end

                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.jokers and #G.jokers.cards < G.jokers.config.card_limit
    end,
    loc_txt = {
        name = '{C:edition}Actually just LSD',
        text = {
            'Creates 50 random {C:dark_edition}negative{} {C:attention}Jokers{}.',
        }
    },
    credit = {
        art = 'onyxenon_404',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}]]
--[[SMODS.Joker{
    key = 'insane',
    loc_txt = {
        name = '{C:edition}Insane Blueprint',
        text = {
            '{C:attention}Copies{} the ability of left-most Joker',
            'and the Joker to the',
            'right of this Joker.',
        }
    },
    atlas = 'Placeholder',
    rarity = 4,
    cost = 14,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'onyxenon_404',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    calculate = function(self, card, context)
        local other_joker = nil
        for i = 1, #G.jokers.cards do
            if G.jokers.cards[i] == card then other_joker = G.jokers.cards[i + 1] end
        end
        return SMODS.blueprint_effect(card, other_joker, context)
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}]]
--[[SMODS.Joker{ -- Pure Insanity
    key = 'insanity',
    loc_txt = {
        name = '{C:dark_edition}The Embodiment of Pure Insanity',
        text = {
            '{C:attention}Destroys{} a random Joker',
            'at round start in exchange',
            'for {C:white,X:mult}X#1#{} Mult.',
        },
    },
    atlas = 'Placeholder',
    rarity = 4,
    cost = 0,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
    config = {
        extra = {
            x_mult = 1000,
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.x_mult } }
    end,
    calculate = function(self, card, context)
        if context.setting_blind and not context.blueprint then
            local destructable_jokers = {}
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] ~= card and not G.jokers.cards[i].ability.eternal and not G.jokers.cards[i].getting_sliced then
                    destructable_jokers[#destructable_jokers + 1] =
                        G.jokers.cards[i]
                end
            end
            local joker_to_destroy = pseudorandom_element(destructable_jokers, 'insanity')
            if joker_to_destroy then
                joker_to_destroy.getting_sliced = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        (context.blueprint_card or card):juice_up(0.8, 0.8)
                        joker_to_destroy:start_dissolve({ G.C.RED }, nil, 1.6)
                        return true
                    end
                }))
            end
            return { message = 'Destroying!' }
        end
        if context.joker_main then
            return {
                x_mult = card.ability.extra.x_mult
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_insanity' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,
}]]
--[[SMODS.Joker{ --Republic
    key = 'republic',
    loc_txt = {
        name = '{C:rare}Republic',
        text = {
            'If {C:attention}first hand{} of round',
            'is a single {C:attention}King{}, destroy it and',
            'create a random {C:rare}Rare{} Joker.',
        }
    },
    atlas = 'Placeholder',
    rarity = 2,
    cost = 7,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'aaceofhearts',
        code = 'Pink Focalors',
        concept = 'aaceofhearts',
    },
    calculate = function(self, card, context)
        if context.destroy_card and not context.blueprint then
            if #context.full_hand == 1 and context.destroy_card == context.full_hand[1] 
            and context.full_hand[1]:get_id() == 13 and G.GAME.current_round.hands_played == 0 then
                local new_card = create_card('Joker', G.jokers, nil, "Rare", nil, nil, nil, 'jokers')
                new_card:add_to_deck()
                G.jokers:emplace(new_card)
                new_card:start_materialize()
                G.GAME.joker_buffer = 0
            end
            return {
                message = localize('k_plus_joker'),
                colour = G.C.RARE
            }
        end
    end,
    in_pool = function(self, current_shop_jokers, shop_level)
        for _, owned in ipairs(current_shop_jokers or {}) do
            if owned.key == 'j_inf_republic' then
                return false, { allow_duplicates = false }
            end
        end
        return true, { allow_duplicates = false }
    end,
    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}]]
--[[SMODS.Joker{
    key = 'insane',
    loc_txt = {
        name = '{C:edition}Insane Blueprint',
        text = {
            '{C:attention}Copies{} the ability of left-most Joker',
            'and the Joker to the',
            'right of this Joker.',
        }
    },
    atlas = 'Insane',
    rarity = 4,
    cost = 14,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 0, y = 0},
    credit = {
        art = 'onyxenon_404',
        code = 'Pink Focalors',
        concept = 'onyxenon_404',
    },
calculate = function(self, card, context)
    local results = {}

    -- 1) Retrigger effect against the *leftmost* Joker (index 1), and colour it RED
    local leftmost = G.jokers.cards[1]
    if leftmost and leftmost ~= card then
        local effL = SMODS.blueprint_effect(card, leftmost, context)
        if effL then
            effL.colour = G.C.RED
            table.insert(results, effL)
        end
    end

    -- 2) Retrigger effect against the Joker immediately to this card’s right
    for i, j in ipairs(G.jokers.cards) do
        if j == card then
            local right = G.jokers.cards[i + 1]
            if right then
                local effR = SMODS.blueprint_effect(card, right, context)
                if effR then
                    table.insert(results, effR)
                end
            end
            break
        end
    end

    -- Return a list of effects; engine should apply each in turn
    return results
end,

    set_badges = function(self, card, badges)
        badges[#badges + 1] = create_badge(
            "NAN-INF",          -- Text displayed on the badge
            G.C.PURPLE,          -- Badge background color
            G.C.EDITION,           -- Text color
            1                    -- Scaling factor (default size)
        )
    end,

}]]