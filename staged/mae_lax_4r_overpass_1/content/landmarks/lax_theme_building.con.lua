-- Maverick LAX Theme Building - landmark descriptor (P1).
-- All models are vanilla assets referenced through `::/`; nothing is copied or overridden.

function data()
    local constructionConfig = {
        -- Vanilla landmark staging: level 0 worksite -> 1..3 deliveries -> 4 completed.
        numLevels = 4,
        level = 1,
        underConstructionMessage = _("Supply the construction site with resources."),
        underConstructionDescription = _("This is the site where the LAX Theme Building is taking shape. Flatbed trucks deliver Steel and Sheet Metal to the lot. Supply all required resources to complete the project.\n\nOn completion, grants a decrease in noise to all aircraft within the municipal area."),
        -- Steel and Sheet Metal are both FLATBED cargos (base/content/cargos/*/*.cargo.lua).
        -- Vanilla landmark delivery scale (aligned with Statue of Liberty's 400 steel / 400 sheet metal).
        requirements = {
            {
                cargoType = "::/cargos/steel/steel.cargo",
                amount = 400,
            },
            {
                cargoType = "::/cargos/sheet_metal/sheet_metal.cargo",
                amount = 400,
            },
        },
        -- Input stocks in requirement order: the rules table below indexes input stocks 1-based.
        stocks = {
            {
                type = "INPUT_STOCK",
                cargoType = "::/cargos/steel/steel.cargo",
                capacity = 200,
            },
            {
                type = "INPUT_STOCK",
                cargoType = "::/cargos/sheet_metal/sheet_metal.cargo",
                capacity = 200,
            },
        },
        -- Aircraft noise for the closest town once complete. Vanilla landmark code clears
        -- effects until the final level (landmark_util_serialized.tl lines 393-395).
        effects = {
            {
                carrier = "AIR",
                type = "noise",
                value = 0.85,
            },
        },
        rules = {
            {
                input = { { 1, 1 } },
                output = { },
                capacity = 100,
            },
        },
    }

    local meta = {
        company = {
            perkCategory = "LANDMARK",
            rankAndPermits = { { 6, 1 } },
        },
        emission = {
            noise = 0.0,
        },
        constructionConfig = constructionConfig,
    }

    local miscConfig = { groundTexture = "::/buildings/shared/building_paving_fill.gtex" } -- BISECT: required by unwrapped vanilla util

    return {
        description = {
            name = _("Maverick LAX Theme Building"),
            description = _("A landmark inspired by the iconic Theme Building at Los Angeles International Airport. Two tapered parabolic arches cross at 90 degrees over a raised saucer.\n\nSupply the site with Steel and Sheet Metal to complete the project. On completion, aircraft noise is reduced for the closest town."),
            icon = "mae_lax_4r_overpass_1::/ui/lax_theme_building/lax_theme_building@2x.tga",
            previewIcon = "mae_lax_4r_overpass_1::/ui/lax_theme_building/lax_theme_building_preview@2x.tga",
            lockedIcon = "mae_lax_4r_overpass_1::/ui/lax_theme_building/lax_theme_building_locked@2x.tga",
            attributes = {
                noise = { 0, -1 },
                pollution = { 0, -1 },
                maintenanceCost = { 0, -1 },
                cost = { 0, -1 },
            },
        },
        availability = {
            yearFrom = 0,
        },
        soundConfig = {
            effects = {
                select = { "::/landmarks/statue_of_liberty/sound/selected_statue_of_liberty.wav" },
            },
            builderAudioRes = "::/gui/construction/sound/buildoze_construction_large.builder_audio",
        },
        metadata = meta,

        order = 15010,
        params = { },
        heightAdjustable = false,
        updateScript = {
            fileName = "mae_lax_4r_overpass_1::/landmarks/lax_theme_building.script@updateFn",
            params = {
                metadata = meta,
                miscConfig = miscConfig,
                constructionConfig = constructionConfig,
            },
        },
        hudIconScript = {
            fileName = "::/landmarks/landmark_hud.script@hudIconFn",
        },
        configureHudIconsScript = {
            fileName = "::/gui/construction/construction_desc_hud_icons.script@configureLandmarkConstructionHudIconsFn",
        },
        entityWindowScript = {
            fileName = "::/landmarks/landmark_hud.script@entityWindowFn",
        },
        menuCategory = {
            categories = {
                {
                    category = "air_buildings",
                    order = 10152,
                },
            },
        },
    }
end
