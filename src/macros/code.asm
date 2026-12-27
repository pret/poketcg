MACRO? lb ; r, hi, lo
	ld \1, (\2) << 8 + ((\3) & $ff)
ENDM

MACRO? ldtx
	IF _NARG == 2
		ld \1, \2_
	ELSE
		ld \1, \2_ \3
	ENDC
ENDM

MACRO? bank1call
	rst $18
	dw \1
ENDM

MACRO? farcall
	rst $28
	IF _NARG == 1
		db BANK(\1)
		dw \1
	ELSE
		db \1
		dw \2
	ENDC
ENDM

; runs SetEventValue with the next byte as the event, c as the new value
MACRO? set_event_value
	call SetStackEventValue
	db \1
ENDM

; runs ZeroOutEventValue with the next byte as the event
; functionally identical to set_event_zero but intended for single-bit events
MACRO? set_event_false
	call SetStackEventFalse
	db \1
ENDM

; runs ZeroOutEventValue with the next byte as the event
; functionally identical to set_event_false but intended for multi-bit events
MACRO? set_event_zero
	call SetStackEventZero
	db \1
ENDM

; runs MaxOutEventValue with the next byte as the event
MACRO? max_event_value
	call MaxStackEventValue
	db \1
ENDM

; runs GetEventValue with the next byte as the event. returns value in a
MACRO? get_event_value
	call GetStackEventValue
	db \1
ENDM

; the rst $38 handler is a single ret instruction
; probably used for testing purposes during development
MACRO? debug_nop
	rst $38
ENDM

; Returns to the pointer in bc instead of where the stack was.
MACRO? retbc
	push bc
	ret
ENDM

; loads into a register the GameBoy (DMG) palette given
; by the arguments as SHADE_* constants
MACRO? ldgbpal
	ld \1, (\2 << 0) | (\3 << 2) | (\4 << 4) | (\5 << 6)
ENDM

; compares de with \1 (usually a card ID). sets the same flags as cp would
MACRO? cp16
	ld a, d
	cp HIGH(\1)
	jr nz, :+
	ld a, e
	cp LOW(\1)
:
ENDM

; same as cp16 and also modifies a, but takes 3 bytes instead of 8. slower
MACRO? cp16_small
	rst $10
	dw \1
ENDM

; compares the 2-byte variable \1 with \2 (usually a card ID). only sets the z flag
MACRO? cp16_var
	ld a, [\1]
	cp LOW(\2)
	jr nz, :+
	ld a, [\1 + 1]
	cp HIGH(\2)
:
ENDM

; loads the 2-byte variable \1 in de
MACRO? ld_de_var
	ld a, [\1]
	ld e, a
	ld a, [\1 + 1]
	ld d, a
ENDM

; same as ld_de_var, but 2 bytes smaller. it uses hl instead of a
MACRO? ld_de_var_hl ; variable
	ld hl, \1
	ld e, [hl]
	inc hl
	ld d, [hl]
ENDM

; loads de in the 2-byte variable \1
MACRO? ld_var_de
	ld a, e
	ld [\1], a
	ld a, d
	ld [\1 + 1], a
ENDM

; copies the 2-byte variable \2 to the 2-byte variable \1
MACRO? ld_var_var
	ld a, [\2]
	ld [\1], a
	ld a, [\2 + 1]
	ld [\1 + 1], a
ENDM

; an entry in a list of effect commands, for a function in "Effect Functions 2"
; (engine/duel/effect_functions2.asm) instead of the main effect functions bank
MACRO? far_effect ; EFFECTCMDTYPE_* constant, function
	db \1
	dw \2 | $8000
ENDM

; same, for a function in "Effect Functions 3" (engine/duel/effect_functions3.asm)
MACRO? far_effect3 ; EFFECTCMDTYPE_* constant, function
	db \1
	dw (\2 & $3fff) | $8000
ENDM
