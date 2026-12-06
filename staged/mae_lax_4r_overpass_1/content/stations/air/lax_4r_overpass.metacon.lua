local a = ug_require "::/stations/air/airport.tl"
function data()
    local d = a.makeAirport(1950, 0)
    d.description.name = _("Maverick LAX 4-Runway Overpass Airport")
    d.description.description = _("LAX-inspired 4-runway international hub featuring four active parallel runways (North 24L/24R and South 25L/25R) with Dual-Airfield ATC routing, dual West cross-field taxiways, approach lights on all four runways, 24+ modular passenger and cargo terminals, a grade-separated Large Street underpass tunnel, an optional widened electrified World Way Horseshoe loop with configurable Clear Trees / Buildable infield for vanilla modular Bus & Tram Stations, built-in 1x-4x Station & Depot Range, a high-security perimeter fence with gates left open for World Way and the approach-light corridors, and a strict 1-depot cap. Completely dependency-free.")
    d.description.icon = "mae_lax_4r_overpass_1::/ui/mae/lax_4r.tga"
    d.description.previewIcon = "mae_lax_4r_overpass_1::/ui/mae/lax_4r_preview.tga"
    d.menuCategory = { categories = { { category = "air_buildings", order = 10150 } } }
    d.params = {
        -- Alphabetical by display label (LAX World Way, Perimeter Fence, Runway Ops,
        -- Station & Depot Range, Underpass Depth, World Way Infield). Keys are deliberately
        -- unchanged so existing saves keep their stored values.
        { key = "worldWay",       name = _("LAX World Way"),         group = "worldWay",       values = { _("On"), _("Off") }, defaultIndex = 1, displayMode = "Horizontal" },
        { key = "fence",          name = _("Perimeter Fence"),       group = "fence",          values = { _("On"), _("Off") }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true, tooltip = _("High-security fence around the airport boundary, with gates where World Way enters and leaves and where each runway's approach lights cross the perimeter.") },
        { key = "atcMode",        name = _("Runway Ops"),           group = "atcMode",        values = { _("4 Runways"), _("Single Hub") }, defaultIndex = 1, displayMode = "Horizontal" },
        { key = "mae_range",      name = _("Station & Depot Range"), group = "range",          values = { "1x", "1.5x", "2x", "3x", "4x" }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true },
        { key = "underpassDepth", name = _("Underpass Depth"),       group = "underpassDepth", values = { "-12 m", "-14 m", "-16 m" }, defaultIndex = 2, displayMode = "Horizontal" },
        { key = "centerPlaza",    name = _("World Way Infield"),     group = "centerPlaza",    values = { _("Clear Trees"), _("Buildable") }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true, tooltip = _("Clear Trees removes trees inside the horseshoe on placement. Switch to Buildable in Configure to place standalone landmarks/buildings inside.") },
    }
    d.createTemplateScript = { fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@createTemplateFn", params = {} }
    d.soundConfig.soundSet.name = "::/stations/air/sound/airport_1980.snd.lua"
    d.soundConfig.effects.select = { "::/stations/air/sound/selected_airport1.wav" }
    return d
end
