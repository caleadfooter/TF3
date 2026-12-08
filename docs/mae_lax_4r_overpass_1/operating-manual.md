# Maverick LAX 4-Runway Overpass Airport - Official Operating Manual

**Maverick LAX 4-Runway Overpass Airport · Transport Fever 3 · v1.1.2**

**[Download printable manual (PDF)](https://github.com/caleadfooter/TF3/raw/refs/heads/main/docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf)**

**Creator:** [Maverick_Mach10](https://mod.io/u/maverick-mach10) · **Source & Issues:** [https://github.com/caleadfooter/TF3](https://github.com/caleadfooter/TF3)

* **One Mod, No Required Dependencies:** [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport) - the airport, the Helicopter Depot and the Air Cargo Specialization integration all ship inside this single mod.

* **Optional Add-Ons:** [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by NewBread\_ (specialized air cargo, integrated directly into this airport mod when enabled) and [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io ID `6468560`, supply-stock maintenance for the Helicopter Depot). Both are optional; no separate adapter mod is needed.

## Key Points (60-Second Quick Start)

> **TL;DR:** Place one 1,000 m four-runway hub on flat terrain (allow roughly **1,150 m × 1,150 m**) with **`Runway Ops = 4 Runways`**, connect the `-14 m` Large Street underpass to your city and freight roads, add terminals and approach lights in **Configure**, and split lines between North and South to load all four runways.

| # | Essential | Do this |
| --- | --- | --- |
| 1 | **4-runway layout** | With **Left** (default): North **06R landing / 06L takeoff**, South **07L landing / 07R takeoff**. With **Right**: North **24L landing / 24R takeoff**, South **25R landing / 25L takeoff**. Plus 24+ modular terminals across four piers on both sides of the underpass corridor. |
| 2 | **Ground-side highway** | The `-14 m` Large Street underpass is pre-built beneath all four runways. Snap **Large Street** (Snapping = Yes) at the exposed North and South ramp ends to join your city road, highway, or cargo network. |
| 3 | **Terminal / transit links** | Snap city roads (with electrified tram track if needed) to the two **East World Way** entry portals, then build vanilla modular Bus & Tram Stations on the central World Way Infield plaza, which is always open. |
| 4 | **Air Cargo (optional)** | The core airport has **no dependencies** and ships the cargo integration itself. To specialize, enable **Air Cargo Specialization** *(NewBread\_)* next to this one mod - no adapter and no load order to maintain - then apply cargo modules in **Configure** or connect standalone warehouses inside the catchment. |
| 5 | **Configure essentials** | **`Station & Depot Range`** (`1x`–`4x`) is changeable anytime in **Configure**; **`Landing Direction`** (`Left` \| `Right`), **`LAX World Way`**, **`Runway Ops`**, and **`Underpass Depth`** are set before placement and lock once the airport is built. The **perimeter fence** is always built and has no setting, and the **World Way Infield** is always open (there is no infield setting). **One depot is intentional** — North and South share the single South hangar via the dual West cross-field taxiways, so `"Maximum Number Reached"` is expected. |

**First five minutes:** place the hub → fill all four terminal piers in **Configure** → add approach lights to all four runways → connect the underpass ramp ends → put a Bus/Tram Station in the center plaza → split high-frequency lines roughly evenly across North and South terminals.

*Details for every point above are in the numbered sections that follow — this list is the short version, not a replacement.*

## 1. Overview

Inspired by Los Angeles International Airport (LAX), **Maverick LAX 4-Runway Overpass Airport** is a single unified 1,000 m international hub designed for high-capacity late-game passenger, cargo, and multimodal transit networks:

* **4 Active Parallel Runways:** with **Left** (default), North Complex is **06R Landing / 06L Takeoff** and South Complex is **07L Landing / 07R Takeoff**. With **Right**, they are **24L / 24R** and **25R / 25L**. Each runway has dedicated approach-light slots.

* **24+ Modular Terminals:** Four terminal piers spanning both North and South aprons, supporting passenger, helicopter, and (with the optional Air Cargo Specialization mod) specialized air cargo operations.

* **Grade-Separated Large Street Underpass (-14 m):** A Sepulveda-style multi-lane tunnel carrying city and freight traffic straight beneath all four runways and taxiways.

* **All-Climate Concrete Apron & Approach Pads:** Built-in, all-climate sand-beige concrete paving across the terminal aprons, World Way plaza, and west approach pads — applied automatically with nothing to paint by hand and no external dependencies. Works across all climates while the parallel runway medians stay grass.

* **Airside Detail & Ground Support Equipment:** Built-in base-game props dress the airside with no external dependencies: windsocks on both campuses, dynamic taxiway signage (location boards at every runway turnoff, cross-field junction, and active terminal or hangar stand, added and removed automatically as you place or remove terminals), green centreline lights on the painted yellow taxiway line, yellow hold-short guard-light pairs before every runway entrance, PAPI and threshold lights at every runway end, apron lamps and floodlight masts, plus baggage tug-and-cart trains, passenger stairs and cargo dollies parked in the apron service strip behind the gate nose stops.

* **Maverick LAX Helicopter Depot (Included, Standalone):** The same mod also ships a separate ploppable helicopter depot - TF3 allows one depot per construction and the airport already uses its own - with an H pad and an integrated Road Station for maintenance supply delivery. It sits under **Air buildings**, fits the World Way horseshoe, and can be placed inside the horseshoe or alongside the field at any time, because the infield is always open. It always builds in full. [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io ID `6468560`) is recommended for live supply-stock bonuses but is not required. See Section 8.

* **Electrified LAX World Way Horseshoe (On/Off) & open World Way Infield:** A widened 145 m central transit loop with inward snap stubs. The infield inside the loop is always open, with no setting, so you can build modular Bus & Tram Stations, parking garages, the Helicopter Depot or standalone landmarks there. Trees already on the infield are not cleared automatically: use **Landscaping → Remove Vegetation**.

## 2. Installation & Load Order

* **What to subscribe to:** exactly **one mod** - [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport). Activate it in the save and the airport, its **Helicopter Depot** (Section 8) and the air cargo integration are all available.

* **No load order to maintain.** The airport declares no required dependencies. Enable the mod on its own and everything in Sections 1-8 works without any extra add-on.

| Optional add-on | mod.io ID | What it adds | Needed? |
| ----- | ----- | ----- | ----- |
| [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) *(by NewBread\_)* | `6526800` | Specialized air cargo: cargo utility slots on the airport terminals and **200% (`2.0`) loading/unloading speed** on every active cargo class, with the cargo capacity bonus. | Optional - only specialized air cargo needs it. |
| [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) | `6468560` | Live supply-stock maintenance bonuses for the **Helicopter Depot**, fed by trucks through its integrated Road Station. | Optional - the depot works standalone. |

> **Built-In Air Cargo Specialization Integration (v1.1.2):** [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) *(by NewBread\_, mod.io ID `6526800`)* is integrated directly into this airport mod when that mod is enabled — no separate adapter mod is needed. It remains optional and supplies the specialization itself; without it, the airport builds as shipped with no cargo utility slots.

* **How the cargo integration stays optional:** the airport detects Air Cargo Specialization automatically when active. If it is disabled or missing, the airport builds cleanly as shipped with no errors and no cargo utility slots. When active, cargo utility modules appear in **Configure** and every active cargo class runs at 200%.

## 3. Airport Settings (Alphabetical Order)

> **Pre-Placement vs. Post-Placement:** **Landing Direction**, **LAX World Way**, **Runway Ops**, and **Underpass Depth** are set on the pre-placement **Settings** panel and are locked once the airport is built. **Landing Direction** is only offered when you place a new airport. It does not appear in **Configure** on an airport that already exists, so an existing airport keeps the layout it was built with. **Station & Depot Range** (`1x`-`4x`) can be adjusted *after* placement at any time via **Configure**.

| Setting | Options | Recommended | What It Does | 
| ----- | ----- | ----- | ----- | 
| **Landing Direction** | `Left` · `Right` | `Left` | `Left` lands eastbound on 06R and 07L and takes off from 06L and 07R. `Right` lands westbound on 24L and 25R and takes off from 24R and 25L: the landing and take-off ends, the approach lights and the runway end lights are mirrored. Choose it when you place a new airport; it cannot be changed in **Configure** afterwards. The default, `Left`, is the layout existing saves already have. |
| **LAX World Way** | `On` · `Off` | `On` | Enables the electrified central World Way Horseshoe loop, inward transit snap stubs, and dual West cross-field taxiways. | 
| **Runway Ops** | `4 Runways` · `Single Hub` | `4 Runways` | Runs North (24L/24R) and South (25R/25L) as independent Dual Airfields inside one unified airport so ATC dispatches live traffic onto all 4 runways. | 
| **Station & Depot Range** | `1x` · `1.5x` · `2x` · `3x` · `4x` | `2x-4x` | Scales station catchment and hangar maintenance radius. Check actual coverage and transport access for nearby cities, harbors, and cargo warehouses. Adjustable before placement **and** afterwards via **Configure**. | 
| **Underpass Depth** | `-12 m` · `-14 m` · `-16 m` | `-14 m` | Sets the vertical clearance of the Large Street tunnel beneath all 4 runways and World Way. | 

> **Continuous Perimeter Fence (always on, not a setting):** The vanilla 4 m metal fence is always built along the airport boundary, with gates left open where World Way enters and leaves and where each runway's approach lights cross the perimeter. It continues inward from each east gate along both straight curbs of the World Way horseshoe and around the full **west U-turn curve**, so the loop is fenced continuously. The temporary **Perimeter Fence** test toggle was removed in v1.1.2: the fence is always on and has no setting. It is purely visual: it never collides and never blocks a road. An airport placed before v1.1.1 gets the fence the next time it is rebuilt, for example after **Configure** → **Apply**.

### World Way Infield (Always Open)

The central horseshoe infield has no setting. It is always open: the airport adds no plaza collider, so nothing blocks a building, a bus or tram hub, a landmark or the **Maverick LAX Helicopter Depot** inside the horseshoe. Trees and bushes already on the infield are not removed automatically, because only a collider clears vegetation; use **Landscaping → Remove Vegetation** for those.

* **Existing Saves & Stray Edge Bushes:** If you updated an already-placed airport in an existing save and notice stray bushes along the uncollided west arc edge, use the in-game **Landscaping → Remove Vegetation** brush to sweep them away cleanly.

### 4 Runways vs. Single Hub

| Aspect | 4 Runways (Recommended) | Single Hub | 
| ----- | ----- | ----- | 
| **Active Runways** | All 4 runways active simultaneously - South uses 25R/25L; North uses 24L/24R. | 2 runways carry traffic - single-station ATC sticks to the primary pair rather than load-balancing runways 3-4. | 
| **Line Assignment** | North and South act as two paired hubs inside one footprint (split lines between North and South to balance all 4 runways). | Every North and South terminal sits in one station list and shared waiting hall. | 
| **Shared Infrastructure** | Same single depot (via dual West cross-field taxiways), -14 m Large Street underpass, and World Way Horseshoe. | Identical physical layout, underpass, horseshoe, and depot. | 
| **Best For** | Maximum late-game throughput and realistic 4-runway LAX operations. | Simpler single-stop line management if you prefer one unified terminal list over 4-runway capacity. | 

## 4. Site Selection & Placement

* **Scout flat, open terrain:** Allow roughly **1,150 m x 1,150 m** of clear space for the 1,000 m runways, Large Street tunnel ramps, and East World Way entry portals.

* **Watch town noise impact:** A 4-runway hub generates substantial aircraft noise - placing it slightly outside dense residential cores helps preserve town reputation.

* **Check your era budget:** Transport Fever 3 scales construction and module prices by game year (the reported late-game 2060+ layout was approximately 6x base cost; this is an observation, not a fixed pricing multiplier).

* **Continuous perimeter fence:** the 4 m metal fence is built around the whole boundary in the same placement - no setting, no extra step. Gates stay open where World Way enters and leaves and where each approach-light line crosses the boundary, and the fence continues inward along both World Way curbs and around the full west U-turn arc. It is purely visual: it has no collider and never blocks a road, runway or taxilane.

## 5. Terminals, Lights & Cargo

After placing the airport, select it and click **Configure**:

* **Add up to 24+ Terminals:** Fill all four terminal piers (North-West, North-East, South-West, South-East) on both sides of the central Large Street underpass corridor. Every terminal module you add there brings its own taxiway stand board and apron ground support equipment with it, and demolishing the module takes them away again - see **Airside Detail & Apron Equipment** below.

* **Add Approach Lights to All 4 Runways:** Place approach-light modules at the end of each of the four runways: **06R, 06L, 07L and 07R** with `Left`, or **24L, 24R, 25R and 25L** with `Right`. Each runway end needs its own Era C landing-direction module: a runway without one has no approach lights or touchdown pad, and its aircraft can land in a different place from the others.

* **Enable Air Cargo Specialization (Optional):** With [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) *(by NewBread\_)* active next to this mod - no adapter required - apply specialized cargo modules directly in **Configure**. Each active cargo class then loads and unloads at **200% (`2.0`)** and adds its cargo capacity bonus; classes you do not specialize stay at 100%. You can also place standalone cargo warehouses within your `2x-4x` catchment or connect them straight off the Large Street underpass.

> **Tip - Cargo Just Outside the Circle:** If a nearby cargo warehouse, industry, harbor, or city sits outside the catchment circle, you do not need to demolish anything - simply click the airport → **Configure** and raise the **Station & Depot Range** slider (`1x`-`4x`) live; check the expanded catchment ring and cargo access afterwards. Increasing range does not create a transport connection or guarantee cargo demand.

> **Known Quirk - Air Cargo Specialization:** If a central Bus/Tram Station or roads are already built inside the **World Way Infield**, the specialization icons/slots may appear dimmed or faint in the **Configure** bar. In the reported layout, clicking the terminal slot still allowed module placement. Try the slot normally, then verify capacity and actual loading/unloading; dimming alone does not establish functionality in every layout.

> **Strict 1-Depot Cap (By Design):** The airport includes 1 Hangar/Depot on the South side and intentionally locks the Depot slot (*"Maximum Number Reached"*) once 1 depot is present to prevent TF3's multi-depot reconfiguration crash. Both North and South airfields share this single depot via the dual West cross-field taxiways.

### Airside Detail & Apron Equipment

The airport ships its own airfield dressing, so a fresh placement already reads as a working airport. It uses built-in base-game assets with no external dependencies — nothing is copied from another mod and nothing extra has to be installed.

> **Dynamic by terminal:** stand boards and apron ground support equipment are added automatically for each terminal and hangar you place, not baked in at placement. Add a terminal in **Configure** (up to 24+ across the four piers) and that stand's taxiway board and GSE appear in the same update; bulldoze the terminal and both disappear with it, leaving the apron and taxiway shoulder clean. Each stand is checked against its neighbours so closely spaced stands never place a sign on a taxilane.

* **Windsocks** stand on the grass strip between each parallel taxiway and its runway, two per campus.

* **Taxiway location boards** stand just outside the taxiway shoulder at each of the four runway turnoffs, turned to face the aircraft approaching the junction, with a second panel alongside at the cross-field junction that carries the field-to-field routing. There are no boards on the straightaways, because a taxiway with no turnoff has nothing to sign.

* **Stand boards** stand on the shoulder of every stand's turnoff - one per placed terminal or hangar, 16 m off the taxilane centreline and 16 m off the parallel taxiway centreline, facing the taxiway so it reads while the aircraft is still rolling along it. They follow your terminals: adding a terminal in **Configure** brings its board, bulldozing it takes the board away, and a stand whose neighbour leaves no 3 m shoulder goes without a board rather than putting one on the taxilane.

* **Green centreline lights** follow the painted yellow taxiway line: the parallel taxiways, the cross-field links, and the quarter-arc fillet where the paint turns off into each runway connector. The fillet is a 13 m radius - half the 26 m taxiway width, tangent to both centrelines - so the lights ride the paint through the curve instead of cutting the corner, and the run stops at the hold line where the guard lights stand.

* **Yellow hold-short guard lights** stand in pairs on the left and right connector shoulders, 30 m short of each runway centreline and clear of the pavement, at both the inner and the outer runway of each campus.

* **Threshold lighting:** a PAPI bank plus green end lights on the approach threshold and red end lights on the far end of every runway.

* **Apron lighting:** lamp posts along the terminal aprons and four airfield floodlight masts, all on the service strip behind the nose stops rather than in the gate taxilanes.

* **Ground support equipment:** a baggage tug with two carts and a pair of passenger stairs beside each stand where the forecourt has room, cargo dolly staging rows between widely spaced stands, and a cargo kit at isolated hangar doors. Everything is parked in the 9 m strip behind the aircraft nose stop, tested against the neighbouring stand's taxilane, so no prop ever blocks a taxilane, a gate lead-in or a wingtip envelope.

* **Overview zoom:** taxiway signs, baggage carts, and cargo dollies stay visible when zoomed out to airport-overview zoom, while tugs, passenger stairs, and cargo trailers use the standard game draw distance. Every prop uses built-in base-game assets with no external dependencies.

* **Upgrading an existing save:** older saves load cleanly without missing-model warnings. Open **Configure** and press **Apply** (or add or remove any terminal) to refresh all apron props at their current positions.

> **Not a collider:** the fence and all apron props are decorative. They never block a taxiing aircraft or a road; only the airport footprint and the depot slot affect placement. The World Way infield has no collider.

## 6. Ground Transit Network

### A. Large Street Underpass

The `-14 m` underpass tunnel is pre-built beneath all four runways and taxiways, with exposed North and South ramp endpoints outside the outer runways:

1. Open TF3's **Road** tool and select **Large Street** (recommended to match tunnel lane capacity) with **Snapping = Yes**.

2. Hover over the North tunnel ramp end until it snaps cleanly, then drag outward to join your city road, highway, or cargo network.

3. Repeat on the South tunnel ramp end so through-traffic flows cleanly underneath all 4 runways with zero airside conflict.

### B. World Way Bus & Tram Hub

The widened 145 m central concrete island inside the World Way Horseshoe is open and collider-free, so you can build full vanilla modular Bus & Tram Stations right inside the terminal core:

1. **Check the Infield:** the central island is always open, so there is no setting to change before you build.

2. **Connect the East World Way Entrance:** Use the **Road** tool (with electrified tram tracks if running trams) to snap your city road network onto the two East World Way entry/exit portals.

3. **Open TF3's Bus / Tram Station Menu:** Close the airport Configure panel and select **Road → Bus / Tram Station** from the bottom build bar.

4. **Pick Your Station Settings:** Choose your platform count and length (up to multi-platform 100 m stations) and set **Tram Track = Electric** if running electric trams around the horseshoe.

5. **Place the Station in the Center Island:** Hover inside the open concrete plaza between the North and South horseshoe lanes - keep it slightly clear of the inward road stubs so it turns blue with zero collision, then click to place.

6. **Snap the Driveway to the Inward Stubs:** Use the **Road** tool (electrified tram street for trams) to connect the Bus/Tram Station entrance/exit directly to the inward-facing World Way snap stubs.

7. **Expand Modularly Anytime:** Click your placed Bus/Tram Station → **Configure** to add passenger buildings, canopies, extra platforms, or tram catenary as airport volume grows.

8. **Buy Vehicles from a Passenger Depot:** Purchase buses and electric trams from a regular **Road / Tram Depot** connected to World Way or the city street *(cargo-only warehouse depots have an empty passenger vehicle list)*.

> **Tip - Reserve the West Oval:** Leaving the open oval at the West curve of the horseshoe clear keeps a centrepiece spot free for a landmark such as a theme building or a control tower.

## 7. Operating All 4 Runways

With **Runway Ops = 4 Runways**:

* **South Complex (Right: 25R Landing / 25L Takeoff; Left: 07L Landing / 07R Takeoff):** Assign lines to South-side terminals.

* **North Complex (Right: 24L Landing / 24R Takeoff; Left: 06R Landing / 06L Takeoff):** Assign lines to North-side terminals.

* **Single-Depot Cross-Field Dispatch:** Buy aircraft for both North and South lines from the single South hangar - North-bound aircraft taxi automatically across the dual West cross-field taxiways without crossing or blocking World Way.

* **Balancing Traffic:** Split high-frequency passenger and cargo lines roughly evenly between North and South terminals to keep all 4 runways running at peak throughput.

### Ground Movement: Full-Length Departures, Forward Arrivals

Both parallel taxiways run the **full runway length**, from `X = -530` to `X = +530`. In v1.1.2 the two midfield cross-taxiways at `X = -260` and `X = +240` were removed. No taxiway link crosses a runway in the middle of the field, so a departure can no longer turn onto 06R to backtrack, and an arrival can no longer leave early.

* **Departures:** an aircraft leaves its terminal stand, joins the parallel taxiway and taxis to its west end, then turns onto the take-off runway at the threshold junction at **`X = -460`**. It uses the complete **920 m of take-off run** (from `-460` to `+460`). Nothing turns off early.

* **Arrivals:** after landing, an aircraft rolls east along the runway to the east exit at **`X = +460`**, leaves by the east connector onto the parallel taxiway on its own side, and continues to its stand **without reversing** on the runway.

* **Landing Direction = Right:** the whole runway pair is mirrored. Runways 24L and 25R land westbound: they touch down at the east threshold (`X = +460`), roll the full runway to the west end (`X = -460`), and leave by the west connector onto the parallel taxiway on their own side. Runways 24R and 25L take off from the east end: they reach the threshold at `X = +460` from the parallel taxiway and run 920 m west. The approach lights, runway end lights and PAPI banks sit at the east end, facing west. Terminals, the World Way horseshoe and the West cross-field taxiways are unchanged.
* **Touchdown zone and arrivals:** every landing runway touches down at the west threshold, **`X = -460`**, and rolls the whole runway to the east end at **`X = +460`**. It leaves at the east end by the east connector onto the parallel taxiway on its own side, without reversing. **Known issue (not fixed in 1.1.2):** the threshold taxiway connectors also meet the landing runway at `X = -460`, so an arrival that touches down there can turn off at the threshold instead of rolling on. See Section 9.

* **West cross-field taxiways** (part of **LAX World Way**) stay the only connection between the North and South complexes, so cross-field dispatch and the single depot never cross a runway.

* **Perimeter fence:** continuous around the boundary and inward along the World Way curbs and the west arc. It is visual only and never blocks a taxiway.

* **Terminal stands:** the stands beside the former midfield junctions are no longer crossed by a taxiway link. Stand availability is checked in game for each release.

## 8. Maverick LAX Helicopter Depot

The **Maverick LAX Helicopter Depot** ships inside the same mod as a **separate ploppable construction**, listed under **Air buildings**. It is not a module of the airport and has no **Configure** settings, because TF3 allows only **one depot per construction**: the airport already spends its single depot slot on the South hangar, so a second, independently ploppable depot is the only way to give you helicopter capacity without breaking the airport (Section 5, *Strict 1-Depot Cap*).

> **This construction is never disabled.** It always builds its hangar, H pad, Road Station and road snap, with or without an LAX airport in the game. The World Way infield is always open, so the depot can be placed inside the horseshoe at any time.

**Where to place it:** it is about 100 m by 90 m.

* **Inside the World Way Infield** - the infield is always open. The depot's road stub joins the unbroken inner side of the horseshoe. On the **south** straight, place the depot in its default orientation so the stub tip lands on the straight at `X 0`, `Y -85 m`: the depot then covers about `X -28` to `+72 m` and `Y -76` to `+6 m`. On the **north** straight, rotate the depot 180° so the stub tip lands at `X 0`, `Y +85 m`: the depot then covers about `X -72` to `+28 m` and `Y -6` to `+76 m`. Both placements stay clear of the 15 m snap stubs at `X ±180 m`.

* **Alongside the airport** - any flat, road-accessible apron or lot next to the field works too. Snap the integrated road stub to a street, and keep the H pad clear of building roofs and approach-light lines.

* **Always connect a road:** the depot needs a street connection for its Road Station. Without one, maintenance supplies cannot be delivered and the depot has no road access for its trucks.

| Part | What it is |
| ----- | ----- |
| **Helicopter depot** | The vanilla heliport hangar, where helicopters are bought and maintained. Capacity 5, maintenance pool 4, catchment radius 800 m. |
| **H pad** | The vanilla 48 x 32 m heliport plate, with landing and take-off runways that launch and recall helicopters from the depot. |
| **Road station** | A short road entrance that snaps to your street, a truck loop with a cargo bay, and a cargo station that receives maintenance supplies for the depot - the optional Advanced Maintenance supply feed. |

**Using it:** place the depot -> snap its road stub to a street -> buy helicopters in the depot window -> assign them to a line that serves the H pad, exactly like a vanilla heliport. The depot is a **separate construction**: it can be placed before or after the airport, and with no LAX airport in the game at all it builds in full. If you want it on the horseshoe, place it there directly; the infield is always open.

> **Advanced Maintenance (recommended, not required):** with [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io ID `6468560`) active, trucks can deliver supplies through the **Road Station** and the hangar gains live supply-stock maintenance bonuses. The depot itself works standalone without that mod; only the bonus supply stock depends on it.

**Known limits (v1):**

* There is no passenger terminal: helicopters are bought, maintained and launched here, but no passengers board at this site.

* The heliport has no barrier colliders, so a road can be drawn across the apron.

* Helicopters use the H pad's runways only. Approach airspace is not modelled.

## 9. Quick Troubleshooting

| Symptom | Cause & Fix | 
| ----- | ----- | 
| **Placement shows `Collision` inside the horseshoe** | An existing standalone structure (bus stop, tram hub, or building) occupies that spot. Bulldoze it first, or choose another spot on the infield. | 
| **One runway lands long or has no touchdown pad** | That runway end has no landing-direction module. Click the airport → **Configure** and check that all four runway ends (**06R, 06L, 07L and 07R** with `Left`; **24L, 24R, 25R and 25L** with `Right`) each carry an Era C landing-direction module; place one on any runway that does not. |
| **Stray trees/bushes inside the concrete plaza** | Happens on already-placed airports from older saves or along the uncollided west arc edge. Sweep them away with **Landscaping → Remove Vegetation**. | 
| **Depot says `"Maximum Number Reached"`** | Intentional stability cap (1 depot per airport). Both North and South airfields share the single South depot via the West cross-field taxiways. | 
| **No passenger buses/trams in Buy Vehicles** | Check the depot window title - make sure you opened a regular **Road / Tram Depot**, not a cargo-only warehouse depot. | 
| **Air Cargo specialization icons look dimmed/faint in `Configure`** | A central Bus/Tram Station or roads already occupy the **World Way Infield**. Placement still worked in the reported layout. Try the slot normally, then verify capacity and actual cargo transfers. |
| **A terminal slot shows red (`Construction Not Possible`)** | v1.1.2 removed the midfield cross-taxiways, so no taxiway link crosses the former midfield junctions. If a slot is still refused, an occupied neighbour is in the way: free up space or use another slot on the same pier. | 
| **Cargo warehouse / industry is too far from the catchment area** | Open **Configure** and increase the **Station & Depot Range** slider (`1x`-`4x`) to expand the catchment ring live - no demolish or rebuild needed. | 
| **Can't change Landing Direction, LAX World Way, Runway Ops, or Underpass Depth after placement** | These four are pre-placement only. Set them before placing. **Station & Depot Range** remains changeable post-placement in Configure. |
| **No fence around an airport placed before v1.1.1** | The fence is always built now. An airport placed earlier gets it the next time it is rebuilt: open **Configure** and press **Apply**. A new airport also gets it. |
| **The Helicopter Depot will not snap to the inner horseshoe road** | Aim the depot's road stub at the straight itself, at `X 0`, `Y ±85 m` (Section 8). The straights are one unbroken street, and the junction is made where the stub meets them. If the stub will not join, the placement is refused. |
| **Configure no longer shows World Way Infield** | The setting was removed in v1.1.2: the infield is always open. Trees on it are not cleared automatically, so use **Landscaping → Remove Vegetation**. |
| **Props look sparse at a stand with a close neighbour** | Intentional. A baggage train, stairs and cargo dollies are only parked where the 26 m taxilane of the neighbouring stand leaves room, so a stand whose neighbours are one slot away keeps a clear forecourt. |
| **Aircraft turn off at the west threshold instead of rolling to the east end** | Known issue in 1.1.2, not fixed: the threshold taxiway connectors meet the landing runway at `X = -460`. Section 7 describes it. |