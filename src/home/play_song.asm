ScriptPlaySong::
	call PlaySong
	ret

Func_3c87::
	push af
	call PauseSong
	pop af
	call PlaySong
	call WaitForSongToFinish
	call ResumeSong
	ret

; can be cut short with A or B
WaitForSongToFinish::
	call DoFrameIfLCDEnabled
	ldh a, [hKeysPressed]
	and PAD_A | PAD_B
	ret nz
	call AssertSongFinished
	or a
	jr nz, WaitForSongToFinish
	ret
