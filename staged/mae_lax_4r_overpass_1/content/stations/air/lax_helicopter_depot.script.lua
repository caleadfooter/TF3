-- Maverick LAX Helicopter Depot (script). Standalone construction, see lax_helicopter_depot.con.lua.
-- Two subconstructions. The TF3 constructions guide says "some game functions cannot share a subconstruction,
-- so a construction with a station and a depot needs one subconstruction for each":
--   tag 100, Depot: the vanilla heliport hangar (heliport.mdl) with the depot node on its door, and the H pad
--            (heliport_module.mdl) with its LANDING and TAKEOFF runways.
--   tag 300, Road Station: the truck yard that Advanced Maintenance supplies arrive through.
-- Metres in the construction frame: +X east, +Y north, the road lies on the south side (-Y).
-- Vehicle lanes join only where their endpoints coincide exactly. The H pad lanes and the depot lanes meet at
-- the H pad's east ends and at the depot node, all inside subconstruction 100.

local transf = require "::/scripts/mat4.tl"
local vec3 = require "::/scripts/vec3.tl"
local laneutil = require "::/scripts/construction/laneutil.lua"
local constructionutil = require "::/scripts/construction/constructionutil.lua"

local MOD_ID = "mae_lax_4r_overpass_1"

-- Surfaces. The apron is this mod's own all-climate LAX concrete, shipped in the package, so it has
-- no external dependency. The yard strip is the base game's asphalt. The literal keeps the mod prefix
-- so tools/verify_asset_paths.py resolves it inside this mod.
local APRON = "mae_lax_4r_overpass_1::/ground_texture/lax_apron_concrete.gtex"
local ASPHALT = "::/terrain/materials/asphalt_02/asphalt_02.gtex"

-- Two-way entrance: the only road connection, so trucks drive in and out through it.
local STREET_ENTRY = "::/infrastructure/street/constructions/entrance_new.street_template"

-- Vanilla heliport plate, 48 x 32 m, bounding box +-24 x +-16 about its origin (ground level).
local HELIPLATE = "::/stations/air/heliport/heliport_module.mdl"
-- Vanilla heliport hangar, the depot building. In the vanilla heliport.script.lua its door lane starts at
-- (0.232, 3.975) in mesh coordinates, and its footprint is x 0..49.27, y -15..53.58.
-- Advanced Maintenance places its supply stock at the first model of a depot subconstruction, so the
-- hangar stays the first model.
local HANGAR_MODEL = "::/stations/air/heliport/heliport.mdl"
local HANGAR_DOOR = { x = 0.232, y = 3.975 }
local HANGAR_BOX = { minX = 0.0, maxX = 49.27, minY = -15.0, maxY = 53.58 }

-- The depot node is the hangar door. The helicopter lanes end and start there, and the hangar is placed so
-- that its door lands on the node, which puts the hangar east of the H pad.
local DOOR_X, DOOR_Y = 0.0, 0.0
local HANGAR_X, HANGAR_Y = DOOR_X - HANGAR_DOOR.x, DOOR_Y - HANGAR_DOOR.y
local DEPOT_CENTRE_X = (HANGAR_BOX.minX + HANGAR_BOX.maxX) / 2 + HANGAR_X
local DEPOT_CENTRE_Y = (HANGAR_BOX.minY + HANGAR_BOX.maxY) / 2 + HANGAR_Y

-- H pad: the plate sits west of the door, spanning x -49..-1 and y -2..30. Landing runs west to east along
-- LAND_Y, takeoff east to west along TAKEOFF_Y, both inside the plate.
local PLATE_X, PLATE_Y = -25.0, 14.0
local LAND_Y, TAKEOFF_Y = 6.0, 22.0
local PAD_WEST_X, PAD_EAST_X = -45.0, -5.0

-- Apron under the hangar, the H pad and the yard. One EQUAL alignment face covers the whole site, and the
-- hangar footprint (x -0.2..49.0, y -19.0..49.6) lies inside it. The site is about 100 m east to west and
-- about 90 m north to south with the road stub, so it fits inside the LAX World Way horseshoe.
local FOOT = { minX = -50.0, maxX = 50.0, minY = -32.0, maxY = 50.0 }
-- Asphalt strip under the truck hairpin, painted over the apron.
local YARD_STRIP = { minX = -30.0, maxX = -14.0, minY = -30.0, maxY = -10.0 }

-- Road connection and truck yard, on the south side. The stub is 8 m long; its outer tip carries the
-- snap node and lies outside the apron, and both carriageways (x = STUB_X +- 2.5) join the yard.
local DRIVE_SPAN = 8.0
local STUB_X = -22.0
local ENTRY_INNER_Y = FOOT.minY - 1.0
local ENTRY_TIP_Y = ENTRY_INNER_Y - DRIVE_SPAN
local IN_X = STUB_X + 2.5    -- forward carriageway: north-bound, into the yard
local OUT_X = STUB_X - 2.5   -- backward carriageway: south-bound, back to the road
local CONNECTOR_Y = -12.0
local TRUCK_BAY_Y = -15.0
local BAY_END_Y = -23.0
local DRIVER_WALK_X = -29.0

