include <../../../../dependencies/dduxx:scadUnitConversionLib:v1.0.0/scad/lib/conversion.scad>
include <../../../lib/faceplate/faceplate.scad>

BLANK_PANEL_RACK_TYPE = "NINETEEN_INCH"; // [NINETEEN_INCH, TEN_INCH]
BLANK_PANEL_SECTION = "LEFT"; // [LEFT, MIDDLE, RIGHT]
BLANK_PANEL_VENTED = false;
BLANK_PANEL_RACK_UNITS = 1;

module __Customizer_Limit__ () {}

$fn = 100;

BLANK_PANEL_SECTIONS = BLANK_PANEL_RACK_TYPE == "NINETEEN_INCH" ? 3 : 2;
BLANK_PANEL_SECTION_WIDTH = BLANK_PANEL_RACK_TYPE == "NINETEEN_INCH" ?
    NINETEEN_INCH_STANDARD_WIDTH / BLANK_PANEL_SECTIONS :
    TEN_INCH_STANDARD_WIDTH / BLANK_PANEL_SECTIONS;

BLANK_PANEL_SKIP_HOLES = [ for (i = [1 : (BLANK_PANEL_RACK_UNITS * 3) - 2]) i ];


if (BLANK_PANEL_VENTED) {
    vented_faceplate(
        rack_units = BLANK_PANEL_RACK_UNITS,
        width = BLANK_PANEL_SECTION_WIDTH,
        thickness = FACEPLATE__PLATE_THICKNESS,
        rad = FACEPLATE__FILLET_RAD,
        skip_holes = BLANK_PANEL_SKIP_HOLES,
        holes_on_left = BLANK_PANEL_SECTION == "LEFT",
        holes_on_right = BLANK_PANEL_SECTION == "RIGHT",
        fillet_left = BLANK_PANEL_SECTION == "LEFT",
        fillet_right = BLANK_PANEL_SECTION == "RIGHT",
        join_support_left = BLANK_PANEL_SECTION != "LEFT",
        join_support_right = BLANK_PANEL_SECTION != "RIGHT",
        countersink_rad = 0
    );
} else {
    faceplate(
        rack_units = BLANK_PANEL_RACK_UNITS,
        width = BLANK_PANEL_SECTION_WIDTH,
        thickness = FACEPLATE__PLATE_THICKNESS,
        rad = FACEPLATE__FILLET_RAD,
        skip_holes = BLANK_PANEL_SKIP_HOLES,
        holes_on_left = BLANK_PANEL_SECTION == "LEFT",
        holes_on_right = BLANK_PANEL_SECTION == "RIGHT",
        fillet_left = BLANK_PANEL_SECTION == "LEFT",
        fillet_right = BLANK_PANEL_SECTION == "RIGHT",
        join_support_left = BLANK_PANEL_SECTION != "LEFT",
        join_support_right = BLANK_PANEL_SECTION != "RIGHT",
        countersink_rad = 0
    );
}
