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
local CARGO_HOOK = "mae_lax_4r_overpass_1::/stations/air/lax_air_cargo.script@updateFn"
local CARGO_PREPROCESS = "mae_lax_4r_overpass_1::/stations/air/lax_air_cargo.script@preProcessFn"

print("[LAX-AIR-CARGO] mod.script.lua loaded")

-- Only these two station constructions are adapted. Matching the whole mod would also
-- catch the .module definitions (terminals, hangars, landing lights), which are not
-- station updateFns and must not be rewritten.
local ADAPTED = {
    ["mae_lax_4r_overpass_1::/stations/air/lax_4r_overpass"] = "airport",
    ["mae_lax_4r_overpass_1::/stations/air/lax_helicopter_depot"] = "airport",
}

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

                -- Wrap preProcessScript through our own script so loadConstruction never
                -- probes air_cargo_specialization_1::/ during isolated mod validation.
                local pre = d.preProcessScript
                local preWrapped = false
                if pre and pre.fileName then
                    d.preProcessScript = {
                        fileName = CARGO_PREPROCESS,
                        params = {
                            original = pre,
                            kind = kind,
                            constrName = key,
                        },
                    }
                    preWrapped = true
                end
                print("[LAX-AIR-CARGO] loadConstruction " .. key .. " preWrapped=" .. tostring(preWrapped))

                return d
            end)
        end,
    }
end
