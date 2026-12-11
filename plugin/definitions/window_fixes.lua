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
    [id.Component.MODAL_CHOICE__MODAL_DIALOG_WINDOW] = true,
    [id.Component.FAIRYRINGS__MAINMODAL_WINDOW] = true,
    -- Native message-window dragging can also move the chat box.
    [id.Component.CHOICE_V2__WINDOW] = true,
    [id.Component.TELEPORT_LIST__MAINMODAL_WINDOW] = true, -- Jewellery Box
    [id.Component.CONSTRUCTION_HOUSE_FURNITURE_PORTAL_NEXUS__MAINMODAL_WINDOW] = true,
    [id.Component.THAS_LODESTONE_MAP__LODESTONE_WINDOW] = true,
}
