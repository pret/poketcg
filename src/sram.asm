SECTION "SRAM0", SRAM

s0a000:: ; a000
	ds $3

; what was the last option selected by the player
; for the printer contrast level (0 ~ 4)
sPrinterContrastLevel:: ; a003
	ds $1
s0a004:: ; a004
	ds $1

; keeps track of the number of times Card Pop!
; was done successfully within this save file
sTotalCardPopsDone:: ; a005
	ds $1

sTextSpeed:: ; a006
	ds $1

; store settings for animation enabled/disabled
; 0 means enabled, 1 means disabled
sAnimationsDisabled:: ; a007
	ds $1

s0a008:: ; a008
	ds $1
sSkipDelayAllowed:: ; a009
	ds $1
sReceivedLegendaryCards:: ; a00a
	ds $1
sUnusedSaveDataValidationByte:: ; a00b
	ds $1
; SAVE_DATA_VERSION, or something else if the save data has to be converted
; see ConvertOldSaveData
sSaveDataVersion:: ; a00c
	ds $1
	ds $3

sPlayerName:: ; a010
	ds NAME_BUFFER_LENGTH

; card and deck save data.
; it's backed up in the same addresses of SRAM2, like the decks in sBuiltDecks.
sCardAndDeckSaveData:: ; a020

; for each card ID, how many (0-127) the player owns
; CARD_NOT_OWNED ($80) indicates that the player has not yet seen the card
sCardCollection:: ; a020
	ds CARD_COLLECTION_SIZE

sSavedDecks:: ; a220
sSavedDeck1:: deck_struct sSavedDeck1
sSavedDeck2:: deck_struct sSavedDeck2
sSavedDeck3:: deck_struct sSavedDeck3
sSavedDeck4:: deck_struct sSavedDeck4
sSavedDeck5:: deck_struct sSavedDeck5
sSavedDeck6:: deck_struct sSavedDeck6
sSavedDeck7:: deck_struct sSavedDeck7
sSavedDeck8:: deck_struct sSavedDeck8
sSavedDeck9:: deck_struct sSavedDeck9
sSavedDeck10:: deck_struct sSavedDeck10
sSavedDeck11:: deck_struct sSavedDeck11
sSavedDeck12:: deck_struct sSavedDeck12
sSavedDeck13:: deck_struct sSavedDeck13
sSavedDeck14:: deck_struct sSavedDeck14
sSavedDeck15:: deck_struct sSavedDeck15
sSavedDeck16:: deck_struct sSavedDeck16
sSavedDeck17:: deck_struct sSavedDeck17
sSavedDeck18:: deck_struct sSavedDeck18
sSavedDeck19:: deck_struct sSavedDeck19
sSavedDeck20:: deck_struct sSavedDeck20
sSavedDeck21:: deck_struct sSavedDeck21
sSavedDeck22:: deck_struct sSavedDeck22
sSavedDeck23:: deck_struct sSavedDeck23
sSavedDeck24:: deck_struct sSavedDeck24
sSavedDeck25:: deck_struct sSavedDeck25
sSavedDeck26:: deck_struct sSavedDeck26
sSavedDeck27:: deck_struct sSavedDeck27
sSavedDeck28:: deck_struct sSavedDeck28
sSavedDeck29:: deck_struct sSavedDeck29
sSavedDeck30:: deck_struct sSavedDeck30
sSavedDeck31:: deck_struct sSavedDeck31
sSavedDeck32:: deck_struct sSavedDeck32
sSavedDeck33:: deck_struct sSavedDeck33
sSavedDeck34:: deck_struct sSavedDeck34
sSavedDeck35:: deck_struct sSavedDeck35
sSavedDeck36:: deck_struct sSavedDeck36
sSavedDeck37:: deck_struct sSavedDeck37
sSavedDeck38:: deck_struct sSavedDeck38
sSavedDeck39:: deck_struct sSavedDeck39
sSavedDeck40:: deck_struct sSavedDeck40
sSavedDeck41:: deck_struct sSavedDeck41
sSavedDeck42:: deck_struct sSavedDeck42
sSavedDeck43:: deck_struct sSavedDeck43
sSavedDeck44:: deck_struct sSavedDeck44
sSavedDeck45:: deck_struct sSavedDeck45
sSavedDeck46:: deck_struct sSavedDeck46
sSavedDeck47:: deck_struct sSavedDeck47
sSavedDeck48:: deck_struct sSavedDeck48
sSavedDeck49:: deck_struct sSavedDeck49
sSavedDeck50:: deck_struct sSavedDeck50
sSavedDeck51:: deck_struct sSavedDeck51
sSavedDeck52:: deck_struct sSavedDeck52
sSavedDeck53:: deck_struct sSavedDeck53
sSavedDeck54:: deck_struct sSavedDeck54
sSavedDeck55:: deck_struct sSavedDeck55
sSavedDeck56:: deck_struct sSavedDeck56
sSavedDeck57:: deck_struct sSavedDeck57
sSavedDeck58:: deck_struct sSavedDeck58
sSavedDeck59:: deck_struct sSavedDeck59
sSavedDeck60:: deck_struct sSavedDeck60

