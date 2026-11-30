# openRack

A collection of OpenSCAD assemblies and libraries for 3D-printing rack-mountable
homelab accessories. Supports both 19-inch and 10-inch racks.

## Assemblies

This project contains a set of assemblies that are automatically built and packaged on releases by
default. However, many of the assemblies do support the OpenSCAD customizer if you need to make
something that is not built by default. To use the customizer you must first make sure you have
pulled the dependencies using `buildscad` (See the "build" section below). Once you have the
dependencies pulled you can go to any file in the `scad/assemblies` folder and change the customizer
settings to your liking.

Can't find something you need? feel free to put up a PR with a new library or assembly to support
what you want or submit an "issue". If it is something I can easily make I might be willing to
tackle it myself.

### Rack Studs

- `scad/assemblies/rack_studs/bracket.scad`
    - tool-less rack stud bracket for square-hole racks.
        - no customizer parameters.
- `scad/assemblies/rack_studs/nut.scad`
    - knurled nut for the rack stud bracket.
        - no customizer parameters.

### HDD

- `scad/assemblies/hdd/sled.scad`
    - 3.5" hard drive sled, with an optional 2.5" adapter.
        - `SLED_TYPE`: selects the sled. options are `default` (3.5" drive) or `2_5_adapter` (2.5"
        drive in a 3.5" sled).
        - `HAS_LABEL`: whether to include a front label plate.

### Pi

- `scad/assemblies/pi/pi_sled.scad`
    - rack sled for a Raspberry Pi style SBCs.
        - `PI_TYPE`: the Raspberry Pi model. currently supports `pi_4` or `pi_0`.
        - `HAS_VENTS`: whether to add vent slots to the sled front panel.
        - `HAS_KEYSTONE_LEFT`: whether to add a keystone bay on the left of the front panel.
        - `HAS_KEYSTONE_RIGHT`: whether to add a keystone bay on the right of the front panel.
- `scad/assemblies/faceplate/pi/pi_rack.scad`
    - 1 RU panel that accepts a pi sled.
        - `PI_PANEL_RACK_TYPE`: rack form factor. options are `NINETEEN_INCH` or `TEN_INCH`.
        - `PI_PANEL_SECTION`: panel section. options are `LEFT`, `MIDDLE`, or `RIGHT` (`MIDDLE` is
        only for 19" racks).

### Faceplate

- `scad/assemblies/faceplate/jbod/jbod.scad`
    - JBOD enclosure faceplate for 3.5" drive sleds.
        - `JBOD_RACK_TYPE`: rack form factor. options are `NINETEEN_INCH` or `TEN_INCH`.
        - `JBOD_SECTION`: panel section: `LEFT`, `MIDDLE`, or `RIGHT` (`MIDDLE` only for 19").
- `scad/assemblies/faceplate/join_key.scad`
    - key that joins two faceplate sections together. designed to accept a M4 nut.
        - no customizer parameters.
- `scad/assemblies/faceplate/slot_mount/slot_mount.scad`
    - slotted faceplate for mounting accessories with M4 hardware.
        - `SLOT_MOUNT_RACK_TYPE`: rack form factor. options are `NINETEEN_INCH` or `TEN_INCH`.
        - `SLOT_MOUNT_SECTION`: panel section. options are `LEFT`, `MIDDLE`, or `RIGHT`.
- `scad/assemblies/faceplate/patch_panel/patch_panel.scad`
    - keystone jack patch panel for network/AV keystones.
        - `PATCH_PANEL_RACK_TYPE`: rack form factor. options are `NINETEEN_INCH` or `TEN_INCH`.
        - `PATCH_PANEL_SECTION`: panel section. options are `LEFT`, `MIDDLE`, or `RIGHT`.
- `scad/assemblies/faceplate/fan/fan_panel.scad`
    - ventilated faceplate for rack cooling fans.
        - `FAN_PANEL_RACK_TYPE`: rack form factor. options are `NINETEEN_INCH` or `TEN_INCH`.
        - `FAN_PANEL_SECTION`: panel section. options are `LEFT`, `MIDDLE`, or `RIGHT`.
        - `FANS_PER_SECTION`: number of fans across the panel section (default 3).
        - `FAN_PANEL_RACK_UNITS`: panel height in rack units (default 1).
        - `FAN_SIZE_MM`: fan size in mm (default 40).
        - `FAN_HOLE_SPACING`: fan mounting-hole spacing in mm (default 32).
- `scad/assemblies/faceplate/blank/blank.scad`
    - solid or vented blank filler panel.
        - `BLANK_PANEL_RACK_TYPE`: rack form factor. options are `NINETEEN_INCH` or `TEN_INCH`.
        - `BLANK_PANEL_SECTION`: panel section. options are `LEFT`, `MIDDLE`, or `RIGHT`.
        - `BLANK_PANEL_VENTED`: whether the blank panel is vented (default false).
        - `BLANK_PANEL_RACK_UNITS`: panel height in rack units (default 1).

### Rack Ears

- `scad/assemblies/faceplate/rack_ears/dlink_dgs_1024d_ears.scad`
    - rack ears for a D-Link DGS-1024D switch, with an optional pi sled mount.
        - `EAR_TYPE`: which ear to generate. options are `LEFT` or `RIGHT`.
        - `PI_SLED`: where the pi sled mount attaches. options are `NONE` (no pi sled), `LEFT`, or
        `RIGHT`.

### Power

- `scad/assemblies/power/retention_nut.scad`
    - threaded nut for securing a power bar to a slot faceplate. uses an M4 nut
        - no customizer parameters.

### Cable Management

- `scad/assemblies/cable_management/velcro_mount.scad`
    - mount for velcro straps used in cable management. can be mounted to the slot mount or directly
    to the rack
        - no customizer parameters.
- `scad/assemblies/cable_management/circle_comb.scad`
    - cable comb for routing and organizing cables.
        - `HAS_SLOT_MOUNT`: whether to include a slot-mount attachment (default false).

## Libraries

Reusable modules, functions, and constants live in `scad/lib/` and are available
for use in assemblies or your own projects.

| Library | Path | Description |
|---|---|---|
| **Faceplate** | `scad/lib/faceplate/` | Base faceplate generators, rack ear, and vented faceplate support |
| **Fan** | `scad/lib/fan.scad` | Fan cutout (`fan_negative`) and mounting hole (`fan_mounting_holes`) modules; constants for 40mm and 120mm fans |
| **Fasteners** | `scad/lib/fasteners/` | Parametric screws, nuts, and threaded rod modules |
| **HDD** | `scad/lib/hdd/` | Drive sled geometry and mount point modules |
| **Keystone** | `scad/lib/keystone/` | Keystone jack cutout and cluster layout modules |
| **Pi** | `scad/lib/pi/` | Raspberry Pi sled builders and board dimensions (`pi_0`, `pi_4`) |
| **Rack Units** | `scad/lib/rack_units.scad` | Constants for 19-inch and 10-inch rack dimensions |
| **Utils** | `scad/lib/utils/` | Utility modules (`ellipse.scad`, `list.scad`) |

## Dependencies

This project requires two external OpenSCAD libraries, declared in `deps.json`:

| Dependency | URL | Version |
|---|---|---|
| **BOSL2** | [BelfrySCAD/BOSL2](https://github.com/BelfrySCAD/BOSL2) | v2.0.741 |
| **scadUnitConversionLib** | [dduxx/scadUnitConversionLib](https://github.com/dduxx/scadUnitConversionLib) | v1.0.0 |

These are automatically resolved by buildscad at build time.

## Build

This project uses [buildscad](https://github.com/dduxx/buildscad) to compile
`.scad` sources into STL, PNG, and 3MF outputs.

```bash
buildscad build
```

Requires an OpenSCAD binary (`openscad-nightly` by default).

Pre-built artifacts (STL, PNG, 3MF) are published with each
[GitHub Release](https://github.com/dduxx/openRack/releases).

## CI / CD

CI/CD is driven by the shared reusable workflows in
[`dduxx/buildscad-workflows`](https://github.com/dduxx/buildscad-workflows).
This repository provides thin wrappers that invoke them with
`openscad: openscad-nightly`.

- **CI** (`.github/workflows/ci.yml`) — Builds each assembly category
  (`rack_studs`, `hdd`, `faceplate`, `power`, `cable_management`) in its own
  job on every pull request to validate changes before merging. Builds are
  filtered per category and not archived.
- **Release** (`.github/workflows/release.yml`) — On merge to `main`, the
  workflow auto-determines the next semantic version from conventional commit
  messages (`feat:` → minor, `fix:`/`perf:` → patch, `BREAKING CHANGE` → major),
  bumps `buildscad.properties`, tags the release, builds all artifacts, and
  publishes a GitHub Release with a separate zip of STL/PNG/3MF outputs for
  each assembly category (e.g. `faceplate_v0.3.1.zip`). If no version-affecting
  commit is present since the last tag, the release is skipped.

## Contributions

Contributions are welcome. When contributing a new library, part, or assembly you should follow
these general design principals and patterns:

1. **Reusable libraries** (modules, functions, constants that other parts may
   depend on) go in `scad/lib/`.
2. **Finished assemblies** (or parametric part generators) go in
   `scad/assemblies/`.
3. Any new assembly must include corresponding entries in the
   `BUILDSCAD_ASSEMBLIES` section of `buildscad.properties` so it gets built. If it is meant to be
   a general customizer you should include a `buildscad.properties` entry with some sane defaults.
4. Open a PR with your changes.
5. Any PRs that include geometry changes to existing parts or completely new parts should generally
   include a screenshot of the rendered part and a picture of the print to confirm it actually
   fits/works.
6. Things should be designed to support 3d printing. This does not mean it needs to be "supportless"
   but parts should be designed so they can print without excessive supports and they should be
   relatively easy to remove.
7. AI use is permitted, however YOU are responsible for the code it produces. You must fully
   understand the code and geometries produced and why they work the way they do. There will be no
   tolerance for language like "my agent decided to do this, I don't know why". If you put up the PR
   you should be fully capable of explaining it, what it does, and why.

Feel free to fork this repo, use the libraries in your own projects, and share
your assemblies on sites like Thingiverse, Printables, or MakerWorld. Linking
back to this repository in your post descriptions is appreciated (though not
required) since it helps others discover the project.
