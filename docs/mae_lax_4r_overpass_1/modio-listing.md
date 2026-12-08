# mod.io Listing — Maverick LAX 4-Runway Overpass Airport

## Canonical identity

| Field | Value |
| --- | --- |
| Name | Maverick LAX 4-Runway Overpass Airport |
| Mod ID | `mae_lax_4r_overpass_1` |
| mod.io ID | `6571407` |
| Version | `1.1.2` |
| Revision | `4` |
| Released | December 8, 2026 |
| Author | Maverick_Mach10 |
| Tag | `Airport/Heliport` |
| Homepage | https://github.com/caleadfooter/TF3 |

`Airport/Heliport` is both the mod.io listing tag and the only keyword in the packaged `modinfo.json` (`tags: ["Airport/Heliport"]`). The earlier free-form keywords (`Airport`, `Station`, `Infrastructure`, `Overpass`, `LAX`) were removed: mod.io cannot map them to its tag taxonomy and fell back to `System` / `Station` on the listing page. Tags are mod-level metadata on mod.io, so an upload with **Update Metadata** ticked is required before the page reflects this.

## Summary

LAX-inspired 4-runway international hub with Dual-Airfield ATC routing, 24+ terminals, concrete apron paving, continuous perimeter fencing, airside GSE, Large Street underpass, electrified World Way horseshoe, and a standalone helicopter depot.

## Rich-Text Description

### Maverick LAX 4-Runway Overpass Airport

Inspired by Los Angeles International Airport (LAX), this single unified 1,000 m international hub is built for high-capacity late-game passenger, cargo, and multimodal transit networks.

