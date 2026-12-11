-- Register interfaces here that either have completely broken dragging or their hitbox is the wrong size.
-- This will replace the in-game window movement code with our custom one to fix them.
-- Best case, these should be fixed in-game since this is game bugs but adding them here is better than nothing

-- Standard MODAL_WINDOW, FULLMODAL_WINDOW and MES_WINDOW hosts are detected.
-- Standard sibling names (_CONTENT, _BACKGROUND, _BORDER, _CLOSE_BUTTON) are
-- resolved automatically. A nonstandard interface can use a table instead:
-- [id.Component.EXAMPLE__WINDOW] = {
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
        [id.Component.MODAL_CHOICE__MODAL_DIALOG_WINDOW] = true, -- Regular multi-choice selection window
        [id.Component.CHOICE_V2__WINDOW] = true, -- Chatbox-based selection window
        [id.Component.FAIRYRINGS__MAINMODAL_WINDOW] = true, -- Fairy Rings
        [id.Component.CONSTRUCTION_HOUSE_FURNITURE_PORTAL_NEXUS__MAINMODAL_WINDOW] = true, -- Portal Nexus

        -- Interfaces that need custom dragging because they're utterly broken in-game
        [id.Component.TELEPORT_LIST__MAINMODAL_WINDOW] = true,                  -- Jewellery Box, fully broken drag
        [id.Component.NECRO_RITUAL_RECIPE_SELECTION__MAINMODAL_WINDOW] = true,  -- Necromancy Rituals, fully broken drag
        [id.Component.MS_SMITHING_MAKEX__MAINMODAL_WINDOW] = true,              -- Smithing interface, not draggable at all

    },
    optional = {
        -- Interfaces that have _way_ too large hitboxes due to the interface category they've been grouped into
        -- These fixes can be conditionally enabled through the settings because in order to fix them, they need to be detached from
        -- that category which might not be desired
        [id.Component.THAS_LODESTONE_MAP__LODESTONE_WINDOW] = true,             -- Lodestone Map, too large hitbox
        [id.Component.ARCH_RELIC_MANAGEMENT__MAINMODAL_WINDOW] = true,          -- Archaeology Relic management, too large hitbox
        [id.Component.ARCH_RESEARCH_MANAGEMENT__MAINMODAL_WINDOW] = true,       -- Archaeology Research Management, too large hitbox
        [id.Component.DIV_CONVERTING__MODAL_DIALOG_WINDOW] = true,              -- Divination Conversion settings, too large hitbox
        [id.Component.SKILL_TREE__MAINMODAL_WINDOW] = true,                     -- Necromancy Skill tree, too large hitbox
        [id.Component.MISC_BOTH_MANAGE__MAINMODAL_WINDOW] = true,               -- Miscellania management, too large hitbox
        [id.Component.MAGIC_CARPET__WINDOW] = true,                             -- Magic carpet, too large hitbox
        [id.Component.REWARDSHOP__MAINMODAL_WINDOW] = true,                     -- Reward shop, too large hitbox
    }
}