local HELI_SPEED, HELI_WIDTH = 30.0, 8.0
local YARD_SPEED, YARD_WIDTH = 20.0, 6.0
local WALK_SPEED, WALK_WIDTH = 2.0, 3.0

local function newSubconstruction(tag)
    return { tag = tag, models = {}, groundFaces = {}, laneLists = {} }
end

-- Lane references are 0-based, so the index returned is the lane's position in laneLists minus one.
local function addLane(sub, x0, y0, x1, y1, modes, speed, width, linkable)
    table.insert(sub.laneLists, laneutil.createLane(
        { { { x0, y0, 0.0 }, { x1, y1, 0.0 } } }, modes, speed, width, linkable))
    return #sub.laneLists - 1
end

local function addModel(sub, id, x, y)
    table.insert(sub.models, {
        id = id,
        transf = transf.scaleRotZYXTransl(
            vec3.new(1.0, 1.0, 1.0),
            vec3.degToRad(0.0, 0.0, 0.0),
            vec3.new(x, y, 0.0)),
    })
end

local function faceQuad(minX, minY, maxX, maxY)
    return {
        { minX, minY, 0.0 },
        { maxX, minY, 0.0 },
        { maxX, maxY, 0.0 },
        { minX, maxY, 0.0 },
    }
end

local function addFill(sub, face, key)
    table.insert(sub.groundFaces, {
        face = face,
        modes = {
            {
                type = "FILL",
                key = key,
                texCoords = { { 0.0, 0.0 }, { 1.0, 0.0 }, { 1.0, 1.0 }, { 0.0, 1.0 } },
            },
        },
    })
end

-- Subconstruction 1 (tag 100): the depot and the H pad. The depot lanes run from the H pad's landing end into
-- the hangar door and back out to the H pad's takeoff start. The H pad is in this subconstruction because
-- its runways are the helicopters' launch and recall path from the depot node.
local function buildDepot()
    local sub = newSubconstruction(100)

    -- Lanes 0 and 1 meet the depot node on the hangar door. Lanes 2 and 3 are the H pad runway lanes.
    local depotIn = addLane(sub, PAD_EAST_X, LAND_Y, DOOR_X, DOOR_Y, { "HELICOPTER" }, HELI_SPEED, HELI_WIDTH, true)
    local depotOut = addLane(sub, DOOR_X, DOOR_Y, PAD_EAST_X, TAKEOFF_Y, { "HELICOPTER" }, HELI_SPEED, HELI_WIDTH, true)
    local landing = addLane(sub, PAD_WEST_X, LAND_Y, PAD_EAST_X, LAND_Y, { "HELICOPTER" }, HELI_SPEED, HELI_WIDTH, true)
    local takeoff = addLane(sub, PAD_EAST_X, TAKEOFF_Y, PAD_WEST_X, TAKEOFF_Y, { "HELICOPTER" }, HELI_SPEED, HELI_WIDTH, true)

    sub.runways = {
        { type = "LANDING", node = { landing, 0 }, edges = { { landing, 0 } } },
        { type = "TAKEOFF", node = { takeoff, 1 }, edges = { { landing, 0 }, { takeoff, 0 } } },
    }

    sub.depot = {
        capacity = 5,
        transportModes = { "HELICOPTER" },
        inNodes = { { depotIn, 1 } },
        outNodes = { { depotOut, 0 } },
        catchmentArea = { radius = 800, position = { DEPOT_CENTRE_X, DEPOT_CENTRE_Y, 0.0 } },
        maintenancePool = 4,
        filterTags = { "default" },
    }

    -- The hangar is the first model, which fixes where Advanced Maintenance puts the depot's supply stock.
    addModel(sub, HANGAR_MODEL, HANGAR_X, HANGAR_Y)
    addModel(sub, HELIPLATE, PLATE_X, PLATE_Y)

    local footFace = faceQuad(FOOT.minX, FOOT.minY, FOOT.maxX, FOOT.maxY)
    addFill(sub, footFace, APRON)
    addFill(sub, faceQuad(YARD_STRIP.minX, YARD_STRIP.minY, YARD_STRIP.maxX, YARD_STRIP.maxY), ASPHALT)
    sub.terrainAlignmentLists = { { type = "EQUAL", faces = { footFace } } }

    sub.metadata = { emissions = {
        { noise = 40, pollution = 80 },
        { noise = 80, pollution = 160 },
    } }
    sub.emissionEmitter = {}
    return sub
end

