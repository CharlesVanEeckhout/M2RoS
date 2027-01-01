; Constants

def METASPRITE_END = $FF ; I recommend setting this to $80 (-128) if you plan on doing your own sprite editing

; Map related memory locations (fixed in each bank)
def map_screenPointers = $4000 ; $200 bytes
def map_scrollData     = $4200 ; $100 bytes
def map_doorIndexes    = $4300 ; $200 bytes - Also contains sprite priority bits per screen
; Note: Map data starts at $4500

; Scrolling Directions (bitfields and bit numbers)
def scrollDir_right = $10
def scrollDir_left  = $20
def scrollDir_up    = $40
def scrollDir_down  = $80
def scrollDirBit_right = 4
def scrollDirBit_left  = 5
def scrollDirBit_up    = 6
def scrollDirBit_down  = 7

; Samus physics constants
def samus_jumpArrayBaseOffset = $40
def samus_unmorphJumpTime = $10

; Samus position offsets
def samusOriginX_toCenter = $08 ; center is 8px to the right of origin
def samusOriginY_toCenter = $0a ; center is 10px down from origin
def samusOriginX_toLeft = samusOriginX_toCenter - $05
def samusOriginX_toRight = samusOriginX_toCenter + $04
def samusOriginY_toStand = samusOriginY_toCenter - $12
    def samusOriginY_toStandCheck = samusOriginY_toStand + $08
def samusOriginY_toCrouch = samusOriginY_toCenter - $08
    def samusOriginY_toCrouchBG = samusOriginY_toCenter - $0a
    def samusOriginY_toCrouchCheck = samusOriginY_toCrouch + $06
def samusOriginY_toNJump = samusOriginY_toCenter - $0a
    def samusOriginY_toNJumpBG = samusOriginY_toCenter - $06
def samusOriginY_toSpinJump = samusOriginY_toCenter - $02
    def samusOriginY_toSpinJumpBG = samusOriginY_toCenter - $00
def samusOriginY_toMorph = samusOriginY_toCenter + $06
def samusOriginY_toBottom = samusOriginY_toCenter + $12

def samusOriginX_toSpiderLeft = samusOriginX_toLeft - $01
def samusOriginX_toSpiderRight = samusOriginX_toRight + $01
def samusOriginX_toSpiderCenter = (samusOriginX_toSpiderLeft + samusOriginX_toSpiderRight) / 2

def samusOriginY_toSpiderTop = samusOriginY_toMorph - $02
def samusOriginY_toSpiderBottom = samusOriginY_toBottom + $00
def samusOriginY_toSpiderCenter = (samusOriginY_toSpiderTop + samusOriginY_toSpiderBottom) / 2

; coll

def collision_samusOneEnemy_enTop = -$11
def collision_samusOneEnemy_enBottom = -$04
def collision_samusOneEnemy_enLeft = -$05
def collision_samusOneEnemy_enRight = $05

; Samus' Gear constants
;  Bitfields
def itemMask_bomb   = %00000001 ; 01: Bombs
def itemMask_hiJump = %00000010 ; 02: Hi-jump
def itemMask_screw  = %00000100 ; 04: Screw attack
def itemMask_space  = %00001000 ; 08: Space jump
def itemMask_spring = %00010000 ; 10: Spring ball
def itemMask_spider = %00100000 ; 20: Spider ball
def itemMask_varia  = %01000000 ; 40: Varia suit
def itemMask_UNUSED = %10000000 ; 80: Unused
;  Bit Numbers
def itemBit_bomb   = 0
def itemBit_hiJump = 1
def itemBit_screw  = 2
def itemBit_space  = 3
def itemBit_spring = 4
def itemBit_spider = 5
def itemBit_varia  = 6
def itemBit_UNUSED = 7

; Collision block-type bit numbers
def blockType_water = 0 ;Water (also causes morph ball sound effect glitch)
def blockType_up    = 1 ;Half-solid floor (can jump through)
def blockType_down  = 2 ;Half-solid ceiling (can fall through)
def blockType_spike = 3 ;Spike
def blockType_acid  = 4 ;Acid
def blockType_shot  = 5 ;Shot block
def blockType_bomb  = 6 ;Bomb block
def blockType_save  = 7 ;Save pillar

; Samus' pose constants ($D020)
include "samus/samus_poseConstants.asm"

; samus weapon
def samusWeapon_normalBeam  = 0
def samusWeapon_iceBeam     = 1
def samusWeapon_waveBeam    = 2
def samusWeapon_spazer      = 3
def samusWeapon_plasmaBeam  = 4
def samusWeapon_bombBeam    = 7
def samusWeapon_missile     = 8
def samusWeapon_bomb        = 9
def samusWeapon_screwAttack = $10
def samusWeapon_touch       = $20
def samusWeapon_inactive    = $ff

; enemy constants
def enemySpawnFlag_00 = 0
def enemySpawnFlag_01 = 1
def enemySpawnFlag_02 = 2
def enemySpawnFlag_03 = 3
def enemySpawnFlag_04 = 4
def enemySpawnFlag_05 = 5
def enemySpawnFlag_06 = 6
def enemySpawnFlag_fe = $fe
def enemySpawnFlag_ff = $ff

; queen constants
def queenInRoom_bodyYTop = $67
def queenInRoom_bodyHeight = $37
def queenInRoom_headHeight = $26


; charmaps
PUSHC

NEWCHARMAP creditsText
CHARMAP "<END>", $F0
CHARMAP "\n", $F1
CHARMAP "-", $3D
CHARMAP ":", $FA

; Standard ASCII characters
CHARMAP " ", $FF
CHARMAP "A", $20
CHARMAP "B", $21
CHARMAP "C", $22
CHARMAP "D", $23
CHARMAP "E", $24
CHARMAP "F", $25
CHARMAP "G", $26
CHARMAP "H", $27
CHARMAP "I", $28
CHARMAP "J", $29
CHARMAP "K", $2A
CHARMAP "L", $2B
CHARMAP "M", $2C
CHARMAP "N", $2D
CHARMAP "O", $2E
CHARMAP "P", $2F
CHARMAP "Q", $30
CHARMAP "R", $31
CHARMAP "S", $32
CHARMAP "T", $33
CHARMAP "U", $34
CHARMAP "V", $35
CHARMAP "W", $36
CHARMAP "X", $37
CHARMAP "Y", $38
CHARMAP "Z", $39

POPC

