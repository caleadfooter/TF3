-- MAE LAX-Inspired 4-Runway Overpass Airport (v1.0.0):
-- Symmetrical LAX Central Terminal Area layout (1,000 m spine, 50 slots, widened by +40 m per side):
--   South Complex: R25L (Y=-389 TAKEOFF), R25R (Y=-330 LANDING), South Taxiway (Y=-270), South Terminals (Y=-175, facing South)
--   Central Plaza: Y in [-120, +120] with optional LAX World Way Horseshoe street loop (Y = ±85) at z=0
--   North Complex: North Terminals (Y=+175, facing North), North Taxiway (Y=+270), R24L (Y=+330 LANDING), R24R (Y=+389 TAKEOFF)
--   Large Street Underpass (town_new_large.street_template + tunnel_b_car.tunnel) at X=0, z=-14 m, Y=-560..+560
--   Dual-Airfield ATC Mode (default): subcon[1] owns South R25L/25R + South Terminals; subcon[2] owns North R24L/24R + North Terminals

local vec3 = require "::/scripts/vec3.tl"
local transf = require "::/scripts/mat4.tl"
local constructionutil = require "::/scripts/construction/constructionutil.lua"
local collider_util_serialized = require "::/scripts/construction/collider_util_serialized.tl"
local modulesutil = require "::/scripts/construction/modulesutil.lua"

local RUNWAY_STREET    = "::/infrastructure/street/airport/airport_runway_medium.street_template"
-- The era B taxiway style is used for the pavement only: it is the same 26 m wide lane with
-- the same asphalt and yellow median materials, but it has no center_light asset entry. The
-- era C style draws its own center lights at offsetOrth = 18, i.e. 5 m off the pavement and
-- nowhere near the yellow line, so this mod places the green centerline lights itself, once,
-- exactly on the taxiway centreline (see the airside decor block at the end of updateFn).
local TAXI_STREET      = "::/infrastructure/street/airport/airport_taxiway_medium_era_b.street_template"
local UNDERPASS_STREET = "::/infrastructure/street/town/town_new_large.street_template"
local UNDERPASS_TUNNEL = "::/infrastructure/tunnel/tunnel_b_car.tunnel"
local HORSESHOE_STREET = "::/infrastructure/street/town/town_new_medium_tram_electrified.street_template"

function data()

-- Side 1 = North Complex (facing = +1, terminals south of North Taxiway Y=+230)
local mainBuilding1SlotId = 1000
local hangar1SlotId       = 2000
local terminal1SlotId     = 70000

-- Side 2 = South Complex (facing = -1, terminals north of South Taxiway Y=-230)
local mainBuilding2SlotId = 1500
local hangar2SlotId       = 2500
local terminal2SlotId     = 70500

local landingSlotId       = 9000

