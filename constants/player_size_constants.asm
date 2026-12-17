; Player miniaturization scales.
;
; These are logical world scales. The renderer will use the scale to select
; the appropriate micro-world/camera treatment; it does not attempt to
; stretch Game Boy pixels in hardware.

DEF PLAYER_SIZE_NORMAL EQU 0
DEF PLAYER_SIZE_SHOE   EQU 1
DEF PLAYER_SIZE_RICE   EQU 2
DEF PLAYER_SIZE_SPECK  EQU 3
DEF NUM_PLAYER_SIZES   EQU 4

; Camera/world magnification factors used by the micro-world renderer.
; These are descriptive scale values, not LCD hardware zoom values.
DEF PLAYER_SIZE_CAMERA_NORMAL EQU 1
DEF PLAYER_SIZE_CAMERA_SHOE   EQU 2
DEF PLAYER_SIZE_CAMERA_RICE   EQU 10
DEF PLAYER_SIZE_CAMERA_SPECK  EQU 100
