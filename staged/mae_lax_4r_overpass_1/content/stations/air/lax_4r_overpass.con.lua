function data()
return {
    namePrefix = _("{townName} Maverick LAX 4R International"),
    subConstructionNamePrefix = _("{constructionName} {subConstructionType}"),
    -- Construction-desc params. TF3 builds the Configure window from this desc and shows only entries
    -- with postConstructionModifiable, so this must mirror lax_4r_overpass.metacon.lua exactly
    -- (key / values / defaultIndex / group) or the stored value will not match.
    -- Keep saved layout indices stable: 1 approaches opposite World Way, 2 from World Way.
    params = {
        { key = "mae_dir",     name = _("Runway Direction"),  group = "maeDir",         values = { _("Oceanic"), _("Standard") }, defaultIndex = 2, displayMode = "Horizontal", tooltip = _("Standard approaches from the World Way entrance. Oceanic approaches from the opposite end, the shoreline in the reference layout at 310 degrees. Both use the outer runways for landings and inner runways for takeoffs. Set before placing.") },
        { key = "mae_range",   name = _("Station & Depot Range"), group = "range",       values = { "2x", "4x", "8x" }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true },
    },
    soundConfig = {
        soundSet = { name = "::/stations/air/sound/airport_1980.snd.lua" },
        effects = { select = { "::/stations/air/sound/selected_airport1.wav" } },
        builderAudioRes = "::/gui/construction/sound/buildoze_construction_large.builder_audio",
    },
    heightModView = false,
    updateScript = { fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@updateFn", params = {} },
    preProcessScript = { fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@preProcessFn", params = {} },
    -- TF3 Tram Track / Catenary tools. Base-game constructions (the modular street station, the
    -- rail and tram vehicle works) declare the two hooks the same way: isAffectedByToolScript keeps
    -- a tool off the airport unless it would change tram track, and upgradeScript folds the choice
    -- into the params updateFn rebuilds from, so the World Way horseshoe is re-laid in place.
    isAffectedByToolScript = { fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@isAffectedByToolFn", params = {} },
    upgradeScript = { fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@upgradeFn", params = {} },
}
end