return {
    preProcessFn = function(captureParams, params, change)
        if change.added then
            params.modules[change.slotId] = change.module
        else
            params.modules[change.slotId] = nil
        end
        return params
    end,

    createTemplateFn = function(captureParams, params)
        -- Starter modules cleanly outside the central X[-65,+65] Large Street corridor:
        -- X = -500 + 20*k  ->  k=2 (-460), k=7 (-360), k=31 (+120), k=34 (+180)
        local m = {}
        -- South Airfield (Side 2): Hangar at k=2 (-460), Main at k=7 (-360), 2 Terminals at k=31 (+120) & k=34 (+180)
        m[hangar2SlotId + 2]       = "::/stations/air/airport/ap_hangar.module"
        m[mainBuilding2SlotId + 7] = "::/stations/air/airport/ap_main.module"
        m[terminal2SlotId + 31]    = "::/stations/air/airport/ap_terminal.module"
        m[terminal2SlotId + 34]    = "::/stations/air/airport/ap_terminal.module"

        -- North Airfield (Side 1): Main at k=7 (-360), 2 Terminals at k=31 (+120) & k=34 (+180)
        m[mainBuilding1SlotId + 7] = "::/stations/air/airport/ap_main.module"
        m[terminal1SlotId + 31]    = "::/stations/air/airport/ap_terminal.module"
        m[terminal1SlotId + 34]    = "::/stations/air/airport/ap_terminal.module"

        m[landingSlotId + 1]       = "::/stations/air/airport/airport_era_c_landing_direction.module"

        return {
            constructions = {
                {
                    modules = m,
                    constructionFileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.con",
                },
            },
        }
    end,

    updateFn = function(captureParams, params)
        local result = {
            slots = {}, models = {}, edgeObjects = {}, groundFaces = {}, labelText = {},
            runways = {}, terminalGroups = {}, depots = {}, hangarCounter = 1, emissionEmitter = {},
        }
        if not params.modules then params.modules = {} end

        local dualAirfield = (params.atcMode or 1) == 1
        local hasWorldWay  = (params.worldWay or 1) == 1
        local clearCenterPlaza = (params.centerPlaza or 1) == 1
        local depths = { -12.0, -14.0, -16.0 }
        local zUnder = depths[params.underpassDepth or 2] or -14.0

        local taxiwayStartX = -500
        local taxiwayEndX   =  500
        local slotDistance  = 20
        local numSlots      = 50
        local slotHeight    = 110
        local slotYDistance = 40

        -- Symmetrical LAX Y coordinates (widened by +40 m per side)
        local runway25L_Y = -389 -- South Outer (TAKEOFF)
        local runway25R_Y = -330 -- South Inner (LANDING)
        local taxiSouth_Y = -270 -- South Taxiway
        local modSouthY   = -175 -- South module centers (occupy Y[-230, -120], facing -1)

        local modNorthY   =  175 -- North module centers (occupy Y[+120, +230], facing +1)
        local taxiNorth_Y =  270 -- North Taxiway
        local runway24L_Y =  330 -- North Inner (LANDING)
        local runway24R_Y =  389 -- North Outer (TAKEOFF)

        local airportLimitStart = taxiwayStartX - (hasWorldWay and 60 or 40)
        local airportLimitEnd   = taxiwayEndX + 40
        local bottomY = runway25L_Y - 35
        local topY    = runway24R_Y + 35

        -- Split airfield colliders around central Y[-120, +120] World Way plaza (240 m collider-free)
        local halfWidthX = (airportLimitEnd - airportLimitStart) / 2
        local centerX    = (airportLimitEnd + airportLimitStart) / 2
        local southBox   = collider_util_serialized.createBox(
            vec3.new(centerX, (bottomY - 120) / 2, 18),
            vec3.new(halfWidthX, (-120 - bottomY) / 2, 20)
        )
        local northBox   = collider_util_serialized.createBox(
            vec3.new(centerX, (topY + 120) / 2, 18),
            vec3.new(halfWidthX, (topY - 120) / 2, 20)
        )
        result.colliders = { southBox, northBox }

        local function footprintPolygon()
            return {
                { airportLimitStart, bottomY, 0 },
                { airportLimitEnd,   bottomY, 0 },
                { airportLimitEnd,   topY,    0 },
                { airportLimitStart, topY,    0 },
            }
        end
        local terrain_faces = { footprintPolygon() }
        result.groundFaces = {
            -- Fresh table via footprintPolygon(): groundFaces and terrainAlignmentLists must
            -- never share one Lua table reference (shared references are a suspected source
            -- of native "Value is not a table" converter errors on Configure/bulldoze).
            -- Geometry is identical; the lax_concrete paving faces below are untouched.
            { face = footprintPolygon(), modes = { { type = "FILL", key = "::/industries/shared/gtex/cut_grass_mix.gtex" } } },
        }

        -- Permanent light terminal-apron paving over the terminal rows, apron strips and
        -- the central LAX World Way horseshoe interior. The paving uses this mod's own
        -- all-climate lax_concrete.tmat (sand-beige concrete sampled from the vanilla
        -- airport terminal concrete), so it never falls back to climate terrain such as
        -- snow_01.tmat, which is climate-locked to subarctic/temperate and turns to grass
        -- on a Tropical map. A one-pixel priority-10 gtex keeps the whole airport paving
        -- on that single material and cleanly covers the approach-pad none.gtex faces.
        -- The runway infield (including the narrow medians between 24L/24R and
        -- 25L/25R) stays grass.
        local PAVING_GTEX = "mae_lax_4r_overpass_1::/ground_texture/lax_apron_concrete.gtex"
        local pavingMinX  = -530                 -- west edge of the terminal module footprint
        local pavingMaxX  = airportLimitEnd      -- +540 m east entry edge
        local pavingHalfY = 120                  -- inner edge of both terminal rows
        local centralMinX = hasWorldWay and -445 or pavingMinX
        local function addPavingFace(minX, minY, maxX, maxY)
            result.groundFaces[#result.groundFaces + 1] = {
                face = {
                    { minX, minY, 0 },
                    { maxX, minY, 0 },
                    { maxX, maxY, 0 },
                    { minX, maxY, 0 },
                },
                modes = { { type = "FILL", key = PAVING_GTEX } },
                loop = true,
            }
        end
        addPavingFace(pavingMinX,  taxiSouth_Y,  pavingMaxX,  -pavingHalfY) -- south terminals + apron to inner taxiway
        addPavingFace(centralMinX, -pavingHalfY, pavingMaxX,   pavingHalfY) -- World Way horseshoe interior / plaza
        addPavingFace(pavingMinX,  pavingHalfY,  pavingMaxX,   taxiNorth_Y) -- north terminals + apron to inner taxiway

        -- World Way Infield "Clear Trees" collider (Settings -> World Way Infield, default
        -- Clear Trees). Internal key stays "centerPlaza" so existing saves keep their value.
        -- TF3 removes trees and rocks only where a collider actually covers the ground:
        -- terrainAlignmentLists and groundFaces repaint/re-shape the terrain but do NOT
        -- clear vegetation, which is why stray map trees survived inside the concrete.
        -- One box covers the open concrete inside the LAX World Way horseshoe:
        --   X -395..+540 (east entry edge), Y -68..+68, Z 0..38.
        -- Every edge stays clear of the World Way geometry so placement and Configure
        -- never report false collisions:
        --   - the horseshoe street centreline runs at Y = +/-85 (17 m outside the box) and
        --     its 15 m snap stubs end at Y = +/-70 (2 m outside the box);
        --   - the west 180 deg arc bulges to X = -445 at Y = 0 and X = -411 at Y = +/-68,
        --     so X = -395 keeps >= 16 m clearance along the whole arc;
        --   - terminal module slots sit at Y = +/-175 and the Large Street underpass
        --     portals at Y = +/-440, both far outside, and Z starts at 0 so the box never
        --     reaches the tunnel barrel at z = zUnder.
        -- "Buildable" omits this box so standalone landmarks/buildings can be plopped in
        -- the horseshoe. createBox returns a fresh table, so nothing here is shared with
        -- groundFaces or terrainAlignmentLists.
        if clearCenterPlaza then
            local plazaMinX  = -395
            local plazaMaxX  = pavingMaxX
            local plazaHalfY = 68
            local plazaCenterZ, plazaHalfZ = 19, 19
            result.colliders[#result.colliders + 1] = collider_util_serialized.createBox(
                vec3.new((plazaMinX + plazaMaxX) / 2, 0, plazaCenterZ),
                vec3.new((plazaMaxX - plazaMinX) / 2, plazaHalfY, plazaHalfZ)
            )
        end

        -- Strict 1-depot cap across both airfields
        local hasHangar = false
        for k = 0, numSlots do
            if params.modules[hangar1SlotId + k] ~= nil or params.modules[hangar2SlotId + k] ~= nil then
                hasHangar = true
                break
            end
        end

        result.slotConfig = {
            landing_a     = { maxModules = -1, message = "" },
            modern_hangar = { maxModules = 1,  message = hasHangar and _("Maximum 1 Depot per Airport") or "" },
        }
        local landingRunwayYs = { runway25R_Y, runway25L_Y, runway24L_Y, runway24R_Y }
        for i, ry in ipairs(landingRunwayYs) do
            result.slots[#result.slots + 1] = {
                id = landingSlotId + i,
                transf = transf.rotZYXTransl(vec3.degToRad(180, 0, 0), vec3.new(airportLimitStart + 5, ry, 0)),
                type = "landing_a",
                spacing = { 10, 40, 15, 15 },
            }
        end

        -- The vanilla landing-direction modules clear their approach-light pad
        -- rectangles with none.gtex (priority 8). Cover those exact rectangles with
        -- the same airport concrete so the pads read as one clean paved surface at
        -- every zoom level. Era B has a single 40 x 24 m pad; Era C has a 60 x 30 m
        -- head pad plus a 60 x 6 m lead-in strip.
        local approachLightX = airportLimitStart + 5
        for i, ry in ipairs(landingRunwayYs) do
            local landingModule = params.modules[landingSlotId + i]
            if landingModule ~= nil then
                if type(landingModule) == "string"
                    and landingModule:find("airport_era_b_landing_direction", 1, true) then
                    addPavingFace(approachLightX - 40, ry - 12, approachLightX, ry + 12)
                else
                    addPavingFace(approachLightX - 60, ry - 15, approachLightX, ry + 15)
                    addPavingFace(approachLightX - 120, ry - 3, approachLightX - 60, ry + 3)
                end
            end
        end

        -- Native occupied1 (North, facing +1) and occupied2 (South, facing -1)
        local occupied1, occupied2 = {}, {}
        local needsNode1, needsNode2 = {}, {}
        local function scanSide(mainId, hangId, termId, occ, nodes)
            for k = 0, numSlots do
                if params.modules[hangId + k] ~= nil then
                    occ[k - 2] = hangId + k; occ[k - 1] = hangId + k; occ[k] = hangId + k; occ[k + 1] = hangId + k
                    nodes[#nodes + 1] = k
                elseif params.modules[termId + k] ~= nil then
                    occ[k - 1] = termId + k; occ[k] = termId + k; occ[k + 1] = termId + k
                    nodes[#nodes + 1] = k + 0.5
                elseif params.modules[mainId + k] ~= nil then
                    occ[k - 3] = mainId + k; occ[k - 2] = mainId + k; occ[k - 1] = mainId + k
                    occ[k] = mainId + k; occ[k + 1] = mainId + k; occ[k + 2] = mainId + k
                end
            end
        end
        scanSide(mainBuilding1SlotId, hangar1SlotId, terminal1SlotId, occupied1, needsNode1)
        scanSide(mainBuilding2SlotId, hangar2SlotId, terminal2SlotId, occupied2, needsNode2)

        result.Connects  = function(f, k) return (f == 1) and occupied1[k] or occupied2[k] end
        result.GetFacing = function(slotId)
            if slotId == mainBuilding2SlotId + (slotId % 500) or slotId == hangar2SlotId + (slotId % 500) or slotId >= terminal2SlotId then
                return -1
            end
            return 1
        end
        result.GetOffset = function(slotId) return slotId % 500 end

        local runway_large = {}
        local taxiway = {}
        local southRunways = {}
        local northRunways = {}

        local function addEdge(arr, x1, y1, x2, y2)
            local dx, dy = x2 - x1, y2 - y1
            arr[#arr + 1] = { { x1, y1, 0 }, { dx, dy, 0 } }
            arr[#arr + 1] = { { x2, y2, 0 }, { dx, dy, 0 } }
        end

        local function makeRunway(targetRunways, y, landing, takeoff)
            local pts = { taxiwayStartX - 30, taxiwayStartX, taxiwayStartX + 40, taxiwayEndX - 40, taxiwayEndX, taxiwayEndX + 30 }
            addEdge(runway_large, pts[1], y, pts[2], y)
            addEdge(runway_large, pts[2], y, pts[3], y)
            if takeoff then
                targetRunways[#targetRunways + 1] = { type = "TAKEOFF", node = { -1, #runway_large }, edges = { { -1, #runway_large / 2 } } }
            end
            addEdge(runway_large, pts[3], y, pts[4], y)
            if landing then
                targetRunways[#targetRunways + 1] = { type = "LANDING", node = { -1, #runway_large }, edges = { { -1, #runway_large / 2 - 1 } } }
            end
            addEdge(runway_large, pts[4], y, pts[5], y)
            addEdge(runway_large, pts[5], y, pts[6], y)
        end

        -- Build all 4 runways: South Pair (25R LANDING + 25L TAKEOFF), North Pair (24L LANDING + 24R TAKEOFF)
        local northTarget = dualAirfield and northRunways or southRunways
        makeRunway(southRunways, runway25R_Y, true,  false)
        makeRunway(southRunways, runway25L_Y, false, true)
        makeRunway(northTarget,  runway24L_Y, true,  false)
        makeRunway(northTarget,  runway24R_Y, false, true)

        -- Helper to build segmented parallel taxiway along a given Y
        local function buildParallelTaxiway(y, nodes)
            local occ = {}
            for _, v in ipairs(nodes) do occ[#occ + 1] = v end
            if occ[#occ] ~= numSlots then occ[#occ + 1] = numSlots end
            if occ[1] ~= 0 then table.insert(occ, 1, 0) end
            local startIdx = 0
            for i = 2, #occ do
                local dist = (occ[i] - startIdx) * slotDistance
                if dist < 100 then
                    addEdge(taxiway, occ[i] * slotDistance + taxiwayStartX, y, startIdx * slotDistance + taxiwayStartX, y)
                else
                    local newStart = startIdx * slotDistance + taxiwayStartX
                    local segs = math.floor(dist / 50)
                    local segLen = dist / segs
                    for s = 0, segs - 1 do
                        addEdge(taxiway, newStart + (s + 1) * segLen, y, newStart + s * segLen, y)
                    end
                end
                startIdx = occ[i]
            end
        end

        -- South Airfield taxiway + perpendicular runway connectors
        buildParallelTaxiway(taxiSouth_Y, needsNode2)
        addEdge(taxiway, taxiwayStartX, taxiSouth_Y, taxiwayStartX, runway25R_Y)
        addEdge(taxiway, taxiwayStartX, runway25R_Y, taxiwayStartX, runway25L_Y)
        addEdge(taxiway, taxiwayEndX,   runway25L_Y, taxiwayEndX,   runway25R_Y)
        addEdge(taxiway, taxiwayEndX,   runway25R_Y, taxiwayEndX,   taxiSouth_Y)

        -- North Airfield taxiway + perpendicular runway connectors
        buildParallelTaxiway(taxiNorth_Y, needsNode1)
        addEdge(taxiway, taxiwayStartX, taxiNorth_Y, taxiwayStartX, runway24L_Y)
        addEdge(taxiway, taxiwayStartX, runway24L_Y, taxiwayStartX, runway24R_Y)
        addEdge(taxiway, taxiwayEndX,   runway24R_Y, taxiwayEndX,   runway24L_Y)
        addEdge(taxiway, taxiwayEndX,   runway24L_Y, taxiwayEndX,   taxiNorth_Y)

        -- Cross-field taxiways linking South <-> North airfields (shared 1-depot access!)
        if hasWorldWay then
            -- World Way = On: East cross-field taxiway at X = +500 removed to clear World Way East entrance (X = +540).
            -- Traffic routed via West dual cross-field taxiways (real-world LAX Taxiways AA & B):
            -- Northbound (AA):
            addEdge(taxiway, taxiwayStartX, taxiSouth_Y, taxiwayStartX, taxiNorth_Y)
            -- Southbound bypass (B):
            addEdge(taxiway, taxiwayStartX,      taxiNorth_Y, taxiwayStartX - 30, taxiNorth_Y)
            addEdge(taxiway, taxiwayStartX - 30, taxiNorth_Y, taxiwayStartX - 30, taxiSouth_Y)
            addEdge(taxiway, taxiwayStartX - 30, taxiSouth_Y, taxiwayStartX,      taxiSouth_Y)
        else
            -- World Way = Off: standard symmetrical East & West cross-field taxiways
            addEdge(taxiway, taxiwayStartX, taxiSouth_Y, taxiwayStartX, taxiNorth_Y)
            addEdge(taxiway, taxiwayEndX,   taxiNorth_Y, taxiwayEndX,   taxiSouth_Y)
        end

        -- Large Street Underpass Tunnel at X = 0 (cleanly outside Y[-424, +424] airfield footprint)
        -- South Ramp: Y = -560 (z=0) -> Y = -440 (z=zUnder)
        local road_ramp_south = {
            { { 0, -560, 0 },      { 0, 120, 0 } },
            { { 0, -440, zUnder }, { 0, 120, 0 } },
        }
        -- Tunnel Box: Y = -440 (z=zUnder) -> Y = +440 (z=zUnder) beneath all 4 runways & both taxiways
        local road_tunnel_box = {
            { { 0, -440, zUnder }, { 0, 880, 0 } },
            { { 0,  440, zUnder }, { 0, 880, 0 } },
        }
        -- North Ramp: Y = +440 (z=zUnder) -> Y = +560 (z=0)
        local road_ramp_north = {
            { { 0, 440, zUnder }, { 0, 120, 0 } },
            { { 0, 560, 0 },      { 0, 120, 0 } },
        }

        -- Module slots for both North (facing +1) & South (facing -1), excluding central X[-65,+65] Large Street corridor
        local autoMaker = {}
        local colliderOnly = { collider = "box", alignment = false }
        -- Every occupied module slot that owns a taxilane stub (terminal and hangar slots;
        -- main buildings get no stub) is recorded here as its stub is built, so the airside
        -- decor block can hang a board on that stub's shoulder later in the same update.
        local taxilaneStubs = {}
        local function makeSideSlots(posY, taxiY, facing, mainId, hangId, termId)
            local rot = vec3.degToRad(facing == -1 and 180 or 0, 0, 0)
            local function emit(keyword, box, startX, countSlots, startId, cb, skipSecondLast, skipLast)
                for k = 0, countSlots do
                    local xPos = slotDistance * k + startX
                    if math.abs(xPos) > 65 and not ((skipLast and (k == 0 or k == countSlots)) or (skipSecondLast and (k == 1 or k == countSlots - 1))) then
                        if keyword == "modern_hangar" and hasHangar and params.modules[startId + k] == nil then
                            -- Strict 1-depot cap: hide empty hangar slots once 1 depot exists
                        else
                            result.slots[#result.slots + 1] = {
                                id = startId + k,
                                transf = transf.rotZYXTransl(rot, vec3.new(xPos, posY, 0)),
                                type = keyword,
                                spacing = box,
                                height = 35,
                                replaceable = (keyword ~= "modern_hangar"),
                            }
                            if params.modules[startId + k] ~= nil then
                                autoMaker[#result.slots] = colliderOnly
                                if cb then
                                    cb(xPos)
                                    taxilaneStubs[#taxilaneStubs + 1] = { x = xPos, facing = facing }
                                end
                            end
                        end
                    end
                end
            end
            emit("modern_main_building", { 60, 60, 55, 55 }, taxiwayStartX, numSlots, mainId, nil, false, false)
            emit("modern_hangar",        { 40, 40, 55, 55 }, taxiwayStartX, numSlots, hangId, function(xPos)
                addEdge(taxiway, xPos, taxiY, xPos, taxiY - facing * 31)
            end, true, true)
            emit("modern_terminal",      { 30, 30, 55, 55 }, taxiwayStartX + slotDistance / 2, numSlots - 1, termId, function(xPos)
                addEdge(taxiway, xPos, taxiY - facing * 31, xPos, taxiY)
            end, true, true)
        end

        makeSideSlots(modNorthY, taxiNorth_Y,  1, mainBuilding1SlotId, hangar1SlotId, terminal1SlotId)
        makeSideSlots(modSouthY, taxiSouth_Y, -1, mainBuilding2SlotId, hangar2SlotId, terminal2SlotId)

        result.edgeLists = {
            { type = "STREET", params = { type = RUNWAY_STREET },    edges = runway_large,    snapNodes = {},    alignTerrain = false },
            { type = "STREET", params = { type = TAXI_STREET },      edges = taxiway,         snapNodes = {},    alignTerrain = false },
            { type = "STREET", params = { type = UNDERPASS_STREET }, edges = road_ramp_south, snapNodes = { 0 }, alignTerrain = true },
            { type = "STREET", params = { type = UNDERPASS_STREET }, edgeType = "TUNNEL", edgeTypeName = UNDERPASS_TUNNEL, edges = road_tunnel_box, snapNodes = {}, alignTerrain = false },
            { type = "STREET", params = { type = UNDERPASS_STREET }, edges = road_ramp_north, snapNodes = { 1 }, alignTerrain = true },
        }

        if hasWorldWay then
            local road_horseshoe = {
                -- North straight (East -> West): (540, 85, 0) -> (-360, 85, 0)
                { {  540,  85, 0 }, { -360, 0, 0 } },
                { {  180,  85, 0 }, { -360, 0, 0 } },
                { {  180,  85, 0 }, { -240, 0, 0 } },
                { {  -60,  85, 0 }, { -240, 0, 0 } },
                { {  -60,  85, 0 }, { -120, 0, 0 } },
                { { -180,  85, 0 }, { -120, 0, 0 } },
                { { -180,  85, 0 }, { -180, 0, 0 } },
                { { -360,  85, 0 }, { -180, 0, 0 } },

                -- West 180° horseshoe curve (2 smooth 90° arcs, radius 85 m, tangent 133)
                { { -360,  85, 0 }, { -133,    0, 0 } },
                { { -445,   0, 0 }, {    0, -133, 0 } },
                { { -445,   0, 0 }, {    0, -133, 0 } },
                { { -360, -85, 0 }, {  133,    0, 0 } },

                -- South straight (West -> East): (-360, -85, 0) -> (540, -85, 0)
                { { -360, -85, 0 }, {  180, 0, 0 } },
                { { -180, -85, 0 }, {  180, 0, 0 } },
                { { -180, -85, 0 }, {  120, 0, 0 } },
                { {  -60, -85, 0 }, {  120, 0, 0 } },
                { {  -60, -85, 0 }, {  240, 0, 0 } },
                { {  180, -85, 0 }, {  240, 0, 0 } },
                { {  180, -85, 0 }, {  360, 0, 0 } },
                { {  540, -85, 0 }, {  360, 0, 0 } },

                -- World Way 15 m Snap Stubs into center island (ending at Y = ±70, leaving 140 m clear gap):
                -- Spur 1: North East stub (180, 85, 0) -> (180, 70, 0)
                { {  180,  85, 0 }, { 0, -15, 0 } },
                { {  180,  70, 0 }, { 0, -15, 0 } },

                -- Spur 2: North West stub (-180, 85, 0) -> (-180, 70, 0)
                { { -180,  85, 0 }, { 0, -15, 0 } },
                { { -180,  70, 0 }, { 0, -15, 0 } },

                -- Spur 3: South West stub (-180, -85, 0) -> (-180, -70, 0)
                { { -180, -85, 0 }, { 0,  15, 0 } },
                { { -180, -70, 0 }, { 0,  15, 0 } },

                -- Spur 4: South East stub (180, -85, 0) -> (180, -70, 0)
                { {  180, -85, 0 }, { 0,  15, 0 } },
                { {  180, -70, 0 }, { 0,  15, 0 } },
            }
            result.edgeLists[#result.edgeLists + 1] = {
                type = "STREET",
                params = { type = HORSESHOE_STREET },
                edges = road_horseshoe,
                snapNodes = { 0, 19, 21, 23, 25, 27 },
                alignTerrain = false,
            }
        end

        -- Perimeter fence. Same treatment as the distribution center: the vanilla 4 m
        -- metal fence panel (4.04 m long along local Y, 3.39 m above its origin, with a
        -- 3 m root that the terrain hides) run along the edge of the flattened footprint.
        --
        -- It is decorative on purpose. The two airfield colliders above already keep
        -- roads off the runways and aprons, and a collider ring along 3.9 km of boundary
        -- would only collide with whatever already stands outside the perimeter - the
        -- mistake that turned the distribution center's ghost red everywhere
        -- (docs/tf3-station-and-site-access-notes.md, section 4.1).
        --
        -- The breaks in the runs are road and light openings, not decoration: the World
        -- Way horseshoe enters and leaves through the east edge at Y = +/-85, and each
        -- runway's approach lighting leaves the footprint through the west edge, so both
        -- sides stay open to traffic.
        if (params.fence or 1) == 1 then
            -- The real vanilla asset, and the same one the distribution center uses.
            -- The first version asked for "::/industries/fences/high_security_fence_4m.mdl",
            -- which does not exist: the game quietly drew its fallback cube instead, and a
            -- row of half-buried concrete blocks is what that looked like on the boundary.
            local FENCE_MODEL = "::/assets/buildings/ind/fences/fence_metal_4m.mdl"
            local FENCE_STEP  = 4.0     -- panel pitch; the mesh is 4.04 m, so panels overlap 4 cm
            local FENCE_ANGLE = 1.57075 -- mesh runs along local Y, makeFence aims local X

            -- One straight run, trimmed to whole panels. squeezeLast would squash the
            -- leftover panel's thickness rather than its length, and a dropped panel is
            -- cheaper than one visibly bent fence corner every few hundred metres.
            local function fenceRun(x0, y0, x1, y1)
                local dx, dy = x1 - x0, y1 - y0
                local len = math.sqrt(dx * dx + dy * dy)
                local panels = math.floor(len / FENCE_STEP)
                if panels < 1 then
                    return
                end
                local trim = panels * FENCE_STEP / len
                constructionutil.makeFence(
                    { { x0, y0, 0.0 }, { x0 + dx * trim, y0 + dy * trim, 0.0 } },
                    FENCE_MODEL, FENCE_STEP, false, result.models, false, FENCE_ANGLE)
            end

            -- Fence one footprint edge, skipping the sorted openings in it.
            local function fenceEdge(along, fixed, from, to, openings)
                table.sort(openings, function(a, b) return a[1] < b[1] end)
                local cursor = from
                for __, opening in ipairs(openings) do
                    local openFrom = math.max(from, opening[1])
                    local openTo   = math.min(to, opening[2])
                    if openTo > openFrom then
                        if openFrom > cursor then
                            if along == "y" then
                                fenceRun(fixed, cursor, fixed, openFrom)
                            else
                                fenceRun(cursor, fixed, openFrom, fixed)
                            end
                        end
                        if openTo > cursor then
                            cursor = openTo
                        end
                    end
                end
                if to > cursor then
                    if along == "y" then
                        fenceRun(fixed, cursor, fixed, to)
                    else
                        fenceRun(cursor, fixed, to, fixed)
                    end
                end
            end

            -- World Way gate: the medium tram street is at most ~14 m wide, so a 32 m
            -- opening leaves clear road plus shoulder on both sides.
            local horseshoeGateHalf = 16
            local eastOpenings = {
                {  85 - horseshoeGateHalf,  85 + horseshoeGateHalf },
                { -85 - horseshoeGateHalf, -85 + horseshoeGateHalf },
            }
            -- Approach-light corridors: era B/C pads reach X = -595 from X = -560, and the
            -- landing-direction modules themselves sit 5 m inside the west edge.
            local approachGateHalf = 22
            local westOpenings = {}
            for __, runwayY in ipairs(landingRunwayYs) do
                westOpenings[#westOpenings + 1] = { runwayY - approachGateHalf, runwayY + approachGateHalf }
            end

            fenceEdge("y", airportLimitStart, bottomY, topY, westOpenings)
            fenceEdge("y", airportLimitEnd,   bottomY, topY, eastOpenings)
            fenceEdge("x", bottomY, airportLimitStart, airportLimitEnd, {})
            fenceEdge("x", topY,    airportLimitStart, airportLimitEnd, {})
        end

        -- ---------------------------------------------------------------- airside decor
        -- Windsocks, taxiway centreline lights, junction location boards, hold-short guard
        -- lights, threshold lighting and apron ground-support equipment.
        --
        -- Every model below is vanilla art reached through a ::/assets path - the same meshes
        -- the base game places itself - so nothing is copied out of another mod and nothing
        -- has to be redistributed. The airport_placeable_assets mod (mod.io 6433675) was read
        -- only to discover which base-game airside meshes exist and where they live; its own
        -- .con files point at ::/assets/stations/air/{misc,lights,luggage,signs}/... and ship
        -- no model files of their own. See DEPENDENCIES_AND_ATTRIBUTION.md.
        local function deco(id, x, y, yaw)
            result.models[#result.models + 1] = {
                id = id,
                transf = transf.rotZYXTransl(vec3.degToRad(yaw or 0, 0, 0), vec3.new(x, y, 0)),
            }
        end

        local WINDSOCK   = "::/assets/stations/air/misc/windsock.mdl"
        local PAPI       = "::/assets/stations/air/lights/approach_light_papi_c.mdl"
        local END_GREEN  = "::/assets/stations/air/lights/end_light_green_c_small.mdl"
        local END_RED    = "::/assets/stations/air/lights/end_light_red_c_small.mdl"
        local FLOOD      = "::/assets/stations/air/lights/flood_light_airfield_c.mdl"
        local APRON_LAMP = "::/stations/air/airport/ap_lamp.mdl"
        -- Yellow runway edge light (Kantenlicht), reused as a hold-short guard light.
        local GUARD_LIGHT = "::/assets/stations/air/lights/edge_light_runway_a.mdl"
        -- Green taxiway centreline light. The mesh is a 0.25 m disc on the model origin, so
        -- it can be dropped straight onto a centreline point instead of onto a street edge.
        local CENTER_LIGHT = "::/assets/stations/air/lights/center_light_taxiway_c.mdl"
        -- Location boards and apron ground-support equipment. The vanilla models cull at
        -- 256-733 m, which empties the apron once the camera pulls back to airport-overview
        -- zoom, so the boards and the two cart types point at the long-range wrappers in
        -- content/decor/long_range/. Each wrapper is the vanilla LOD tree with the same
        -- ::/assets meshes and materials and a visibleTo of 2000 m: no mesh, material or
        -- texture is copied or redistributed. The wrappers are regenerated by
        -- tools/make_vanilla_prop_wrappers.py, whose --check mode fails if one drifts.
        -- The tug, the passenger stairs and the cargo trailer stay on their vanilla paths on
        -- purpose. The mod.io model validator rejects a LOD whose mesh data passes 256 KB,
        -- and the Clark tug alone is 366 KB (its body is 261 KB), which no wrapper can change
        -- because the mesh data belongs to the base game. It also flags an opaque material
        -- that samples a DXT5 atlas, which is exactly what the era-A material does on the
        -- stairs, the trailer and the older tug. Both warnings block publication, so those
        -- props keep the vanilla draw distance rather than shipping copied art or a material
        -- workaround that alters how they render.
        -- Only the *_straight board keeps the panel on the model origin; sign_a_left /
        -- sign_a_right / sign_b_* carry a 26 m mesh offset (they are built for a street-edge
        -- slot), which is what left the old boards 26 m away from the point they were
        -- placed at.
        local LONG_RANGE    = "mae_lax_4r_overpass_1::/decor/long_range/"
        local SIGN_A        = LONG_RANGE .. "sign_a_straight.mdl"
        local TUG           = "::/assets/stations/air/misc/tug_clark_ck30_b.mdl"
        local BAG_CART      = LONG_RANGE .. "cart_baggage_b.mdl"
        local CARGO_CART    = LONG_RANGE .. "cart_cargo_b.mdl"
        local CARGO_TRAILER = "::/assets/stations/air/misc/trailer_cargo_a.mdl"
        local STAIRS_HIGH   = "::/assets/stations/air/misc/stairs_high_a.mdl"
        local STAIRS_LOW    = "::/assets/stations/air/misc/stairs_low_a.mdl"

        -- Runway ends: green on the approach (west) threshold, red on the far (east) end,
        -- and a PAPI bank on the outer side of each threshold aimed back down the approach.
        -- The runway and taxiway street styles already drop their own edge lights every
        -- 15 m, so only the ends and the glideslope need models.
        local runwayWestX = taxiwayStartX - 30
        local runwayEastX = taxiwayEndX + 30
        for __, ry in ipairs(landingRunwayYs) do
            deco(END_GREEN, runwayWestX, ry, 0)
            deco(END_RED,   runwayEastX, ry, 0)
            -- 60 m in from the threshold and 30 m to the side, well clear of the hold-short
            -- guard lights that stand on the connector shoulders at the field edges.
            deco(PAPI, runwayWestX + 60, ry + ((ry < 0) and -30 or 30), 180)
        end

        -- Windsocks: on the grass strip between each runway and its parallel taxiway,
        -- two per campus, clear of the 18 m runway shoulder and the taxiway edge.
        for __, side in ipairs({ -1, 1 }) do
            deco(WINDSOCK, -380, side * 296, 0)
            deco(WINDSOCK,  380, side * 296, 0)
        end

        -- Taxiway location boards: one per runway-turnoff junction, set just outside the 26 m
        -- taxiway pavement (half width 13 m) and turned to face the aircraft approaching the
        -- junction, so the panel reads along the taxiway instead of across it. Yaw: 0 faces
        -- -Y, 90 faces +X, 270 faces -X.
        -- No boards on the straightaways any more: a taxiway with no turnoff has nothing to
        -- sign, and the old row at X = -430/-150/150/430 was decorating bare runway edge.
        local JUNCTION_SIGN_Y = 286
        -- Every board goes through placeSign so a slot that already carries a board is never
        -- doubled up by another placement pass.
        local signAt = {}
        local function placeSign(x, y, yaw)
            for __, s in ipairs(signAt) do
                if math.abs(x - s[1]) < 3 and math.abs(y - s[2]) < 3 then return end
            end
            signAt[#signAt + 1] = { x, y }
            deco(SIGN_A, x, y, yaw)
        end
        for __, side in ipairs({ -1, 1 }) do
            local y = side * JUNCTION_SIGN_Y
            placeSign(taxiwayStartX + 22, y,  90)  -- west turnoff: board faces east
            placeSign(taxiwayEndX   - 22, y, 270)  -- east turnoff: board faces west
        end

        -- Cross-field junction boards. The board above signs the runway turnoff; this
        -- companion panel stands 8 m further inboard on the same shoulder, so the junction
        -- that carries both the runway connector and the cross-field link is signed twice -
        -- once for the turnoff, once for the field-to-field routing. The west junction exists
        -- either way (AA/B with World Way On, the straight cross-field link with it Off); the
        -- east one only exists when the east cross-field taxiway has not been removed for the
        -- World Way East entrance.
        local CROSS_SIGN_GAP = 8
        for __, side in ipairs({ -1, 1 }) do
            local y = side * JUNCTION_SIGN_Y
            placeSign(taxiwayStartX + 22 + CROSS_SIGN_GAP, y, 90)
            if not hasWorldWay then
                placeSign(taxiwayEndX - 22 - CROSS_SIGN_GAP, y, 270)
            end
        end

        -- Gate boards, one per occupied module slot that owns a taxilane stub. The board sits
        -- on the stub shoulder, 16 m off the stub centreline and 16 m off the parallel taxiway
        -- centreline - 3 m clear of the 26 m pavement on both legs, outside the 7 m taxiway
        -- shoulder - and faces the taxiway, so it reads while the aircraft is still rolling
        -- along the taxiway and decides to turn in. taxilaneStubs is filled by the slot builder
        -- only for occupied terminal and hangar modules, so a terminal added in Configure
        -- brings its board and a demolished one takes its board with it. Where a neighbouring
        -- stub pavement leaves no 3 m shoulder, the board is dropped rather than moved onto
        -- the taxilane.
        local SIGN_STUB_OFFSET = 16
        local STUB_CLEARANCE   = 14 -- 13 m pavement half width + 1 m
        local function stubFree(x)
            for __, s in ipairs(taxilaneStubs) do
                if math.abs(x - s.x) < STUB_CLEARANCE then return false end
            end
            return true
        end
        for __, stub in ipairs(taxilaneStubs) do
            local y   = stub.facing * 254
            local yaw = (stub.facing > 0) and 180 or 0
            if stubFree(stub.x + SIGN_STUB_OFFSET) then
                placeSign(stub.x + SIGN_STUB_OFFSET, y, yaw)
            elseif stubFree(stub.x - SIGN_STUB_OFFSET) then
                placeSign(stub.x - SIGN_STUB_OFFSET, y, yaw)
            end
        end

        -- Taxiway centreline lights, sampled along the painted yellow line. The yellow median
        -- turns through a 90 degree taxiway junction on a quarter arc that stays tangent to both
        -- centrelines: its tangent points sit on the junction boundary, half a 26 m pavement
        -- width (13 m) from the node, so the arc is a 13 m radius centred on the concave pavement
        -- corner. Sampling the painted path - straights plus those quarter arcs - instead of the
        -- raw street edges keeps every light on the paint; the old straight run up the connector
        -- put the first two lights of each turnoff on the square corner, outside the curve.
        -- Kept off the runway-crossing connectors: those have no centreline marking.
        local CENTERLIGHT_STEP = 15
        local TURN_RADIUS = 13
        local litAt = {}
        local function centerlineLight(x, y)
            for __, p in ipairs(litAt) do
                local dx, dy = x - p[1], y - p[2]
                if dx * dx + dy * dy < 9 then
                    return
                end
            end
            litAt[#litAt + 1] = { x, y }
            deco(CENTER_LIGHT, x, y, 0)
        end
        -- pts = { {x, y}, ... }. Every interior vertex is a 90 degree taxiway corner; each run is
        -- shortened by TURN_RADIUS at both ends so the corner arc owns the last 13 m.
        local function centerlinePath(pts)
            local elements = {}
            for i = 1, #pts - 1 do
                local ax, ay = pts[i][1], pts[i][2]
                local px, py = pts[i + 1][1], pts[i + 1][2]
                local dx, dy = px - ax, py - ay
                local len = math.sqrt(dx * dx + dy * dy)
                if len > 1e-6 then
                    local ux, uy = dx / len, dy / len
                    local trimIn  = (i > 1) and TURN_RADIUS or 0
                    local trimOut = (i < #pts - 1) and TURN_RADIUS or 0
                    local usable = len - trimIn - trimOut
                    if usable > 1e-6 then
                        local sx, sy = ax + ux * trimIn, ay + uy * trimIn
                        elements[#elements + 1] = {
                            x0 = sx, y0 = sy,
                            x1 = sx + ux * usable, y1 = sy + uy * usable,
                            length = usable,
                        }
                    end
                    if i < #pts - 1 then
                        local ddx, ddy = pts[i + 2][1] - px, pts[i + 2][2] - py
                        local l2 = math.sqrt(ddx * ddx + ddy * ddy)
                        if l2 > 1e-6 then
                            local vx, vy = ddx / l2, ddy / l2
                            -- Arc from A = P - R*u to B = P + R*v around C = P + R*(v - u),
                            -- i.e. around the concave pavement corner of the junction.
                            elements[#elements + 1] = {
                                arc = true,
                                cx = px + TURN_RADIUS * (vx - ux),
                                cy = py + TURN_RADIUS * (vy - uy),
                                ax = -TURN_RADIUS * vx, ay = -TURN_RADIUS * vy,
                                bx =  TURN_RADIUS * ux, by =  TURN_RADIUS * uy,
                                length = math.pi * TURN_RADIUS / 2,
                            }
                        end
                    end
                end
            end
            local travelled, nextAt = 0, 0
            for __, e in ipairs(elements) do
                while nextAt <= travelled + e.length + 1e-6 do
                    local t = (e.length > 1e-6) and ((nextAt - travelled) / e.length) or 0
                    if e.arc then
                        local th = t * math.pi / 2
                        local c, s = math.cos(th), math.sin(th)
                        centerlineLight(e.cx + e.ax * c + e.bx * s,
                                        e.cy + e.ay * c + e.by * s)
                    else
                        centerlineLight(e.x0 + (e.x1 - e.x0) * t,
                                        e.y0 + (e.y1 - e.y0) * t)
                    end
                    nextAt = nextAt + CENTERLIGHT_STEP
                end
                travelled = travelled + e.length
            end
        end
        -- Parallel taxiways: straight, stopping on the tangent point of each end arc.
        for __, side in ipairs({ -1, 1 }) do
            local ty = side * 270
            centerlinePath({
                { taxiwayStartX + TURN_RADIUS, ty },
                { taxiwayEndX   - TURN_RADIUS, ty },
            })
        end
        if hasWorldWay then
            -- Northbound AA along X = -500, then the B bypass 30 m west of it.
            centerlinePath({
                { taxiwayStartX,      taxiSouth_Y },
                { taxiwayStartX,      taxiNorth_Y },
                { taxiwayStartX - 30, taxiNorth_Y },
                { taxiwayStartX - 30, taxiSouth_Y },
                { taxiwayStartX,      taxiSouth_Y },
            })
        else
            -- World Way off: the symmetrical west and east cross-field links.
            centerlinePath({ { taxiwayStartX, taxiNorth_Y }, { taxiwayStartX, taxiSouth_Y } })
            centerlinePath({ { taxiwayEndX,   taxiNorth_Y }, { taxiwayEndX,   taxiSouth_Y } })
        end
        -- Turnoff arcs: the centreline leaves the parallel taxiway on the junction fillet and
        -- runs up the connector to the runway hold line, where the guard lights stand. Past
        -- that line the aircraft is crossing a runway, which carries no taxiway centreline.
        for __, side in ipairs({ -1, 1 }) do
            local ty = side * 270
            local holdY = side * 330 - side * 30
            for __, endX in ipairs({ taxiwayStartX, taxiwayEndX }) do
                -- Approach along the parallel taxiway so the sampled fillet is the concave one
                -- the paint uses, then follow the connector straight up to the hold line.
                local approachX = endX + ((endX == taxiwayStartX) and TURN_RADIUS or -TURN_RADIUS)
                centerlinePath({ { approachX, ty }, { endX, ty }, { endX, holdY } })
            end
        end

        -- Runway guard lights: the yellow runway edge light used as a hold-short pair, one on
        -- each shoulder of the connector, 30 m short of the runway centreline and 16 m off
        -- the connector centreline (13 m pavement half width + 3 m clear of the shoulder).
        -- The second pair guards the outer runway, which the same connector reaches after
        -- crossing the inner one.
        local GUARD_X = 16
        for __, side in ipairs({ -1, 1 }) do
            local innerRunway = side * 330
            local outerRunway = side * 389
            for __, endX in ipairs({ taxiwayStartX, taxiwayEndX }) do
                for __, holdY in ipairs({ innerRunway - side * 30, outerRunway - side * 30 }) do
                    deco(GUARD_LIGHT, endX - GUARD_X, holdY, 0)
                    deco(GUARD_LIGHT, endX + GUARD_X, holdY, 0)
                end
            end
        end

        -- Ground support equipment. Parked on the apron strip behind the aircraft nose stop:
        -- the modules end at |Y| = 230 and the gate taxilanes start at |Y| = 239, so this 9 m
        -- band is off the movement area and outside the wingtip path. Every prop is laid out
        -- along X (the models' long axis is local X at yaw 0), so the trains stay inside the
        -- strip, and every prop is checked against the ones already placed, so nothing
        -- interpenetrates even when two stands share a forecourt.
        local GSE_Y = 235
        local function moduleXs(slotId, offset)
            local xs = {}
            for k = 0, numSlots do
                if params.modules[slotId + k] ~= nil then
                    xs[#xs + 1] = taxiwayStartX + slotDistance * k + offset
                end
            end
            table.sort(xs)
            return xs
        end
        -- Free apron run left and right of stand i, measured from its centreline to the edge
        -- of the neighbour's 26 m taxilane.
        local function freeRun(xs, i)
            local x = xs[i]
            local left  = x - (xs[i - 1] or (x - 1000)) - 13
            local right = (xs[i + 1] or (x + 1000)) - x - 13
            return left, right
        end
        for __, side in ipairs({ -1, 1 }) do
            local termId  = (side < 0) and terminal2SlotId or terminal1SlotId
            local hangId  = (side < 0) and hangar2SlotId or hangar1SlotId
            local gates   = moduleXs(termId, slotDistance / 2)
            local hangars = moduleXs(hangId, 0)
            local gseX = {}

            -- Every prop goes through gse() so the next one can be tested against it.
            local function gse(id, x, yaw, halfX)
                gseX[#gseX + 1] = { x - (halfX or 2.6), x + (halfX or 2.6) }
                deco(id, x, side * GSE_Y, yaw)
            end
            local function gseFree(x, half)
                for __, s in ipairs(gseX) do
                    if x + half > s[1] and x - half < s[2] then return false end
                end
                return true
            end
            local function baggageTrain(x, dir)
                local yaw = (dir > 0) and 0 or 180
                gse(TUG,      x,             yaw, 1.4)
                gse(BAG_CART, x + dir * 3.2, yaw)
                gse(BAG_CART, x + dir * 6.6, yaw)
            end

            -- One baggage train per stand, on the side with room for it. A stand whose
            -- neighbours are only one slot away keeps its forecourt clear instead.
            for i, gx in ipairs(gates) do
                local spaceL, spaceR = freeRun(gates, i)
                -- Train footprint is gx + 13.7 .. gx + 23.8, so test its centre with a 5.1 m
                -- half length against the trains already parked on this apron.
                if spaceR >= 24 and gseFree(gx + 18.7, 5.1) then
                    baggageTrain(gx + 15, 1)
                elseif spaceL >= 24 and gseFree(gx - 18.7, 5.1) then
                    baggageTrain(gx - 15, -1)
                end
            end

            -- Passenger stairs beside each stand, on whichever side the trains left free.
            for i, gx in ipairs(gates) do
                if gseFree(gx - 14, 2.2) and gseFree(gx - 19, 1.0) then
                    gse(STAIRS_HIGH, gx - 14, 180, 2.0)
                    gse(STAIRS_LOW,  gx - 19, 180, 1.0)
                elseif gseFree(gx + 14, 2.2) and gseFree(gx + 19, 1.0) then
                    gse(STAIRS_HIGH, gx + 14, 0, 2.0)
                    gse(STAIRS_LOW,  gx + 19, 0, 1.0)
                end
            end

            -- Staging row in the gap between two stands at least three slots apart: a line of
            -- cargo dollies ready to be towed out.
            for i = 1, #gates - 1 do
                if gates[i + 1] - gates[i] >= 60 then
                    local mid = (gates[i] + gates[i + 1]) / 2
                    for __, dx in ipairs({ -4.4, 0, 4.4 }) do
                        if gseFree(mid + dx, 1.7) then
                            gse(CARGO_TRAILER, mid + dx, 0, 1.7)
                        end
                    end
                end
            end

            -- Cargo kit in front of an isolated hangar door: a tug, two cargo carts and a low
            -- passenger stair for the crew.
            for i, hx in ipairs(hangars) do
                local spaceL, spaceR = freeRun(hangars, i)
                if spaceL >= 30 and spaceR >= 30 then
                    if gseFree(hx - 16, 1.6) then gse(TUG, hx - 16, 0, 1.4) end
                    if gseFree(hx - 11, 2.6) then gse(CARGO_CART, hx - 11, 0, 2.5) end
                    if gseFree(hx - 5.5, 2.6) then gse(CARGO_CART, hx - 5.5, 0, 2.5) end
                    if gseFree(hx + 16, 1.2) then gse(STAIRS_LOW, hx + 16, 180, 1.0) end
                end
            end

            -- Apron lamps and the airfield floodlight masts, on the same strip but only where
            -- no prop stands: the old row at |Y| = 248 was inside the 239..270 taxilane band
            -- wherever a gate happened to line up with a lamp.
            for i = 1, 4 do
                for __, dir in ipairs({ -1, 1 }) do
                    local lx = dir * i * 100
                    if gseFree(lx, 1.0) then
                        gse(APRON_LAMP, lx, 0, 1.0)
                    end
                end
            end
            for __, dir in ipairs({ -1, 1 }) do
                for __, off in ipairs({ 0, 10, -10, 20, -20, 30, -30, 40, -40 }) do
                    if gseFree(dir * 430 + off, 2.6) then
                        gse(FLOOD, dir * 430 + off, 0, 2.6)
                        break
                    end
                end
            end
        end

        -- Flat plaza face appended to the existing EQUAL alignment list so the central
        -- LAX World Way horseshoe apron (X: centralMinX..pavingMaxX, Y: -120..+120, i.e.
        -- -445..540 with World Way On and -530..540 with it Off) is aligned flat to
        -- z = 0, which lets TF3 clear stray map trees, bushes and rocks left inside the
        -- concrete paving on placement/configure.
        -- A brand-new counter-clockwise table literal on purpose: it must NOT reuse the
        -- plaza groundFace table (sharing one Lua table between groundFaces and
        -- terrainAlignmentLists is not safe for the native converter), and it must NOT
        -- be a second terrainAlignmentLists entry -- that earlier variant raised
        -- "Value is not a table" in ModuleBulldozerAction when Configure's bulldozer ran.
        terrain_faces[#terrain_faces + 1] = {
            { centralMinX, -pavingHalfY, 0 },
            { pavingMaxX,  -pavingHalfY, 0 },
            { pavingMaxX,   pavingHalfY, 0 },
            { centralMinX,  pavingHalfY, 0 },
        }

        result.terrainAlignmentLists = {
            { type = "EQUAL", faces = terrain_faces, slopeLow = 0.275, slopeHigh = 0.6 },
        }

        modulesutil.makeAutoExtras(result, autoMaker)
        result.subconstructions = {
            {
                runways = southRunways, models = result.models, colliders = result.colliders,
                terrainAlignmentLists = result.terrainAlignmentLists, groundFaces = result.groundFaces,
                labelText = result.labelText, laneLists = {}, tag = 0, constructionTag = "airplane",
            },
        }
        if dualAirfield then
            result.subconstructions[2] = {
                runways = northRunways, models = {}, colliders = {},
                terrainAlignmentLists = {}, groundFaces = {}, labelText = {},
                laneLists = {}, tag = 1, constructionTag = "airplane_north",
            }
        end

        result.cost = 0
        local passCap = modulesutil.getStationPoolCapacities(params.modules, result)
        local stationComfortFactor = modulesutil.getStationPoolComfortFactor(params.modules, result)

        result.terminateConstructionHook = function()
            modulesutil.addAutoSnap(params, result)

            -- Dual-Airfield Mode: route North Terminals (y > 0) from subcon[1] -> subcon[2] (Runways 24L/24R)
            if dualAirfield and result.subconstructions[1] and result.subconstructions[2] then
                local southSc = result.subconstructions[1]
                local northSc = result.subconstructions[2]
                if southSc.station and southSc.station.terminals and #southSc.station.terminals > 0 then
                    local keptSouth = {}
                    local movedNorth = {}
                    local laneRemap = {}
                    local movedToNorth = {}
                    local function cloneLaneList(oldIdx)
                        if laneRemap[oldIdx] ~= nil then return laneRemap[oldIdx] end
                        local src = southSc.laneLists[oldIdx + 1]
                        if not src then return oldIdx end
                        local newIdx = #northSc.laneLists
                        northSc.laneLists[newIdx + 1] = src
                        laneRemap[oldIdx] = newIdx
                        movedToNorth[oldIdx] = true
                        return newIdx
                    end

                    for _, term in ipairs(southSc.station.terminals) do
                        local yCoord = -1
                        if term.vehicleNode and southSc.laneLists[term.vehicleNode[1] + 1] then
                            local ll = southSc.laneLists[term.vehicleNode[1] + 1]
                            if ll.nodes and ll.nodes[1] and ll.nodes[1][1] then
                                yCoord = ll.nodes[1][1][2] or -1
                            end
                        end
                        if yCoord > 0 then
                            if term.vehicleNode then
                                term.vehicleNode = { cloneLaneList(term.vehicleNode[1]), term.vehicleNode[2] }
                            end
                            if term.vehicleEdges then
                                local ve = {}
                                for i, e in ipairs(term.vehicleEdges) do ve[i] = { cloneLaneList(e[1]), e[2] } end
                                term.vehicleEdges = ve
                            end
                            if term.personNodes then
                                local pn = {}
                                for i, n in ipairs(term.personNodes) do pn[i] = { cloneLaneList(n[1]), n[2] } end
                                term.personNodes = pn
                            end
                            if term.personEdges then
                                local pe = {}
                                for i, e in ipairs(term.personEdges) do pe[i] = { cloneLaneList(e[1]), e[2] } end
                                term.personEdges = pe
                            end
                            movedNorth[#movedNorth + 1] = term
                        else
                            keptSouth[#keptSouth + 1] = term
                        end
                    end

                    local newSouthLanes = {}
                    local southRemap = {}
                    for laneIndex, laneList in ipairs(southSc.laneLists) do
                        local oldIdx = laneIndex - 1
                        if not movedToNorth[oldIdx] then
                            southRemap[oldIdx] = #newSouthLanes
                            newSouthLanes[#newSouthLanes + 1] = laneList
                        end
                    end
                    for _, term in ipairs(keptSouth) do
                        if term.vehicleNode then
                            term.vehicleNode[1] = southRemap[term.vehicleNode[1]]
                        end
                        for _, edge in ipairs(term.vehicleEdges or {}) do
                            edge[1] = southRemap[edge[1]]
                        end
                        for _, node in ipairs(term.personNodes or {}) do
                            node[1] = southRemap[node[1]]
                        end
                        for _, edge in ipairs(term.personEdges or {}) do
                            edge[1] = southRemap[edge[1]]
                        end
                    end
                    southSc.laneLists = newSouthLanes
                    southSc.station.terminals = keptSouth
                    if #movedNorth > 0 then
                        northSc.station = {
                            terminals = movedNorth,
                            pool = { edges = {}, capacity = passCap },
                            catchmentAreas = { { position = { 0, modNorthY, 0 }, radius = 300 } },
                        }
                    end
                end
            end

            -- Qualify relative native module groundFace keys to base namespace
            for _, subcon in ipairs(result.subconstructions) do
                for _, gf in ipairs(subcon.groundFaces or {}) do
                    for _, m in ipairs(gf.modes or {}) do
                        if type(m.key) == "string" and not m.key:find("::") then
                            if m.key:sub(1, 8) == "airport/" then
                                m.key = "::/stations/air/" .. m.key
                            elseif m.key:sub(1, 7) == "shared/" then
                                m.key = "::/infrastructure/" .. m.key
                            end
                        end
                    end
                end
            end

            -- Built-in Station & Depot Range multiplier (1x / 1.5x / 2x / 3x / 4x)
            local rangeMultipliers = { 1.0, 1.5, 2.0, 3.0, 4.0 }
            local rangeMult = rangeMultipliers[params.mae_range or 1] or 1.0
            if rangeMult ~= 1.0 then
                for _, subcon in ipairs(result.subconstructions) do
                    if subcon.station and subcon.station.catchmentAreas then
                        for _, ca in ipairs(subcon.station.catchmentAreas) do
                            if type(ca.radius) == "number" then ca.radius = ca.radius * rangeMult end
                        end
                    end
                    if subcon.depot and subcon.depot.catchmentArea and type(subcon.depot.catchmentArea.radius) == "number" then
                        subcon.depot.catchmentArea.radius = subcon.depot.catchmentArea.radius * rangeMult
                    end
                end
            end

            local subcon2 = result.subconstructions
            result.subconstructions = {}
            for _, subcon in ipairs(subcon2) do
                if not subcon.station or (subcon.station and #subcon.station.terminals > 0) then
                    if subcon.station ~= nil then
                        subcon.station.pool = { capacity = passCap }
                        if subcon.station.terminals ~= nil and #subcon.station.terminals > 0 then
                            for _, terminal in ipairs(subcon.station.terminals) do
                                terminal.comfortFactor = 1 + stationComfortFactor
                            end
                        end
                    end
                    constructionutil.addStationCapacities(subcon)
                    table.insert(result.subconstructions, subcon)
                else
                    subcon.station = nil
                    table.insert(result.subconstructions, subcon)
                end
            end
        end
        return result
    end,
}
end
