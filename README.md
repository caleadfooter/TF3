# ✈️ MAVERICK ENGINEERING
### Transport Fever 3 | Infrastructure & Logistics Development

**Build the foundation. Expand with purpose. Keep the network moving.**

![Public release](https://img.shields.io/badge/Public%20release-Live-brightgreen)
![Version](https://img.shields.io/badge/Version-1.0.0-315b83)
![Released](https://img.shields.io/badge/Released-December%204%2C%202026-315b83)

**Available now:** [Maverick LAX 4-Runway Overpass Airport](https://mod.io/g/transportfever3/m/maverick-lax-4-runway-overpass-airport) · [Maverick Air Cargo Adapter](https://mod.io/g/transportfever3/m/maverick-air-cargo-adapter) · [Official Operating Manual](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual) · [@maverick-mach10](https://mod.io/u/maverick-mach10)

![Maverick Airport Engineering concept cover: an international airport at blue hour with passenger terminals, runways and ground transport](assets/readme/maverick-airport-engineering-cover.webp)

*Maverick Airport Engineering — approved concept artwork. Visit the release listings for current package details.*

## Published mods — v1.0.0

Both mods are **live and public on mod.io**, released December 4, 2026.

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
- An optional widened, electrified **World Way Horseshoe**, with an open center island for separately placed vanilla modular bus and tram stations.
- Built-in **1x–4x Station & Depot Range** options. In v1.1.0, range and World Way Infield can also be changed through **Configure**.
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
4. Choose the airport's range and layout options before placement, then expand through the native construction configuration tools. The one-depot limit prevents adding a second depot.

- **[Official Operating Manual (mod.io Guide)](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual)** — Pre-placement settings, 4-runway ATC setup, Large Street underpass, and World Way Bus & Tram station walkthrough

## Airport v1.1.0 update

The updated [operating manual](docs/mae_lax_4r_overpass_1/operating-manual.md) and [printable PDF](docs/mae_lax_4r_overpass_1/Maverick_LAX_4R_Operating_Manual.pdf) are published here. The airport update adds all-climate concrete paving, refreshed icons, **World Way Infield** (`Clear Trees` / `Buildable`), and post-placement **Station & Depot Range** controls.

**Distribution status:** v1.1.0 is prepared for mod.io upload; the existing live listings above remain the download authority. See the [release notes and publication checklist](docs/mae_lax_4r_overpass_1/release-v1.1.0.md). The adapter is unchanged.

## Our mission

Maverick Engineering develops modular transportation infrastructure and logistics systems for Transport Fever 3. Our goal is to give players the flexibility to begin with a modest facility and expand it into a major transportation hub as demand grows.

We prioritize functional infrastructure, balanced economics, realistic operations, and compatibility with the game's underlying mechanics.

## Darkstar flight test program

**Current release milestone: v1.0.0 — published December 4, 2026.**

The [Option C / Phase 2 QA record](https://github.com/caleadfooter/TF3/issues/17) documents the progression from the MAE 0.6.0 baseline and isolated experiments to the released LAX airport.

| Release check | Recorded result |
| --- | --- |
| LAX airport placement and external road portal connections | PASS |
| Native traffic across all four runways in Dual-Airfield mode | PASS — tested with 10 Lockheed Constellations |
| Large Street underpass with simultaneous road and air traffic | PASS |
| Vanilla modular bus-station placement and active traffic in the horseshoe | PASS |
| LAX Air Cargo Adapter integration | PASS |
| Save/reload persistence of layout, routing and modular configuration | PASS |

Evidence: [T4/T5 in-game results](https://github.com/caleadfooter/TF3/issues/17#issuecomment-7406737104), [final QA verification](https://github.com/caleadfooter/TF3/issues/17#issuecomment-7410378531), [pre-release disposition](https://github.com/caleadfooter/TF3/issues/17#issuecomment-7410495051), and [live release confirmation](https://github.com/caleadfooter/TF3/issues/17#issuecomment-7411680111).

Historical single-airfield runway probes and earlier prototype failures remain part of the engineering record. They are kept separate from the later Dual-Airfield release results.

<details>
<summary><strong>Historical development objectives and Flight Tests 002–004</strong></summary>

The following checkpoint is retained for project history. Its architecture decisions, FAIL results and pending tests refer to the earlier prototype builds, not the v1.0.0 release status above.

### Original development objectives and architecture checkpoint

### Maverick Airport Engineering (MAE)

An independent airport and heliport development project inspired by the scale and modularity of major international airports, including Los Angeles International Airport.

**Design objectives**

- Begin with one operational fixed-wing runway and expand toward an integrated four-runway airport campus using two modular airport entities, each with up to two runways, subject to in-game validation.
- Support 10 or more expandable passenger and cargo terminals, including facilities for widebody aircraft.
- Provide independently placeable taxiways, aprons, aircraft depots and optional helipads.
- Develop a separate expandable heliport.
- Integrate functional bus, tram, rail and road connections.
- Distinguish infrastructure through recognizable textures, geometry and markings.
- Reserve land for future airport growth with visible security fencing and functional protection against automatic town development.
- Maintain appropriate construction and operating costs based on comparable vanilla infrastructure.

**Architecture decision (December 3, 2026):** Following repeated third-runway construction rejections in Flight Tests 002–004, development is shifting from a single four-runway entity (Option A) to an integrated dual-airport campus (Option B). A compiled engine limit has not been established. The single-entity research and historical test results are retained; the new architecture is not yet implemented or operationally validated. See [MAE-004](https://github.com/caleadfooter/TF3/issues/4).

### Maverick Air Cargo Adapter

A companion project intended to integrate airport cargo specialization with Maverick infrastructure, including Goods, Flatbed, Liquid and Bulk categories. Compatibility and operational behavior require further validation.

### Earlier Darkstar flight tests

**Historical checkpoint: Prototype 0.4 | Darkstar Flight Test 004**

Prototype 0.3 and 0.4 testing continued to encounter third-runway placement rejection. The exact installed correction revision for the latest attempt remains unconfirmed. Option B is the approved next engineering direction; no operational validation or public release is claimed.

**Historical baseline: Prototype 0.2 | Darkstar Flight Test 002**

Prototype 0.1 established initial mod recognition and construction-menu availability. Prototype 0.2 has been activated and tested in-game, demonstrating initial airport placement, improved runway appearance and expansion to 10 or more terminals. Third and fourth runway placement and passenger capacity verification failed. Experimental land reservation also produced a runtime error.

Prototype 0.3 and 0.4 corrective research followed this checkpoint. The table below preserves the Flight Test 002 milestone record.

| Milestone | Status |
| --- | --- |
| Mod recognition, activation and game loading | Observed in-game |
| Airport construction menu and initial placement | Observed in-game |
| Expansion to 10 or more terminals | PASS |
| Third and fourth runway placement | FAIL |
| Passenger terminal capacity verification | FAIL |
| Operational runway and aircraft routing | Not tested in submitted matrix |
| Cargo capacity and intermodal operations | Not tested in submitted matrix |
| Economic verification | Not tested in submitted matrix |
| Experimental land reservation activation | FAIL; runtime error, tracked separately |

**Flight Test 002 checkpoint:** 42 functional test cases; 1 PASS, 3 FAIL, 38 PENDING, 0 BLOCKED. Four cases assessed (9.5%). Additional observations and the reservation failure are tracked separately from this matrix. No unverified functionality is considered operational.

### Technical testing tracker

[Darkstar Flight Test 002 — master functional test tracker (Prototype 0.2)](https://github.com/caleadfooter/TF3/issues/13)

The tracker records all 42 functional test cases, individual results, supporting findings and links to the engineering defects. This retired tracker preserves its original build-specific status; current release evidence is linked above.

</details>

### Engineering issue history

The original MAE-001 through MAE-006 records are closed; their findings and individual closure dispositions remain available in the issue tracker.

| ID | Engineering record | State |
| --- | --- | --- |
| MAE-001 | [Expander compatibility](https://github.com/caleadfooter/TF3/issues/1) | Closed |
| MAE-002 | [Remove default helipads; provide optional modules](https://github.com/caleadfooter/TF3/issues/2) | Closed |
| MAE-003 | [Correct uniform $5.4M module pricing](https://github.com/caleadfooter/TF3/issues/3) | Closed |
| MAE-004 | [Multi-runway construction and operational routing](https://github.com/caleadfooter/TF3/issues/4) | Closed |
| MAE-005 | [Modular placement, routing and textures](https://github.com/caleadfooter/TF3/issues/5) | Closed |
| MAE-006 | [Optional land reservation and perimeter fencing](https://github.com/caleadfooter/TF3/issues/6) | Closed |

The closed [Flight Test 002 tracker](https://github.com/caleadfooter/TF3/issues/13) and [DFT006 tracker](https://github.com/caleadfooter/TF3/issues/16) preserve their original build-specific records. Issue closure alone does not imply every historical objective became a shipped feature; consult each disposition and the published package description.

[Browse issues and report a bug](https://github.com/caleadfooter/TF3/issues) · [Current roadmap and open work](https://github.com/caleadfooter/TF3/issues?q=is%3Aissue%20is%3Aopen)

When reporting a problem, include the mod version, TF3 build, enabled dependencies, steps to reproduce, and whether it occurs in a duplicate save. Remove personal information from any shared logs.

## Source and engineering archives

Development source, testbeds, packaging and supporting documents are on the [Option C development branch](https://github.com/caleadfooter/TF3/tree/option-c-0.6.0).

- **[Official Operating Manual (mod.io Guide)](https://mod.io/g/transportfever3/r/maverick-lax-4-runway-overpass-airport-official-operating-manual)** — Pre-placement settings, 4-runway ATC setup, Large Street underpass, and World Way Bus & Tram station walkthrough
- [Source and development files](https://github.com/caleadfooter/TF3/tree/option-c-0.6.0)
- [Archived release packages and checksums](https://github.com/caleadfooter/TF3/tree/option-c-0.6.0/releases)
- [Development test matrix and limitations](https://github.com/caleadfooter/TF3/blob/option-c-0.6.0/TEST_MATRIX_AND_LIMITATIONS.md)
- [Build and package notes](https://github.com/caleadfooter/TF3/blob/option-c-0.6.0/BUILD_AND_PACKAGE.md)

Development snapshots retain their original tested/staged folder labels and historical notes. Use the version-specific QA record and mod.io listing to identify published functionality.

## Up Next — Research & Development

Following the v1.0.0 release, planned enhancements and future projects are tracked below. Develop one project at a time; implementation and validation are recorded in each issue.

| Priority | ID | Project | Scope |
| --- | --- | --- | --- |
| **P1** | R&D-008 | [Maverick Burger Distribution Center](https://github.com/caleadfooter/TF3/issues/15) | Regional restaurant supply hub with Workers, Tools and Machines boosters and branded multi-compartment delivery vehicles. |
| **P2** | R&D-002 | [Maverick Burger branded logistics fleet](https://github.com/caleadfooter/TF3/issues/8) | Branded delivery vehicles unlocked conditionally in catalog. |
| **P3** | R&D-001 | [Maverick Burger functional commercial building](https://github.com/caleadfooter/TF3/issues/7) | Functional aviation-themed restaurant with cargo demand and transportation access. |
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
| **[marangg](https://mod.io/g/transportfever3/u/marangg)** | [Cargo & Passenger Station Range](https://mod.io/g/transportfever3/m/2x-cargo-station-range#description) | Range expander mod utilized and adapted into MAE's built-in 1x–4x Station & Depot Range multiplier. |
| **[Urban Games](https://www.urbangames.com/)** | Transport Fever 3 | Game developer; base game, vanilla infrastructure and underlying modding framework. |
| **[Paradox Interactive](https://www.paradoxinteractive.com/)** | [Transport Fever 3](https://www.paradoxinteractive.com/media/press-releases/paradox-interactive/paradox-interactive-to-publish-urban-games-transport-fever-3-in-2026) | Game publisher. |

### Attribution and compatibility audit

- Maintain an attribution inventory for external code references, models, textures, scripts and dependencies. This acknowledgment list identifies upstream projects and research references; it is not a complete software bill of materials.
- Distinguish actual dependencies or reused assets from research references and mods installed for compatibility testing. Credit does not establish endorsement, collaboration, licensing permission or verified compatibility.
- For each release and update, verify original creator names, upstream links, applicable licenses and redistribution permissions, and include required notices in the packages and documentation.

Thank you to the creators who share their work and make the Transport Fever community possible.

## Project status & attribution

This public repository is the Maverick Engineering project front page, technical portfolio, engineering record and development roadmap. The v1.0.0 airport and adapter are distributed through the linked mod.io listings ([@maverick-mach10](https://mod.io/u/maverick-mach10)); development source and archived packages are available on the linked Option C branch.

Public source visibility does not itself grant an open-source license or permission to redistribute third-party material. Follow the applicable package, asset and upstream licensing terms.

Transport Fever 3 and any referenced third-party projects remain the property of their respective rights holders. Maverick Engineering is an independent community development project and is not affiliated with the game's developer or the operators of real-world airports. Third-party references are for compatibility or design inspiration; redistribution requires appropriate authorization.

---

**Maverick Engineering** · Darkstar Flight Test Program

*One project at a time. Nothing gets forgotten. Just a little bit more...*
