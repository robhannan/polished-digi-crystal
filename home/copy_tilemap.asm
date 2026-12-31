LoadTileMapToTempTileMap::
; Load wTilemap into wTempTileMap
	hlcoord 0, 0
	decoord 0, 0, wTempTileMap
	call _ContinueLoadTileMap
	farjp SaveNarrowTextCells

LoadTempTileMapToTileMap::
; Load wTempTileMap into wTilemap
	hlcoord 0, 0, wTempTileMap
	decoord 0, 0
	call _ContinueLoadTileMap
	farjp LoadNarrowTextCells

_ContinueLoadTileMap::
	ldh a, [rWBK]
	push af
	ld a, BANK(wTempTileMap)
	ldh [rWBK], a
	ld bc, wTilemapEnd - wTilemap
	rst CopyBytes
	pop af
	ldh [rWBK], a
	ret
