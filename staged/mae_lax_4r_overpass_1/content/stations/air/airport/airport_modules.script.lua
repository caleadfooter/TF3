local transf = require "::/scripts/mat4.tl"
local vec4 = require "::/scripts/vec4.tl"
local vec3 = require "::/scripts/vec3.tl"
local collider_util_serialized = require "::/scripts/construction/collider_util_serialized.tl"
local constructionutil = require "::/scripts/construction/constructionutil.lua"
local modulesutil = require "::/scripts/construction/modulesutil.lua"
local laneutil = require "::/scripts/construction/laneutil.lua"

local updateFnAirportEraBLandingDirection = function(captureParams, result, transform, tag, slotId, addModel, constrParams)
	local params = captureParams
	result.models[#result.models + 1] = { 
		id = "::/assets/stations/air/lights/approach_light_white_b.mdl",
		transf = transform,
		tag = tag
	}
	local center = transf.gemv(transform, vec4.new(20.0, 0.0, -1.0, 1.0))
	table.insert(result.colliders, 
		collider_util_serialized.createBox(center, vec3.new(20, 15, 6))
	)
	
	local mainGroundDimX = {0, 40}
	local mainGroundDimY = {-12, 12}
	
	local terrain_faces2 = {
		{
			type = "EQUAL",
			faces = {
				{ 
					{mainGroundDimX[1], mainGroundDimY[1], 0, 1}, {mainGroundDimX[2], mainGroundDimY[1], 0, 1}, 
					{mainGroundDimX[2], mainGroundDimY[2], 0, 1}, {mainGroundDimX[1], mainGroundDimY[2], 0, 1}
				}
			},
			slopeLow = 0.275,
			slopeHigh = 0.6
		}
	}
	modulesutil.TransformAlignmentFaces(transform, terrain_faces2)
	table.insert(result.terrainAlignmentLists, terrain_faces2[1])
	
	table.insert(result.groundFaces, {  
		face = terrain_faces2[1].faces[1],
		modes = {
			{
				type = "FILL",
				key = "::/infrastructure/shared/none.gtex",
				texCoords = { {1.0, .0}, {1.0, 1.0}, {.0, 1.0}, {.0, .0} }
			}
		}
	})
	constructionutil.addModels(params["era_b_airport_runway_permanent"], result.models, transform)
end

local updateFnAirportEraCLandingDirection = function(captureParams, result, transform, tag, slotId, addModel, constrParams)
	result.models[#result.models + 1] = { 
		id = "::/assets/stations/air/lights/approach_light_rabbit_c.mdl",
		transf = transform,
		tag = tag
	}
	
	local center = transf.gemv(transform, vec4.new(60.0, 0.0, -1.0, 1.0))
	table.insert(result.colliders, 
		collider_util_serialized.createBox(center, vec3.new(60, 15, 6))
	)
	
	local mainGroundDimX = {0, 60}
	local mainGroundDimY = {-15, 15}
	local mainGroundDimX2 = {60, 120}
	local mainGroundDimY2 = {-3, 3}
	
	local terrain_faces2 = {
		{
			type = "EQUAL",
			faces = {
				{ 
					{mainGroundDimX[1], mainGroundDimY[1], 0, 1}, {mainGroundDimX[2], mainGroundDimY[1], 0, 1}, 
					{mainGroundDimX[2], mainGroundDimY[2], 0, 1}, {mainGroundDimX[1], mainGroundDimY[2], 0, 1}
				},
				{ 
					{mainGroundDimX2[1], mainGroundDimY2[1], 0, 1}, {mainGroundDimX2[2], mainGroundDimY2[1], 0, 1}, 
					{mainGroundDimX2[2], mainGroundDimY2[2], 0, 1}, {mainGroundDimX2[1], mainGroundDimY2[2], 0, 1}
				}
			},
			slopeLow = 0.275,
			slopeHigh = 0.6
		}
	}
	modulesutil.TransformAlignmentFaces(transform, terrain_faces2)
	table.insert(result.terrainAlignmentLists, terrain_faces2[1])
	
	table.insert(result.groundFaces, {  
		face = terrain_faces2[1].faces[1],
		modes = {
			{
				type = "FILL",
				key = "::/infrastructure/shared/none.gtex",
				texCoords = { {1.0, .0}, {1.0, 1.0}, {.0, 1.0}, {.0, .0} }
			}
		}
	})
	table.insert(result.groundFaces, {  
		face = terrain_faces2[1].faces[2],
		modes = {
			{
				type = "FILL",
				key = "::/infrastructure/shared/none.gtex",
				texCoords = { {1.0, .0}, {1.0, 1.0}, {.0, 1.0}, {.0, .0} }
			}
		}
	})
	constructionutil.addModels(captureParams["era_c_airport_runway_permanent"], result.models, transform)
end

