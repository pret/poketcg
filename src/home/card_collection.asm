; the routines that work with the player's collection are in engine/card_ids.asm

; return, in hl, the total amount of cards owned anywhere, including duplicates
GetAmountOfCardsOwned::
	farcall _GetAmountOfCardsOwned
	ret

; return carry if the count in sCardCollection plus the count in each deck (sDeck*)
; of the card with id given in de is 0 (if card not owned).
; also return the count (total owned amount) in a.
GetCardCountInCollectionAndDecks::
	farcall _GetCardCountInCollectionAndDecks
	ret

; return carry if the count in sCardCollection of the card with id given in de is 0.
; also return the count (amount owned outside of decks) in a.
GetCardCountInCollection::
	farcall _GetCardCountInCollection
	ret

; creates a list at wTempCardCollection of every card the player owns and how many
CreateTempCardCollection::
	farcall _CreateTempCardCollection
	ret

; add card with id given in de to sCardCollection, provided that
; the player has less than MAX_AMOUNT_OF_CARD (99) of them
AddCardToCollection::
	farcall _AddCardToCollection
	ret

; remove a card with id given in de from sCardCollection (decrement its count if non-0)
RemoveCardFromCollection::
	farcall _RemoveCardFromCollection
	ret

; return the amount of different cards that the player has collected in de
; return NUM_CARDS in bc, minus 1 if SCEPTILE_LV64 or MEW_LV15 has not been collected (minus 2 if neither)
GetCardAlbumProgress::
	farcall _GetCardAlbumProgress
	ret

; return carry if the packed deck cards at hl (sDeck*Cards) are empty.
; assumes SRAM is enabled
IsPackedDeckEmpty::
	ld a, [hl]
	or a
	ret nz
	push hl
	push bc
	ld bc, DECK_SIZE ; high bits
	add hl, bc
	ld a, [hl]
	pop bc
	pop hl
	and 1 ; first card
	ret nz
	scf
	ret
