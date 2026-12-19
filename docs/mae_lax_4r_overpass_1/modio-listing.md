# mod.io Listing — Maverick LAX 4-Runway Overpass Airport

## Canonical identity

| Field | Value |
| --- | --- |
| Name | Maverick LAX 4-Runway Overpass Airport |
| Mod ID | `mae_lax_4r_overpass_1` |
| mod.io ID | `6571407` |
| Version | `v1.3` |
| Author | Maverick_Mach10 |
| Tag | `Airport/Heliport` |
| Homepage | https://github.com/caleadfooter/TF3 |

`Airport/Heliport` is the listing tag.

## Summary

LAX-inspired 4-runway international hub with Dual-Airfield ATC routing, 24+ terminals, concrete apron paving, continuous perimeter fencing, airside GSE, Large Street underpass, electrified World Way horseshoe, a standalone helicopter depot, and the Maverick LAX Theme Building landmark.

## Rich-Text Description

### Maverick LAX 4-Runway Overpass Airport

Inspired by Los Angeles International Airport (LAX), this single unified 1,000 m international hub is built for high-capacity late-game passenger, cargo, and multimodal transit networks.

**Official manuals:** [Official Operating Manual (mod.io Guide)](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual) · [Printable Operating Manual (PDF)](https://github.com/caleadfooter/TF3/raw/refs/heads/main/docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf)

#### What's new in v1.3

- **Maverick LAX Theme Building landmark:** a landmark under Air buildings. Place the construction site, supply it with 400 Steel and 400 Sheet Metal through a cargo platform next to the site, and it grows through three construction stages to the finished building. At night it glows purple and blue with no floodlight pools on the ground. On completion it makes aircraft whose closest town is the town it belongs to 15% quieter.
- **Airport lights follow day and night:** runway edge lights, taxiway centreline lights, apron lamps and floodlight masts are emissive markers that follow the day/night cycle. No fixed time is claimed for these. The Theme Building worksite floodlights switch on at dusk (17:00) and off by day (07:00).

#### Also in v1.2

- **Oceanic turn-off past the landing point:** on the outer landing runways, aircraft roll out and turn off a little way past the point where they land instead of turning round on the runway. Standard keeps its mirrored layout, with the turn-off at the end of the runway.
- **Trees and bushes cleared on placement:** the airport now clears vegetation along the World Way band and the west end of the airport when it is placed.
- **Depot-side taxiway link removed:** the inner taxiway link on the depot side at the west end is gone; the outer cross-field taxiway is kept.
- **Grass no longer shows through on aprons:** apron concrete now takes priority over the surrounding grass.
- **One taxiway junction per runway end:** the extra connectors just inside the runway pavement are gone, so arrivals can no longer turn off early at the threshold.
- **Simpler settings:** three settings - Runway Direction, Station & Depot Range and Underpass Depth (details below).
- **Clearer text:** the in-game description, this listing and the manual explain the Oceanic and Standard layouts in plain language.

#### Earlier changes (since v1.1.2)

- **Maverick LAX Helicopter Depot:** a standalone construction under Air buildings, with an H pad for launching and recalling helicopters and an integrated Road Station for maintenance supply delivery. It fits inside the World Way horseshoe and snaps to a road. [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io ID `6468560`) is recommended, not required: with it active, supply trucks deliver through the Road Station for live supply-stock maintenance bonuses.
- **Air Cargo Specialization built in:** [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by **NewBread_** (`6526800`) is integrated directly into this airport mod when that mod is enabled - no separate adapter mod is needed. Cargo utility modules appear in Configure and every active cargo class loads and unloads at 200%. With it disabled, the airport builds as shipped.
- **Runway layouts differ between Oceanic and Standard, on purpose:** with Oceanic, aircraft roll out and turn off a little way past the point where they land, so they do not overrun. With Standard, the layout is mirrored and aircraft turn off at the end of the runway.
- **Station & Depot Range is `2x`, `4x` or `8x`** (default `2x`), on the airport and on the Helicopter Depot, and stays adjustable in Configure. Airports saved with an earlier version stored a different list (`1x` to `4x`): open Configure once and pick the range you want.
- **Continuous perimeter fence, always on:** it runs along both World Way curbs and around the full west U-turn curve.
- **One approach-light module in Configure:** the vanilla Era B module before 1980 and the vanilla Era C module from 1980.
- **World Way Infield is always open,** with no setting, so the Helicopter Depot and infield buildings can be placed at any time. Trees already standing on the infield are not cleared automatically: use **Landscaping → Remove Vegetation**.

#### Known issues

- **Trees on the World Way infield are not cleared automatically:** use **Landscaping → Remove Vegetation** there.

#### Read before placing

- **Space:** allow roughly **1,150 m × 1,150 m** of flat terrain for the 1,000 m runways, the Large Street tunnel ramps, and the East World Way entry portals.
- **Set before placing:** **Runway Direction** and **Underpass Depth** lock once the airport is built. **Station & Depot Range** (`2x`, `4x` or `8x`) stays adjustable in Configure at any time.
- **1-Depot Limit Is Intentional:** North and South share the single South hangar. The depot slot locks after the first depot, so `Maximum Number Reached` is expected. See the [Official Operating Manual](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual) for the walkthrough.

#### Key features

- **4 active parallel runways** with Dual-Airfield ATC routing. With **Standard** (default): North **24R landing / 24L take-off** and South **25L landing / 25R take-off**. With **Oceanic**: North **07R landing / 07L take-off** and South **06L landing / 06R take-off**. Each runway has dedicated approach-light slots.
- **24+ modular terminals** across four piers on the North and South aprons, supporting passenger, helicopter, and optional specialized air-cargo operations.
- **Maverick LAX Helicopter Depot (included):** a separate ploppable construction in this mod, with the vanilla heliport hangar and an H pad for launch and recall, plus a Road Station for supply trucks. It is listed under Air buildings, fits inside the World Way horseshoe (or any road-connected apron beside the field), and ships with its own custom 3D icon art.
- **Maverick LAX Theme Building (included landmark):** a landmark under Air buildings, built from a construction site supplied with Steel and Sheet Metal (needs a cargo platform beside the site). Unlocks at company rank 6.
- **All-climate concrete paving** across the terminal aprons, World Way horseshoe, and west approach pads, with no external texture dependency.
- **Airside detailing:** windsocks, green taxiway centreline lights on the painted yellow line, dynamic taxiway signage (location boards at every runway turnoff, cross-field junction, and active terminal or hangar stand, added and removed automatically as you add or remove terminals), hold-short guard lights, threshold lighting, apron lamps, floodlight masts, and apron ground-support equipment, using built-in base-game assets with no external dependencies.
- **Extended airside draw distance:** taxiway signs, baggage carts, and cargo dollies stay visible when zoomed out to airport-overview zoom, while tugs, passenger stairs, and cargo trailers use the standard game draw distance.
- **Continuous perimeter fence, always on:** the vanilla 4 m metal fence runs around the airport boundary, along both World Way curbs and around the full west U-turn curve, with the World Way gates and the four approach-light corridors left open. It is purely visual and has no setting.
- **Grade-separated Large Street Underpass** at `-14 m` (`-12 m` or `-16 m` by setting), carrying city and freight traffic beneath all four runways and taxiways.
- **Electrified LAX World Way Horseshoe** with inward transit snap stubs, West cross-field taxiways, and an always-open World Way Infield.
- **1-depot limit is intentional** so the North and South airfields share one South hangar/depot.

#### Settings (alphabetical)

The airport has three settings (World Way is always built, all four runways are active and the World Way Infield is always open):

- **Runway Direction** — `Oceanic` or `Standard` (default). Standard approaches from the World Way entrance. Oceanic approaches from the opposite end. Chosen when a new airport is placed; it is not changeable in Configure. Existing airports keep their saved layout.
- **Station & Depot Range** — `2x` (default), `4x` or `8x`. Scales station catchment and hangar maintenance radius on the airport and the Helicopter Depot; adjustable before placement and live in Configure afterwards.
- **Underpass Depth** — `-12 m`, `-14 m` or `-16 m`. Sets vertical clearance for the Large Street tunnel beneath the runways and World Way. Locks on placement.

#### Operating manual & optional add-ons

- **Required:** this mod only. No dependencies, no separate adapter mod, no load order.
- [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by **NewBread_** (`6526800`) — **optional**; integrated directly into this airport mod when enabled (200% loading/unloading, no separate adapter mod needed).
- [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io ID `6468560`) — **optional**; live supply-stock maintenance bonuses for the Helicopter Depot Road Station.
- **Source & Issue Tracker:** [https://github.com/caleadfooter/TF3](https://github.com/caleadfooter/TF3)

#### Credits & acknowledgements

- **Airport Placeable Assets** by **ModioUser7qgjbg** — [https://mod.io/g/transportfever3/m/airport-placeable-assets](https://mod.io/g/transportfever3/m/airport-placeable-assets): used as a reference for base-game airside props (no third-party files bundled).
- **Base-game assets:** Urban Games / Paradox Interactive.

LAX-inspired; not official airport artwork or an affiliated product.
