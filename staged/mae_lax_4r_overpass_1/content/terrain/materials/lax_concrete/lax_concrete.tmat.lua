function data()
return {
	-- LAX airport concrete: original, all-climate sand-beige concrete paving.
	-- Base colour #A7937C is the sampled vanilla airport terminal concrete albedo
	-- (base stations/air.zip -> airport/mat/tex/bkg_airport_concrete_beige_2_alb.dds).
	-- Only the albedo is shipped; normal, metal/gloss/AO/height and overlay are
	-- reused from base asphalt_01 / shared so the mod stays dependency-free.
	name = _("LAX Airport Concrete"),
	
	icon = "lax_concrete.tga",
	previewIcon = "lax_concrete_preview.tga",
	detailColorTexture = "tex/lax_concrete_albedo.dds",
	detailMetalGlossAoHTexture = "::/terrain/materials/asphalt_01/tex/asphalt_01_metal_gloss_ao_h.dds",
	detailNormalTexture = "::/terrain/materials/asphalt_01/tex/asphalt_01_nrml.dds",
	overlayTexture = "::/terrain/materials/shared/tex/overlay_0.dds",
	desc = _("Paint the ground with the materials brush."),

	detailSize = 1 / 28,
	overlaySize = 0.03,
	overlayStrength = 0.15,

	categories = {"asphalt"},
	order = 505,
	priority = 1000000
,	categoryList = {
		categories = { "all.clima", }
	},
}
end