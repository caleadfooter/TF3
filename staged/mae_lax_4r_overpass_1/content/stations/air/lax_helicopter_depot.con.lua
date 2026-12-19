-- Maverick LAX Helicopter Depot: a standalone construction in the LAX mod. It is deliberately not part
-- of lax_4r_overpass.con: the airport script builds from modules with fixed slot and tag numbers, and its
-- one-depot limit exists because a second depot added to a built airport crashes TF3 on reconfiguration.
-- Keeping the heliport separate leaves the airport and every existing LAX save untouched.
-- Parts: the depot (tag 100), the vanilla heliport hangar with the H pad and its runways for launch and
-- recall; and the road station (tag 300), a truck yard that carries Advanced Maintenance supplies to the
-- depot. Placed beside a road. There is no passenger station: the construction is depot and road station only.
-- The two stay separate constructions: a DEPOT subconstruction inside lax_4r_overpass.con would be a
-- second depot in one construction and crashes TF3 on Configure (PopulateOld2NewSubconstructions
-- it2.second). This construction always builds the complete depot. The airport has no infield setting
-- and no plaza collider (rev 16), so the depot can be placed inside the horseshoe at any time.

function data()
return {
    menuCategory = {
        categories = {
            {
                category = "air_buildings",
                order = 10151,
            },
        },
    },
    namePrefix = _("{townName} Maverick LAX Helicopter Depot"),
    subConstructionNamePrefix = _("{constructionName} {subConstructionType}"),
    description = {
        name = _("Maverick LAX Helicopter Depot"),
        description = _("Helicopter depot with an H pad for the Maverick LAX airport. Helicopters are bought and maintained in the hangar and launch and recall from the H pad. Advanced Maintenance supplies reach the depot by truck through the road station. Place it beside a road: the yard entrance snaps to the street. The World Way infield is always open, so the depot can be placed inside the horseshoe."),
        icon = "mae_lax_4r_overpass_1::/ui/mae/lax_helicopter_depot.tga",
        previewIcon = "mae_lax_4r_overpass_1::/ui/mae/lax_helicopter_depot_preview.tga",
        cargoTypeSet = {
            cargoClassesIncluded = { "PASSENGERS", "UNIVERSAL" },
        },
    },
    -- Mirrors the airport's Station & Depot Range (2x default, 8x max); changeable in Configure.
    params = {
        { key = "mae_range", name = _("Station & Depot Range"), group = "range", values = { "2x", "4x", "8x" }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true },
    },
    availability = {
        yearFrom = 1950,
        yearTo = 0,
    },
    autoRemovable = false,
    soundConfig = {
        soundSet = { name = "::/stations/air/sound/airport_1980.snd.lua" },
        effects = { select = { "::/stations/air/sound/selected_airport1.wav" } },
        builderAudioRes = "::/gui/construction/sound/buildoze_construction_large.builder_audio",
    },
    configureHudIconsScript = {
        fileName = "::/gui/construction/construction_desc_hud_icons.script@configureStationHudIconsFn",
        params = { cargo = true },
    },
    createTemplateScript = {
        fileName = "mae_lax_4r_overpass_1::/stations/air/lax_helicopter_depot.script@createTemplateFn",
        params = {},
    },
    updateScript = {
        fileName = "mae_lax_4r_overpass_1::/stations/air/lax_helicopter_depot.script@updateFn",
        params = {},
    },
}
end
