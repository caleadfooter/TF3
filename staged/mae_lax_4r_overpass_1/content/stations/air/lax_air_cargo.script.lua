-- Air Cargo Specialization hook, merged into this mod from the retired standalone
-- "Maverick Air Cargo Adapter" (revision 15). It is installed by mod.script.lua only when
-- that mod is active, and every call stays inside a pcall: a missing specialization API,
-- or one whose shape changed, must leave the airport itself untouched. A throwing updateFn
-- is the worst case - the construction loses its preview entirely
-- (docs/tf3-station-and-site-access-notes.md).
local util = require "::/scripts/util.tl"

-- Engine global; see the note in mod.script.lua.
local ug_require = ug_require

local function getSpec()
    return ug_require "air_cargo_specialization_1::/scripts/air_cargo_specialization.tl"
end

local function loadSpec()
    local ok, spec = pcall(getSpec)
    if ok and type(spec) == "table" then
        return spec
    end
    return nil
end

local function isAirStation(subconstruction)
    if not subconstruction.station then
        return false
    end
    for __, terminal in ipairs(subconstruction.station.terminals or {}) do
        for ___, mode in ipairs(terminal.transportModes or {}) do
            if mode == "AIRCRAFT" or mode == "SMALL_AIRCRAFT" or mode == "HELICOPTER" then
                return true
            end
        end
    end
    return false
end

local loggedState = {}

function data()
    return {
        updateFn = function(c, p)
            local result = util.useFn(c.original.fileName)(c.original.params, p)

            local spec = loadSpec()
            if not spec then
                local k = tostring(c.kind) .. ":missing"
                if not loggedState[k] then
                    loggedState[k] = true
                    print("[LAX-AIR-CARGO] updateFn " .. tostring(c.kind) .. " specLoaded=false")
                end
                return result
            end
            local okSlots, slotErr = pcall(spec.injectUtilitySlots, result, "::/stations/air/" .. c.kind .. ".con")
            local k = tostring(c.kind) .. ":" .. tostring(okSlots)
            if not loggedState[k] then
                loggedState[k] = true
                print("[LAX-AIR-CARGO] updateFn " .. tostring(c.kind) .. " specLoaded=true slotsInjected=" .. tostring(okSlots) .. (okSlots and "" or (" err=" .. tostring(slotErr))))
            end
            if not okSlots then
                return result
            end

            local finish = result.terminateConstructionHook
            result.terminateConstructionHook = function()
                if finish then finish() end
                local air = {}
                for __, subconstruction in ipairs(result.subconstructions or {}) do
                    if isAirStation(subconstruction) then
                        air[#air + 1] = subconstruction
                    end
                end
                if #air == 0 then
                    return
                end
                -- applyStationSpecializations replaces each terminal cargoTransferSpeeds
                -- with the per-class table: 2.0 for every active cargo class and 1.0 for
                -- the rest. Nothing may rewrite those values afterwards. Revisions 13 and
                -- 14 of the standalone adapter ended this hook by forcing every entry back
                -- to 1.0, so a specialized cargo terminal kept reporting
                -- "Unloading - Speed: 100%".
                pcall(spec.applyStationSpecializations, { subconstructions = air }, p)
            end

            return result
        end,
    }
end
