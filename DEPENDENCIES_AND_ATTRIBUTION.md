# Dependency Declarations & Original Developer Attribution

## Live mod.io Releases

- **Maverick LAX 4-Runway Overpass Airport (v1.0.0):**
  [https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport)
- **Maverick Air Cargo Adapter (v1.0.0):**
  [https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter)
- **Maverick Engineering mod.io Profile:**
  [https://mod.io/u/maverick-mach10](https://mod.io/u/maverick-mach10)

## Per-Mod Dependency Declarations

| Mod ID | Declared Dependencies (`mod.json`) | Runtime Status & Notes |
| :--- | :--- | :--- |
| `mae_lax_4r_overpass_1` (v1.0.0) | `[]` (none) | **Completely dependency-free core.** Uses its own **built-in `1x`–`4x` Station & Depot Range** pre-placement setting. References base vanilla TF3 assets via `::/` namespace paths only. No external range expanders or station expander mods are used or required. |
| `maverick_air_cargo_adapter_1` (v1.0.0) | 1. `mae_lax_4r_overpass_1` (`revisionMin: 1`, `revisionMax: 1`, `loadBefore: true`, `optional: false`)<br>2. `air_cargo_specialization_1` (`revisionMin: 1`, `revisionMax: 1`, `loadBefore: true`, `optional: false`) | **Companion compatibility adapter.** Requires *Air Cargo Specialization* by NewBread_ and `mae_lax_4r_overpass_1`. Safely attaches to `lax_4r_overpass.con` (and optionally `mae_airport.con`). |
| `maverick_airport_engineering_1` (Option C 0.6.0 baseline) | `[]` (none) | Dependency-free base airport. References shipped vanilla TF3 assets via `::/` namespace paths only. |
| `mae_experiment_a_runway_1` (testbed) | `[]` (none) | Internal 2R/3R runway research probe (excluded from public releases). |
| `mae_experiment_b_overpass_1` (testbed) | `[]` (none) | Internal taxiway overpass research probe (excluded from public releases). |

## Original Developer Attribution & Community Acknowledgments

- **Air Cargo Specialization (`air_cargo_specialization_1`, rev 1):**
  - **Original Developer:** **NewBread_**
  - **Distribution:** [https://mod.io/g/transportfever3/m/air-cargo-specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) (mod.io ID `6526800`)
  - **Attribution & Scope:** `maverick_air_cargo_adapter_1` bridges Maverick airports to NewBread_'s cargo-class utility slots and specialization callbacks via public runtime script hooks (`air_cargo_specialization_1::/scripts/air_cargo_specialization.tl` and `air_cargo_specialization_1::/scripts/air_station_wrapper.script@preProcessFn`). No external source code, assets, or textures from *Air Cargo Specialization* are bundled; it is required as a separate mod.io subscription.
- **Cargo & Passenger Station Range (Station & Depot Catchment Range Expansion):**
  - **Original Developer:** **[marangg](https://mod.io/g/transportfever3/u/marangg)**
  - **mod.io ID:** `6415575`
  - **Distribution:** [Cargo & Passenger Station Range on mod.io](https://mod.io/g/transportfever3/m/2x-cargo-station-range#description)
  - **Attribution & Conceptual Integration:** Acknowledged as the range expander mod whose catchment range multiplier methodology informs the built-in `1x`–`4x` Station & Depot Range pre-placement setting in `mae_lax_4r_overpass_1`. While LAX 4R implements this capability natively directly inside its construction scripts (enabling dependency-free operation), we gratefully credit marangg's *Cargo & Passenger Station Range* as the foundational range expander mod.
- **Transport Fever 3 Base Game Scripts & Assets (`::/`):**
  - **Original Developer / Publisher:** **Urban Games / Paradox Interactive**
  - **Distribution:** [https://www.urbangames.com/](https://www.urbangames.com/) / [https://www.paradoxinteractive.com/](https://www.paradoxinteractive.com/)
  - **Scope:** No vanilla game archives, meshes, textures, or audio files are bundled or redistributed. All base resources are referenced strictly by qualified `::/` virtual paths according to native Transport Fever 3 modding conventions.
- **Airport Placeable Assets (`airport_placeable_assets`, revision 11):**
  - **Original Developer:** **`ModioUser7qgjbg`** (the mod.io creator name shown on the listing).
  - **Distribution:** [https://mod.io/g/transportfever3/m/airport-placeable-assets](https://mod.io/g/transportfever3/m/airport-placeable-assets) (mod.io ID `6433675`).
  - **Licence / reuse terms:** the downloaded package ships **no licence file** and its `mod.json` (152 bytes) carries no licence or attribution field; the mod.io page is a client-rendered shell that exposes no licence text to a plain fetch. Its README and RELEASE_NOTES do state the scope explicitly: "This mod exposes 24 airport objects from the Transport Fever 3 base game as freely placeable construction-menu assets. Original game models are referenced only and are not redistributed."
  - **Attribution & Scope (no reuse):** **No file, model, texture, script or metadata from this mod is bundled in `mae_lax_4r_overpass_1`.** It was subscribed once, read, and unsubscribed as a *reference* to learn which base-game airside meshes are worth placing. Every prop in the airport's airside-decor section (`windsock.mdl`, `approach_light_papi_c.mdl`, `end_light_green_c_small.mdl`, `end_light_red_c_small.mdl`, `flood_light_airfield_c.mdl`, `edge_light_runway_a.mdl` (yellow runway edge light, reused as the hold-short guard light), `center_light_taxiway_c.mdl` (green taxiway centreline light), `sign_a_straight.mdl`, `ap_lamp.mdl`, and the apron ground-support equipment `tug_clark_ck30_b.mdl`, `cart_baggage_b.mdl`, `cart_cargo_b.mdl`, `trailer_cargo_a.mdl`, `stairs_high_a.mdl`, `stairs_low_a.mdl` under `::/assets/stations/air/{misc,luggage,lights,signs}/...`) is a **vanilla Transport Fever 3 mesh** referenced through its own `::/assets/stations/air/...` path, so reuse permission is not required and none of the third-party mod's own files are involved. The location board and the two cart types (`cart_baggage_b.mdl`, `cart_cargo_b.mdl`) are loaded through thin wrappers in `staged/mae_lax_4r_overpass_1/content/decor/long_range/` (regenerated by `tools/make_vanilla_prop_wrappers.py`, whose `--check` mode fails on drift): each wrapper keeps the vanilla LOD tree, points at the same `::/assets/...` meshes and materials, and only raises `visibleTo` to 2000 m so they survive airport-overview zoom. The tug, the passenger stairs and the cargo trailer stay on their vanilla paths, because mod.io's model validator rejects a wrapper of them (the 256 KB per-LOD mesh budget, or an opaque material that samples a DXT5 atlas) and a single warning blocks publication. The four withdrawn wrapper paths stay in the package as retired aliases (the base game's own invisible model plus a header comment), so a savegame built against them loads without a missing-model report; the construction no longer emits them. The wrappers contain no geometry or textures and copy no base-game file into the package. The reference is credited in the comment block that opens the airside-decor section of `staged/mae_lax_4r_overpass_1/content/stations/air/lax_4r_overpass.script.lua`.
- **Maverick_Mach10 Original Work:**
  - **Project & Distribution:** Maverick_Mach10 ([https://github.com/caleadfooter/TF3](https://github.com/caleadfooter/TF3), mod.io profile: [https://mod.io/u/maverick-mach10](https://mod.io/u/maverick-mach10)).
  - **Built-in Features:** All four-runway Dual-Airfield ATC routing, grade-separated Large Street underpass tunnel, electrified World Way Horseshoe with transit center island, native 1x–4x range multipliers, strict depot caps, and custom UI icons (`.tga` and `_metadata/0.png`) were created natively for MAE and operate completely dependency-free.
