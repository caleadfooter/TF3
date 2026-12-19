-- Maverick LAX Theme Building - construction update script (P4 round 2).
-- Emits staged vanilla worksite props on level1..level3, the finished LAX Theme Building
-- on level4, a clean EQUAL terrain alignment, colliders, and empty groundFaces so the
-- underlying LAX apron shows through without any lot-wide FILL square.

local HALF_LOT = 52.5
local HALF_FIELD = 48.75

local function matAt(x, y, z)
    return { 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, x, y, z or 0, 1 }
end

local function matRotZ90(x, y, z)
    return { 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 1, 0, x, y, z or 0, 1 }
end

-- One EQUAL alignment over the field: two triangles, the shape vanilla meshes.equal expects.
local function alignTriangles()
    local h = HALF_FIELD
    return {
        {
            { { -h, -h, 0 }, { h, -h, 0 }, { h, h, 0 } },
            { { -h, -h, 0 }, { h, h, 0 }, { -h, h, 0 } },
        },
    }
end

-- Point-cloud collider: the lot outline plus the four arch legs on the 45 x 45 m leg square.
local function colliderLines()
    local o = HALF_LOT
    local s = 22.5
    local legHalf = 2.5
    local function leg(x, y)
        return {
            { x - legHalf, y - legHalf, 0 }, { x + legHalf, y - legHalf, 0 },
            { x + legHalf, y + legHalf, 0 }, { x - legHalf, y + legHalf, 0 },
        }
    end
    return {
        leg(-s, -s), leg(s, -s), leg(s, s), leg(-s, s),
    }
end

-- Worksite props are LARGE on purpose (from the camera height used in game, 1 m pallets are
-- invisible). Fence ring on the lot edge, big material piles (scaled), crane, scaffolding.
local FENCE_MODEL = "::/assets/industries/fences/high_security_fence_4m.mdl"
local PILE_A_MODEL = "::/assets/buildings/ind/bags/bag_cement_bunch.mdl" -- cement bags
local PILE_B_MODEL = "::/assets/industries/msc/ind_container_01.mdl" -- site container
local BARREL_MODEL = "::/assets/buildings/ind/barrel/barrel_metal_grey.mdl"
local EXCAVATOR_MODEL = "::/assets/industries/vehicles/excavators/excavator_l.mdl"
local EXCAVATOR_S_MODEL = "::/assets/industries/vehicles/excavators/excavator_s.mdl"
local TIPPER_A_MODEL = "::/assets/industries/vehicles/trucks/gaz_3307_tipper_beige.mdl"
local TIPPER_B_MODEL = "::/assets/industries/vehicles/trucks/kenworth_k100e_tipper.mdl"
local CONTAINER_B_MODEL = "::/assets/industries/msc/ind_container_02.mdl"
local CONTAINER_C_MODEL = "::/assets/industries/msc/ind_container_03.mdl"
local CRANE_BASE_MODEL = "::/assets/construction/crane/era_b_undercarriage.mdl"
local CRANE_RING_MODEL = "::/assets/construction/crane/era_b_slewing_ring_support.mdl"
local CRANE_PLATFORM_MODEL = "::/assets/construction/crane/era_b_slewing_platform.mdl"
local CRANE_MAST_MODEL = "::/assets/construction/crane/era_b_mast.mdl"
local SCAFFOLD_MODEL = "::/assets/construction/scaffolding/era_b_normal.mdl"
local LADDER_MODEL = "::/assets/construction/scaffolding/era_b_ladder.mdl"
local FINISHED_MODEL = "mae_lax_4r_overpass_1::/landmarks/lax_theme_building/model/lax_theme_building.mdl"
local FINISHED_LIT_MODEL = "mae_lax_4r_overpass_1::/landmarks/lax_theme_building/model/lax_theme_building_lit.mdl"
local SITE_FLOOD_MODEL = "mae_lax_4r_overpass_1::/stations/air/airport/night_lights/night_flood_light_site.mdl"
local IDENTITY = matAt(0, 0, 0)
-- Stage 1 is an empty dirt construction lot: a flat 100 x 100 m dirt mesh (ground faces do not draw over the apron).
local DIRT_MODEL = "mae_lax_4r_overpass_1::/landmarks/lax_construction_dirt/lax_construction_dirt.mdl"

local function matScaleAt(s, x, y, z)
    return { s, 0, 0, 0, 0, s, 0, 0, 0, 0, s, 0, x, y, z or 0, 1 }
end

local function matRotZAt(deg, x, y, z)
    local a = math.rad(deg)
    local c, s = math.cos(a), math.sin(a)
    return { c, s, 0, 0, -s, c, 0, 0, 0, 0, 1, 0, x, y, z or 0, 1 }
end

