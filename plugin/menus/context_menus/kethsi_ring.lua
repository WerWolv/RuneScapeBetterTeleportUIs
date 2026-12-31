local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local ModelSlotMenu = require("impl/interfaces/presentations/model_slot_menu")
local wornItems = require("impl/worn_items")

local KethsiRing = ModelSlotMenu.Create(NativeMiniMenu, "wornKethsiRing")

local destinations = {
    [1] = {
        id = "adamant",
        nameOverride = "Adamant",
        npcID = id.NPC.ADAMANT_DRAGON,
        animID = id.Seq.DRAGON_UPDATE_09_READY,
        viewDistance = 1600,
        modelOffset = { x = 0, y = 85 },
    },
    [2] = {
        id = "rune",
        nameOverride = "Rune",
        npcID = id.NPC.RUNE_DRAGON,
        animID = id.Seq.DRAGON_UPDATE_09_READY,
        viewDistance = 1600,
        modelOffset = { x = 0, y = 85 },
    },
}

function KethsiRing:Define()
    return {
        columns = 2,
        rows = 1,
        scale = 0.65,
        openingSize = { rows = 9, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.RUNE_DRAGON_KETHSI_RING_1] = destinations,
            [id.Obj.RUNE_DRAGON_KETHSI_RING_2] = destinations,
            [id.Obj.RUNE_DRAGON_KETHSI_RING_3] = destinations,
            [id.Obj.RUNE_DRAGON_KETHSI_RING_4] = destinations,
            [id.Obj.RUNE_DRAGON_KETHSI_RING_5] = destinations,
        }),
    }
end

return KethsiRing
