local function jewellery(outer, inner)
    return {
        normal = { image = {
            Plugin.resources.icons.jewellery["outer_" .. outer],
            Plugin.resources.icons.jewellery["inner_" .. inner],
        }},
        hovered = { image = {
            Plugin.resources.icons.jewellery["outer_hovered_" .. outer],
            Plugin.resources.icons.jewellery["inner_" .. inner],
        }},
        size = 32,
        shadowColor = 0x00000099,
        shadowColorHovered = 0x00000099
    }
end

-- `image` and `sprite` accept a single resource/ID or an array drawn back-to-front.
-- Layers share the icon's dimensions, e.g. normal = { image = { baseImage, overlayImage } }.
-- The same form works in hovered, disabled and locked states, including sprite = { baseID, overlayID }.
return {
    charterShip = {
        objectID = id.Obj.GRANDTREE_WARSHIP,
        size = 38,
        hoveredSize = 42,
        shadowColor = 0x000000FF
    },
    canoe = {
        modelID = id.Model.HUMAN_ROWBOAT_GENERIC_BOAT_2X4_V1,
        camera = {
            target = { x = 0, y = 100, z = 0 },
            yaw = 35, pitch = 50, distance = 3400, fov = 40,
            nearPlane = 1, farPlane = 10000,
        },
        size = 40,
        hoveredSize = 48,
    },
    menaphosFactions = {
        imperial = {
            normal = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_IMPERIAL_0},
            hovered = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_IMPERIAL_2},
            disabled = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_IMPERIAL_4},
            size = 40,
            imageWidth = 32,
            imageHeight = 20,
            shadowColor = 0x00000099,
            shadowColorHovered = 0x00000099
        },
        merchant = {
            normal = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_MERCHANT_0},
            hovered = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_MERCHANT_2},
            disabled = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_MERCHANT_4},
            size = 40,
            imageWidth = 32,
            imageHeight = 20,
            shadowColor = 0x00000099,
            shadowColorHovered = 0x00000099
        },
        port = {
            normal = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_PORT_0},
            hovered = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_PORT_2},
            disabled = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_PORT_4},
            size = 40,
            imageWidth = 32,
            imageHeight = 20,
            shadowColor = 0x00000099,
            shadowColorHovered = 0x00000099
        },
        worker = {
            normal = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_WORKER_0},
            hovered = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_WORKER_2},
            disabled = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_WORKER_4},
            size = 40,
            imageWidth = 32,
            imageHeight = 20,
            shadowColor = 0x400000FF,
            shadowColorHovered = 0x400000FF,
        },
    },
    elfClans = {
        amlodd = {
            sprite = id.Sprite.AIF_ELF_CITY_CLAN_ICONS_0,
            size = 40,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        cadarn = {
            sprite = id.Sprite.AIF_ELF_CITY_CLAN_ICONS_5,
            size = 40,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        crwys = {
            sprite = id.Sprite.AIF_ELF_CITY_CLAN_ICONS_2,
            size = 40,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        hefin = {
            sprite = id.Sprite.AIF_ELF_CITY_CLAN_ICONS_3,
            size = 40,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        iorwerth = {
            sprite = id.Sprite.AIF_ELF_CITY_CLAN_ICONS_1,
            size = 40,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        ithell = {
            sprite = id.Sprite.AIF_ELF_CITY_CLAN_ICONS_4,
            size = 40,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        meilyr = {
            sprite = id.Sprite.AIF_ELF_CITY_CLAN_ICONS_6,
            size = 40,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        trahaearn = {
            sprite = id.Sprite.AIF_ELF_CITY_CLAN_ICONS_7,
            size = 40,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
    },
    elfcityTeleport = {
        [0] = { -- Light Blue
            normal = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_0_0},
            hovered = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_0_1},
            size = 34,
            hoveredSize = 34,
        },
        [1] = { -- Turquoise
            normal = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_1_0},
            hovered = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_1_1},
            size = 34,
            hoveredSize = 34,
        },
        [2] = { -- Blue-Green
            normal = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_2_0},
            hovered = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_2_1},
            size = 34,
            hoveredSize = 34,
        },
        [3] = { -- Light Purple
            normal = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_3_0},
            hovered = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_3_1},
            size = 34,
            hoveredSize = 34,
        },
        [4] = { -- Yellow
            normal = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_4_0},
            hovered = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_4_1},
            size = 34,
            hoveredSize = 34,
        },
        [5] = { -- Green
            normal = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_5_0},
            hovered = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_5_1},
            size = 34,
            hoveredSize = 34,
        },
        [6] = { -- Magenta
            normal = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_6_0},
            hovered = {sprite = id.Sprite.ELFCITY_ICON_TELEPORT_6_1},
            size = 34,
            hoveredSize = 34,
        },
    },
    obelisk = {
        objectID = id.Obj.WILDY_EVENTS_REWARDS_PORTABLE_OBELISK,
        size = 40,
        shadowColor = 0x00000066,
        shadowColorHovered = 0xFF33FFCC
    },
    drakansMedallion = {
        objectID = id.Obj.MYQ5_DRAKAN_PENDANT,
        size = 40,
        shadowColorHovered = 0x9A4521CC
    },
    underworldTeleport = {
        sprite = id.Sprite.SPELL_ICON_NECROMANCY_TELEPORT_UNDERWORLD_HUB,
        size = 40,
        shadowColor = 0x9A4521FF,
        shadowColorHovered = 0x9A4521CC
    },
    ungaelTeleport = {
        sprite = id.Sprite.SPELL_ICON_NECROMANCY_TELEPORT_UNGAEL,
        size = 40,
        shadowColor = 0x9A4521FF,
        shadowColorHovered = 0x9A4521CC
    },
    shiftingTombs = {
        normal = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_CITY_0},
        hovered = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_CITY_1},
        disabled = {sprite = id.Sprite.MENAPHOS_ICON_FACTION_CITY_4},
        size = 32,
        imageWidth = 32,
        imageHeight = 28,
        shadowColor = 0x000000FF,
        shadowColorHovered = 0x9A4521CC
    },
    sophanemSlayerDungeon = {
        normal = {sprite = id.Sprite.TRH56_ICON_SLAYER_XP_0},
        hovered = {sprite = id.Sprite.TRH56_ICON_SLAYER_XP_1},
        disabled = {sprite = id.Sprite.TRH56_ICON_SLAYER_XP_2},
        size = 32,
        imageWidth = 64,
        imageHeight = 64,
        shadowColor = 0x9A4521FF,
        shadowColorHovered = 0x9A4521CC
    },
    bigBookOPiracy = {
        objectID = id.Obj.PIRATEFINALE_TELEPORT,
        size = 40
    },
    pirateSpellSheet = {
        objectID = id.Obj.ACS_PIRATE_SPELL_SHEET,
        size = 40
    },
    dorgeshKaanSphere = {
        objectID = id.Obj.DORGESH_TELEPORT_ARTIFACT,
        size = 40
    },
    lupeTeleport = {
        normal = { image = Plugin.resources.icons.lupe_teleport },
        hovered = { image = Plugin.resources.icons.lupe_teleport },
        locked = { sprite = id.Sprite.SPELL_ICON_NECROMANCY_TELEPORT_UNDERWORLD_HUB_LOCKED },
        showLockIcon = true,
        size = 40,
        shadowColor = 0x9A4521FF,
        shadowColorHovered = 0x9A4521CC
    },
    umSmithyTeleport = {
        image = Plugin.resources.icons.um_smithy_teleport,
        size = 40,
        shadowColor = 0x9A4521FF,
        shadowColorHovered = 0x9A4521CC
    },
    combatBracelet = {
        objectID = id.Obj.JEWL_BRACELET_OF_COMBAT,
        size = 40
    },

    teleportScrolls = {
        grandExchange = {
            objectID = id.Obj.TRAIL_SCROLL_TRAILHUBTELEPORT,
            size = 40
        },
        banditCamp = {
            objectID = id.Obj.TRAIL_SCROLL_BANDITCAMPTELEPORT,
            size = 40
        },
        clockTower = {
            objectID = id.Obj.TRAIL_SCROLL_ARDOUGNECLOCKTOWERTELEPORT,
            size = 40
        },
        guTanoth = {
            objectID = id.Obj.TRAIL_SCROLL_GUTANOTHTELEPORT,
            size = 40
        },
        lighthouse = {
            objectID = id.Obj.TRAIL_SCROLL_LIGHTHOUSETELEPORT,
            size = 40
        },
        fortForinthry = {
            objectID = id.Obj.TRAIL_SCROLL_LUMBERYARDTELEPORT,
            size = 40
        },
        miscellania = {
            objectID = id.Obj.TRAIL_SCROLL_MISCELLANIATELEPORT,
            size = 40
        },
        phoenixLair = {
            objectID = id.Obj.TRAIL_SCROLL_PHOENIXLAIRTELEPORT,
            size = 40
        },
        pollnivneach = {
            objectID = id.Obj.TRAIL_SCROLL_NARDAHTELEPORT,
            size = 40
        },
        taiBwoWannai = {
            objectID = id.Obj.TRAIL_SCROLL_TAIBWOWANNAITELEPORT,
            size = 40
        },
    },
    chippedTeleportTablets = {
        varrock = {
            objectID = id.Obj.POH_TABLET_VARROCKTELEPORT_CHIPPED,
            size = 40
        },
        lumbridge = {
            objectID = id.Obj.POH_TABLET_LUMBRIDGETELEPORT_CHIPPED,
            size = 40
        },
        camelot = {
            objectID = id.Obj.POH_TABLET_CAMELOTTELEPORT_CHIPPED,
            size = 40
        },
        ardougne = {
            objectID = id.Obj.POH_TABLET_ARDOUGNETELEPORT_CHIPPED,
            size = 40
        },
        falador = {
            objectID = id.Obj.POH_TABLET_FALADORTELEPORT_CHIPPED,
            size = 40
        },
        watchtower = {
            objectID = id.Obj.POH_TABLET_WATCHTOWERTELEPORT_CHIPPED,
            size = 40
        },
    },
    surfaceRegions = {
        anachronia = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_ANACHRONIA_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_ANACHRONIA_1 },
        },
        apeAtoll = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_APEATOLL_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_APEATOLL_1 },
        },
        asgarnia = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_ASGARNIA_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_ASGARNIA_1 },
        },
        ashdale = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_ASHDALE_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_ASHDALE_1 },
        },
        desert = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_DESERT_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_DESERT_1 },
        },
        fremennik = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_FREMENNIK_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_FREMENNIK_1 },
        },
        havenhythe = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_HAVENHYTHE_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_HAVENHYTHE_1 },
        },
        kandarin = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_KANDARIN_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_KANDARIN_1 },
        },
        karamja = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_KARAMJA_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_KARAMJA_1 },
        },
        lostGrove = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_LOSTGROVE_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_LOSTGROVE_1 },
        },
        misthalin = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_MISTHALIN_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_MISTHALIN_1 },
        },
        morytania = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_MORYTANIA_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_MORYTANIA_1 },
        },
        mosLeHarmless = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_MOSLEHARMLESS_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_MOSLEHARMLESS_1 },
        },
        pestControl = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_PEST_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_PEST_1 },
        },
        soulWars = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_SOULWARS_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_SOULWARS_1 },
        },
        tirannwn = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_TIRANNWN_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_TIRANNWN_1 },
        },
        wilderness = {
            normal  = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_WILDERNESS_0 },
            hovered = { sprite = id.Sprite.RS3_ICON_LEAGUES_REGION_MAP_WILDERNESS_1 },
        },
    },
    regionShields = {
        apeAtoll = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_APE_ATOLL,
        },
        desert = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_KHARIDIAN_DESERT,
        },
        feldipHills = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_FELDIP_HILLS,
        },
        fremennik = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_FREMENNIK,
        },
        kandarin = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_KANDARIN,
        },
        karamja = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_KARAMJA,
        },
        morytania = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_MORYTANIA,
        },
        mosLeHarmless = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_MOSLEHARMLESS,
        },
        tirannwn = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_TIRANNWN,
        },
        trollLands = {
            sprite = id.Sprite.RS3_WORLDMAP_REGION_SHIELD_TROLL_LANDS,
        },
    },
    slayerMaster = {
        normal = { sprite =  id.Sprite.TRH56_ICON_SLAYER_XP_0 },
        hovered = { sprite =  id.Sprite.TRH56_ICON_SLAYER_XP_1 },
        locked = { sprite =  id.Sprite.TRH56_ICON_SLAYER_XP_2 },
        size = 40,
        shadowColor = 0x202020FF
    },
    digsite = {
        guild = {
            size = 32,
            hoveredSize = 32,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_GUILD_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_GUILD_1 }
        },
        everlight = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_EVERLIGHT_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_EVERLIGHT_1 }
        },
        infernalSource = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_INFERNALSOURCE_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_INFERNALSOURCE_1 }
        },
        kharidEt = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_KHARIDET_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_KHARIDET_1 }
        },
        orthen = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_ORTHEN_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_ORTHEN_1 },
            locked = { sprite = id.Sprite.ARCH_ICON_DIGSITE_ORTHEN_2 }
        },
        stormguard = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_STORMGUARD_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_STORMGUARD_1 }
        },
        warforge = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_WARFORGE_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_WARFORGE_1 }
        },
        senntisten = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_SENNTISTEN_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_SENNTISTEN_1 },
            locked = { sprite = id.Sprite.ARCH_ICON_DIGSITE_SENNTISTEN_2 }
        },
        daemonheim = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_DAEMONHEIM_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_DAEMONHEIM_1 }
        },
        moonrise = {
            size = 38,
            hoveredSize = 38,
            normal = { sprite = id.Sprite.ARCH_ICON_DIGSITE_MOONRISE_0 },
            hovered = { sprite = id.Sprite.ARCH_ICON_DIGSITE_MOONRISE_1 },
            locked = { sprite = id.Sprite.ARCH_ICON_DIGSITE_MOONRISE_2 }
        },
    },
    runeIcons = {
        air = {
            normal = { sprite = id.Sprite.AIR_CAPE_GRAPHIC }
        },
        astral = {
            normal = { sprite = id.Sprite.ASTRAL_CAPE_GRAPHIC }
        },
        blood = {
            normal = { sprite = id.Sprite.BLOOD_CAPE_GRAPHIC }
        },
        body = {
            normal = { sprite = id.Sprite.BODY_CAPE_GRAPHIC }
        },
        chaos = {
            normal = { sprite = id.Sprite.CHAOS_CAPE_GRAPHIC }
        },
        cosmic = {
            normal = { sprite = id.Sprite.COSMIC_CAPE_GRAPHIC }
        },
        death = {
            normal = { sprite = id.Sprite.DEATH_CAPE_GRAPHIC }
        },
        earth = {
            normal = { sprite = id.Sprite.EARTH_CAPE_GRAPHIC }
        },
        essence = {
            normal = { sprite = id.Sprite.ESSENCE_CAPE_GRAPHIC }
        },
        fire = {
            normal = { sprite = id.Sprite.FIRE_CAPE_GRAPHIC }
        },
        law = {
            normal = { sprite = id.Sprite.LAW_CAPE_GRAPHIC }
        },
        mind = {
            normal = { sprite = id.Sprite.MIND_CAPE_GRAPHIC }
        },
        nature = {
            normal = { sprite = id.Sprite.NATURE_CAPE_GRAPHIC }
        },
        soul = {
            normal = { sprite = id.Sprite.SOUL_CAPE_GRAPHIC }
        },
        water = {
            normal = { sprite = id.Sprite.WATER_CAPE_GRAPHIC }
        },
    },
    runes = {
        air = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_7 }
        },
        earth = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_8 }
        },
        fire = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_9 }
        },
        water = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_10 }
        },
        mind = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_11 }
        },
        body = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_12 }
        },
        astral = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_13 }
        },
        death = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_14 }
        },
        blood = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_15 }
        },
        cosmic = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_16 }
        },
        chaos = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_17 }
        },
        soul = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_18 }
        },
        nature = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_19 }
        },
        law = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_20 }
        },
        armadyl = {
            size = 25,
            hoveredSize = 28,
            shadowColor = 0x202020FF,
            normal = { sprite = id.Sprite.COMBATV2_ATTRIBUTE_REQUIREMENT_ICONS_21 }
        },
    },
    gods = {
        bandos = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_0 }
        },
        armadyl = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_1 }
        },
        brassicaPrime = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_2 }
        },
        godless = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_3 }
        },
        icthlarin = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_4 }
        },
        marimbo = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_5 }
        },
        saradomin = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_6 }
        },
        seren = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_7 }
        },
        sliske = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_8 }
        },
        tuska = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_9 }
        },
        zamorak = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_10 }
        },
        zaros = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_11 }
        },
        death = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_12 }
        },
        dragonkin = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_13 }
        },
        orthen = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_14 }
        },
        guthix = {
            normal = { sprite = id.Sprite.GSB_ICON_GOD_SYMBOLS_15 }
        },
    },
    dungeoneeringDungeon = {
        frozen = {
            objectID = id.Obj.RAND_FRZN_THEME_ICON,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        abandoned = {
            objectID = id.Obj.RAND_ABND_THEME_ICON,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        furnished = {
            objectID = id.Obj.RAND_FURN_THEME_ICON,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        occult = {
            objectID = id.Obj.RAND_OCLT_THEME_ICON,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        warped = {
            objectID = id.Obj.RAND_WRPD_THEME_ICON,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
    },
    magicCarpet = {
        imperial = {
            objectID = id.Obj.MENAPHOS_MAGIC_CARPET_IMPERIAL,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        merchant = {
            objectID = id.Obj.MENAPHOS_MAGIC_CARPET_MERCHANT,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        worker = {
            objectID = id.Obj.MENAPHOS_MAGIC_CARPET_SLAVE,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        port = {
            objectID = id.Obj.MENAPHOS_MAGIC_CARPET_PORT,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        basic = {
            objectID = id.Obj.MENAPHOS_GOLDEN_PATH_MAGIC_CARPET_BASIC,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
        gold = {
            objectID = id.Obj.MENAPHOS_GOLDEN_PATH_MAGIC_CARPET_GOLD,
            size = 32,
            shadowColor = 0x00000066,
            shadowColorHovered = 0x00000066,
        },
    },
    skillCursor = {
        agility = {
            sprite = id.Sprite.CURSORS_SKILLS_0,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        thieving = {
            sprite = id.Sprite.CURSORS_SKILLS_1,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        archaeologyBrush = {
            sprite = id.Sprite.CURSORS_SKILLS_2,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        cooking = {
            sprite = id.Sprite.CURSORS_SKILLS_3,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        archaeologyScreening = {
            sprite = id.Sprite.CURSORS_SKILLS_4,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        archaeologyExcavating = {
            sprite = id.Sprite.CURSORS_SKILLS_5,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        runecrafting = {
            sprite = id.Sprite.CURSORS_SKILLS_6,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        archaeology = {
            sprite = id.Sprite.CURSORS_SKILLS_7,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        attack = {
            sprite = id.Sprite.CURSORS_SKILLS_9,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        slayer = {
            sprite = id.Sprite.CURSORS_SKILLS_10,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        ranged = {
            sprite = id.Sprite.CURSORS_SKILLS_11,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        fletching = {
            sprite = id.Sprite.CURSORS_SKILLS_12,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        herblore = {
            sprite = id.Sprite.CURSORS_SKILLS_13,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        rope = {
            sprite = id.Sprite.CURSORS_SKILLS_14,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        fishing = {
            sprite = id.Sprite.CURSORS_SKILLS_17,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        prayer = {
            sprite = id.Sprite.CURSORS_SKILLS_18,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        magic = {
            sprite = id.Sprite.CURSORS_SKILLS_21,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        summoning = {
            sprite = id.Sprite.CURSORS_SKILLS_22,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        woodcutting = {
            sprite = id.Sprite.CURSORS_SKILLS_23,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        ladder = {
            sprite = id.Sprite.CURSORS_SKILLS_24,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        defence = {
            sprite = id.Sprite.CURSORS_SKILLS_25,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        smithing = {
            sprite = id.Sprite.CURSORS_SKILLS_26,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        mining = {
            sprite = id.Sprite.CURSORS_SKILLS_27,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        strength = {
            sprite = id.Sprite.CURSORS_SKILLS_29,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        crafting = {
            sprite = id.Sprite.CURSORS_SKILLS_30,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        dungeoneering = {
            sprite = id.Sprite.CURSORS_SKILLS_31,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        farming = {
            sprite = id.Sprite.CURSORS_SKILLS_32,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        construction = {
            sprite = id.Sprite.CURSORS_SKILLS_33,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        hunter = {
            sprite = id.Sprite.CURSORS_SKILLS_35,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        firemaking = {
            sprite = id.Sprite.CURSORS_SKILLS_36,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        divination = {
            sprite = id.Sprite.CURSORS_SKILLS_37,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        inventionDiscover = {
            sprite = id.Sprite.CURSORS_SKILLS_38,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        },
        inventionBuild = {
            sprite = id.Sprite.CURSORS_SKILLS_39,
            size = 36,
            shadowColor = 0x9A4521FF,
            shadowColorHovered = 0x9A4521CC
        }
    },
    magicLyre = {
        objectID = id.Obj.MAGIC_ENCHANTED_STRUNG_LYRE_FULL_CHARGE,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    ringOfDuelling = {
        objectID = id.Obj.RING_OF_DUELING_1,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    skillsNecklace = {
        objectID = id.Obj.JEWL_NECKLACE_OF_SKILLS_4,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    ringOfWealth = {
        objectID = id.Obj.RING_OF_WEALTH_4,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    gamesNecklace = {
        objectID = id.Obj.NECKLACE_OF_MINIGAMES_8,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    amuletOfGlory = {
        objectID = id.Obj.AMULET_OF_GLORY_4,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    enlightenedAmulet = {
        objectID = id.Obj.ENCHANTED_TOPAZ_AMULET_NEW,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    travellersNecklace = {
        objectID = id.Obj.ENCHANTED_JADE_NECKLACE_NEW,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    ringOfRespawn = {
        objectID = id.Obj.ENCHANTED_JADE_RING_NEW,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    delversAnklet = {
        objectID = id.Obj.PLATINUM_DELVERS_ANKLET,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    ringOfSlaying = {
        objectID = id.Obj.SMKI_RING_OF_SLAYING_8,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    sixthAgeCircuit = {
        objectID = id.Obj.TSD_RING,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    remnantEnergy = {
        objectID = id.Obj.COLOSSI_DIVINATION_ENERGY,
        objectCount = 10000,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    tokKulZo = {
        objectID = id.Obj.TZHAAR2_REWARD_RING,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    digsitePendant = {
        objectID = id.Obj.NECKLACE_OF_DIGSITE_5,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    bogolinTelepearl = {
        objectID = id.Obj.FENMOOR_TELEPORT_PEARL,
        size = 48,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    ringOfFortune = {
        objectID = id.Obj.LUCKY_ONYX_RING,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    luckOfTheDwarves = {
        objectID = id.Obj.LUCKY_RING_DWARVES,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    hazelmeresSignetRing = {
        objectID = id.Obj.LUCKY_HAZELMERES_RING,
        size = 32,
        shadowColor = 0x00000066,
        shadowColorHovered = 0x00000066
    },
    quests = {
        normal = {sprite = id.Sprite.ACHIEVEMENT_ICON_QUESTS_0},
        hovered = {sprite = id.Sprite.ACHIEVEMENT_ICON_QUESTS_1},
        disabled = {sprite = id.Sprite.ACHIEVEMENT_ICON_QUESTS_4},
        size = 28,
        imageWidth = 32,
        imageHeight = 32,
        shadowColor = 0x00000099,
        shadowColorHovered = 0x00000099
    },
    jewellery = {
        silverOpal  = jewellery("silver", "opal"),
        silverJade  = jewellery("silver", "jade"),
        silverTopaz = jewellery("silver", "topaz"),

        goldSapphire     = jewellery("gold", "sapphire"),
        goldEmerald      = jewellery("gold", "emerald"),
        goldRuby         = jewellery("gold", "ruby"),
        goldDiamond      = jewellery("gold", "diamond"),
        goldDragonstone  = jewellery("gold", "dragonstone"),
        goldOnyx         = jewellery("gold", "onyx"),
        darkGoldOnyx     = jewellery("dark_gold", "onyx"),
        goldEnchantedGem = jewellery("gold", "enchanted_gem"),

        ensouledMoonstone   = jewellery("ensouled", "moonstone"),
        platinumDragonstone = jewellery("platinum", "dragonstone"),
        sixthAgeCircuit     = jewellery("platinum", "sixth_age")
    },
    lodestone = {
        wilderness = {
            normal = { sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_21 },
            locked = { sprite = id.Sprite.RS3_ICON_LODESTONE_INSIGNIA_LOCKED_21 },
            dimWhenLocked = false,
            size = 40,
            imageWidth = 50,
            imageHeight = 50,
            shadowColor = 0x00000050,
            shadowColorHovered = 0x000000FF
        }
    },
    portal = {
        normal = { sprite = id.Sprite.SLISKE2_QUEST_BTN_PORTAL_2 },
        hovered = { sprite = id.Sprite.SLISKE2_QUEST_BTN_PORTAL_3 },
        locked = { sprite = id.Sprite.SLISKE2_QUEST_BTN_PORTAL_4 },
        size = 32,
        imageWidth = 28,
        imageHeight = 28,
    },
    house = {
        normal = { sprite = id.Sprite.RP_HOUSE },
        size = 48,
        imageWidth = 64,
        imageHeight = 64,
        shadowColor = 0x00000050,
        shadowColorHovered = 0x000000FF
    },
    arcIslands = {
        tuaiLeit = {
            normal = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_1_NML },
            hovered = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_1_OVR },
            size = 128,
            imageWidth = 128,
            imageHeight = 128
        },
        whalesMaw = {
            normal = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_2_NML },
            hovered = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_2_OVR },
            size = 64,
            imageWidth = 64,
            imageHeight = 64
        },
        waiko = {
            normal = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_3_NML },
            hovered = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_3_OVR },
            size = 128,
            imageWidth = 128,
            imageHeight = 128
        },
        goshima = {
            normal = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_4_NML },
            hovered = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_4_OVR },
            size = 128,
            imageWidth = 128,
            imageHeight = 128
        },
        turtleIslands = {
            normal = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_5_NML },
            hovered = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_5_OVR },
            size = 176,
            imageWidth = 176,
            imageHeight = 96
        },
        aminishi = {
            normal = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_6_NML },
            hovered = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_6_OVR },
            size = 128,
            imageWidth = 128,
            imageHeight = 128
        },
        cyclosis = {
            normal = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_7_NML },
            hovered = { sprite = id.Sprite.ELR_ARC_MAP_ISLAND_7_OVR },
            size = 64,
            imageWidth = 64,
            imageHeight = 64
        },
        ship = {
            normal = { sprite = id.Sprite.ELR_MAP_SHIP_ILLUSTRATION },
            size = 210,
            imageWidth = 210,
            imageHeight = 164,
            shadowColorHovered = 0x00000099
        }
    },
    skills = {
        thieving = {
            normal = { sprite = id.Sprite.BP3_MISSION_ICON_SKILL_THIEVING },
            size = 40,
            imageWidth = 128,
            imageHeight = 128,
            shadowColorHovered = 0x00000099
        },
        woodcutting = {
            normal = { sprite = id.Sprite.BP3_MISSION_ICON_SKILL_WOODCUTTING },
            size = 32,
            imageWidth = 128,
            imageHeight = 128,
            shadowColorHovered = 0x00000099
        }
    },

    nextArrow = {
        showName = false,
        normal = { sprite = id.Sprite.RS3_ICON_DIRECTION_RIGHT_32PX_0 },
        hovered = { sprite = id.Sprite.RS3_ICON_DIRECTION_RIGHT_32PX_1 },
        locked = { sprite = id.Sprite.RS3_ICON_DIRECTION_RIGHT_32PX_4 },
        size = 32,
        shadowColor = 0x202020FF,
        shadowColorHovered = 0x202020FF
    },
    prevArrow = {
        showName = false,
        normal = { sprite = id.Sprite.RS3_ICON_DIRECTION_LEFT_32PX_0 },
        hovered = { sprite = id.Sprite.RS3_ICON_DIRECTION_LEFT_32PX_1 },
        locked = { sprite = id.Sprite.RS3_ICON_DIRECTION_LEFT_32PX_4 },
        size = 32,
        shadowColor = 0x202020FF,
        shadowColorHovered = 0x202020FF
    },



}
