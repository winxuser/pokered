; First CGB colour-engine experiment.
; All colour values are RGB555 written directly in RGBDS assembly.
; This intentionally leaves the existing Pokemon/SGB palette tables untouched.
; A single background palette (slot 0) is loaded as the first milestone.
;
; Must be called with LCD disabled, before enabling the display.
; DMG hardware ignores the CGB palette registers.
InitCGBOverworldPalette::
	ld a, $80 ; BG palette index 0, auto-increment enabled
	ldh [rBCPS], a
	ld hl, CGBOverworldPalette0
	ld b, 8 ; four RGB555 colours, two bytes each
.loop
	ld a, [hli]
	ldh [rBCPD], a
	dec b
	jr nz, .loop
	ret

CGBOverworldPalette0:
	; White, pale grass, dark grass, near-black green.
	dw $7fff, $4f3f, $1a80, $0440
