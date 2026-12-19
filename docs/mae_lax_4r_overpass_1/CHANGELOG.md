# Changelog - Maverick LAX 4-Runway Overpass Airport

Release notes for the airport mod. The same notes are entered against each uploaded file on mod.io under **Manage → Files**. See the [Operating Manual](operating-manual.md) for how everything works.

## v1.3

### New

- **Maverick LAX Theme Building landmark.** A new landmark under **Air buildings**: place a construction site, supply it with **400 Steel and 400 Sheet Metal** (through a cargo platform next to the site), and watch it grow through three construction stages to the finished Theme Building. On completion it makes aircraft whose closest town is the town it belongs to **15% quieter**. It unlocks at company rank 6 (one per game). See Section 8A of the manual.
- **Airport lights follow day and night:** runway edge lights, taxiway centreline lights, apron lamps and floodlight masts all switch on at dusk (17:00) and off by day (07:00). Every light type uses the same dusk-to-dawn window.
- **Finished Theme Building night lighting:** once complete, the building glows at night in purple and blue, with a magenta glow on the saucer and apex. It lights the arches and saucer only and throws no light pools on the ground.

### Fixed

- **Air Cargo Specialization integration repaired:** the cargo hook built into the airport was not attaching, so the specialization slots did not appear in **Configure**; it now does. Needs the Air Cargo Specialization mod enabled in the save.

### Known issues

- The Theme Building needs a cargo platform beside the construction site to receive Steel and Sheet Metal.
- The Theme Building uses plain solid-colour textures for now.

### Upgrading

- A placed Theme Building site keeps its stage and props. After updating, place a fresh site to see changes.
- If you subscribed to the earlier listing, subscribe to this page instead, because the original was archived.

## v1.2

### New and changed

- **Better turn-offs on the Oceanic layout.** On the outer landing runways, aircraft now roll out and turn off a little way past the point where they land, instead of turning round on the runway. The Standard layout stays mirrored, with the turn-off at the end of the runway. The two layouts differ on purpose; see Section 7 of the manual.
- **One taxiway junction per runway end.** The extra connectors just inside the runway pavement are gone, so arrivals can no longer turn off early at the threshold or backtrack along a runway. This fixes the known issue listed under v1.1.2.
- **Trees and bushes are cleared on placement** along the World Way band and the west end of the airport.
- **Depot-side taxiway link removed.** The inner taxiway link on the depot side at the west end is gone; the outer cross-field taxiway is kept.
- **Grass no longer shows through on aprons.** The apron concrete now takes priority over the surrounding grass.
- **Simpler settings.** The airport now has three settings: **Runway Direction** (`Oceanic` or `Standard`, chosen when you place a new airport), **Station & Depot Range** (`2x`, `4x` or `8x`, default `2x`, adjustable any time in **Configure**, also on the Helicopter Depot) and **Underpass Depth** (`-12 m`, `-14 m` or `-16 m`). World Way is always built and all four runways are always active.
- **Clearer text.** The in-game description, the mod.io listing and the manual explain the Oceanic and Standard layouts in plain language.

### Upgrading

- Back up your save first. Airports saved with an earlier version stored a different Station & Depot Range list (`1x` to `4x`): open **Configure** once and pick the range you want.

### Known issues

- Trees already standing inside the World Way infield are not cleared automatically. Use **Landscaping → Remove Vegetation** there.

## v1.1.2 (December 8, 2026)

### New

- **Maverick LAX Helicopter Depot** - a standalone construction under Air buildings with the vanilla heliport hangar (capacity 5, 800 m catchment), an H pad for launching and recalling helicopters, and an integrated Road Station for maintenance supply delivery. It fits inside the World Way horseshoe and snaps to a road. [Advanced Maintenance](https://mod.io/g/transportfever3/m/advanced-maintenance#description) (mod.io `6468560`) is recommended, not required.
- **Air Cargo Specialization built in.** [Air Cargo Specialization](https://mod.io/g/transportfever3/m/air-cargo-specialization) by **NewBread_** (`6526800`) is integrated directly into the airport mod when it is enabled - no separate adapter mod or load order is needed. Every active cargo class loads and unloads at 200%.
- **Custom 3D icons** for the Helicopter Depot.

### Changed

- **One approach-light module in Configure:** the vanilla Era B module before 1980 and the vanilla Era C module from 1980.
- **World Way Infield is always open,** with no setting, so the Helicopter Depot and infield buildings can be placed at any time.
- **Continuous perimeter fence, always on,** following both World Way curbs and the full west U-turn arc, with gates left open at World Way and the approach-light corridors.
- **Full-length parallel taxiways.** The midfield cross-taxiways were removed so no taxiway link crosses a runway mid-field.

### Fixed

- Overlapping West cross-field links and dangling connectors removed, so an existing save rebuilds with the same taxiway network as a fresh placement.
- Terminal and hangar slots beside street junctions no longer show red.
- The Helicopter Depot always builds in full.
- Missing base-game asset references (approach lights and runway surfaces) fixed, so no startup or placement resource warnings appear.

### Known issues

- Arrivals that touched down at the west threshold could turn off early instead of rolling on. Fixed in v1.2.

Earlier releases are listed in the mod.io file history.
