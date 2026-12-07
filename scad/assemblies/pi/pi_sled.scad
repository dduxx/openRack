include <../../lib/pi/pi_4.scad>
include <../../lib/pi/pi_0.scad>

PI_TYPE = "pi_4"; // [pi_4, pi_0]

HAS_VENTS = true;
WING_TYPE_LEFT = "DEFAULT"; // ["KEYSTONE", "PASSTHROUGH", "DEFAULT"]
WING_TYPE_RIGHT = "DEFAULT"; // ["KEYSTONE", "PASSTHROUGH", "DEFAULT"]

module __Customizer_Limit__ () {}

$fn = 100;

if (PI_TYPE == "pi_4") {
    pi_4_sled(
        wing_type_left = WING_TYPE_LEFT,
        wing_type_right = WING_TYPE_RIGHT,
        has_vents = HAS_VENTS
    );
} else if (PI_TYPE == "pi_0") {
    pi_0_sled(
        has_vents = HAS_VENTS,
        wing_type_left = WING_TYPE_LEFT,
        wing_type_right = WING_TYPE_RIGHT,
    );
}
