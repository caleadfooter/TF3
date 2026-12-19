function data()
return {
    -- All-climate gray concrete for the aprons and World Way plaza.
    indices = {
        data = "1",
        size = { 1, 1 },
    },
    texSize = { 1, 1 },
    materialIndexMap = {
        "mae_lax_4r_overpass_1::/terrain/materials/lax_concrete/lax_concrete.tmat",
    },
    -- The overlapping base cut_grass_mix.gtex also uses 10 and generates grass.
    -- Give paving precedence at the ground-texture layer, not just the material.
    priority = 11,
}
end
