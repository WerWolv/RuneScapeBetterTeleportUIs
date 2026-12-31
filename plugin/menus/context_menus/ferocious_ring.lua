local NativeMiniMenu = require("impl/interfaces/native/mini_menu")
local ModelSlotMenu = require("impl/interfaces/presentations/model_slot_menu")
local wornItems = require("impl/worn_items")

local FerociousRing = ModelSlotMenu.Create(NativeMiniMenu, "wornFerociousRing")

local destinations = {
    [1] = {
        id = "kuradal",
        npcID = id.NPC.SLAYER_MASTER_6_KURADAL,
        animID = id.Seq.HUMAN_READY,
        viewDistance = 400,
        modelOffset = { x = 0, y = 340 },
    },
    [2] = {
        id = "morvran",
        npcID = id.NPC.SLAYER_MASTER_7_IORWERTH,
        animID = id.Seq.ELF_2014_SLAYER_MASTER_IDLE,
        viewDistance = 400,
        modelOffset = { x = 0, y = 310 },
    },
}

function FerociousRing:Define()
    return {
        columns = 2,
        rows = 1,
        scale = 0.65,
        openingSize = { rows = 9, columns = 110 },
        entries = wornItems.Entries({
            [id.Obj.SLAYGUILD_RING_1] = destinations,
            [id.Obj.SLAYGUILD_RING_2] = destinations,
            [id.Obj.SLAYGUILD_RING_3] = destinations,
            [id.Obj.SLAYGUILD_RING_4] = destinations,
            [id.Obj.SLAYGUILD_RING_5] = destinations,
            [id.Obj.SLAYGUILD_RING_CHARGED] = destinations,
        }),
    }
end

return FerociousRing