sCurrentlySelectedDeck:: ; b7b0
	ds $1

; keeps track of how many unnamed decks have been built
; this is the number that gets appended at the end of
; an unnamed deck (i.e. DECK XXX)
; max number is MAX_UNNAMED_DECK_NUM
sUnnamedDeckCounter:: ; b7b1
	ds $2

; whether player has had Promotional cards
; to decide whether to show the option
; in the Card Album PC menu
sHasPromotionalCards:: ; b7b3
	ds $1

; these are initialized to 1 when
; creating a new game but are never used
sb704:: ; b7b4
	ds $3
sCardAndDeckSaveDataEnd::

	ds $49

sGeneralSaveData::
sb800:: ; b800
	ds $2

sGeneralSaveDataByteCount:: ; b802
	ds $2

sGeneralSaveDataCheckSum:: ; b804
	ds $2

	ds $2
sGeneralSaveDataHeaderEnd::

sMedalCount:: ; b808
	ds $1

sCurOverworldMap:: ; b809
	ds $1

sPlayTimeCounter:: ; b80a
	ds $5

sOverworldMapSelection:: ; b80f
	ds $1

sTempMap:: ; b810
	ds $1

sTempPlayerXCoord:: ; b811
	ds $1

sTempPlayerYCoord:: ; b812
	ds $1

sTempPlayerDirection:: ; b813
	ds $1

sActiveGameEvent:: ; b814
	ds $1

sDuelResult:: ; b815
	ds $1

sNPCDuelist:: ; b816
	ds $1

sChallengeHallNPC:: ; b817
	ds $1

sb818:: ; b818
	ds $4

sOWMapEvents:: ; b81c
	ds NUM_MAP_EVENTS

sb827:: ; b827
	ds $1

sSelectedPauseMenuItem:: ; b828
	ds $1

sSelectedPCMenuItem:: ; b829
	ds $1

sConfigCursorYPos:: ; b82a
	ds $1

sSelectedGiftCenterMenuItem:: ; b82b
	ds $1

sPCPackSelection:: ; b82c
	ds $1

sPCPacks:: ; b82d
	ds NUM_PC_PACKS

sDefaultSong:: ; b83c
	ds $1

sDebugPauseAllowed:: ; b83d
	ds $1

sRonaldIsInMap:: ; b83e
	ds $1

sMastersBeatenList:: ; b83f
	ds $a

sNPCDuelistDirection:: ; b849
	ds $1

sMultichoiceTextboxResult_ChooseDeckToDuelAgainst:: ; b84a
	ds $1

sGiftCenterChoice:: ; b84b
	ds $1

sb84c:: ; b84c
	ds $f

sb85b:: ; b85b
	ds $10

sb86b:: ; b86b
	ds $10

sEventVars:: ; b87b
	ds $40

	ds $41

; number of different cards collected and to collect (see sBackupAlbumProgress)
sAlbumProgress:: ; b8fc
	ds $4
sGeneralSaveDataEnd::

; 0: normal duel
; 1: skip
; unused?
sDebugDuelMode:: ; b900
	ds $1

sChallengeMachineMagic:: ; b901
	ds $2

sChallengeMachineStart:: ; b903

