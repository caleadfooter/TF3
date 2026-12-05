# ✈️ MAVERICK ENGINEERING
### Transport Fever 3 | Infrastructure & Logistics Development

**Build the foundation. Expand with purpose. Keep the network moving.**

![Public release](https://img.shields.io/badge/Public%20release-Live-brightgreen)
![Airport version](https://img.shields.io/badge/Airport-1.1.0-315b83)
![Released](https://img.shields.io/badge/Released-December%204%2C%202026-315b83)

**Available now:** [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport) · [Maverick Air Cargo Adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter) · [Official Operating Manual](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual) · [@maverick-mach10](https://mod.io/u/maverick-mach10)

![Maverick Airport Engineering concept cover: an international airport at blue hour with passenger terminals, runways and ground transport](assets/readme/maverick-airport-engineering-cover.webp)

*Maverick Airport Engineering (MAE) — approved concept artwork. Visit the release listings for current package details.*

## Published mods

Both mods are **live and public on mod.io**. First released December 4, 2026; the airport is now at **v1.1.0**. Use each listing for its current downloadable version.

| Mod | Subscribe / download | Required mods |
| --- | --- | --- |
| **Maverick LAX 4-Runway Overpass Airport** | [mod.io · ID 6571407](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport) | Transport Fever 3; no additional mod dependency |
| **Maverick Air Cargo Adapter** | [mod.io · ID 6571423](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter) | Maverick LAX 4-Runway Overpass Airport **and** [Air Cargo Specialization by NewBread_](https://mod.io/g/transportfever3/m/air-cargo-specialization) |

### Maverick LAX 4-Runway Overpass Airport

An LAX-inspired modular international airport with a unified construction, North and South airfield complexes, and ground traffic passing beneath the airfield.

- **Four operational parallel runways** using Dual-Airfield routing: North 24L/24R and South 25L/25R.
- A **1,000 m Central Terminal Area spine** with **24+ modular terminal slots** for airport expansion.
- Dual West cross-field taxiways and approach lights on all four runways.
- A **Large Street underpass at −14 m**, separating road vehicles from level airfield operations.
- An optional widened, electrified **World Way Horseshoe**. Set **World Way Infield = Buildable** for separately placed vanilla modular bus and tram stations; **Clear Trees** clears vegetation and keeps the central collider active.
- Built-in **1x–4x Station & Depot Range** options, adjustable after placement through **Configure**, alongside **World Way Infield**.
- All-climate concrete paving across terminal aprons, the World Way plaza and west approach pads.
- A strict **one-depot cap per airport**.
- Native module pricing and balanced construction and operating costs.

The release QA record includes live four-runway traffic, simultaneous road/air operations, bus-station placement and active bus traffic, cargo integration, and save/reload persistence. See the [v1.0.0 pre-release verification](https://github.com/caleadfooter/TF3/issues/17#issuecomment-7410495051) for the tested configuration and scope.

### Maverick Air Cargo Adapter

A companion compatibility mod connecting the released airport to **Air Cargo Specialization**, including Goods, Flatbed, Liquid and Bulk specialization.

The adapter requires the airport and the separately installed original specialization mod by **NewBread_**. It does not replace that upstream project. Original creator attribution and dependency links remain part of the release documentation.

### Getting started

1. Subscribe to the [airport on mod.io](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport), or find it in TF3's Mod Hub.
2. For cargo specialization, also subscribe to [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) and the [Maverick Air Cargo Adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter).
3. Enable the chosen mods and their required dependencies in your game configuration. Begin with a duplicate test save and keep existing saves backed up.
4. Choose the airport's layout before placement. Adjust **Station & Depot Range** and **World Way Infield** later through **Configure**, and expand terminals through the native module tools. The one-depot limit prevents adding a second depot.

- **[Official Operating Manual (mod.io Guide)](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual)** — Pre-placement settings, 4-runway ATC setup, Large Street underpass, and World Way Bus & Tram station walkthrough

## Airport v1.1.0 update

The updated [operating manual](docs/mae_lax_4r_overpass_1/operating-manual.md) and [printable PDF](docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf) are published here. The airport update adds all-climate concrete paving, refreshed icons, **World Way Infield** (`Clear Trees` / `Buildable`), and post-placement **Station & Depot Range** controls.

**v1.1.0 is published on mod.io**, with the updated manual and version changelog. See the [release notes](docs/mae_lax_4r_overpass_1/release-v1.1.0.md). The airport and optional adapter retain separate release versions.

## Our mission

Maverick Engineering develops modular transportation infrastructure and logistics systems for Transport Fever 3. Our goal is to give players the flexibility to begin with a modest facility and expand it into a major transportation hub as demand grows.

We prioritize functional infrastructure, balanced economics, realistic operations, and compatibility with the game's underlying mechanics.

## Release verification and support

**The airport's Darkstar flight-test development phase is complete.** The project is now in released-product maintenance, with future features tracked separately.

The [completed airport QA record](https://github.com/caleadfooter/TF3/issues/17) preserves the tested release configuration and evidence:

| Release check | Recorded result |
| --- | --- |
| Airport placement and external road connections | PASS |
| Four-runway aircraft operations in Dual-Airfield mode | PASS — tested with 10 Lockheed Constellations |
| Large Street underpass with simultaneous road and air traffic | PASS |
| Modular bus-station placement and active traffic in World Way | PASS |
| Air Cargo Adapter integration in the tested release | PASS |
| Save/reload persistence in the tested release | PASS |
| Post-placement Station & Depot Range adjustment | PASS — user-confirmed for v1.1.0 |

These are build-specific results. Maintenance changes receive their own checks; earlier test passes do not automatically validate a later package.

For current maintenance work and bug reports, use the [issue tracker](https://github.com/caleadfooter/TF3/issues). Include the airport and adapter versions, TF3 build, enabled dependencies and reproduction steps. Remove personal information from shared logs.

## Official documentation

- [Operating manual — web edition](docs/mae_lax_4r_overpass_1/operating-manual.md)
- [Operating manual — printable PDF](docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf)
- [Operating manual — mod.io guide](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual)
- [Airport v1.1.0 release notes](docs/mae_lax_4r_overpass_1/release-v1.1.0.md)

The web manual and PDF are two formats of the same manual. Ongoing source maintenance takes place in the private development repository; this public repository holds the approved release documentation.

<details>
<summary>Engineering history</summary>

Earlier architecture experiments and prototype flight tests are retained as historical engineering records:
[original airport defects](https://github.com/caleadfooter/TF3/issues?q=is%3Aissue%20is%3Aclosed),
[Flight Test 002](https://github.com/caleadfooter/TF3/issues/13),
[DFT006](https://github.com/caleadfooter/TF3/issues/16),
and [completed release QA](https://github.com/caleadfooter/TF3/issues/17).

Historical objectives and retired experiments are not the current installation instructions or a list of shipped features. Git history and existing archives remain preserved.

</details>

## Up Next — Research & Development

Following the airport release, planned enhancements and future projects are tracked below. Develop one project at a time; implementation and validation are recorded in each issue.

| Priority | ID | Project | Scope |
| --- | --- | --- | --- |
| **P1** | R&D-008 | [Maverick Burger Distribution Center](https://github.com/caleadfooter/TF3/issues/15) | Regional restaurant supply hub with Workers, Tools and Machines boosters and branded multi-compartment delivery vehicles. |
| **P2** | R&D-001 | [Maverick Burger functional commercial building](https://github.com/caleadfooter/TF3/issues/7) | Functional aviation-themed restaurant with cargo demand and transportation access. |
| **P3** | R&D-002 | [Maverick Burger branded logistics fleet](https://github.com/caleadfooter/TF3/issues/8) | Branded delivery vehicles with building-dependent catalog availability; Advanced Maintenance is required for this future fleet package. |
| — | R&D-009 | [LAX Theme Building-inspired landmark](https://github.com/caleadfooter/TF3/issues/18) | Optional original landmark for the World Way center island; verify footprint, pedestrian access and compatibility with airport and ground transport operations. |
| — | R&D-003 | [JFK-inspired airport](https://github.com/caleadfooter/TF3/issues/9) | TWA Flight Center-inspired architecture and Solari split-flap displays. |
| — | R&D-004 | [Intermodal logistics hub](https://github.com/caleadfooter/TF3/issues/10) | Southern California Logistics-inspired integration of airport and freight rail operations. |
| — | R&D-005 | [Automated pipeline logistics](https://github.com/caleadfooter/TF3/issues/11) | Investigate automation of legitimate pipeline delivery mechanics. |
| — | R&D-007 | [Custom transportation subsidies](https://github.com/caleadfooter/TF3/issues/14) | Objective-based transportation incentives, including a proposed Mach 10 Burger contract. |

Roadmap entries describe future work and are separate from the current downloadable packages.

## Engineering standards

1. Verify and back up original files before modifications.
2. Preserve Git history and maintain a clear rollback path.
3. Develop independently; do not overwrite vanilla or third-party source files.
4. Use original or authorized assets and retain appropriate attribution.
5. Preserve balanced economics and original vehicle performance unless a change is explicitly authorized.
6. Test each module for placement, appearance, connectivity, operation, pricing and save persistence.
7. Record results as **PASS**, **FAIL**, **BLOCKED** or **NOT TESTED**. Static validation is not proof of in-game functionality.
8. Obtain human approval before deployment to the live game environment.

## Project artwork

### Maverick Air Cargo Adapter

![Maverick Air Cargo Adapter concept cover: a widebody freighter and cargo terminal at blue hour](assets/readme/maverick-air-cargo-adapter-cover.webp)

*Approved concept artwork for the Maverick Air Cargo Adapter.*

## Credits & acknowledgments

Maverick Engineering appreciates the work of the Transport Fever 3 modding community. We acknowledge the original creators of the projects that inform our development and compatibility work.

| Creator | Original project | Role in Maverick Engineering |
| --- | --- | --- |
| **[NewBread_](https://mod.io/g/transportfever3/u/modiouseraeerux)** | [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) (mod.io ID 6526800) | Original cargo specialization system used by Maverick Air Cargo Adapter; installed separately as a required dependency. |
| **[marangg](https://mod.io/g/transportfever3/u/marangg)** | [Cargo & Passenger Station Range](https://mod.io/g/transportfever3/m/2x-cargo-station-range#description) (mod.io ID **6415575**) | Range expander mod utilized and adapted into MAE's built-in 1x–4x Station & Depot Range multiplier. |
| **[Urban Games](https://www.urbangames.com/)** | Transport Fever 3 | Game developer; base game, vanilla infrastructure and underlying modding framework. |
| **[Paradox Interactive](https://www.paradoxinteractive.com/)** | [Transport Fever 3](https://www.paradoxinteractive.com/media/press-releases/paradox-interactive/paradox-interactive-to-publish-urban-games-transport-fever-3-in-2026) | Game publisher. |

### Attribution and compatibility audit

- Maintain an attribution inventory for external code references, models, textures, scripts and dependencies. This acknowledgment list identifies upstream projects and research references; it is not a complete software bill of materials.
- Distinguish actual dependencies or reused assets from research references and mods installed for compatibility testing. Credit does not establish endorsement, collaboration, licensing permission or verified compatibility.
- For each release and update, verify original creator names, upstream links, applicable licenses and redistribution permissions, and include required notices in the packages and documentation.

Thank you to the creators who share their work and make the Transport Fever community possible.

## Project status & attribution

This public repository is the Maverick Engineering project front page, technical portfolio, engineering record and development roadmap. The released airport and adapter are distributed through the linked mod.io listings ([@maverick-mach10](https://mod.io/u/maverick-mach10)). Active development remains private; current release documentation is maintained here.

Public source visibility does not itself grant an open-source license or permission to redistribute third-party material. Follow the applicable package, asset and upstream licensing terms.

Transport Fever 3 and any referenced third-party projects remain the property of their respective rights holders. Maverick Engineering is an independent community development project and is not affiliated with the game's developer or the operators of real-world airports. Third-party references are for compatibility or design inspiration; redistribution requires appropriate authorization.

---

**Maverick Engineering** · Airport Infrastructure & Logistics

*One project at a time. Nothing gets forgotten. Just a little bit more...*
