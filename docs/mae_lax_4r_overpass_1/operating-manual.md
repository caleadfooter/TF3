# Maverick LAX 4-Runway Overpass Airport - Official Operating Manual

**Maverick LAX 4-Runway Overpass Airport & Maverick Air Cargo Adapter · Transport Fever 3 · v1.1.0**

**[Download printable manual (PDF)](https://github.com/caleadfooter/TF3/raw/refs/heads/main/docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf)**

**Creator:** [Maverick_Mach10](https://mod.io/u/maverick-mach10) · **Source & Issues:** [https://github.com/caleadfooter/TF3](https://github.com/caleadfooter/TF3)

* **Core Mod (Dependency-Free):** [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport)

* **Optional Cargo Companion:** [Maverick Air Cargo Adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter) *(requires [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by NewBread\_)*

## 1. Overview

Inspired by Los Angeles International Airport (LAX), **Maverick LAX 4-Runway Overpass Airport** is a single unified 1,000 m international hub designed for high-capacity late-game passenger, cargo, and multimodal transit networks:

* **4 Active Parallel Runways:** North Complex (**24L Landing / 24R Takeoff**) and South Complex (**25R Landing / 25L Takeoff**), each with dedicated approach-light slots.

* **24+ Modular Terminals:** Four terminal piers spanning both North and South aprons, supporting passenger, helicopter, and (with the companion adapter) specialized air cargo operations.

* **Grade-Separated Large Street Underpass (-14 m):** A Sepulveda-style multi-lane tunnel carrying city and freight traffic straight beneath all four runways and taxiways.

* **All-Climate Concrete Apron & Approach Pads:** Self-contained, dependency-free 7x7 m sand-beige concrete slab paving (`lax_concrete`) across the terminal aprons, World Way plaza, and west approach pads (works across all climates while keeping parallel runway medians grass).

* **Electrified LAX World Way Horseshoe (On/Off) & World Way Infield:** A widened 145 m central transit loop with inward snap stubs and a configurable **World Way Infield** (`Clear Trees` | `Buildable`) toggle so you can auto-clear vegetation on placement and then unlock the central concrete plaza in **Configure** for modular Bus & Tram Stations, parking garages, or standalone landmarks.

## 2. Installation & Load Order

* **Core Airport Only (No Dependencies):** Subscribe to [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport) in TF3's in-game Mod Hub and activate it in your save. No other mods are required.

* **With Specialized Air Cargo (Optional):** Subscribe to all three mods and ensure [Maverick Air Cargo Adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter) loads *after* its two dependencies:

  1. [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport)

  2. [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) *(by NewBread\_)*

  3. [Maverick Air Cargo Adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter)

## 3. Airport Settings (Alphabetical Order)

> **Pre-Placement vs. Post-Placement:** Only **LAX World Way**, **Runway Ops**, and **Underpass Depth** are locked to the pre-placement **Settings** panel before building. **Station & Depot Range** (`1x`-`4x`) and **World Way Infield** (`Clear Trees` | `Buildable`) can be adjusted *after* placement at any time via **Configure**.

| Setting | Options | Recommended | What It Does | 
| ----- | ----- | ----- | ----- | 
| **LAX World Way** | `On` · `Off` | `On` | Enables the electrified central World Way Horseshoe loop, inward transit snap stubs, and dual West cross-field taxiways. | 
| **Runway Ops** | `4 Runways` · `Single Hub` | `4 Runways` | Runs North (24L/24R) and South (25R/25L) as independent Dual Airfields inside one unified airport so ATC dispatches live traffic onto all 4 runways. | 
| **Station & Depot Range** | `1x` · `1.5x` · `2x` · `3x` · `4x` | `2x-4x` | Scales station catchment and hangar maintenance radius. Check actual coverage and transport access for nearby cities, harbors, and cargo warehouses. Adjustable before placement **and** afterwards via **Configure**. | 
| **Underpass Depth** | `-12 m` · `-14 m` · `-16 m` | `-14 m` | Sets the vertical clearance of the Large Street tunnel beneath all 4 runways and World Way. | 
| **World Way Infield** | `Clear Trees` · `Buildable` | `Buildable` | Controls the central horseshoe collider. `Buildable` (recommended) leaves the plaza open for transit hubs and landmarks; `Clear Trees` auto-clears infield vegetation on placement. Adjustable before placement **and** afterwards via **Configure**. | 

### Important Difference: `Clear Trees` vs. `Buildable`

* **`World Way Infield = Clear Trees` (Default):** Places a ground collider inside the central horseshoe plaza so Transport Fever 3 automatically removes trees and bushes on fresh placement. **Important:** Because this collider is active, placement will report **`Collision`** if any existing standalone structure (such as a bus stop, tram hub, or building) already occupies the horseshoe footprint.

* **`World Way Infield = Buildable`:** Omits the central plaza collider. Use **`Buildable`** in two situations:

  1. **Before placement:** To place LAX directly over existing standalone structures (like a pre-built central bus/tram hub) without collision.

  2. **After placement (in Configure):** After placing LAX with `Clear Trees` so vegetation is wiped out, open **Configure** and switch `World Way Infield` to **`Buildable`**. The cleared trees stay gone, and the central concrete plaza is now unlocked for standalone modular Bus & Tram Stations, parking garages, and upcoming standalone landmarks (such as the **LAX Theme Building** and **ATC Control Tower**).

* **Existing Saves & Stray Edge Bushes:** If you updated an already-placed airport in an existing save-or notice stray bushes along the uncollided west arc edge-use the in-game **Landscaping  Remove Vegetation** brush to sweep them away cleanly.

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

## 5. Terminals, Lights & Cargo

After placing the airport, select it and click **Configure**:

* **Add up to 24+ Terminals:** Fill all four terminal piers (North-West, North-East, South-West, South-East) on both sides of the central Large Street underpass corridor.

* **Add Approach Lights to All 4 Runways:** Place approach-light modules at the approach ends of Runways **24R, 24L, 25R, and 25L**.

* **Enable Air Cargo Specialization (Optional):** With [Maverick Air Cargo Adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter) and [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) *(by NewBread\_)* active, apply specialized cargo modules directly in **Configure**. You can also place standalone cargo warehouses within your `2x-4x` catchment or connect them straight off the Large Street underpass.

> **Tip - Cargo Just Outside the Circle:** If a nearby cargo warehouse, industry, harbor, or city sits outside the catchment circle, you do not need to demolish anything - simply click the airport  **Configure** and raise the **Station & Depot Range** slider (`1x`-`4x`) live; check the expanded catchment ring and cargo access afterwards. Increasing range does not create a transport connection or guarantee cargo demand.

> **Known Quirk - Air Cargo Specialization:** If a central Bus/Tram Station or roads are already built inside the **World Way Infield**, the specialization icons/slots may appear dimmed or faint in the **Configure** bar. In the reported layout, clicking the terminal slot still allowed module placement. Try the slot normally, then verify capacity and actual loading/unloading; dimming alone does not establish functionality in every layout.

> **Strict 1-Depot Cap (By Design):** The airport includes 1 Hangar/Depot on the South side and intentionally locks the Depot slot (*"Maximum Number Reached"*) once 1 depot is present to prevent TF3's multi-depot reconfiguration crash. Both North and South airfields share this single depot via the dual West cross-field taxiways.

## 6. Ground Transit Network

### A. Large Street Underpass

The `-14 m` underpass tunnel is pre-built beneath all four runways and taxiways, with exposed North and South ramp endpoints outside the outer runways:

1. Open TF3's **Road** tool and select **Large Street** (recommended to match tunnel lane capacity) with **Snapping = Yes**.

2. Hover over the North tunnel ramp end until it snaps cleanly, then drag outward to join your city road, highway, or cargo network.

3. Repeat on the South tunnel ramp end so through-traffic flows cleanly underneath all 4 runways with zero airside conflict.

### B. World Way Bus & Tram Hub

Once **World Way Infield** is set to **`Buildable`** (either before placement or via **Configure** after clearing trees), the widened 145 m central concrete island inside the World Way Horseshoe is collider-free so you can build full vanilla modular Bus & Tram Stations right inside the terminal core:

1. **Unlock the Infield:** If you placed the airport with `Clear Trees`, click the airport  **Configure**  switch **World Way Infield** to **`Buildable`**.

2. **Connect the East World Way Entrance:** Use the **Road** tool (with electrified tram tracks if running trams) to snap your city road network onto the two East World Way entry/exit portals.

3. **Open TF3's Bus / Tram Station Menu:** Close the airport Configure panel and select **Road  Bus / Tram Station** from the bottom build bar.

4. **Pick Your Station Settings:** Choose your platform count and length (up to multi-platform 100 m stations) and set **Tram Track = Electric** if running electric trams around the horseshoe.

5. **Place the Station in the Center Island:** Hover inside the open concrete plaza between the North and South horseshoe lanes - keep it slightly clear of the inward road stubs so it turns blue with zero collision, then click to place.

6. **Snap the Driveway to the Inward Stubs:** Use the **Road** tool (electrified tram street for trams) to connect the Bus/Tram Station entrance/exit directly to the inward-facing World Way snap stubs.

7. **Expand Modularly Anytime:** Click your placed Bus/Tram Station  **Configure** to add passenger buildings, canopies, extra platforms, or tram catenary as airport volume grows.

8. **Buy Vehicles from a Passenger Depot:** Purchase buses and electric trams from a regular **Road / Tram Depot** connected to World Way or the city street *(cargo-only warehouse depots have an empty passenger vehicle list)*.

> **Tip - Reserve the West Oval:** Leaving the open oval at the West curve of the horseshoe clear keeps a prime centerpiece spot ready for the upcoming **LAX Theme Building** and **ATC Control Tower** standalone landmarks (with **World Way Infield** set to **`Buildable`**).

## 7. Operating All 4 Runways

With **Runway Ops = 4 Runways**:

* **South Complex (25R Landing / 25L Takeoff):** Assign lines to South-side terminals.

* **North Complex (24L Landing / 24R Takeoff):** Assign lines to North-side terminals.

* **Single-Depot Cross-Field Dispatch:** Buy aircraft for both North and South lines from the single South hangar - North-bound aircraft taxi automatically across the dual West cross-field taxiways without crossing or blocking World Way.

* **Balancing Traffic:** Split high-frequency passenger and cargo lines roughly evenly between North and South terminals to keep all 4 runways running at peak throughput.

## 8. Quick Troubleshooting

| Symptom | Cause & Fix | 
| ----- | ----- | 
| **Placement shows `Collision` in `Clear Trees` mode** | An existing standalone structure (bus stop, tram hub, or building) is sitting inside the horseshoe footprint. Bulldoze it first, or switch **World Way Infield** to **`Buildable`** to place LAX over it. | 
| **Can't place a Bus/Tram hub or Landmark inside the horseshoe** | **World Way Infield** is still set to `Clear Trees`. Click the airport  **Configure**  switch **World Way Infield** to **`Buildable`**. | 
| **Stray trees/bushes inside the concrete plaza** | Happens on already-placed airports from older saves or along the uncollided west arc edge. Sweep them away with **Landscaping  Remove Vegetation**. | 
| **Depot says `"Maximum Number Reached"`** | Intentional stability cap (1 depot per airport). Both North and South airfields share the single South depot via the West cross-field taxiways. | 
| **No passenger buses/trams in Buy Vehicles** | Check the depot window title - make sure you opened a regular **Road / Tram Depot**, not a cargo-only warehouse depot. | 
| **Air Cargo specialization icons look dimmed/faint in `Configure`** | A central Bus/Tram Station or roads already occupy the **World Way Infield**. Placement still worked in the reported layout. Try the slot normally, then verify capacity and actual cargo transfers. | 
| **Cargo warehouse / industry is too far from the catchment area** | Open **Configure** and increase the **Station & Depot Range** slider (`1x`-`4x`) to expand the catchment ring live - no demolish or rebuild needed. | 
| **Can't change Underpass Depth, Runway Ops, or World Way after placement** | Only **LAX World Way**, **Runway Ops**, and **Underpass Depth** are pre-placement only. Set them before placing (**Station & Depot Range** and **World Way Infield** remain changeable post-placement in Configure). |
