; Player miniaturization state and scale helpers.

InitializePlayerSize::
; New games begin at normal size. The Size command is available immediately.
	xor a
	ld [wPlayerSize], a
	call UpdatePlayerSizeCameraScale
	call InitializeScaleWorldContext
	ret

; Kept as a compatibility entry point for the existing CrystalSmol
; InitializeWorld call site. It now initializes the feature instead of
; silently forcing a particular scale.
InitializePlayerSizeFromWorld::
	jp InitializePlayerSize

SetPlayerSize::
; Input: A = PLAYER_SIZE_*.
; Clamps invalid values to normal size.
	cp NUM_PLAYER_SIZES
	jr c, .valid
	xor a
.valid
	ld [wPlayerSize], a
	call UpdatePlayerSizeCameraScale
	ret

GetPlayerSize::
	ld a, [wPlayerSize]
	ret

GetPlayerSizeCameraScale::
; Returns the logical magnification factor in A.
	ld a, [wPlayerSize]
	and a
	jr z, .normal
	cp PLAYER_SIZE_RICE
	jr z, .rice
	jr c, .shoe
	ld a, PLAYER_SIZE_CAMERA_SPECK
	ret
.shoe
	ld a, PLAYER_SIZE_CAMERA_SHOE
	ret
.rice
	ld a, PLAYER_SIZE_CAMERA_RICE
	ret
.normal
	ld a, PLAYER_SIZE_CAMERA_NORMAL
	ret

UpdatePlayerSizeCameraScale::
	call GetPlayerSizeCameraScale
	ld [wPlayerSizeCameraScale], a
	ret

CyclePlayerSize::
	ld a, [wPlayerSize]
	inc a
	cp NUM_PLAYER_SIZES
	jr c, .set
	xor a
.set
	call SetPlayerSize
	ret
