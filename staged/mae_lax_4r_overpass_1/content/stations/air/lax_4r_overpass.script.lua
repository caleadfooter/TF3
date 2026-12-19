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
-- clamp() for the World Way tram level. Base-game scripts require the module as math_util
-- (base/vehicle_metadata_util.lua, gui/main/builtin.lua); without this line `math_util` is a
-- plain nil global and every tool upgrade of a placed airport throws
-- "attempt to index global 'math_util' (a nil value)".
local math_util = require "::/scripts/mathutil.lua"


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
-- Plain tram street, no catenary: the horseshoe when its Tram Track is set to "Yes" (overhead wire off).
local HORSESHOE_STREET_PLAIN = "::/infrastructure/street/town/town_new_medium.street_template"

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
-- switches the overhead wire. A fresh placement gets level 3 (electric).
local function horseshoeTramLevel(params)
    if type(params) == "table" and type(params.worldWayTram) == "number" then
        return math_util.clamp(params.worldWayTram, 1, 3)
    end
    return 3
end

-- Street template and tramTrackType for a horseshoe level.
local function horseshoeStreet(level)
    if level >= 3 then
        return HORSESHOE_STREET, "ELECTRIC"
    end
    if level == 2 then
        return HORSESHOE_STREET_PLAIN, "YES"
    end
    return HORSESHOE_STREET_PLAIN
end

-- Reads the tram track level a tool asks for when it only reports the street template it drew.
-- The template pairs are unambiguous: the electrified medium town street is level 3 (rails and
-- overhead wire), the plain medium town street is its catenaryRemove twin and is level 2 (rails,
-- no wire), and any other street or road carries no tram track at all and is level 1. A rail
-- track template is not a street and leaves the horseshoe alone (nil).
local function drawnHorseshoeTramLevel(streetTemplate)
    local rep = api.res.streetTemplateRep
    local entry = rep.get(rep.find(streetTemplate))
    -- roadType is the RoadType record (STREET / TRACK), not a string, so it is compared the way
    -- base/mod.script.tl and construction_react_util.tl compare it.
    if entry == nil or entry.roadType ~= api.type["enum"].RoadType.STREET then
        return nil
    end
    if streetTemplate == HORSESHOE_STREET or entry.catenaryRemove ~= nil then
        return 3
    end
    if entry.catenaryAdd ~= nil then
        return 2
    end
    return 1
end

-- The horseshoe level a tool leaves behind, or nil when the tool asks for a worldWayTram that already
-- matches what the horseshoe shows. The value only reaches the no-op updateFn from a new airport or a
-- save-load, where it does the same thing every time, so it cannot stop a tool from being applied.
local function horseshoeTramTrack(params, requested)
    local level = horseshoeTramLevel(params)
    if requested == nil or requested == level then
        return nil
    end
    return requested
end

