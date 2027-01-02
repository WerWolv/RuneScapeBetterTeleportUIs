-- Register interfaces here that either have completely broken dragging or their hitbox is the wrong size.
-- This will replace the in-game window movement code with our custom one to fix them.
-- Best case, these should be fixed in-game since this is game bugs but adding them here is better than nothing

-- Standard MODAL_WINDOW, FULLMODAL_WINDOW and MES_WINDOW hosts are detected.
-- Standard sibling names (_CONTENT, _BACKGROUND, _BORDER, _CLOSE_BUTTON) are
-- resolved automatically from the window's name. A nonstandard interface can use a table instead:
-- EXAMPLE__WINDOW = {
--     host = id.Component.TOPLEVEL_V2__EXAMPLE_WINDOW,
--     content = id.Component.EXAMPLE__CONTENT,
--     close = id.Component.EXAMPLE__CLOSE,
--     frame = { id.Component.EXAMPLE__BORDER },
--     bounds = id.Component.EXAMPLE__BORDER, -- if WINDOW includes invisible padding
--     headerHeight = 32, headerLeft = 8, headerRight = 8,
-- }

return {
    always = {
        -- Interfaces that need custom dragging because of changes made by this plugin
        MODAL_CHOICE__MODAL_DIALOG_WINDOW = true,                            -- Regular multi-choice selection window
        -- Borrow the message host without carrying menu movement back to the chat box.
        CHOICE_V2__WINDOW = { sharePosition = false },
        FAIRYRINGS__MAINMODAL_WINDOW = true,                                 -- Fairy Rings
        CONSTRUCTION_HOUSE_FURNITURE_PORTAL_NEXUS__MAINMODAL_WINDOW = true,  -- Portal Nexus

        -- Interfaces that need custom dragging because they're utterly broken in-game
        TELEPORT_LIST__MAINMODAL_WINDOW = true,                  -- Jewellery Box, fully broken drag
        NECRO_RITUAL_RECIPE_SELECTION__MAINMODAL_WINDOW = true,  -- Necromancy Rituals, fully broken drag
        MS_SMITHING_MAKEX__MAINMODAL_WINDOW = true,              -- Smithing interface, not draggable at all

    },
    optional = {
        -- Interfaces that have _way_ too large hitboxes due to the interface category they've been grouped into
        -- These fixes can be conditionally enabled through the settings because in order to fix them, they need to be detached from
        -- that category which might not be desired
        THAS_LODESTONE_MAP__LODESTONE_WINDOW = true,             -- Lodestone Map
        ARCH_RELIC_MANAGEMENT__MAINMODAL_WINDOW = true,          -- Archaeology Relic management
        ARCH_RESEARCH_MANAGEMENT__MAINMODAL_WINDOW = true,       -- Archaeology Research Management
        DIV_CONVERTING__MODAL_DIALOG_WINDOW = true,              -- Divination Conversion settings
        SKILL_TREE__MAINMODAL_WINDOW = true,                     -- Necromancy Skill tree
        MISC_BOTH_MANAGE__MAINMODAL_WINDOW = true,               -- Miscellania management
        MAGIC_CARPET__WINDOW = true,                             -- Magic carpet
        REWARDSHOP__MAINMODAL_WINDOW = true,                     -- Reward shop
    }
}
