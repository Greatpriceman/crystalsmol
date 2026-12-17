; Scale-world context and renderer dispatch.
;
; Crystal cannot scale the LCD framebuffer. Instead, small-scale play uses
; dedicated micro-world maps and a scale-specific viewport.

DEF PLAYER_SCALE_WORLD_NONE EQU $ff

InitializeScaleWorldContext::
	ld a, PLAYER_SCALE_WORLD_NONE
	ld [wScaleWorldNPC], a
	xor a
	ld [wScaleWorldActive], a
	ld [wScaleWorldReturnMapGroup], a
	ld [wScaleWorldReturnMapNumber], a
	ret

GetPlayerSizeRenderMode::
	ld a, [wPlayerSize]
	ret

IsScaleWorldActive::
	ld a, [wScaleWorldActive]
	and a
	ret

LoadScaleAwareOverworldTilemap::
	call GetPlayerSizeRenderMode
	and a
	jr z, .normal
	jp LoadOverworldTilemap
.normal
	jp LoadOverworldTilemap

; A = NPC id, B = destination map group, C = destination map number.
BeginScaleWorld::
	ld [wScaleWorldNPC], a
	ld a, [wMapGroup]
	ld [wScaleWorldReturnMapGroup], a
	ld a, [wMapNumber]
	ld [wScaleWorldReturnMapNumber], a
	ld a, 1
	ld [wScaleWorldActive], a
	ld a, c
	ld [wMapNumber], a
	ld a, b
	ld [wMapGroup], a
	ret

EndScaleWorld::
	ld a, [wScaleWorldReturnMapGroup]
	ld [wMapGroup], a
	ld a, [wScaleWorldReturnMapNumber]
	ld [wMapNumber], a
	xor a
	ld [wScaleWorldActive], a
	ld a, PLAYER_SCALE_WORLD_NONE
	ld [wScaleWorldNPC], a
	ret