return {
    -- TF3 Tram Track / Catenary tools. The con.lua points isAffectedByToolScript at
    -- "...@isAffectedByToolFn" and upgradeScript at "...@upgradeFn", and the engine resolves
    -- that address against the table this module returns, so both hooks are plain fields here.
    -- They test the tool through conConfigAdd and adopt its values in upgradeFn, so a tram tool
    -- re-run rewrites the World Way horseshoe tram track in place.
    isAffectedByToolScript = {
        fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@isAffectedByToolFn",
        params = {}
    },
    upgradeScript = {
        fileName = "mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass.script@upgradeFn",
        params = {}
    },

    isAffectedByToolFn = function(captureParams, params, conConfigAdd, conConfigRemove)
        conConfigAdd = conConfigAdd or {}
        if conConfigAdd.tramTrack or conConfigAdd.tramCatenary then
            return true
        end
        if conConfigAdd.streetTemplate then
            local rep = api.res.streetTemplateRep
            local st = rep.get(rep.find(conConfigAdd.streetTemplate))
            return st ~= nil and st.roadType == api.type["enum"].RoadType.STREET
        end
        return false
    end,

    -- The tram track the tool leaves behind goes into the explicit `worldWayTram` param, and updateFn
    -- maps it onto the World Way horseshoe edge list, so a tool re-run rebuilds the horseshoe with the
    -- tram track the tool asked for. `tramTrack` (No / Yes / Electric, param_util) is read as the level
    -- itself, as modular_terminal does. When the tool only reports the street template it chose, the
    -- level comes from the tram track updateFn draws for that template: overhead wire -> 3, rails
    -- without wire -> 2, no track -> 1. Anything else leaves the horseshoe alone, which keeps the
    -- airport's own Rails that change the power layout off the tram track (they only move the runways).
    upgradeFn = function(captureParams, params, slotId, constructionConfig)
        -- A save-load or a tool that reports nothing still calls in here, so both tables are
        -- treated as optional: the horseshoe simply keeps the level it already has.
        params = params or {}
        constructionConfig = constructionConfig or {}
        local requested
        local tramTrack = constructionConfig.tramTrack
        if type(tramTrack) == "number" then
            requested = math_util.clamp(tramTrack, 1, 3)
        elseif constructionConfig.streetTemplate then
            requested = drawnHorseshoeTramLevel(constructionConfig.streetTemplate)
        end
        local level = horseshoeTramTrack(params, requested)
        if level ~= nil then
            params.worldWayTram = level
        end
        return params
    end,

    preProcessFn = function(captureParams, params, change)
        if change.added then
            params.modules[change.slotId] = change.module
        else
            params.modules[change.slotId] = nil
        end
        return params
    end,

    createTemplateFn = function(captureParams, params)
        -- The fixed four-runway template accepts legacy params without reading the removed toggles.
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

        for i = 1, 4 do
            m[landingSlotId + i]   = "mae_lax_4r_overpass_1::/stations/air/airport/airport_era_c_landing_direction.module"
        end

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

        -- Ignore saved atcMode and worldWay values. Rebuilds use four runways and World Way.
        local dualAirfield = true
        local hasWorldWay = true
        -- Preserve the saved layout indices, including saves predating Runway Direction.
        -- Index 1 approaches opposite World Way (Oceanic). Index 2 approaches from World Way (Standard).
        local flowIndex = params.mae_dir or 1
        if params.runwayOps == 2 then flowIndex = 2 end
        local westbound = flowIndex == 2
        -- MX mirrors the directed runway roll once for index 2.
        local function MX(x) return westbound and -x or x end
        local function MYaw(yaw) return westbound and ((yaw + 180) % 360) or yaw end
        local depths = { -12.0, -14.0, -16.0 }
        local zUnder = depths[params.underpassDepth or 2] or -14.0

        local taxiwayStartX = -500
        local taxiwayEndX   =  500
        local slotDistance  = 20
        local numSlots      = 50

        -- Symmetrical LAX Y coordinates (widened by +40 m per side)
        local runway25L_Y = -389 -- South Outer (LANDING)
        local runway25R_Y = -330 -- South Inner (TAKEOFF)
        local taxiSouth_Y = -270 -- South Taxiway
        local modSouthY   = -175 -- South module centers (occupy Y[-230, -120], facing -1)

        local modNorthY   =  175 -- North module centers (occupy Y[+120, +230], facing +1)
        local taxiNorth_Y =  270 -- North Taxiway
        local runway24L_Y =  330 -- North Inner (TAKEOFF)
        local runway24R_Y =  389 -- North Outer (LANDING)

        -- There is no mid-runway crossing taxiway: a landed aircraft used it to leave the outer runway
        -- early and backtracked along the runway to reach it. Arrivals roll on to the exit at X = +500.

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

        -- Tree clearing outside the World Way infield.
        -- Evidence: areas inside a result.colliders box came out tree-free (commit 5c5e8e7), the band
        -- between the two airfield boxes kept its trees although the flat EQUAL alignment and the paving
        -- already covered it, and a build with 84 invisible.mdl bounding-box models over the band
        -- (mae_lax_4r_trees_1) still left the trees. The vanilla airfield/airport scripts clear their
        -- land with a BOX collider as well. So a collider is the working mechanism, but a collider also
        -- blocks buildings and streets, and the infield must stay open. These boxes therefore cover only
        -- the parts of the band that are not the infield: the west cap beyond the horseshoe arc (arc
        -- centreline X -445, 16 m street half width, 3 m margin) and one strip along each outer edge of
        -- the horseshoe streets (centreline Y +/-85, outer edge +/-101, 3 m margin). Same Z range as the
        -- airfield boxes (-2..38). The infield interior X > -445, |Y| < 104 has no collider.
        local function clearBox(minX, maxX, minY, maxY)
            return collider_util_serialized.createBox(
                vec3.new((minX + maxX) / 2, (minY + maxY) / 2, 18),
                vec3.new((maxX - minX) / 2, (maxY - minY) / 2, 20))
        end
        local capEndX = -445 - 16 - 3
        result.colliders[#result.colliders + 1] = clearBox(airportLimitStart, capEndX, -120, 120)
        result.colliders[#result.colliders + 1] = clearBox(capEndX, airportLimitEnd, 104, 120)
        result.colliders[#result.colliders + 1] = clearBox(capEndX, airportLimitEnd, -120, -104)

        print("[LAX-COMBINED-1] mae_lax_4r_overpass_1: script colliders " .. #result.colliders .. " (2 airfield + 3 clearing); inner X=-500 cross-field link removed; outer X=-530 retained")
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

        -- Gray concrete covers the terminal aprons and World Way plaza.
        -- Runway medians and approach-light corridors retain their terrain.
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

        -- World Way Infield is always open (rev 16: the Clear Trees / Buildable setting was removed).
        -- There is no plaza collider, so nothing blocks buildings or the Helicopter Depot inside the
        -- horseshoe, and the Helicopter Depot builds there whenever it is placed. A collider clears
        -- trees (observed in game, commit 5c5e8e7), so the collider-free band |Y| < 120 kept its trees.
        -- Rev 27 (hypothesis, NOT tested): boxes along the band's outer parts clear trees; see clearBox.

        -- Strict 1-depot cap across both airfields
        local hasHangar = false
        for k = 0, numSlots do
            if params.modules[hangar1SlotId + k] ~= nil or params.modules[hangar2SlotId + k] ~= nil then
                hasHangar = true
                break
            end
        end

        -- Module slots on the parallel-taxiway row deliberately skip the UI collision
        -- check. The airfield streets are part of this same construction: every taxilane
        -- stub and the threshold and East connectors land on the parallel taxiway
        -- (X = -500, -460, +460), so the street junction boxes sit inside the row of module
        -- slots. TF3 paints a slot marker red when any collider touches it. skipCollisionCheck
        -- only disables that UI painting (see construction_util_serialized.d.tl, record
        -- SlotConfig); the real collider check of the module model still applies when a module
        -- is placed or grown.
        local landingRunwayYs = { runway25R_Y, runway25L_Y, runway24L_Y, runway24R_Y }
        result.slotConfig = {
            -- The tray compares occupied slots against this cap. A rebuild must still
            -- permit all four existing modules, including when the tray is full.
            landing_a            = { maxModules = #landingRunwayYs, message = "" },
            modern_hangar        = { maxModules = 1,  message = hasHangar and _("Maximum 1 Depot per Airport") or "", skipCollisionCheck = true },
            modern_main_building = { maxModules = -1, message = "", skipCollisionCheck = true },
            modern_terminal      = { maxModules = -1, message = "", skipCollisionCheck = true },
        }
        for i, ry in ipairs(landingRunwayYs) do
            result.slots[#result.slots + 1] = {
                id = landingSlotId + i,
                transf = transf.rotZYXTransl(vec3.degToRad(MYaw(180), 0, 0), vec3.new(MX(airportLimitStart + 5), ry, 0)),
                type = "landing_a",
                spacing = { 10, 40, 15, 15 },
            }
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

        -- Give the parallel taxiways a junction node wherever a connector joins them: the West
        -- cross-field taxiway and the take-off entrance (slot 0 = X -500) and the overrun
        -- exit (slot 50 = X +500). A connector that lands on a taxiway with no node dangles, and
        -- the street proposal refuses dangling connectors. These nodes are forced, so the graph no
        -- longer depends on which module slots are occupied: a save without the south hangar gets
        -- the same graph as a fresh plop.
        local junctionSlots = { 0, numSlots }
        local function addJunctionNodes(nodes)
            for _, slot in ipairs(junctionSlots) do
                local duplicate = false
                for _, existing in ipairs(nodes) do
                    if existing == slot then duplicate = true end
                end
                if not duplicate then nodes[#nodes + 1] = slot end
            end
            table.sort(nodes)
        end
        addJunctionNodes(needsNode1)
        addJunctionNodes(needsNode2)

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

        -- The node is where the aircraft starts or ends its roll: a departure speeds up there,
        -- an arrival slows down there and taxes away from it. Take-off runs the full 920 m field,
        -- from the 06/07 threshold (X = -460) to the east line-up pad (X = +460), on the 06/07
        -- heading the approach lights point down (-X). Landing keeps that heading - approach
        -- over the west threshold where the touchdown-zone module stands, nose-wheel down behind
        -- it, roll east the full runway to the east line-up pad (X = +460) and leave by the east
        -- connector onto the parallel taxiway on the same side. The arrival never reverses.
        --
        -- Each runway is one roll lane, listed edge by edge so no edge index can point at half a
        -- runway after the engine splits a street edge at a junction. No runway has a junction
        -- between its two ends (the mid-runway crossing is removed), so a take-off cannot join
        -- the runway part-way and drive along it. A landing roll runs on to the overrun exit at
        -- X +500 (taxiwayEndX), where the aircraft leaves the runway; it never backtracks.

        local runwayWestX     = taxiwayStartX - 30   -- west end of the runway pavement
        local runwayEastX     = taxiwayEndX + 30     -- east end of the runway pavement
        local exitX                 = taxiwayEndX          -- X = +500, existing runway vertex where the arrival exit meets the inner runway
        local runwayEastThresholdX  = taxiwayEndX - 40     -- X = +460, 24/25 line-up pad
        -- OCEANCUT-BUILD: 2. Oceanic only (westbound false); Standard keeps the layout of baseline 8983995.
        -- The inner take-off runway stops at its roll end (X +460) instead of the runway-end vertex (X +500), so it touches
        -- the taxiway network ONLY at its take-off entrance (X -500). An arrival on the outer runway then has exactly one way
        -- off: forward, through ONE straight axis-aligned connector at X +500 from the parallel taxiway (Y +/-270) to the
        -- outer runway (Y +/-389). The connector does not land on, or cross, the inner runway.
        local oceanicCutback = not westbound
        local takeoffEndX    = runwayEastThresholdX    -- X = +460, where a cut-back take-off runway ends
        local redLightEndX   = takeoffEndX + 10        -- X = +470, end light of a cut-back take-off runway
        -- The Oceanic LANDING node sits at X +460, 40 m BEFORE the exit connector at X +500 (vanilla MakeRunway puts its
        -- taxiway link 40 m past the landing node), so a 747 stops clear of the junction facing along the exit instead of
        -- stopping on it and turning round. The roll edges end at X +460; the 460->500 edge and the 30 m end stub stay as
        -- plain runway behind the node. Standard keeps its node on the X -500 vertex.
        local oceanicLateExit = oceanicCutback
        local landingNodeXs = {}   -- X of each LANDING node as built (filled by makeRunway), printed as proof below

        local function makeRunway(targetRunways, y, landing, takeoff)
            -- Vanilla MakeRunway point order (airport.script.lua:362): end-light stub, west
            -- threshold, the 40 m line-up pad, then the long middle to the east line-up pad and
            -- its threshold and stub. The take-off node is the start of the roll (X -460) and the
            -- landing node is its end (X +460), as in vanilla. The roll is walked west-to-east, so no
            -- lane order has to be reversed and all four runways come out of this one function.
            local pts = { MX(taxiwayStartX - 30), MX(taxiwayStartX), MX(taxiwayStartX + 40), MX(taxiwayEndX - 40), MX(taxiwayEndX), MX(taxiwayEndX + 30) }
            addEdge(runway_large, pts[1], y, pts[2], y)
            addEdge(runway_large, pts[2], y, pts[3], y)
            -- The take-off node is the start of the roll (X -460, pts[3]) and the taxiway entrance joins
            -- the runway 40 m BEHIND it at the pavement start (X -500, pts[2]), exactly as in vanilla
            -- airport.script.lua MakeRunway: the taxiway link is at taxiwayStartX and the TAKEOFF node is
            -- at taxiwayStartX + waitSize (40 m), so an aircraft joins the runway, drives forward onto the
            -- 40 m pad and reaches the node already facing down the roll. With the node ON the junction
            -- (db109c0, and the original X -460 layout) the 747 stopped at the junction pointing back out
            -- of the pavement and had to turn round (3N-T6). TF3 starts the speed-up at this node.
            local thresholdNode = #runway_large
            local firstRollEdge = #runway_large / 2
            -- One continuous roll from the line-up node (X -460) to the east line-up pad (X +460).
            addEdge(runway_large, pts[3], y, pts[4], y)
            -- A landing roll continues to the overrun exit vertex (X +500): the landing node is
            -- there, so the aircraft rolls out and turns off at the exit instead of stopping at
            -- X +460 and backtracking. A take-off roll stays bounded at X +460 (920 m from the node at X -460).
            if landing and not oceanicLateExit then
                addEdge(runway_large, pts[4], y, pts[5], y)
            end
            -- Indexed like thresholdNode (0-based node index): the end of the roll.
            local eastNode = #runway_large
            local lastRollEdge = #runway_large / 2 - 1
            local rollEdges = {}
            for e = firstRollEdge, lastRollEdge do
                rollEdges[#rollEdges + 1] = { -1, e }
            end
            if takeoff then
                targetRunways[#targetRunways + 1] = {
                    type = "TAKEOFF",
                    node = { -1, thresholdNode },
                    edges = rollEdges,
                }
            end
            if landing then
                landingNodeXs[#landingNodeXs + 1] = runway_large[eastNode][1][1]
                targetRunways[#targetRunways + 1] = {
                    type = "LANDING",
                    node = { -1, eastNode },
                    edges = rollEdges,
                }
            end
            -- Rest of the pavement: the 40 m stretch to the exit vertex (take-off runways only,
            -- landing runways already carry it) and the end-light stub. An Oceanic take-off runway
            -- ends at its roll end (X +460): no 460->500 piece and no 500->530 stub, so the runway
            -- has no vertex at the exit column and touches the taxiway network only at X -500.
            if oceanicCutback and not landing then return end
            if not landing or oceanicLateExit then
                addEdge(runway_large, pts[4], y, pts[5], y)
            end
            addEdge(runway_large, pts[5], y, pts[6], y)
        end

        -- Outer runways receive arrivals, inner runways handle departures in both directions.
        local northTarget = dualAirfield and northRunways or southRunways
        makeRunway(northTarget,  runway24L_Y, false, true)
        makeRunway(northTarget,  runway24R_Y, true,  false)
        makeRunway(southRunways, runway25R_Y, false, true)
        makeRunway(southRunways, runway25L_Y, true,  false)
        if oceanicCutback then
            -- Proof line reports the node X actually built (read back from the edge list), not a literal.
            print("[LAX-OCEANCUT-2] build 3C (oceancut_2 geometry restored): Oceanic inner runways end at X +460, single X +500 exit connector per band, LANDING node X = " .. table.concat(landingNodeXs, ", ") .. " (40 m before the exit)")
        end

        -- Segmented parallel taxiway along a given Y, from the west runway end (X = -530) to the
        -- east runway end (X = +530). Module slots only add junction nodes; they no longer decide
        -- where the taxiway stops, so the pavement reaches the 06/07 runway ends on both bands.
        local function buildParallelTaxiway(y, nodes)
            local xs, seen = { runwayWestX }, { [runwayWestX] = true }
            local function node(x)
                if not seen[x] then seen[x] = true; xs[#xs + 1] = x end
            end
            for _, v in ipairs(nodes) do node(v * slotDistance + taxiwayStartX) end
            node(runwayEastX)
            table.sort(xs)
            local prev = xs[1]
            for i = 2, #xs do
                local dist = xs[i] - prev
                if dist < 100 then
                    addEdge(taxiway, xs[i], y, prev, y)
                else
                    local segs = math.floor(dist / 50)
                    local segLen = dist / segs
                    for s = 0, segs - 1 do
                        addEdge(taxiway, prev + (s + 1) * segLen, y, prev + s * segLen, y)
                    end
                end
                prev = xs[i]
            end
        end

        -- Parallel taxiways run the whole field, from the west end of the runway roll to its east
        -- end, so no connector has to be invented anywhere else.
        -- Take-off entrance (3N): ONE connector per runway end, at the pavement start (X -500; X +500
        -- for Standard), from the parallel taxiway straight onto the inner take-off runway where the
        -- take-off node is. In game the old entrance at X -460 joined 40 m inside the pavement and a 747
        -- waited with the pavement and threshold stripes behind it, next to the cross-field taxiway:
        -- two taxiways side by side. The old X -460 and X +460 connectors are removed, so each end has
        -- one junction. There is no outer take-off loop (the rev 21 loop was refused by Configure with
        -- "ProposalData error: Construction Not Possible").
        buildParallelTaxiway(taxiSouth_Y, needsNode2)
        addEdge(taxiway, MX(taxiwayStartX), taxiSouth_Y, MX(taxiwayStartX), runway25R_Y)

        buildParallelTaxiway(taxiNorth_Y, needsNode1)
        addEdge(taxiway, MX(taxiwayStartX), taxiNorth_Y, MX(taxiwayStartX), runway24L_Y)

        -- Overrun exit (3N, verified in game as variant G). A 747-400F landing on 24R / 25L ran to the end
        -- of the runway and backtracked along it. Every way off the outer landing runway used to be the
        -- straight connector at the landing node (X = +/-460) or the overrun chain at the runway-end
        -- vertex (X = +/-500); an aircraft still rolling at the node turned round at the end. The outer
        -- link at X = +/-460 is gone: the outer landing runway is joined only at X = +/-500, by the same
        -- axis-aligned (90 degree) taxiway -> inner runway -> outer runway chain as the published 1.1.1 and
        -- the vanilla airport, so a landing rolls on past the node and turns off onto the parallel
        -- taxiway at the runway end without reversing. The taxiway -> inner runway connector at X = +/-460
        -- stays (take-off line-up pad link). Duplicate-save bisect on abd5d1c: the 3dc01a0 layout (A), a
        -- dangling stub (B) and this chain without the X = +/-460 outer link (G) place in both Runway
        -- Directions; every oblique edge joined to the network (C-F), and the 3dc01a0 layout plus a stub
        -- (H), were refused with "Construction Not Possible", so the airfield network stays axis-aligned.
        -- Mirrored with Runway Direction. Slot 50 (X = +500; X -500 is slot 0) is a forced junction node.
        if oceanicCutback then
            -- Oceanic: one straight 90 degree connector per band, parallel taxiway (X +500, Y +/-270) straight to the
            -- outer landing runway vertex (X +500, Y +/-389). The inner runway has been cut back to X +460, so nothing
            -- is crossed and the node at (500, +/-270) is still the forced slot-50 taxiway node.
            addEdge(taxiway, exitX, taxiSouth_Y, exitX, runway25L_Y)
            addEdge(taxiway, exitX, taxiNorth_Y, exitX, runway24R_Y)
        else
            addEdge(taxiway, MX(exitX), taxiSouth_Y, MX(exitX), runway25R_Y)
            addEdge(taxiway, MX(exitX), runway25R_Y, MX(exitX), runway25L_Y)
            addEdge(taxiway, MX(exitX), taxiNorth_Y, MX(exitX), runway24L_Y)
            addEdge(taxiway, MX(exitX), runway24L_Y, MX(exitX), runway24R_Y)
        end

        -- Cross-field taxiways linking South <-> North airfields (shared 1-depot access!)
        if hasWorldWay then
            -- World Way = On: East cross-field taxiway at X = +500 removed to clear World Way East entrance (X = +540).
            -- Keep the outer West cross-field link at X -530 for shared depot access.
            -- The inner X -500 link overlapped the western hangar apron; omit it.
            -- The parallel taxiways retain their full runway-end spans.
            addEdge(taxiway, taxiwayStartX - 30, taxiNorth_Y, taxiwayStartX - 30, taxiSouth_Y)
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
            -- Tram track level (see horseshoeStreet above): 3 is the electric tram street with an
            -- explicit tramTrackType = "ELECTRIC", 2 is the plain tram street tagged "YES" (rails, no
            -- overhead wire), 1 is the plain tram street with no tramTrackType at all so it renders
            -- without tram rails - the same template/catenary pairing TF3's own streets ship.
            local tramLevel = horseshoeTramLevel(params)
            local tramStreet, tramTrackType = horseshoeStreet(tramLevel)
            -- tramTrackType belongs inside params (tf3-docs constructions guide, and TF3's own
            -- constructions): on the edge list itself it is ignored and the street keeps whatever
            -- the template carries. Levels 2 and 3 name it; level 1 leaves it to the template.
            local horseshoeParams = { type = tramStreet }
            if tramTrackType ~= nil then
                horseshoeParams.tramTrackType = tramTrackType
            end
            -- freeNodes marks nodes that do NOT belong to the construction. Freeing every horseshoe node
            -- (staging builds after 1.1.1, for the Tram Track tool) makes a Configure rebuild treat the
            -- whole World Way as world streets: the engine then rejects the rebuild with
            -- "ProposalData error: Construction Not Possible" (stdout.txt 2026-12-10, fresh airport, every
            -- Configure change, Station & Depot Range included). The published 1.1.1 sets no freeNodes and
            -- its range change works. Only the snap nodes are free now, as the vanilla depots do; the Tram
            -- Track tool therefore stops at the snap nodes until a rebuild-safe way is found.
            local horseshoeSnapNodes = { 0, 19, 21, 23, 25, 27 }
            local horseshoeFreeNodes = {}
            for _, node in ipairs(horseshoeSnapNodes) do horseshoeFreeNodes[#horseshoeFreeNodes + 1] = node end
            result.edgeLists[#result.edgeLists + 1] = {
                type = "STREET",
                params = horseshoeParams,
                edges = road_horseshoe,
                snapNodes = horseshoeSnapNodes,
                freeNodes = horseshoeFreeNodes,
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
        --
        -- Always built: there is no Perimeter Fence setting in Configure.
        --
        -- The real vanilla asset, and the same one the distribution center uses.
        -- The first version asked for "::/industries/fences/high_security_fence_4m.mdl",
        -- which does not exist: the game quietly drew its fallback cube instead, and a
        -- row of half-buried concrete blocks is what that looked like on the boundary.
        local FENCE_MODEL = "::/assets/buildings/ind/fences/fence_metal_4m.mdl"
        local FENCE_STEP  = 4.0     -- panel pitch; the mesh is 4.04 m, so panels overlap 4 cm
        local FENCE_ANGLE = 1.57075 -- mesh runs along local Y, makeFence aims local X

        -- One straight run. makeFence lays one panel per whole 4 m of the run and drops the remainder,
        -- because squeezeLast is false: a squeezed panel would squash its thickness, not its length. The run
        -- is passed as it is. Trimming it to whole panels first left a rounding error on the length, so
        -- makeFence's floor() placed no panel on some short chords (44 of the 79 U-turn chords). A short
        -- remainder is dropped, which is cheaper than one visibly bent fence corner every few hundred metres.
        local function fenceRun(x0, y0, x1, y1)
            local dx, dy = x1 - x0, y1 - y0
            if math.sqrt(dx * dx + dy * dy) < FENCE_STEP then
                return
            end
            constructionutil.makeFence(
                { { x0, y0, 0.0 }, { x1, y1, 0.0 } },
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
        local approachOpenings = {}
        for __, runwayY in ipairs(landingRunwayYs) do
            approachOpenings[#approachOpenings + 1] = { runwayY - approachGateHalf, runwayY + approachGateHalf }
        end
        local westOpenings = westbound and {} or approachOpenings
        local eastFenceOpenings = { eastOpenings[1], eastOpenings[2] }
        if westbound then
            for _, o in ipairs(approachOpenings) do eastFenceOpenings[#eastFenceOpenings + 1] = o end
        end

        fenceEdge("y", airportLimitStart, bottomY, topY, westOpenings)
        fenceEdge("y", airportLimitEnd,   bottomY, topY, eastFenceOpenings)
        fenceEdge("x", bottomY, airportLimitStart, airportLimitEnd, {})
        fenceEdge("x", topY,    airportLimitStart, airportLimitEnd, {})

        -- World Way entrance curbs. The fence carries on inward from each side of the east gate along the
        -- entrance road, then around the west U-turn of the horseshoe. The straight lines run on the gate's
        -- outer edge (Y = +/-101): the six lanes of the medium tram street span 24 m, so its outer edge is at
        -- Y = +/-97. The U-turn is an arc of the same 101 m radius about the arc's centre (-360, 0). It stays
        -- 19 m clear of the terminal rows (|Y| >= 120) and 26 m clear of the West cross-field taxiway edges
        -- (X = -487 at the nearest point, against the fence at X = -461).
        local curbY = 85 + horseshoeGateHalf
        local curbWestX = -360
        fenceRun(airportLimitEnd, curbY, curbWestX, curbY)
        fenceRun(airportLimitEnd, -curbY, curbWestX, -curbY)

        -- The U-turn: half a circle of radius curbY about (curbWestX, 0), from the north straight's end round the
        -- west to the south straight's end. The chord count keeps every chord at 4 m or a little more (4.016 m),
        -- so makeFence places exactly one panel per chord and the joints leave no gap.
        local uTurnChords = math.floor(math.pi * curbY / FENCE_STEP)
        local uTurnStep = math.pi / uTurnChords
        for i = 0, uTurnChords - 1 do
            local a0 = math.pi / 2 + i * uTurnStep
            local a1 = a0 + uTurnStep
            fenceRun(curbWestX + curbY * math.cos(a0), curbY * math.sin(a0),
                     curbWestX + curbY * math.cos(a1), curbY * math.sin(a1))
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
        local function deco(id, x, y, yaw, scale)
            local t
            if scale and scale ~= 1 then
                -- Uniform scale with a plain 16-number column-major matrix (same form the landmark
                -- script uses): rotation about Z scaled by `scale`, translation (x, y, 0).
                local a = math.rad(yaw or 0)
                local c, sn = math.cos(a) * scale, math.sin(a) * scale
                t = { c, sn, 0, 0, -sn, c, 0, 0, 0, 0, scale, 0, x, y, 0, 1 }
            else
                t = transf.rotZYXTransl(vec3.degToRad(yaw or 0, 0, 0), vec3.new(x, y, 0))
            end
            result.models[#result.models + 1] = {
                id = id,
                transf = t,
            }
        end

        local WINDSOCK   = "::/assets/stations/air/misc/windsock.mdl"
        local WINDSOCK_SCALE = 2.5   -- vanilla windsock is tiny from the play camera
        local APRON_LAMP_SCALE = 2.0
        local PAPI       = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_approach_light_papi_c.mdl"
        local END_GREEN  = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_end_light_green_c_small.mdl"
        local END_RED    = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_end_light_red_c_small.mdl"
        local FLOOD      = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_flood_light_airfield_c.mdl"
        local APRON_LAMP = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_ap_lamp_lgt.mdl"
        -- Yellow runway edge light (Kantenlicht), reused as a hold-short guard light.
        local GUARD_LIGHT = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_edge_light_runway_a.mdl"
        -- Green taxiway centreline light. The mesh is a 0.25 m disc on the model origin, so
        -- it can be dropped straight onto a centreline point instead of onto a street edge.
        local CENTER_LIGHT = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_center_light_taxiway_c.mdl"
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
        for __, ry in ipairs(landingRunwayYs) do
            deco(END_GREEN, MX(runwayWestX), ry, 0)
            if oceanicCutback and math.abs(ry) == 330 then
                deco(END_RED, redLightEndX, ry, 0)   -- cut-back inner take-off runway ends at X +460
            else
                deco(END_RED, MX(runwayEastX), ry, 0)
            end
            -- 10 m in from the runway start and 30 m to the side: beside the start of the runway,
            -- 40 m short of the X -460 line-up connector so it no longer sits against the taxiway.
            deco(PAPI, MX(runwayWestX + 10), ry + ((ry < 0) and -30 or 30), MYaw(180))
        end

        -- Landing-direction package for every runway end whose slot has no module yet. The
        -- starter template only fills those slots on a fresh placement, so an airport created
        -- before staging build 8 carries the era_c landing-direction module in slot 9001 only:
        -- one runway had the rabbit approach lights and the touchdown-zone pad, the other three
        -- had neither, which is exactly what looked like "07L lands on the zone, 06R lands long".
        -- The construction now draws the same package on all four ends in every save - the
        -- player's module set is left untouched, so a runway that already carries the module is
        -- not doubled up.
        local TOUCHDOWN_PAD = "::/stations/air/airport/era_c_sm_runway.mdl"
        local RABBIT        = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_approach_light_rabbit_c.mdl"
        for i, ry in ipairs(landingRunwayYs) do
            if params.modules[landingSlotId + i] == nil then
                deco(TOUCHDOWN_PAD, MX(airportLimitStart + 5), ry, MYaw(180))
                deco(RABBIT,        MX(airportLimitStart + 5), ry, MYaw(180))
            end
        end

        -- Windsocks: on the grass strip between each runway and its parallel taxiway,
        -- two per campus, clear of the 18 m runway shoulder and the taxiway edge.
        for __, side in ipairs({ -1, 1 }) do
            deco(WINDSOCK, -380, side * 296, 0, WINDSOCK_SCALE)
            deco(WINDSOCK,  380, side * 296, 0, WINDSOCK_SCALE)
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
            placeSign(taxiwayEndX - 22, y, 270)  -- east turnoff: board faces west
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
        -- Parallel taxiways: straight, from the west runway end to the east runway end, so the
        -- paint reaches as far as the pavement does.
        for __, side in ipairs({ -1, 1 }) do
            local ty = side * 270
            centerlinePath({
                { runwayWestX + 10, ty },
                { runwayEastX - 10, ty },
            })
        end
        if hasWorldWay then
            -- Light only the retained cross-field link, not the removed depot-side bypass.
            centerlinePath({
                { taxiwayStartX - 30, taxiNorth_Y },
                { taxiwayStartX - 30, taxiSouth_Y },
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
                -- Oceanic east exit has no inner runway to hold short of: the centreline runs up to the outer hold line.
                local lineEndY = (oceanicCutback and endX == taxiwayEndX) and (side * 389 - side * 30) or holdY
                -- Approach along the parallel taxiway so the sampled fillet is the concave one
                -- the paint uses, then follow the connector straight up to the hold line.
                local approachX = endX + ((endX == taxiwayStartX) and TURN_RADIUS or -TURN_RADIUS)
                centerlinePath({ { approachX, ty }, { endX, ty }, { endX, lineEndY } })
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
            -- Take-off entrance (X -500, X +500 for Standard) only reaches the take-off runway.
            deco(GUARD_LIGHT, MX(taxiwayStartX) - GUARD_X, innerRunway - side * 30, 0)
            deco(GUARD_LIGHT, MX(taxiwayStartX) + GUARD_X, innerRunway - side * 30, 0)
            -- Overrun exit (X +500, X -500 for Standard) crosses the take-off and the landing runway.
            -- Oceanic: the cut-back inner runway ends short of the connector, so only the outer hold line remains.
            local exitHolds = oceanicCutback and { outerRunway - side * 30 } or { innerRunway - side * 30, outerRunway - side * 30 }
            for __, holdY in ipairs(exitHolds) do
                deco(GUARD_LIGHT, MX(taxiwayEndX) - GUARD_X, holdY, 0)
                deco(GUARD_LIGHT, MX(taxiwayEndX) + GUARD_X, holdY, 0)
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
            local mainId  = (side < 0) and mainBuilding2SlotId or mainBuilding1SlotId
            local gates   = moduleXs(termId, slotDistance / 2)
            local hangars = moduleXs(hangId, 0)
            local mains   = moduleXs(mainId, 0)
            local gseX = {}

            -- Every prop goes through gse() so the next one can be tested against it.
            local function gse(id, x, yaw, halfX, scale)
                gseX[#gseX + 1] = { x - (halfX or 2.6), x + (halfX or 2.6) }
                deco(id, x, side * GSE_Y, yaw, scale)
            end
            local function gseFree(x, half)
                for __, s in ipairs(gseX) do
                    if x + half > s[1] and x - half < s[2] then return false end
                end
                return true
            end
            local function slotFree(x, half)
                for __, gx in ipairs(gates) do
                    if x + half > gx - 15 and x - half < gx + 15 then return false end
                end
                for __, hx in ipairs(hangars) do
                    if x + half > hx - 22 and x - half < hx + 22 then return false end
                end
                for __, mx in ipairs(mains) do
                    if x + half > mx - 22 and x - half < mx + 22 then return false end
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
                    if gseFree(lx, 1.5) and slotFree(lx, 1.5) then
                        gse(APRON_LAMP, lx, 0, 1.5, APRON_LAMP_SCALE)
                    end
                end
            end
            for __, dir in ipairs({ -1, 1 }) do
                for __, off in ipairs({ 0, 10, -10, 20, -20, 30, -30, 40, -40 }) do
                    local fx = dir * 430 + off
                    if gseFree(fx, 2.6) and slotFree(fx, 2.6) then
                        gse(FLOOD, fx, 0, 2.6)
                        break
                    end
                end
            end
        end

        -- Flat plaza face appended to the existing EQUAL alignment list so the central
        -- LAX World Way horseshoe apron (X: centralMinX..pavingMaxX, Y: -120..+120, i.e.
        -- -445..540 with World Way On and -530..540 with it Off) is aligned flat to
        -- z = 0. Whether alignment alone clears stray trees is unproven: commit 5c5e8e7 saw trees
        -- survive in this band; the outer parts of the band get clearing colliders (see clearBox).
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

            -- Qualify unqualified base-game paths injected by vanilla modules into models and
            -- groundFaces. Vanilla ap_main/ap_terminal/ap_hangar emit relative ground-texture keys
            -- (airport/ap_main.gtex), and vanilla airport_era_{b,c}_landing_direction modules emit
            -- leading-slash base paths (approach_light_rabbit_c.mdl, era_c_sm_runway.mdl, none.gtex)
            -- which TF3 otherwise resolves under this mod's namespace (mae_lax_4r_overpass_1::/).
            local function qualifyBaseResources(models, groundFaces)
                for _, mdl in ipairs(models or {}) do
                    if type(mdl.id) == "string" and not mdl.id:find("::", 1, true) then
                        if mdl.id:sub(1, 1) == "/" then
                            mdl.id = "::" .. mdl.id
                        end
                    end
                end
                for _, gf in ipairs(groundFaces or {}) do
                    for _, m in ipairs(gf.modes or {}) do
                        if type(m.key) == "string" and not m.key:find("::", 1, true) then
                            if m.key:sub(1, 1) == "/" then
                                m.key = "::" .. m.key
                            elseif m.key:sub(1, 8) == "airport/" then
                                m.key = "::/stations/air/" .. m.key
                            elseif m.key:sub(1, 7) == "shared/" then
                                m.key = "::/infrastructure/" .. m.key
                            end
                        end
                    end
                end
            end
            qualifyBaseResources(result.models, result.groundFaces)
            for _, subcon in ipairs(result.subconstructions) do
                qualifyBaseResources(subcon.models, subcon.groundFaces)
            end

            -- Built-in Station & Depot Range multiplier, 2x (default), 4x or 8x. The saved value
            -- is the index into this list and the list mirrors the con / metacon param values.
            local rangeMultipliers = { 2.0, 4.0, 8.0 }
            local rangeMult = rangeMultipliers[params.mae_range or 1] or rangeMultipliers[1]
            -- Base Maintenance Capacity: the vanilla hangar ships maintenancePool = 16; LAX raises it
            -- to 24. Every depot and catchment table is replaced by a fresh copy and its radius is set
            -- from the base radius read off the module result in this same call, so the pool and the
            -- range are recomputed from base values on every rebuild and never compound on a table
            -- shared with a module or kept from an earlier build (Configure range changes included).
            local LAX_MAINTENANCE_POOL = 24
            for _, subcon in ipairs(result.subconstructions) do
                if subcon.depot then
                    local hangarCopy = {}
                    for k, v in pairs(subcon.depot) do hangarCopy[k] = v end
                    if type(hangarCopy.catchmentArea) == "table" then
                        local ca = {}
                        for k, v in pairs(hangarCopy.catchmentArea) do ca[k] = v end
                        if type(ca.radius) == "number" then ca.radius = ca.radius * rangeMult end
                        hangarCopy.catchmentArea = ca
                    end
                    hangarCopy.maintenancePool = LAX_MAINTENANCE_POOL
                    subcon.depot = hangarCopy
                end
                if subcon.station and type(subcon.station.catchmentAreas) == "table" then
                    local areas = {}
                    for i, ca in ipairs(subcon.station.catchmentAreas) do
                        local copy = {}
                        for k, v in pairs(ca) do copy[k] = v end
                        if type(copy.radius) == "number" then copy.radius = copy.radius * rangeMult end
                        areas[i] = copy
                    end
                    local stationCopy = {}
                    for k, v in pairs(subcon.station) do stationCopy[k] = v end
                    stationCopy.catchmentAreas = areas
                    subcon.station = stationCopy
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
