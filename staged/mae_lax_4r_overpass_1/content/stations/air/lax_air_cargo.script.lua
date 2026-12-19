-- Air Cargo Specialization hook, merged into this mod from the retired standalone
-- "Maverick Air Cargo Adapter" (revision 15). It is installed by mod.script.lua only when
-- that mod is active, and every call stays inside a pcall: a missing specialization API,
-- or one whose shape changed, must leave the airport itself untouched. A throwing updateFn
-- is the worst case - the construction loses its preview entirely
-- (docs/tf3-station-and-site-access-notes.md).
local util = require "::/scripts/util.tl"

-- Engine globals; see the note in mod.script.lua.
local ug_require = ug_require
local _G = _G

local AIR_CARGO_MOD = "air_cargo_" .. "specialization_1"
local SPEC_API = AIR_CARGO_MOD .. "::/scripts/air_cargo_specialization.tl"
local SPEC_PREPROCESS = AIR_CARGO_MOD .. "::/scripts/air_station_wrapper.script@preProcessFn"

local loggedDiag = false

local function logGateDiag(engApi)
    if loggedDiag then return end
    loggedDiag = true

    local modKeys = {}
    if engApi and engApi.engine and engApi.engine.config and engApi.engine.config.getModParams then
        local ok, all = pcall(engApi.engine.config.getModParams)
        if ok and type(all) == "table" then
            for k, _ in pairs(all) do
                modKeys[#modKeys + 1] = tostring(k)
            end
            table.sort(modKeys)
        else
            modKeys[1] = "ERR:" .. tostring(all)
        end
    else
        modKeys[1] = "NO_GETMODPARAMS"
    end
    print("[LAX-AIR-CARGO] diag getModParamsKeys=" .. table.concat(modKeys, ","))

    if engApi and engApi.res and engApi.res.moduleRep then
        local rep = engApi.res.moduleRep
        if rep.find then
            local candidates = {
                "stations/air/modules/air_cargo_goods.module",
                "stations/air/modules/air_cargo_goods.module.lua",
                AIR_CARGO_MOD .. "::/stations/air/modules/air_cargo_goods.module",
                AIR_CARGO_MOD .. "::/stations/air/modules/air_cargo_goods.module.lua",
                "content/stations/air/modules/air_cargo_goods.module",
                "content/stations/air/modules/air_cargo_goods.module.lua",
                "stations/air/airport/terminal_cargo_a.module",
                "stations/air/airport/terminal_passenger_a.module",
            }
            local parts = {}
            for _, c in ipairs(candidates) do
                local ok, res = pcall(rep.find, c)
                parts[#parts + 1] = c .. "=" .. (ok and tostring(res) or ("ERR:" .. tostring(res)))
            end
            print("[LAX-AIR-CARGO] diag moduleRep.find " .. table.concat(parts, " | "))
        else
            print("[LAX-AIR-CARGO] diag moduleRep.find=MISSING")
        end

        if rep.getAll then
            local okAll, allMods = pcall(rep.getAll, true)
            if okAll and type(allMods) == "table" then
                local sample, hits, total = {}, {}, 0
                for _, name in pairs(allMods) do
                    total = total + 1
                    local s = tostring(name)
                    if #sample < 5 then
                        sample[#sample + 1] = s
                    end
                    if string.find(s, "air_cargo", 1, true) then
                        hits[#hits + 1] = s
                    end
                end
                table.sort(hits)
                print("[LAX-AIR-CARGO] diag moduleRep.getAll total=" .. tostring(total) .. " sample=" .. table.concat(sample, ",") .. " air_cargo=" .. table.concat(hits, ","))
            else
                print("[LAX-AIR-CARGO] diag moduleRep.getAll ERR=" .. tostring(allMods))
            end
        else
            print("[LAX-AIR-CARGO] diag moduleRep.getAll=MISSING")
        end
    else
        print("[LAX-AIR-CARGO] diag engApi.res.moduleRep=MISSING engApi=" .. tostring(type(engApi)))
    end
end

local function isSpecModActive()
    local engApi = (_G and _G.api) or api
    if type(engApi) == "table" then
        logGateDiag(engApi)
        if engApi.engine and engApi.engine.config and engApi.engine.config.getModParams then
            local ok, all = pcall(engApi.engine.config.getModParams)
            if ok and type(all) == "table" and all[AIR_CARGO_MOD] ~= nil then
                return true, "getModParams"
            end
        end
        if engApi.res and engApi.res.moduleRep and engApi.res.moduleRep.find then
            local candidates = {
                "stations/air/modules/air_cargo_goods.module",
                "stations/air/modules/air_cargo_goods.module.lua",
                AIR_CARGO_MOD .. "::/stations/air/modules/air_cargo_goods.module",
                AIR_CARGO_MOD .. "::/stations/air/modules/air_cargo_goods.module.lua",
            }
            for _, c in ipairs(candidates) do
                local ok, idx = pcall(engApi.res.moduleRep.find, c)
                if ok and type(idx) == "number" and idx >= 0 then
                    return true, "moduleRep"
                end
            end
        end
        if engApi.res and engApi.res.moduleRep and engApi.res.moduleRep.getAll then
            local okAll, allMods = pcall(engApi.res.moduleRep.getAll, true)
            if okAll and type(allMods) == "table" then
                for _, name in pairs(allMods) do
                    if string.find(tostring(name), "air_cargo_goods", 1, true) then
                        return true, "moduleRep_getAll"
                    end
                end
            end
        end
        -- Fallback to a26ed38 behaviour (pcall(ug_require)) so slots always work in a real game.
        return true, "pcall_fallback"
    end
    return true, "no_api_fallback"
end

local function getSpec()
    return ug_require(SPEC_API)
end

local loggedGate = {}

local function loadSpec()
    local active, signal = isSpecModActive()
    if not loggedGate[signal] then
        loggedGate[signal] = true
        print("[LAX-AIR-CARGO] specGate active=" .. tostring(active) .. " signal=" .. tostring(signal))
    end
    if not active then
        return nil
    end
    local ok, spec = pcall(getSpec)
    if not loggedGate[signal .. ":" .. tostring(ok)] then
        loggedGate[signal .. ":" .. tostring(ok)] = true
        print("[LAX-AIR-CARGO] diag pcall(ug_require)=" .. tostring(ok) .. " specType=" .. type(spec))
    end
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

        preProcessFn = function(c, params, change)
            if loadSpec() then
                local ok, wrapped = pcall(function()
                    return util.useFn(SPEC_PREPROCESS)({
                        origScript = c.original and c.original.fileName or "",
                        origParams = c.original and c.original.params or nil,
                        stationKind = c.kind,
                        constrName = c.constrName,
                    }, params, change)
                end)
                if ok and wrapped ~= nil then
                    return wrapped
                end
            end
            if c.original and c.original.fileName and c.original.fileName ~= "" then
                return util.useFn(c.original.fileName)(c.original.params, params, change)
            end
            return params
        end,
    }
end
