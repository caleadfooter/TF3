function data()
return {
    -- One-pixel uniform fill: LAX airport concrete paving. The material is the
    -- all-climate sand-beige concrete shipped with this mod (see
    -- terrain/materials/lax_concrete/lax_concrete.tmat) so the apron and west
    -- approach pads never fall back to climate terrain on any map.
    indices = {
        data = "1",
        size = { 1, 1 },
    },
    texSize = { 1, 1 },
    materialIndexMap = {
        "mae_lax_4r_overpass_1::/terrain/materials/lax_concrete/lax_concrete.tmat",
    },
    priority = 10,
}
end
