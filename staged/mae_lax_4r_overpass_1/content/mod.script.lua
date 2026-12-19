-- Air Cargo Specialization integration (mod.io 6526800, mod id
-- "air_cargo_specialization_1"), merged into this mod from the retired standalone
-- "Maverick Air Cargo Adapter".
--
-- The airport itself never depends on that mod: mod.json declares no dependency on it and
-- every call into its API sits behind a pcall (here and in lax_air_cargo.script.lua), so a
-- disabled, renamed or broken specialization leaves the airport exactly as it ships.
--
-- TF3 runs every mod runScript before it loads the constructions, so registering the
-- loadConstruction modifier here is enough for our own .con files. The standalone adapter
-- needed loadBefore = mae_lax_4r_overpass_1 for the same ordering.
local AIR_CARGO_MOD = "air_cargo_specialization_1"
local SPEC_API = AIR_CARGO_MOD .. "::/scripts/air_cargo_specialization.tl"
local SPEC_PREPROCESS = AIR_CARGO_MOD .. "::/scripts/air_station_wrapper.script@preProcessFn"
local CARGO_HOOK = "mae_lax_4r_overpass_1::/stations/air/lax_air_cargo.script@updateFn"

print("[LAX-AIR-CARGO] mod.script.lua loaded")

-- Engine global. The local alias is a no-op at run time and keeps
-- tools/lint_lua_globals.py quiet, whose whitelist has no entry for ug_require.
local ug_require = ug_require

-- Only these two station constructions are adapted. Matching the whole mod would also
-- catch the .module definitions (terminals, hangars, landing lights), which are not
-- station updateFns and must not be rewritten.
local ADAPTED = {
    ["mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass"] = "airport",
    ["mae_lax_4r_overpass_1::/stations/air/lax_helicopter_depot"] = "airport",
}

-- The specialization mod can be mounted while its scripts are not resolvable yet, so the
-- probe stays a pcall: a false answer only means "leave this construction untouched".
local function specializationPresent()
    local ok, spec = pcall(function() return ug_require(SPEC_API) end)
    return ok and type(spec) == "table"
end

function data()
    return {
        runFn = function()
            print("[LAX-AIR-CARGO] runFn registering loadConstruction modifier")
            addModifier("loadConstruction", function(name, d)
                local key = (name or ""):gsub("%.lua$", ""):gsub("%.con$", "")
                local kind = ADAPTED[key]
                if not kind then
                    return d
                end

                -- Wrap only an update hook that exists: wrapping a nil hook throws inside
                -- the airport and costs it the placement preview.
                local original = d.updateScript
                if original and original.fileName then
                    d.updateScript = {
                        fileName = CARGO_HOOK,
                        params = { original = original, kind = kind },
                    }
                end

                -- The pre-process wrapper lives in the specialization mod. Without it the
                -- airport keeps its own preProcessScript, so an inactive or renamed mod
                -- can never leave a dangling fileName in the construction.
                local pre = d.preProcessScript
                local specPresent = specializationPresent()
                local preWrapped = false
                if pre and pre.fileName and specPresent then
                    d.preProcessScript = {
                        fileName = SPEC_PREPROCESS,
                        params = {
                            origScript = pre.fileName,
                            origParams = pre.params or nil,
                            stationKind = kind,
                            constrName = key,
                        },
                    }
                    preWrapped = true
                end
                print("[LAX-AIR-CARGO] loadConstruction " .. key .. " specPresent=" .. tostring(specPresent) .. " preWrapped=" .. tostring(preWrapped))

                return d
            end)
        end,
    }
end