sPlayerInChallengeMachine:: ; b903
	ds $1

sTotalChallengeMachineWins:: ; b904
	ds $2

sPresentConsecutiveWins:: ; b906
	ds $2

sPresentConsecutiveWinsBackup:: ; b908
	ds $2

sChallengeMachineOpponents:: ; b90a
	ds NUM_CHALLENGE_MACHINE_OPPONENTS

; 0: not dueled
; 1: won
; 2: lost
sChallengeMachineDuelResults:: ; b90f
	ds NUM_CHALLENGE_MACHINE_OPPONENTS

; the current opponent number, 0-4
sChallengeMachineOpponentNumber:: ; b914
	ds $1

sMaximumConsecutiveWins:: ; b915
	ds $2

sChallengeMachineRecordHolderName:: ; b917
	ds NAME_BUFFER_LENGTH

; TRUE if just set new consecutive win record
sConsecutiveWinRecordIncreased:: ; b927
	ds $1

sChallengeMachineEnd:: ; b928

; the decks that the player carries
sBuiltDecks:: ; b928
sDeck1:: deck_struct sDeck1 ; b928
sDeck2:: deck_struct sDeck2 ; b984
sDeck3:: deck_struct sDeck3 ; b9e0
sDeck4:: deck_struct sDeck4 ; ba3c
sBuiltDecksEnd:: ; ba98

	ds $68

; keeps track of last 16 player's names that
; this save file has done Card Pop! with
sCardPopNameList:: ; bb00
	ds CARDPOP_NAME_LIST_SIZE

; saved data of the current duel, including 4-byte header
; see SaveDuelDataToDE
sCurrentDuel:: ; bc00

; set to TRUE when saving duel data
sCurrentDuelValid:: ; bc00
	ds $1

sCurrentDuelChecksum:: ; bc01
	ds $2

sCurrentDuelType:: ; bc03
	ds $1

sCurrentDuelData:: ; bc04
	ds SAVE_DUEL_DATA_SIZE

SECTION "SRAM1", SRAM

UNION

; buffers used to temporary store gfx related data
; such as tiles or BG maps
sGfxBuffer0:: ; a000
	ds $400

sGfxBuffer1:: ; a400
	ds $400

sGfxBuffer2:: ; a800
	ds $400

sGfxBuffer3:: ; ac00
	ds $400

sGfxBuffer4:: ; b000
	ds $400

sGfxBuffer5:: ; b400
	ds $400

NEXTU

	ds $350

; buffer used to store the deck configuration
; from the Auto Deck Machines
; TryBuildDeckMachineDeck gets the pointers to either these decks
; or sSavedDecks from wMachineDeckPtrs. the difference is
; whether SRAM0 or SRAM1 are loaded
sAutoDecks::
sAutoDeck1::  deck_struct sAutoDeck1  ; a350
sAutoDeck2::  deck_struct sAutoDeck2  ; a3ac
sAutoDeck3::  deck_struct sAutoDeck3  ; a408
sAutoDeck4::  deck_struct sAutoDeck4  ; a464
sAutoDeck5::  deck_struct sAutoDeck5  ; a4c0

ENDU

SECTION "SRAM2", SRAM

	ds $1800

sBackupGeneralSaveData:: ; b800
	ds $bb

	ds $41

; word 1 = total number of cards collected
; word 2 = total number of cards to collect
;  (doesn't count Phantom cards unless they
;   have been collected already)
; same address as sAlbumProgress
sBackupAlbumProgress:: ; b8fc
	ds $4

	ds $300

; see sCurrentDuel
sBackupCurrentDuel:: ; bc00
	ds SAVE_DUEL_SIZE

SECTION "SRAM3", SRAM

; temp buffers for duel snapshot data
; see SaveDuelStateToSRAM
sDuelBuffer0:: ; a000
	ds $400

sDuelBuffer1:: ; a400
	ds $400

sDuelBuffer2:: ; a800
	ds $400

sDuelBuffer3:: ; ac00
	ds $400

; copy of wSpriteAnimBuffer, wSpriteVRAMBuffer and wSpriteVRAMBufferSize
; see Func_12ba7
sSpriteAnimBufferBackup:: ; b000
	ds $100 + $40 + $1
