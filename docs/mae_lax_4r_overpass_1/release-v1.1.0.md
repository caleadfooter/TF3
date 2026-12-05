# Maverick LAX Airport v1.1.0

Status: prepared for mod.io upload. This page does not confirm mod.io publication.

## Changes
- Self-contained sand-beige concrete apron, World Way plaza and west approach-pad textures; runway medians remain grass.
- Updated isometric construction icons.
- World Way Infield: Clear Trees (default) or Buildable. Clear Trees adds a central collider; select Buildable when standalone transit stations or buildings occupy the infield.
- Station & Depot Range and World Way Infield are available after placement in Configure; their definitions now exist in both construction and metaconstruction files.
- Updated operating manual, direct upstream links, cargo-icon workaround and catchment guidance.

## Release identity
- Internal mod ID: `mae_lax_4r_overpass_1` (unchanged).
- Public version: 1.1.0; manifest revision: 2.
- Airport dependencies: none.
- Adapter: unchanged; requires this airport plus Air Cargo Specialization by NewBread_.
- Source baseline: private development branch `lax/apron-paving`, commit `bc44b432dc3577758c3fa801b133412066dfb28d`.
- Release-only changes: revision/version fields and descriptions updated to describe configurable infield.
- All 14 source files verified against branch Git blob hashes before these metadata changes. Installed text line endings were normalized; missing catalog metadata image restored from the branch.

## Verification and limits
- Offline Lua balance/namespace validator: PASS. ZIP integrity: PASS.
- UI parameter keys, values, defaults and modifiable flags cross-checked against current source.
- Rebuilt PDF: 5 pages, 12 link annotations, 5 unique web destinations; no Google search redirects.
- HUD-free 1920 × 1080 in-game screenshot located and included on PDF cover.
- Earlier live four-runway and save/reload evidence remains in [Issue #17](https://github.com/caleadfooter/TF3/issues/17).
- New range/infield controls were reported visible in the supplied conversation. On December 5, the user additionally confirmed the range slider works in-game. A complete new v1.1.0 operational/save-reload regression has not been independently run here.
- Dimmed specialization icons still allowed placement in the reported layout; actual cargo transfers must be verified separately.
- Roughly 1,150 × 1,150 m is planning guidance, not a certified maximum developed envelope for every attached module. Source terrain face with World Way enabled: X −560..540 m, Y −424..424 m; road ramp centerlines extend to Y ±560 m. Additional facilities and road widths require clearance.

## Publication
1. In the existing airport mod.io listing (ID 6571407), upload `Maverick_LAX_4_Runway_Overpass_Airport_v1.1.0.zip` as version 1.1.0. Keep the existing listing and internal ID.
2. Use the changelog above and update the description to explain Clear Trees / Buildable and live Configure controls. Do not claim the island is always collider-free.
3. Replace the existing mod.io operating-manual guide with the [current manual](operating-manual.md), and provide the [PDF](Maverick_LAX_4R_Operating_Manual.pdf).
4. Add the HUD-free in-game screenshot. The screenshot is an actual game image; concept art remains labelled as concept art.
5. Verify the public version, downloaded archive hash, manual links and existing-save behavior. Then update publication status and Issue #19.

## Package SHA-256
```text
4755a26bdb005fd84a1e6683272df1d188859a00d8b0a7ea4a5a6be841975da6  Maverick_LAX_4_Runway_Overpass_Airport_v1.1.0.zip
58d78d6a7d171ad719bd98ab536d106876d13d6e80d922ed37e5360c1e5f6c28  Maverick_LAX_4R_Operating_Manual.pdf
```

## Rollback
Keep the previously published v1.0.0 archive and a duplicate pre-update save. If a regression occurs, select the prior package through the existing mod.io listing or restore it through the normal staging workflow. Do not overwrite vanilla files, create duplicate enabled copies or remove the airport mod from a save containing its constructions. No live game installation was changed during this preparation.

## mod.io changelog — ready to paste

### Version 1.1.0
- Added self-contained, all-climate sand-beige concrete paving for terminal aprons, the World Way plaza and west approach pads; runway medians remain grass.
- Refreshed airport construction icons.
- Added World Way Infield options: Clear Trees (default) clears vegetation on placement; Buildable opens the central plaza for standalone transit facilities and landmarks.
- Enabled post-placement Station & Depot Range adjustment (1x–4x) through Configure, alongside World Way Infield. Range adjustment confirmed working in-game by the user.
- Updated the official operating manual with current settings, cargo guidance, troubleshooting and a printable PDF link.
- Preserved the airport's internal mod ID and dependency-free core. The optional Air Cargo Adapter still requires Air Cargo Specialization by NewBread_.

Clear Trees may cause a placement collision over existing infield buildings; select Buildable for those layouts. Existing-save or west-edge vegetation may require Landscaping → Remove Vegetation.