local updateFnAirport = function(captureParams, result, transform, tag, slotId, addModel, constrParams)
	local generatedData = captureParams.generatedData
	local modelConfig = captureParams.modelConfig

	math.randomseed((constrParams.seed or 1) + slotId)

	if modelConfig.subconstructions then
		for __, subconstruction in ipairs(modelConfig.subconstructions) do
			local subconstructionResult = nil

			local found = false
			if subconstruction.constructionTag then
				for k, subCon in ipairs(result.subconstructions) do
					if subCon.constructionTag == subconstruction.constructionTag then
						subconstructionResult = subCon
						found = true
						break
					end
				end
			end
			if not found then 
				result.subconstructions[#result.subconstructions + 1] = {
					models = { },
					groundFaces = { },
					laneLists = { },
					terrainAlignmentLists = { { type = "EQUAL" } },
					runways = { },
					tag = #result.subconstructions + 1,
					constructionTag = subconstruction.constructionTag,
				}

				subconstructionResult = result.subconstructions[#result.subconstructions]

			end
			if subconstruction.main then
				if not subconstructionResult.slotIds then
					subconstructionResult.slotIds = {}
				end
				table.insert(subconstructionResult.slotIds, slotId)
			end

			if subconstruction.depot then
				subconstructionResult.depot = subconstruction.depot
				if subconstructionResult.depot.catchmentArea then
					subconstructionResult.depot.catchmentArea.position = { 
						transform[13], transform[14], transform[15]
					}
				end
			end

			if subconstruction.terminals then
				if not subconstructionResult.station then
					subconstructionResult.station = {
						terminals = {},
						pool = {
							edges = {},
							capacity = 0,
						},
						catchmentAreas = {},
					}
				end
				for k, terminal in ipairs(subconstruction.terminals) do
					local numLaneLists = #subconstructionResult.laneLists
					terminal.vehicleNode[1] = terminal.vehicleNode[1] + numLaneLists
					for __, p in ipairs(terminal.vehicleEdges) do
						p[1] = p[1] + numLaneLists
					end
					for __, p in ipairs(terminal.personNodes) do
						p[1] = p[1] + numLaneLists
					end
					for __, p in ipairs(terminal.personEdges) do
						p[1] = p[1] + numLaneLists
					end

					table.insert(subconstructionResult.station.terminals, terminal)

					local t = #subconstructionResult.station.terminals
					if subconstruction.connectors and subconstruction.connectors.terminals and subconstruction.connectors.terminals[t] then
						constructionutil.addModelsAndGroups(constrParams, generatedData[subconstruction.connectors.terminals[t]], subconstructionResult, tag, transform)
					end
				end
			end
			if subconstruction.runways then
				for __, runway in ipairs(subconstruction.runways) do
					local numLaneLists = #subconstructionResult.laneLists
					runway.node[1] = runway.node[1] + numLaneLists
					for __, p in ipairs(runway.edges) do
						p[1] = p[1] + numLaneLists
					end

					table.insert(subconstructionResult.runways, runway)
				end
			end
			
			if subconstruction.catchmentArea then
				if not subconstructionResult.station then
					subconstructionResult.station = {
						terminals = {},
						pool = {
							edges = {},
							capacity = 0,
						},
						catchmentAreas = {},
					}
				end
				local catchmentArea = {
					position = {
						transform[13], transform[14], transform[15]
					},
					radius = subconstruction.catchmentArea.radius
				}   
				table.insert(subconstructionResult.station.catchmentAreas, catchmentArea)
			end		
			
			if subconstruction.groundFace then
				local groundFace = subconstruction.groundFace.points

				local terrainFaces = {
					{
						type = "EQUAL",
						faces = {
							groundFace
						},
						slopeLow = 0.275,
						slopeHigh = 0.6
					}
				}
				modulesutil.TransformFaces(transform, groundFace)

				table.insert(subconstructionResult.terrainAlignmentLists, terrainFaces[1])

				table.insert(subconstructionResult.groundFaces, {  
					face = groundFace,
					modes = {
						{
							type = "FILL",
							key = subconstruction.groundFace.key,
							texCoords = {  {1.0, .0}, {1.0, 1.0}, {.0, 1.0}, {.0, .0} }
						}
					}
				})

			end
			if subconstruction.collider then
				local coll = {} 
				local halfExtents = subconstruction.collider.halfExtents
				
				coll.type = "BOX"
				coll.transf = transf.mul(transform, transf.transl(vec3.new(subconstruction.collider.offset[1], subconstruction.collider.offset[2], subconstruction.collider.offset[3])))
				coll.params = { }
				coll.params.halfExtents = halfExtents
				
				if not subconstructionResult.colliders then
					subconstructionResult.colliders = {}
				end
				subconstructionResult.colliders[#subconstructionResult.colliders + 1] = coll
			end

			if subconstruction.connectors then
				local connectors = subconstruction.connectors
				if connectors.main then
					constructionutil.addModelsAndGroups(constrParams, generatedData[connectors.main], subconstructionResult, tag, transform)
				end

				if connectors.random then
					local random = math.random(1, #connectors.random)
					constructionutil.addModelsAndGroups(constrParams, generatedData[connectors.random[random]], subconstructionResult, tag, transform)
				end
				
				if connectors.left then
					local facing = result.GetFacing(slotId)
					local connectsLeft = result.Connects(facing, result.GetOffset(slotId) + (facing == 1 and -4 or 3))
					if connectsLeft then
						local connectorTag = constrParams.modules[connectsLeft].metadata.connectorTag
						if connectors.left[connectorTag] == "" then
							
						elseif connectors.left[connectorTag] then
							constructionutil.addModelsAndGroups(constrParams, generatedData[connectors.left[connectorTag]], subconstructionResult, tag, transform)
						else 
							constructionutil.addModelsAndGroups(constrParams, generatedData[connectors.left["end"]], subconstructionResult, tag, transform)
						end
					else 
						constructionutil.addModelsAndGroups(constrParams, generatedData[connectors.left["end"]], subconstructionResult, tag, transform)
					end
				end
				if connectors.right then
					local facing = result.GetFacing(slotId)
					local connectsRight = result.Connects(facing, result.GetOffset(slotId) + (facing == 1 and 3 or -4))
					if connectsRight then
						local connectorTag = constrParams.modules[connectsRight].metadata.connectorTag
						if connectors.right[connectorTag] == "" then
							
						elseif connectors.right[connectorTag] then
							constructionutil.addModelsAndGroups(constrParams, generatedData[connectors.right[connectorTag]], subconstructionResult, tag, transform)
						else 
							constructionutil.addModelsAndGroups(constrParams, generatedData[connectors.right["end"]], subconstructionResult, tag, transform)
						end
					else 
						constructionutil.addModelsAndGroups(constrParams, generatedData[connectors.right["end"]], subconstructionResult, tag, transform)
					end
				end
			end

			-- Lanes
			if subconstruction.lanes then
				for _, lane in ipairs(subconstruction.lanes) do
					for k, v in pairs(generatedData[lane.group].curves) do
						lane = laneutil.createLane(v, lane.transportModes, 30, 8, lane.linkable)
						lane.transf = transform
						table.insert(subconstructionResult.laneLists, lane)
					end
				end
			end
		end

	end
	
end

local getModelsFnAirport = function(captureParams, params)
	local generatedData = captureParams.generatedData
	local modelConfig = captureParams.modelConfig

	params.seed = 0
	local transform = transf.identity()
	local r = {
		models = {}
	}

	for __, subcon in ipairs(modelConfig.subconstructions) do
		if generatedData["preview"] then
			constructionutil.addModelsAndGroups(params, generatedData["preview"], r, tag, transform)
		else
			local connectors = subcon.connectors
			if connectors then
				if connectors.main then
					constructionutil.addModelsAndGroups(params, generatedData[connectors.main], r, tag, transform)
				end
				if connectors.left then
					constructionutil.addModelsAndGroups(params, generatedData[connectors.left["end"]], r, tag, transform)
				end
				if connectors.right then
					constructionutil.addModelsAndGroups(params, generatedData[connectors.right["end"]], r, tag, transform)
				end
			end
		end
	end

	return r.models

end

function data()
	return {
		airport2ndRunway = {
			updateFn = function(captureParams, result, transform, tag, slotId, addModel, constrParams)
			end,
			getModelsFn = function(captureParams, params)
				return {}
			end
		},
		airportEraBLandingDirection = {
			updateFn = updateFnAirportEraBLandingDirection,
			getModelsFn = function(captureParams, params)
				local result = {
					{ 
						id = "::/assets/stations/air/lights/approach_light_white_b.mdl",
						transf = transf.scale(vec3.new(1, 1, 1)),
					}
				}
				return result
			end
		},
		airportEraCLandingDirection = {
			updateFn = updateFnAirportEraCLandingDirection,
			getModelsFn = function(captureParams, params)
				local result = {
					{ 
						id = "::/assets/stations/air/lights/approach_light_rabbit_c.mdl",
						transf = transf.scale(vec3.new(1, 1, 1)),
					}
				}
				return result
			end
		},
		airportHangar = {
			updateFn = updateFnAirport,
			getModelsFn = getModelsFnAirport,
		},
		airportMainBuilding = {
			updateFn = updateFnAirport,
			getModelsFn = getModelsFnAirport,
		},
		airportTerminal = {
			updateFn = updateFnAirport,
			getModelsFn = getModelsFnAirport,
		},
		airportTerminalB = {
			updateFn = function(captureParams, result, transform, tag, slotId, addModel, constrParams)
			end,
			getModelsFn = function(captureParams, params)
				return {}
			end
		},
	}
end
