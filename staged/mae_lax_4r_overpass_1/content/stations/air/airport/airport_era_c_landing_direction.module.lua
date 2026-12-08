--Begin Generated
local generatedData = {
	["era_c_airport_runway_permanent"] = {
		models = {
			["::/stations/air/airport/era_c_sm_runway.mdl"] = {
				{ 1.00000, 0.00000, 0.00000, 0.00000, 0.00000, 1.00000, 0.00000, 0.00000, 0.00000, 0.00000, 1.00000, 0.00000, 0.00000, 0.00000, 0.00000, 1.00000, },
			},
		},
	},
}
--End Generated

function data()

return { 
	description = {
		icon = "::/stations/air/airport/airport_era_c_landing_direction@2x.tga",
		previewIcon = "::/stations/air/airport/airport_era_c_landing_direction_preview@2x.tga",
		name = _("STATIONS_AIR_AIRPORT_ERA_C_LANDING_DIRECTION_NAME"),
		description = _("STATIONS_AIR_AIRPORT_ERA_C_LANDING_DIRECTION_DESCRIPTION"),
		attributes = {
			maintenanceCost = { 0, -1 },
			cost = { 0, -1 },
		}
	},
	menuCategory = {
		categories = {
			{
				category = "modules_building",
				order = 120,
			},
		},
	},
	-- Never listed in the Configure tray: vanilla Era C (1980 onwards) is the approach light a player picks.
	-- This copy stays defined so the airport's own landing slots and existing saves keep resolving it.
	-- yearFrom = yearTo = 9999 is a year range no game reaches, so the menu never offers it.
	availability = {
		yearFrom = 9999,
		yearTo = 9999,
	},
	metadata = {
		price = 0,
		maintenanceCost = 0,
		emissionConfig = {
			noise = 0,
			pollution = 0,
		},
	},
	type = "landing_a",
	updateScript = {
		fileName = "mae_lax_4r_overpass_1::/stations/air/airport/airport_modules.script@airportEraCLandingDirection.updateFn",
		params = generatedData,
	},
	builderAudioRes = "::/gui/construction/sound/buildoze_module.builder_audio",
	getModelsScript = {
		fileName = "mae_lax_4r_overpass_1::/stations/air/airport/airport_modules.script@airportEraCLandingDirection.getModelsFn",
		params = {},
	},
}

end