local function siteFloodMatrices()
    return {
        matRotZAt(45, -46, -46, 0),
        matRotZAt(135, 46, -46, 0),
        matRotZAt(-135, 46, 46, 0),
        matRotZAt(-45, -46, 46, 0),
    }
end

local function matRotZ90Scale(s, x, y, z)
    return { 0, s, 0, 0, -s, 0, 0, 0, 0, 0, s, 0, x, y, z or 0, 1 }
end

local function fenceMatrices()
    -- In game (tested) the unrotated fence piece runs along X and the Z-rotated piece along Y,
    -- so unrotated pieces form the north/south sides (y = +/-50), rotated pieces east/west (x = +/-50).
    local m = {}
    for t = -50, 50, 4 do
        m[#m + 1] = matAt(t, -50, 0)
        m[#m + 1] = matAt(t, 50, 0)
        m[#m + 1] = matRotZ90(-50, t, 0)
        m[#m + 1] = matRotZ90(50, t, 0)
    end
    return m
end

local function stageMatrix(sz)
    return { 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, sz, 0, 0, 0, 0, 1 }
end

local function level1Models()
    return {
        [DIRT_MODEL] = { matAt(0, 0, 0) },
        [FENCE_MODEL] = fenceMatrices(),
        [PILE_A_MODEL] = { matScaleAt(4, -33, -33, 0), matScaleAt(4, 33, 33, 0), matScaleAt(4, 0, 40, 0), matScaleAt(4, -40, 0, 0), matScaleAt(4, 20, -30, 0) },
        [PILE_B_MODEL] = { matAt(40, -30, 0), matRotZ90(-40, 30, 0) },
        [CONTAINER_B_MODEL] = { matAt(42, -8, 0) },
        [CONTAINER_C_MODEL] = { matAt(42, 4, 0), matAt(42, 16, 0) },
        [BARREL_MODEL] = { matScaleAt(3, 30, -42, 0), matScaleAt(3, 34, -42, 0), matScaleAt(3, 38, -42, 0) },
        -- Heavy machinery, scaled up so it reads from the normal play camera.
        [EXCAVATOR_MODEL] = { matScaleAt(2.5, -30, 25, 0) },
        [EXCAVATOR_S_MODEL] = { matScaleAt(2.5, 28, 30, 0) },
        [TIPPER_A_MODEL] = { matRotZ90Scale(1.5, -36, -18, 0) },
        [TIPPER_B_MODEL] = { matRotZ90Scale(1.5, -36, -6, 0) },
        -- Tower crane at 1.5x: undercarriage, three stacked 5 m masts (7.5 m each), slewing ring and platform.
        [CRANE_BASE_MODEL] = { matScaleAt(1.5, -30, -40, 0) },
        [CRANE_MAST_MODEL] = { matScaleAt(1.5, -30, -40, 6), matScaleAt(1.5, -30, -40, 13.5), matScaleAt(1.5, -30, -40, 21) },
        [CRANE_RING_MODEL] = { matScaleAt(1.5, -30, -40, 28.5) },
        [CRANE_PLATFORM_MODEL] = { matScaleAt(1.5, -30, -40, 28.5) },
        -- Perimeter floodlight masts (all 4 stages), facing inward with 17..7 SPOT pools.
        [SITE_FLOOD_MODEL] = siteFloodMatrices(),
    }
end

local function level2Models()
    local m = level1Models()
    m[FINISHED_MODEL] = { stageMatrix(0.55) }
    return m
end

local function level3Models()
    local m = level2Models()
    m[FINISHED_MODEL] = { stageMatrix(0.85) }
    m[SCAFFOLD_MODEL] = {
        matAt(-22.5, -22.5, 0), matAt(22.5, -22.5, 0),
        matAt(22.5, 22.5, 0), matAt(-22.5, 22.5, 0),
    }
    m[LADDER_MODEL] = { matAt(-22.5, -18, 0), matAt(22.5, 18, 0) }
    return m
end

local function buildGeneratedData()
    local d = {
        plotsize = { HALF_LOT, HALF_LOT },
        level1 = { models = level1Models() },
        level2 = { models = level2Models() },
        level3 = { models = level3Models() },
        level4 = {
            models = {
                [FINISHED_LIT_MODEL] = { IDENTITY },
            },
        },

        static = {
            meshes = {
                -- One intentional EQUAL list over the field.
                equal = alignTriangles(),
            },
            curves = {
                -- Leg and lot colliders.
                collider = colliderLines(),
            },
        },
    }
    -- Level 0 is the frame shown until the first delivery; it must match stage 1 (empty dirt lot).
    d.level0 = d.level1
    return d
end

function data()
    local landmark_util_serialized = ug_require "::/landmarks/landmark_util_serialized.tl"
    -- Plain vanilla updateFn (separate cargo platform supplies deliveries).
    return {
        updateFn = landmark_util_serialized.makeLandmarksUpdateFn(buildGeneratedData()),
    }
end