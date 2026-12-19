# ✈️ Maverick Engineering
### Transport Fever 3 | Infrastructure & Logistics

**Build the foundation. Expand with purpose. Keep the network moving.**

![Airport version](https://img.shields.io/badge/Airport-v1.3-315b83)

![Maverick Airport Engineering concept cover: an international airport at blue hour with passenger terminals, runways and ground transport](assets/readme/maverick-airport-engineering-cover.webp)

*Concept artwork.*

## Maverick LAX 4-Runway Overpass Airport

An LAX-inspired, modular international airport for *Transport Fever 3*: four parallel runways, 24+ terminal slots, a road underpass beneath the whole airfield, an electrified World Way loop for buses and trams, a standalone helicopter depot and the LAX Theme Building landmark - all in one mod with no required dependencies.

**Download:** [Maverick LAX 4-Runway Overpass Airport on mod.io](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport1) · **Author:** [Maverick_Mach10](https://mod.io/u/maverick-mach10)

### Read the manual

- **[Operating Manual (web edition)](docs/mae_lax_4r_overpass_1/operating-manual.md)** - quick start, settings, runway operations, the underpass and World Way, the Helicopter Depot and troubleshooting.
- **[Operating Manual (printable PDF)](https://github.com/caleadfooter/TF3/raw/refs/heads/main/docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf)** - the same manual, laid out for A4 or Letter printing.
- [Operating Manual on mod.io](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual) - the same manual, hosted beside the mod listing.
- [Changelog](docs/mae_lax_4r_overpass_1/CHANGELOG.md) - what changed in each version.

### Highlights

- **Four active parallel runways** with Dual-Airfield routing: North and South airfields operate independently. Choose **Standard** (default) or **Oceanic** approaches when you place the airport.
- **24+ modular terminals** across four piers, for passenger, helicopter and (optionally) specialized air cargo.
- **Large Street underpass** (`-14 m` by default, `-12 m` or `-16 m` by setting) carrying road traffic beneath all four runways.
- **Electrified World Way horseshoe** with an always-open infield for vanilla Bus & Tram Stations.
- **Maverick LAX Helicopter Depot** - a separate construction under Air buildings with a heliport hangar, an H pad and a Road Station for maintenance supplies.
- **Maverick LAX Theme Building** (new in v1.3) - the iconic landmark, built in stages from a construction site: deliver 400 Steel and 400 Sheet Metal through a cargo platform and watch it grow. When finished it glows purple and blue at night and makes aircraft near its town 15% quieter. Unlocks at company rank 6, one per game.
- **Built-in Air Cargo Specialization support** (repaired in v1.3) when [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) is enabled.
- **Airside detail:** concrete apron paving, a continuous perimeter fence, windsocks, taxiway signs and centreline lights, hold-short lights, PAPI, apron lamps and ground-support equipment, all from base-game assets.

### Install

1. Subscribe to the [airport on mod.io](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport1), or find it in TF3's Mod Hub.
2. Enable it in your game configuration. Start with a copy of your save and keep your existing saves backed up.
3. Optional: also subscribe to [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) (`6526800`) for specialized air cargo, and [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (`6468560`) for supply-stock bonuses at the Helicopter Depot.

**Requirements:** *Transport Fever 3*. No other mod is required. Allow roughly 1,150 m × 1,150 m of flat terrain.

### How to use it

1. Choose **Runway Direction** and **Underpass Depth** on the placement panel (both lock once the airport is built), then place the airport. **Station & Depot Range** can be changed at any time in **Configure**.
2. In **Configure**, fill the four terminal piers and add an approach-light module to each of the four runways.
3. Snap **Large Street** to the two underpass ramp ends and city roads to the East World Way portals.
4. Build Bus & Tram Stations in the World Way infield, and place the Helicopter Depot beside the field or inside the horseshoe.
5. Split your lines between the North and South terminals so all four runways are used.

The [manual](docs/mae_lax_4r_overpass_1/operating-manual.md) covers each step in detail.

### About the two runway layouts

The Standard and Oceanic runway layouts differ on purpose. With **Oceanic**, aircraft roll out and turn off a little way past the point where they land, so they do not overrun the runway. With **Standard**, the layout is mirrored and aircraft turn off at the end of the runway.

### Known issues

- Trees already standing inside the World Way infield are not cleared automatically. Use **Landscaping → Remove Vegetation** there.
- The Helicopter Depot has no passenger terminal and no barrier colliders.
- The Theme Building needs a cargo platform beside its construction site to receive Steel and Sheet Metal.
- Air Cargo Specialization slots can look dimmed in **Configure** once the infield is built over; placement still worked in the reported layout.

See [Known Issues](docs/mae_lax_4r_overpass_1/operating-manual.md#10-known-issues) in the manual. Report problems on the [issue tracker](https://github.com/caleadfooter/TF3/issues) with the airport version, your TF3 build, the optional mods you have enabled and the steps to reproduce it. Please remove personal information from shared logs.

### Retired: Maverick Air Cargo Adapter

The former [Maverick Air Cargo Adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter) is retired. Its Air Cargo Specialization support is now built into the airport, so you can unsubscribe from it whenever convenient. Saves that still list it keep loading.

## Credits

- **Maverick LAX 4-Runway Overpass Airport** by [Maverick_Mach10](https://mod.io/u/maverick-mach10).
- **Air Cargo Specialization** by NewBread_ - optional upstream mod, not bundled.
- **Base game assets:** Urban Games / Paradox Interactive, referenced and never copied.

Full credits and the dependency list are in [Dependencies & Attribution](DEPENDENCIES_AND_ATTRIBUTION.md). LAX-inspired; not official airport artwork or an affiliated product.

## Our mission

Maverick Engineering develops modular transportation infrastructure and logistics systems for *Transport Fever 3*. We aim to let players start with a modest facility and grow it into a major hub, with functional infrastructure, balanced economics and compatibility with the game's mechanics.

## Up next

Planned work is tracked as issues and is separate from the downloadable mods above.

| Project | Scope |
| --- | --- |
| [Maverick Burger Distribution Center](https://github.com/caleadfooter/TF3/issues/15) | Regional restaurant supply hub with branded multi-compartment delivery vehicles. |
| [Maverick Burger functional commercial building](https://github.com/caleadfooter/TF3/issues/7) | Aviation-themed restaurant with cargo demand and transport access. |
| [Maverick Burger branded logistics fleet](https://github.com/caleadfooter/TF3/issues/8) | Branded delivery vehicles (will require Advanced Maintenance). |
| [JFK-inspired airport](https://github.com/caleadfooter/TF3/issues/9) | TWA Flight Center-inspired architecture. |
| [Intermodal logistics hub](https://github.com/caleadfooter/TF3/issues/10) | Airport and freight rail integration. |

## Documentation index

See the [documentation index](docs/README.md).
