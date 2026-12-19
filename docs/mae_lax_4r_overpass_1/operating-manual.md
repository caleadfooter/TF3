# Maverick LAX 4-Runway Overpass Airport - Official Operating Manual

**Maverick LAX 4-Runway Overpass Airport · Transport Fever 3 · v1.3**

**[Download printable manual (PDF)](https://github.com/caleadfooter/TF3/raw/refs/heads/main/docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf)**

**Creator:** [Maverick_Mach10](https://mod.io/u/maverick-mach10) · **Source & Issues:** [https://github.com/caleadfooter/TF3](https://github.com/caleadfooter/TF3)

* **One Mod, No Required Dependencies:** [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport) - the airport, the Helicopter Depot, the **Theme Building** landmark and the Air Cargo Specialization integration all ship inside this single mod.

* **Optional Add-Ons:** [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by NewBread\_ (specialized air cargo, integrated directly into this airport mod when enabled) and [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io ID `6468560`, supply-stock maintenance for the Helicopter Depot). Both are optional; no separate adapter mod is needed.

## Key Points (60-Second Quick Start)

> **TL;DR:** Place one 1,000 m four-runway hub on flat terrain (allow roughly **1,150 m × 1,150 m**), connect the `-14 m` Large Street underpass to your city and freight roads, add terminals and approach lights in **Configure**, and split lines between North and South to load all four runways.

| # | Essential | Do this |
| --- | --- | --- |
| 1 | **4-runway layout** | With **Standard** (default): North **24R landing / 24L takeoff**, South **25L landing / 25R takeoff**. With **Oceanic**: North **07R landing / 07L takeoff**, South **06L landing / 06R takeoff**. Plus 24+ modular terminals across four piers on both sides of the underpass corridor. |
| 2 | **Ground-side highway** | The `-14 m` Large Street underpass is pre-built beneath all four runways. Snap **Large Street** (Snapping = Yes) at the exposed North and South ramp ends to join your city road, highway, or cargo network. |
| 3 | **Terminal / transit links** | Snap city roads (with electrified tram track if needed) to the two **East World Way** entry portals, then build vanilla modular Bus & Tram Stations on the central World Way Infield plaza, which is always open. |
| 4 | **Air Cargo (optional)** | The core airport has **no dependencies** and ships the cargo integration itself. To specialize, enable **Air Cargo Specialization** *(NewBread\_)* next to this one mod - no adapter and no load order to maintain - then apply cargo modules in **Configure** or connect standalone warehouses inside the catchment. |
| 5 | **Settings** | **Station & Depot Range** (`2x`, `4x` or `8x`, default `2x`) can be changed any time in **Configure**. **Runway Direction** (`Standard` or `Oceanic`) and **Underpass Depth** are chosen before placement and lock once the airport is built. The **perimeter fence** is always built and has no setting, and the **World Way Infield** is always open. **One depot is intentional** - North and South share the single South hangar, so `"Maximum Number Reached"` is expected. |

**First five minutes:** place the hub → fill all four terminal piers in **Configure** → add approach lights to all four runways → connect the underpass ramp ends → put a Bus/Tram Station in the center plaza → split high-frequency lines roughly evenly across North and South terminals.

*Details for every point above are in the numbered sections that follow - this list is the short version, not a replacement.*

## 1. Overview

Inspired by Los Angeles International Airport (LAX), **Maverick LAX 4-Runway Overpass Airport** is a single unified 1,000 m international hub designed for high-capacity late-game passenger, cargo, and multimodal transit networks:

* **4 Active Parallel Runways:** with **Standard**, North Complex is **24R landing / 24L takeoff** and South Complex is **25L landing / 25R takeoff**. With **Oceanic**, they are **07R landing / 07L takeoff** and **06L landing / 06R takeoff**. Each runway has dedicated approach-light slots.

* **24+ Modular Terminals:** Four terminal piers spanning both North and South aprons, supporting passenger, helicopter, and (with the optional Air Cargo Specialization mod) specialized air cargo operations.

* **Grade-Separated Large Street Underpass (-14 m):** A Sepulveda-style multi-lane tunnel carrying city and freight traffic straight beneath all four runways and taxiways.

* **All-Climate Concrete Paving:** Built-in, all-climate concrete paving across the terminal aprons and World Way plaza - applied automatically with nothing to paint by hand and no external dependencies. The parallel runway medians stay grass, and the approach lights sit over the existing terrain.

* **Airside Detail & Ground Support Equipment:** Built-in base-game props dress the airside with no external dependencies: windsocks on both campuses, dynamic taxiway signage (location boards at every runway turnoff, cross-field junction, and active terminal or hangar stand, added and removed automatically as you place or remove terminals), green centreline lights on the painted yellow taxiway line, yellow hold-short guard-light pairs before every runway entrance, PAPI and threshold lights at every runway end, apron lamps and floodlight masts, plus baggage tug-and-cart trains, passenger stairs and cargo dollies parked in the apron service strip behind the gate nose stops.

* **Maverick LAX Helicopter Depot (Included, Standalone):** The same mod also ships a separate ploppable helicopter depot - with an H pad and an integrated Road Station for maintenance supply delivery. It sits under **Air buildings**, fits the World Way horseshoe, and can be placed inside the horseshoe or alongside the field at any time, because the infield is always open. [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) is recommended for live supply-stock bonuses but is not required. See Section 8.

* **Maverick LAX Theme Building (Included Landmark):** The iconic LAX Theme Building - two crossing parabolic arches over a raised saucer - ships in the same mod as a ploppable **landmark** under **Air buildings**. It is built in stages: you place a construction site, supply it with **Steel and Sheet Metal** through a cargo platform, and it grows until it completes and lowers **aircraft noise** for the closest town. See Section 8A.

* **Electrified LAX World Way Horseshoe (always built) & open World Way Infield:** A widened 145 m central transit loop with inward snap stubs. The infield inside the loop is always open, with no setting, so you can build modular Bus & Tram Stations, parking garages, the Helicopter Depot or standalone landmarks there. Trees and bushes are cleared along the World Way band and the west end of the airport when it is placed, but **trees already standing inside the infield are not cleared**: use **Landscaping → Remove Vegetation**.

## 2. Installation & Load Order

* **What to subscribe to:** exactly **one mod** - [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport). Activate it in the save and the airport, its **Helicopter Depot** (Section 8), the **Theme Building** landmark (Section 8A) and the air cargo integration are all available.

* **No load order to maintain.** The airport declares no required dependencies. Enable the mod on its own and everything in Sections 1-8A works without any extra add-on.

| Optional add-on | What it adds | Needed? |
| ----- | ----- | ----- |
| [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) *(by NewBread\_, mod.io ID `6526800`) | Specialized air cargo: cargo utility slots on the airport terminals and **200% (`2.0`) loading/unloading speed** on every active cargo class, with the cargo capacity bonus. | Optional - only specialized air cargo needs it. |
| [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io ID `6468560`) | Live supply-stock maintenance bonuses for the **Helicopter Depot**, fed by trucks through its integrated Road Station. | Optional - the depot works standalone. |

> **Built-In Air Cargo Specialization Integration:** [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) *(by NewBread\_)* is integrated directly into this airport mod when that mod is enabled - no separate adapter mod is needed. It remains optional and supplies the specialization itself; without it, the airport builds as shipped with no cargo utility slots.

* **How the cargo integration stays optional:** when [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) is enabled, cargo utility modules appear in **Configure** and every active cargo class runs at 200%. Without it, the airport builds as shipped with no cargo utility slots.

* **Upgrading from an earlier version:** back up your save first. Airports saved with an earlier version stored a different Station & Depot Range list (`1x` to `4x`), so open **Configure** once and pick the range you want.

## 3. Airport Settings (Alphabetical Order)

> **Before Placement vs. After Placement:** **Runway Direction** and **Underpass Depth** are set on the pre-placement **Settings** panel and are locked once the airport is built. **Runway Direction** is only offered when you place a new airport. It does not appear in **Configure** on an airport that already exists, so an existing airport keeps its saved runway direction. **Station & Depot Range** (`2x`, `4x` or `8x`) can be adjusted *after* placement at any time via **Configure**.

| Setting | Options | Recommended | What It Does |
| ----- | ----- | ----- | ----- |
| **Runway Direction** | `Oceanic` or `Standard` | `Standard` | Chooses which end the aircraft approach from. Standard approaches from the World Way entrance; Oceanic approaches from the opposite end (the shoreline in the reference layout). Both use the outer runways for landings and the inner runways for takeoffs. The two layouts differ on purpose - see Section 7. Existing airports keep their saved layout. Choose the approach end before placement. |
| **Station & Depot Range** | `2x`, `4x` or `8x` | `2x` (default) or `4x` | Scales station catchment and hangar maintenance radius, on the airport and on the **Maverick LAX Helicopter Depot**. Check actual coverage and transport access for nearby cities, harbors, and cargo warehouses. Adjustable before placement **and** afterwards via **Configure**. |
| **Underpass Depth** | `-12 m`, `-14 m` or `-16 m` | `-14 m` | Sets the vertical clearance of the Large Street tunnel beneath all 4 runways and World Way. |

> **Continuous Perimeter Fence (always on, not a setting):** The vanilla 4 m metal fence is always built along the airport boundary, with gates left open where World Way enters and leaves and where each runway's approach lights cross the perimeter. It continues inward from each east gate along both straight curbs of the World Way horseshoe and around the full **west U-turn curve**, so the loop is fenced continuously. It is purely visual: it never blocks a road. An airport placed before the fence existed gets it the next time it is rebuilt: open **Configure** and press **Apply**.

### World Way Infield (Always Open)

The central horseshoe infield has no setting. It is always open: nothing blocks a building, a bus or tram hub, a landmark or the **Maverick LAX Helicopter Depot** inside the horseshoe. Trees and bushes already standing on the infield are **not** removed automatically; use **Landscaping → Remove Vegetation** for those.

* **Existing Saves & Stray Edge Bushes:** If you updated an already-placed airport in an existing save and notice stray bushes along the west arc edge, use the in-game **Landscaping → Remove Vegetation** brush to sweep them away cleanly.

### Four-runway operations

World Way is always built, and the North and South airfields operate independently across all four runways. Split lines between them to balance traffic. Both share the single South depot.

## 4. Site Selection & Placement

* **Scout flat, open terrain:** Allow roughly **1,150 m x 1,150 m** of clear space for the 1,000 m runways, Large Street tunnel ramps, and East World Way entry portals.

* **Watch town noise impact:** A 4-runway hub generates substantial aircraft noise - placing it slightly outside dense residential cores helps preserve town reputation.

* **Check your era budget:** Transport Fever 3 scales construction and module prices by game year, so a late-game 2060+ layout can cost roughly 6x the base price.

## 5. Terminals, Lights & Cargo

After placing the airport, select it and click **Configure**:

* **Add up to 24+ Terminals:** Fill all four terminal piers (North-West, North-East, South-West, South-East) on both sides of the central Large Street underpass corridor. Every terminal module you add there brings its own taxiway stand board and apron ground support equipment with it, and demolishing the module takes them away again - see **Airside Detail & Apron Equipment** below.

* **Add Approach Lights to All 4 Runways:** Place approach-light modules at the end of each of the four runways: **24L, 24R, 25R and 25L** with `Standard`, or **06R, 06L, 07L and 07R** with `Oceanic`. Each runway end needs its own approach-light module (the Era B module before 1980, the Era C module from 1980): a runway without one has no approach lights or touchdown pad, and its aircraft can land in a different place from the others.

* **Enable Air Cargo Specialization (Optional):** With [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) *(by NewBread\_)* active next to this mod - no adapter required - apply specialized cargo modules directly in **Configure**. Each active cargo class then loads and unloads at **200% (`2.0`)** and adds its cargo capacity bonus; classes you do not specialize stay at 100%. You can also place standalone cargo warehouses within your catchment or connect them straight off the Large Street underpass.

> **Tip - Cargo Just Outside the Circle:** If a nearby cargo warehouse, industry, harbor, or city sits outside the catchment circle, you do not need to demolish anything - simply click the airport → **Configure** and raise the **Station & Depot Range** setting (`2x`, `4x` or `8x`) live; check the expanded catchment ring and cargo access afterwards. Increasing range does not create a transport connection or guarantee cargo demand.

> **Known Quirk - Air Cargo Specialization:** If a central Bus/Tram Station or roads are already built inside the **World Way Infield**, the specialization icons/slots may appear dimmed or faint in the **Configure** bar. In the reported layout, clicking the terminal slot still allowed module placement. Try the slot normally, then verify capacity and actual loading/unloading; dimming alone does not establish functionality in every layout.

> **Strict 1-Depot Cap (By Design):** The airport includes 1 Hangar/Depot on the South side and intentionally locks the Depot slot (*"Maximum Number Reached"*) once 1 depot is present. Both North and South airfields share this single depot.

### Airside Detail & Apron Equipment

The airport ships its own airfield dressing, so a fresh placement already reads as a working airport. It uses built-in base-game assets with no external dependencies - nothing extra has to be installed.

> **Dynamic by terminal:** stand boards and apron ground support equipment are added automatically for each terminal and hangar you place. Add a terminal in **Configure** (up to 24+ across the four piers) and that stand's taxiway board and equipment appear right away; bulldoze the terminal and both disappear with it, leaving the apron clean. Stands keep clear of neighbours so signs never sit on a taxi lane.

* **Windsocks** stand on the grass strip between each parallel taxiway and its runway, two per campus.

* **Taxiway location boards** stand just outside the taxiway shoulder at each of the four runway turnoffs, turned to face the aircraft approaching the junction, with a second panel alongside at the cross-field junction that carries the field-to-field routing. There are no boards on the straightaways, because a taxiway with no turnoff has nothing to sign.

* **Stand boards** stand on the shoulder of every stand's turnoff - one per placed terminal or hangar, facing the taxiway so it reads while the aircraft is still rolling along it. They follow your terminals: adding a terminal in **Configure** brings its board, bulldozing it takes the board away, and a stand whose neighbour leaves no room on the shoulder goes without a board rather than putting one on the taxi lane.

* **Green centreline lights** follow the painted yellow taxiway line: the parallel taxiways, the cross-field links, and the curve where the paint turns off into each runway connector, so the lights ride the paint through the curve instead of cutting the corner. The run stops at the hold line where the guard lights stand.

* **Yellow hold-short guard lights** stand in pairs on the left and right connector shoulders, short of each runway and clear of the pavement, at both the inner and the outer runway of each campus.

* **Threshold lighting:** a PAPI bank plus green end lights on the approach threshold and red end lights on the far end of every runway.

* **Apron lighting:** lamp posts along the terminal aprons and four airfield floodlight masts, all on the service strip behind the nose stops rather than at the gate areas.
* **Airport lights follow day and night:** runway edge lights, taxiway centreline lights, apron lamps and floodlight masts are emissive markers that follow the day/night cycle. No fixed time is claimed for these. The Theme Building worksite floodlights switch on at dusk (17:00) and off by day (07:00).

* **Ground support equipment:** a baggage tug with two carts and a pair of passenger stairs beside each stand where the forecourt has room, cargo dolly staging rows between widely spaced stands, and a cargo kit at isolated hangar doors. Everything is parked in the strip behind the aircraft nose stop, clear of neighbouring stands, so no prop blocks a taxi lane or a gate.

* **Continuous perimeter fence:** the 4 m metal fence is built around the whole boundary in the same placement - no setting, no extra step. Gates stay open where World Way enters and leaves and where each approach-light line crosses the boundary, and the fence continues inward along both World Way curbs and around the full west U-turn arc. It is purely visual: it never blocks a road, runway or taxi lane.

* **Overview zoom:** taxiway signs, baggage carts, and cargo dollies stay visible when zoomed out to airport-overview zoom, while tugs, passenger stairs, and cargo trailers use the standard game draw distance.

* **Upgrading an existing save:** open **Configure** and press **Apply** (or add or remove any terminal) to refresh all apron props at their current positions.

> **Decorative only:** the fence and all apron props are decorative. They never block a taxiing aircraft or a road; only the airport footprint and the depot slot affect placement.

## 6. Ground Transit Network

### A. Large Street Underpass

The `-14 m` underpass tunnel is pre-built beneath all four runways and taxiways, with exposed North and South ramp endpoints outside the outer runways:

1. Open TF3's **Road** tool and select **Large Street** (recommended to match tunnel lane capacity) with **Snapping = Yes**.

2. Hover over the North tunnel ramp end until it snaps cleanly, then drag outward to join your city road, highway, or cargo network.

3. Repeat on the South tunnel ramp end so through-traffic flows cleanly underneath all 4 runways with zero airside conflict.

### B. World Way Bus & Tram Hub

The widened 145 m central concrete island inside the World Way Horseshoe is open, so you can build full vanilla modular Bus & Tram Stations right inside the terminal core:

1. **Check the Infield:** the central island is always open, so there is no setting to change before you build.

2. **Connect the East World Way Entrance:** Use the **Road** tool (with electrified tram tracks if running trams) to snap your city road network onto the two East World Way entry/exit portals.

3. **Open TF3's Bus / Tram Station Menu:** Close the airport Configure panel and select **Road → Bus / Tram Station** from the bottom build bar.

4. **Pick Your Station Settings:** Choose your platform count and length (up to multi-platform 100 m stations) and set **Tram Track = Electric** if running electric trams around the horseshoe.

5. **Place the Station in the Center Island:** Hover inside the open concrete plaza between the North and South horseshoe lanes - keep it slightly clear of the inward road stubs so it snaps cleanly, then click to place.

6. **Snap the Driveway to the Inward Stubs:** Use the **Road** tool (electrified tram street for trams) to connect the Bus/Tram Station entrance/exit directly to the inward-facing World Way snap stubs.

7. **Expand Modularly Anytime:** Click your placed Bus/Tram Station → **Configure** to add passenger buildings, canopies, extra platforms, or tram catenary as airport volume grows.

8. **Buy Vehicles from a Passenger Depot:** Purchase buses and electric trams from a regular **Road / Tram Depot** connected to World Way or the city street *(cargo-only warehouse depots have an empty passenger vehicle list)*.

> **Tip - Reserve the West Oval:** Leaving the open oval at the West curve of the horseshoe clear keeps a centrepiece spot free for a landmark such as the Maverick LAX Theme Building (Section 8A) or a control tower.

## 7. Operating All 4 Runways

With all four runways active:

* **South Complex (Standard: 25L Landing / 25R Takeoff, Oceanic: 06L Landing / 06R Takeoff):** Assign lines to South-side terminals.

* **North Complex (Standard: 24R Landing / 24L Takeoff, Oceanic: 07R Landing / 07L Takeoff):** Assign lines to North-side terminals.

* **Single-Depot Cross-Field Dispatch:** Buy aircraft for both North and South lines from the single South hangar - North-bound aircraft taxi automatically across the West cross-field taxiways without crossing or blocking World Way.

* **Balancing Traffic:** Split high-frequency passenger and cargo lines roughly evenly between North and South terminals to keep all 4 runways running at peak throughput.

### Runway layouts: Oceanic and Standard differ on purpose

The Oceanic and Standard runway layouts are not identical, and that is intentional.

* **Oceanic:** aircraft land, roll out, and turn off a little way past the point where they land, so they do not overrun the runway. They cross the inner runway onto the parallel taxiway on their own side and carry on to their stand without turning round on the runway.

* **Standard:** the layout is mirrored. Landing aircraft touch down at the east end, roll the full length of the runway to the west, and turn off at the end of the runway onto the parallel taxiway on their own side. The inner runways run all the way to the runway ends. The approach lights, runway end lights and PAPI banks sit at the east end, facing west.

* **What stays the same:** terminals, the World Way horseshoe and the West cross-field taxiways are identical in both layouts. Both use the outer runways for landings and the inner runways for takeoffs.

### Ground movement

Both parallel taxiways run the full length of the runways, with one junction at each runway end.

* **Departures:** an aircraft leaves its terminal stand, joins the parallel taxiway, taxis to the start of its take-off runway, turns on at the start of the pavement and drives a short way forward to the take-off point. It uses almost the full length of the runway for its take-off run. Nothing turns off early.

* **Arrivals:** after touching down, an aircraft rolls out along the outer landing runway and turns off onto the parallel taxiway as described for your Runway Direction above. Large aircraft such as a 747-400F or a Globemaster use the same exit.

* **West cross-field taxiways** (part of the World Way) stay the only connection between the North and South complexes, so cross-field dispatch and the single depot never cross a runway.

* **Perimeter fence:** continuous around the boundary and inward along the World Way curbs and the west arc. It is visual only and never blocks a taxiway.

## 8. Maverick LAX Helicopter Depot

The **Maverick LAX Helicopter Depot** ships inside the same mod as a **separate ploppable construction**, listed under **Air buildings**. It is not a module of the airport and has one **Configure** setting, **Station & Depot Range**. The airport already uses its depot slot on the South hangar, so a second, independently ploppable depot is the way to give you helicopter capacity without affecting the airport (Section 5, *Strict 1-Depot Cap*).

> It always builds its hangar, H pad, Road Station and road snap, with or without an LAX airport in the game. The World Way infield is always open, so the depot can be placed inside the horseshoe at any time.

**Where to place it:** it is about 100 m by 90 m.

* **Inside the World Way Infield** - the infield is always open. The depot's road stub joins the unbroken inner side of the horseshoe. On the **south** straight, place the depot in its default orientation and aim the tip of its road stub at the middle of that straight. On the **north** straight, rotate the depot 180° and aim the stub tip at the middle of the north straight. Both placements stay clear of the inward snap stubs at the east and west sides of the infield.

* **Alongside the airport** - any flat, road-accessible apron or lot next to the field works too. Snap the integrated road stub to a street, and keep the H pad clear of building roofs and approach-light lines.

* **Always connect a road:** the depot needs a street connection for its Road Station. Without one, maintenance supplies cannot be delivered and the depot has no road access for its trucks.

| Part | What it is |
| ----- | ----- |
| **Helicopter depot** | The vanilla heliport hangar, where helicopters are bought and maintained. Capacity 5, maintenance pool 4, catchment radius 800 m at base, scaled by **Station & Depot Range** (1,600 m at the default `2x`). |
| **H pad** | The vanilla 48 x 32 m heliport plate, with landing and take-off runways that launch and recall helicopters from the depot. |
| **Road station** | A short road entrance that snaps to your street, a truck loop with a cargo bay, and a cargo station that receives maintenance supplies for the depot - the optional Advanced Maintenance supply feed. |

**Using it:** place the depot → snap its road stub to a street → buy helicopters in the depot window → assign them to a line that serves the H pad, exactly like a vanilla heliport. The depot is a **separate construction**: it can be placed before or after the airport, and with no LAX airport in the game at all it builds in full.

> **Advanced Maintenance (recommended, not required):** with [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io ID `6468560`) active, trucks can deliver supplies through the **Road Station** and the hangar gains live supply-stock maintenance bonuses. The depot itself works standalone without that mod; only the bonus supply stock depends on it.

**Known limits:**

* There is no passenger terminal: helicopters are bought, maintained and launched here, but no passengers board at this site.

* The heliport apron is open, so a road can be drawn across it.

* Helicopters use the H pad's runways only.

## 8A. Maverick LAX Theme Building (Landmark)

The **Maverick LAX Theme Building** ships inside the same mod as a separate ploppable **landmark**, listed under **Air buildings**. It is not a module of the airport and has no **Configure** settings. It is a construction site that grows through three build stages into the finished building.

**Where to place it:** it needs a flat lot of about **105 m x 105 m**. The World Way infield inside the horseshoe is a good fit, because it is always open. The landmark unlocks at **company rank 6**, and you can build only **one**. The finished building stands on four legs about 45 m apart, and a lot-wide construction fence is drawn around the site.

**Step 1 - place the construction site.** Pick *Maverick LAX Theme Building*. The site appears as a bare dirt lot with a fence ring, cement bags, a site container and barrels. As the build advances, an excavator, a crane and scaffolding join in.

**Step 2 - supply it.** The site needs **400 Steel and 400 Sheet Metal**, both flatbed cargos. It holds up to **200 of each cargo** at a time.

> **Place a cargo platform (station) next to the site.** A storage in range is not enough: without a cargo platform whose catchment covers the lot, the site shows its stocks but accepts nothing. Run trucks from a steel mill and a sheet metal source to that platform.

**Step 3 - watch it grow.** Progress is counted on both cargos together (**800 units in total**), but each cargo counts only up to its own 400: extra Steel does not make up for missing Sheet Metal. The Theme Building rises in stages:

| Stage | Total delivered | What you see |
| ----- | ----- | ----- |
| 1 | 0 to 266 | Dirt lot with fence, cement bags, a site container and barrels; no building yet |
| 2 | 267 to 533 | Building at 55% height, an excavator, crane and more props |
| 3 | 534 to 799 | Building at 85% height, scaffolding |
| Complete | 800 (400 of each) | The finished Theme Building |

**Completion.** The construction window and stocks disappear and the finished landmark makes aircraft whose closest town is the town the Theme Building belongs to **15% quieter**, shown as *Aircraft Noise: -15%* on its description.

**At night.** The finished Theme Building glows from dusk (17:00) to 07:00 in purple and blue, with a magenta glow on the saucer and the apex. The glow lights only the arches and the saucer; the building throws no floodlight pools on the ground. The worksite floodlights used in stages 1 to 3 (see Section 5) go away when the building is completed.

**Good to know**

* **Fresh sites only after an update.** A placed site keeps the props and stage it was built with. After a mod update, place a new site to see changes.
* **Stage heights are model sizes,** not delivery percentages: stage 1 is the empty lot, and the stage thresholds are roughly thirds of the 800 units.
* **The name** shows the nearest town in front of the building name (for example *Fountain Maverick LAX Theme Building*). That is the game's own naming, not an error.
* **Rename (pencil):** Open the finished landmark and select the pencil beside its name if the button appears. Rename support depends on the landmark's entity window, which is not verified from shipped code — if the pencil does not appear, the name is fixed to the nearest town plus the building name.

## 9. Quick Troubleshooting

| Symptom | Cause & Fix |
| ----- | ----- |
| **Placement shows `Collision` inside the horseshoe** | An existing standalone structure (bus stop, tram hub, or building) occupies that spot. Bulldoze it first, or choose another spot on the infield. |
| **One runway lands long or has no touchdown pad** | That runway end has no approach-light module. Click the airport → **Configure** and check that all four runway ends (**24L, 24R, 25R and 25L** with `Standard`; **06R, 06L, 07L and 07R** with `Oceanic`) each carry an approach-light module; place one on any runway that does not. |
| **Stray trees/bushes inside the concrete plaza** | Trees already standing inside the infield are not cleared automatically, and airports placed in older saves may show stray bushes along the west arc edge. Sweep them away with **Landscaping → Remove Vegetation**. |
| **The Theme Building site shows its stocks but accepts no Steel or Sheet Metal** | The site has no station catchment of its own. Place a **cargo platform** next to it so its catchment covers the lot, then deliver to that platform (Section 8A). |
| **The Theme Building does not grow after a mod update** | A placed site keeps the stage and props it was built with. Place a fresh site to see the updated version. |
| **Depot says `"Maximum Number Reached"`** | Intentional cap (1 depot per airport). Both North and South airfields share the single South depot. |
| **No passenger buses/trams in Buy Vehicles** | Check the depot window title - make sure you opened a regular **Road / Tram Depot**, not a cargo-only warehouse depot. |
| **Air Cargo specialization icons look dimmed/faint in `Configure`** | A central Bus/Tram Station or roads already occupy the **World Way Infield**. Placement still worked in the reported layout. Try the slot normally, then verify capacity and actual cargo transfers. |
| **A terminal slot shows red (`Construction Not Possible`)** | If a slot is refused, an occupied neighbour is probably in the way: free up space or use another slot on the same pier. A red slot in **Configure** is a placement message; it does not mean the airport refuses every Configure update. |
| **Cargo warehouse / industry is too far from the catchment area** | Open **Configure** and increase the **Station & Depot Range** setting (`2x`, `4x` or `8x`) to expand the catchment ring live. The setting only changes station catchment and hangar maintenance radius, so it is cheap to change. If that update reports `Construction Not Possible` on a save where other **Configure** updates also fail, another mod may be blocking every construction update on the map: demolish or disable that construction, save and reload, then change the range again. |
| **Can't change Runway Direction or Underpass Depth after placement** | Both are pre-placement only. Set them before placing. **Station & Depot Range** remains changeable after placement in Configure. |
| **The Helicopter Depot will not snap to the inner horseshoe road** | Aim the depot's road stub at the middle of the straight inner side of the horseshoe (Section 8). The straights are one unbroken street, and the junction is made where the stub meets them. If the stub will not join, the placement is refused. |
| **Configure does not show a World Way Infield setting** | There is no such setting: the infield is always open. Trees already standing on it are not cleared automatically, so use **Landscaping → Remove Vegetation**. |
| **No fence around an airport placed in an older save** | The fence is always built now. An older airport gets it the next time it is rebuilt: open **Configure** and press **Apply**. A new airport also gets it. |
| **Props look sparse at a stand with a close neighbour** | Intentional. A baggage train, stairs and cargo dollies are only parked where the neighbouring stand leaves room, so a stand whose neighbour is one slot away keeps a clear forecourt. |

## 10. Known Issues

* **Trees inside the World Way infield are not cleared.** Trees and bushes already standing there stay until you remove them with **Landscaping → Remove Vegetation**.

* **The Air Cargo Specialization slots can look dimmed** in **Configure** once the infield is built over (see the Known Quirk in Section 5). Placement still worked in the reported layout.

* **The Theme Building uses plain solid-colour textures** for now (white arches, grey saucer and core). Detailed textures may come in a later release.

* **The Theme Building needs a cargo platform** beside the construction site to receive Steel and Sheet Metal (Section 8A).

* **The Helicopter Depot has no passenger terminal** (see Section 8).

Please report anything else on the [issue tracker](https://github.com/caleadfooter/TF3/issues) with the airport version, your TF3 build, the optional mods you have enabled and the steps to reproduce it.

## 11. Credits

* **Maverick LAX 4-Runway Overpass Airport** by [Maverick_Mach10](https://mod.io/u/maverick-mach10).
* **Air Cargo Specialization** by NewBread\_ (mod.io ID `6526800`) - optional upstream mod, not bundled.
* **Station range concept:** thanks to marangg's *Cargo & Passenger Station Range* for the idea.
* **Airport Placeable Assets** by ModioUser7qgjbg - used as a reference for which base-game airside props exist.
* **Base-game assets:** Urban Games / Paradox Interactive.

LAX-inspired; not official airport artwork or an affiliated product.
