function data()
return {
    namePrefix = _("{townName} Maverick LAX 4R International"),
    subConstructionNamePrefix = _("{constructionName} {subConstructionType}"),
    -- Construction-desc params. Only post-construction-modifiable entries belong here:
    -- TF3 builds the Configure window from this desc and filters it with
    -- postConstructionModifiable, so these two must mirror lax_4r_overpass.metacon.lua
    -- exactly (key / values / defaultIndex / group) or the stored value will not match.
    -- Alphabetical by display label: Perimeter Fence, Station & Depot Range, World Way
    -- Infield.
    params = {
        { key = "fence",      name = _("Perimeter Fence"),       group = "fence",       values = { _("On"), _("Off") }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true, tooltip = _("High-security fence around the airport boundary, with gates where World Way enters and leaves and where each runway's approach lights cross the perimeter.") },
        { key = "mae_range",   name = _("Station & Depot Range"), group = "range",       values = { "1x", "1.5x", "2x", "3x", "4x" }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true },
        { key = "centerPlaza", name = _("World Way Infield"),     group = "centerPlaza", values = { _("Clear Trees"), _("Buildable") }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true, tooltip = _("Clear Trees removes trees inside the horseshoe on placement. Switch to Buildable in Configure to place standalone landmarks/buildings inside.") },
    },
    soundConfig = {
        soundSet = { name = "::/stations/air/sound/airport_1980.snd.lua" },
        effects = { select = { "::/stations/air/sound/selected_airport1.wav" } },
        builderAudioRes = "::/gui/construction/sound/buildoze_construction_large.builder_audio",
    },
    heightModView = false,
    updateScript = { fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@updateFn", params = {} },
    preProcessScript = { fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@preProcessFn", params = {} },
}
end
