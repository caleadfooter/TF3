# Changelog — Maverick LAX 4-Runway Overpass Airport

Maintained release notes for `mae_lax_4r_overpass_1`. The matching changelog is entered against each uploaded file on mod.io under **Manage → Files**; this file is the private source of truth. Earlier releases are recorded in the mod.io file history.

## 1.1.2 — revision 4 (December 8, 2026)

Replaces **1.1.1, revision 3**. The unpublished staging revisions 4–24 used during development are collapsed into this entry; their step-by-step history is in git on branch `lax/heliport-depot`.

### New

- **Maverick LAX Helicopter Depot** — a standalone construction listed under Air buildings. It pairs the vanilla heliport hangar (capacity 5, 800 m catchment) with an H pad for launching and recalling helicopters and an integrated **Road Station** for maintenance supply delivery. It fits inside the World Way horseshoe, snaps to a road, and has no Configure settings. [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io `6468560`) is recommended, not required: with it active, supply trucks deliver through the Road Station for live supply-stock maintenance bonuses; the depot works standalone without it.
- **Air Cargo Specialization built in.** [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by **NewBread_** (`6526800`) is integrated directly into `mae_lax_4r_overpass_1` when that mod is enabled — no separate adapter mod or load order is needed. Cargo utility modules appear in Configure and every active cargo class loads and unloads at 200%. With it disabled, renamed or broken, the airport builds as shipped.
- **Custom 3D UI icon pack** — isometric `.tga` catalogue, `@2x` and preview thumbnails for the Helicopter Depot.

### Changed

- **Landing Direction (`Left` | `Right`) is placement-only.** It is offered only when a new airport is placed and is not in Configure, so an existing airport keeps the layout it was built with. `Left` (default) is the 06/07 layout: landing on 06R and 07L, take-off from 06L and 07R. `Right` is the mirror image, the 24/25 layout: landing on 24L and 25R, take-off from 24R and 25L.
- **One approach-light module in Configure.** The mod's own copy of the Era C approach light is no longer listed beside the vanilla one. The tray shows the vanilla Era B module before 1980 and the vanilla Era C module from 1980.
- **World Way Infield is always open, with no setting.** The Clear Trees / Buildable setting was removed: the infield has no plaza collider, so the Helicopter Depot and infield buildings can be placed at any time. Trees already on the infield are not cleared automatically; use **Landscaping → Remove Vegetation**.
- **Continuous perimeter fence, always on.** The fence follows both World Way curbs and the full 79-chord west U-turn arc, with gates left open at World Way and the four approach-light corridors. The temporary Perimeter Fence test toggle was removed. An airport placed before the fence existed receives it the next time it is rebuilt in Configure.
- **Runway roll.** Each runway's take-off and landing roll is one continuous edge from `X -460` to `X +460` (a 920 m take-off run). The parallel taxiways run the full field, from `X -530` to `X +530`. The midfield cross-taxiways at `X -260` and `X +240` were removed, so no taxiway link crosses a runway mid-field.
- **Arrivals** touch down at the west threshold (`X -460`) and roll east to the east exit at `X +460`, where they leave by the east connector. See Known issues for the threshold junction.

### Fixed

- **Street graph for Configure rebuilds.** Overlapping West cross-field links (a second copy of the parallel taxiways' west ends) and dangling threshold and cross-field connectors are removed. Every junction is now a node, so an existing save rebuilds with the same street graph as a fresh placement.
- **Slots beside street junctions.** Terminal, hangar and main-building slots skip the UI collision check, so the junction markers no longer paint the neighbouring slots red. No slot was removed or moved.
- **Depot builds in full.** The Helicopter Depot always builds its complete depot (hangar, H pad, lanes, Road Station, road snap, upkeep), whichever World Way Infield state the airport was last set to.
- **Base-game asset references and vanilla approach-light resource warnings.** All mod-authored base-game asset references use the `::/` prefix, and `terminateConstructionHook` qualifies leading-`/` base-game model (`approach_light_rabbit_c.mdl`, `era_c_sm_runway.mdl`, and Era B equivalents) and ground-texture (`none.gtex`) paths injected by vanilla landing-direction modules to `::/` so TF3 no longer looks them up under `mae_lax_4r_overpass_1::/`. Verified in-game (PASS — 0 LAX resource warnings in `stdout.txt`, session `2026-12-08 08:44Z–08:46Z`).

### Known issues (open in this release)

- **Arrivals at the west threshold.** The threshold taxiway connectors meet the landing runway at `X -460`. An arrival that touches down there can turn off at the threshold instead of rolling on to the east exit at `X +460`. The checkers report this as a known conflict (midfield 4 per direction, edge graph 2 per configuration). It is not fixed in 1.1.2.

### Verification

#### Static checks

- `tools/validate_option_c.py`: `"passed": true`.
- `tools/check_lax_midfield_taxiways.py`: PASS apart from the 4 known threshold-junction conflicts, for both Left and Right.
- `tools/check_lax_edge_graph.py`: 6 configurations, each 6 passed, 0 failed, 2 known conflicts.
- `tools/check_lax_infield_gate.py`: 35 passed, 0 failed.
- `tools/check_lax_asset_paths.py`: 7 passed, 0 failed (static prefix checks + `terminateConstructionHook` runtime qualification of vanilla Era B/C landing-module models and ground textures).
- `tools/check_lax_approach_menu.py`: 8 passed, 0 failed.
- `tools/check_lax_heliport.py`: 60 passed, 0 failed, including the check that both World Way Infield states build the identical complete depot.
- `tools/check_adapter_cargo_speed.py`: PASS (static).
- `tools/make_vanilla_prop_wrappers.py --check`: all wrappers current.

#### In-game verification (`stdout.txt`, session `2026-12-08 08:44:14Z–08:46:06Z`)

- Loaded `mae_lax_4r_overpass_1 (rev. 4)` from `StagingArea`; clean shutdown (`Normal shutdown. Bye!`).
- **LAX `Resource error` warnings** (`none.gtex`, `era_c_sm_runway.mdl`, `approach_light_rabbit_c.mdl`): **PASS** (`0` warnings, down from `48`).
- **`ProposalData error` / `Construction Not Possible` / `Too Much Curvature`:** **PASS** (`0` occurrences).
- **Helicopter Depot build:** **PASS** (`depots=1 | helicopter lanes=4 | truck lanes=5 | driveways=1`).
- **`ERROR`-level lines in `stdout.txt`:** **PASS** (`0`).