**Official manuals:** [Official Operating Manual (mod.io Guide)](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual) · [Printable Operating Manual (PDF)](https://github.com/caleadfooter/TF3/raw/refs/heads/main/docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf)

#### What's new in 1.1.2

- **Maverick LAX Helicopter Depot:** a standalone construction under Air buildings, with an H pad for launching and recalling helicopters and an integrated Road Station for maintenance supply delivery. It fits inside the World Way horseshoe and snaps to a road. Advanced Maintenance (mod.io ID `6468560`) is recommended, not required: with it active, supply trucks deliver through the Road Station for live supply-stock maintenance bonuses.
- **Air Cargo Specialization built in:** [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by **NewBread_** (`6526800`) is integrated directly into `mae_lax_4r_overpass_1` when that mod is enabled — no separate adapter mod is needed. Cargo utility modules appear in Configure and every active cargo class loads and unloads at 200%. With it disabled, the airport builds as shipped.
- **Landing Direction (Left | Right)** is chosen when a new airport is placed. It is not in Configure, so an existing airport keeps the layout it was built with.
- **One approach-light module in Configure:** the vanilla Era B module before 1980 and the vanilla Era C module from 1980.
- **World Way Infield is always open,** with no setting. The infield has no plaza collider, so the Helicopter Depot and infield buildings can be placed at any time. Trees already on the infield are not cleared automatically: use **Landscaping → Remove Vegetation**.
- **Configure, street-graph, and resource-warning fixes:** overlapping West cross-field links and dangling connectors are removed, terminal and hangar slots are no longer marked red by the street junctions beside them, and vanilla approach-light model and ground-texture paths are qualified to the base `::/` namespace during build.
- **Continuous perimeter fence, always on:** it runs along both World Way curbs and around the full west U-turn arc. The test toggle is removed.

#### Known issues in 1.1.2

- **Arrivals at the west threshold:** the threshold taxiway connectors meet the landing runway at X -460. An arrival that touches down there can turn off at the threshold instead of rolling on to the east exit. Not fixed in 1.1.2.

#### Read before placing

- **Space:** allow roughly **1,150 m × 1,150 m** of flat terrain for the 1,000 m runways, the Large Street tunnel ramps, and the East World Way entry portals.
- **Set before placing:** **LAX World Way**, **Runway Ops**, **Underpass Depth** and **Landing Direction** lock once the airport is built. **Station & Depot Range** (`1x`–`4x`) stays adjustable in Configure at any time. The perimeter fence is always built and has no setting.
- **1-Depot Limit Is Intentional:** North and South share the single South hangar through the dual West cross-field taxiways. The depot slot locks after the first depot to prevent TF3's multi-depot reconfiguration crash, so `Maximum Number Reached` is expected. See the [Official Operating Manual](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual) for the walkthrough.

#### Key features

- **4 active parallel runways** with Dual-Airfield ATC routing. With **Left** (default): North **06R landing / 06L take-off** and South **07L landing / 07R take-off**. With **Right**: North **24L landing / 24R take-off** and South **25R landing / 25L take-off**. Each runway has dedicated approach-light slots.
- **24+ modular terminals** across four piers on the North and South aprons, supporting passenger, helicopter, and optional specialized air-cargo operations.
- **Maverick LAX Helicopter Depot (included):** a separate ploppable construction in this mod, with the vanilla heliport hangar and an H pad for launch and recall, plus a Road Station for supply trucks. It is listed under Air buildings, fits inside the World Way horseshoe (or any road-connected apron beside the field), and ships its own isometric 3D icon art.
- **All-climate sand-beige concrete paving** across the terminal aprons, World Way horseshoe, and west approach pads, with no external texture dependency.
- **Vanilla 4 m metal perimeter fence** around the airport boundary, always on. The World Way gates and the four approach-light corridors are left open to traffic. Along the World Way entrance road the fence also runs inward from each east gate along both outer edges of the road and around the horseshoe's west U-turn.
- **Airside detailing:** windsocks, green taxiway centreline lights on the painted yellow line, dynamic taxiway signage (location boards at every runway turnoff, at the cross-field junctions and on every occupied stand stub, generated from the occupied module slots), hold-short guard lights, threshold lighting, apron lamps, floodlight masts, and apron ground-support equipment, all vanilla models referenced through `::/` paths.
- **Extended airside draw distance:** the taxiway boards, the baggage cart trains and the cargo dolly carts use long-range copies of the vanilla models (`visibleTo = 2000` m), so they stay visible from airport-overview zoom. The tug, the passenger stairs and the cargo trailer keep the vanilla distance, because their base meshes exceed the validator's 256 KB per-LOD budget or sit on a DXT5 atlas.
- **Grade-separated Large Street Underpass** at `-14 m` (`-12 m` or `-16 m` by setting), carrying city and freight traffic beneath all four runways and taxiways.
- **Electrified LAX World Way Horseshoe** with inward transit snap stubs, dual West cross-field taxiways, and an always-open World Way Infield.
- **1-depot limit is intentional** so the North and South airfields share one South hangar/depot without multi-depot reconfiguration problems.

#### Settings (alphabetical)

Five shipped settings (World Way Infield is always open with no setting; the perimeter fence is always on with no setting):

- **Landing Direction** — `Left` | `Right`. Chosen when a new airport is placed; it is not changeable in Configure. `Left`, the default, is the 06/07 layout existing airports already have.
- **LAX World Way** — `On` | `Off`. Enables the electrified central loop, transit snap stubs, and dual West cross-field taxiways. Locks on placement.
- **Runway Ops** — `4 Runways` | `Single Hub`. Runs both airfields independently for four-runway throughput, or simplifies to one primary runway pair. Locks on placement.
- **Station & Depot Range** — `1x` | `1.5x` | `2x` | `3x` | `4x`. Scales station catchment and hangar maintenance radius; adjustable before placement and live in Configure afterwards.
- **Underpass Depth** — `-12 m` | `-14 m` | `-16 m`. Sets vertical clearance for the Large Street tunnel beneath the runways and World Way. Locks on placement.

#### Operating manual & optional add-ons

- **Required:** this mod only. No dependencies, no separate adapter mod, no load order.
- [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by **NewBread_** (`6526800`) — **optional**; integrated directly into `mae_lax_4r_overpass_1` when enabled (200% loading/unloading, no separate adapter mod needed).
- Advanced Maintenance (mod.io ID `6468560`) — **optional**; live supply-stock maintenance bonuses for the Helicopter Depot Road Station.
- **Source & Issue Tracker:** [https://github.com/caleadfooter/TF3](https://github.com/caleadfooter/TF3)

#### Credits & acknowledgements

- **Airport Placeable Assets** by **ModioUser7qgjbg** — [https://mod.io/g/transportfever3/m/airport-placeable-assets](https://mod.io/g/transportfever3/m/airport-placeable-assets) (mod.io mod `6433675`): read as a reference for which base-game airside meshes exist and where they live. **No file, model, texture, script or metadata from that mod is bundled or redistributed here** — every airside prop is a vanilla Transport Fever 3 mesh referenced through its own `::/` path, so no third-party licence or reuse permission is involved.
- **Base-game assets and scripts:** Urban Games / Paradox Interactive, referenced only through `::/` virtual paths.

LAX-inspired; not official airport artwork or an affiliated product.
