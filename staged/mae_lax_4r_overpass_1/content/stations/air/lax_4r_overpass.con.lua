function data()
return {
    namePrefix = _("{townName} Maverick LAX 4R International"),
    subConstructionNamePrefix = _("{constructionName} {subConstructionType}"),
    -- Construction-desc params. TF3 builds the Configure window from this desc and shows only entries
    -- with postConstructionModifiable, so this must mirror lax_4r_overpass.metacon.lua exactly
    -- (key / values / defaultIndex / group) or the stored value will not match.
    -- Landing Direction (rev 24) is placement-only: it has no postConstructionModifiable, so it is not in
    -- Configure. It is chosen for a brand-new airport, and the default (Left) is the layout existing saves
    -- already have. World Way Infield was removed in rev 16: the infield is always open. The perimeter fence
    -- is always built.
    params = {
        { key = "mae_dir",     name = _("Landing Direction"),     group = "maeDir",         values = { _("Left"), _("Right") }, defaultIndex = 1, displayMode = "Horizontal", tooltip = _("Left: aircraft land eastbound on 06R and 07L and take off from 06L and 07R. Right: they land westbound on 24L and 25R and take off from 24R and 25L. Set before placing: it cannot be changed in Configure afterwards.") },
        { key = "mae_range",   name = _("Station & Depot Range"), group = "range",       values = { "1x", "1.5x", "2x", "3x", "4x" }, defaultIndex = 1, displayMode = "Horizontal", postConstructionModifiable = true },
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