-- Subconstruction 2 (tag 300): the Road Station, the truck yard. A hairpin from the road stub: in on IN_X,
-- over the top, out on OUT_X past the truck bay. Advanced Maintenance supplies arrive here by truck.
local function buildYard(driveways)
    local sub = newSubconstruction(300)

    addLane(sub, IN_X, ENTRY_INNER_Y, IN_X, CONNECTOR_Y, { "TRUCK" }, YARD_SPEED, YARD_WIDTH, true)
    addLane(sub, IN_X, CONNECTOR_Y, OUT_X, CONNECTOR_Y, { "TRUCK" }, YARD_SPEED, YARD_WIDTH, true)
    addLane(sub, OUT_X, CONNECTOR_Y, OUT_X, TRUCK_BAY_Y, { "TRUCK" }, YARD_SPEED, YARD_WIDTH, true)
    local bay = addLane(sub, OUT_X, TRUCK_BAY_Y, OUT_X, BAY_END_Y, { "TRUCK" }, YARD_SPEED, YARD_WIDTH, true)
    addLane(sub, OUT_X, BAY_END_Y, OUT_X, ENTRY_INNER_Y, { "TRUCK" }, YARD_SPEED, YARD_WIDTH, true)
    local driverWalk = addLane(sub, DRIVER_WALK_X, TRUCK_BAY_Y, DRIVER_WALK_X, BAY_END_Y, { "PERSON" }, WALK_SPEED, WALK_WIDTH, true)

    -- The yard is the only station in this construction, so its station and terminal are tag 2.
    sub.station = {
        tag = 2,
        terminals = {
            {
                tag = 2,
                transportModes = { "TRUCK" },
                cargo = true,
                passengers = false,
                capacity = 10,
                cargoTransferSpeeds = {
                    { cargoTypeSet = { cargoClassesIncluded = { "GOODS" } }, loadSpeedModifier = 1.0 },
                    { cargoTypeSet = { cargoClassesIncluded = { "BULK" } }, loadSpeedModifier = 1.0 },
                    { cargoTypeSet = { cargoClassesIncluded = { "FLATBED" } }, loadSpeedModifier = 1.0 },
                    { cargoTypeSet = { cargoClassesIncluded = { "UNIVERSAL" } }, loadSpeedModifier = 1.0 },
                },
                vehicleNode = { bay, 0 },
                personEdges = { { driverWalk, 0 } },
                personNodes = { { driverWalk, 0 } },
            },
        },
        pool = { edges = {}, capacity = 0 },
        catchmentAreas = { { position = { OUT_X, TRUCK_BAY_Y, 0.0 }, radius = 250.0 } },
    }

    -- The one road connection: a two-way stub, snap node on its outer tip (node 0). Its inner end is
    -- the node the yard's inbound and outbound lanes attach to. No alignTerrain: as in the road depot.
    table.insert(driveways, {
        type = "STREET",
        params = { type = STREET_ENTRY },
        edges = {
            { { STUB_X, ENTRY_TIP_Y, 0.0 }, { 0.0, DRIVE_SPAN, 0.0 } },
            { { STUB_X, ENTRY_INNER_Y, 0.0 }, { 0.0, DRIVE_SPAN, 0.0 } },
        },
        snapNodes = { 0 },
        freeNodes = { 0 },
    })

    constructionutil.addStationCapacities(sub)
    return sub
end

-- The World Way infield is always open (rev 16 removed the Clear Trees / Buildable setting, so the
-- airport has no plaza collider). The depot always builds the complete depot; it owns the only DEPOT
-- subconstruction, so the airport keeps its own colliders and never gets a second depot (a second one
-- inside lax_4r_overpass.con trips PopulateOld2NewSubconstructions it2.second).

function data()

return {
    createTemplateFn = function(captureParams, params)
        return {}
    end,

    updateFn = function(captureParams, params)
        -- No cross-construction gate: this result is the depot, always. See the note above.

        -- The yard appends the road stub here; the engine reads it from result.edgeLists.
        local driveways = {}

        local result = {
            cost = 120000,
            maintenanceCost = 1200,
            bulldozeCost = 12000,
            slots = {},
            models = {},
            edgeLists = driveways,
            subconstructions = {
                buildDepot(),
                buildYard(driveways),
            },
        }

        -- Station & Depot Range: the depot and the truck station radii are the base values built above
        -- times the 2x, 4x or 8x multiplier, recomputed from those fresh base values on every rebuild.
        local rangeMultipliers = { 2.0, 4.0, 8.0 }
        local rangeMult = rangeMultipliers[(params and params.mae_range) or 1] or rangeMultipliers[1]
        for _, subcon in ipairs(result.subconstructions) do
            if subcon.depot and subcon.depot.catchmentArea then
                subcon.depot.catchmentArea.radius = subcon.depot.catchmentArea.radius * rangeMult
            end
            if subcon.station and subcon.station.catchmentAreas then
                for _, ca in ipairs(subcon.station.catchmentAreas) do ca.radius = ca.radius * rangeMult end
            end
        end

        -- The snap point is the road stub's outer tip, with STREET as the only snap type and interior
        -- snapping (allowSnapToBaseEdgeEnds left unset), as the vanilla road depot does. The engine then
        -- splits the straight at the tip, which makes the junction. Rev 16 used a tip 3 m inside and ends.
        result.snapPoint = {
            transf = transf.transl(vec3.new(STUB_X, ENTRY_TIP_Y, 0.0)),
            snapToBaseEdgeTypes = { "STREET" },
        }

        print(string.format("[%s] Helicopter depot built | depots=1 | helicopter lanes=4 | truck lanes=5 | driveways=%d",
            MOD_ID, #result.edgeLists))

        return result
    end,
}
end
