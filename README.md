# ✈️ MAVERICK ENGINEERING
### Transport Fever 3 | Infrastructure & Logistics Development

![Maverick Airport Engineering concept cover: an international airport at blue hour with passenger terminals, runways and ground transport](assets/readme/maverick-airport-engineering-cover.webp)

*Maverick Airport Engineering — approved concept artwork.*

**Build the foundation. Expand with purpose. Keep the network moving.**

![Development](https://img.shields.io/badge/Development-Experimental-315b83)
![Prototype](https://img.shields.io/badge/Prototype-0.4-orange)
![Release](https://img.shields.io/badge/Public%20release-Not%20yet%20available-lightgrey)

---

## Our mission

Maverick Engineering develops modular transportation infrastructure and logistics systems for Transport Fever 3. Our goal is to give players the flexibility to begin with a modest facility and expand it into a major transportation hub as demand grows.

We prioritize functional infrastructure, balanced economics, realistic operations, and compatibility with the game's underlying mechanics.

## Active development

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

## Darkstar flight test program

**Latest test cycle: Prototype 0.4 | Darkstar Flight Test 004**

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

The tracker records all 42 functional test cases, individual results, supporting findings and links to the engineering defects. Consult the live tracker for current status; pending tests are not verified functionality.

### Active engineering register

| ID | Engineering issue |
| --- | --- |
| MAE-001 | [Expander compatibility](https://github.com/caleadfooter/TF3/issues/1) |
| MAE-002 | [Remove default helipads; provide optional modules](https://github.com/caleadfooter/TF3/issues/2) |
| MAE-003 | [Correct uniform $5.4M module pricing](https://github.com/caleadfooter/TF3/issues/3) |
| MAE-004 | [Runway construction and integrated dual-airport architecture](https://github.com/caleadfooter/TF3/issues/4) |
| MAE-005 | [Validate modular placement, routing and textures](https://github.com/caleadfooter/TF3/issues/5) |
| MAE-006 | [Airport perimeter fencing and functional land reservation](https://github.com/caleadfooter/TF3/issues/6) |

[View the live engineering issue register](https://github.com/caleadfooter/TF3/issues)

## Up Next — Research & Development

Future projects are documented here so ideas are preserved without interrupting active engineering. These are deferred until the core airport and heliport framework is validated and the next project is authorized.

| ID | Project | Scope |
| --- | --- | --- |
| R&D-001 | [Maverick Burger](https://github.com/caleadfooter/TF3/issues/7) | Functional aviation-themed restaurant with cargo demand and transportation access. |
| R&D-002 | [Maverick Burger branded logistics fleet](https://github.com/caleadfooter/TF3/issues/8) | Branded delivery vehicles unlocked only after the restaurant is placed in the current save. |
| R&D-003 | [JFK-inspired airport](https://github.com/caleadfooter/TF3/issues/9) | TWA Flight Center-inspired architecture and Solari split-flap displays. |
| R&D-004 | [Intermodal logistics hub](https://github.com/caleadfooter/TF3/issues/10) | Southern California Logistics-inspired integration of airport and freight rail operations. |
| R&D-005 | [Automated pipeline logistics](https://github.com/caleadfooter/TF3/issues/11) | Investigate automation of legitimate pipeline delivery mechanics. |
| R&D-006 | [Operating manual](https://github.com/caleadfooter/TF3/issues/12) | Verified user instructions, construction procedures and troubleshooting. |
| R&D-007 | [Custom transportation subsidies](https://github.com/caleadfooter/TF3/issues/14) | Objective-based transportation incentives, including a proposed Mach 10 Burger contract. |
| R&D-008 | [Maverick Burger Distribution Center](https://github.com/caleadfooter/TF3/issues/15) | Regional restaurant supply hub with Workers, Tools and Machines boosters and branded multi-compartment delivery vehicles. |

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
| **[NewBread_](https://mod.io/g/transportfever3/u/modiouseraeerux)** | [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) (mod.io ID 6526800) | Upstream cargo specialization integration for Maverick Air Cargo Adapter; operational compatibility is still being validated. |
| **[QQxiaoshui-2](https://mod.io/g/transportfever3/u/qqxiaoshui-2)** | [QQ's large Airports](https://mod.io/g/transportfever3/m/qqs-large-airports#description) (mod.io ID 6446502); [QQ's new Terminals](https://mod.io/g/transportfever3/m/qqs-new-terminals#description) (mod.io ID 6466183) | Airport construction and modular terminal research references; not declared runtime dependencies. |
| **[SylvesterSezer](https://mod.io/g/transportfever3/u/sylvestersezer)** | [Road&Rail Station Expander](https://mod.io/g/transportfever3/m/road-station-expander-available-in-14-languages) (mod.io ID 6450506) | Compatibility target for station expansion; airport integration remains an open engineering issue. |
| **[Urban Games](https://www.urbangames.com/)** | Transport Fever 3 | Game developer; base game, vanilla infrastructure and underlying modding framework. |
| **[Paradox Interactive](https://www.paradoxinteractive.com/)** | [Transport Fever 3](https://www.paradoxinteractive.com/media/press-releases/paradox-interactive/paradox-interactive-to-publish-urban-games-transport-fever-3-in-2026) | Game publisher. |

### Attribution and compatibility audit

- The local development workspace will be audited for every external code reference, model, texture, script and required dependency. This acknowledgment list is preliminary, not a complete software bill of materials.
- Distinguish actual dependencies or reused assets from research references and mods installed for compatibility testing. Credit does not establish endorsement, collaboration, licensing permission or verified compatibility.
- Before any public release, verify the original creator names, upstream links, applicable licenses and redistribution permissions, and include required notices in the packages and documentation.

Thank you to the creators who share their work and make the Transport Fever community possible.

## Project status & attribution

This public repository serves as the Maverick Engineering technical portfolio and development record. It showcases project planning, concept artwork, engineering requirements, issue tracking, quality assurance and the development roadmap.

Experimental source code and game files are maintained separately from this public portfolio. Public visibility does not constitute an open-source software release. Features described as objectives are not promises of engine support or completed functionality. Public software distribution, installation packages and licensing terms have not yet been established.

Transport Fever 3 and any referenced third-party projects remain the property of their respective rights holders. Maverick Engineering is an independent community development project and is not affiliated with the game's developer or the operators of real-world airports. Third-party references are for compatibility or design inspiration; redistribution requires appropriate authorization.

---

**Maverick Engineering** · Darkstar Flight Test Program

*One project at a time. Nothing gets forgotten. Just a little bit more...*
