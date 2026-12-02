-- Other planes, caves, quest sequences and locations outside this crop stay in
-- the native-action side list rather than being assigned a misleading map point.
-- Optional size sets the resting icon size in pixels (default 40).
-- Optional icon selects "regular.down" (default), "regular.up", "regular.left",
-- "regular.right" or "special.poh". The pin tip stays on the destination point.
-- Optional hotkeyOffset = { x = 10, y = -20 } (the default) positions the orb relative to
-- the marker's centre in UI pixels; positive x moves right, positive y moves down.
return {
    AIQ = { x = 279, y = 195 }, -- Mudskipper Point
    AIR = { x = 194, y = 157 }, -- Island south of Witchaven
    AJR = { x = 220, y = 55  }, -- Fremennik Slayer Dungeon
    AJQ = { x = 335, y = 175 }, -- Dorgesh-Kaan
    AJS = { x = 130, y = 0, icon = "regular.up", hotkeyOffset = { x = 15, y = 10 } }, -- Penguin island
    AKQ = { x = 83,  y = 50  }, -- Piscatoris
    AKS = { x = 160, y = 241 }, -- Feldip Hills
    AKP = { x = 575, y = 275, icon = "special.poh", size = 80, hotkeyOffset = { x = 25, y = -25 } }, -- Your House
    ALP = { x = 130, y = 218 }, -- Gu'Tanoth
    ALR = { x = 314, y = 50  }, -- Abyss
    ALQ = { x = 457, y = 86  }, -- Haunted Woods
    ALS = { x = 179, y = 90  }, -- McGrubor's Wood
    BIP = { x = 398, y = 133 }, -- Polypore Dungeon island
    BIQ = { x = 353, y = 205 }, -- Kalphite Hive
    BIS = { x = 177, y = 137 }, -- Ardougne zoo
    BJP = { x = 380, y = 72  }, -- Fort Forinthry
    BJS = { x = 0,   y = 188, icon = "regular.left" }, -- Lost Grove
    BJQ = { x = 141, y = 83  }, -- Ancient cavern
    BKP = { x = 105, y = 215 }, -- Castle Wars / Feldip Hills
    BKR = { x = 425, y = 114 }, -- Mort Myre
    BKS = { x = 585, y = 170 }, -- Havenhythe, Inanna's Shrine
    BLR = { x = 196, y = 119 }, -- Legends' Guild
    BLP = { x = 237, y = 180 }, -- TzHaar City
    CIQ = { x = 147, y = 186 }, -- South of Tree Gnome Village
    CJR = { x = 204, y = 64  }, -- Sinclair Mansion
    CJS = { x = 255, y = 250 }, -- Kharazi Jungle
    CIP = { x = 150, y = 0, icon = "regular.up", hotkeyOffset = { x = 15, y = 10 } }, -- Miscellania
    CKQ = { x = 312, y = 310 }, -- Menaphos
    CKR = { x = 231, y = 230 }, -- South of Tai Bwo Wannai
    CKS = { x = 412, y = 92  }, -- West of Canifis
    CLP = { x = 305, y = 167 }, -- Island south of Draynor
    CLR = { x = 212, y = 300 }, -- Ape Atoll
    CLS = { x = 189, y = 202 }, -- Hazelmere's island
    DIS = { x = 308, y = 189 }, -- Wizards' Tower
    DIP = { x = 497, y = 248 }, -- Mos Le'Harmless
    DJP = { x = 177, y = 166 }, -- Tower of Life
    DJR = { x = 189, y = 59  }, -- West of Sinclair Mansion
    DJS = { x = 33,  y = 115 }, -- Amlodd district
    DKP = { x = 255, y = 200 }, -- North of Ship Yard
    DKR = { x = 318, y = 90  }, -- Edgeville / Grand Exchange
    DKS = { x = 210, y = 20, hotkeyOffset = { x = 20, y = -10 }  }, -- Polar hunter area
    DKQ = { x = 255, y = 0, icon = "regular.up", hotkeyOffset = { x = 15, y = 10 }  }, -- Glacor Cave
    DLQ = { x = 404, y = 225 }, -- North of Nardah
    DLR = { x = 55,  y = 203 }, -- Poison Waste
    DLP = { x = 616, y = 115, hotkeyOffset = { x = -10, y = -20 } }, -- Havenhythe, Amberfell
    DLS = { x = 440, y = 98  }, -- Myreque Hideout,
    DIQ = { x = 629, y = 157, icon = "regular.right", hotkeyOffset = { x = -10, y = -20 } }, -- Fenmoor
}
