local a = ug_require "::/stations/air/airport.tl"
function data()
    local d = a.makeAirport(1950, 0)
    d.description.name = _("Maverick LAX 4-Runway Overpass Airport")
    d.description.description = _("LAX-inspired 4-runway international hub featuring four active parallel runways (North 24L/24R and South 25L/25R) with a Runway Direction setting (Standard: World Way approach, Oceanic: opposite approach), Dual-Airfield ATC routing, dual West cross-field taxiways, approach lights on all four runways, 24+ modular passenger and cargo terminals, a grade-separated Large Street underpass tunnel, a widened electrified World Way Horseshoe loop with an always-open infield for vanilla modular Bus & Tram Stations, built-in 2x, 4x or 8x Station & Depot Range, and a strict 1-depot cap. Completely dependency-free. Runway layouts differ between Oceanic and Standard on purpose. With Oceanic, aircraft roll out and turn off a little way past the point where they land, so they do not overrun the runway. With Standard, the layout is mirrored and aircraft turn off at the end of the runway, and the inner runways run all the way to the runway ends.")
    d.description.icon = "mae_lax_4r_overpass_1::/ui/mae/lax_4r.tga"
    d.description.previewIcon = "mae_lax_4r_overpass_1::/ui/mae/lax_4r_preview.tga"
    d.menuCategory = { categories = { { category = "air_buildings", order = 10150 } } }
    d.params = {
        -- Remaining settings keep their original keys for existing saves.
        -- The perimeter fence is always built, so it has no entry here.
        -- Keep saved layout indices stable: 1 approaches opposite World Way, 2 from World Way.
        { key = "mae_dir",        name = _("Runway Direction"),  group = "maeDir",         values = { _("Oceanic"), _("Standard") }, defaultIndex = 2, displayMode = "Horizontal", tooltip = _("Standard approaches from the World Way entrance. Oceanic approaches from the opposite end, the shoreline in the reference layout at 310 degrees. Both use the outer runways for landings and inner runways for takeoffs. Set before placing.") },
        { key = "mae_range",      name = _("Station & Depot Range"), group = "range",          values = { "2x", "4x", "8x" }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true },
        { key = "underpassDepth", name = _("Underpass Depth"),       group = "underpassDepth", values = { "-12 m", "-14 m", "-16 m" }, defaultIndex = 2, displayMode = "Horizontal" },
    }
    d.createTemplateScript = { fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@createTemplateFn", params = {} }
    d.soundConfig.soundSet.name = "::/stations/air/sound/airport_1980.snd.lua"
    d.soundConfig.effects.select = { "::/stations/air/sound/selected_airport1.wav" }
    return d
end
