; Copyright Imagine Software, Konami 1986, 2027 ArcadeGeek LTD.
; Label naming is loosely based on Action_ActionName_SubAction e.g.
; Print_HighScore_Loop.

> $4000 @org=$4000
> $4000 @rom
> $4000 @writer=:linking.YieArKungFuAsmWriter
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#SPRITE(id)#MAP($id)||#R(#PEEK($AEE1+$id*$02)+#PEEK($AEE2+$id*$02)*$0100)|$2B:#R$BCD9(standing)|$2C:#R$BCD9(walking)|$2D:#R$BCD9(first attack)|$2E:#R$BCD9(second attack)|$2F:#R$BCD9(third attack)|$30:#R$BCD9(crouching)|$31:#R$BCD9(high weapon)|$32:#R$BCD9(middle weapon)|$33:#R$BCD9(low weapon)|$34:#R$BCD9(defeated)|$35:#R$BCD9(weapon ready)||)

b $4000 Loading Screen
D $4000 #UDGTABLE
. { =h Yie Ar Kung Fu 2 Loading Screen. }
. { #SCR$02(loading) }
. UDGTABLE#
@ $4000 label=Loading
E $4000 View the equivalent data in;
. #LIST
. { #YAKF$4000 }
. { #YAKFOTHER$4000 }
. LIST#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00
  $5B00,$01B6

g $5CB6 Table: Sprite Positions
@ $5CB6 label=Table_SpritePositions
D $5CB6 The state of each of the #N$10 sprites. The first few are always used
. for the same thing: the second is the noodles, the third is the player, the
. fourth is the opponent and the sixth is the weapon. During a walk, the small
. enemies use the four from the fifth onwards. The lower numbers are drawn in
. front of the higher ones. The redraw state is only used by #R$CAD9, and is
. #N$40 while the sprite is part of the area being redrawn, or #N$80 when it is
. finished.
N $5CB6 Sprite #N$01.
B $5CB6,$02,$01 Current and previous sprite ID.
B $5CB8,$04,$02 Current and previous position.
B $5CBC,$04,$02 Current and previous width, then height.
W $5CC0,$04,$02 Pointers to the graphics and the saved background.
B $5CC4,$02,$01 Redraw state.
N $5CC6 Sprite #N$02.
B $5CC6,$02,$01 Current and previous sprite ID.
B $5CC8,$04,$02 Current and previous position.
B $5CCC,$04,$02 Current and previous width, then height.
W $5CD0,$04,$02 Pointers to the graphics and the saved background.
B $5CD4,$02,$01 Redraw state.
N $5CD6 Sprite #N$03.
B $5CD6,$02,$01 Current and previous sprite ID.
B $5CD8,$04,$02 Current and previous position.
B $5CDC,$04,$02 Current and previous width, then height.
W $5CE0,$04,$02 Pointers to the graphics and the saved background.
B $5CE4,$02,$01 Redraw state.
N $5CE6 Sprite #N$04.
B $5CE6,$02,$01 Current and previous sprite ID.
B $5CE8,$04,$02 Current and previous position.
B $5CEC,$04,$02 Current and previous width, then height.
W $5CF0,$04,$02 Pointers to the graphics and the saved background.
B $5CF4,$02,$01 Redraw state.
N $5CF6 Sprite #N$05.
B $5CF6,$02,$01 Current and previous sprite ID.
B $5CF8,$04,$02 Current and previous position.
B $5CFC,$04,$02 Current and previous width, then height.
W $5D00,$04,$02 Pointers to the graphics and the saved background.
B $5D04,$02,$01 Redraw state.
N $5D06 Sprite #N$06.
B $5D06,$02,$01 Current and previous sprite ID.
B $5D08,$04,$02 Current and previous position.
B $5D0C,$04,$02 Current and previous width, then height.
W $5D10,$04,$02 Pointers to the graphics and the saved background.
B $5D14,$02,$01 Redraw state.
N $5D16 Sprite #N$07.
B $5D16,$02,$01 Current and previous sprite ID.
B $5D18,$04,$02 Current and previous position.
B $5D1C,$04,$02 Current and previous width, then height.
W $5D20,$04,$02 Pointers to the graphics and the saved background.
B $5D24,$02,$01 Redraw state.
N $5D26 Sprite #N$08.
B $5D26,$02,$01 Current and previous sprite ID.
B $5D28,$04,$02 Current and previous position.
B $5D2C,$04,$02 Current and previous width, then height.
W $5D30,$04,$02 Pointers to the graphics and the saved background.
B $5D34,$02,$01 Redraw state.
N $5D36 Sprite #N$09.
B $5D36,$02,$01 Current and previous sprite ID.
B $5D38,$04,$02 Current and previous position.
B $5D3C,$04,$02 Current and previous width, then height.
W $5D40,$04,$02 Pointers to the graphics and the saved background.
B $5D44,$02,$01 Redraw state.
N $5D46 Sprite #N$0A.
B $5D46,$02,$01 Current and previous sprite ID.
B $5D48,$04,$02 Current and previous position.
B $5D4C,$04,$02 Current and previous width, then height.
W $5D50,$04,$02 Pointers to the graphics and the saved background.
B $5D54,$02,$01 Redraw state.
N $5D56 Sprite #N$0B.
B $5D56,$02,$01 Current and previous sprite ID.
B $5D58,$04,$02 Current and previous position.
B $5D5C,$04,$02 Current and previous width, then height.
W $5D60,$04,$02 Pointers to the graphics and the saved background.
B $5D64,$02,$01 Redraw state.
N $5D66 Sprite #N$0C.
B $5D66,$02,$01 Current and previous sprite ID.
B $5D68,$04,$02 Current and previous position.
B $5D6C,$04,$02 Current and previous width, then height.
W $5D70,$04,$02 Pointers to the graphics and the saved background.
B $5D74,$02,$01 Redraw state.
N $5D76 Sprite #N$0D.
B $5D76,$02,$01 Current and previous sprite ID.
B $5D78,$04,$02 Current and previous position.
B $5D7C,$04,$02 Current and previous width, then height.
W $5D80,$04,$02 Pointers to the graphics and the saved background.
B $5D84,$02,$01 Redraw state.
N $5D86 Sprite #N$0E.
B $5D86,$02,$01 Current and previous sprite ID.
B $5D88,$04,$02 Current and previous position.
B $5D8C,$04,$02 Current and previous width, then height.
W $5D90,$04,$02 Pointers to the graphics and the saved background.
B $5D94,$02,$01 Redraw state.
N $5D96 Sprite #N$0F.
B $5D96,$02,$01 Current and previous sprite ID.
B $5D98,$04,$02 Current and previous position.
B $5D9C,$04,$02 Current and previous width, then height.
W $5DA0,$04,$02 Pointers to the graphics and the saved background.
B $5DA4,$02,$01 Redraw state.
N $5DA6 Sprite #N$10.
B $5DA6,$02,$01 Current and previous sprite ID.
B $5DA8,$04,$02 Current and previous position.
B $5DAC,$04,$02 Current and previous width, then height.
W $5DB0,$04,$02 Pointers to the graphics and the saved background.
B $5DB4,$02,$01 Redraw state.

u $5DB6
  $5DB6,$0A

b $5DC0 Graphics: Cave Backdrop
@ $5DC0 label=Graphics_CaveBackdrop
D $5DC0 The compressed backdrop for the fights against Po-Chin and Wen-Hu.
N $5DC0 #PUSHS #POKES$4000,$00,$1B00;$DB06,$03;$DB07,$02#SIM(start=$D2D4,stop=$D2D7,sp=$FF00)#SCR$02,$00,$06,$20,$11(cave)#POPS
  $5DC0,$0559,$10 Pixels.
  $6319,$01
@ $631A label=Graphics_CaveBackdrop_Attributes
  $631A,$0100,$20 Attributes.

b $641A Graphics: Cliffs Backdrop
@ $641A label=Graphics_CliffsBackdrop
D $641A The compressed backdrop for the walks which lead to Po-Chin and Wen-Hu.
N $641A #PUSHS #POKES$4000,$00,$1B00;$DB06,$00;$DB07,$02#SIM(start=$D2D4,stop=$D2D7,sp=$FF00)#SCR$02,$00,$06,$20,$11(cliffs)#POPS
  $641A,$0282,$10 Pixels.
  $669C,$23,$10
@ $66BF label=Graphics_CliffsBackdrop_Attributes
  $66BF,$0100,$20 Attributes.

b $67BF Graphics: Mountains Backdrop
@ $67BF label=Graphics_MountainsBackdrop
D $67BF The compressed backdrop for the walks which lead to Yen-Pei and
. Lan-Fang.
N $67BF #PUSHS #POKES$4000,$00,$1B00;$DB06,$00;$DB07,$00#SIM(start=$D2D4,stop=$D2D7,sp=$FF00)#SCR$02,$00,$06,$20,$08(mountains)#POPS
  $67BF,$0230,$10 Pixels.
  $69EF,$01
@ $69F0 label=Graphics_MountainsBackdrop_Attributes
  $69F0,$0100,$20 Attributes.
  $6AF0,$01

b $6AF1 Graphics: Night Bridge Backdrop
@ $6AF1 label=Graphics_NightBridgeBackdrop
D $6AF1 The compressed backdrop for the fights against Han-Chen and Li-Jen.
N $6AF1 #PUSHS #POKES$4000,$00,$1B00;$DB06,$03;$DB07,$06#SIM(start=$D2D4,stop=$D2D7,sp=$FF00)#SCR$02,$00,$06,$20,$08(night-bridge)#POPS
  $6AF1,$0266,$10 Pixels.
  $6D57,$01
@ $6D58 label=Graphics_NightBridgeBackdrop_Attributes
  $6D58,$0100,$20 Attributes.

b $6E58 Graphics: Pier Backdrop
@ $6E58 label=Graphics_PierBackdrop
D $6E58 The compressed backdrop for the fights against Yen-Pei and Lan-Fang.
N $6E58 #PUSHS #POKES$4000,$00,$1B00;$DB06,$03;$DB07,$00#SIM(start=$D2D4,stop=$D2D7,sp=$FF00)#SCR$02,$00,$06,$20,$08(pier)#POPS
  $6E58,$04DE,$10 Pixels.
  $7336,$01
@ $7337 label=Graphics_PierBackdrop_Attributes
  $7337,$0100,$20 Attributes.

b $7437 Graphics: Throne Room Backdrop
@ $7437 label=Graphics_ThroneRoomBackdrop
D $7437 The compressed backdrop for the fights against Wei-Chin and Mei-Ling.
N $7437 #PUSHS #POKES$4000,$00,$1B00;$DB06,$03;$DB07,$04#SIM(start=$D2D4,stop=$D2D7,sp=$FF00)#SCR$02,$00,$06,$20,$08(throne-room)#POPS
  $7437,$06A8,$10 Pixels.
  $7ADF,$01
@ $7AE0 label=Graphics_ThroneRoomBackdrop_Attributes
  $7AE0,$0100,$20 Attributes.
  $7BE0,$01

b $7BE1 Graphics: Windows Backdrop
@ $7BE1 label=Graphics_WindowsBackdrop
D $7BE1 The compressed backdrop for the walks which lead to Wei-Chin and
. Mei-Ling.
N $7BE1 #PUSHS #POKES$4000,$00,$1B00;$DB06,$00;$DB07,$04#SIM(start=$D2D4,stop=$D2D7,sp=$FF00)#SCR$02,$00,$06,$20,$08(windows)#POPS
  $7BE1,$048A,$10 Pixels.
  $806B,$01
@ $806C label=Graphics_WindowsBackdrop_Attributes
  $806C,$0100,$20 Attributes.

b $816C Graphics: Night Harbour Backdrop
@ $816C label=Graphics_NightHarbourBackdrop
D $816C The compressed backdrop for the walks which lead to Han-Chen and Li-Jen.
N $816C #PUSHS #POKES$4000,$00,$1B00;$DB06,$00;$DB07,$06#SIM(start=$D2D4,stop=$D2D7,sp=$FF00)#SCR$02,$00,$06,$20,$08(night-harbour)#POPS
  $816C,$01A0,$10 Pixels.
  $830C,$01
@ $830D label=Graphics_NightHarbourBackdrop_Attributes
  $830D,$0100,$20 Attributes.

u $840D
  $840D,$C3

b $84D0 Graphics: Lee-Young
@ $84D0 label=Graphics_LeeYoung
D $84D0 The player's graphics. #R$CA3B flips all of these in place to turn the
. player around, apart from the two defeated frames.
N $84D0 Standing.
  $84D0,$01 Width in bytes.
  $84D1,$01 Height in pixels.
  $84D2,$81,$03
. #UDGARRAY$03,$47,,$03($84D2-$854C-$01-$18){,,$30,$56}(lee-young-1)
N $8553 Walking.
@ $8553 label=Graphics_LeeYoung_Walking
  $8553,$01 Width in bytes.
  $8554,$01 Height in pixels.
  $8555,$81,$03
. #UDGARRAY$03,$47,,$03($8555-$85CF-$01-$18){,,$30,$56}(lee-young-2)
N $85D6 Punching.
@ $85D6 label=Graphics_LeeYoung_Punching
  $85D6,$01 Width in bytes.
  $85D7,$01 Height in pixels.
  $85D8,$A8,$04
. #UDGARRAY$04,$47,,$04($85D8-$867B-$01-$20){,,$40,$54}(lee-young-punch)
N $8680 Crouching.
@ $8680 label=Graphics_LeeYoung_Crouching
  $8680,$01 Width in bytes.
  $8681,$01 Height in pixels.
  $8682,$51,$03
. #UDGARRAY$03,$47,,$03($8682-$86CC-$01-$18){,,$30,$36}(lee-young-crouch)
N $86D3 Low kick.
@ $86D3 label=Graphics_LeeYoung_LowKick
  $86D3,$01 Width in bytes.
  $86D4,$01 Height in pixels.
  $86D5,$AC,$04
. #UDGARRAY$04,$47,,$04($86D5-$8778-$01-$20){,,$40,$56}(lee-young-low-kick)
N $8781 High kick.
@ $8781 label=Graphics_LeeYoung_HighKick
  $8781,$01 Width in bytes.
  $8782,$01 Height in pixels.
  $8783,$AC,$04
. #UDGARRAY$04,$47,,$04($8783-$8826-$01-$20){,,$40,$56}(lee-young-high-kick)
N $882F Flying kick.
@ $882F label=Graphics_LeeYoung_FlyingKick
  $882F,$01 Width in bytes.
  $8830,$01 Height in pixels.
  $8831,$84,$04
. #UDGARRAY$04,$47,,$04($8831-$88B4-$01-$20){,,$40,$42}(lee-young-flying-kick)
N $88B5 Defeated, frame #N$01.
@ $88B5 label=Graphics_LeeYoung_Defeated_FirstFrame
  $88B5,$01 Width in bytes.
  $88B6,$01 Height in pixels.
  $88B7,$54,$04
. #UDGARRAY$04,$47,,$04($88B7-$88FA-$01-$20){,,$40,$2A}(lee-young-defeated-1)
N $890B Defeated, frame #N$02.
@ $890B label=Graphics_LeeYoung_Defeated_SecondFrame
  $890B,$01 Width in bytes.
  $890C,$01 Height in pixels.
  $890D,$54,$04
. #UDGARRAY$04,$47,,$04($890D-$8950-$01-$20){,,$40,$2A}(lee-young-defeated-2)

b $8961 Graphics: Fan
@ $8961 label=Graphics_Fan
D $8961 The weapon of Lan-Fang, which spins as it moves. There are four frames
. for each direction.
E $8961 View the equivalent data in;
. #LIST
. { #YAKF$7BE0 }
. { #YAKFOTHER$DF4B@bank7 }
. LIST#
  $8961,$01 Width in bytes.
  $8962,$01 Height in pixels.
  $8963,$1E,$02 #UDGARRAY$02,$47,,$02($8963-$8974-$01-$10){,,$20,$1E}(fan-1)
@ $8981 label=Graphics_Fan_Right_SecondFrame
  $8981,$01 Width in bytes.
  $8982,$01 Height in pixels.
  $8983,$0A,$02 #UDGARRAY$02,$47,,$02($8983-$8984-$01){,,$20,$0A}(fan-2)
@ $898D label=Graphics_Fan_Right_ThirdFrame
  $898D,$01 Width in bytes.
  $898E,$01 Height in pixels.
  $898F,$0A,$02 #UDGARRAY$02,$47,,$02($898F-$8990-$01){,,$20,$0A}(fan-3)
@ $8999 label=Graphics_Fan_Right_FourthFrame
  $8999,$01 Width in bytes.
  $899A,$01 Height in pixels.
  $899B,$20,$02 #UDGARRAY$02,$47,,$02($899B-$89AC-$01-$10)(fan-4)
@ $89BB label=Graphics_Fan_Left_FirstFrame
  $89BB,$01 Width in bytes.
  $89BC,$01 Height in pixels.
  $89BD,$20,$02 #UDGARRAY$02,$47,,$02($89BD-$89CE-$01-$10)(fan-5)
@ $89DD label=Graphics_Fan_Left_SecondFrame
  $89DD,$01 Width in bytes.
  $89DE,$01 Height in pixels.
  $89DF,$0A,$02 #UDGARRAY$02,$47,,$02($89DF-$89E0-$01){,,$20,$0A}(fan-6)
@ $89E9 label=Graphics_Fan_Left_ThirdFrame
  $89E9,$01 Width in bytes.
  $89EA,$01 Height in pixels.
  $89EB,$0A,$02 #UDGARRAY$02,$47,,$02($89EB-$89EC-$01){,,$20,$0A}(fan-7)
@ $89F5 label=Graphics_Fan_Left_FourthFrame
  $89F5,$01 Width in bytes.
  $89F6,$01 Height in pixels.
  $89F7,$20,$02 #UDGARRAY$02,$47,,$02($89F7-$8A08-$01-$10)(fan-8)

b $8A17 Graphics: Breath
@ $8A17 label=Graphics_Breath
D $8A17 The weapon of Po-Chin, with one frame for each direction. It stuns the
. player instead of taking any energy.
  $8A17,$01 Width in bytes.
  $8A18,$01 Height in pixels.
  $8A19,$18,$02 #UDGARRAY$02,$47,,$02($8A19-$8A2A-$01-$10){,,$20,$18}(breath-1)
@ $8A31 label=Graphics_Breath_Left
  $8A31,$01 Width in bytes.
  $8A32,$01 Height in pixels.
  $8A33,$18,$02 #UDGARRAY$02,$47,,$02($8A33-$8A44-$01-$10){,,$20,$18}(breath-2)

b $8A4B Graphics: Boomerang
@ $8A4B label=Graphics_Boomerang
D $8A4B The weapon of Wei-Chin. The same four frames are used for both
. directions.
  $8A4B,$01 Width in bytes.
  $8A4C,$01 Height in pixels.
  $8A4D,$0A,$02 #UDGARRAY$02,$47,,$02($8A4D-$8A4E-$01){,,$20,$0A}(boomerang-1)
@ $8A57 label=Graphics_Boomerang_SecondFrame
  $8A57,$01 Width in bytes.
  $8A58,$01 Height in pixels.
  $8A59,$08,$01 #UDGARRAY$01,$47,,$01($8A59)(boomerang-2)
@ $8A61 label=Graphics_Boomerang_ThirdFrame
  $8A61,$01 Width in bytes.
  $8A62,$01 Height in pixels.
  $8A63,$0A,$02 #UDGARRAY$02,$47,,$02($8A63-$8A64-$01){,,$20,$0A}(boomerang-3)
@ $8A6D label=Graphics_Boomerang_FourthFrame
  $8A6D,$01 Width in bytes.
  $8A6E,$01 Height in pixels.
  $8A6F,$07,$01 #UDGARRAY$01,$47,,$01($8A6F){,,$10,$0E}(boomerang-4)

b $8A76 Graphics: Mask
@ $8A76 label=Graphics_Mask
D $8A76 The weapon of Wen-Hu, which is hidden on every other move so that it
. flickers.
  $8A76,$01 Width in bytes.
  $8A77,$01 Height in pixels.
  $8A78,$0F,$01 #UDGARRAY$01,$47,,$01($8A78-$8A80-$08){,,$10,$1E}(mask)

b $8A87 Graphics: Knife
@ $8A87 label=Graphics_Knife
D $8A87 The weapon of Mei-Ling, with one frame for each direction.
  $8A87,$01 Width in bytes.
  $8A88,$01 Height in pixels.
  $8A89,$0C,$02 #UDGARRAY$02,$47,,$02($8A89-$8A8A-$01){,,$20,$0C}(knife-1)
@ $8A95 label=Graphics_Knife_Left
  $8A95,$01 Width in bytes.
  $8A96,$01 Height in pixels.
  $8A97,$0C,$02 #UDGARRAY$02,$47,,$02($8A97-$8A98-$01){,,$20,$0C}(knife-2)

b $8AA3 Graphics: Bomb
@ $8AA3 label=Graphics_Bomb
D $8AA3 The weapon of Han-Chen, which changes to #R$8AFF when it lands.
  $8AA3,$01 Width in bytes.
  $8AA4,$01 Height in pixels.
  $8AA5,$10,$01 #UDGARRAY$01,$47,,$01($8AA5-$8AAD-$08)(bomb)

b $8AB5 Graphics: Lightning
@ $8AB5 label=Graphics_Lightning
D $8AB5 The weapon of Li-Jen, with one frame for each side of the screen that it
. can come from.
  $8AB5,$01 Width in bytes.
  $8AB6,$01 Height in pixels.
  $8AB7,$0B,$01 #UDGARRAY$01,$47,,$01($8AB7-$8ABF-$08){,,$10,$16}(lightning-1)
@ $8AC2 label=Graphics_Lightning_FromRight
  $8AC2,$01 Width in bytes.
  $8AC3,$01 Height in pixels.
  $8AC4,$0B,$01 #UDGARRAY$01,$47,,$01($8AC4-$8ACC-$08){,,$10,$16}(lightning-2)

b $8ACF Graphics: Small Enemy Impacts
@ $8ACF label=Graphics_SmallEnemyImpacts
D $8ACF Shown for a moment during the walks, in place of a small enemy which has
. hit the player or been hit by them.
N $8ACF The small enemy has hit the player.
  $8ACF,$01 Width in bytes.
  $8AD0,$01 Height in pixels.
  $8AD1,$16,$02 #UDGARRAY$02,$47,,$02($8AD1-$8AE2-$01-$10){,,$20,$16}(impact-1)
N $8AE7 The player has hit the small enemy.
@ $8AE7 label=Graphics_SmallEnemyImpacts_EnemyHit
  $8AE7,$01 Width in bytes.
  $8AE8,$01 Height in pixels.
  $8AE9,$16,$02 #UDGARRAY$02,$47,,$02($8AE9-$8AFA-$01-$10){,,$20,$16}(impact-2)

b $8AFF Graphics: Explosion
@ $8AFF label=Graphics_Explosion
D $8AFF Shown when the bomb at #R$8AA3 lands.
  $8AFF,$01 Width in bytes.
  $8B00,$01 Height in pixels.
  $8B01,$1E,$02 #UDGARRAY$02,$47,,$02($8B01-$8B12-$01-$10){,,$20,$1E}(explosion)

b $8B1F Graphics: Noodles
@ $8B1F label=Graphics_Noodles
D $8B1F Moved by #R$AF93. The opponent can't hurt the player for a while after
. they have collected these.
  $8B1F,$01 Width in bytes.
  $8B20,$01 Height in pixels.
  $8B21,$1E,$02 #UDGARRAY$02,$47,,$02($8B21-$8B32-$01-$10){,,$20,$1E}(noodles)

b $8B3F Graphics: Small Shapes
@ $8B3F label=Graphics_SmallShapes
D $8B3F These are sprites #N$22 and #N($23), but nothing uses either of them.
  $8B3F,$01 Width in bytes.
  $8B40,$01 Height in pixels.
  $8B41,$09,$01 #UDGARRAY$01,$47,,$01($8B41-$8B49-$08){,,$10,$12}(small-shape-1)
@ $8B4A label=Graphics_SmallShapes_SecondShape
  $8B4A,$01 Width in bytes.
  $8B4B,$01 Height in pixels.
  $8B4C,$0A,$01 #UDGARRAY$01,$47,,$01($8B4C-$8B54-$08){,,$10,$14}(small-shape-2)

b $8B56 Graphics: Small Enemies
@ $8B56 label=Graphics_SmallEnemies
D $8B56 The small enemies which appear during the walks. The last four frames
. are for the ones which roll along.
  $8B56,$01 Width in bytes.
  $8B57,$01 Height in pixels.
  $8B58,$22,$02
. #UDGARRAY$02,$47,,$02($8B58-$8B79-$01-$10){,,$20,$22}(small-enemy-1)
@ $8B7A label=Graphics_SmallEnemies_Left
  $8B7A,$01 Width in bytes.
  $8B7B,$01 Height in pixels.
  $8B7C,$22,$02
. #UDGARRAY$02,$47,,$02($8B7C-$8B9D-$01-$10){,,$20,$22}(small-enemy-2)
@ $8B9E label=Graphics_SmallEnemies_RollingRight_FirstFrame
  $8B9E,$01 Width in bytes.
  $8B9F,$01 Height in pixels.
  $8BA0,$20,$02 #UDGARRAY$02,$47,,$02($8BA0-$8BB1-$01-$10)(small-enemy-3)
@ $8BC0 label=Graphics_SmallEnemies_RollingRight_SecondFrame
  $8BC0,$01 Width in bytes.
  $8BC1,$01 Height in pixels.
  $8BC2,$20,$02 #UDGARRAY$02,$47,,$02($8BC2-$8BD3-$01-$10)(small-enemy-4)
@ $8BE2 label=Graphics_SmallEnemies_RollingLeft_FirstFrame
  $8BE2,$01 Width in bytes.
  $8BE3,$01 Height in pixels.
  $8BE4,$20,$02 #UDGARRAY$02,$47,,$02($8BE4-$8BF5-$01-$10)(small-enemy-5)
@ $8C04 label=Graphics_SmallEnemies_RollingLeft_SecondFrame
  $8C04,$01 Width in bytes.
  $8C05,$01 Height in pixels.
  $8C06,$20,$02 #UDGARRAY$02,$47,,$02($8C06-$8C17-$01-$10)(small-enemy-6)

b $8C26 Graphics: Li-Jen
@ $8C26 label=Graphics_LiJen
D $8C26 The graphics for the eighth opponent, whose weapon is at #R$8AB5.
N $8C26 Standing and walking.
  $8C26,$01 Width in bytes.
  $8C27,$01 Height in pixels.
  $8C28,$78,$03 #UDGARRAY$03,$47,,$03($8C28-$8C8A-$01-$18)(li-jen-1)
N $8CA0 All of the attacks, crouching, all of the weapons and getting the
. weapon ready.
@ $8CA0 label=Graphics_LiJen_Attack
  $8CA0,$01 Width in bytes.
  $8CA1,$01 Height in pixels.
  $8CA2,$A0,$04 #UDGARRAY$04,$47,,$04($8CA2-$8D25-$01-$20)(li-jen-2)
N $8D42 Defeated.
@ $8D42 label=Graphics_LiJen_Defeated
  $8D42,$01 Width in bytes.
  $8D43,$01 Height in pixels.
  $8D44,$2D,$03 #UDGARRAY$03,$47,,$03($8D44-$8D5E-$01-$18){,,$30,$1E}(li-jen-3)

b $8D71 Graphics: Han-Chen
@ $8D71 label=Graphics_HanChen
D $8D71 The graphics for the seventh opponent, whose weapon is at #R$8AA3.
N $8D71 Standing.
  $8D71,$01 Width in bytes.
  $8D72,$01 Height in pixels.
  $8D73,$AC,$04
. #UDGARRAY$04,$47,,$04($8D73-$8E16-$01-$20){,,$40,$56}(han-chen-1)
N $8E1F Walking.
@ $8E1F label=Graphics_HanChen_Walking
  $8E1F,$01 Width in bytes.
  $8E20,$01 Height in pixels.
  $8E21,$AC,$04
. #UDGARRAY$04,$47,,$04($8E21-$8EC4-$01-$20){,,$40,$56}(han-chen-2)
N $8ECD Getting the weapon ready.
@ $8ECD label=Graphics_HanChen_WeaponReady
  $8ECD,$01 Width in bytes.
  $8ECE,$01 Height in pixels.
  $8ECF,$81,$03
. #UDGARRAY$03,$47,,$03($8ECF-$8F49-$01-$18){,,$30,$56}(han-chen-3)
N $8F50 All of the weapons.
@ $8F50 label=Graphics_HanChen_Weapon
  $8F50,$01 Width in bytes.
  $8F51,$01 Height in pixels.
  $8F52,$AC,$04
. #UDGARRAY$04,$47,,$04($8F52-$8FF5-$01-$20){,,$40,$56}(han-chen-4)
N $8FFE Third attack and crouching.
@ $8FFE label=Graphics_HanChen_ThirdAttack
  $8FFE,$01 Width in bytes.
  $8FFF,$01 Height in pixels.
  $9000,$91,$05
. #UDGARRAY$05,$47,,$05($9000-$907C-$01-$28){,,$50,$3A}(han-chen-5)
N $9091 Second attack.
@ $9091 label=Graphics_HanChen_SecondAttack
  $9091,$01 Width in bytes.
  $9092,$01 Height in pixels.
  $9093,$AC,$04
. #UDGARRAY$04,$47,,$04($9093-$9136-$01-$20){,,$40,$56}(han-chen-6)
N $913F First attack.
@ $913F label=Graphics_HanChen_FirstAttack
  $913F,$01 Width in bytes.
  $9140,$01 Height in pixels.
  $9141,$D7,$05
. #UDGARRAY$05,$47,,$05($9141-$920D-$01-$28){,,$50,$56}(han-chen-7)
N $9218 Defeated.
@ $9218 label=Graphics_HanChen_Defeated
  $9218,$01 Width in bytes.
  $9219,$01 Height in pixels.
  $921A,$4C,$04
. #UDGARRAY$04,$47,,$04($921A-$925D-$01-$20){,,$40,$26}(han-chen-8)

b $9266 Graphics: Wen-Hu
@ $9266 label=Graphics_WenHu
D $9266 The graphics for the fourth opponent, whose weapon is at #R$8A76.
N $9266 Standing.
  $9266,$01 Width in bytes.
  $9267,$01 Height in pixels.
  $9268,$A4,$04 #UDGARRAY$04,$47,,$04($9268-$930B-$01-$20){,,$40,$52}(wen-hu-1)
N $930C Walking.
@ $930C label=Graphics_WenHu_Walking
  $930C,$01 Width in bytes.
  $930D,$01 Height in pixels.
  $930E,$A4,$04 #UDGARRAY$04,$47,,$04($930E-$93B1-$01-$20){,,$40,$52}(wen-hu-2)
N $93B2 Getting the weapon ready.
@ $93B2 label=Graphics_WenHu_WeaponReady
  $93B2,$01 Width in bytes.
  $93B3,$01 Height in pixels.
  $93B4,$7B,$03 #UDGARRAY$03,$47,,$03($93B4-$942E-$01-$18){,,$30,$52}(wen-hu-3)
N $942F All of the weapons.
@ $942F label=Graphics_WenHu_Weapon
  $942F,$01 Width in bytes.
  $9430,$01 Height in pixels.
  $9431,$A4,$04 #UDGARRAY$04,$47,,$04($9431-$94D4-$01-$20){,,$40,$52}(wen-hu-4)
N $94D5 Second attack.
@ $94D5 label=Graphics_WenHu_SecondAttack
  $94D5,$01 Width in bytes.
  $94D6,$01 Height in pixels.
  $94D7,$7B,$03 #UDGARRAY$03,$47,,$03($94D7-$9551-$01-$18){,,$30,$52}(wen-hu-5)
N $9552 Third attack and crouching.
@ $9552 label=Graphics_WenHu_ThirdAttack
  $9552,$01 Width in bytes.
  $9553,$01 Height in pixels.
  $9554,$74,$04 #UDGARRAY$04,$47,,$04($9554-$95B7-$01-$20){,,$40,$3A}(wen-hu-6)
N $95C8 First attack.
@ $95C8 label=Graphics_WenHu_FirstAttack
  $95C8,$01 Width in bytes.
  $95C9,$01 Height in pixels.
  $95CA,$9C,$04 #UDGARRAY$04,$47,,$04($95CA-$964D-$01-$20){,,$40,$4E}(wen-hu-7)
N $9666 Defeated.
@ $9666 label=Graphics_WenHu_Defeated
  $9666,$01 Width in bytes.
  $9667,$01 Height in pixels.
  $9668,$36,$03 #UDGARRAY$03,$47,,$03($9668-$969A-$01-$18){,,$30,$24}(wen-hu-8)

b $969E Graphics: Lan-Fang
@ $969E label=Graphics_LanFang
D $969E The graphics for the second opponent, whose weapon is at #R$8961.
N $969E Standing.
  $969E,$01 Width in bytes.
  $969F,$01 Height in pixels.
  $96A0,$52,$02
. #UDGARRAY$02,$47,,$02($96A0-$96F1-$01-$10){,,$20,$52}(lan-fang-1)
N $96F2 Walking and getting the weapon ready.
@ $96F2 label=Graphics_LanFang_Walking
  $96F2,$01 Width in bytes.
  $96F3,$01 Height in pixels.
  $96F4,$52,$02
. #UDGARRAY$02,$47,,$02($96F4-$9745-$01-$10){,,$20,$52}(lan-fang-2)
N $9746 Crouching and low weapon.
@ $9746 label=Graphics_LanFang_Crouching
  $9746,$01 Width in bytes.
  $9747,$01 Height in pixels.
  $9748,$5D,$03
. #UDGARRAY$03,$47,,$03($9748-$9792-$01-$18){,,$30,$3E}(lan-fang-3)
N $97A5 Second attack.
@ $97A5 label=Graphics_LanFang_SecondAttack
  $97A5,$01 Width in bytes.
  $97A6,$01 Height in pixels.
  $97A7,$A4,$04
. #UDGARRAY$04,$47,,$04($97A7-$984A-$01-$20){,,$40,$52}(lan-fang-4)
N $984B Third attack.
@ $984B label=Graphics_LanFang_ThirdAttack
  $984B,$01 Width in bytes.
  $984C,$01 Height in pixels.
  $984D,$A4,$04
. #UDGARRAY$04,$47,,$04($984D-$98F0-$01-$20){,,$40,$52}(lan-fang-5)
N $98F1 First attack, high weapon and middle weapon.
@ $98F1 label=Graphics_LanFang_FirstAttack
  $98F1,$01 Width in bytes.
  $98F2,$01 Height in pixels.
  $98F3,$7B,$03
. #UDGARRAY$03,$47,,$03($98F3-$996D-$01-$18){,,$30,$52}(lan-fang-6)
N $996E Defeated.
@ $996E label=Graphics_LanFang_Defeated
  $996E,$01 Width in bytes.
  $996F,$01 Height in pixels.
  $9970,$30,$03 #UDGARRAY$03,$47,,$03($9970-$998A-$01-$18)(lan-fang-7)

b $99A0 Graphics: Mei-Ling
@ $99A0 label=Graphics_MeiLing
D $99A0 The graphics for the sixth opponent, whose weapon is at #R$8A87.
N $99A0 Standing.
  $99A0,$01 Width in bytes.
  $99A1,$01 Height in pixels.
  $99A2,$81,$03
. #UDGARRAY$03,$47,,$03($99A2-$9A1C-$01-$18){,,$30,$56}(mei-ling-1)
N $9A23 Walking and getting the weapon ready.
@ $9A23 label=Graphics_MeiLing_Walking
  $9A23,$01 Width in bytes.
  $9A24,$01 Height in pixels.
  $9A25,$81,$03
. #UDGARRAY$03,$47,,$03($9A25-$9A9F-$01-$18){,,$30,$56}(mei-ling-2)
N $9AA6 High weapon.
@ $9AA6 label=Graphics_MeiLing_HighWeapon
  $9AA6,$01 Width in bytes.
  $9AA7,$01 Height in pixels.
  $9AA8,$78,$03 #UDGARRAY$03,$47,,$03($9AA8-$9B0A-$01-$18)(mei-ling-3)
N $9B20 Middle weapon.
@ $9B20 label=Graphics_MeiLing_MiddleWeapon
  $9B20,$01 Width in bytes.
  $9B21,$01 Height in pixels.
  $9B22,$78,$03 #UDGARRAY$03,$47,,$03($9B22-$9B84-$01-$18)(mei-ling-4)
N $9B9A Second attack.
@ $9B9A label=Graphics_MeiLing_SecondAttack
  $9B9A,$01 Width in bytes.
  $9B9B,$01 Height in pixels.
  $9B9C,$94,$04
. #UDGARRAY$04,$47,,$04($9B9C-$9C1F-$01-$20){,,$40,$4A}(mei-ling-5)
N $9C30 First attack.
@ $9C30 label=Graphics_MeiLing_FirstAttack
  $9C30,$01 Width in bytes.
  $9C31,$01 Height in pixels.
  $9C32,$81,$03
. #UDGARRAY$03,$47,,$03($9C32-$9CAC-$01-$18){,,$30,$56}(mei-ling-6)
N $9CB3 Third attack.
@ $9CB3 label=Graphics_MeiLing_ThirdAttack
  $9CB3,$01 Width in bytes.
  $9CB4,$01 Height in pixels.
  $9CB5,$A0,$04 #UDGARRAY$04,$47,,$04($9CB5-$9D38-$01-$20)(mei-ling-7)
N $9D55 Crouching and low weapon.
@ $9D55 label=Graphics_MeiLing_Crouching
  $9D55,$01 Width in bytes.
  $9D56,$01 Height in pixels.
  $9D57,$54,$03
. #UDGARRAY$03,$47,,$03($9D57-$9DA1-$01-$18){,,$30,$38}(mei-ling-8)
N $9DAB Defeated.
@ $9DAB label=Graphics_MeiLing_Defeated
  $9DAB,$01 Width in bytes.
  $9DAC,$01 Height in pixels.
  $9DAD,$34,$04
. #UDGARRAY$04,$47,,$04($9DAD-$9DD0-$01-$20){,,$40,$1A}(mei-ling-9)

b $9DE1 Graphics: Po-Chin
@ $9DE1 label=Graphics_PoChin
D $9DE1 The graphics for the third opponent, whose weapon is at #R$8A17.
N $9DE1 Walking.
  $9DE1,$01 Width in bytes.
  $9DE2,$01 Height in pixels.
  $9DE3,$81,$03 #UDGARRAY$03,$47,,$03($9DE3-$9E5D-$01-$18){,,$30,$56}(po-chin-1)
N $9E64 Third attack and getting the weapon ready.
@ $9E64 label=Graphics_PoChin_ThirdAttack
  $9E64,$01 Width in bytes.
  $9E65,$01 Height in pixels.
  $9E66,$D7,$05 #UDGARRAY$05,$47,,$05($9E66-$9F32-$01-$28){,,$50,$56}(po-chin-2)
N $9F3D First attack and high weapon.
@ $9F3D label=Graphics_PoChin_FirstAttack
  $9F3D,$01 Width in bytes.
  $9F3E,$01 Height in pixels.
  $9F3F,$AC,$04 #UDGARRAY$04,$47,,$04($9F3F-$9FE2-$01-$20){,,$40,$56}(po-chin-3)
N $9FEB Second attack and middle weapon.
@ $9FEB label=Graphics_PoChin_SecondAttack
  $9FEB,$01 Width in bytes.
  $9FEC,$01 Height in pixels.
  $9FED,$AC,$04 #UDGARRAY$04,$47,,$04($9FED-$A090-$01-$20){,,$40,$56}(po-chin-4)
N $A099 Standing.
@ $A099 label=Graphics_PoChin_Standing
  $A099,$01 Width in bytes.
  $A09A,$01 Height in pixels.
  $A09B,$AC,$04 #UDGARRAY$04,$47,,$04($A09B-$A13E-$01-$20){,,$40,$56}(po-chin-5)
N $A147 Defeated.
@ $A147 label=Graphics_PoChin_Defeated
  $A147,$01 Width in bytes.
  $A148,$01 Height in pixels.
  $A149,$50,$04 #UDGARRAY$04,$47,,$04($A149-$A18C-$01-$20){,,$40,$28}(po-chin-6)
N $A199 Crouching.
@ $A199 label=Graphics_PoChin_Crouching
  $A199,$01 Width in bytes.
  $A19A,$01 Height in pixels.
  $A19B,$6C,$04 #UDGARRAY$04,$47,,$04($A19B-$A1FE-$01-$20){,,$40,$36}(po-chin-7)
N $A207 Low weapon.
@ $A207 label=Graphics_PoChin_LowWeapon
  $A207,$01 Width in bytes.
  $A208,$01 Height in pixels.
  $A209,$60,$04 #UDGARRAY$04,$47,,$04($A209-$A24C-$01-$20)(po-chin-8)

b $A269 Graphics: Wei-Chin
@ $A269 label=Graphics_WeiChin
D $A269 The graphics for the fifth opponent, whose weapon is at #R$8A4B.
N $A269 Standing.
  $A269,$01 Width in bytes.
  $A26A,$01 Height in pixels.
  $A26B,$81,$03
. #UDGARRAY$03,$47,,$03($A26B-$A2E5-$01-$18){,,$30,$56}(wei-chin-1)
N $A2EC Third attack.
@ $A2EC label=Graphics_WeiChin_ThirdAttack
  $A2EC,$01 Width in bytes.
  $A2ED,$01 Height in pixels.
  $A2EE,$AC,$04
. #UDGARRAY$04,$47,,$04($A2EE-$A391-$01-$20){,,$40,$56}(wei-chin-2)
N $A39A Second attack.
@ $A39A label=Graphics_WeiChin_SecondAttack
  $A39A,$01 Width in bytes.
  $A39B,$01 Height in pixels.
  $A39C,$AC,$04
. #UDGARRAY$04,$47,,$04($A39C-$A43F-$01-$20){,,$40,$56}(wei-chin-3)
N $A448 First attack and high weapon.
@ $A448 label=Graphics_WeiChin_FirstAttack
  $A448,$01 Width in bytes.
  $A449,$01 Height in pixels.
  $A44A,$AC,$04
. #UDGARRAY$04,$47,,$04($A44A-$A4ED-$01-$20){,,$40,$56}(wei-chin-4)
N $A4F6 Getting the weapon ready.
@ $A4F6 label=Graphics_WeiChin_WeaponReady
  $A4F6,$01 Width in bytes.
  $A4F7,$01 Height in pixels.
  $A4F8,$AC,$04
. #UDGARRAY$04,$47,,$04($A4F8-$A59B-$01-$20){,,$40,$56}(wei-chin-5)
N $A5A4 Middle weapon.
@ $A5A4 label=Graphics_WeiChin_MiddleWeapon
  $A5A4,$01 Width in bytes.
  $A5A5,$01 Height in pixels.
  $A5A6,$AC,$04
. #UDGARRAY$04,$47,,$04($A5A6-$A649-$01-$20){,,$40,$56}(wei-chin-6)
N $A652 Walking.
@ $A652 label=Graphics_WeiChin_Walking
  $A652,$01 Width in bytes.
  $A653,$01 Height in pixels.
  $A654,$81,$03
. #UDGARRAY$03,$47,,$03($A654-$A6CE-$01-$18){,,$30,$56}(wei-chin-7)
N $A6D5 Crouching and low weapon.
@ $A6D5 label=Graphics_WeiChin_Crouching
  $A6D5,$01 Width in bytes.
  $A6D6,$01 Height in pixels.
  $A6D7,$7C,$04
. #UDGARRAY$04,$47,,$04($A6D7-$A73A-$01-$20){,,$40,$3E}(wei-chin-8)
N $A753 Defeated.
@ $A753 label=Graphics_WeiChin_Defeated
  $A753,$01 Width in bytes.
  $A754,$01 Height in pixels.
  $A755,$33,$03
. #UDGARRAY$03,$47,,$03($A755-$A787-$01-$18){,,$30,$22}(wei-chin-9)

b $A788 Graphics: Yen-Pei
@ $A788 label=Graphics_YenPei
D $A788 The graphics for the first opponent, whose weapon is at #R$B55A. The
. frame for the second attack is at #R$D9E4.
N $A788 Low weapon.
  $A788,$01 Width in bytes.
  $A789,$01 Height in pixels.
  $A78A,$AF,$05 #UDGARRAY$05,$47,,$05($A78A-$A82E-$01-$28){,,$50,$46}(yen-pei-1)
N $A839 Third attack.
@ $A839 label=Graphics_YenPei_ThirdAttack
  $A839,$01 Width in bytes.
  $A83A,$01 Height in pixels.
  $A83B,$CD,$05 #UDGARRAY$05,$47,,$05($A83B-$A907-$01-$28){,,$50,$52}(yen-pei-2)
N $A908 Crouching and middle weapon.
@ $A908 label=Graphics_YenPei_Crouching
  $A908,$01 Width in bytes.
  $A909,$01 Height in pixels.
  $A90A,$78,$04 #UDGARRAY$04,$47,,$04($A90A-$A96D-$01-$20){,,$40,$3C}(yen-pei-3)
N $A982 First attack.
@ $A982 label=Graphics_YenPei_FirstAttack
  $A982,$01 Width in bytes.
  $A983,$01 Height in pixels.
  $A984,$A8,$04 #UDGARRAY$04,$47,,$04($A984-$AA27-$01-$20){,,$40,$54}(yen-pei-4)
N $AA2C Walking.
@ $AA2C label=Graphics_YenPei_Walking
  $AA2C,$01 Width in bytes.
  $AA2D,$01 Height in pixels.
  $AA2E,$A8,$04 #UDGARRAY$04,$47,,$04($AA2E-$AAD1-$01-$20){,,$40,$54}(yen-pei-5)
N $AAD6 Standing and getting the weapon ready.
@ $AAD6 label=Graphics_YenPei_Standing
  $AAD6,$01 Width in bytes.
  $AAD7,$01 Height in pixels.
  $AAD8,$A8,$04 #UDGARRAY$04,$47,,$04($AAD8-$AB7B-$01-$20){,,$40,$54}(yen-pei-6)
N $AB80 High weapon.
@ $AB80 label=Graphics_YenPei_HighWeapon
  $AB80,$01 Width in bytes.
  $AB81,$01 Height in pixels.
  $AB82,$94,$04 #UDGARRAY$04,$47,,$04($AB82-$AC05-$01-$20){,,$40,$4A}(yen-pei-7)
N $AC16 Defeated.
@ $AC16 label=Graphics_YenPei_Defeated
  $AC16,$01 Width in bytes.
  $AC17,$01 Height in pixels.
  $AC18,$54,$04 #UDGARRAY$04,$47,,$04($AC18-$AC5B-$01-$20){,,$40,$2A}(yen-pei-8)

u $AC6C
  $AC6C,$3C

c $ACA8 Controller Menu Entry
@ $ACA8 label=Controller_Menu
D $ACA8 Sets the hi-score to zero, then shows the controller menu and starts the
. game.
E $ACA8 View the equivalent code in;
. #LIST
. { #YAKF$6A80 }
. { #YAKFOTHER$A8E8 }
. LIST#
  $ACA8,$04 Write the stack pointer to *#R$AF5D.
  $ACAC,$03 Set the border to #INK$00.
  $ACAF,$06 Write #N$00 to both bytes of *#R$D148.
N $ACB5 This is also where the game comes back to when the player quits to the
. menu.
@ $ACB5 label=Controller_Menu_Restart
  $ACB5,$04 Point the stack pointer at #N$FFFF.
  $ACB9,$07 Write #R$DC0B to *#R$AF63.
  $ACC0,$03 Call #R$B4C6.
  $ACC3,$03 Jump to #R$DB2B.

c $ACC6 Clear Screen
@ $ACC6 label=Clear_Screen
D $ACC6 Clears the sprite table and the screen, and sets all of the attributes
. to #COLOUR$47.
E $ACC6 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AACE }
. LIST#
  $ACC6,$05 Point #REGhl at #R$5CB6 and set a byte counter of #N($0100,$04,$04)
. in #REGb.
N $ACCB This also forgets the previous positions, so nothing is put back over
. the new screen.
@ $ACCB label=Clear_Screen_Sprites_Loop
  $ACCB,$02 Clear this byte.
  $ACCD,$01 Move to the next byte of the sprite table.
  $ACCE,$02 Decrease the byte counter by one and loop back to #R$ACCB until the
. whole table is clear.
N $ACD0 Now blank the screen itself.
  $ACD0,$06 Point #REGhl at #N$4000 (screen buffer), with a byte counter of
. #N$1830 in #REGbc.
N $ACD6 The pixels are cleared first, so nothing old shows up in the new
. colours.
@ $ACD6 label=Clear_Screen_Pixels_Loop
  $ACD6,$02 Clear this byte.
  $ACD8,$02 Move to the next screen byte and decrease the byte counter by one.
  $ACDA,$04 Jump back to #R$ACD6 until the byte counter is zero.
  $ACDE,$03 Load #COLOUR$47 into #REGa, with a copy in #REGd.
  $ACE1,$06 Point #REGhl at #N$5800 (attribute buffer), with a byte counter of
. #N$0300 in #REGbc.
N $ACE7 Bright white on black is the starting point, and the other colours are
. added on top later.
@ $ACE7 label=Clear_Screen_Attributes_Loop
  $ACE7,$01 Set the colour of this character.
  $ACE8,$02 Decrease the byte counter by one and move to the next attribute.
  $ACEA,$05 Jump back to #R$ACE7 until the byte counter is zero, putting the
. attribute back in #REGa.
  $ACEF,$01 Return.

t $ACF0 Table: Opponent Names
@ $ACF0 label=Table_OpponentNames
D $ACF0 The names printed above the energy bar, in the order that they are
. fought. Each one is padded to eight characters.
E $ACF0 View the equivalent data in;
. #LIST
. { #YAKF$6A40 }
. { #YAKFOTHER$DEE8@bank7 }
. LIST#
  $ACF0,$08 "#STR(#PC,$04,$08)".
  $ACF8,$08 "#STR(#PC,$04,$08)".
  $AD00,$08 "#STR(#PC,$04,$08)".
  $AD08,$08 "#STR(#PC,$04,$08)".
  $AD10,$08 "#STR(#PC,$04,$08)".
  $AD18,$08 "#STR(#PC,$04,$08)".
  $AD20,$08 "#STR(#PC,$04,$08)".
  $AD28,$08 "#STR(#PC,$04,$08)".

w $AD30 Table: Character Row Addresses
@ $AD30 label=Table_CharacterRowAddresses
D $AD30 The screen address of each of the #N$18 character rows.
  $AD30,$30,$02

w $AD60 Table: Pixel Row Addresses
@ $AD60 label=Table_PixelRowAddresses
D $AD60 The screen address of each of the #N$C0 pixel rows.
E $AD60 View the equivalent data in;
. #LIST
. { #YAKF$766E }
. { #YAKFOTHER$6B00 }
. LIST#
  $AD60,$60,$10
N $ADC0 This is pixel row #N($30), where the backdrops start.
@ $ADC0 label=Table_PixelRowAddresses_Backdrop
  $ADC0,$F0,$10
N $AEB0 This is pixel row #N($A8), where the ground starts.
@ $AEB0 label=Table_PixelRowAddresses_Ground
  $AEB0,$30,$10

u $AEE0
  $AEE0,$01

w $AEE1 Table: Sprites
@ $AEE1 label=Table_Sprites
D $AEE1 The address of the graphics for each sprite ID. Sprite #N$00 is not
. used.
  $AEE1,$02
  $AEE3,$02 #N((#PC-$AEE1)/$02): #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
L $AEE3,$02,$2A
N $AF37 The frames for the current opponent are copied here from #R$BCD9.
@ $AF37 label=Table_OpponentSprites
  $AF37,$02 #N$2B: #SPRITE$2B.
  $AF39,$02 #N$2C: #SPRITE$2C.
  $AF3B,$02 #N$2D: #SPRITE$2D.
  $AF3D,$02 #N$2E: #SPRITE$2E.
  $AF3F,$02 #N$2F: #SPRITE$2F.
  $AF41,$02 #N$30: #SPRITE$30.
  $AF43,$02 #N$31: #SPRITE$31.
  $AF45,$02 #N$32: #SPRITE$32.
  $AF47,$02 #N$33: #SPRITE$33.
  $AF49,$02 #N$34: #SPRITE$34.
  $AF4B,$02 #N$35: #SPRITE$35.
  $AF4D,$02
N $AF4F The lengths of Yen-Pei's pigtail.
@ $AF4F label=Table_PigtailSprites
  $AF4F,$02 #N$37: #SPRITE$37.
  $AF51,$02 #N$38: #SPRITE$38.
  $AF53,$02 #N$39: #SPRITE$39.
  $AF55,$02 #N$3A: #SPRITE$3A.
  $AF57,$02 #N$3B: #SPRITE$3B.
  $AF59,$02 #N$3C: #SPRITE$3C.
  $AF5B,$02 #N$3D: #SPRITE$3D.

g $AF5D Stack Pointer Backup
@ $AF5D label=StackPointerBackup
D $AF5D The stack pointer from when the game was started.
W $AF5D,$02

u $AF5F
  $AF5F,$04

g $AF63 Sprite Workspace Pointer
@ $AF63 label=SpriteWorkspacePointer
D $AF63 Points to the area where sprites are put together before they are copied
. to the screen. This follows the saved backgrounds at #R$DC0B.
W $AF63,$02

g $AF65 Sprite Area Changed Flag
@ $AF65 label=SpriteAreaChangedFlag
D $AF65 Is #N$FF when no more sprites overlap the area which is being redrawn.
B $AF65,$01

g $AF66 Sprite Area Width
@ $AF66 label=SpriteAreaWidth
D $AF66 The width in bytes of the area which is being redrawn.
B $AF66,$01

g $AF67 Sprite Area
@ $AF67 label=SpriteArea
D $AF67 The edges of the area which is being redrawn, in pixels.
B $AF67,$01 Left.
B $AF68,$01 Right.
B $AF69,$01 Top.
B $AF6A,$01 Bottom.

u $AF6B
  $AF6B,$01

g $AF6C Knock Back Distance
@ $AF6C label=KnockBackDistance
D $AF6C Added to the horizontal position of the player by the routine at
. #R$B397.
B $AF6C,$01

g $AF6D Border And Speaker
@ $AF6D label=BorderAndSpeaker
D $AF6D The last value sent to port #N$FE for the sound effects.
B $AF6D,$01

g $AF6E Fire Held Flag
@ $AF6E label=FireHeldFlag
D $AF6E Is #N$01 until fire has been let go in a jump. A flying kick can't start
. until then.
B $AF6E,$01

g $AF6F Noodles Active Flag
@ $AF6F label=NoodlesActiveFlag
D $AF6F Is #N$01 when the noodles are on the screen.
B $AF6F,$01

g $AF70 Noodles Vertical Position
@ $AF70 label=NoodlesVerticalPosition
D $AF70 Counts up as the noodles move down the screen, and stops at #N$64.
B $AF70,$01

g $AF71 Noodles Timer
@ $AF71 label=NoodlesTimer
D $AF71 Counts down until the noodles disappear, once they have stopped moving.
B $AF71,$01

g $AF72 Noodles Random Match
@ $AF72 label=NoodlesRandomMatch
D $AF72 A random number, the noodles appear when another one matches it.
B $AF72,$01

g $AF73 Noodles Allowed Flag
@ $AF73 label=NoodlesAllowedFlag
D $AF73 The noodles can only appear after the player has hit the opponent, which
. sets this flag.
B $AF73,$01

g $AF74 Noodles Used Flag
@ $AF74 label=NoodlesUsedFlag
D $AF74 Is #N$01 when the noodles have already gone in this fight, as they
. only appear once.
B $AF74,$01

g $AF75 Invincibility Timer
@ $AF75 label=InvincibilityTimer
D $AF75 The player can't be hit by the opponent until this has counted down to
. #N$00.
B $AF75,$01

c $AF76 Initialise Noodles
@ $AF76 label=Initialise_Noodles
D $AF76 Resets the noodles ready for the next section, and picks the random
. number which they wait for.
  $AF76,$0D Write #N$00 to *#R$AF6F, *#R$AF73, *#R$AF74 and *#R$AF75.
  $AF83,$04 Write #N$FF to *#R$AF71.
  $AF87,$05 Write #N$32 to *#R$AF70.
  $AF8C,$06 Call #R$C71E and write the result to *#R$AF72.
  $AF92,$01 Return.

c $AF93 Handler: Noodles
@ $AF93 label=Handler_Noodles
D $AF93 Makes the noodles appear in one-player fights, and moves them down to
. the middle of the screen. If the player jumps up to them, they can't be hit
. until *#R$AF75 has counted down to #N$00.
  $AF93,$06 Return if *#R$DB06 is not #N($03), as this isn't a fight.
  $AF99,$06 Jump to #R$AFAA if *#R$AF75 is #N$00.
N $AF9F The player can't be hit at the moment.
  $AF9F,$05 Decrease *#R$AF75 by one, and return if it isn't #N$00 yet.
  $AFA4,$05 Set the border back to #INK$00 and write it to *#R$AF6D.
  $AFA9,$01 Return.
N $AFAA See if the noodles can be used.
@ $AFAA label=Handler_Noodles_TestAllowed
  $AFAA,$05 Return if this is a two-player game.
  $AFAF,$05 Return if *#R$AF73 is not set, as the opponent hasn't been hit yet.
  $AFB4,$05 Return if *#R$AF74 is set, as the noodles have already been used.
  $AFB9,$06 Jump to #R$AFCD if the noodles are on the screen.
  $AFBF,$04 Call #R$C71E and store the result in #REGb.
  $AFC3,$05 Return if this doesn't match *#R$AF72, which is a one in #N$0100
. chance.
  $AFC8,$05 Write #N$01 to *#R$AF6F.
N $AFCD Move the noodles. They flicker, as they are only shown on every other
. turn.
@ $AFCD label=Handler_Noodles_Move
  $AFCD,$05 Set the noodles' horizontal position to #N($80), which is the middle
. of the screen.
  $AFD2,$06 Copy *#R$AF70 to the noodles' sprite.
  $AFD8,$02 Set #REGb to #SPRITE$21.
  $AFDA,$06 Jump to #R$AFE2 if the noodles were hidden on the last turn.
  $AFE0,$02 Hide the noodles on this turn instead.
N $AFE2 This is either the noodles or nothing, for the flicker.
@ $AFE2 label=Handler_Noodles_SetFrame
  $AFE2,$04 Write the noodles' sprite ID.
  $AFE6,$07 Jump to #R$AFF2 if the noodles have stopped moving down.
  $AFED,$04 Move the noodles down by one pixel.
  $AFF1,$01 Return.
N $AFF2 The noodles wait here for the player to jump up to them.
@ $AFF2 label=Handler_Noodles_Wait
  $AFF2,$09 Decrease *#R$AF71 by one, and jump to #R$B007 if it isn't #N$00 yet.
N $AFFB The noodles have been collected, or they have been there for too long.
@ $AFFB label=Handler_Noodles_Remove
  $AFFB,$07 Write #N$00 to *#R$AF6F and the noodles' sprite ID.
  $B002,$04 Write #N$01 to *#R$AF74.
  $B006,$01 Return.
N $B007 See if the player has reached the noodles.
@ $B007 label=Handler_Noodles_TestPlayer
  $B007,$06 Return if the player isn't high enough.
  $B00D,$05 Add #N$0B to the player's horizontal position.
  $B012,$06 Return if the player isn't lined up with the noodles.
  $B018,$05 Write #N$C8 to *#R$AF75.
  $B01D,$07 Set the border to #INK$01 and write it to *#R$AF6D.
  $B024,$02 Jump to #R$AFFB.

w $B026 Table: Backdrops
@ $B026 label=Table_Backdrops
D $B026 The pixels for each pair of opponents. The first address of each pair is
. for the walk, the second is for the fight.
E $B026 View the equivalent data in;
. #LIST
. { #YAKFOTHER$BDD0 }
. LIST#
  $B026,$10,$04

w $B036 Table: Backdrop Attributes
@ $B036 label=Table_BackdropAttributes
D $B036 The attributes for each pair of opponents. The first address of each
. pair is for the walk, the second is for the fight.
E $B036 View the equivalent data in;
. #LIST
. { #YAKFOTHER$BDD0 }
. LIST#
  $B036,$10,$04

c $B046 Draw Backdrop
@ $B046 label=Draw_Backdrop
D $B046 Unpacks the backdrop for the current section on to the screen, and
. copies in its attributes.
E $B046 Bytes of #N$00 and #N$FF are followed by the number of times to repeat
. them. All the others are copied as they are.
E $B046 View the equivalent code in;
. #LIST
. { #YAKF$B946 }
. LIST#
N $B046 The backdrop for Po-Chin and Wen-Hu's fights only replaces part of the
. one from the walk, so the walk is drawn first.
  $B046,$03 Fetch *#R$DB07.
  $B049,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B04B,$04 Jump to #R$B067 if this is Wei-Chin or later.
  $B04F,$04 Jump to #R$B067 if this is Yen-Pei or Lan-Fang.
  $B053,$07 Jump to #R$B067 if *#R$DB06 is not #N($03), as this isn't a fight.
  $B05A,$05 Write #N$02 to *#R$DB06, to pretend that this is still the walk.
  $B05F,$03 Call #R$B067.
  $B062,$05 Write #N$03 to *#R$DB06, and continue with the fight.
N $B067 Find out how many rows to draw.
@ $B067 label=Draw_Backdrop_SetRows
  $B067,$05 Write #N$40 to *#R$B180.
  $B06C,$03 Fetch *#R$DB07.
  $B06F,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B071,$04 Jump to #R$B085 if this is Wei-Chin or later.
  $B075,$04 Jump to #R$B085 if this is Yen-Pei or Lan-Fang.
  $B079,$07 Jump to #R$B085 if *#R$DB06 is #N($03), as this is a fight.
  $B080,$05 Write #N$28 to *#R$B180, as the walk for Po-Chin and Wen-Hu is in
. two parts.
N $B085 Find the backdrop. Each pair of opponents uses the same one.
@ $B085 label=Draw_Backdrop_FindPixels
  $B085,$03 Fetch *#R$DB07.
  $B088,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B08A,$04 Divide by two for the pair, and multiply by four for the offset into
. the table.
  $B08E,$09 Point #REGix at this pair in #R$B026.
  $B097,$07 Jump to #R$B0A2 if *#R$DB06 is not #N($03), as this isn't a fight.
  $B09E,$04 Move on to the address for the fight.
N $B0A2 #REGix is now at the right address for either the walk or the fight.
@ $B0A2 label=Draw_Backdrop_Start
  $B0A2,$06 Point #REGhl at the packed backdrop.
  $B0A8,$01 Disable interrupts, as #REGiy is needed here.
  $B0A9,$02 Stash #REGiy on the stack.
  $B0AB,$04 Point #REGiy at #R$ADC0.
  $B0AF,$04 Write #N$00 to *#R$B181.
N $B0B3 The backdrop starts here, and so does the ground when it follows on.
@ $B0B3 label=Draw_Backdrop_FirstRow
  $B0B3,$03 Call #R$B16C.
N $B0B6 Most of the backdrop is stored as it is. Only #N$00 and #N$FF are
. packed, as these are the ones which repeat.
@ $B0B6 label=Draw_Backdrop_Loop
  $B0B6,$05 Jump to #R$B155 if this byte is #N$00.
  $B0BB,$05 Jump to #R$B155 if this byte is #N$FF.
  $B0C0,$03 Copy the byte to the screen, and move on to the next one.
  $B0C3,$02 Decrease the column counter by one and loop back to #R$B0B6 until
. the row is finished.
  $B0C5,$05 Call #R$B16C and jump back to #R$B0B6 until all of the rows are
. drawn.
N $B0CA The walk for Po-Chin and Wen-Hu also needs the ground to be drawn.
@ $B0CA label=Draw_Backdrop_TestGround
  $B0CA,$03 Fetch *#R$DB07.
  $B0CD,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B0CF,$08 Jump to #R$B0D9 if this is Po-Chin or Wen-Hu.
  $B0D7,$02 Jump to #R$B0F6.
N $B0D9 The ground is only drawn once, and not for the fight.
@ $B0D9 label=Draw_Backdrop_Ground
  $B0D9,$07 Jump to #R$B0F6 if *#R$DB06 is #N($03), as this is a fight.
  $B0E0,$06 Jump to #R$B0F6 if *#R$B181 is set, as the ground is finished.
  $B0E6,$04 Write #N$01 to *#R$B181.
  $B0EA,$05 Write #N$10 to *#R$B180.
  $B0EF,$04 Point #REGiy at #R$AEB0.
  $B0F3,$03 Jump to #R$B0B3, as the ground follows on from the backdrop.
N $B0F6 All of the pixels are drawn, so copy the attributes.
@ $B0F6 label=Draw_Backdrop_Attributes
  $B0F6,$02 Restore #REGiy from the stack.
  $B0F8,$01 Enable interrupts.
  $B0F9,$03 Fetch *#R$DB07.
  $B0FC,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B0FE,$04 Divide by two for the pair, and multiply by four for the offset into
. the table.
  $B102,$09 Point #REGix at this pair in #R$B036.
  $B10B,$07 Jump to #R$B116 if *#R$DB06 is not #N($03), as this isn't a fight.
  $B112,$04 Move on to the address for the fight.
N $B116 #REGix is now at the right attributes for either the walk or the fight.
@ $B116 label=Draw_Backdrop_CopyAttributes
  $B116,$06 Point #REGhl at the attributes.
  $B11C,$06 Point #REGde at #N$58C0 (attribute buffer), with a length of eight
. rows in #REGbc.
  $B122,$03 Fetch *#R$DB07.
  $B125,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B127,$04 Jump to #R$B139 if this is Wei-Chin or later.
  $B12B,$04 Jump to #R$B139 if this is Yen-Pei or Lan-Fang.
  $B12F,$07 Jump to #R$B139 if *#R$DB06 is #N($03), as this is a fight.
  $B136,$03 Set the length to only five rows.
N $B139 The length is either all eight rows, or five when the ground is drawn
. separately.
@ $B139 label=Draw_Backdrop_CopyAttributes_Rows
  $B139,$02 Copy the attributes.
N $B13B The ground for Po-Chin and Wen-Hu uses the first two rows of the
. attributes again.
  $B13B,$03 Fetch *#R$DB07.
  $B13E,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B140,$03 Return if this is Wei-Chin or later.
  $B143,$03 Return if this is Yen-Pei or Lan-Fang.
  $B146,$06 Point #REGhl at the start of the attributes again.
  $B14C,$08 Copy two rows to #N$5AA0 (attribute buffer).
  $B154,$01 Return.
N $B155 The byte is repeated. This can go past the end of the row and on to the
. next one.
@ $B155 label=Draw_Backdrop_Repeat
  $B155,$03 Fetch the number of times to repeat the byte into #REGc, and move on
. to the next one.
N $B158 The repeats are counted separately from the columns, so that they can
. carry on over the end of a row.
@ $B158 label=Draw_Backdrop_Repeat_Loop
  $B158,$02 Write the byte to the screen and move right.
  $B15A,$01 Decrease the column counter by one.
  $B15B,$01 Stash the byte on the stack.
  $B15C,$03 Call #R$B16C if the row is finished.
  $B15F,$02 Jump to #R$B168 if all of the rows are drawn.
  $B161,$01 Restore the byte from the stack.
  $B162,$03 Decrease the repeat counter by one and loop back to #R$B158 until it
. is finished.
  $B165,$03 Jump to #R$B0B6.
N $B168 The last row ended in the middle of the repeats.
@ $B168 label=Draw_Backdrop_Finished
  $B168,$01 Restore the byte from the stack.
  $B169,$03 Jump to #R$B0CA.
N $B16C This part is called to start each row. It sets the zero flag when there
. are no more rows.
@ $B16C label=Draw_Backdrop_NextRow
  $B16C,$06 Fetch the screen address of this row into #REGde.
  $B172,$04 Move on to the next row in the table.
  $B176,$02 Set a counter of #N$20 columns in #REGb.
  $B178,$07 Decrease *#R$B180 by one.
  $B17F,$01 Return.

g $B180 Backdrop Row Counter
@ $B180 label=BackdropRowCounter
D $B180 The number of pixel rows which are left to draw. This starts one higher
. than the number of rows, as it is decreased before each row is drawn.
B $B180,$01

g $B181 Backdrop Ground Flag
@ $B181 label=BackdropGroundFlag
D $B181 Is #N$01 when the ground is being drawn, which is only for the walks
. with Po-Chin and Wen-Hu.
B $B181,$01

g $B182 Right Player Rounds Won
@ $B182 label=PlayerRoundsWon_Right
D $B182 The number of rounds which have been won in a two-player game by the
. first player, whose energy is on the right.
B $B182,$01

g $B183 Left Player Rounds Won
@ $B183 label=PlayerRoundsWon_Left
D $B183 The number of rounds which have been won in a two-player game by the
. second player, whose energy is on the left.
B $B183,$01

g $B184 Round Number
@ $B184 label=RoundNumber
D $B184 The current round of a two-player game.
B $B184,$01

g $B185 Lives
@ $B185 label=Lives
D $B185 The number of lives left. The screen shows one fewer than this, as
. "REST".
B $B185,$01

g $B186 First Extra Life Flag
@ $B186 label=FirstExtraLifeFlag
D $B186 This is set when the extra life for 20,000 points has been given.
B $B186,$01

g $B187 Second Extra Life Flag
@ $B187 label=SecondExtraLifeFlag
D $B187 This is set when the extra life for 50,000 points has been given.
B $B187,$01

c $B188 Print Lives
@ $B188 label=Print_Lives
D $B188 Prints the number of lives left. In a two-player game, this prints a
. marker for each round which has been won instead.
E $B188 View the equivalent code in;
. #LIST
. { #YAKF$752F }
. { #YAKFOTHER$B7F4 }
. LIST#
  $B188,$06 Jump to #R$B1BA if this is a one-player game.
  $B18E,$06 Call #R$DAA6 for column #N$0B on row #N$05.
  $B194,$06 Jump to #R$B1A4 if *#R$B183 is #N$00.
  $B19A,$01 Copy the number of rounds to #REGb as a counter.
N $B19B These are the rounds won by the second player, who controls the opponent
. on the left of the panel.
@ $B19B label=Print_Lives_LeftRounds_Loop
  $B19B,$06 Call #R$DAB1 to print a marker, with the counter kept on the stack.
  $B1A1,$01 Restore the round counter from the stack.
  $B1A2,$02 Decrease the round counter by one and loop back to #R$B19B until all
. of them are printed.
N $B1A4 Now do the same for the first player, on the right of the panel.
@ $B1A4 label=Print_Lives_RightRounds
  $B1A4,$06 Call #R$DAA6 for column #N$11 on row #N$05.
  $B1AA,$05 Return if *#R$B182 is #N$00.
  $B1AF,$01 Copy the number of rounds to #REGb as a counter.
N $B1B0 There is one marker for each round won.
@ $B1B0 label=Print_Lives_RightRounds_Loop
  $B1B0,$06 Call #R$DAB1 to print a marker, with the counter kept on the stack.
  $B1B6,$01 Restore the round counter from the stack.
  $B1B7,$02 Decrease the round counter by one and loop back to #R$B1B0 until all
. of them are printed.
  $B1B9,$01 Return.
N $B1BA This is a one-player game.
@ $B1BA label=Print_Lives_OnePlayer
  $B1BA,$06 Call #R$DAA6 for column #N$11 on row #N$17.
  $B1C0,$08 Call #R$D2D8 to print the #N$05 characters of #R$B1D2.
  $B1C8,$04 Take one from *#R$B185, as the life being used isn't shown.
  $B1CC,$05 Call #R$DAB1 to print the digit.
  $B1D1,$01 Return.

t $B1D2 Messaging: Rest
@ $B1D2 label=Messaging_Rest
D $B1D2 Printed by #R$B188, followed by the number of lives left.
  $B1D2,$05 "#STR(#PC,$04,$05)".

c $B1D7 Start Two-Player Game
@ $B1D7 label=Start_TwoPlayer_Game
D $B1D7 Starts a two-player game, against the opponent which was picked from the
. menu.
  $B1D7,$05 Return if this is a one-player game.
  $B1DC,$07 Write #N$00 to *#R$B182 and *#R$B183.
  $B1E3,$04 Write #N$01 to *#R$B184.
N $B1E7 Each round starts from here.
@ $B1E7 label=Start_TwoPlayer_Game_Round
  $B1E7,$03 Call #R$CF7D.
  $B1EA,$05 Write #N$02 to *#R$DB06, so that the next section is the fight.
N $B1EF Find out which opponent was picked, from the bit which is set.
  $B1EF,$05 Fetch *#R$DB29, and set #REGb to #N$00 for Yen-Pei.
  $B1F4,$03 Jump to #R$B1FC if bit 0 is set.
  $B1F7,$01 Set #REGb to #N$01 for Lan-Fang.
  $B1F8,$03 Jump to #R$B1FC if bit 1 is set.
  $B1FB,$01 Set #REGb to #N$02 for Po-Chin.
N $B1FC From here a two-player fight is set up in the same way as any other.
@ $B1FC label=Start_TwoPlayer_Game_SetOpponent
  $B1FC,$04 Write the opponent to *#R$DB07.
  $B200,$03 Jump to #R$DB5B.

c $B203 End Fight
@ $B203 label=End_Fight
D $B203 Updates the lives or the rounds won when a fight is over, then either
. starts the next one or ends the game.
R $B203 A Is #N$01 if the player has won, or #N$00 if they have lost
R $B203 F Zero flag set if the player has lost
E $B203 View the equivalent code in;
. #LIST
. { #YAKF$731C }
. { #YAKFOTHER$ABAA }
. { #YAKFOTHER$F3F0@bank7 }
. LIST#
  $B203,$01 Stash the result on the stack.
  $B204,$07 Jump to #R$B250 if this is a one-player game.
N $B20B Add one to the rounds for whoever won.
  $B20B,$01 Restore the result from the stack.
  $B20C,$03 Point #REGhl at #R$B182.
  $B20F,$02 Jump to #R$B212 if the first player has won.
  $B211,$01 Point #REGhl at #R$B183.
N $B212 #REGhl is now pointing at the rounds for whoever won.
@ $B212 label=End_Fight_AddRound
  $B212,$01 Add one to the number of rounds won.
  $B213,$07 Add one to *#R$B184.
  $B21A,$06 Jump to #R$B1E7 for another round, unless they have now won two.
N $B220 Someone has won the game.
  $B220,$02 Set #REGb to "1", for the first player.
  $B222,$07 Jump to #R$B22A if the first player has won two rounds.
  $B229,$01 Set #REGb to "2", for the second player.
N $B22A The same message is used for both players, with only the number
. changing.
@ $B22A label=End_Fight_PrintWinner
  $B22A,$04 Write the number into #R$B287.
  $B22E,$06 Call #R$DAA6 for column #N$05 on row #N$06.
  $B234,$08 Call #R$D2D8 to print the #N$15 characters of #R$B287.
  $B23C,$05 Point #REGhl at #N$58C5 (attribute buffer), with a counter of #N$15
. characters in #REGb.
N $B241 The message is over the backdrop, so it needs its own colour to be
. readable.
@ $B241 label=End_Fight_WinnerColour_Loop
  $B241,$03 Write #COLOUR$47 and move on to the next character.
  $B244,$02 Decrease the character counter by one and loop back to #R$B241 until
. the whole message is done.
  $B246,$02 Set a counter of #N$0100 frames in #REGb.
N $B248 Leave the message up for long enough to read it.
@ $B248 label=End_Fight_WinnerDelay_Loop
  $B248,$03 Call #R$DAFF.
  $B24B,$02 Decrease the frame counter by one and loop back to #R$B248 until
. about five seconds have passed.
  $B24D,$03 Jump to #R$DB2B.
N $B250 This is a one-player game.
@ $B250 label=End_Fight_OnePlayer
  $B250,$01 Restore the result from the stack.
  $B251,$03 Jump to #R$B27D if the player has won.
  $B254,$03 Point #REGhl at #R$B185.
N $B257 See #POKE(infinite_lives,Infinite Lives).
  $B257,$04 Take a life, and jump to #R$DB4C to start the stage again if there
. are any left.
N $B25B There are no lives left.
  $B25B,$06 Call #R$DAA6 for column #N$0B on row #N$06.
  $B261,$08 Call #R$D2D8 to print the #N$09 characters of #R$B29D.
  $B269,$05 Point #REGhl at #N$58CB (attribute buffer), with a counter of #N$09
. characters in #REGb.
N $B26E The message is over the backdrop, so it needs its own colour to be
. readable.
@ $B26E label=End_Fight_GameOverColour_Loop
  $B26E,$03 Write #COLOUR$47 and move on to the next character.
  $B271,$02 Decrease the character counter by one and loop back to #R$B26E until
. the whole message is done.
  $B273,$02 Set a counter of #N$0100 frames in #REGb.
N $B275 Leave the message up for long enough to read it.
@ $B275 label=End_Fight_GameOverDelay_Loop
  $B275,$03 Call #R$DAFF.
  $B278,$02 Decrease the frame counter by one and loop back to #R$B275 until
. about five seconds have passed.
  $B27A,$03 Jump to #R$DB2B.
N $B27D The player has won, so move on to the next opponent. The stage number
. keeps going up, but only bits 0-2 are used for the opponent so they start
. again from Yen-Pei after Li-Jen.
@ $B27D label=End_Fight_NextStage
  $B27D,$07 Add one to *#R$DB07.
  $B284,$03 Jump to #R$DB4C.

t $B287 Messaging: Winner
@ $B287 label=Messaging_Winner
D $B287 Printed by #R$B203 when someone has won a two-player game.
  $B287,$06 "#STR(#PC,$04,$06)".
N $B28D The number of the winner is written here.
  $B28D,$10 "#STR(#PC,$04,$10)".

t $B29D Messaging: Game Over
@ $B29D label=Messaging_GameOver
D $B29D Printed by #R$B203 when there are no lives left.
E $B29D View the equivalent data in;
. #LIST
. { #YAKF$AD42 }
. { #YAKFOTHER$DCC1@bank7 }
. LIST#
  $B29D,$09 "#STR(#PC,$04,$09)".

c $B2A6 Choose Opponent Move
@ $B2A6 label=Choose_Opponent_Move
D $B2A6 Decides what the opponent does next when it is controlled by the
. computer. This depends on how far away the player is, which way they are both
. facing and a random number.
R $B2A6 O:C Controls, with a bit set for each one in use: right, left, down, up and fire for bits 0-4
E $B2A6 View the equivalent code in;
. #LIST
. { #YAKF$E38C }
. { #YAKFOTHER$F00B@bank7 }
. LIST#
N $B2A6 Find out which side of the player the opponent is on.
  $B2A6,$05 Fetch the player's horizontal position into #REGd and #REGh.
  $B2AB,$05 Fetch the opponent's horizontal position into #REGl and #REGe.
  $B2B0,$02 Set the side to #N($00), for the opponent being on the right.
  $B2B2,$03 Jump to #R$B2B8 if this is correct.
  $B2B5,$01 Set the side to #N($01), for the opponent being on the left.
  $B2B6,$02 Work out the distance the other way around. This isn't used.
N $B2B8 Keep the side for later, as it also changes how close the player needs
. to be.
@ $B2B8 label=Choose_Opponent_Move_SetSide
  $B2B8,$04 Write the side to *#R$B329.
  $B2BC,$06 Jump to #R$B2CD if the opponent is facing the player.
N $B2C2 The opponent has their back to the player, so turn them around.
  $B2C2,$05 Fetch *#R$BF6E, and set the controls to right.
  $B2C7,$03 Jump to #R$B2CC if the opponent is facing left.
  $B2CA,$02 Set the controls to left instead.
N $B2CC Turning around uses up the whole turn, so no move is picked.
@ $B2CC label=Choose_Opponent_Move_Return
  $B2CC,$01 Return.
N $B2CD See how far apart they are.
@ $B2CD label=Choose_Opponent_Move_Distance
  $B2CD,$08 Add #N$14 to both of the positions.
  $B2D5,$03 Take one from the other, and jump to #R$B2DA if the result is
. positive.
  $B2D8,$02 Work it out the other way around.
N $B2DA The distance is now positive, whichever side the opponent is on.
@ $B2DA label=Choose_Opponent_Move_TestDistance
  $B2DA,$01 Store the distance in #REGb.
  $B2DB,$05 Fetch the side which the opponent is on, and put the distance back
. in #REGa.
  $B2E0,$02 Jump to #R$B2E6 if the opponent is on the left.
  $B2E2,$02 Compare the distance to #N$1A.
  $B2E4,$02 Jump to #R$B2E8.
N $B2E6 The distance is a little longer from this side.
@ $B2E6 label=Choose_Opponent_Move_FromLeft
  $B2E6,$02 Compare the distance to #N$22.
N $B2E8 Both checks meet here, to pick which list of moves to use.
@ $B2E8 label=Choose_Opponent_Move_TestClose
  $B2E8,$02 Jump to #R$B2FB if the player is too far away to hit.
  $B2EA,$03 Point #REGde at the moves for when the player is close, in #R$B33A.
  $B2ED,$03 Fetch *#R$DB07.
  $B2F0,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B2F2,$04 Jump to #R$B307 if this isn't Li-Jen.
  $B2F6,$03 Li-Jen always uses the moves for when the player is further away.
  $B2F9,$02 Jump to #R$B307.
N $B2FB The player is too far away to hit.
@ $B2FB label=Choose_Opponent_Move_Far
  $B2FB,$03 Point #REGde at the moves for when the player is further away, in
. #R$B35A.
  $B2FE,$04 Test *#R$D58D.
  $B302,$05 Jump to #R$B315 with move #N$04 if the player is stunned, to walk up
. to them.
N $B307 The opponent waits between moves, so this call often returns straight
. past here with no controls in use.
@ $B307 label=Choose_Opponent_Move_Random
  $B307,$03 Call #R$B37A.
  $B30A,$01 Exchange the #REGde and #REGhl registers.
  $B30B,$03 Call #R$C71E.
  $B30E,$02,b$01 Keep only bits 0-4, for one of the #N$20 moves in the table.
  $B310,$05 Fetch this move from the table.
N $B315 Turn the move into a set of controls.
@ $B315 label=Choose_Opponent_Move_SetControls
  $B315,$03 Point #REGhl at #R$B32A.
  $B318,$01 Stash the move on the stack.
  $B319,$06 Jump to #R$B322 if the opponent is facing left.
  $B31F,$03 Point #REGhl at the controls for facing right instead.
N $B322 #REGhl is at the controls for the way that the opponent is facing, so
. forwards is always towards the player.
@ $B322 label=Choose_Opponent_Move_FetchControls
  $B322,$02 Set #REGd to #N$00.
  $B324,$04 Restore the move from the stack, and fetch the controls for it.
  $B328,$01 Return.

g $B329 Opponent Side Flag
@ $B329 label=OpponentSideFlag
D $B329 Is #N$01 when the opponent is to the left of the player.
B $B329,$01

b $B32A Table: Opponent Moves
@ $B32A label=Table_OpponentMoves
D $B32A The controls to use for each move, first facing left and then facing
. right. #R$B33A also uses a move #N($08), which is past the end. When facing
. left this is the same as move #N($00), but when facing right it is left and
. right together, which does nothing.
N $B32A Facing left.
  $B32A,$01 Second attack: fire.
  $B32B,$01 First attack: up and left.
  $B32C,$01 Third attack: down and left.
  $B32D,$01 Crouch: down.
  $B32E,$01 Walk: left.
  $B32F,$01 High weapon: up.
  $B330,$01 Middle weapon: left and fire.
  $B331,$01 Low weapon: down and fire.
N $B332 Facing right.
  $B332,$01 Second attack: fire.
  $B333,$01 First attack: up and right.
  $B334,$01 Third attack: down and right.
  $B335,$01 Crouch: down.
  $B336,$01 Walk: right.
  $B337,$01 High weapon: up.
  $B338,$01 Middle weapon: right and fire.
  $B339,$01 Low weapon: down and fire.

b $B33A Table: Random Moves
@ $B33A label=Table_RandomMoves
D $B33A The moves for #R$B2A6 to pick from at random. There are #N$20 in each
. list, so the more times that a move is listed, the more likely it is to be
. picked. See #R$B32A for the controls which each one uses.
.
. #TABLE(default,centre,centre,centre,centre)
. { =h Move | =h Name | =h Times when close | =h Times when further away }
. { #N$00 | Second attack | #N$06 | #N$00 }
. { #N$01 | First attack | #N$05 | #N$00 }
. { #N$02 | Third attack | #N$08 | #N$00 }
. { #N$03 | Crouch | #N$06 | #N$00 }
. { #N$04 | Walk | #N$07 | #N$10 }
. { #N$05 | High weapon | #N$00 | #N$04 }
. { #N$06 | Middle weapon | #N$00 | #N$04 }
. { #N$07 | Low weapon | #N$00 | #N$04 }
. { #N$08 | Past the end of the table | #N$00 | #N$04 }
. TABLE#
E $B33A View the equivalent data in;
. #LIST
. { #YAKF$772E }
. { #YAKFOTHER$BAFC }
. LIST#
N $B33A These are for when the player is close enough to hit.
  $B33A,$20,$08
N $B35A These are for when the player is further away. Li-Jen always uses these.
@ $B35A label=Table_RandomMoves_Far
  $B35A,$20,$08

c $B37A Opponent Wait
@ $B37A label=Opponent_Wait
D $B37A Makes the opponent stand still for a short random time between moves.
. This returns past the caller with no controls in use until they are ready.
E $B37A View the equivalent code in;
. #LIST
. { #YAKFOTHER$F160@bank7 }
. LIST#
  $B37A,$07 Jump to #R$B391 if the opponent isn't standing still, as they are in
. the middle of a move.
  $B381,$06 Decrease *#R$B395 by one, and jump to #R$B391 if it isn't #N$00 yet.
  $B387,$01 Stash the timer pointer on the stack.
  $B388,$03 Call #R$C71E.
  $B38B,$01 Restore the timer pointer from the stack.
  $B38C,$02,b$01 Keep only bits 0-2.
  $B38E,$02 Set the timer to between #N$01 and #N$08 for next time.
  $B390,$01 Return, so that a move is chosen.
N $B391 It isn't time for a new move yet.
@ $B391 label=Opponent_Wait_NoMove
  $B391,$01 Take the return address off the stack.
  $B392,$02 Set the controls to nothing.
  $B394,$01 Return past the caller.

g $B395 Opponent Wait Timer
@ $B395 label=OpponentWaitTimer
D $B395 Counts down until the opponent can move again.
B $B395,$01

u $B396
  $B396,$01

c $B397 Knock Player Back
@ $B397 label=Knock_Player_Back
D $B397 Moves the player by *#R$AF6C, as long as it keeps them on the screen.
  $B397,$03 Point #REGhl at the player's horizontal position.
  $B39A,$01 Fetch the position. This isn't used.
  $B39B,$04 Add *#R$AF6C to the position.
N $B39F Moving left adds a negative number, which always sets the carry flag
. unless the player is already right at the edge. That means that the player
. only ever moves right.
  $B39F,$01 Return if this has gone past #N$FF.
  $B3A0,$03 Return if this is not less than #N$DD.
  $B3A3,$03 Return if this is less than #N$14.
  $B3A6,$01 Write the new position.
  $B3A7,$01 Return.

c $B3A8 Make Click
@ $B3A8 label=Make_Click
D $B3A8 Flips the speaker, to make a single click.
  $B3A8,$03 Fetch *#R$AF6D.
  $B3AB,$02,b$01 Flip bit 4, which is the speaker.
  $B3AD,$03 Write it back to *#R$AF6D.
  $B3B0,$02 Send it to the speaker.
  $B3B2,$01 Return.

t $B3B3 Messaging: Controller Menu
@ $B3B3 label=Messaging_ControllerMenu
D $B3B3 Each line starts with the position to print it at.
E $B3B3 View the equivalent data in;
. #LIST
. { #YAKF$AD42 }
. { #YAKFOTHER$DE3C@bank7 }
. LIST#
B $B3B3,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B3B5,$0F "#STR(#PC,$04,$0F)".
B $B3C4,$01 Terminator.
B $B3C5,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B3C7,$19 "#STR(#PC,$04,$19)".
B $B3E0,$01 Terminator.
B $B3E1,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B3E3,$14 "#STR(#PC,$04,$14)".
B $B3F7,$01 Terminator.
B $B3F8,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B3FA,$14 "#STR(#PC,$04,$14)".
B $B40E,$01 Terminator.
B $B40F,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B411,$15 "#STR(#PC,$04,$15)".
B $B426,$01 Terminator.
B $B427,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B429,$13 "#STR(#PC,$04,$13)".
B $B43C,$01 Terminator.

t $B43D Messaging: Play Select
@ $B43D label=Messaging_PlaySelect
D $B43D Each line starts with the position to print it at.
B $B43D,$01 Terminator.
B $B43E,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B440,$0B "#STR(#PC,$04,$0B)".
B $B44B,$01 Terminator.
B $B44C,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B44E,$0D "#STR(#PC,$04,$0D)".
B $B45B,$01 Terminator.
B $B45C,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B45E,$0D "#STR(#PC,$04,$0D)".
B $B46B,$01 Terminator.

t $B46C Messaging: Select Second Player
@ $B46C label=Messaging_SelectSecondPlayer
D $B46C Each line starts with the position to print it at.
B $B46C,$01 Terminator.
B $B46D,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B46F,$12 "#STR(#PC,$04,$12)".
B $B481,$01 Terminator.
B $B482,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B484,$0A "#STR(#PC,$04,$0A)".
B $B48E,$01 Terminator.
B $B48F,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B491,$0B "#STR(#PC,$04,$0B)".
B $B49C,$01 Terminator.
B $B49D,$02 Column #N(#PEEK(#PC)), row #N(#PEEK(#PC+$01)).
  $B49F,$0A "#STR(#PC,$04,$0A)".
B $B4A9,$01 Terminator.
B $B4AA,$01 Terminator.

c $B4AB Print Menu
@ $B4AB label=Print_Menu
D $B4AB Prints each line of a menu.
R $B4AB HL Pointer to the byte before the first line
E $B4AB View the equivalent code in;
. #LIST
. { #YAKFOTHER$AA3D }
. LIST#
  $B4AB,$01 Move on to the next byte.
  $B4AC,$04 Return if this is another terminator, as the menu is finished.
  $B4B0,$04 Fetch the column and the row, and move on to the text.
  $B4B4,$01 Stash the text pointer on the stack.
  $B4B5,$04 Call #R$DAA6 for this position.
N $B4B9 The print routine changes #REGhl, so the text pointer is kept on the
. stack between characters.
@ $B4B9 label=Print_Menu_Text_Loop
  $B4B9,$01 Restore the text pointer from the stack.
  $B4BA,$05 Jump to #R$B4AB if this is the terminator for the line.
  $B4BF,$01 Move on to the next character.
  $B4C0,$01 Stash the text pointer on the stack.
  $B4C1,$03 Call #R$DAB1.
  $B4C4,$02 Jump to #R$B4B9.

c $B4C6 Select Controls
@ $B4C6 label=Select_Controls
D $B4C6 Shows the controller menu, and waits for the player to pick a control
. method.
E $B4C6 View the equivalent code in;
. #LIST
. { #YAKF$B7AA }
. { #YAKFOTHER$B34C }
. LIST#
  $B4C6,$04 Call #R$ACC6.
  $B4CA,$06 Call #R$B4AB for #R$B3B3.
  $B4D0,$03 Call #R$B522.
  $B4D3,$03 Set the port for the keys "1" to "5" in #REGbc.
N $B4D6 The keyboard is read once per frame, until the player has made a choice.
@ $B4D6 label=Select_Controls_Loop
  $B4D6,$03 Call #R$DAFF.
  $B4D9,$02 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. TABLE#
  $B4DB,$01 Flip the bits, so that they are set when a key is pressed.
  $B4DC,$02,b$01 Keep only bits 0-3, for the keys "1" to "4".
  $B4DE,$02 Jump to #R$B4D6 until one of them is pressed.
  $B4E0,$03 Write the choice to *#R$DB08.
  $B4E3,$01 Return.

c $B4E4 Select Players
@ $B4E4 label=Select_Players
D $B4E4 Asks for one or two players. For two players, it also asks for the
. opponent which the second player will be.
E $B4E4 View the equivalent code in;
. #LIST
. { #YAKF$B816 }
. { #YAKF$B81A }
. { #YAKFOTHER$B34C }
. LIST#
  $B4E4,$04 Call #R$ACC6.
  $B4E8,$06 Call #R$B4AB for #R$B43D.
  $B4EE,$03 Call #R$B522.
  $B4F1,$03 Set the port for the keys "1" to "5" in #REGbc.
N $B4F4 The keyboard is read once per frame, until the player has made a choice.
@ $B4F4 label=Select_Players_Loop
  $B4F4,$03 Call #R$DAFF.
  $B4F7,$02 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. TABLE#
  $B4F9,$01 Flip the bits, so that they are set when a key is pressed.
  $B4FA,$02,b$01 Keep only bits 0-1, for the keys "1" and "2".
  $B4FC,$02 Jump to #R$B4F4 until one of them is pressed.
  $B4FE,$02 Move the bit for "2" into bit 0.
  $B500,$04 Write this to *#R$DB2A, and return if it is a one-player game.
N $B504 Ask which opponent the second player will be.
  $B504,$04 Call #R$ACC6.
  $B508,$06 Call #R$B4AB for #R$B46C.
  $B50E,$03 Call #R$B522.
  $B511,$03 Set the port for the keys "1" to "5" in #REGbc.
N $B514 The keyboard is read once per frame, until the player has made a choice.
@ $B514 label=Select_Players_Opponent_Loop
  $B514,$03 Call #R$DAFF.
  $B517,$02 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. TABLE#
  $B519,$01 Flip the bits, so that they are set when a key is pressed.
  $B51A,$02,b$01 Keep only bits 0-2, for the keys "1" to "3".
  $B51C,$02 Jump to #R$B514 until one of them is pressed.
  $B51E,$03 Write the choice to *#R$DB29.
  $B521,$01 Return.

c $B522 Pause
@ $B522 label=Pause
D $B522 Waits for one second.
  $B522,$02 Set a counter of #N$32 frames in #REGb.
N $B524 The menus use this before they read the keyboard, which gives the player
. time to let go of a key from the last one.
@ $B524 label=Pause_Loop
  $B524,$03 Call #R$DAFF.
  $B527,$02 Decrease the frame counter by one and loop back to #R$B524 until one
. second has passed.
  $B529,$01 Return.

g $B52A Weapon Status
@ $B52A label=WeaponStatus
D $B52A The state of the opponent's weapon.
B $B52A,$01 Attack pose timer.
@ $B52B label=WeaponStatus_Sprite
B $B52B,$01 Sprite ID of the weapon.
@ $B52C label=WeaponStatus_Timer
B $B52C,$01 Counts down until the weapon moves again.
@ $B52D label=WeaponStatus_InUse
B $B52D,$01 Set when a weapon is in use.
@ $B52E label=WeaponStatus_PigtailCanHit
B $B52E,$01 Set until the pigtail has hit the player.
@ $B52F label=WeaponStatus_Pose
B $B52F,$01 Sprite ID of the attack pose.
@ $B530 label=WeaponStatus_PigtailPosition
B $B530,$01 Horizontal position of where the pigtail joins on.
@ $B531 label=WeaponStatus_PigtailStep
B $B531,$01 Position in the table of pigtail lengths.
N $B532 There is one flag here for each opponent after Yen-Pei, set when their
. weapon is in use.
@ $B532 label=WeaponStatus_Flags
B $B532,$07,$01
B $B539,$01 Terminator.

w $B53A Jump Table: Move Weapon
@ $B53A label=JumpTable_MoveWeapon
D $B53A The routine which moves the weapon for each opponent after Yen-Pei.
  $B53A,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B53C,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B53E,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B540,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B542,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B544,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B546,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).

c $B548 Initialise Weapon
@ $B548 label=Initialise_Weapon
D $B548 Clears the state of the opponent's weapon.
  $B548,$05 Point #REGhl at #R$B52A with a counter of #N$0F bytes in #REGb.
N $B54D This covers the whole of the weapon status, and the flags for each
. weapon.
@ $B54D label=Initialise_Weapon_Loop
  $B54D,$03 Write #N$00 to this byte and move on to the next one.
  $B550,$02 Decrease the byte counter by one and loop back to #R$B54D until all
. of them are clear.
  $B552,$02 Write the terminator after the flags.
  $B554,$05 Write #N$03 to *#R$B52C.
  $B559,$01 Return.

b $B55A Graphics: Pigtail
@ $B55A label=Graphics_Pigtail
D $B55A The weapon of Yen-Pei. There is a graphic for each length, and the end
. which joins on to the head is trimmed by #R$B71D.
  $B55A,$01 Width in bytes.
  $B55B,$01 Height in pixels.
  $B55C,$06,$02 #UDGARRAY$02,$47,,$02($B55C-$B55D-$01){,,$20,$06}(pigtail-1)
@ $B562 label=Graphics_Pigtail_SecondLength
  $B562,$01 Width in bytes.
  $B563,$01 Height in pixels.
  $B564,$0C,$04 #UDGARRAY$04,$47,,$04($B564-$B567-$01){,,$40,$06}(pigtail-2)
@ $B570 label=Graphics_Pigtail_ThirdLength
  $B570,$01 Width in bytes.
  $B571,$01 Height in pixels.
  $B572,$12,$06 #UDGARRAY$06,$47,,$06($B572-$B577-$01){,,$60,$06}(pigtail-3)
@ $B584 label=Graphics_Pigtail_FourthLength
  $B584,$01 Width in bytes.
  $B585,$01 Height in pixels.
  $B586,$18,$08 #UDGARRAY$08,$47,,$08($B586-$B58D-$01){,,$80,$06}(pigtail-4)
@ $B59E label=Graphics_Pigtail_FifthLength
  $B59E,$01 Width in bytes.
  $B59F,$01 Height in pixels.
  $B5A0,$1E,$0A #UDGARRAY$0A,$47,,$0A($B5A0-$B5A9-$01){,,$A0,$06}(pigtail-5)
@ $B5BE label=Graphics_Pigtail_SixthLength
  $B5BE,$01 Width in bytes.
  $B5BF,$01 Height in pixels.
  $B5C0,$24,$0C #UDGARRAY$0C,$47,,$0C($B5C0-$B5CB-$01){,,$C0,$06}(pigtail-6)
@ $B5E4 label=Graphics_Pigtail_SeventhLength
  $B5E4,$01 Width in bytes.
  $B5E5,$01 Height in pixels.
  $B5E6,$2A,$0E #UDGARRAY$0E,$47,,$0E($B5E6-$B5F3-$01){,,$E0,$06}(pigtail-7)

b $B610 Table: Pigtail Positions
@ $B610 label=Table_PigtailPositions
D $B610 Where the pigtail joins on to each frame of Yen-Pei.
  $B610,$16,$02

b $B626 Table: Pigtail Lengths
@ $B626 label=Table_PigtailLengths
D $B626 The lengths for the pigtail to go through as it waves.
  $B626,$05,$01

u $B62B
  $B62B,$01

g $B62C Pigtail Direction
@ $B62C label=PigtailDirection
D $B62C Is #N$00 when the pigtail points right, or #N$01 when it points left.
B $B62C,$01

g $B62D Pigtail Length
@ $B62D label=PigtailLength
D $B62D How long the pigtail is at the moment.
B $B62D,$01

g $B62E Pigtail Timer
@ $B62E label=PigtailTimer
D $B62E Counts down until the pigtail moves again.
B $B62E,$01

c $B62F Update Pigtail
@ $B62F label=Update_Pigtail
D $B62F Moves and redraws the pigtail of Yen-Pei.
  $B62F,$05 Write #N$01 to *#R$B62E.
  $B634,$04 Write #N$00 to the horizontal position of the weapon.
  $B638,$09 Write #N$00 to *#R$B531, *#R$B62C and *#R$B52D.
N $B641 This part is called on every turn of a fight, but the pigtail only moves
. on every third one.
@ $B641 label=Update_Pigtail_Tick
  $B641,$05 Decrease *#R$B62E by one, and return if it isn't #N$00 yet.
  $B646,$02 Reset the timer to #N$03.
N $B648 This part is also used whenever the opponent changes frame, so that the
. pigtail stays joined on to the head.
@ $B648 label=Update_Pigtail_Draw
  $B648,$03 Fetch *#R$DB07.
  $B64B,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B64D,$01 Return if this isn't Yen-Pei.
N $B64E Find where the pigtail joins on to the current frame.
  $B64E,$05 Take #N$2B from the opponent's sprite ID, to get the frame number.
  $B653,$08 Point #REGhl at the position for this frame in #R$B610.
  $B65B,$03 Fetch the opponent's horizontal position.
  $B65E,$02,b$01 Round it down to a whole character.
  $B660,$01 Store this in #REGc.
  $B661,$04 Add the horizontal offset and write it to *#R$B530.
  $B665,$06 Jump to #R$B689 if the opponent is facing right.
N $B66B The offset is for facing right, so take it from the width of the frame
. when facing left.
  $B66B,$01 Store the horizontal offset in #REGb.
  $B66C,$03 Fetch the opponent's sprite ID.
  $B66F,$0B Point #REGix at this sprite in #R$AEE1.
  $B67A,$06 Fetch the address of its graphics into #REGde.
  $B680,$04 Fetch the width in bytes and multiply it by #N$08.
  $B684,$05 Take off the offset, add the opponent's position and write this to
. *#R$B530.
N $B689 The pigtail can point either way, whichever way Yen-Pei is facing.
@ $B689 label=Update_Pigtail_SetPosition
  $B689,$04 Test *#R$B62C.
  $B68D,$04 Copy *#R$B530 to #REGb.
  $B691,$02 Jump to #R$B6A5 if the pigtail points right.
N $B693 The pigtail points left, so its position is where the far end is.
  $B693,$08 Multiply *#R$B62D by #N$10 and store it in #REGc.
  $B69B,$04 Take this away from the position, after adding #N$08.
  $B69F,$01 Store the new position in #REGb.
  $B6A0,$03 Jump to #R$B6F1 if this is off the screen.
  $B6A3,$02 Jump to #R$B6B0.
N $B6A5 The pigtail points right, so this only needs to make sure that the far
. end is still on the screen.
@ $B6A5 label=Update_Pigtail_PointsRight
  $B6A5,$08 Multiply *#R$B62D by #N$10 and add the position.
  $B6AD,$03 Jump to #R$B6F1 if this is off the screen.
N $B6B0 The whole pigtail fits on the screen, so it can be drawn here.
@ $B6B0 label=Update_Pigtail_WritePosition
  $B6B0,$04 Write the horizontal position of the pigtail.
  $B6B4,$08 Add the vertical offset to the opponent's position, and write it as
. the vertical position of the pigtail.
  $B6BC,$03 Call #R$B710.
  $B6BF,$08 Set the sprite for the pigtail length in *#R$B62D, where the first
. is #SPRITE$37.
  $B6C7,$07 Jump to #R$B771 if *#R$B52D is set.
N $B6CE The pigtail isn't being used as a weapon, so it just waves around.
  $B6CE,$03 Point #REGhl at #R$B626.
  $B6D1,$04 Move on from *#R$B531 to the next step.
  $B6D5,$04 Jump to #R$B6E2 if this isn't the end of the table.
  $B6D9,$03 Fetch *#R$B62C.
  $B6DC,$02,b$01 Flip bit 0, to point the other way.
  $B6DE,$03 Write it back to *#R$B62C.
  $B6E1,$01 Go back to the first step.
N $B6E2 The step has been settled, so use it to pick how long the pigtail is
. next.
@ $B6E2 label=Update_Pigtail_SetLength
  $B6E2,$03 Write the step to *#R$B531.
  $B6E5,$08 Fetch the length for this step from the table and write it to
. *#R$B62D.
  $B6ED,$03 Call #R$B71D.
  $B6F0,$01 Return.
N $B6F1 The pigtail would go off the screen, so move on to the next step without
. drawing it.
@ $B6F1 label=Update_Pigtail_OffScreen
  $B6F1,$07 Jump to #R$B771 if *#R$B52D is set.
  $B6F8,$03 Point #REGhl at #R$B626.
  $B6FB,$04 Move on from *#R$B531 to the next step.
  $B6FF,$04 Jump to #R$B70C if this isn't the end of the table.
  $B703,$03 Fetch *#R$B62C.
  $B706,$02,b$01 Flip bit 0, to point the other way.
  $B708,$03 Write it back to *#R$B62C.
  $B70B,$01 Go back to the first step.
N $B70C Only the step is kept. The length changes the next time that the pigtail
. can be drawn.
@ $B70C label=Update_Pigtail_OffScreen_SetStep
  $B70C,$03 Write the step to *#R$B531.
  $B70F,$01 Return.
N $B710 The graphics are changed by the trimming at #R$B71D, so this puts them
. back to how they were.
@ $B710 label=Update_Pigtail_RestoreGraphics
  $B710,$04 Call #R$B740 and return if there is no pigtail on the screen.
  $B714,$08 Write #N($0E), #N$DB and #N$70 to the three rows of this column.
  $B71C,$01 Return.
N $B71D Sprites are drawn at whole characters, so trim the end which joins on to
. the head to make the pigtail move more smoothly.
@ $B71D label=Update_Pigtail_TrimGraphics
  $B71D,$04 Call #R$B740 and return if there is no pigtail on the screen.
  $B721,$03 Fetch the horizontal position of the pigtail.
  $B724,$02,b$01 Keep only bits 0-2, for the number of pixels past a whole
. character.
  $B726,$02 Store this in #REGb, and return if it is zero.
  $B728,$01 Start with an empty mask.
N $B729 The mask needs one bit for each pixel past a whole character.
@ $B729 label=Update_Pigtail_TrimGraphics_Mask_Loop
  $B729,$02 Move a set bit into the right of the mask.
  $B72B,$02 Decrease the pixel counter by one and loop back to #R$B729 until it
. is zero.
  $B72D,$01 Store the mask in #REGc.
  $B72E,$06 Jump to #R$B737 if the pigtail points right.
  $B734,$03 Flip the mask.
N $B737 The mask is now for the correct end of the pigtail.
@ $B737 label=Update_Pigtail_TrimGraphics_Rows
  $B737,$02 Set a counter of #N$03 rows.
N $B739 The pigtail is only three pixel rows high.
@ $B739 label=Update_Pigtail_TrimGraphics_Rows_Loop
  $B739,$03 Trim this row.
  $B73C,$01 Move down one row.
  $B73D,$02 Decrease the row counter by one and loop back to #R$B739 until all
. of them are done.
  $B73F,$01 Return.
N $B740 Find the column of the graphics which joins on to the head. This returns
. with the zero flag set if there isn't a pigtail.
@ $B740 label=Update_Pigtail_FindColumn
  $B740,$05 Return if the weapon's sprite ID is #N$00.
  $B745,$08 Point #REGhl at this sprite in #R$AEE1.
  $B74D,$04 Fetch the address of its graphics into #REGhl.
  $B751,$01 Fetch the width in bytes.
  $B752,$02 Move past the width and the height.
  $B754,$03 Store the width in #REGde, which is also how far it is to the next
. row.
  $B757,$06 Jump to #R$B75F if the pigtail points right, as this is the first
. column.
  $B75D,$02 Move to the last column.
N $B75F There is a pigtail, so let the caller know.
@ $B75F label=Update_Pigtail_FindColumn_Return
  $B75F,$03 Reset the zero flag.
  $B762,$01 Return.

b $B763 Table: Pigtail Attack Lengths
@ $B763 label=Table_PigtailAttackLengths
D $B763 The lengths for the pigtail to go through when it is used as a weapon.
  $B763,$0E,$01

c $B771 Attack With Pigtail
@ $B771 label=Attack_With_Pigtail
D $B771 Extends the pigtail, and checks if the end of it has touched the player.
  $B771,$07 Move *#R$B531 on to the next step.
  $B778,$08 Fetch the length for this step from #R$B763.
  $B780,$04 Jump to #R$B7CE if this is the end of the table.
  $B784,$03 Write the length to *#R$B62D.
  $B787,$03 Call #R$B71D.
  $B78A,$05 Return if *#R$B52E is not set, as it has already hit the player.
  $B78F,$05 Fetch the length which is on the screen.
  $B794,$03 Return if this is less than #N$04.
N $B797 Look at the screen just past the end of the pigtail, on the row above
. it.
  $B797,$03 Point #REGhl at #R$AD60.
  $B79A,$02 Store the width of the pigtail in bytes in #REGb.
  $B79C,$04 Fetch the pigtail's vertical position, and move up by one row.
  $B7A0,$05 Move to the entry for this row in the table.
  $B7A5,$04 Fetch the screen address of the row.
  $B7A9,$0D Add the column which the pigtail is in.
  $B7B6,$03 Store the width of the pigtail in #REGde.
  $B7B9,$02 Use the left half of the byte when facing left.
  $B7BB,$06 Jump to #R$B7C4 if the opponent is facing left.
  $B7C1,$02 Use the right half of the byte when facing right.
  $B7C3,$01 Move to the far end of the pigtail.
N $B7C4 #REGhl is now at the far end of the pigtail, on the row above it. #REGb
. picks one half of this byte.
@ $B7C4 label=Attack_With_Pigtail_TestHit
  $B7C4,$03 Return if there is nothing there.
  $B7C7,$04 Write #N$00 to *#R$B52E, so that it can only hit the player once.
  $B7CB,$03 Jump to #R$C47A.
N $B7CE The attack is over, so the pigtail goes back to waving around.
@ $B7CE label=Attack_With_Pigtail_Finished
  $B7CE,$06 Write #N$00 to *#R$B52D and *#R$B531.
  $B7D4,$04 Write #N$01 to *#R$B62D.
  $B7D8,$03 Fetch *#R$B62C.
  $B7DB,$02,b$01 Flip bit 0, to point behind the opponent again.
  $B7DD,$03 Write it back to *#R$B62C.
  $B7E0,$05 Put the opponent back to the #SPRITE$2B frame.
  $B7E5,$03 Call #R$BE94.
  $B7E8,$03 Jump to #R$B648.

c $B7EB Start Pigtail Attack
@ $B7EB label=StartAttack_Pigtail
D $B7EB Turns the pigtail of Yen-Pei to face forwards, ready to attack.
  $B7EB,$03 Fetch *#R$BF6E.
  $B7EE,$02,b$01 Flip bit 0, as the pigtail uses the opposite values for left
. and right.
  $B7F0,$03 Write this to *#R$B62C.
  $B7F3,$06 Set the opponent to the attack pose in *#R$B52F.
  $B7F9,$03 Call #R$BE94.
  $B7FC,$04 Write #N$00 to *#R$B531.
  $B800,$07 Write #N$01 to *#R$B62D and *#R$B52E.
  $B807,$03 Jump to #R$B648.

c $B80A Test Weapon Ready
@ $B80A label=Test_Weapon_Ready
D $B80A Clears the flag for the move. This returns past the caller if a weapon
. is already in use.
R $B80A HL Pointer to the flag for the move
R $B80A O:A The current opponent
  $B80A,$02 Clear the flag for the move.
  $B80C,$04 Test *#R$B52D.
  $B810,$01 Take the return address off the stack.
  $B811,$01 Return past the caller if a weapon is already in use.
  $B812,$01 Put the return address back on the stack.
  $B813,$03 Fetch *#R$DB07.
  $B816,$02,b$01 Keep only bits 0-2, for the current opponent.
  $B818,$01 Return.

c $B819 Opponent: Start High Weapon
@ $B819 label=Opponent_StartWeapon_High
D $B819 Starts the high weapon attack.
  $B819,$06 Call #R$B80A with #REGhl pointing at #R$C123.
  $B81F,$04 Use the #SPRITE$31 frame for the attack pose, with the weapon at a
. height of #N$80.
  $B823,$02 Jump to #R$B83B.

c $B825 Opponent: Start Middle Weapon
@ $B825 label=Opponent_StartWeapon_Middle
D $B825 Starts the middle weapon attack.
  $B825,$06 Call #R$B80A with #REGhl pointing at #R$C124.
  $B82B,$04 Use the #SPRITE$32 frame for the attack pose, with the weapon at a
. height of #N$82.
  $B82F,$02 Jump to #R$B83B.

c $B831 Opponent: Start Low Weapon
@ $B831 label=Opponent_StartWeapon_Low
D $B831 Starts the low weapon attack.
E $B831 Continue on to #R$B83B.
  $B831,$06 Call #R$B80A with #REGhl pointing at #R$C125.
  $B837,$04 Use the #SPRITE$33 frame for the attack pose, with the weapon at a
. height of #N$97.

c $B83B Start Weapon
@ $B83B label=Start_Weapon
D $B83B Puts the opponent into their attack pose, and jumps to the routine which
. starts their weapon.
R $B83B A The current opponent
R $B83B B Sprite ID of the attack pose
R $B83B C Vertical position of the weapon
  $B83B,$03 Store the current opponent in #REGde.
  $B83E,$05 Return if *#R$B52D is already set.
  $B843,$05 Write #N$01 to *#R$B52D.
  $B848,$08 Fetch the address of the routine for this opponent from #R$B888.
  $B850,$01 Stash the address on the stack.
  $B851,$04 Write the attack pose to *#R$B52F.
  $B855,$05 Set the opponent to the #SPRITE$35 frame, which is them getting
. ready to attack.
  $B85A,$07 Write the height of the weapon to its vertical position, and to
. *#R$B899.
  $B861,$04 Fetch the opponent's horizontal position.
  $B865,$06 Copy *#R$BF6E to *#R$B898.
  $B86B,$03 Jump to #R$B872 if the opponent is facing left.
  $B86E,$04 Start the weapon #N$10 pixels further to the right.
N $B872 The starting position is now right for either direction.
@ $B872 label=Start_Weapon_SetPosition
  $B872,$04 Write the horizontal position of the weapon.
  $B876,$05 Write #N$07 to *#R$B52A.
  $B87B,$04 Hide the weapon for now.
  $B87F,$04 Write #N$01 to *#R$BC6F.
  $B883,$03 Call #R$BE94.
  $B886,$02 Restore the address of the routine from the stack and jump to it.

w $B888 Jump Table: Start Weapon
@ $B888 label=JumpTable_StartWeapon
D $B888 The routine which starts the weapon for each opponent.
  $B888,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B88A,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B88C,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B88E,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B890,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B892,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B894,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $B896,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).

g $B898 Weapon Direction
@ $B898 label=WeaponDirection
D $B898 Which way the weapon is moving. This is #N$00 for left and #N$01 for
. right, except for the lightning where it's the other way around.
B $B898,$01

g $B899 Weapon Vertical Position
@ $B899 label=WeaponVerticalPosition
D $B899 The height at which the weapon is flying.
B $B899,$01

c $B89A Start Fan
@ $B89A label=Start_Fan
D $B89A Sets up the fan for Lan-Fang.
E $B89A View the equivalent code in;
. #LIST
. { #YAKF$F139 }
. { #YAKFOTHER$ED60@bank7 }
. LIST#
  $B89A,$05 Set the flag for the fan in #R$B532.
  $B89F,$08 Jump to #R$B8A9 with #SPRITE$0A if the opponent is facing right.
  $B8A7,$02 Use #SPRITE$0E when facing left.
N $B8A9 This is the first of the four frames for the direction that the fan is
. going.
@ $B8A9 label=Start_Fan_SetSprite
  $B8A9,$03 Write the sprite ID to *#R$B52B.
  $B8AC,$07 Write #N$00 to *#R$B9D9 and *#R$B9DA.
  $B8B3,$08 Add #N$0A to *#R$B899.
  $B8BB,$01 Return.

c $B8BC Start Breath
@ $B8BC label=Start_Breath
D $B8BC Sets up the breath for Po-Chin.
  $B8BC,$07 Jump to #R$BA39 if the player is already stunned.
  $B8C3,$05 Set the flag for the breath in #R$B533.
  $B8C8,$08 Jump to #R$B8D2 with #SPRITE$12 if the opponent is facing right.
  $B8D0,$02 Use #SPRITE$13 when facing left.
N $B8D2 The breath only has one sprite for each direction.
@ $B8D2 label=Start_Breath_SetSprite
  $B8D2,$03 Write the sprite ID to *#R$B52B.
  $B8D5,$08 Move the breath #N$09 pixels to the right.
  $B8DD,$01 Return.

c $B8DE Start Mask
@ $B8DE label=Start_Mask
D $B8DE Sets up the mask for Wen-Hu.
  $B8DE,$05 Set the flag for the mask in #R$B534.
  $B8E3,$03 Set the mask to move upwards.
  $B8E6,$03 Call #R$C71E.
  $B8E9,$02,b$01 Keep only bit 7.
  $B8EB,$03 Set this as the horizontal direction in *#R$BA59.
  $B8EE,$05 Write #SPRITE$18 to *#R$B52B.
  $B8F3,$04 The mask only goes up at first, so clear *#R$BA5A.
  $B8F7,$01 Return.

c $B8F8 Start Boomerang
@ $B8F8 label=Start_Boomerang
D $B8F8 Sets up the boomerang for Wei-Chin.
  $B8F8,$05 Set the flag for the boomerang in #R$B535.
  $B8FD,$05 Write #SPRITE$14 to *#R$B52B.
  $B902,$08 Move the boomerang #N$0C pixels to the right.
  $B90A,$0A Write #N$00 to *#R$B9D9, *#R$B9DA and *#R$BAD5.
  $B914,$01 Return.

c $B915 Start Knife
@ $B915 label=Start_Knife
D $B915 Sets up the knife for Mei-Ling.
  $B915,$05 Set the flag for the knife in #R$B536.
  $B91A,$08 Jump to #R$B924 with #SPRITE$19 if the opponent is facing right.
  $B922,$02 Use #SPRITE$1A when facing left.
N $B924 The knife only has one sprite for each direction.
@ $B924 label=Start_Knife_SetSprite
  $B924,$03 Write the sprite ID to *#R$B52B.
  $B927,$08 Move the knife #N$0B pixels to the right.
  $B92F,$01 Return.

c $B930 Start Bomb
@ $B930 label=Start_Bomb
D $B930 Sets up the bomb for Han-Chen, and works out how far to throw it.
  $B930,$05 Set the flag for the bomb in #R$B537.
  $B935,$05 Write #SPRITE$1B to *#R$B52B.
  $B93A,$05 Set the vertical position of the bomb to #N$76.
N $B93F The bomb moves #N$04 pixels sideways on each turn, and spends half of
. the turns going up and the other half coming down. The number of turns is
. worked out from the distance between the opponent and the player, so that it
. lands where the player is.
  $B93F,$04 Fetch the opponent's horizontal position.
  $B943,$04 Fetch the player's horizontal position.
  $B947,$03 Work out the distance, and jump to #R$B94C if it is positive.
  $B94A,$02 Work it out the other way around.
N $B94C The direction doesn't matter here, only how far the bomb has to go.
@ $B94C label=Start_Bomb_SetCounters
  $B94C,$04 Divide the distance by #N$04.
  $B950,$02,b$01 Make this an even number, as the counters go down by #N$02 each
. time.
  $B952,$06 Write this to *#R$B962 and *#R$B963.
  $B958,$05 Write #N$05 to *#R$BBC8.
  $B95D,$04 Write #N$00 to *#R$BB38.
  $B961,$01 Return.

g $B962 Bomb Rise Counter
@ $B962 label=BombRiseCounter
D $B962 How long the bomb goes up for.
B $B962,$01

g $B963 Bomb Fall Counter
@ $B963 label=BombFallCounter
D $B963 How long the bomb comes down for.
B $B963,$01

c $B964 Start Lightning
@ $B964 label=Start_Lightning
D $B964 Sets up the lightning for Li-Jen, and aims it at the player.
  $B964,$05 Set the flag for the lightning in #R$B538.
  $B969,$05 Set the vertical position of the lightning to #N$40.
N $B96E Pick which side of the screen it comes from.
  $B96E,$03 Call #R$C71E.
  $B971,$02,b$01 Keep only bit 0.
  $B973,$02 Jump to #R$B97B if this is zero.
  $B975,$04 Start from the right, using #SPRITE$1D.
  $B979,$02 Jump to #R$B97F.
N $B97B Come from the left instead.
@ $B97B label=Start_Lightning_FromLeft
  $B97B,$04 Start from the left, using #SPRITE$1C.
N $B97F Both sides of the screen are set up in the same way from here.
@ $B97F label=Start_Lightning_SetPosition
  $B97F,$03 Write the horizontal position of the lightning.
  $B982,$07 Write the sprite ID to the weapon and to *#R$B52B.
N $B989 Work out the speed from how far away the player is, so that it comes
. down near them.
  $B989,$02 Set the direction to right.
  $B98B,$04 Fetch the player's horizontal position.
  $B98F,$04 Fetch the lightning's horizontal position.
  $B993,$04 Work out the distance, and jump to #R$B99A if the player is to the
. right.
  $B997,$01 Set the direction to left.
  $B998,$02 Work out the distance the other way around.
N $B99A The further away the player is, the faster the lightning has to move
. sideways.
@ $B99A label=Start_Lightning_Speed
  $B99A,$02 Start with a speed of #N$01.
N $B99C Every #N$14 pixels of distance makes the lightning one pixel faster.
@ $B99C label=Start_Lightning_Speed_Loop
  $B99C,$04 Jump to #R$B9A3 if there are less than #N$14 pixels left.
  $B9A0,$01 Increase the speed by one.
  $B9A1,$02 Jump back to #R$B99C.
N $B9A3 Store the speed and the direction.
@ $B9A3 label=Start_Lightning_Finished
  $B9A3,$04 Write the speed to *#R$B9B0.
  $B9A7,$04 Write the direction to *#R$B898.
  $B9AB,$04 Flash the border with #INK$07.
  $B9AF,$01 Return.

g $B9B0 Lightning Speed
@ $B9B0 label=LightningSpeed
D $B9B0 How many pixels the lightning moves sideways on each turn.
B $B9B0,$01

c $B9B1 Handler: Weapon
@ $B9B1 label=Handler_Weapon
D $B9B1 Moves the weapon of the current opponent every other time that it is
. called. Yen-Pei doesn't use this.
  $B9B1,$05 Return if this is the very first stage, as the pigtail isn't moved
. from here.
  $B9B6,$05 Return if *#R$B52D is not set.
  $B9BB,$05 Decrease *#R$B52C by one, and return if it isn't #N$00 yet.
  $B9C0,$02 Reset the timer to #N$02.
  $B9C2,$06 Point #REGhl at #R$B53A and #REGde at #R$B532.
N $B9C8 Find the weapon which is in use.
@ $B9C8 label=Handler_Weapon_Loop
  $B9C8,$04 Jump to #R$B9D1 if the flag for this weapon is set.
  $B9CC,$03 Move on to the next flag and the next routine.
  $B9CF,$02 Jump back to #R$B9C8.
N $B9D1 This is either the weapon or the terminator.
@ $B9D1 label=Handler_Weapon_Found
  $B9D1,$03 Return if this is the terminator.
  $B9D4,$05 Fetch the address of the routine and jump to it.

g $B9D9 Weapon Frame
@ $B9D9 label=WeaponFrame
D $B9D9 Which frame of the weapon's animation is being used.
B $B9D9,$01

g $B9DA Weapon Frame Direction
@ $B9DA label=WeaponFrameDirection
D $B9DA Whether the frames of the weapon are counting up or down.
B $B9DA,$01

c $B9DB Move Fan
@ $B9DB label=Move_Fan
D $B9DB Moves the fan and checks if it has hit the player. It spins as it goes.
E $B9DB View the equivalent code in;
. #LIST
. { #YAKF$F139 }
. { #YAKFOTHER$F2FD@bank7 }
. LIST#
  $B9DB,$03 Call #R$BC17.
  $B9DE,$05 Call #R$BC7A and jump to #R$B9EC if the fan has missed the player.
  $B9E3,$03 Call #R$C47A.
N $B9E6 The fan is finished with, as it has either hit the player or left the
. screen.
@ $B9E6 label=Move_Fan_Release
  $B9E6,$06 Jump to #R$BC05 with #REGhl pointing at #R$B532.
N $B9EC Keep the fan moving.
@ $B9EC label=Move_Fan_Sideways
  $B9EC,$05 Call #R$BC4D and jump to #R$B9E6 if the fan has left the screen.
  $B9F1,$03 Call #R$BC70.
N $B9F4 Go through the four frames in order, and then back again.
  $B9F4,$03 Point #REGhl at #R$B9D9.
  $B9F7,$06 Jump to #R$BA00 if *#R$B9DA is #N$00.
  $B9FD,$01 Go back one frame.
  $B9FE,$02 Jump to #R$BA01.
N $BA00 The frames are going forwards.
@ $BA00 label=Move_Fan_NextFrame
  $BA00,$01 Go forward one frame.
N $BA01 The frame has moved on in one direction or the other, so see if it has
. reached the end.
@ $BA01 label=Move_Fan_TestFirstFrame
  $BA01,$02 Jump to #R$BA0A if this isn't the first frame.
  $BA03,$02,b$01 Flip bit 0 of the direction, to go forwards.
  $BA05,$03 Write it to *#R$B9DA.
  $BA08,$02 Jump to #R$BA16.
N $BA0A Turn around at the other end too.
@ $BA0A label=Move_Fan_TestLastFrame
  $BA0A,$01 Store the direction in #REGb.
  $BA0B,$05 Jump to #R$BA16 if this isn't the last frame.
  $BA10,$01 Copy the direction back to #REGa.
  $BA11,$02,b$01 Flip bit 0 of the direction, to go backwards.
  $BA13,$03 Write it to *#R$B9DA.
N $BA16 The animation is ready for next time. The frames aren't all the same
. height, so the fan has to be moved to match.
@ $BA16 label=Move_Fan_SetFrame
  $BA16,$07 Add the frame to *#R$B52B, and write it to the weapon's sprite ID.
  $BA1D,$08 Point #REGhl at the height for this frame in #R$BA2D.
  $BA25,$07 Add this to *#R$B899 and write it as the vertical position of the
. fan.
  $BA2C,$01 Return.

b $BA2D Table: Fan Heights
@ $BA2D label=Table_FanHeights
D $BA2D Added to the vertical position of the fan for each frame, as they aren't
. all the same height.
  $BA2D,$04,$01

c $BA31 Move Breath
@ $BA31 label=Move_Breath
D $BA31 Moves the breath and checks if it has hit the player. This stuns the
. player for a while instead of taking any energy.
  $BA31,$03 Call #R$BC17.
  $BA34,$05 Call #R$BC4D and jump to #R$BA3F if the breath is still on the
. screen.
N $BA39 The breath is finished with. This is also used by #R$B8BC, if the player
. is already stunned when it starts.
@ $BA39 label=Move_Breath_Release
  $BA39,$06 Jump to #R$BC05 with #REGhl pointing at #R$B533.
N $BA3F See if it has hit the player.
@ $BA3F label=Move_Breath_TestHit
  $BA3F,$04 Call #R$BC7A and return if the breath has missed the player.
  $BA43,$05 Return if *#R$AF75 is not #N($00), as the player can't be hit.
N $BA48 This doesn't take any energy, but the player can't move for a while.
  $BA48,$03 Call #R$CA04.
  $BA4B,$03 Call #R$D58E.
  $BA4E,$03 Call #R$D9D9.
  $BA51,$05 Write #N$96 to *#R$D58D.
  $BA56,$02 Jump back to #R$BA39.

g $BA58 Mask Status
@ $BA58 label=MaskStatus
D $BA58 How the mask is moving.
B $BA58,$01 Vertical direction: #N$00 is down and #N$01 is up.
B $BA59,$01 Horizontal direction: #N$00 is left and #N$80 is right.
B $BA5A,$01 This is #N$00 until the mask has bounced for the first time.

c $BA5B Move Mask
@ $BA5B label=Move_Mask
D $BA5B Moves the mask and checks if it has hit the player. It bounces around
. the screen and sometimes changes direction at random. It doesn't go away after
. hitting the player, so it has to be knocked away.
  $BA5B,$03 Call #R$BC17.
N $BA5E Move up or down.
  $BA5E,$06 Point #REGhl at #R$BA58 and #REGde at the vertical position of the
. mask.
  $BA64,$05 Fetch the position, and jump to #R$BA6D if the mask is moving up.
  $BA69,$02 Move down by #N$02 pixels.
  $BA6B,$02 Jump to #R$BA6F.
N $BA6D The mask is moving up.
@ $BA6D label=Move_Mask_Up
  $BA6D,$02 Move up by #N$02 pixels.
N $BA6F Both directions join up here, to see if the mask needs to bounce.
@ $BA6F label=Move_Mask_SetVertical
  $BA6F,$01 Write the new vertical position.
  $BA70,$04 Jump to #R$BA7E if the mask isn't at the top.
N $BA74 The mask has got to the top or the bottom, so turn it around.
@ $BA74 label=Move_Mask_BounceVertical
  $BA74,$01 Fetch the vertical direction.
  $BA75,$02,b$01 Flip bit 0.
  $BA77,$01 Write it back.
  $BA78,$04 Write a value which isn't zero to *#R$BA5A, so that it
. moves sideways from now on.
  $BA7C,$02 Jump to #R$BA82.
N $BA7E It isn't at the top, so try the bottom.
@ $BA7E label=Move_Mask_TestBottom
  $BA7E,$04 Jump to #R$BA74 if the mask is at the bottom.
N $BA82 Now move left or right.
@ $BA82 label=Move_Mask_Sideways
  $BA82,$03 Fetch *#R$BA5A.
  $BA85,$03 Point #REGde at the horizontal position of the mask.
  $BA88,$03 Jump to #R$BA9A if the mask isn't moving sideways yet.
  $BA8B,$05 Jump to #R$BA96 if the horizontal direction is left.
  $BA90,$04 Move right by #N$05 pixels.
  $BA94,$02 Jump to #R$BA9A.
N $BA96 The mask is moving left.
@ $BA96 label=Move_Mask_Left
  $BA96,$04 Move left by #N$05 pixels.
N $BA9A Now see if it needs to bounce off the sides.
@ $BA9A label=Move_Mask_TestEdges
  $BA9A,$09 Jump to #R$BACB if the mask is at either side of the screen.
N $BAA3 Flicker the mask by hiding it every other time.
  $BAA3,$03 Fetch *#R$BAD4.
  $BAA6,$02,b$01 Flip bit 0.
  $BAA8,$03 Write it back to *#R$BAD4.
  $BAAB,$04 Jump to #R$BAB0 with #SPRITE$18 if the flag is set.
  $BAAF,$01 Use #N$00 to hide the mask.
N $BAB0 The mask is only hidden, so it can still hit the player.
@ $BAB0 label=Move_Mask_SetSprite
  $BAB0,$03 Write the weapon's sprite ID.
  $BAB3,$05 Call #R$BC7A and jump to #R$BABC if the mask has missed the player.
  $BAB8,$03 Call #R$C47A.
  $BABB,$01 Return.
N $BABC Sometimes it changes direction for no reason. This is a chance of three
. in #N($0100,$04,$04).
@ $BABC label=Move_Mask_TestRandomTurn
  $BABC,$03 Call #R$C71E.
  $BABF,$03 Return if the random number is not less than #N$03.
  $BAC2,$03 Fetch the horizontal direction.
  $BAC5,$02,b$01 Flip bit 7.
  $BAC7,$03 Write it back.
  $BACA,$01 Return.
N $BACB The mask has got to the side of the screen, so turn it around.
@ $BACB label=Move_Mask_BounceSideways
  $BACB,$03 Fetch the horizontal direction.
  $BACE,$02,b$01 Flip bit 7.
  $BAD0,$03 Write it back.
  $BAD3,$01 Return.

g $BAD4 Mask Flash Flag
@ $BAD4 label=MaskFlashFlag
D $BAD4 The mask is only drawn every other time that it moves.
B $BAD4,$01

g $BAD5 Boomerang Timer
@ $BAD5 label=BoomerangTimer
D $BAD5 Counts up until the boomerang turns around.
B $BAD5,$01

c $BAD6 Move Boomerang
@ $BAD6 label=Move_Boomerang
D $BAD6 Moves the boomerang and checks if it has hit the player. It turns around
. part of the way, then comes back.
  $BAD6,$03 Call #R$BC17.
  $BAD9,$05 Call #R$BC7A and jump to #R$BAE3 if the boomerang has missed the
. player.
  $BADE,$03 Call #R$C47A.
  $BAE1,$02 Jump to #R$BAE8.
N $BAE3 Keep the boomerang moving.
@ $BAE3 label=Move_Boomerang_Sideways
  $BAE3,$05 Call #R$BC4D and jump to #R$BAEE if the boomerang is still on the
. screen.
N $BAE8 The boomerang is finished with, as it has hit the player, left the
. screen or come back to the opponent.
@ $BAE8 label=Move_Boomerang_Release
  $BAE8,$06 Jump to #R$BC05 with #REGhl pointing at #R$B535.
N $BAEE Turn it around part of the way.
@ $BAEE label=Move_Boomerang_TestTurn
  $BAEE,$05 Increase *#R$BAD5 by one.
  $BAF3,$04 Jump to #R$BB07 if it isn't time to turn around.
  $BAF7,$03 Fetch *#R$B898.
  $BAFA,$02,b$01 Flip bit 0.
  $BAFC,$03 Write it back to *#R$B898.
  $BAFF,$08 Move the boomerang down by #N$06 pixels.
N $BB07 The boomerang is on its way out or on its way back.
@ $BB07 label=Move_Boomerang_TestFinished
  $BB07,$04 Jump to #R$BAE8 if the timer is #N($27), as the boomerang is back
. with the opponent.
  $BB0B,$03 Call #R$BC70.
  $BB0E,$09 Move *#R$B9D9 on by one, and jump to #R$BB19 if this isn't past the
. last frame.
  $BB17,$02 Go back to the first frame.
N $BB19 The boomerang keeps spinning, whichever way it is going.
@ $BB19 label=Move_Boomerang_SetFrame
  $BB19,$07 Add the frame to *#R$B52B, and write it to the weapon's sprite ID.
  $BB20,$01 Return.

c $BB21 Move Knife
@ $BB21 label=Move_Knife
D $BB21 Moves the knife and checks if it has hit the player.
  $BB21,$05 Call #R$BC7A and jump to #R$BB2B if the knife has missed the player.
  $BB26,$03 Call #R$C47A.
  $BB29,$02 Jump to #R$BB32.
N $BB2B Keep the knife moving.
@ $BB2B label=Move_Knife_Sideways
  $BB2B,$03 Call #R$BC17.
  $BB2E,$04 Call #R$BC4D and return if the knife is still on the screen.
N $BB32 The knife is finished with, as it has either hit the player or left the
. screen.
@ $BB32 label=Move_Knife_Release
  $BB32,$06 Jump to #R$BC05 with #REGhl pointing at #R$B536.

g $BB38 Bomb Landed Flag
@ $BB38 label=BombLandedFlag
D $BB38 Is #N$01 when the bomb has landed and is exploding.
B $BB38,$01

c $BB39 Move Bomb
@ $BB39 label=Move_Bomb
D $BB39 Moves the bomb and checks if it has hit the player. It is thrown in an
. arc, then explodes where it lands.
  $BB39,$03 Call #R$BC17.
  $BB3C,$05 Call #R$BC7A and jump to #R$BB47 if the bomb has missed the player.
  $BB41,$03 Call #R$C47A.
  $BB44,$03 Jump to #R$BB94.
N $BB47 The bomb is either still in the air or exploding.
@ $BB47 label=Move_Bomb_TestLanded
  $BB47,$07 Jump to #R$BB9E if *#R$BB38 is set.
  $BB4E,$04 Fetch the vertical position of the bomb.
  $BB52,$03 Point #REGhl at #R$B962.
  $BB55,$04 Jump to #R$BB5E if the bomb has finished going up.
  $BB59,$02 Decrease the counter by two.
  $BB5B,$01 Move up by one pixel.
  $BB5C,$02 Jump to #R$BB73.
N $BB5E Use the other counter to come down.
@ $BB5E label=Move_Bomb_Down
  $BB5E,$05 Jump to #R$BB68 if *#R$B963 is #N$00.
  $BB63,$01 Move down by one pixel.
  $BB64,$02 Decrease the counter by two.
  $BB66,$02 Jump to #R$BB73.
N $BB68 It is over the right place now, so drop straight down.
@ $BB68 label=Move_Bomb_Drop
  $BB68,$07 Move down by #N$04 pixels, and jump to #R$BB9E if the bomb has
. reached the ground.
  $BB6F,$03 Write the new vertical position.
  $BB72,$01 Return.
N $BB73 Move sideways while it is still being thrown.
@ $BB73 label=Move_Bomb_Sideways
  $BB73,$04 Write the new vertical position.
  $BB77,$03 Point #REGhl at the horizontal position of the bomb.
  $BB7A,$06 Jump to #R$BB86 if *#R$B898 is left.
  $BB80,$04 Move right by #N$04 pixels.
  $BB84,$02 Jump to #R$BB8A.
N $BB86 The bomb is moving left.
@ $BB86 label=Move_Bomb_Left
  $BB86,$04 Move left by #N$04 pixels.
N $BB8A The bomb has moved, so make sure that it is still on the screen.
@ $BB8A label=Move_Bomb_TestEdges
  $BB8A,$09 Jump to #R$BB94 if the bomb is at either side of the screen.
  $BB93,$01 Return.
N $BB94 The bomb is finished with.
@ $BB94 label=Move_Bomb_Release
  $BB94,$04 Write #N$00 to *#R$BB38.
  $BB98,$06 Jump to #R$BC05 with #REGhl pointing at #R$B537.
N $BB9E Show the explosion, which moves from side to side.
@ $BB9E label=Move_Bomb_Explode
  $BB9E,$05 Write #N$01 to *#R$BB38.
  $BBA3,$05 Change the weapon to #SPRITE$20.
  $BBA8,$03 Fetch *#R$BBC9.
  $BBAB,$02,b$01 Flip bit 0.
  $BBAD,$03 Write it back to *#R$BBC9.
  $BBB0,$05 Fetch the horizontal position, and jump to #R$BBB9 if the flag is
. set.
  $BBB5,$02 Move right by #N$08 pixels.
  $BBB7,$02 Jump to #R$BBBB.
N $BBB9 Go the other way this time.
@ $BBB9 label=Move_Bomb_Explode_Left
  $BBB9,$02 Move left by #N$08 pixels.
N $BBBB The explosion keeps swapping between the same two places, so that it
. seems to shake.
@ $BBBB label=Move_Bomb_Explode_SetPosition
  $BBBB,$03 Write the new horizontal position.
  $BBBE,$03 Call #R$BC70.
  $BBC1,$06 Decrease *#R$BBC8 by one, and jump to #R$BB94 when it gets to #N$00.
  $BBC7,$01 Return.

g $BBC8 Explosion Timer
@ $BBC8 label=ExplosionTimer
D $BBC8 Counts down until the explosion is over.
B $BBC8,$01

g $BBC9 Explosion Wobble Flag
@ $BBC9 label=ExplosionWobbleFlag
D $BBC9 Switches on each turn, to move the explosion from side to side.
B $BBC9,$01

c $BBCA Move Lightning
@ $BBCA label=Move_Lightning
D $BBCA Moves the lightning and checks if it has hit the player. It travels
. diagonally towards the ground.
  $BBCA,$03 Call #R$BC17.
  $BBCD,$05 Call #R$BC7A and jump to #R$BBD8 if the lightning has missed the
. player.
  $BBD2,$03 Call #R$C47A.
  $BBD5,$03 Jump to #R$BC02.
N $BBD8 Move towards where the player was.
@ $BBD8 label=Move_Lightning_Sideways
  $BBD8,$04 Copy *#R$B9B0 to #REGd.
  $BBDC,$03 Point #REGhl at the horizontal position of the lightning.
  $BBDF,$06 Jump to #R$BBEA if *#R$B898 is #N$00.
  $BBE5,$03 Move left.
  $BBE8,$02 Jump to #R$BBED.
N $BBEA The lightning is moving right.
@ $BBEA label=Move_Lightning_Right
  $BBEA,$03 Move right.
N $BBED The lightning has moved across, so see if it is still on the screen
. before moving it down.
@ $BBED label=Move_Lightning_TestEdges
  $BBED,$09 Jump to #R$BC02 if the lightning is at either side of the screen.
  $BBF6,$07 Move down by #N$04 pixels.
  $BBFD,$04 Jump to #R$BC02 if the lightning has reached the ground.
  $BC01,$01 Return.

c $BC02 End Lightning
@ $BC02 label=End_Lightning
D $BC02 Points to the flag for the lightning, ready to clear it.
E $BC02 Continue on to #R$BC05.
  $BC02,$03 Point #REGhl at #R$B538.

c $BC05 Release Weapon
@ $BC05 label=Release_Weapon
D $BC05 Hides the weapon and clears its flag, so that another one can be used.
R $BC05 HL Pointer to the flag for the weapon
E $BC05 Continue on to #R$BC17.
  $BC05,$02 Clear the flag for the weapon.
  $BC07,$06 Hide the weapon. This is written twice.
  $BC0D,$06 Write #N$00 to *#R$B52D and *#R$BC4C.
  $BC13,$04 Write #N$01 to *#R$B52A.

c $BC17 Update Attack Pose
@ $BC17 label=Update_Attack_Pose
D $BC17 Shows the opponent using their weapon, then puts them back to standing
. when *#R$B52A gets to #N$00.
  $BC17,$06 Return if *#R$B52A is already #N$00.
  $BC1D,$02 Decrease the timer by one.
  $BC1F,$01 Stash the timer on the stack.
  $BC20,$05 Write #N$01 to *#R$BC4C.
  $BC25,$01 Restore the timer from the stack.
  $BC26,$05 Jump to #R$BC3E if the timer is less than #N($06), or return if it
. is more.
N $BC2B The opponent has finished getting ready, so show them using the weapon.
  $BC2B,$03 Set the border to #INK$00.
  $BC2E,$06 Set the opponent to the attack pose in *#R$B52F.
  $BC34,$03 Call #R$BE94.
  $BC37,$06 Copy *#R$B52B to the weapon's sprite ID, so that it can be seen.
  $BC3D,$01 Return.
N $BC3E Hold the pose until the timer gets to zero.
@ $BC3E label=Update_Attack_Pose_TestFinished
  $BC3E,$02 Return if the timer is not #N$00.
  $BC40,$03 Write #N$00 to *#R$BC4C.
  $BC43,$05 Put the opponent back to the #SPRITE$2B frame.
  $BC48,$03 Call #R$BE94.
  $BC4B,$01 Return.

g $BC4C Opponent Attack Pose Flag
@ $BC4C label=OpponentAttackPoseFlag
D $BC4C Is #N$01 while the opponent is holding their attack pose.
B $BC4C,$01

c $BC4D Move Weapon Sideways
@ $BC4D label=Move_Weapon_Sideways
D $BC4D Moves the weapon by four pixels in the direction it is facing.
R $BC4D O:F Carry flag set if the weapon has left the screen
  $BC4D,$08 Jump to #R$BC57 with a distance of #N$04 if *#R$B898 is right.
  $BC55,$02 Go left instead.
N $BC57 The distance is negative for going left, so adding it works for both
. directions.
@ $BC57 label=Move_Weapon_Sideways_SetPosition
  $BC57,$08 Add the distance to the horizontal position of the weapon.
  $BC5F,$08 Jump to #R$BC69 if the weapon has reached either side of the screen.
  $BC67,$01 Reset the carry flag.
  $BC68,$01 Return.
N $BC69 The weapon has left the screen.
@ $BC69 label=Move_Weapon_Sideways_OffScreen
  $BC69,$04 Hide the weapon.
  $BC6D,$01 Set the carry flag.
  $BC6E,$01 Return.

g $BC6F Weapon Animation Timer
@ $BC6F label=WeaponAnimationTimer
D $BC6F Counts down until the weapon changes frame.
B $BC6F,$01

c $BC70 Limit Weapon Animation
@ $BC70 label=Limit_Weapon_Animation
D $BC70 Returns past the caller, except for every fourth time that this is
. called.
  $BC70,$04 Decrease *#R$BC6F by one.
  $BC74,$01 Take the return address off the stack.
  $BC75,$01 Return past the caller if the timer is not #N$00.
  $BC76,$01 Put the return address back on the stack.
  $BC77,$02 Reset the timer to #N$04.
  $BC79,$01 Return.

c $BC7A Test Weapon Hits Player
@ $BC7A label=Test_Weapon_Hits_Player
D $BC7A Checks if the weapon overlaps the player. The area is shorter when the
. player is crouching.
R $BC7A O:F Carry flag set if the weapon has hit the player
E $BC7A View the equivalent code in;
. #LIST
. { #YAKFOTHER$F5D7@bank7 }
. LIST#
  $BC7A,$0A Fetch the player's position into #REGde.
  $BC84,$04 Point #REGix at the sprite for the weapon.
  $BC88,$06 Jump to #R$BC92 if the opponent is facing right.
  $BC8E,$04 Move the area to check #N$14 pixels to the right.
N $BC92 Now do the same for the weapon, as the end to check depends on which way
. it is going.
@ $BC92 label=Test_Weapon_Hits_Player_FetchWeapon
  $BC92,$06 Fetch the weapon's position into #REGbc.
  $BC98,$06 Jump to #R$BCA2 if *#R$B898 is not #N$00.
  $BC9E,$04 Move the point to check #N$19 pixels to the right.
N $BCA2 The weapon needs to be between #N$09 and #N$14 pixels across from the
. left of the area.
@ $BCA2 label=Test_Weapon_Hits_Player_TestHorizontal
  $BCA2,$05 Return if the weapon is too far to the left.
  $BCA7,$06 Return if the weapon is too far to the right.
  $BCAD,$03 Return if the weapon is above the player.
  $BCB0,$05 See if the player is crouching.
  $BCB5,$03 Jump to #R$BCBC with the player's vertical position if they aren't.
  $BCB8,$02 Use a height of #N$1B pixels for crouching.
  $BCBA,$02 Jump to #R$BCBE.
N $BCBC The player is standing up.
@ $BCBC label=Test_Weapon_Hits_Player_Standing
  $BCBC,$02 Use a height of #N$29 pixels.
N $BCBE #REGa is now at the bottom of the player, for either crouching or
. standing.
@ $BCBE label=Test_Weapon_Hits_Player_TestVertical
  $BCBE,$02 Set the carry flag if the weapon isn't below the player.
  $BCC0,$01 Return.

b $BCC1 Table: Fight Sprites
@ $BCC1 label=Table_FightSprites
D $BCC1 How the first eight sprites in #R$5CB6 are set up for a fight. Only the
. player and the opponent are shown to begin with.
N $BCC1 The sprite ID to reserve space for, which is the largest size that each
. sprite needs.
  $BCC1,$01 Unused: #R$8AE7.
  $BCC2,$01 Noodles: #R$8B1F.
  $BCC3,$01 Player: #R$8781.
  $BCC4,$01 Opponent: #R$BEBF.
  $BCC5,$01 Unused: #R$8B1F.
  $BCC6,$01 Weapon: #R$84D0.
  $BCC7,$01 Unused: #R$8B56.
  $BCC8,$01 Unused: #R$8B56.
N $BCC9 The starting position of each sprite, horizontal then vertical.
  $BCC9,$02 Unused.
  $BCCB,$02 Noodles.
  $BCCD,$02 Player.
  $BCCF,$02 Opponent.
  $BCD1,$02 Unused.
  $BCD3,$02 Weapon.
  $BCD5,$02 Unused.
  $BCD7,$02 Unused.

w $BCD9 Table: Opponent Frames
@ $BCD9 label=Table_OpponentFrames
D $BCD9 The graphics for sprites #N$2B to #N($35), for each opponent.
E $BCD9 View the equivalent data in;
. #LIST
. { #YAKF$7898 }
. { #YAKFOTHER$BC8A }
. LIST#
N $BCD9 #STR($ACF0,$04,$08).
  $BCD9,$02 Standing: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCDB,$02 Walking: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCDD,$02 First attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCDF,$02 Second attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCE1,$02 Third attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCE3,$02 Crouching: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCE5,$02 High weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCE7,$02 Middle weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCE9,$02 Low weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCEB,$02 Defeated: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCED,$02 Weapon ready: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
N $BCEF #STR($ACF8,$04,$08).
  $BCEF,$02 Standing: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCF1,$02 Walking: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCF3,$02 First attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCF5,$02 Second attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCF7,$02 Third attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCF9,$02 Crouching: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCFB,$02 High weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCFD,$02 Middle weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BCFF,$02 Low weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD01,$02 Defeated: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD03,$02 Weapon ready: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
N $BD05 #STR($AD00,$04,$08).
  $BD05,$02 Standing: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD07,$02 Walking: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD09,$02 First attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD0B,$02 Second attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD0D,$02 Third attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD0F,$02 Crouching: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD11,$02 High weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD13,$02 Middle weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD15,$02 Low weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD17,$02 Defeated: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD19,$02 Weapon ready: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
N $BD1B #STR($AD08,$04,$08).
  $BD1B,$02 Standing: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD1D,$02 Walking: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD1F,$02 First attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD21,$02 Second attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD23,$02 Third attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD25,$02 Crouching: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD27,$02 High weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD29,$02 Middle weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD2B,$02 Low weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD2D,$02 Defeated: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD2F,$02 Weapon ready: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
N $BD31 #STR($AD10,$04,$08).
  $BD31,$02 Standing: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD33,$02 Walking: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD35,$02 First attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD37,$02 Second attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD39,$02 Third attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD3B,$02 Crouching: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD3D,$02 High weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD3F,$02 Middle weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD41,$02 Low weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD43,$02 Defeated: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD45,$02 Weapon ready: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
N $BD47 #STR($AD18,$04,$08).
  $BD47,$02 Standing: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD49,$02 Walking: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD4B,$02 First attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD4D,$02 Second attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD4F,$02 Third attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD51,$02 Crouching: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD53,$02 High weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD55,$02 Middle weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD57,$02 Low weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD59,$02 Defeated: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD5B,$02 Weapon ready: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
N $BD5D #STR($AD20,$04,$08).
  $BD5D,$02 Standing: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD5F,$02 Walking: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD61,$02 First attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD63,$02 Second attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD65,$02 Third attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD67,$02 Crouching: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD69,$02 High weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD6B,$02 Middle weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD6D,$02 Low weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD6F,$02 Defeated: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD71,$02 Weapon ready: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
N $BD73 #STR($AD28,$04,$08).
  $BD73,$02 Standing: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD75,$02 Walking: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD77,$02 First attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD79,$02 Second attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD7B,$02 Third attack: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD7D,$02 Crouching: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD7F,$02 High weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD81,$02 Middle weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD83,$02 Low weapon: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD85,$02 Defeated: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $BD87,$02 Weapon ready: #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).

b $BD89 Table: Mirrored Frames
@ $BD89 label=Table_MirroredFrames
D $BD89 Which of the frames to mirror when an opponent turns around, in the same
. order as #R$BCD9. This is #N$00 when a frame uses the same graphics as another
. one, so they aren't mirrored twice. It is also #N$00 for the defeated frames,
. which are always shown the same way around.
  $BD89,$0B #STR($ACF0,$04,$08). Middle weapon uses the crouching graphics.
. Weapon ready uses the standing graphics.
  $BD94,$0B #STR($ACF8,$04,$08). High weapon and middle weapon use the first
. attack graphics. Low weapon uses the crouching graphics. Weapon ready uses the
. walking graphics.
  $BD9F,$0B #STR($AD00,$04,$08). High weapon uses the first attack graphics.
. Middle weapon uses the second attack graphics. Weapon ready uses the third
. attack graphics.
  $BDAA,$0B #STR($AD08,$04,$08). Crouching uses the third attack graphics.
. Middle weapon and low weapon use the high weapon graphics.
  $BDB5,$0B #STR($AD10,$04,$08). High weapon uses the first attack graphics. Low
. weapon uses the crouching graphics.
  $BDC0,$0B #STR($AD18,$04,$08). Low weapon uses the crouching graphics. Weapon
. ready uses the walking graphics.
  $BDCB,$0B #STR($AD20,$04,$08). Crouching uses the third attack graphics.
. Middle weapon and low weapon use the high weapon graphics.
  $BDD6,$0B #STR($AD28,$04,$08). Walking uses the standing graphics. Second
. attack, third attack, crouching, high weapon, middle weapon, low weapon and
. weapon ready use the first attack graphics.

b $BDE1 Table: Frame Heights
@ $BDE1 label=Table_FrameHeights
D $BDE1 Added to the vertical position of the opponent for each frame, so that
. their feet stay on the ground.
N $BDE1 #STR($ACF0,$04,$08).
  $BDE1,$01 Standing: no change.
  $BDE2,$01 Walking: no change.
  $BDE3,$01 First attack: no change.
  $BDE4,$01 Second attack: #N$0A pixels down.
  $BDE5,$01 Third attack: #N$01 pixel down.
  $BDE6,$01 Crouching: #N$0C pixels down.
  $BDE7,$01 High weapon: #N$05 pixels down.
  $BDE8,$01 Middle weapon: #N$0C pixels down.
  $BDE9,$01 Low weapon: #N$07 pixels down.
  $BDEA,$01 Defeated: #N$15 pixels down.
  $BDEB,$01 Weapon ready: no change.
N $BDEC #STR($ACF8,$04,$08).
  $BDEC,$01 Standing: #N$01 pixel down.
  $BDED,$01 Walking: #N$01 pixel down.
  $BDEE,$01 First attack: #N$01 pixel down.
  $BDEF,$01 Second attack: #N$01 pixel down.
  $BDF0,$01 Third attack: #N$01 pixel down.
  $BDF1,$01 Crouching: #N$0B pixels down.
  $BDF2,$01 High weapon: #N$01 pixel down.
  $BDF3,$01 Middle weapon: #N$01 pixel down.
  $BDF4,$01 Low weapon: #N$0B pixels down.
  $BDF5,$01 Defeated: #N$1A pixels down.
  $BDF6,$01 Weapon ready: #N$01 pixel down.
N $BDF7 #STR($AD00,$04,$08).
  $BDF7,$01 Standing: #N$01 pixel up.
  $BDF8,$01 Walking: #N$01 pixel up.
  $BDF9,$01 First attack: #N$01 pixel up.
  $BDFA,$01 Second attack: #N$01 pixel up.
  $BDFB,$01 Third attack: #N$01 pixel up.
  $BDFC,$01 Crouching: #N$0F pixels down.
  $BDFD,$01 High weapon: #N$01 pixel up.
  $BDFE,$01 Middle weapon: #N$01 pixel up.
  $BDFF,$01 Low weapon: #N$12 pixels down.
  $BE00,$01 Defeated: #N$16 pixels down.
  $BE01,$01 Weapon ready: #N$01 pixel up.
N $BE02 #STR($AD08,$04,$08).
  $BE02,$01 Standing: #N$01 pixel down.
  $BE03,$01 Walking: #N$01 pixel down.
  $BE04,$01 First attack: #N$03 pixels down.
  $BE05,$01 Second attack: #N$01 pixel down.
  $BE06,$01 Third attack: #N$0D pixels down.
  $BE07,$01 Crouching: #N$0D pixels down.
  $BE08,$01 High weapon: #N$01 pixel down.
  $BE09,$01 Middle weapon: #N$01 pixel down.
  $BE0A,$01 Low weapon: #N$01 pixel down.
  $BE0B,$01 Defeated: #N$18 pixels down.
  $BE0C,$01 Weapon ready: #N$01 pixel down.
N $BE0D #STR($AD10,$04,$08).
  $BE0D,$01 Standing: #N$01 pixel up.
  $BE0E,$01 Walking: #N$01 pixel up.
  $BE0F,$01 First attack: #N$01 pixel up.
  $BE10,$01 Second attack: #N$01 pixel up.
  $BE11,$01 Third attack: #N$01 pixel up.
  $BE12,$01 Crouching: #N$0B pixels down.
  $BE13,$01 High weapon: #N$01 pixel up.
  $BE14,$01 Middle weapon: #N$01 pixel up.
  $BE15,$01 Low weapon: #N$0B pixels down.
  $BE16,$01 Defeated: #N$19 pixels down.
  $BE17,$01 Weapon ready: #N$01 pixel up.
N $BE18 #STR($AD18,$04,$08).
  $BE18,$01 Standing: #N$01 pixel up.
  $BE19,$01 Walking: #N$01 pixel up.
  $BE1A,$01 First attack: #N$01 pixel up.
  $BE1B,$01 Second attack: #N$05 pixels down.
  $BE1C,$01 Third attack: #N$02 pixels down.
  $BE1D,$01 Crouching: #N$0E pixels down.
  $BE1E,$01 High weapon: #N$02 pixels down.
  $BE1F,$01 Middle weapon: #N$02 pixels down.
  $BE20,$01 Low weapon: #N$0E pixels down.
  $BE21,$01 Defeated: #N$1D pixels down.
  $BE22,$01 Weapon ready: #N$01 pixel up.
N $BE23 #STR($AD20,$04,$08).
  $BE23,$01 Standing: #N$01 pixel up.
  $BE24,$01 Walking: #N$01 pixel up.
  $BE25,$01 First attack: #N$01 pixel up.
  $BE26,$01 Second attack: #N$01 pixel up.
  $BE27,$01 Third attack: #N$0D pixels down.
  $BE28,$01 Crouching: #N$0D pixels down.
  $BE29,$01 High weapon: #N$01 pixel up.
  $BE2A,$01 Middle weapon: #N$01 pixel up.
  $BE2B,$01 Low weapon: #N$01 pixel up.
  $BE2C,$01 Defeated: #N$17 pixels down.
  $BE2D,$01 Weapon ready: #N$01 pixel up.
N $BE2E #STR($AD28,$04,$08).
  $BE2E,$01 Standing: #N$02 pixels down.
  $BE2F,$01 Walking: #N$02 pixels down.
  $BE30,$01 First attack: #N$02 pixels down.
  $BE31,$01 Second attack: #N$02 pixels down.
  $BE32,$01 Third attack: #N$02 pixels down.
  $BE33,$01 Crouching: #N$02 pixels down.
  $BE34,$01 High weapon: #N$02 pixels down.
  $BE35,$01 Middle weapon: #N$02 pixels down.
  $BE36,$01 Low weapon: #N$02 pixels down.
  $BE37,$01 Defeated: #N$1B pixels down.
  $BE38,$01 Weapon ready: #N$02 pixels down.

b $BE39 Table: Attack Shifts
@ $BE39 label=Table_AttackShifts
D $BE39 The frames for some attacks are wider than the others, so an opponent
. who is facing left is moved across to keep their body in the same place. This
. is how far to move them in pixels, for the first, second and third attack of
. each opponent.
  $BE39,$03 #STR($ACF0,$04,$08).
  $BE3C,$03 #STR($ACF8,$04,$08).
  $BE3F,$03 #STR($AD00,$04,$08).
  $BE42,$03 #STR($AD08,$04,$08).
  $BE45,$03 #STR($AD10,$04,$08).
  $BE48,$03 #STR($AD18,$04,$08).
  $BE4B,$03 #STR($AD20,$04,$08).
  $BE4E,$03 #STR($AD28,$04,$08).

b $BE51 Table: Attack Positions
@ $BE51 label=Table_AttackPositions
D $BE51 Where the fist or foot is for the first, second and third attack of each
. opponent, for #R$C428. Li-Jen isn't included.
.
. #TABLE(default,centre,centre)
. { =h Byte | =h Meaning }
. { #N$01 | Pixels down from the opponent's vertical position }
. { #N$02 | Which pixels to test, reversed when facing left }
. { #N$03 | Columns to the right, only used when facing right }
. TABLE#
E $BE51 View the equivalent data in;
. #LIST
. { #YAKF$7940 }
. { #YAKFOTHER$C3C6@bank0 }
. LIST#
N $BE51 #STR($ACF0,$04,$08).
  $BE51,$03,$01:b$01:$01 First attack.
  $BE54,$03,$01:b$01:$01 Second attack.
  $BE57,$03,$01:b$01:$01 Third attack.
N $BE5A #STR($ACF8,$04,$08).
  $BE5A,$03,$01:b$01:$01 First attack.
  $BE5D,$03,$01:b$01:$01 Second attack.
  $BE60,$03,$01:b$01:$01 Third attack.
N $BE63 #STR($AD00,$04,$08).
  $BE63,$03,$01:b$01:$01 First attack.
  $BE66,$03,$01:b$01:$01 Second attack.
  $BE69,$03,$01:b$01:$01 Third attack.
N $BE6C #STR($AD08,$04,$08).
  $BE6C,$03,$01:b$01:$01 First attack.
  $BE6F,$03,$01:b$01:$01 Second attack.
  $BE72,$03,$01:b$01:$01 Third attack.
N $BE75 #STR($AD10,$04,$08).
  $BE75,$03,$01:b$01:$01 First attack.
  $BE78,$03,$01:b$01:$01 Second attack.
  $BE7B,$03,$01:b$01:$01 Third attack.
N $BE7E #STR($AD18,$04,$08).
  $BE7E,$03,$01:b$01:$01 First attack.
  $BE81,$03,$01:b$01:$01 Second attack.
  $BE84,$03,$01:b$01:$01 Third attack.
N $BE87 #STR($AD20,$04,$08).
  $BE87,$03,$01:b$01:$01 First attack.
  $BE8A,$03,$01:b$01:$01 Second attack.
  $BE8D,$03,$01:b$01:$01 Third attack.

c $BE90 Set Opponent Controls
@ $BE90 label=Set_Opponent_Controls
D $BE90 Stores the controls for the opponent, then moves them to the right
. height for their current frame.
R $BE90 B The new controls
  $BE90,$04 Write the controls to *#R$C427.
N $BE94 The frames aren't all the same height, so find where this one needs to
. be for the opponent's feet to stay on the ground.
@ $BE94 label=Set_Opponent_Height
  $BE94,$05 Take #N$2B from the opponent's sprite ID, to get the frame number.
  $BE99,$07 Add this to #R$BDE1 to point at the column for this frame.
  $BEA0,$02 Each row of the table is #N$0B bytes long.
  $BEA2,$03 Fetch *#R$DB07.
  $BEA5,$02,b$01 Keep only bits 0-2, for the current opponent.
  $BEA7,$03 Jump to #R$BEAD if this is the first row, or store it as a row
. counter in #REGb.
N $BEAA The rows are found by counting down, as there is one for each opponent.
@ $BEAA label=Set_Opponent_Height_Loop
  $BEAA,$01 Move down one row of the table.
  $BEAB,$02 Decrease the row counter by one and loop back to #R$BEAA until this
. is the right row.
N $BEAD #REGhl is now at the offset for this opponent and this frame.
@ $BEAD label=Set_Opponent_Height_Write
  $BEAD,$06 Add #N$7E to the offset, and write it to the opponent's vertical
. position.
  $BEB3,$05 Return if this isn't the very first stage.
  $BEB8,$06 Write the same vertical position for the pigtail.
  $BEBE,$01 Return.

b $BEBF Sprite Size
@ $BEBF label=SpriteSize
D $BEBF The largest size for a sprite. This is used to reserve space, and isn't
. a graphic.
  $BEBF,$01 Width in bytes.
  $BEC0,$01 Height in pixels.

c $BEC1 Set Up Fight
@ $BEC1 label=Set_Up_Fight
D $BEC1 Prepares all of the sprites for a fight against the current opponent.
E $BEC1 View the equivalent code in;
. #LIST
. { #YAKF$7605 }
. { #YAKFOTHER$B025 }
. LIST#
N $BEC1 Find the row of graphics for the current opponent.
  $BEC1,$03 Fetch *#R$DB07.
  $BEC4,$06 Point #REGhl at #R$BCD9, where each row is #N($0016,$04,$04) bytes
. long.
  $BECA,$02,b$01 Keep only bits 0-2, for the current opponent.
  $BECC,$03 Store this as a row counter in #REGb, and jump to #R$BED2 if this is
. the first row.
N $BECF The rows are found by counting down, as there is one for each opponent.
@ $BECF label=Set_Up_Fight_Row_Loop
  $BECF,$01 Move down one row of the table.
  $BED0,$02 Decrease the row counter by one and loop back to #R$BECF until this
. is the right row.
N $BED2 These replace the frames of the last opponent, so that the same sprite
. IDs work for all of them.
@ $BED2 label=Set_Up_Fight_CopyFrames
  $BED2,$08 Copy the row to #R$AF37.
N $BEDA Reserve the space to save the background behind each of the sprites.
  $BEDA,$03 Point #REGde at #R$DC0B.
  $BEDD,$04 Start from the first sprite, with a counter of #N$08 sprites in
. #REGb.
  $BEE1,$03 Point #REGhl at #R$BCC1.
N $BEE4 The size of the graphics decides how much space each sprite needs.
@ $BEE4 label=Set_Up_Fight_Sprites_Loop
  $BEE4,$02 Stash the sprite counter and the table pointer on the stack.
  $BEE6,$04 Call #R$CF43 with the sprite ID from the table.
  $BEEA,$02 Restore the table pointer and the sprite counter from the stack.
  $BEEC,$02 Move on to the next sprite.
  $BEEE,$02 Decrease the sprite counter by one and loop back to #R$BEE4 until
. all of them are set up.
  $BEF0,$04 Write the end of the reserved space to *#R$AF63.
N $BEF4 Put each sprite in its starting position.
  $BEF4,$09 Point #REGix at #R$5CB6, with a counter of #N$08 sprites in #REGb
. and the length of each entry in #REGde.
N $BEFD The starting positions follow on from the sprite IDs, so #REGhl is
. already in the right place.
@ $BEFD label=Set_Up_Fight_Positions_Loop
  $BEFD,$05 Copy the horizontal position.
  $BF02,$05 Copy the vertical position.
  $BF07,$02 Move on to the next sprite.
  $BF09,$02 Decrease the sprite counter by one and loop back to #R$BEFD until
. all of them are done.
N $BF0B Only the player and the opponent are shown to begin with.
  $BF0B,$13 Write #N$00 to the sprite ID of the other six sprites.
  $BF1E,$05 Set the player to #SPRITE$01.
  $BF23,$05 Set the opponent to the #SPRITE$2B frame.
  $BF28,$03 Call #R$B62F.
  $BF2B,$03 Call #R$BE94.
  $BF2E,$03 Call #R$BF65.
  $BF31,$03 Jump to #R$D561.

c $BF34 Face Opponent Left
@ $BF34 label=Face_Opponent_Left
D $BF34 Mirrors all of the frames for the opponent, if they aren't already
. facing left.
  $BF34,$05 Return if *#R$BF6E is already #N$00.
  $BF39,$01 Set #REGa to #N$00 for facing left.
N $BF3A This is shared with #R$BF65, which gets here with #N$01 in #REGa.
@ $BF3A label=Face_Opponent_Mirror
  $BF3A,$01 Stash #REGbc on the stack.
  $BF3B,$03 Write the new direction to *#R$BF6E.
  $BF3E,$06 Point #REGhl at #R$BD89, where each row is #N$0B bytes long.
  $BF44,$03 Fetch *#R$DB07.
  $BF47,$02,b$01 Keep only bits 0-2, for the current opponent.
  $BF49,$03 Jump to #R$BF4F if this is the first row, or store it as a row
. counter in #REGb.
N $BF4C The rows are found by counting down, as there is one for each opponent.
@ $BF4C label=Face_Opponent_Row_Loop
  $BF4C,$01 Move down one row of the table.
  $BF4D,$02 Decrease the row counter by one and loop back to #R$BF4C until this
. is the right row.
N $BF4F #REGhl is now at the row for this opponent.
@ $BF4F label=Face_Opponent_Frames
  $BF4F,$04 Set a counter of #N$0B frames in #REGb, and start from the
. #SPRITE$2B frame in #REGc.
N $BF53 Some of the frames share the same graphics, and flipping those twice
. would put them back to how they were.
@ $BF53 label=Face_Opponent_Frames_Loop
  $BF53,$04 Jump to #R$BF5F if this frame doesn't need to be mirrored.
  $BF57,$01 Copy the sprite ID to #REGa.
  $BF58,$02 Stash the frame counter, sprite ID and table pointer on the stack.
  $BF5A,$03 Call #R$CA3B.
  $BF5D,$02 Restore the table pointer, sprite ID and frame counter from the
. stack.
N $BF5F This frame is done, or didn't need to be.
@ $BF5F label=Face_Opponent_Frames_Next
  $BF5F,$02 Move on to the next frame.
  $BF61,$02 Decrease the frame counter by one and loop back to #R$BF53 until all
. of them are done.
  $BF63,$01 Restore #REGbc from the stack.
  $BF64,$01 Return.

c $BF65 Face Opponent Right
@ $BF65 label=Face_Opponent_Right
D $BF65 Mirrors all of the frames for the opponent, if they aren't already
. facing right.
  $BF65,$05 Return if *#R$BF6E is already set.
  $BF6A,$02 Set #REGa to #N$01 for facing right.
  $BF6C,$02 Jump to #R$BF3A.

g $BF6E Opponent Direction
@ $BF6E label=OpponentDirection
D $BF6E Is #N$00 when the opponent is facing left, or #N$01 when they are facing
. right.
B $BF6E,$01

c $BF6F Test Player Hits Opponent
@ $BF6F label=Test_Player_Hits_Opponent
D $BF6F Checks if the player's punch or kick has hit something, and works out if
. it was the opponent or their weapon.
E $BF6F View the equivalent code in;
. #LIST
. { #YAKF$EDD3 }
. { #YAKFOTHER$C1D9@bank0 }
. LIST#
  $BF6F,$04 Call #R$C7EA and return if the player hasn't hit anything.
N $BF73 Work out if this was the opponent or their weapon. If the weapon is far
. enough away from the opponent, it must be the weapon.
  $BF73,$08 Take the horizontal position of the weapon from the opponent's.
  $BF7B,$05 Make the distance positive if it is negative.
N $BF80 The distance is now positive, whichever side the weapon is on.
@ $BF80 label=Test_Player_Hits_Opponent_Distance
  $BF80,$01 Store the distance in #REGb.
N $BF81 It looks like the distance should depend on which way the opponent is
. facing. The direction is fetched but isn't tested, so the flags are still from
. working out the distance.
  $BF81,$04 Fetch *#R$BF6E, then replace it with the distance.
  $BF85,$02 Jump to #R$BF8B if the distance is zero.
  $BF87,$02 Take off #N$1E pixels.
  $BF89,$02 Jump to #R$BF8D.
N $BF8B The weapon and the opponent are in exactly the same place.
@ $BF8B label=Test_Player_Hits_Opponent_SamePosition
  $BF8B,$02 Take off #N$05 pixels.
N $BF8D The carry flag is now set if the weapon is too close to tell it apart
. from the opponent.
@ $BF8D label=Test_Player_Hits_Opponent_TestWeapon
  $BF8D,$03 Jump to #R$C06C if the weapon is too close to the opponent.
  $BF90,$07 Jump to #R$C06C if *#R$B52D is not set, as there is no weapon.
  $BF97,$08 Jump to #R$C06C if the weapon is higher than #N$76.
N $BF9F The player has hit the weapon, so remove it.
  $BF9F,$03 Fetch *#R$DB07.
  $BFA2,$02,b$01 Keep only bits 0-2, for the current opponent.
  $BFA4,$04 Jump to #R$BFAB with #N$00 in #REGa if this is Yen-Pei, as the
. pigtail can't be knocked away.
  $BFA8,$03 Write #N$00 to *#R$B52D.
N $BFAB This also happens for the pigtail, but it comes back the next time that
. it is drawn. It just can't hit the player any more during this attack.
@ $BFAB label=Test_Player_Hits_Opponent_RemoveWeapon
  $BFAB,$06 Write #N$00 to the weapon's sprite ID and horizontal position.
  $BFB1,$06 Write #N$00 to *#R$BC4C and *#R$B52E.
  $BFB7,$04 Write #N$01 to *#R$B52A.
  $BFBB,$05 Put the opponent back to the #SPRITE$2B frame.
  $BFC0,$03 Call #R$BE94.
  $BFC3,$05 Point #REGhl at #R$B532 with a counter of #N$07 flags in #REGb.
N $BFC8 There is a flag for each kind of weapon, so clearing all of them saves
. working out which one it was.
@ $BFC8 label=Test_Player_Hits_Opponent_ClearFlags_Loop
  $BFC8,$03 Clear this flag and move on to the next one.
  $BFCB,$02 Decrease the flag counter by one and loop back to #R$BFC8 until all
. of them are clear.
N $BFCD Add the points for this weapon.
  $BFCD,$03 Fetch *#R$DB07.
  $BFD0,$02,b$01 Keep only bits 0-2, for the current opponent.
  $BFD2,$08 Fetch the points for this opponent from #R$BFDD.
  $BFDA,$03 Jump to #R$D06D.

b $BFDD Table: Weapon Points
@ $BFDD label=Table_WeaponPoints
D $BFDD The points for hitting the weapon of each opponent. These are binary
. coded decimal and don't include the last zero.
  $BFDD,$01 #STR($ACF0,$04,$08), #R$B55A: no points.
  $BFDE,$01 #STR($ACF8,$04,$08), #R$8961: 100 points.
  $BFDF,$01 #STR($AD00,$04,$08), #R$8A17: 100 points.
  $BFE0,$01 #STR($AD08,$04,$08), #R$8A76: 990 points.
  $BFE1,$01 #STR($AD10,$04,$08), #R$8A4B: 100 points.
  $BFE2,$01 #STR($AD18,$04,$08), #R$8A87: 100 points.
  $BFE3,$01 #STR($AD20,$04,$08), #R$8AA3: 100 points.
  $BFE4,$01 #STR($AD28,$04,$08), #R$8AB5: 100 points.
  $BFE5,$01 This isn't used.

c $BFE6 Shake Opponent Left
@ $BFE6 label=Shake_Opponent_Left
D $BFE6 Shakes the opponent when they are hit by a player who is facing left.
. They lose #N$06 units of energy, and the player gets 300 points.
E $BFE6 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E3DA@bank7 }
. LIST#
N $BFE6 #HTML(#AUDIO0(hit-opponent.wav)(#INCLUDE(HitOpponent)))
  $BFE6,$02 Set a counter of #N$06 shakes, which is also the energy that the
. opponent will lose.
  $BFE8,$03 Point #REGhl at the opponent's horizontal position.
N $BFEB Each shake moves the opponent away and back again, and takes one unit of
. their energy.
@ $BFEB label=Shake_Opponent_Left_Loop
  $BFEB,$04 Move the opponent #N$08 pixels to the left.
  $BFEF,$02 Stash the shake counter and the position pointer on the stack.
  $BFF1,$03 Call #R$CAD9.
  $BFF4,$03 Call #R$B3A8.
  $BFF7,$02 Restore the position pointer and the shake counter from the stack.
  $BFF9,$06 Call #R$DAFF twice.
  $BFFF,$04 Move the opponent back to where they were.
  $C003,$02 Stash the shake counter and the position pointer on the stack.
  $C005,$03 Call #R$CAD9.
  $C008,$03 Call #R$B3A8.
  $C00B,$03 Call #R$C8F1.
  $C00E,$03 Call #R$CF86.
  $C011,$03 Call #R$B648.
  $C014,$02 Restore the position pointer and the shake counter from the stack.
  $C016,$06 Call #R$DAFF twice.
  $C01C,$02 Decrease the shake counter by one and loop back to #R$BFEB until the
. opponent has stopped shaking.
  $C01E,$05 Call #R$D06D to add 300 points.
  $C023,$05 Write #N$08 to *#R$AF6C, to move the player #N$08 pixels to the
. right.
  $C028,$01 Return.

c $C029 Shake Opponent Right
@ $C029 label=Shake_Opponent_Right
D $C029 Shakes the opponent when they are hit by a player who is facing right.
. This is the same as #R$BFE6, but everything goes the other way.
E $C029 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E3DA@bank7 }
. LIST#
N $C029 #HTML(#AUDIO0(hit-opponent.wav)(#INCLUDE(HitOpponent)))
  $C029,$02 Set a counter of #N$06 shakes, which is also the energy that the
. opponent will lose.
  $C02B,$03 Point #REGhl at the opponent's horizontal position.
N $C02E Each shake moves the opponent away and back again, and takes one unit of
. their energy.
@ $C02E label=Shake_Opponent_Right_Loop
  $C02E,$04 Move the opponent #N$08 pixels to the right.
  $C032,$02 Stash the shake counter and the position pointer on the stack.
  $C034,$03 Call #R$CAD9.
  $C037,$03 Call #R$B3A8.
  $C03A,$02 Restore the position pointer and the shake counter from the stack.
  $C03C,$06 Call #R$DAFF twice.
  $C042,$04 Move the opponent back to where they were.
  $C046,$02 Stash the shake counter and the position pointer on the stack.
  $C048,$03 Call #R$CAD9.
  $C04B,$03 Call #R$B3A8.
  $C04E,$03 Call #R$C8F1.
  $C051,$03 Call #R$CF86.
  $C054,$03 Call #R$B648.
  $C057,$02 Restore the position pointer and the shake counter from the stack.
  $C059,$06 Call #R$DAFF twice.
  $C05F,$02 Decrease the shake counter by one and loop back to #R$C02E until the
. opponent has stopped shaking.
  $C061,$05 Call #R$D06D to add 300 points.
  $C066,$05 Write #N$F8 to *#R$AF6C, to move the player #N$08 pixels to the
. left. This doesn't work, see #R$B39F.
  $C06B,$01 Return.

c $C06C Hit Opponent
@ $C06C label=Hit_Opponent
D $C06C Handles the opponent being hit. When they have no energy left, this
. shows the end of the fight and adds the bonus points.
E $C06C View the equivalent code in;
. #LIST
. { #YAKF$EFE1 }
. { #YAKFOTHER$AD27 }
. { #YAKFOTHER$AD95 }
. LIST#
  $C06C,$08 Write #N$01 to *#R$B395 and *#R$AF73.
  $C074,$03 Call #R$C58C.
  $C077,$04 Fetch *#R$D501 and test it.
  $C07B,$01 Stash the player's direction on the stack.
  $C07C,$03 Call #R$BFE6 if the player is facing left.
  $C07F,$01 Restore the player's direction from the stack.
  $C080,$03 Call #R$C029 if the player is facing right.
  $C083,$03 Call #R$CA0F.
  $C086,$03 Call #R$B397.
  $C089,$05 Return if *#R$C5B3 is not set.
N $C08E The opponent has no energy left, so the player has won.
  $C08E,$06 Set the border to #INK$00 and write it to *#R$AF6D.
  $C094,$05 Set the opponent to the #SPRITE$34 frame, which is them being
. defeated.
  $C099,$03 Call #R$BE94.
  $C09C,$03 Call #R$CAD9.
  $C09F,$03 Call #R$D9D6.
  $C0A2,$04 Write #N$00 to the weapon's sprite ID.
  $C0A6,$0B Write #N$01 to *#R$D50D, *#R$D50F and *#R$D50E, to start the
. player's victory animation.
N $C0B1 Nothing else moves while the player is celebrating.
@ $C0B1 label=Hit_Opponent_Victory_Loop
  $C0B1,$03 Call #R$C0F2.
  $C0B4,$03 Call #R$CAD9.
  $C0B7,$03 Call #R$DAFF.
  $C0BA,$06 Jump back to #R$C0B1 until *#R$D50F is #N$00.
N $C0C0 Add the bonus points. These are only for one-player games.
  $C0C0,$06 Jump to #R$C0E1 if *#R$DB2A is set.
  $C0C6,$05 Call #R$C0F6 and jump to #R$C0E1 if it has added the perfect bonus.
  $C0CB,$03 Point #REGhl at #R$CF7B.
N $C0CE Otherwise, swap the energy that the player has left for 20 points a
. unit.
@ $C0CE label=Hit_Opponent_EnergyBonus_Loop
  $C0CE,$02 Set the points to add to #N$02.
  $C0D0,$01 Stash the energy pointer on the stack.
  $C0D1,$03 Call #R$D06D.
  $C0D4,$03 Call #R$CF86.
  $C0D7,$06 Call #R$DAFF twice.
  $C0DD,$01 Restore the energy pointer from the stack.
  $C0DE,$03 Decrease the energy by one, and jump back to #R$C0CE until it has
. all gone.
N $C0E1 Wait for one second before ending the fight.
@ $C0E1 label=Hit_Opponent_Finished
  $C0E1,$03 Call #R$BF65.
  $C0E4,$01 Take the return address off the stack, as this doesn't go back to
. the main loop.
  $C0E5,$02 Set a counter of #N$32 frames.
N $C0E7 Leave the finished fight on the screen for a moment.
@ $C0E7 label=Hit_Opponent_Finished_Loop
  $C0E7,$03 Call #R$DAFF.
  $C0EA,$02 Decrease the frame counter by one and loop back to #R$C0E7 until it
. is zero.
  $C0EC,$03 Set #REGa to #N$01 and reset the zero flag, as the player has won.
  $C0EF,$03 Jump to #R$B203.

c $C0F2 Update Victory Animation
@ $C0F2 label=Update_Victory_Animation
D $C0F2 Moves on the player's victory animation.
  $C0F2,$03 Call #R$D99D.
  $C0F5,$01 Return.

c $C0F6 Add Perfect Bonus
@ $C0F6 label=Add_Perfect_Bonus
D $C0F6 Adds 5,000 points for finishing a fight without losing any energy.
R $C0F6 O:F Carry flag set if there is no bonus
E $C0F6 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AD95 }
. LIST#
  $C0F6,$07 Return with the carry flag set if *#R$CF7B is not full.
N $C0FD The energy bar goes down smoothly, but nothing is added for it here as
. the bonus is always the same.
@ $C0FD label=Add_Perfect_Bonus_Energy_Loop
  $C0FD,$04 Decrease *#R$CF7B by one.
  $C101,$01 Stash the energy on the stack.
  $C102,$03 Call #R$CF86.
  $C105,$06 Call #R$DAFF twice.
  $C10B,$01 Restore the energy from the stack.
  $C10C,$02 Jump back to #R$C0FD until it has all gone.
N $C10E Now add the points.
  $C10E,$02 Set a counter of #N$32.
N $C110 The points are added a bit at a time, so that the score can be seen
. going up.
@ $C110 label=Add_Perfect_Bonus_Points_Loop
  $C110,$02 Set the points to add to #N$10.
  $C112,$01 Stash the counter on the stack.
  $C113,$03 Call #R$D06D.
  $C116,$03 Call #R$DAFF.
  $C119,$01 Restore the counter from the stack.
  $C11A,$02 Decrease the counter by one and loop back to #R$C110 until it is
. zero.
  $C11C,$01 Reset the carry flag.
  $C11D,$01 Return.

g $C11E Opponent Move Flags
@ $C11E label=OpponentMoveFlags
D $C11E One flag for each of the first eight routines in #R$C127. The last one
. is always set, so that there is always something to do.
B $C11E,$09,$01

w $C127 Jump Table: Opponent Moves
@ $C127 label=JumpTable_OpponentMoves
D $C127 The routine for each move.
E $C127 View the equivalent data in;
. #LIST
. { #YAKF$772E }
. { #YAKFOTHER$BA11 }
. LIST#
  $C127,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $C129,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $C12B,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $C12D,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $C12F,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $C131,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $C133,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $C135,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
  $C137,$02 #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).

c $C139 Handler: Opponent
@ $C139 label=Handler_Opponent
D $C139 Continues with the current move of the opponent, or picks a new one.
  $C139,$06 Return if *#R$DB06 is not #N$03 (this is a walk, so there is no
. opponent).
  $C13F,$03 Call #R$B641.
  $C142,$07 Point #REGhl at #R$C11E and #REGix at #R$C127.
N $C149 Find the first move which has its flag set. There is always one, as the
. flag for choosing a new move never changes.
@ $C149 label=Handler_Opponent_Loop
  $C149,$04 Jump to #R$C154 if the flag for this move is set.
  $C14D,$05 Move on to the next routine and the next flag.
  $C152,$02 Jump back to #R$C149.
N $C154 Carry on with the move.
@ $C154 label=Handler_Opponent_Found
  $C154,$07 Fetch the address of the routine and jump to it.

g $C15B Opponent Walk Timer
@ $C15B label=OpponentWalkTimer
D $C15B Counts down until the end of the opponent's step.
B $C15B,$01

c $C15C Opponent: Walk
@ $C15C label=Opponent_Walk
D $C15C Walks the opponent forwards.
E $C15C View the equivalent code in;
. #LIST
. { #YAKFOTHER$E39E@bank7 }
. LIST#
  $C15C,$03 Call #R$C416.
  $C15F,$06 Jump to #R$C174 if *#R$C15B is not #N($00), as the step has already
. started.
N $C165 Swap between the two walking frames for a new step.
  $C165,$03 Point #REGhl at the opponent's sprite ID.
  $C168,$09 Use the #SPRITE$2C frame if the current one is #SPRITE($2B), or the
. #SPRITE$2B frame if it is anything else.
N $C171 The two walking frames take turns, one for each step.
@ $C171 label=Opponent_Walk_SetFrame
  $C171,$01 Write the new frame to the opponent's sprite ID.
  $C172,$02 Set the length of the step to #N$05.
N $C174 The step is over when the timer gets to zero.
@ $C174 label=Opponent_Walk_Move
  $C174,$04 Decrease *#R$C15B by one.
  $C178,$02 Jump to #R$C19A if the step is over.
  $C17A,$04 Test *#R$BF6E.
  $C17E,$02 Set the distance to move to #N$03 pixels.
  $C180,$03 Fetch the opponent's horizontal position.
  $C183,$02 Jump to #R$C18D if the opponent is facing left.
  $C185,$05 Move right, and jump to #R$C193 if this is less than #N$CC.
  $C18A,$01 Take the distance off again, as this is too close to the edge.
  $C18B,$02 Jump to #R$C193.
N $C18D Move left instead.
@ $C18D label=Opponent_Walk_Left
  $C18D,$05 Move left, and jump to #R$C193 if this is not less than #N$12.
  $C192,$01 Add the distance back on, as this is too close to the edge.
N $C193 The opponent has either moved, or been stopped by the edge of the
. screen.
@ $C193 label=Opponent_Walk_SetPosition
  $C193,$03 Write the new horizontal position of the opponent.
  $C196,$03 Call #R$B3A8 for the sound of the step.
  $C199,$01 Return.
N $C19A Finish the step.
@ $C19A label=Opponent_Walk_Finished
  $C19A,$04 Write #N$00 to *#R$C11E.
  $C19E,$03 Call #R$BE94.
  $C1A1,$03 Jump to #R$B648.

c $C1A4 Fetch Attack Shift
@ $C1A4 label=Fetch_Attack_Shift
D $C1A4 Finds how far to move the current opponent for the wider frame of an
. attack.
R $C1A4 HL Pointer to the column of #R$BE39 to use
R $C1A4 O:A Distance to move
  $C1A4,$01 Stash the controls on the stack.
  $C1A5,$08 Jump to #R$C1BA with #N$00 in #REGa if the opponent is facing right,
. as they don't need to be moved.
  $C1AD,$03 Fetch *#R$DB07.
  $C1B0,$02,b$01 Keep only bits 0-2, for the current opponent.
  $C1B2,$06 Multiply this by #N$03 and put it in #REGde.
  $C1B8,$02 Add this to #REGhl and fetch the distance.
N $C1BA #REGa has either the distance for this opponent, or #N$00 for facing
. right.
@ $C1BA label=Fetch_Attack_Shift_Return
  $C1BA,$01 Set the flags for the distance.
  $C1BB,$01 Restore the controls from the stack.
  $C1BC,$01 Return.

g $C1BD First Attack Timer
@ $C1BD label=FirstAttackTimer
D $C1BD How long is left of the first attack, or #N$00 when it is not being
. used.
B $C1BD,$01

c $C1BE Opponent: First Attack
@ $C1BE label=Opponent_FirstAttack
D $C1BE Continues with the attack which uses the #SPRITE$2D frame. This is
. started by pressing up with left or right.
N $C1BE The timer is still #N$00 on the first turn of the attack.
  $C1BE,$06 Jump to #R$C1C6 if *#R$C1BD is not #N$00.
  $C1C4,$02 Set the timer to #N$10.
N $C1C6 This is used on every turn of the attack, including the first one.
@ $C1C6 label=Opponent_FirstAttack_Tick
  $C1C6,$04 Decrease *#R$C1BD by one.
  $C1CA,$04 Jump to #R$C1DF if the timer is not #N$0D.
N $C1CE The fist or foot is out as far as it goes, so see if it has hit the
. player.
  $C1CE,$06 Call #R$C428 with #REGhl pointing at #R$BE51.
  $C1D4,$01 Return if it missed.
  $C1D5,$03 Call #R$C47A.
  $C1D8,$05 Write #N$01 to *#R$C1BD, so that the attack ends straight away.
  $C1DD,$02 Jump back to #R$C1BE.
N $C1DF The attack is over when the timer gets to zero.
@ $C1DF label=Opponent_FirstAttack_TestFinished
  $C1DF,$02 Return if the timer is not #N$00.
  $C1E1,$03 Write #N$00 to *#R$C11F.
  $C1E4,$05 Put the opponent back to the #SPRITE$2B frame.
  $C1E9,$03 Call #R$BE94.
  $C1EC,$06 Call #R$C1A4 with #REGhl pointing at #R$BE39.
  $C1F2,$08 Move the opponent back to where they were before the attack.
  $C1FA,$03 Call #R$BE94.
  $C1FD,$03 Jump to #R$B648.

g $C200 Second Attack Timer
@ $C200 label=SecondAttackTimer
D $C200 How long is left of the second attack, or #N$00 when it is not being
. used.
B $C200,$01

c $C201 Opponent: Second Attack
@ $C201 label=Opponent_SecondAttack
D $C201 Continues with the attack which uses the #SPRITE$2E frame. This is
. started by pressing fire on its own.
N $C201 The timer is still #N$00 on the first turn of the attack.
  $C201,$06 Jump to #R$C209 if *#R$C200 is not #N$00.
  $C207,$02 Set the timer to #N$10.
N $C209 This is used on every turn of the attack, including the first one.
@ $C209 label=Opponent_SecondAttack_Tick
  $C209,$04 Decrease *#R$C200 by one.
  $C20D,$04 Jump to #R$C222 if the timer is not #N$0D.
N $C211 The fist or foot is out as far as it goes, so see if it has hit the
. player.
  $C211,$06 Call #R$C428 with #REGhl pointing at #R$BE54.
  $C217,$01 Return if it missed.
  $C218,$03 Call #R$C47A.
  $C21B,$05 Write #N$01 to *#R$C200, so that the attack ends straight away.
  $C220,$02 Jump back to #R$C201.
N $C222 The attack is over when the timer gets to zero.
@ $C222 label=Opponent_SecondAttack_TestFinished
  $C222,$02 Return if the timer is not #N$00.
  $C224,$03 Write #N$00 to *#R$C120.
  $C227,$05 Put the opponent back to the #SPRITE$2B frame.
  $C22C,$06 Call #R$C1A4 with #REGhl pointing at #R$BE39(#N$BE3A).
  $C232,$08 Move the opponent back to where they were before the attack.
  $C23A,$03 Call #R$BE94.
  $C23D,$03 Jump to #R$B648.

g $C240 Third Attack Timer
@ $C240 label=ThirdAttackTimer
D $C240 How long is left of the third attack, or #N$00 when it is not being
. used.
B $C240,$01

c $C241 Opponent: Third Attack
@ $C241 label=Opponent_ThirdAttack
D $C241 Continues with the attack which uses the #SPRITE$2F frame. This is
. started by pressing down with left or right.
N $C241 The timer is still #N$00 on the first turn of the attack.
  $C241,$06 Jump to #R$C249 if *#R$C240 is not #N$00.
  $C247,$02 Set the timer to #N$10.
N $C249 This is used on every turn of the attack, including the first one.
@ $C249 label=Opponent_ThirdAttack_Tick
  $C249,$04 Decrease *#R$C240 by one.
  $C24D,$04 Jump to #R$C262 if the timer is not #N$0D.
N $C251 The fist or foot is out as far as it goes, so see if it has hit the
. player.
  $C251,$06 Call #R$C428 with #REGhl pointing at #R$BE57.
  $C257,$01 Return if it missed.
  $C258,$03 Call #R$C47A.
  $C25B,$05 Write #N$01 to *#R$C240, so that the attack ends straight away.
  $C260,$02 Jump back to #R$C241.
N $C262 The attack is over when the timer gets to zero.
@ $C262 label=Opponent_ThirdAttack_TestFinished
  $C262,$02 Return if the timer is not #N$00.
  $C264,$03 Write #N$00 to *#R$C121.
  $C267,$05 Put the opponent back to the #SPRITE$2B frame.
  $C26C,$06 Call #R$C1A4 with #REGhl pointing at #R$BE39(#N$BE3B).
  $C272,$08 Move the opponent back to where they were before the attack.
  $C27A,$03 Call #R$BE94.
  $C27D,$03 Jump to #R$B648.

c $C280 Opponent: Crouch
@ $C280 label=Opponent_Crouch
D $C280 Keeps the opponent down until the second player lets go of "X". When the
. computer is in control, they stand up again on the next turn unless "X"
. happens to be held.
  $C280,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | CAPS SHIFT | Z | X | C | V }
. TABLE#
  $C285,$03 Return if "X" is still being held.
  $C288,$04 Write #N$00 to *#R$C122.
  $C28C,$05 Put the opponent back to the #SPRITE$2B frame.
  $C291,$03 Jump to #R$BE94.

c $C294 Opponent: Choose Move
@ $C294 label=Opponent_ChooseMove
D $C294 Reads the controls for the opponent, from the second player or from
. #R$B2A6, and starts the move which they ask for.
E $C294 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. { #YAKFOTHER$F00B@bank7 }
. LIST#
  $C294,$06 Jump to #R$C2A4 if *#R$DB2A is set, as the second player is in
. control.
  $C29A,$03 Call #R$B2A6.
N $C29D The computer sets a bit for each control it wants to use, but the keys
. are the other way around, so flip them to match.
  $C29D,$02 Flip all of the bits.
  $C29F,$02,b$01 Keep only bits 0-4.
  $C2A1,$01 Store the controls in #REGc.
  $C2A2,$02 Jump to #R$C2A7.
N $C2A4 Read the keyboard for the second player.
@ $C2A4 label=Opponent_ChooseMove_SecondPlayer
  $C2A4,$03 Call #R$C52C.
N $C2A7 From here on, #REGc holds the controls with a bit reset for each one in
. use: right, left, down, up and fire for bits 0-4. #REGb has the attacks which
. are still being held from last time.
@ $C2A7 label=Opponent_ChooseMove_TestControls
  $C2A7,$04 Copy *#R$C427 to #REGb.
M $C2AB,$06 Jump to #R$C3F9 if no controls are in use.
  $C2AB,$01 Copy the controls to #REGa.
  $C2AC,$02,b$01 Flip bits 0-4.
  $C2AE,$03 Jump to #R$C3F9 if this is zero.
  $C2B1,$03 Fetch *#R$DB07.
  $C2B4,$02,b$01 Keep only bits 0-2, for the current opponent.
  $C2B6,$02 Jump to #R$C2BF if this isn't Yen-Pei.
  $C2B8,$07 Jump to #R$C3F9 if *#R$B52D is set, as Yen-Pei can't move while
. attacking with the pigtail.
N $C2BF The first attack is up with left or right.
@ $C2BF label=Opponent_ChooseMove_TestUpRight
  $C2BF,$04 Jump to #R$C301 if up is not in use.
  $C2C3,$04 Jump to #R$C2EE if right is not in use.
  $C2C7,$04 Jump to #R$C2F2 if this is still being held from last time.
  $C2CB,$02 Set bit 0, so that it only counts once.
  $C2CD,$03 Call #R$BF65.
N $C2D0 Start the first attack.
@ $C2D0 label=Opponent_ChooseMove_FirstAttack
  $C2D0,$05 Write #N$01 to *#R$C11F.
  $C2D5,$06 Call #R$C1A4 with #REGhl pointing at #R$BE39.
  $C2DB,$08 Move the opponent left by this distance.
  $C2E3,$05 Set the opponent to the #SPRITE$2D frame.
  $C2E8,$03 Call #R$BE90.
  $C2EB,$03 Jump to #R$B648.
N $C2EE Up and right has been let go.
@ $C2EE label=Opponent_ChooseMove_UpRightReleased
  $C2EE,$04 Reset bit 0 of the attacks being held.
N $C2F2 Up and right isn't a new attack, so try up and left.
@ $C2F2 label=Opponent_ChooseMove_TestUpLeft
  $C2F2,$04 Jump to #R$C301 if left is not in use.
  $C2F6,$04 Jump to #R$C305 if this is still being held from last time.
  $C2FA,$02 Set bit 1, so that it only counts once.
  $C2FC,$03 Call #R$BF34.
  $C2FF,$02 Jump to #R$C2D0.
N $C301 Up and left has been let go.
@ $C301 label=Opponent_ChooseMove_UpLeftReleased
  $C301,$04 Reset bit 1 of the attacks being held.
N $C305 The third attack is down with left or right.
@ $C305 label=Opponent_ChooseMove_TestDownRight
  $C305,$04 Jump to #R$C347 if down is not in use.
  $C309,$04 Jump to #R$C334 if right is not in use.
  $C30D,$04 Jump to #R$C338 if this is still being held from last time.
  $C311,$02 Set bit 2, so that it only counts once.
  $C313,$03 Call #R$BF65.
N $C316 Start the third attack.
@ $C316 label=Opponent_ChooseMove_ThirdAttack
  $C316,$05 Write #N$01 to *#R$C121.
  $C31B,$05 Set the opponent to the #SPRITE$2F frame.
  $C320,$06 Call #R$C1A4 with #REGhl pointing at #R$BE39(#N$BE3B).
  $C326,$08 Move the opponent left by this distance.
  $C32E,$03 Call #R$BE90.
  $C331,$03 Jump to #R$B648.
N $C334 Down and right has been let go.
@ $C334 label=Opponent_ChooseMove_DownRightReleased
  $C334,$04 Reset bit 2 of the attacks being held.
N $C338 Down and right isn't a new attack, so try down and left.
@ $C338 label=Opponent_ChooseMove_TestDownLeft
  $C338,$04 Jump to #R$C347 if left is not in use.
  $C33C,$04 Jump to #R$C34B if this is still being held from last time.
  $C340,$02 Set bit 3, so that it only counts once.
  $C342,$03 Call #R$BF34.
  $C345,$02 Jump to #R$C316.
N $C347 Down and left has been let go.
@ $C347 label=Opponent_ChooseMove_DownLeftReleased
  $C347,$04 Reset bit 3 of the attacks being held.
N $C34B The second attack is fire on its own.
@ $C34B label=Opponent_ChooseMove_TestFire
  $C34B,$04 Jump to #R$C37A if fire is not in use.
M $C34F,$07 Jump to #R$C37A if any of the directions are in use.
  $C34F,$01 Copy the controls to #REGa.
  $C350,$02,b$01 Keep only bits 0-3.
  $C352,$02,b$01 Flip bits 0-3.
  $C354,$02 Jump to #R$C37A if this is not zero.
  $C356,$04 Jump to #R$C37E if this is still being held from last time.
  $C35A,$02 Set bit 4, so that it only counts once.
  $C35C,$05 Write #N$01 to *#R$C120.
  $C361,$05 Set the opponent to the #SPRITE$2E frame.
  $C366,$06 Call #R$C1A4 with #REGhl pointing at #R$BE39(#N$BE3A).
  $C36C,$08 Move the opponent left by this distance.
  $C374,$03 Call #R$BE90.
  $C377,$03 Jump to #R$B648.
N $C37A Fire has been let go, or is being used with a direction.
@ $C37A label=Opponent_ChooseMove_FireReleased
  $C37A,$04 Reset bit 4 of the attacks being held.
N $C37E Down on its own is to crouch.
@ $C37E label=Opponent_ChooseMove_TestDown
  $C37E,$04 Jump to #R$C399 if down is not in use.
M $C382,$07 Jump to #R$C399 if any other controls are in use.
  $C382,$01 Copy the controls to #REGa.
  $C383,$02,b$01 Keep every control except for down.
  $C385,$02,b$01 Flip the same bits.
  $C387,$02 Jump to #R$C399 if this is not zero.
  $C389,$05 Write #N$01 to *#R$C122.
  $C38E,$05 Set the opponent to the #SPRITE$30 frame.
  $C393,$03 Call #R$BE90.
  $C396,$03 Jump to #R$B648.
N $C399 Left or right on its own is to walk, or to turn around when the opponent
. is facing the other way.
@ $C399 label=Opponent_ChooseMove_TestRight
  $C399,$04 Jump to #R$C3BB if right is not in use.
M $C39D,$07 Jump to #R$C3BB if any other controls are in use.
  $C39D,$01 Copy the controls to #REGa.
  $C39E,$02,b$01 Keep every control except for right.
  $C3A0,$02,b$01 Flip the same bits.
  $C3A2,$02 Jump to #R$C3BB if this is not zero.
  $C3A4,$06 Jump to #R$C3AD if the opponent is already facing right.
  $C3AA,$03 Jump to #R$BF65.
N $C3AD Start to walk.
@ $C3AD label=Opponent_ChooseMove_Walk
  $C3AD,$08 Write #N$01 to *#R$C11E and *#R$C426.
  $C3B5,$03 Call #R$BE90.
  $C3B8,$03 Jump to #R$B648.
N $C3BB Now do the same for left.
@ $C3BB label=Opponent_ChooseMove_TestLeft
  $C3BB,$04 Jump to #R$C3CF if left is not in use.
M $C3BF,$07 Jump to #R$C3CF if any other controls are in use.
  $C3BF,$01 Copy the controls to #REGa.
  $C3C0,$02,b$01 Keep every control except for left.
  $C3C2,$02,b$01 Flip the same bits.
  $C3C4,$02 Jump to #R$C3CF if this is not zero.
  $C3C6,$06 Jump to #R$C3AD if the opponent is already facing left.
  $C3CC,$03 Jump to #R$BF34.
N $C3CF Anything left over is for the weapon: up for a high one, or fire with a
. direction for the others.
@ $C3CF label=Opponent_ChooseMove_TestWeapon
  $C3CF,$04 Write the attacks being held to *#R$C427.
  $C3D3,$04 Jump to #R$C3DD if up is not in use.
  $C3D7,$05 Write #N$01 to *#R$C123.
  $C3DC,$01 Return.
N $C3DD The other two need fire as well.
@ $C3DD label=Opponent_ChooseMove_TestLowWeapon
  $C3DD,$03 Return if fire is not in use.
  $C3E0,$04 Jump to #R$C3EA if down is not in use.
  $C3E4,$05 Write #N$01 to *#R$C125.
  $C3E9,$01 Return.
N $C3EA Fire with left or right is for the middle weapon.
@ $C3EA label=Opponent_ChooseMove_TestMiddleWeapon
  $C3EA,$04 Jump to #R$C3F4 if left is not in use.
N $C3EE Left and right both use the same weapon, which goes the way that the
. opponent is already facing.
@ $C3EE label=Opponent_ChooseMove_MiddleWeapon
  $C3EE,$05 Write #N$01 to *#R$C124.
  $C3F3,$01 Return.
N $C3F4 It wasn't left, so try right.
@ $C3F4 label=Opponent_ChooseMove_TestMiddleWeaponRight
  $C3F4,$04 Jump to #R$C3EE if right is in use.
  $C3F8,$01 Return.
N $C3F9 There is nothing to do, so the opponent just stands still.
@ $C3F9 label=Opponent_ChooseMove_Stand
  $C3F9,$04 Write #N$00 to *#R$C427.
  $C3FD,$06 Jump to #R$C409 if *#R$B52D is not set.
  $C403,$03 Fetch *#R$DB07.
  $C406,$02,b$01 Keep only bits 0-2, for the current opponent.
  $C408,$01 Return if this is Yen-Pei, who is still attacking with the pigtail.
N $C409 Leave the opponent as they are if they are in the middle of using a
. weapon.
@ $C409 label=Opponent_ChooseMove_SetStanding
  $C409,$05 Return if *#R$BC4C is set.
  $C40E,$05 Set the opponent to the #SPRITE$2B frame.
  $C413,$03 Jump to #R$BE94.

c $C416 Limit Opponent Speed
@ $C416 label=Limit_Opponent_Speed
D $C416 Returns past the caller every other time that this is called.
  $C416,$07 Decrease *#R$C426 by one.
  $C41D,$01 Take the return address off the stack.
  $C41E,$01 Return past the caller if the timer is not #N$00.
  $C41F,$01 Put the return address back on the stack.
  $C420,$05 Reset *#R$C426 to #N$02.
  $C425,$01 Return.

g $C426 Opponent Speed Timer
@ $C426 label=OpponentSpeedTimer
D $C426 Counts the turns, for how often the opponent moves.
B $C426,$01

g $C427 Opponent Controls
@ $C427 label=OpponentControls
D $C427 The controls from the last move, so that a key which is held down only
. counts once.
B $C427,$01

c $C428 Test Opponent Hits Player
@ $C428 label=Test_Opponent_Hits_Player
D $C428 Checks the screen where the opponent's fist or foot is, to see if the
. player is there. Li-Jen can't hit the player like this.
R $C428 HL Pointer to the position in #R$BE51 for the first opponent
R $C428 O:F Zero flag reset if the player has been hit
E $C428 View the equivalent code in;
. #LIST
. { #YAKF$EDD3 }
. { #YAKFOTHER$C027@bank0 }
. LIST#
  $C428,$03 Fetch *#R$DB07.
  $C42B,$02,b$01 Keep only bits 0-2, for the current opponent.
  $C42D,$03 Return if this is Li-Jen.
  $C430,$08 Multiply the opponent by #N$09 and put it in #REGde.
  $C438,$04 Add this to #REGhl and copy it to #REGix (using the stack).
N $C43C Find the screen address of the row that the fist or foot is on.
  $C43C,$06 Add the vertical offset to the opponent's vertical position.
  $C442,$06 Point #REGhl at the entry for this row in #R$AD60.
  $C448,$03 Fetch the screen address of the row.
  $C44B,$02 Copy it to #REGhl (using the stack).
  $C44D,$09 Divide the opponent's horizontal position by #N($08), to get the
. column.
  $C456,$01 Store the column in #REGe.
N $C457 When the opponent is facing right, their fist or foot is on the far side
. of the sprite, so the offset is needed as well.
  $C457,$08 Jump to #R$C462 with no offset if the opponent is facing left.
  $C45F,$03 Fetch the horizontal offset.
N $C462 The offset is now right for the way that the opponent is facing.
@ $C462 label=Test_Opponent_Hits_Player_Mask
  $C462,$03 Add this to the column and move #REGhl to it.
  $C465,$08 Fetch the pixel mask, and test which way the opponent is facing.
  $C46D,$02 Jump to #R$C478 if the opponent is facing right.
  $C46F,$02 Set a counter of #N$08 bits.
N $C471 The mask is for facing right, so reverse the bits for facing left.
@ $C471 label=Test_Opponent_Hits_Player_Loop
  $C471,$04 Move one bit from the right of #REGa into the right of #REGd.
  $C475,$02 Decrease the bit counter by one and loop back to #R$C471 until all
. of them have been moved.
  $C477,$01 Copy the reversed mask to #REGa.
N $C478 #REGa now has the pixels where the fist or foot is, and #REGhl is at the
. same place on the screen.
@ $C478 label=Test_Opponent_Hits_Player_TestScreen
  $C478,$01 Test if any of these pixels are set on the screen.
  $C479,$01 Return.

c $C47A Hit Player
@ $C47A label=Hit_Player
D $C47A Shakes the player and takes some of their energy. When there is none
. left, this shows them being defeated.
E $C47A View the equivalent code in;
. #LIST
. { #YAKF$EFE1 }
. { #YAKFOTHER$ABAA }
. LIST#
  $C47A,$05 Return if *#R$AF75 is not #N($00), as the player can't be hit.
  $C47F,$03 Call #R$CA0F.
  $C482,$03 Call #R$BE94.
  $C485,$03 Call #R$B648.
  $C488,$04 Write #N$00 to *#R$B52E.
  $C48C,$04 Write #N$01 to *#R$B395.
N $C490 Shake the player from side to side, going away from the opponent first.
N $C490 #HTML(#AUDIO0(hit-player.wav)(#INCLUDE(HitPlayer)))
  $C490,$03 Point #REGhl at the player's horizontal position.
  $C493,$08 Jump to #R$C49D with a distance of #N$08 pixels to the right, if the
. opponent is facing right.
  $C49B,$02 Use #N$08 pixels to the left instead.
N $C49D The direction changes on every move, so the player always ends up back
. near to where they started.
@ $C49D label=Hit_Player_Shake
  $C49D,$02 Set a counter of #N$08 moves.
N $C49F Each move makes two clicks, which is what makes the sound.
@ $C49F label=Hit_Player_Shake_Loop
  $C49F,$03 Stash the position pointer, move counter and distance on the stack.
  $C4A2,$02 Add the distance to the player's position.
  $C4A4,$08 Jump to #R$C4AD if this is off either side of the screen.
  $C4AC,$01 Write the new position.
N $C4AD The player is drawn even when they haven't moved, so that every move
. takes the same amount of time.
@ $C4AD label=Hit_Player_Shake_Draw
  $C4AD,$03 Call #R$CAD9.
  $C4B0,$03 Call #R$B3A8.
  $C4B3,$03 Call #R$DAFF.
  $C4B6,$03 Call #R$B3A8.
  $C4B9,$03 Call #R$DAFF.
  $C4BC,$03 Restore the distance, move counter and position pointer from the
. stack.
  $C4BF,$04 Go the other way next time.
  $C4C3,$02 Decrease the move counter by one and loop back to #R$C49F until the
. player has stopped shaking.
  $C4C5,$03 Call #R$C565.
  $C4C8,$05 Return if the player still has some energy left.
N $C4CD The player has lost, so remove the weapon and show the opponent
. celebrating.
  $C4CD,$03 Write #N$00 to the weapon's sprite ID.
  $C4D0,$05 Set the border to #INK$00 and write it to *#R$AF6D.
  $C4D5,$03 Call #R$D95F.
  $C4D8,$03 Point #REGhl at #R$C512.
N $C4DB Each entry is a frame and the direction for it, so the opponent can turn
. around while they celebrate.
@ $C4DB label=Hit_Player_Victory_Loop
  $C4DB,$04 Jump to #R$C504 if this is the terminator.
  $C4DF,$03 Set the opponent to this frame.
  $C4E2,$03 Fetch the direction and move on to the next frame.
  $C4E5,$01 Stash the frame pointer on the stack.
  $C4E6,$01 Test the direction.
  $C4E7,$01 Stash the result on the stack.
  $C4E8,$03 Call #R$BF34 if the direction is not #N$00.
  $C4EB,$01 Restore the result from the stack.
  $C4EC,$03 Call #R$BF65 if the direction is #N$00.
  $C4EF,$03 Call #R$BE94.
  $C4F2,$02 Show this frame for #N$05 turns.
N $C4F4 The defeated player is animated at the same time, so their routine has
. to be called from here as well.
@ $C4F4 label=Hit_Player_Victory_Delay_Loop
  $C4F4,$03 Call #R$DAFF.
  $C4F7,$01 Stash the turn counter on the stack.
  $C4F8,$03 Call #R$D58E.
  $C4FB,$03 Call #R$CAD9.
  $C4FE,$01 Restore the turn counter from the stack.
  $C4FF,$02 Decrease the turn counter by one and loop back to #R$C4F4 until it
. is zero.
  $C501,$01 Restore the frame pointer from the stack.
  $C502,$02 Jump back to #R$C4DB.
N $C504 Wait for one second before ending the fight.
@ $C504 label=Hit_Player_Finished
  $C504,$02 Set a counter of #N$32 frames.
N $C506 Leave the finished fight on the screen for a moment.
@ $C506 label=Hit_Player_Finished_Loop
  $C506,$03 Call #R$DAFF.
  $C509,$02 Decrease the frame counter by one and loop back to #R$C506 until it
. is zero.
  $C50B,$04 Write #N$00 to *#R$D50C.
  $C50F,$03 Jump to #R$B203.

b $C512 Table: Opponent Victory Animation
@ $C512 label=Table_OpponentVictoryAnimation
D $C512 The frames to use when the opponent wins. Each one is a sprite ID and a
. direction.
  $C512,$02 The #SPRITE(#PEEK(#PC)) frame, facing left.
  $C514,$02 The #SPRITE(#PEEK(#PC)) frame, facing right.
  $C516,$02 The #SPRITE(#PEEK(#PC)) frame, facing right.
  $C518,$02 The #SPRITE(#PEEK(#PC)) frame, facing left.
  $C51A,$02 The #SPRITE(#PEEK(#PC)) frame, facing right.
  $C51C,$02 The #SPRITE(#PEEK(#PC)) frame, facing left.
  $C51E,$02 The #SPRITE(#PEEK(#PC)) frame, facing right.
  $C520,$02 The #SPRITE(#PEEK(#PC)) frame, facing right.
  $C522,$02 The #SPRITE(#PEEK(#PC)) frame, facing left.
  $C524,$02 The #SPRITE(#PEEK(#PC)) frame, facing right.
  $C526,$02 The #SPRITE(#PEEK(#PC)) frame, facing left.
  $C528,$02 The #SPRITE(#PEEK(#PC)) frame, facing right.
  $C52A,$01 Terminator.
  $C52B,$01

c $C52C Read Second Player Keys
@ $C52C label=Read_Second_Player_Keys
D $C52C Reads the keys for the second player: "A" and "D" for left and right,
. "W" for up, "X" for down and "F" to fire.
R $C52C O:C Controls, with a bit reset for each key which is held
  $C52C,$01 Stash #REGde on the stack.
  $C52D,$02 Start with every control in use.
  $C52F,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $C534,$04 Jump to #R$C53A if "F" is being held.
  $C538,$02 Set bit 4, as fire isn't in use.
N $C53A Each control is checked in turn, from bit 4 for fire down to bit 0 for
. right.
@ $C53A label=Read_Second_Player_Keys_Up
  $C53A,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FB | Q | W | E | R | T }
. TABLE#
  $C53F,$04 Jump to #R$C545 if "W" is being held.
  $C543,$02 Set bit 3, as up isn't in use.
N $C545 This is "X" and not "S", as it is below "S" on the keyboard.
@ $C545 label=Read_Second_Player_Keys_Down
  $C545,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | CAPS SHIFT | Z | X | C | V }
. TABLE#
  $C54A,$04 Jump to #R$C550 if "X" is being held.
  $C54E,$02 Set bit 2, as down isn't in use.
N $C550 Left and right are both on the same row of the keyboard, so it only
. needs to be read once.
@ $C550 label=Read_Second_Player_Keys_Left
  $C550,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $C555,$04 Jump to #R$C55B if "A" is being held.
  $C559,$02 Set bit 1, as left isn't in use.
N $C55B #REGa still has the row from the last read.
@ $C55B label=Read_Second_Player_Keys_Right
  $C55B,$04 Jump to #R$C561 if "D" is being held.
  $C55F,$02 Set bit 0, as right isn't in use.
N $C561 Every key has been checked.
@ $C561 label=Read_Second_Player_Keys_Return
  $C561,$03 Restore #REGde from the stack, and return the controls in #REGc.
  $C564,$01 Return.

c $C565 Reduce Player Energy
@ $C565 label=Reduce_Player_Energy
D $C565 Takes energy from the player and redraws the bars after each unit, so
. that they go down smoothly. This is always #N$07 units during a walk. In a
. fight it starts at #N$06 units, and goes up by one for each stage until it
. gets to #N$0F.
  $C565,$03 Fetch *#R$DB06.
  $C568,$02 Take #N$07 units during a walk.
  $C56A,$04 Jump to #R$C57A if this isn't a fight.
  $C56E,$05 Take #N$06 units plus one for each stage in a fight.
  $C573,$06 Limit this to #N$0F units.
N $C579 #REGa has the number of units for a fight, which is never more than
. #N$0F.
@ $C579 label=Reduce_Player_Energy_SetCounter
  $C579,$01 Store the number of units in #REGb.
N $C57A Take the units off one at a time, so that the bar can be seen going
. down.
@ $C57A label=Reduce_Player_Energy_Loop
  $C57A,$01 Stash the unit counter on the stack.
  $C57B,$06 Jump to #R$C585 if *#R$CF7B is already #N$00.
N $C581 See #POKE(infinite_energy,Infinite Energy).
  $C581,$04 Decrease *#R$CF7B by one.
N $C585 The bar is redrawn even when it is empty, so this always takes the same
. amount of time.
@ $C585 label=Reduce_Player_Energy_Draw
  $C585,$03 Call #R$CF86.
  $C588,$01 Restore the unit counter from the stack.
  $C589,$02 Decrease the unit counter by one and loop back to #R$C57A until they
. have all gone.
  $C58B,$01 Return.

c $C58C Stop Opponent Attacks
@ $C58C label=Stop_Opponent_Attacks
D $C58C Makes any attack which has been started finish on the next turn.
  $C58C,$0B Write #N$01 to *#R$C1BD if it is not #N$00.
N $C597 Now do the same for the second attack.
@ $C597 label=Stop_Opponent_Attacks_Second
  $C597,$0B Write #N$01 to *#R$C200 if it is not #N$00.
N $C5A2 And also for the third attack.
@ $C5A2 label=Stop_Opponent_Attacks_Third
  $C5A2,$05 Return if *#R$C240 is #N$00.
  $C5A7,$05 Write #N$01 to *#R$C240.
  $C5AC,$01 Return.

g $C5AD Small Enemy Status
@ $C5AD label=SmallEnemyStatus
D $C5AD Keeps track of the formations. The progress is #N$00 when there isn't
. one, #N$80 when one is waiting to start, then the number of enemies sent so
. far, and #N$40 when all three have been sent.
B $C5AD,$01 Formation timer.
B $C5AE,$01 Formation progress.
W $C5AF,$02 Pointer to the kind of enemy in the formation.
B $C5B1,$01 Number of enemies hit during this formation.
B $C5B2,$01 This isn't used.

g $C5B3 Opponent Defeated Flag
@ $C5B3 label=OpponentDefeatedFlag
D $C5B3 Is #N$01 when the opponent has no energy left.
B $C5B3,$01

g $C5B4 Energy Refills Earned
@ $C5B4 label=EnergyRefillsEarned
D $C5B4 Nothing more can be earned in a game once this reaches three. A refill
. is counted when it is earned, and then again at the start of each section
. while the player is still holding it.
B $C5B4,$01

g $C5B5 Energy Icons Collected
@ $C5B5 label=EnergyIconsCollected
D $C5B5 The next refill is given when there are five of these.
B $C5B5,$01

g $C5B6 Energy Refill Flag
@ $C5B6 label=EnergyRefillFlag
D $C5B6 Is #N$01 when the player has a refill ready to use.
B $C5B6,$01

c $C5B7 Initialise Small Enemies
@ $C5B7 label=Initialise_Small_Enemies
D $C5B7 Clears all of the small enemies, and the status of the formations.
  $C5B7,$05 Point #REGhl at #R$DB0A with a counter of #N$1E bytes in #REGb.
N $C5BC All of the small enemies are cleared, whether they are being used or
. not.
@ $C5BC label=Initialise_Small_Enemies_Loop
  $C5BC,$03 Write #N$00 to this byte and move on to the next one.
  $C5BF,$02 Decrease the byte counter by one and loop back to #R$C5BC until all
. of them are clear.
  $C5C1,$05 Point #REGhl at #R$C5AD with a counter of #N$07 bytes in #REGb.
N $C5C6 These are the whole of #R$C5AD, and #R$C5B3 which follows it. This is
. the only place where that flag is cleared.
@ $C5C6 label=Initialise_Small_Enemies_Status_Loop
  $C5C6,$03 Write #N$00 to this byte and move on to the next one.
  $C5C9,$02 Decrease the byte counter by one and loop back to #R$C5C6 until all
. of them are clear.
  $C5CB,$01 Return.

c $C5CC Handler: Small Enemies
@ $C5CC label=Handler_Small_Enemies
D $C5CC Moves the small enemies during the walks, and sends out new ones at
. random.
  $C5CC,$06 Return if *#R$DB06 is #N($03), as there are no small enemies in a
. fight.
  $C5D2,$03 Call #R$C7B6.
  $C5D5,$03 Call #R$C7D5.
N $C5D8 Move each of the small enemies.
  $C5D8,$06 Point #REGix at #R$DB0A with a counter of #N$04 small enemies in
. #REGb.
N $C5DE There can be up to four small enemies on the screen, but most of the
. time some of these are empty.
@ $C5DE label=Handler_Small_Enemies_Move_Loop
  $C5DE,$06 Jump to #R$C633 if there is no small enemy here.
  $C5E4,$09 Add the horizontal speed to the horizontal position.
  $C5ED,$04 Jump to #R$C5FA if the small enemy hasn't reached the left of the
. screen.
N $C5F1 The small enemy has left the screen.
@ $C5F1 label=Handler_Small_Enemies_Remove
  $C5F1,$07 Write #N$00 to the horizontal speed and the sprite ID, to remove the
. small enemy.
  $C5F8,$02 Jump to #R$C633.
N $C5FA Check the other side of the screen.
@ $C5FA label=Handler_Small_Enemies_TestRight
  $C5FA,$04 Jump to #R$C5F1 if the small enemy has reached the right of the
. screen.
N $C5FE Some of the small enemies move up and down as they go across.
  $C5FE,$09 Add the vertical speed to the vertical position.
  $C607,$04 Jump to #R$C615 if the small enemy isn't too high.
  $C60B,$08 Reverse the vertical speed.
  $C613,$02 Jump to #R$C621.
N $C615 Check if the small enemy is too low.
@ $C615 label=Handler_Small_Enemies_TestLow
  $C615,$04 Jump to #R$C621 if the small enemy isn't too low.
  $C619,$08 Reverse the vertical speed.
N $C621 Only the rolling enemies have an animation timer.
@ $C621 label=Handler_Small_Enemies_Animate
  $C621,$06 Jump to #R$C633 if the animation timer is #N$00.
  $C627,$05 Decrease the timer by one, and jump to #R$C633 if it isn't #N$00
. yet.
  $C62C,$04 Reset the timer to #N$06.
  $C630,$03 Call #R$C6F9.
N $C633 This small enemy has been dealt with, or there wasn't one here.
@ $C633 label=Handler_Small_Enemies_Next
  $C633,$05 Move on to the next small enemy.
  $C638,$02 Decrease the counter by one and loop back to #R$C5DE until all of
. them are done.
N $C63A Copy the small enemies to their sprites. The interrupts are off because
. #REGiy is needed here.
  $C63A,$01 Disable interrupts.
  $C63B,$02 Stash #REGiy on the stack.
  $C63D,$04 Point #REGix at the first small enemy's sprite.
  $C641,$06 Point #REGiy at #R$DB0A with a counter of #N$04 small enemies in
. #REGb.
N $C647 A small enemy which has been removed has a sprite ID of #N($00), so its
. sprite is hidden as well.
@ $C647 label=Handler_Small_Enemies_Sprites_Loop
  $C647,$06 Copy the horizontal position.
  $C64D,$06 Copy the vertical position.
  $C653,$06 Copy the sprite ID.
  $C659,$05 Move on to the next sprite.
  $C65E,$05 Move on to the next small enemy.
  $C663,$02 Decrease the counter by one and loop back to #R$C647 until all of
. them are done.
  $C665,$02 Restore #REGiy from the stack.
  $C667,$01 Enable interrupts.
N $C668 See if it is time to send out another one.
  $C668,$06 Jump to #R$C673 if *#R$DB09 is #N$00.
  $C66E,$04 Decrease *#R$DB09 by one.
  $C672,$01 Return.
N $C673 The delay is over.
@ $C673 label=Handler_Small_Enemies_Send
  $C673,$07 Jump to #R$C741 if there is a formation.
  $C67A,$03 Call #R$C71E.
  $C67D,$02,b$01 Keep only bits 0-2.
  $C67F,$01 Return unless this is #N($00), which is a one in eight chance.
  $C680,$03 Call #R$C71E.
  $C683,$02,b$01 Keep only bits 0-3.
  $C685,$03 Return if this is not less than #N($08), which halves the chance
. again.
  $C688,$01 Store the kind of small enemy in #REGb.
  $C689,$04 Point #REGix at #R$C6C1.
  $C68D,$03 Jump to #R$C697 if this is the first kind.
  $C690,$03 Set the length of each entry in #REGde.
N $C693 The kinds are found by counting down, as there is one entry for each of
. them.
@ $C693 label=Handler_Small_Enemies_FindKind_Loop
  $C693,$02 Move on to the next kind of small enemy.
  $C695,$02 Decrease the counter by one and loop back to #R$C693 until the right
. one is found.
N $C697 #REGix is now at the kind to send out.
@ $C697 label=Handler_Small_Enemies_FindSpace
  $C697,$05 Point #REGhl at #R$DB0A with a counter of #N$04 small enemies in
. #REGb.
N $C69C Only an empty space can be used, so the small enemies never replace each
. other.
@ $C69C label=Handler_Small_Enemies_FindSpace_Loop
  $C69C,$04 Jump to #R$C6A7 if this one is free.
  $C6A0,$04 Move on to the next small enemy.
  $C6A4,$02 Decrease the counter by one and loop back to #R$C69C until all of
. them are checked.
  $C6A6,$01 Return, as there are already four on the screen.
N $C6A7 There is room for another small enemy.
@ $C6A7 label=Handler_Small_Enemies_Start
  $C6A7,$01 Point #REGde at the free small enemy.
  $C6A8,$03 Point #REGhl at the kind of small enemy (using the stack).
  $C6AB,$05 Copy the starting values.
N $C6B0 The delay is shorter for each opponent, from #N$26 for the first one
. down to #N$0A for the last.
  $C6B0,$03 Fetch *#R$DB07.
  $C6B3,$02,b$01 Keep only bits 0-2, for the current opponent.
  $C6B5,$0B Write #N$26 to *#R$DB09, less #N$04 for each opponent.
  $C6C0,$01 Return.

b $C6C1 Table: Small Enemies
@ $C6C1 label=Table_SmallEnemies
D $C6C1 The starting values for each kind of small enemy: horizontal speed,
. position, height, vertical speed, an unused byte, animation timer and sprite
. ID. The formations only use the first six.
  $C6C1,$07 From the left, flying straight. Uses #SPRITE(#PEEK(#PC+$06)).
  $C6C8,$07 From the left, flying straight but higher up. Uses
. #SPRITE(#PEEK(#PC+$06)).
  $C6CF,$07 From the right, rolling. Uses #SPRITE(#PEEK(#PC+$06)).
  $C6D6,$07 From the right, flying straight. Uses #SPRITE(#PEEK(#PC+$06)).
  $C6DD,$07 From the right, flying straight but higher up. Uses
. #SPRITE(#PEEK(#PC+$06)).
  $C6E4,$07 From the left, rolling. Uses #SPRITE(#PEEK(#PC+$06)).
  $C6EB,$07 From the right, moving up and down quickly. Uses
. #SPRITE(#PEEK(#PC+$06)).
  $C6F2,$07 From the left, moving up and down slowly. Uses
. #SPRITE(#PEEK(#PC+$06)).

c $C6F9 Animate Small Enemy
@ $C6F9 label=Animate_Small_Enemy
D $C6F9 Switches between the two frames of the rolling enemies.
R $C6F9 IX Pointer to the small enemy
  $C6F9,$07 Jump to #R$C705 if this isn't #SPRITE$26.
  $C700,$04 Change it to #SPRITE$27.
  $C704,$01 Return.
N $C705 Change it back again.
@ $C705 label=Animate_Small_Enemy_SecondFrame
  $C705,$04 Jump to #R$C70E if this isn't #SPRITE$27.
  $C709,$04 Change it to #SPRITE$26.
  $C70D,$01 Return.
N $C70E The other two frames are for rolling to the left.
@ $C70E label=Animate_Small_Enemy_Left
  $C70E,$04 Jump to #R$C716 if this isn't #SPRITE$28.
  $C712,$04 Change it to #SPRITE$29.
N $C716 #REGa still has the old sprite ID, even if the frame has just been
. changed.
@ $C716 label=Animate_Small_Enemy_Left_SecondFrame
  $C716,$03 Return if this wasn't #SPRITE$29 to begin with.
  $C719,$04 Change it to #SPRITE$28.
  $C71D,$01 Return.

c $C71E Random Number
@ $C71E label=Random_Number
D $C71E Creates a pseudo-random number.
R $C71E O:A Random number
E $C71E View the equivalent code in;
. #LIST
. { #YAKFOTHER$B9AB }
. LIST#
  $C71E,$03 Stash #REGix and #REGbc on the stack.
  $C721,$04 Point #REGix at #R$C73F.
  $C725,$05 Rotate the second byte of the seed left, to get its top bit.
  $C72A,$08 Rotate the first byte left with this bit going into it, and merge in
. the second byte.
  $C732,$03 Fetch the old first byte.
  $C735,$03 Write the new random number to the first byte.
  $C738,$03 Write the old first byte to the second byte.
  $C73B,$03 Restore #REGbc and #REGix from the stack.
  $C73E,$01 Return.

g $C73F Random Seed
@ $C73F label=RandomSeed
D $C73F The last two random numbers.
W $C73F,$02

c $C741 Launch Formation
@ $C741 label=Launch_Formation
D $C741 Sends out three small enemies of the same kind, one after another. This
. waits until there is room for all of them.
R $C741 A Formation progress
  $C741,$03 Return if all three enemies have been sent.
  $C744,$04 Jump to #R$C783 if the formation has already started.
N $C748 Wait until there is room for three small enemies.
  $C748,$07 Point #REGix at #R$DB0A with the length of each entry in #REGde.
  $C74F,$03 Set a counter of #N$04 small enemies in #REGb, and a count of #N$00
. free ones in #REGc.
N $C752 The formation can only start when there is room for all of it.
@ $C752 label=Launch_Formation_Count_Loop
  $C752,$06 Jump to #R$C759 if there is a small enemy here.
  $C758,$01 Count another free one.
N $C759 This one has been counted, so check the next one.
@ $C759 label=Launch_Formation_Count_Next
  $C759,$02 Move on to the next small enemy.
  $C75B,$02 Decrease the counter by one and loop back to #R$C752 until all of
. them are counted.
  $C75D,$04 Return if there are fewer than three free.
  $C761,$04 Write #N$00 to *#R$C5AE, as none have been sent yet.
N $C765 Pick one of the first six kinds, and try again if the number is too
. high.
@ $C765 label=Launch_Formation_PickKind
  $C765,$03 Call #R$C71E.
  $C768,$02,b$01 Keep only bits 0-2.
  $C76A,$04 Jump to #R$C765 if this is not less than #N$06.
  $C76E,$03 Point #REGhl at #R$C6C1.
  $C771,$03 Jump to #R$C77B if this is the first kind.
  $C774,$04 Set the length of each entry in #REGde, and copy the kind to #REGb
. as a counter.
N $C778 The kinds are found by counting down, as there is one entry for each of
. them.
@ $C778 label=Launch_Formation_FindKind_Loop
  $C778,$01 Move on to the next kind of small enemy.
  $C779,$02 Decrease the counter by one and loop back to #R$C778 until the right
. one is found.
N $C77B #REGhl is now at the kind to use, which needs to be kept for all three
. enemies.
@ $C77B label=Launch_Formation_SetKind
  $C77B,$03 Write the pointer to this kind to *#R$C5AF.
  $C77E,$05 Write #N$01 to *#R$C5AD, so that the first one is sent straight
. away.
N $C783 Send the next enemy when the timer runs out.
@ $C783 label=Launch_Formation_TestTimer
  $C783,$05 Decrease *#R$C5AD by one, and return if it isn't #N$00 yet.
  $C788,$02 Reset the timer to #N$07.
  $C78A,$04 Add one to the number of enemies sent.
  $C78E,$04 Jump to #R$C794 if this isn't the third one.
  $C792,$02 Set the progress to #N($40), as this is the last one.
N $C794 The progress is either the number sent so far, or #N$40 for the last
. one.
@ $C794 label=Launch_Formation_SetProgress
  $C794,$03 Write the progress to *#R$C5AE.
  $C797,$09 Point #REGix at #R$DB0A with the length of each entry in #REGde, and
. a counter of #N$04 small enemies in #REGb.
N $C7A0 The ordinary small enemies have stopped by now, so there should always
. be a space.
@ $C7A0 label=Launch_Formation_FindSpace_Loop
  $C7A0,$06 Jump to #R$C7AA if this one is free.
  $C7A6,$02 Move on to the next small enemy.
  $C7A8,$02 Decrease the counter by one and loop back to #R$C7A0 until all of
. them are checked.
N $C7AA #REGix is now at the space for the new enemy.
@ $C7AA label=Launch_Formation_Start
  $C7AA,$03 Point #REGde at the free small enemy (using the stack).
  $C7AD,$08 Copy the starting values.
  $C7B5,$01 Return.

c $C7B6 Test Formation Finished
@ $C7B6 label=Test_Formation_Finished
D $C7B6 Lets the ordinary small enemies start again when the whole formation has
. gone.
  $C7B6,$06 Return if the whole formation hasn't been sent yet, or if there
. isn't one.
  $C7BC,$06 Point #REGhl at #R$DB0A with the length of each entry in #REGde.
  $C7C2,$03 Set a counter of #N$04 small enemies in #REGb.
N $C7C5 The formation isn't over until all of the enemies have been hit, or have
. left the screen.
@ $C7C5 label=Test_Formation_Finished_Loop
  $C7C5,$03 Return if there is still a small enemy here.
  $C7C8,$01 Move on to the next small enemy.
  $C7C9,$02 Decrease the counter by one and loop back to #R$C7C5 until all of
. them are checked.
  $C7CB,$04 Write #N$00 to *#R$C5AE, as the formation is over.
  $C7CF,$05 Write #N$0A to *#R$DB09.
  $C7D4,$01 Return.

c $C7D5 Start Formation
@ $C7D5 label=Start_Formation
D $C7D5 Starts a new formation at random.
  $C7D5,$05 Return if there is already a formation.
  $C7DA,$03 Call #R$C71E.
  $C7DD,$03 Return unless this is #N($05), which is a one in #N$0100 chance.
  $C7E0,$05 Write #N$80 to *#R$C5AE, so that #R$C741 starts one when
. there is room.
  $C7E5,$04 Write #N$00 to *#R$C5B1.
  $C7E9,$01 Return.

c $C7EA Test Player Attack
@ $C7EA label=Test_Player_Attack
D $C7EA Checks if anything is behind the player's fist or foot. This uses the
. background which was saved when the player was drawn, so it only has to look
. at one byte.
R $C7EA O:F Zero flag reset if something has been hit
R $C7EA O:C Horizontal position of the hit
  $C7EA,$07 Fetch the player's sprite ID.
  $C7F1,$03 Point #REGhl at #R$C81C.
  $C7F4,$08 Move to the entry for this frame, where each one is #N$06 bytes
. long.
  $C7FC,$06 Jump to #R$C805 if the player is facing left.
  $C802,$03 Move on to the values for facing right.
N $C805 The punches and kicks reach a different distance on each side, so there
. is a set of values for each direction.
@ $C805 label=Test_Player_Attack_FetchValues
  $C805,$03 Return if this frame isn't an attack.
  $C808,$04 Fetch the pixel mask into #REGb, and the horizontal offset into
. #REGc.
  $C80C,$06 Point #REGhl at the background which was saved from behind the
. player.
  $C812,$02 Move to the part of it where the player's fist or foot is.
  $C814,$05 Work out the horizontal position of the hit in #REGc.
  $C819,$02 Test if there are any pixels there.
  $C81B,$01 Return.

b $C81C Table: Player Attack Positions
@ $C81C label=Table_PlayerAttackPositions
D $C81C Where the player's fist or foot is for each of their frames, first
. facing left and then facing right.
.
. #TABLE(default,centre,centre)
. { =h Byte | =h Meaning }
. { #N$01 | Offset into the background saved from behind the player }
. { #N$02 | Which pixels to test }
. { #N$03 | Pixels to the right of the player's horizontal position }
. TABLE#
.
. The first byte is #N$00 when the frame isn't an attack.
E $C81C View the equivalent data in;
. #LIST
. { #YAKF$7940 }
. { #YAKFOTHER$C3C6@bank0 }
. LIST#
N $C81C Sprite #N$00 is not used.
  $C81C,$06,$03
N $C822 Standing.
  $C822,$06,$03
N $C828 Walking.
  $C828,$06,$03
N $C82E Punch.
  $C82E,$03,$01:b$01:$01 Facing left.
  $C831,$03,$01:b$01:$01 Facing right.
N $C834 Crouching.
  $C834,$06,$03
N $C83A Low kick.
  $C83A,$03,$01:b$01:$01 Facing left.
  $C83D,$03,$01:b$01:$01 Facing right.
N $C840 High kick.
  $C840,$03,$01:b$01:$01 Facing left.
  $C843,$03,$01:b$01:$01 Facing right.
N $C846 Flying kick.
  $C846,$03,$01:b$01:$01 Facing left.
  $C849,$03,$01:b$01:$01 Facing right.

c $C84C Handler: Player Attack
@ $C84C label=Handler_Player_Attack
D $C84C Checks if the player has hit anything. During a walk, hitting three
. small enemies during a formation gives an energy icon.
  $C84C,$08 Jump to #R$BF6F if *#R$DB06 is #N($03), as this is a fight.
  $C854,$06 Call #R$C7EA and jump to #R$C902 if the player hasn't hit anything.
  $C85A,$03 Call #R$B3A8.
N $C85D Find out which small enemy it was. The interrupts are off because #REGiy
. is needed here.
  $C85D,$01 Disable interrupts.
  $C85E,$02 Stash #REGiy on the stack.
  $C860,$08 Point #REGiy at #R$DB0A, and #REGix at the first small enemy's
. sprite.
  $C868,$02 Set a counter of #N$04 small enemies in #REGb.
N $C86A The test only says where the hit was, so look for a small enemy which is
. close enough to it.
@ $C86A label=Handler_Player_Attack_Loop
  $C86A,$06 Jump to #R$C87C if there is no small enemy here.
  $C870,$04 Work out how far the small enemy is from the hit.
  $C874,$04 Jump to #R$C88E if it is less than #N$0F pixels to the right.
  $C878,$04 Jump to #R$C88E if it is no more than #N$10 pixels to the left.
N $C87C This isn't the one, so try the next one.
@ $C87C label=Handler_Player_Attack_Next
  $C87C,$05 Move on to the next sprite.
  $C881,$05 Move on to the next small enemy.
  $C886,$02 Decrease the counter by one and loop back to #R$C86A until all of
. them are checked.
  $C888,$02 Restore #REGiy from the stack.
  $C88A,$01 Enable interrupts.
  $C88B,$03 Jump to #R$C902.
N $C88E This is the one which was hit.
@ $C88E label=Handler_Player_Attack_Hit
  $C88E,$08 Write #N$00 to the horizontal speed and the sprite ID, to remove the
. small enemy.
  $C896,$02 Restore #REGiy from the stack.
  $C898,$01 Enable interrupts.
  $C899,$05 Call #R$D06D to add 100 points.
  $C89E,$02 Stash the sprite pointer on the stack.
  $C8A0,$04 Set the sprite to #SPRITE($1F), for the impact.
  $C8A4,$03 Call #R$CAD9.
  $C8A7,$02 Restore the sprite pointer from the stack.
N $C8A9 A jump carries on after a hit, but any punch or kick is over.
  $C8A9,$03 Call #R$CA0F.
N $C8AC #HTML(#AUDIO0(hit-small-enemy.wav)(#INCLUDE(HitSmallEnemy)))
  $C8AC,$02 Set a counter of #N$0A frames in #REGb.
N $C8AE Everything stops while the impact is being shown.
@ $C8AE label=Handler_Player_Attack_Sound_Loop
  $C8AE,$03 Call #R$DAFF.
  $C8B1,$03 Call #R$B3A8.
  $C8B4,$02 Decrease the counter by one and loop back to #R$C8AE until the sound
. is finished.
  $C8B6,$04 Remove the impact.
  $C8BA,$06 Jump to #R$C8C3 if there is a formation.
N $C8C0 There is nothing more to add, so carry on with checking if the player
. has been hit.
@ $C8C0 label=Handler_Player_Attack_Finish
  $C8C0,$03 Jump to #R$C902.
N $C8C3 Hitting three enemies during a formation gives an energy icon.
@ $C8C3 label=Handler_Player_Attack_Formation
  $C8C3,$06 Jump to #R$C8C0 if the player already has a refill.
  $C8C9,$07 Jump to #R$C8C0 if three refills have been counted already.
  $C8D0,$06 Add one to the number of enemies hit during this formation.
  $C8D6,$04 Jump to #R$C8C0 if this isn't the third one.
  $C8DA,$02 Start counting again.
  $C8DC,$07 Add one to *#R$C5B5.
  $C8E3,$04 Jump to #R$C8EE if there aren't five of them yet.
  $C8E7,$04 Write #N$00 to *#R$C5B5.
  $C8EB,$03 Jump to #R$C9BE.
N $C8EE Show the new icon.
@ $C8EE label=Handler_Player_Attack_PrintIcons
  $C8EE,$03 Jump to #R$C9DC.

c $C8F1 Reduce Opponent Energy
@ $C8F1 label=Reduce_Opponent_Energy
D $C8F1 Takes one unit of energy from the opponent, and flags when there is none
. left.
  $C8F1,$06 Jump to #R$C8FC if *#R$CF7C is already #N$00.
  $C8F7,$05 Decrease *#R$CF7C by one, and return if there is some left.
N $C8FC The opponent has no energy left.
@ $C8FC label=Reduce_Opponent_Energy_Defeated
  $C8FC,$05 Write #N$01 to *#R$C5B3.
  $C901,$01 Return.

c $C902 Test Small Enemies Hit Player
@ $C902 label=Test_Small_Enemies_Hit_Player
D $C902 Checks if any of the small enemies have touched the player, and takes
. some of their energy if so.
N $C902 The interrupts are off because #REGiy is needed here.
  $C902,$01 Disable interrupts.
  $C903,$02 Stash #REGiy on the stack.
  $C905,$08 Point #REGix at the first small enemy's sprite, and #REGiy at
. #R$DB0A.
  $C90D,$02 Set a counter of #N$04 small enemies in #REGb.
N $C90F The screen is checked first, as it is a quick way to rule out most of
. them.
@ $C90F label=Test_Small_Enemies_Hit_Player_Loop
  $C90F,$05 Call #R$C972 and jump to #R$C924 if there is something in front of
. this one.
N $C914 This one hasn't hit the player.
@ $C914 label=Test_Small_Enemies_Hit_Player_Next
  $C914,$05 Move on to the next small enemy.
  $C919,$05 Move on to the next sprite.
  $C91E,$02 Decrease the counter by one and loop back to #R$C90F until all of
. them are checked.
  $C920,$02 Restore #REGiy from the stack.
  $C922,$01 Enable interrupts.
  $C923,$01 Return.
N $C924 This might not be the player, so check how far away they are.
@ $C924 label=Test_Small_Enemies_Hit_Player_TestDistance
  $C924,$03 Call #R$B3A8.
  $C927,$09 Work out the distance between the player and the small enemy, and
. jump to #R$C932 if it is positive.
  $C930,$02 Make it positive.
N $C932 The distance is now positive, whichever side the small enemy is on.
@ $C932 label=Test_Small_Enemies_Hit_Player_TestClose
  $C932,$04 Jump to #R$C914 if the player isn't close enough.
N $C936 The small enemy has hit the player.
  $C936,$0C Write #N$00 to the horizontal speed and both of the sprite IDs, to
. remove the small enemy.
  $C942,$02 Restore #REGiy from the stack.
  $C944,$01 Enable interrupts.
  $C945,$02 Stash the sprite pointer on the stack.
  $C947,$03 Call #R$CAD9.
  $C94A,$02 Restore the sprite pointer from the stack.
  $C94C,$04 Set the sprite to #SPRITE($1E), for the impact.
  $C950,$03 Call #R$CAD9.
  $C953,$06 Jump to #R$C966 if *#R$CF7B is already #N$00.
N $C959 See #POKE(infinite_energy,Infinite Energy).
  $C959,$06 Decrease *#R$CF7B by one, and jump to #R$C966 if there is some left.
  $C95F,$03 Call #R$D95F.
  $C962,$04 Write #N$00 to *#R$DB28.
N $C966 Pause for a moment to show the impact.
@ $C966 label=Test_Small_Enemies_Hit_Player_Pause
  $C966,$02 Set a counter of #N$0F frames in #REGb.
N $C968 Everything stops while the impact is being shown.
@ $C968 label=Test_Small_Enemies_Hit_Player_Pause_Loop
  $C968,$03 Call #R$DAFF.
  $C96B,$02 Decrease the counter by one and loop back to #R$C968 until the pause
. is over.
  $C96D,$04 Remove the impact.
  $C971,$01 Return.

c $C972 Test Small Enemy Position
@ $C972 label=Test_Small_Enemy_Position
D $C972 Checks the screen in front of a small enemy, to see if the player is
. there.
R $C972 IX Pointer to the sprite
R $C972 O:F Zero flag reset if the player is there
  $C972,$05 Return if there is no small enemy here.
  $C977,$02 Take away #N($24), as the first entry is for #SPRITE$24.
  $C979,$03 Multiply by three, as each entry is three bytes long.
  $C97C,$07 Point #REGhl at the entry for this sprite in #R$C9AC.
  $C983,$05 Add the vertical offset to the vertical position.
  $C988,$07 Multiply this by two, as each entry in the table of rows is two
. bytes.
  $C98F,$01 Stash the entry pointer on the stack.
  $C990,$07 Fetch the screen address of this row from #R$AD60.
  $C997,$01 Restore the entry pointer from the stack.
  $C998,$09 Divide the horizontal position by eight, for the column.
  $C9A1,$01 Add the horizontal offset.
  $C9A2,$01 Stash the entry pointer on the stack.
  $C9A3,$04 Point #REGhl at this column on the screen.
  $C9A7,$02 Restore the entry pointer from the stack, and move on to the pixel
. mask.
  $C9A9,$02 Test if there are any pixels there.
  $C9AB,$01 Return.

b $C9AC Table: Small Enemy Positions
@ $C9AC label=Table_SmallEnemyPositions
D $C9AC Which part of each small enemy to check: a vertical offset, a horizontal
. offset and a pixel mask.
  $C9AC,$03 Flying right.
  $C9AF,$03 Flying left.
  $C9B2,$06,$03 Rolling right.
  $C9B8,$06,$03 Rolling left.

c $C9BE Add Energy Refill
@ $C9BE label=Add_Energy_Refill
D $C9BE Swaps the energy icons for a refill, which is used by pressing "T".
  $C9BE,$03 Call #R$C9F2.
  $C9C1,$06 Call #R$DAA6 for column #N$02 on row #N$17.
  $C9C7,$05 Call #R$DAB1 to print the refill icon.
  $C9CC,$05 Write #N$01 to *#R$C5B6.
N $C9D1 #R$D037 also calls this routine to show a refill which the player
. already has, so holding on to one uses up the limit of three.
  $C9D1,$07 Add one to the number of refills earned, and return if it was
. already three.
  $C9D8,$03 Write the new number to *#R$C5B4.
  $C9DB,$01 Return.

c $C9DC Print Energy Icons
@ $C9DC label=Print_Energy_Icons
D $C9DC Prints an icon for each one which has been collected.
  $C9DC,$06 Call #R$DAA6 for column #N$02 on row #N$17.
  $C9E2,$05 Return if *#R$C5B5 is #N$00.
  $C9E7,$01 Copy the number of icons to #REGb as a counter.
N $C9E8 The print position moves along by itself, so the icons end up next to
. each other.
@ $C9E8 label=Print_Energy_Icons_Loop
  $C9E8,$01 Stash the icon counter on the stack.
  $C9E9,$05 Call #R$DAB1 to print an energy icon.
  $C9EE,$01 Restore the icon counter from the stack.
  $C9EF,$02 Decrease the counter by one and loop back to #R$C9E8 until all of
. them are printed.
  $C9F1,$01 Return.

c $C9F2 Clear Energy Icons
@ $C9F2 label=Clear_Energy_Icons
D $C9F2 Prints spaces over the energy icons.
  $C9F2,$06 Call #R$DAA6 for column #N$02 on row #N$17.
  $C9F8,$02 Set a counter of #N$05 spaces in #REGb.
N $C9FA There can be five icons at most, so this covers all of them.
@ $C9FA label=Clear_Energy_Icons_Loop
  $C9FA,$01 Stash the space counter on the stack.
  $C9FB,$05 Call #R$DAB1 to print a space.
  $CA00,$01 Restore the space counter from the stack.
  $CA01,$02 Decrease the counter by one and loop back to #R$C9FA until all of
. them are printed.
  $CA03,$01 Return.

c $CA04 Cancel Player Moves
@ $CA04 label=Cancel_Player_Moves
D $CA04 Ends whatever the player is doing on the next turn.
  $CA04,$06 Jump to #R$CA0F if the player isn't jumping.
  $CA0A,$05 Skip to the last step of the jump.
N $CA0F A timer of #N$81 means that the move ends on the next turn, and can't
. start again until the key is let go.
@ $CA0F label=Cancel_Player_Moves_OnGround
  $CA0F,$02 Set #REGb to #N$81.
  $CA11,$0A Write #N$81 to *#R$D502 if it is not #N$00.
N $CA1B A move which isn't being used is left alone, so that it doesn't start by
. mistake.
@ $CA1B label=Cancel_Player_Moves_LowKick
  $CA1B,$0A Write #N$81 to *#R$D503 if it is not #N$00.
N $CA25 Now do the same for the high kick.
@ $CA25 label=Cancel_Player_Moves_HighKick
  $CA25,$0A Write #N$81 to *#R$D504 if it is not #N$00.
N $CA2F The flying kick is different, as it counts down to #N$00 without using
. bit 7.
@ $CA2F label=Cancel_Player_Moves_FlyingKick
  $CA2F,$0B Write #N$01 to *#R$D508 if it is not #N$00.
N $CA3A Every move has been dealt with.
@ $CA3A label=Cancel_Player_Moves_Return
  $CA3A,$01 Return.

c $CA3B Mirror Sprite
@ $CA3B label=Mirror_Sprite
D $CA3B Flips the graphics of a sprite in place, so that it faces the other way.
R $CA3B A Sprite ID
  $CA3B,$08 Point #REGhl at this sprite in #R$AEE1.
  $CA43,$03 Fetch the address of its graphics into #REGde.
  $CA46,$02 Copy the address to #REGhl (using the stack).
  $CA48,$06 Fetch the width into #REGb and the height into #REGc, with #REGhl
. left pointing at the first row.
  $CA4E,$05 Write the width to *#R$CAD7.
  $CA53,$06 Point #REGix at the last byte of the first row.
  $CA59,$02 Halve the width, for the number of pairs of bytes in each row.
  $CA5B,$03 Set #REGd to #N$01 if the width is odd, as there is also a byte in
. the middle.
N $CA5E Each row is flipped by swapping the bytes at each end, working in
. towards the middle. The bits in each byte are reversed too.
@ $CA5E label=Mirror_Sprite_Row_Loop
  $CA5E,$04 Stash the pointers to each end of the row, and the pair and row
. counters on the stack.
N $CA62 The bits are moved out of one end of a register and into the other end
. of another, which turns them around.
@ $CA62 label=Mirror_Sprite_Pair_Loop
  $CA62,$02 Copy the byte from the left to #REGe.
  $CA64,$01 Start with an empty byte.
  $CA65,$18 Move each bit out of the right of #REGe and into the right of #REGa,
. which puts them in the opposite order.
  $CA7D,$01 Stash the reversed byte on the stack.
  $CA7E,$04 Copy the byte from the right to #REGe.
  $CA82,$01 Start with an empty byte.
  $CA83,$18 Move each bit out of the right of #REGe and into the right of #REGa,
. which puts them in the opposite order.
  $CA9B,$01 Write it to the left.
  $CA9C,$04 Restore the byte which came from the left from the stack, and write
. it to the right.
  $CAA0,$03 Move both of the pointers in by one byte.
  $CAA3,$02 Decrease the pair counter by one and loop back to #R$CA62 until the
. whole row is done.
  $CAA5,$04 Jump to #R$CAC5 if there is no byte in the middle.
  $CAA9,$02 Copy the byte in the middle to #REGe.
  $CAAB,$01 Start with an empty byte.
  $CAAC,$18 Move each bit out of the right of #REGe and into the right of #REGa,
. which puts them in the opposite order.
  $CAC4,$01 Write it back.
N $CAC5 Both halves have been swapped over, so move on to the next row.
@ $CAC5 label=Mirror_Sprite_NextRow
  $CAC5,$04 Restore the pair and row counters, and the pointers to each end of
. the row from the stack.
  $CAC9,$01 Stash the middle byte flag on the stack.
  $CACA,$07 Move both of the pointers down to the next row.
  $CAD1,$01 Restore the middle byte flag from the stack.
  $CAD2,$04 Decrease the row counter by one and loop back to #R$CA5E until the
. whole sprite is done.
  $CAD6,$01 Return.

g $CAD7 Mirror Sprite Width
@ $CAD7 label=MirrorSpriteWidth
D $CAD7 The width in bytes of the sprite which is being flipped.
W $CAD7,$02

c $CAD9 Draw Sprites
@ $CAD9 label=Draw_Sprites
D $CAD9 Redraws every sprite which has moved or changed. Any which overlap are
. put together in the workspace first, then copied to the screen together so
. that they don't flicker.
E $CAD9 View the equivalent code in;
. #LIST
. { #YAKF$E6CF }
. { #YAKFOTHER$B423 }
. LIST#
N $CAD9 The interrupts are off because #REGiy is needed here.
  $CAD9,$01 Disable interrupts.
  $CADA,$02 Stash #REGiy on the stack.
N $CADC Look up the graphics for each sprite.
  $CADC,$09 Point #REGix at #R$5CB6 with a counter of #N$10 sprites in #REGb,
. and the length of each entry in #REGde.
N $CAE5 The graphics can change even when the sprite ID doesn't, as each
. opponent uses the same IDs. That is why they are looked up every time.
@ $CAE5 label=Draw_Sprites_LookUp_Loop
  $CAE5,$04 Clear the redraw state.
  $CAE9,$0D Point #REGhl at this sprite in #R$AEE1.
  $CAF6,$04 Fetch the address of its graphics into #REGhl.
  $CAFA,$04 Write the width.
  $CAFE,$05 Write the height.
  $CB03,$07 Write the pointer to the graphics.
  $CB0A,$02 Move on to the next sprite.
  $CB0C,$02 Decrease the sprite counter by one and loop back to #R$CAE5 until
. all of them are done.
N $CB0E Look for a sprite which hasn't been dealt with yet. This starts again
. from the first one after each area has been redrawn.
@ $CB0E label=Draw_Sprites_FindSprite
  $CB0E,$06 Point #REGix at #R$5CB6 with a counter of #N$10 sprites in #REGb.
N $CB14 Any sprite which was part of an earlier area is already finished with,
. so this only finds new ones.
@ $CB14 label=Draw_Sprites_FindSprite_Loop
  $CB14,$07 Jump to #R$CBC0 if this sprite has already been dealt with.
  $CB1B,$09 Jump to #R$CBC0 if there is no sprite here now, and there wasn't one
. before.
N $CB24 Set the area to cover this sprite, both where it was and where it is
. now.
  $CB24,$06 Jump to #R$CB41 if it was already on the screen.
  $CB2A,$03 Fetch the left edge into #REGl.
  $CB2D,$0B Add the width in pixels to get the right edge in #REGh.
  $CB38,$03 Fetch the top edge into #REGe.
  $CB3B,$04 Add the height to get the bottom edge.
  $CB3F,$02 Jump to #R$CB5C.
N $CB41 The sprite was on the screen before.
@ $CB41 label=Draw_Sprites_TestRemoved
  $CB41,$06 Jump to #R$CB6D if it is still there.
N $CB47 It has been removed, so only use where it was.
  $CB47,$03 Fetch the previous left edge into #REGl.
  $CB4A,$0B Add the previous width in pixels to get the right edge in #REGh.
  $CB55,$03 Fetch the previous top edge into #REGe.
  $CB58,$04 Add the previous height to get the bottom edge.
N $CB5C The sprite is only in one place, so these are the edges of the area as
. they are.
@ $CB5C label=Draw_Sprites_SetArea
  $CB5C,$0F Write all four edges to *#R$AF67.
  $CB6B,$02 Jump to #R$CBB9.
N $CB6D Cover both of the positions.
@ $CB6D label=Draw_Sprites_SetArea_BothPositions
  $CB6D,$06 Fetch the current and previous left edges.
  $CB73,$01 Stash them on the stack.
  $CB74,$07 Call #R$CF29 and use the lower one for the left of the area.
  $CB7B,$01 Restore the left edges from the stack.
  $CB7C,$0B Add the current width in pixels to get the current right edge.
  $CB87,$0B Add the previous width in pixels to get the previous right edge.
  $CB92,$07 Call #R$CF29 and use the higher one for the right of the area.
  $CB99,$06 Fetch the current and previous top edges.
  $CB9F,$01 Stash them on the stack.
  $CBA0,$07 Call #R$CF29 and use the lower one for the top of the area.
  $CBA7,$01 Restore the top edges from the stack.
  $CBA8,$05 Add the current height to get the current bottom edge.
  $CBAD,$05 Add the previous height to get the previous bottom edge.
  $CBB2,$07 Call #R$CF29 and use the higher one for the bottom of the area.
N $CBB9 The area starts with just this sprite.
@ $CBB9 label=Draw_Sprites_StartArea
  $CBB9,$05 Mark this sprite as being part of the area.
  $CBBE,$02 Jump to #R$CBF8.
N $CBC0 There is nothing to do for this sprite.
@ $CBC0 label=Draw_Sprites_FindSprite_Next
  $CBC0,$05 Move on to the next sprite.
  $CBC5,$04 Decrease the sprite counter by one and loop back to #R$CB14 until
. all of them are checked.
N $CBC9 Everything has been drawn, so remember where all of the sprites are for
. next time.
  $CBC9,$09 Point #REGix at #R$5CB6 with a counter of #N$10 sprites in #REGb,
. and the length of each entry in #REGde.
N $CBD2 The next call uses these to work out what has changed, and which parts
. of the screen to put back.
@ $CBD2 label=Draw_Sprites_SetPrevious_Loop
  $CBD2,$0C Copy the position.
  $CBDE,$06 Copy the sprite ID.
  $CBE4,$0C Copy the height and the width.
  $CBF0,$02 Move on to the next sprite.
  $CBF2,$02 Decrease the sprite counter by one and loop back to #R$CBD2 until
. all of them are done.
  $CBF4,$02 Restore #REGiy from the stack.
  $CBF6,$01 Enable interrupts.
  $CBF7,$01 Return.
N $CBF8 Add any other sprites which overlap the area. Each one can make the area
. larger, so this is repeated until there are no more to add.
@ $CBF8 label=Draw_Sprites_FindOverlaps
  $CBF8,$04 Point #REGix at #R$5CB6.
  $CBFC,$05 Write #N$FF to *#R$AF65.
  $CC01,$02 Set a counter of #N$10 sprites in #REGb.
N $CC03 A sprite needs to be redrawn if it is in the area now, or if it was
. there before.
@ $CC03 label=Draw_Sprites_FindOverlaps_Loop
  $CC03,$01 Stash the sprite counter on the stack.
  $CC04,$07 Jump to #R$CD39 if this sprite has already been dealt with.
N $CC0B See if the sprite overlaps the area where it is now.
  $CC0B,$06 Jump to #R$CC3B if there is no sprite here now.
  $CC11,$03 Point #REGhl at #R$AF67.
  $CC14,$0C Work out the right edge of the sprite.
  $CC20,$03 Jump to #R$CC3B if all of it is to the left of the area.
  $CC23,$07 Jump to #R$CC3B if all of it is to the right of the area.
  $CC2A,$0A Jump to #R$CC3B if all of it is above the area.
  $CC34,$07 Jump to #R$CC70 if none of it is below the area, as they overlap.
N $CC3B See if the sprite overlapped the area where it was before.
@ $CC3B label=Draw_Sprites_TestPreviousOverlap
  $CC3B,$07 Jump to #R$CD39 if there wasn't a sprite here before.
  $CC42,$03 Point #REGhl at #R$AF67.
  $CC45,$0C Work out the previous right edge of the sprite.
  $CC51,$04 Jump to #R$CD39 if all of it was to the left of the area.
  $CC55,$08 Jump to #R$CD39 if all of it was to the right of the area.
  $CC5D,$0B Jump to #R$CD39 if all of it was above the area.
  $CC68,$08 Jump to #R$CD39 if all of it was below the area.
N $CC70 This sprite overlaps, so add it to the area.
@ $CC70 label=Draw_Sprites_AddSprite
  $CC70,$05 Mark this sprite as being part of the area.
  $CC75,$05 Write #N$00 to *#R$AF65, so that all of the sprites are checked
. again.
  $CC7A,$06 Jump to #R$CC8E if it was already on the screen.
  $CC80,$0C Fetch the position, width and height.
  $CC8C,$02 Jump to #R$CCA0.
N $CC8E The sprite was on the screen before.
@ $CC8E label=Draw_Sprites_AddSprite_TestRemoved
  $CC8E,$06 Jump to #R$CCD1 if it is still there.
  $CC94,$0C Fetch the previous position, width and height.
N $CCA0 Only one of the positions is needed.
@ $CCA0 label=Draw_Sprites_AddSprite_OnePosition
  $CCA0,$0C Call #R$CF29 and use the lower of the two left edges for the area.
  $CCAC,$09 Work out the right edge of the sprite.
  $CCB5,$0B Call #R$CF29 and use the higher of the two right edges for the area.
  $CCC0,$0C Call #R$CF29 and use the lower of the two top edges for the area.
  $CCCC,$03 Work out the bottom edge of the sprite.
  $CCCF,$02 Jump to #R$CD2E.
N $CCD1 Cover both of the positions.
@ $CCD1 label=Draw_Sprites_AddSprite_BothPositions
  $CCD1,$06 Fetch the current and previous left edges.
  $CCD7,$01 Stash them on the stack.
  $CCD8,$0E Call #R$CF29 twice, and use the lowest of the three left edges for
. the area.
  $CCE6,$01 Restore the left edges from the stack.
  $CCE7,$0B Add the current width in pixels to get the current right edge.
  $CCF2,$0B Add the previous width in pixels to get the previous right edge.
  $CCFD,$0E Call #R$CF29 twice, and use the highest of the three right edges for
. the area.
  $CD0B,$06 Fetch the current and previous top edges.
  $CD11,$01 Stash them on the stack.
  $CD12,$0E Call #R$CF29 twice, and use the lowest of the three top edges for
. the area.
  $CD20,$01 Restore the top edges from the stack.
  $CD21,$05 Add the current height to get the current bottom edge.
  $CD26,$05 Add the previous height to get the previous bottom edge.
  $CD2B,$03 Call #R$CF29 for the higher one.
N $CD2E All of the different cases join up here, with the bottom edge of the
. sprite still to add.
@ $CD2E label=Draw_Sprites_AddSprite_SetBottom
  $CD2E,$0B Call #R$CF29 and use the higher bottom edge for the area.
N $CD39 This sprite has been added, or it doesn't overlap.
@ $CD39 label=Draw_Sprites_FindOverlaps_Next
  $CD39,$05 Move on to the next sprite.
  $CD3E,$01 Restore the sprite counter from the stack.
  $CD3F,$04 Decrease the sprite counter by one and loop back to #R$CC03 until
. all of them are checked.
  $CD43,$07 Jump to #R$CBF8 if any sprites were added.
N $CD4A See if anything in the area needs to be redrawn, starting from the
. sprite at the back. Any which haven't changed, and have nothing changing
. behind them, can be left as they are.
  $CD4A,$06 Point #REGix at the last sprite in #R$5CB6 with a counter of #N$10
. sprites in #REGb.
N $CD50 As soon as one change is found, everything in front of it has to be
. redrawn as well.
@ $CD50 label=Draw_Sprites_TestChanged_Loop
  $CD50,$07 Jump to #R$CD74 if this sprite isn't part of the area.
  $CD57,$08 Jump to #R$CD7E if the sprite ID has changed.
  $CD5F,$08 Jump to #R$CD7E if the horizontal position has changed.
  $CD67,$08 Jump to #R$CD7E if the vertical position has changed.
  $CD6F,$05 Mark this sprite as finished.
N $CD74 This one doesn't need to be redrawn.
@ $CD74 label=Draw_Sprites_TestChanged_Next
  $CD74,$05 Move back to the previous sprite.
  $CD79,$02 Decrease the sprite counter by one and loop back to #R$CD50 until
. all of them are checked.
  $CD7B,$03 Jump to #R$CB0E, as nothing in this area has changed.
N $CD7E Copy this area of the screen to the workspace.
@ $CD7E label=Draw_Sprites_CopyArea
  $CD7E,$0E Point #REGiy at the top row of the area in #R$AD60.
  $CD8C,$09 Divide the left edge of the area by eight, to get the column.
  $CD95,$0A Add this to the address of the row, to point #REGhl at the top left
. of the area on the screen.
  $CD9F,$04 Point #REGde at the workspace, using *#R$AF63.
  $CDA3,$09 Work out the height of the area in #REGc.
  $CDAC,$0A Divide the left edge of the area by eight, and store the column in
. #REGb.
  $CDB6,$09 Divide the right edge by eight, to get its column.
  $CDBF,$04 Write the difference to *#R$AF66, as the width in bytes.
N $CDC3 The workspace has no gaps between the rows, unlike the screen.
@ $CDC3 label=Draw_Sprites_CopyArea_Row_Loop
  $CDC3,$04 Copy the width to #REGb as a counter.
N $CDC7 Only the bytes which are inside the area are copied.
@ $CDC7 label=Draw_Sprites_CopyArea_Byte_Loop
  $CDC7,$04 Copy a byte and move on to the next one.
  $CDCB,$02 Decrease the byte counter by one and loop back to #R$CDC7 until the
. whole row is copied.
  $CDCD,$04 Move on to the next row in the table.
  $CDD1,$09 Divide the left edge of the area by eight, to get the column.
  $CDDA,$0A Add this to the address of the row, to point #REGhl at the start of
. the next row of the area.
  $CDE4,$03 Decrease the row counter by one and loop back to #R$CDC3 until the
. whole area is copied.
N $CDE7 Remove the sprites from the workspace, by putting back the background
. from behind each one. They were drawn from the back to the front, so this has
. to start at the front.
  $CDE7,$06 Point #REGix at #R$5CB6 with a counter of #N$10 sprites in #REGb.
N $CDED Only the sprites which were on the screen before have a background to
. put back.
@ $CDED label=Draw_Sprites_Restore_Loop
  $CDED,$01 Stash the sprite counter on the stack.
  $CDEE,$07 Jump to #R$CE49 if this sprite isn't part of the area.
  $CDF5,$06 Jump to #R$CE49 if there wasn't a sprite here before.
  $CDFB,$09 Work out how many rows down from the top of the area it was.
  $CE04,$09 Point #REGhl at the workspace, with the width of the area in #REGde.
  $CE0D,$04 Jump to #R$CE14 if it was on the top row.
N $CE11 The rows are found by counting down, as the width of the workspace
. changes each time.
@ $CE11 label=Draw_Sprites_Restore_FindRow_Loop
  $CE11,$01 Move down a row.
  $CE12,$02 Decrease the counter by one and loop back to #R$CE11 until the right
. row is found.
N $CE14 #REGhl is now at the start of the correct row.
@ $CE14 label=Draw_Sprites_Restore_FindColumn
  $CE14,$0A Divide the left edge of the area by eight, and store the column in
. #REGc.
  $CE1E,$09 Divide the sprite's previous horizontal position by eight, to get
. its column.
  $CE27,$03 Move right by the difference, to where the sprite was.
  $CE2A,$06 Point #REGde at the saved background.
  $CE30,$03 Fetch the previous height into #REGc as a row counter.
N $CE33 The background was saved without any gaps, so #REGde just carries on
. from one row to the next.
@ $CE33 label=Draw_Sprites_Restore_Row_Loop
  $CE33,$01 Stash the workspace pointer on the stack.
  $CE34,$03 Fetch the previous width into #REGb as a byte counter.
N $CE37 This also removes the sprite, as it was part of what was copied from the
. screen.
@ $CE37 label=Draw_Sprites_Restore_Byte_Loop
  $CE37,$04 Copy a byte and move on to the next one.
  $CE3B,$02 Decrease the byte counter by one and loop back to #R$CE37 until the
. whole row is copied.
  $CE3D,$01 Restore the workspace pointer from the stack.
  $CE3E,$08 Move down to the next row of the workspace.
N $CE46 #REGhl is now directly below the start of the last row.
@ $CE46 label=Draw_Sprites_Restore_NextRow
  $CE46,$03 Decrease the row counter by one and loop back to #R$CE33 until all
. of it is copied.
N $CE49 This background has been put back, or there wasn't one.
@ $CE49 label=Draw_Sprites_Restore_Next
  $CE49,$05 Move on to the next sprite.
  $CE4E,$01 Restore the sprite counter from the stack.
  $CE4F,$02 Decrease the sprite counter by one and loop back to #R$CDED until
. all of them are removed.
N $CE51 Draw the sprites in the workspace in their new positions, from the back
. to the front.
  $CE51,$06 Point #REGix at the last sprite in #R$5CB6 with a counter of #N$10
. sprites in #REGb.
N $CE57 Working from the back means that the sprites in front are drawn over the
. others.
@ $CE57 label=Draw_Sprites_Draw_Loop
  $CE57,$01 Stash the sprite counter on the stack.
  $CE58,$08 Jump to #R$CECA if this sprite isn't part of the area.
  $CE60,$05 Mark this sprite as finished.
  $CE65,$07 Jump to #R$CECA if there is no sprite here now.
  $CE6C,$09 Work out how many rows down from the top of the area it is.
  $CE75,$09 Point #REGhl at the workspace, with the width of the area in #REGde.
  $CE7E,$04 Jump to #R$CE85 if it is on the top row.
N $CE82 The rows are found by counting down, as the width of the workspace
. changes each time.
@ $CE82 label=Draw_Sprites_Draw_FindRow_Loop
  $CE82,$01 Move down a row.
  $CE83,$02 Decrease the counter by one and loop back to #R$CE82 until the right
. row is found.
N $CE85 Dividing by eight means that a sprite can only be drawn at the start of
. a column, even though the positions are in pixels.
@ $CE85 label=Draw_Sprites_Draw_FindColumn
  $CE85,$0A Divide the left edge of the area by eight, and store the column in
. #REGc.
  $CE8F,$09 Divide the sprite's horizontal position by eight, to get its column.
  $CE98,$03 Move right by the difference, to where the sprite goes.
  $CE9B,$09 Point #REGiy at the space for the saved background (using the
. stack).
  $CEA4,$06 Point #REGde at the graphics.
  $CEAA,$03 Fetch the height into #REGc as a row counter.
N $CEAD Each row is drawn from the left, and the background is saved as it goes.
@ $CEAD label=Draw_Sprites_Draw_Row_Loop
  $CEAD,$03 Fetch the width into #REGb as a byte counter.
  $CEB0,$01 Stash the workspace pointer on the stack.
N $CEB1 The background needs to be kept, so that the sprite can be removed the
. next time.
@ $CEB1 label=Draw_Sprites_Draw_Byte_Loop
  $CEB1,$04 Save the background.
  $CEB5,$03 Merge the graphics into the workspace.
  $CEB8,$04 Move on to the next byte.
  $CEBC,$02 Decrease the byte counter by one and loop back to #R$CEB1 until the
. whole row is drawn.
  $CEBE,$01 Restore the workspace pointer from the stack.
  $CEBF,$08 Move down to the next row of the workspace.
N $CEC7 #REGhl is now directly below the start of the last row.
@ $CEC7 label=Draw_Sprites_Draw_NextRow
  $CEC7,$03 Decrease the row counter by one and loop back to #R$CEAD until the
. whole sprite is drawn.
N $CECA This sprite has been drawn, or it isn't needed.
@ $CECA label=Draw_Sprites_Draw_Next
  $CECA,$05 Move back to the previous sprite.
  $CECF,$01 Restore the sprite counter from the stack.
  $CED0,$04 Decrease the sprite counter by one and loop back to #R$CE57 until
. all of them are drawn.
N $CED4 Copy the finished area back to the screen.
  $CED4,$0E Point #REGiy at the top row of the area in #R$AD60.
  $CEE2,$09 Divide the left edge of the area by eight, to get the column.
  $CEEB,$0A Add this to the address of the row, to point #REGhl at the top left
. of the area on the screen.
  $CEF5,$04 Point #REGde at the workspace, using *#R$AF63.
  $CEF9,$09 Work out the height of the area in #REGc.
N $CF02 Everything in the area is finished, so this is the only time that the
. screen is changed.
@ $CF02 label=Draw_Sprites_ShowArea_Row_Loop
  $CF02,$04 Copy the width to #REGb as a counter.
N $CF06 Only the bytes which are inside the area are copied.
@ $CF06 label=Draw_Sprites_ShowArea_Byte_Loop
  $CF06,$04 Copy a byte and move on to the next one.
  $CF0A,$02 Decrease the byte counter by one and loop back to #R$CF06 until the
. whole row is copied.
  $CF0C,$04 Move on to the next row in the table.
  $CF10,$09 Divide the left edge of the area by eight, to get the column.
  $CF19,$0A Add this to the address of the row, to point #REGhl at the start of
. the next row of the area.
  $CF23,$03 Decrease the row counter by one and loop back to #R$CF02 until the
. whole area is copied.
  $CF26,$03 Jump to #R$CB0E to look for another sprite.

c $CF29 Sort Pair
@ $CF29 label=Sort_Pair
D $CF29 Puts the values in #REGh and #REGl in order.
R $CF29 H First value
R $CF29 L Second value
R $CF29 O:L The lower value
R $CF29 O:H The higher value
  $CF29,$03 Return if #REGl is lower than #REGh.
  $CF2C,$02 Swap them over.
  $CF2E,$01 Return.

c $CF2F Remove Sprites
@ $CF2F label=Remove_Sprites
D $CF2F Removes all of the sprites from the screen.
  $CF2F,$09 Point #REGix at #R$5CB6 with a counter of #N$10 sprites in #REGb,
. and the length of each entry in #REGde.
  $CF38,$01 Set #REGa to #N($00), for no sprite.
N $CF39 The previous sprite IDs are left alone, so that the sprites are properly
. removed from the screen.
@ $CF39 label=Remove_Sprites_Loop
  $CF39,$03 Clear the sprite ID.
  $CF3C,$02 Move on to the next sprite.
  $CF3E,$02 Decrease the sprite counter by one and loop back to #R$CF39 until
. all of them are clear.
  $CF40,$03 Jump to #R$CAD9.

c $CF43 Set Up Sprite
@ $CF43 label=Set_Up_Sprite
D $CF43 Reserves enough space to save the background behind a sprite.
R $CF43 B Sprite ID
R $CF43 C Position in the sprite table
R $CF43 DE Pointer to the free space
R $CF43 O:DE Pointer to the next free space
  $CF43,$01 Stash the sprite ID and position on the stack.
  $CF44,$03 Set a counter of #N$10 in #REGb, which is the length of each entry
. in the sprite table.
N $CF47 The offset is worked out by adding, as there is no multiply instruction.
@ $CF47 label=Set_Up_Sprite_Position_Loop
  $CF47,$01 Add the position in the sprite table.
  $CF48,$02 Decrease the counter by one and loop back to #R$CF47 until the
. offset is found.
  $CF4A,$03 Add any carry to the high byte of the offset.
N $CF4D #REGb has the high byte of the offset, which is #N$00 from the end of
. the loop unless there was a carry.
@ $CF4D label=Set_Up_Sprite_SetID
  $CF4D,$07 Point #REGix at this entry in #R$5CB6.
  $CF54,$01 Restore the sprite ID and position from the stack.
  $CF55,$03 Write the sprite ID.
  $CF58,$09 Point #REGhl at this sprite in #R$AEE1.
  $CF61,$04 Fetch the address of its graphics into #REGhl.
  $CF65,$02 Fetch the width into #REGb, and move on to the height.
  $CF67,$02 Start the total from #N$00.
N $CF69 The space has to hold every byte of the sprite, so this multiplies the
. width by the height.
@ $CF69 label=Set_Up_Sprite_Size_Loop
  $CF69,$04 Add the height, with any carry going into #REGc.
N $CF6D The total is kept in #REGc and #REGa, as it can be more than #N$FF.
@ $CF6D label=Set_Up_Sprite_Size_Next
  $CF6D,$02 Decrease the width by one and loop back to #R$CF69 until the size in
. bytes is found.
  $CF6F,$02 Move the size to #REGbc.
  $CF71,$06 Write the pointer to the space for the saved background.
  $CF77,$03 Move #REGde past the end of this space.
  $CF7A,$01 Return.

g $CF7B Player Energy
@ $CF7B label=PlayerEnergy
D $CF7B How much energy the player has left. Full energy is #N($58), which is
. one for each pixel of the bar.
B $CF7B,$01

g $CF7C Opponent Energy
@ $CF7C label=OpponentEnergy
D $CF7C How much energy the opponent has left.
B $CF7C,$01

c $CF7D Reset Energy
@ $CF7D label=Reset_Energy
D $CF7D Gives full energy to the player and the opponent.
  $CF7D,$05 Write #N$58 to *#R$CF7B.
  $CF82,$03 Write #N$58 to *#R$CF7C.
  $CF85,$01 Return.

c $CF86 Draw Energy
@ $CF86 label=Draw_Energy
D $CF86 Draws both energy bars. They change to #INK$02 when there isn't much
. left.
E $CF86 View the equivalent code in;
. #LIST
. { #YAKF$752F }
. { #YAKFOTHER$B7F4 }
. LIST#
N $CF86 The player's bar goes from left to right.
  $CF86,$03 Fetch *#R$CF7B.
  $CF89,$02 Start a count of the full characters in #REGb.
N $CF8B Each full character is eight pixels wide, so this is a division by
. eight.
@ $CF8B label=Draw_Energy_Player_Divide_Loop
  $CF8B,$04 Take away eight pixels, and jump to #R$CF92 if there weren't that
. many left.
  $CF8F,$01 Count another full character.
  $CF90,$02 Jump to #R$CF8B.
N $CF92 Work out the character at the end of the bar.
@ $CF92 label=Draw_Energy_Player_Remainder
  $CF92,$04 Restore the pixels which are left over, and jump to #R$CFA0 if there
. are none.
  $CF96,$03 Copy the number of pixels to #REGc, and start with only the leftmost
. one.
N $CF99 The pixels are added from the left, so that the bar is always joined up.
@ $CF99 label=Draw_Energy_Player_Remainder_Loop
  $CF99,$03 Decrease the pixel counter by one, and jump to #R$CFA0 when all of
. them are set.
  $CF9C,$02 Set the next pixel to the right.
  $CF9E,$02 Jump to #R$CF99.
N $CFA0 Draw the player's bar.
@ $CFA0 label=Draw_Energy_Player_Draw
  $CFA0,$01 Store the last character in #REGc.
  $CFA1,$09 Point #REGix at pixel row #N$18 in #R$AD60.
  $CFAA,$0A Point #REGhl at column #N$11 of this row.
  $CFB4,$02 Set a counter of #N$08 pixel rows in #REGe.
N $CFB6 Every pixel row of the bar is the same.
@ $CFB6 label=Draw_Energy_Player_Row_Loop
  $CFB6,$02 Stash the screen pointer, and the bar on the stack.
N $CFB8 The full part of the bar is drawn first.
@ $CFB8 label=Draw_Energy_Player_Full_Loop
  $CFB8,$04 Jump to #R$CFC1 if there are no full characters.
  $CFBC,$03 Draw a full character and move right.
  $CFBF,$02 Decrease the counter by one and loop back to #R$CFB8 until all of
. them are drawn.
N $CFC1 This is the end of the bar, which might only be partly full.
@ $CFC1 label=Draw_Energy_Player_Last
  $CFC1,$01 Restore the bar from the stack.
  $CFC2,$05 Jump to #R$CFC8 if the bar is completely full.
  $CFC7,$01 Draw the last character.
N $CFC8 This row is finished.
@ $CFC8 label=Draw_Energy_Player_NextRow
  $CFC8,$02 Restore the screen pointer from the stack, and move down a pixel
. row.
  $CFCA,$03 Decrease the row counter by one and loop back to #R$CFB6 until the
. whole bar is drawn.
N $CFCD The opponent's bar goes from right to left.
  $CFCD,$03 Fetch *#R$CF7C.
  $CFD0,$02 Start a count of the full characters in #REGb.
N $CFD2 Each full character is eight pixels wide, so this is a division by
. eight.
@ $CFD2 label=Draw_Energy_Opponent_Divide_Loop
  $CFD2,$04 Take away eight pixels, and jump to #R$CFD9 if there weren't that
. many left.
  $CFD6,$01 Count another full character.
  $CFD7,$02 Jump to #R$CFD2.
N $CFD9 Work out the character at the end of the bar.
@ $CFD9 label=Draw_Energy_Opponent_Remainder
  $CFD9,$04 Restore the pixels which are left over, and jump to #R$CFE7 if there
. are none.
  $CFDD,$03 Copy the number of pixels to #REGc, and start with only the
. rightmost one.
N $CFE0 The pixels are added from the right, as this bar is the other way
. around.
@ $CFE0 label=Draw_Energy_Opponent_Remainder_Loop
  $CFE0,$03 Decrease the pixel counter by one, and jump to #R$CFE7 when all of
. them are set.
  $CFE3,$02 Set the next pixel to the left.
  $CFE5,$02 Jump to #R$CFE0.
N $CFE7 Draw the opponent's bar.
@ $CFE7 label=Draw_Energy_Opponent_Draw
  $CFE7,$01 Store the last character in #REGc.
  $CFE8,$09 Point #REGix at pixel row #N$18 in #R$AD60.
  $CFF1,$0A Point #REGhl at column #N$0C of this row.
  $CFFB,$02 Set a counter of #N$08 pixel rows in #REGe.
N $CFFD Every pixel row of the bar is the same.
@ $CFFD label=Draw_Energy_Opponent_Row_Loop
  $CFFD,$02 Stash the screen pointer, and the bar on the stack.
N $CFFF The full part of the bar is drawn first.
@ $CFFF label=Draw_Energy_Opponent_Full_Loop
  $CFFF,$04 Jump to #R$D008 if there are no full characters.
  $D003,$03 Draw a full character and move left.
  $D006,$02 Decrease the counter by one and loop back to #R$CFFF until all of
. them are drawn.
N $D008 This is the end of the bar, which might only be partly full.
@ $D008 label=Draw_Energy_Opponent_Last
  $D008,$01 Restore the bar from the stack.
  $D009,$05 Jump to #R$D00F if the bar is completely full.
  $D00E,$01 Draw the last character.
N $D00F This row is finished.
@ $D00F label=Draw_Energy_Opponent_NextRow
  $D00F,$02 Restore the screen pointer from the stack, and move down a pixel
. row.
  $D011,$03 Decrease the row counter by one and loop back to #R$CFFD until the
. whole bar is drawn.
N $D014 Change the colour if there are less than #N$18 pixels left, which is the
. last three characters.
  $D014,$05 Fetch *#R$CF7B and compare it to #N$18.
  $D019,$03 Point #REGhl at #N$5871 (attribute buffer), which is the last part
. of the player's bar.
  $D01C,$04 Jump to #R$D022 with #COLOUR$04 if there is enough energy.
  $D020,$02 Use #COLOUR$42 instead.
N $D022 #REGa has the colour for the player.
@ $D022 label=Draw_Energy_SetColours
  $D022,$03 Call #R$D030.
  $D025,$06 Return if *#R$CF7C is not less than #N$18.
  $D02B,$02 Use #COLOUR$42 for the opponent too.
  $D02D,$03 Point #REGhl at #N$586A (attribute buffer), which is the last part
. of the opponent's bar.
N $D030 This part is called for the player, and then used again for the
. opponent.
@ $D030 label=Draw_Energy_Colour
  $D030,$02 Set a counter of #N$03 characters in #REGb.
N $D032 Only these three characters change colour, as the rest of the bar is
. empty by then.
@ $D032 label=Draw_Energy_Colour_Loop
  $D032,$02 Write the colour and move on to the next character.
  $D034,$02 Decrease the character counter by one and loop back to #R$D032 until
. all of them are done.
  $D036,$01 Return.

c $D037 Start Next Section
@ $D037 label=Start_Next_Section
D $D037 Moves on to the next section of the stage, and draws it. This doesn't
. return to where it was called from.
  $D037,$02 Take two return addresses off the stack, to get back to the main
. loop.
  $D039,$03 Call #R$CF2F.
  $D03C,$03 Call #R$C5B7.
  $D03F,$03 Call #R$AF76.
  $D042,$04 Write #N$00 to *#R$D58D.
  $D046,$03 Call #R$ACC6.
  $D049,$07 Add one to *#R$DB06.
  $D050,$06 Call #R$D1BA with *#R$DB07.
  $D056,$03 Call #R$D0C9.
N $D059 The screen has been cleared, so put back anything which the player has
. earned. Doing this for a refill also counts it as another one earned, see
. #R$C9D1.
  $D059,$07 Call #R$C9BE if *#R$C5B6 is set.
  $D060,$07 Call #R$C9DC if *#R$C5B5 is not #N$00.
  $D067,$03 Call #R$D512.
  $D06A,$03 Jump to #R$DB66.

c $D06D Add Points
@ $D06D label=Add_Points
D $D06D Adds points to the score, updates the hi-score and gives an extra life
. when one has been earned. Nothing is added in a two-player game.
R $D06D A Points to add, as binary coded decimal without the last zero
E $D06D Continue on to #R$D0C9.
E $D06D View the equivalent code in;
. #LIST
. { #YAKF$F290 }
. { #YAKF$7635 }
. { #YAKF$F321 }
. { #YAKFOTHER$AA99 }
. { #YAKFOTHER$F8E4@bank7 }
. LIST#
  $D06D,$01 Store the points in #REGb.
  $D06E,$06 Jump to #R$D0C9 if this is a two-player game.
  $D074,$01 Restore the points.
  $D075,$06 Add the points to the last two digits of *#R$D146.
  $D07B,$02 Jump to #R$D083 if there is nothing to carry.
  $D07D,$06 Add one to the first two digits.
N $D083 The score has been updated, so see if it is the best one so far.
@ $D083 label=Add_Points_TestHiScore
  $D083,$0C Jump to #R$D094 if the score isn't higher than *#R$D148.
  $D08F,$05 Write the score to *#R$D148.
N $D094 See if an extra life has been earned.
@ $D094 label=Add_Points_TestFirstExtraLife
  $D094,$0B Jump to #R$D0C9 if the score is less than 20,000.
  $D09F,$06 Jump to #R$D0B1 if *#R$B186 is set, as this life has already been
. given.
  $D0A5,$07 Add one to *#R$B185.
  $D0AC,$03 Set *#R$B186, which can be anything other than #N$00.
  $D0AF,$02 Jump to #R$D0C9.
N $D0B1 The first amount has already been taken off, so this is #N$3000 more
. than that.
@ $D0B1 label=Add_Points_TestSecondExtraLife
  $D0B1,$08 Jump to #R$D0C9 if the score is less than 50,000.
  $D0B9,$06 Jump to #R$D0C9 if *#R$B187 is set, as this life has already been
. given.
  $D0BF,$07 Add one to *#R$B185.
  $D0C6,$03 Set *#R$B187, which can be anything other than #N$00.

c $D0C9 Print Scores
@ $D0C9 label=Print_Scores
D $D0C9 Prints the stage or round number, the score and the hi-score, then the
. lives.
E $D0C9 View the equivalent code in;
. #LIST
. { #YAKF$752F }
. { #YAKFOTHER$B962 }
. { #YAKFOTHER$B987 }
. LIST#
  $D0C9,$06 Jump to #R$D0D4 if this is a one-player game.
  $D0CF,$03 Fetch *#R$B184.
  $D0D2,$02 Jump to #R$D0D8.
N $D0D4 The stages are counted from #N($00), but are shown starting from #N$01.
@ $D0D4 label=Print_Scores_Stage
  $D0D4,$04 Add one to *#R$DB07 for the number to print.
N $D0D8 Change the number to binary coded decimal.
@ $D0D8 label=Print_Scores_Convert
  $D0D8,$02 Start a count of the tens in #REGb.
N $D0DA There is no divide instruction, so the tens are counted by taking them
. away.
@ $D0DA label=Print_Scores_Convert_Loop
  $D0DA,$04 Take away ten, and jump to #R$D0E1 if there weren't that many left.
  $D0DE,$01 Count another ten.
  $D0DF,$02 Jump to #R$D0DA.
N $D0E1 Put both of the digits together and print them.
@ $D0E1 label=Print_Scores_PrintNumber
  $D0E1,$08 Move the tens into bits 4-7.
  $D0E9,$02 Restore the units which are left over.
  $D0EB,$01 Merge in the tens.
  $D0EC,$06 Call #R$D129 to print the number at column #N$1C on row #N$01.
N $D0F2 Print the score.
  $D0F2,$06 Jump to #R$D0FE if the first two digits of *#R$D146 are both zero.
  $D0F8,$06 Call #R$D129 to print them at column #N$02 on row #N$01.
N $D0FE The first two digits are left out when they are zero, but these are
. always printed.
@ $D0FE label=Print_Scores_LastDigits
  $D0FE,$09 Call #R$D129 to print the last two digits at column #N$04 on row
. #N$01.
  $D107,$05 Call #R$DAB1 to print the zero on the end.
N $D10C Print the hi-score.
  $D10C,$06 Jump to #R$D118 if the first two digits of *#R$D148 are both zero.
  $D112,$06 Call #R$D129 to print them at column #N$0E on row #N$01.
N $D118 The first two digits are left out when they are zero, but these are
. always printed.
@ $D118 label=Print_Scores_HiScore_LastDigits
  $D118,$09 Call #R$D129 to print the last two digits at column #N$10 on row
. #N$01.
  $D121,$05 Call #R$DAB1 to print the zero on the end.
  $D126,$03 Jump to #R$B188.

c $D129 Print Two Digits
@ $D129 label=Print_Two_Digits
D $D129 Prints a binary coded decimal value.
R $D129 A The value to print
R $D129 H Column
R $D129 L Row
  $D129,$01 Stash the value on the stack.
  $D12A,$03 Call #R$DAA6.
  $D12D,$02 Restore the value from the stack, and keep a copy of it there.
  $D12F,$02,b$01 Keep only bits 4-7, for the first digit.
  $D131,$08 Move them into bits 0-3.
  $D139,$05 Call #R$DAB1 to print the digit.
  $D13E,$01 Restore the value from the stack.
  $D13F,$02,b$01 Keep only bits 0-3, for the second digit.
  $D141,$05 Jump to #R$DAB1 to print the digit.

g $D146 Score
@ $D146 label=Score
D $D146 This is binary coded decimal, and doesn't include the last zero.
E $D146 View the equivalent data in;
. #LIST
. { #YAKFOTHER$BE39 }
. LIST#
W $D146,$02

g $D148 Hi-Score
@ $D148 label=HiScore
D $D148 This is binary coded decimal, and doesn't include the last zero.
E $D148 View the equivalent data in;
. #LIST
. { #YAKF$765D }
. { #YAKFOTHER$BE39 }
. LIST#
W $D148,$02

b $D14A Graphics: Extra Characters
@ $D14A label=Graphics_ExtraCharacters
D $D14A The characters which aren't in the ROM font. The first two are the
. energy icons, and the others are for the ground.
  $D14A,$08 #N($F2+(#PC-$D14A)/$08): #UDG(#PC)
L $D14A,$08,$0E

c $D1BA Draw Stage
@ $D1BA label=Draw_Stage
D $D1BA Draws everything on the screen for the current section, apart from the
. sprites.
R $D1BA A Stage
E $D1BA View the equivalent code in;
. #LIST
. { #YAKF$7418 }
. { #YAKFOTHER$B025 }
. LIST#
  $D1BA,$01 Stash the stage on the stack.
  $D1BB,$07 Call #R$DAA6 for column #N$00 on row #N$15.
  $D1C2,$01 Restore the stage from the stack.
  $D1C3,$02,b$01 Keep only bits 0-2, for the current opponent.
  $D1C5,$01 Stash the opponent on the stack.
N $D1C6 The ground is two rows of characters, which are the same for each pair
. of opponents.
  $D1C6,$06 Jump to #R$D1F8 if this is Yen-Pei or Lan-Fang.
  $D1CC,$08 Jump to #R$D21A if this is Han-Chen or Li-Jen.
  $D1D4,$08 Jump to #R$D1DF if this is Wei-Chin or Mei-Ling.
  $D1DC,$03 Jump to #R$D258, as there is no ground to print for Po-Chin and
. Wen-Hu.
N $D1DF Print the ground for Wei-Chin and Mei-Ling, which uses one character for
. each row.
@ $D1DF label=Draw_Stage_ThirdGround
  $D1DF,$02 Set a counter of #N$20 characters in #REGb.
N $D1E1 The top row is all the same character.
@ $D1E1 label=Draw_Stage_ThirdGround_TopRow_Loop
  $D1E1,$01 Stash the character counter on the stack.
  $D1E2,$05 Call #R$DAB1 to print character #N$F4.
  $D1E7,$01 Restore the character counter from the stack.
  $D1E8,$02 Decrease the counter by one and loop back to #R$D1E1 until the row
. is finished.
  $D1EA,$02 Set a counter of #N$20 characters in #REGb.
N $D1EC The bottom row is all the same character too.
@ $D1EC label=Draw_Stage_ThirdGround_BottomRow_Loop
  $D1EC,$01 Stash the character counter on the stack.
  $D1ED,$05 Call #R$DAB1 to print character #N$F5.
  $D1F2,$01 Restore the character counter from the stack.
  $D1F3,$02 Decrease the counter by one and loop back to #R$D1EC until the row
. is finished.
  $D1F5,$03 Jump to #R$D258.
N $D1F8 Print the ground for Yen-Pei and Lan-Fang, which repeats every two
. characters.
@ $D1F8 label=Draw_Stage_FirstGround
  $D1F8,$02 Set a counter of #N$10 pairs in #REGb.
N $D1FA The top row uses one pair of characters.
@ $D1FA label=Draw_Stage_FirstGround_TopRow_Loop
  $D1FA,$01 Stash the pair counter on the stack.
  $D1FB,$0A Call #R$DAB1 to print characters #N$FF and #N$FE.
  $D205,$01 Restore the pair counter from the stack.
  $D206,$02 Decrease the counter by one and loop back to #R$D1FA until the row
. is finished.
  $D208,$02 Set a counter of #N$10 pairs in #REGb.
N $D20A The bottom row uses the other pair.
@ $D20A label=Draw_Stage_FirstGround_BottomRow_Loop
  $D20A,$01 Stash the pair counter on the stack.
  $D20B,$0A Call #R$DAB1 to print characters #N$FD and #N$FC.
  $D215,$01 Restore the pair counter from the stack.
  $D216,$02 Decrease the counter by one and loop back to #R$D20A until the row
. is finished.
  $D218,$02 Jump to #R$D258.
N $D21A Print the ground for Han-Chen and Li-Jen. This repeats every three
. characters, so there are two more to print at the end of each row.
@ $D21A label=Draw_Stage_FourthGround
  $D21A,$02 Set a counter of #N$0A groups in #REGb.
N $D21C The top row uses the first three characters.
@ $D21C label=Draw_Stage_FourthGround_TopRow_Loop
  $D21C,$01 Stash the group counter on the stack.
  $D21D,$0F Call #R$DAB1 to print characters #N($FB), #N$FA and #N$F9.
  $D22C,$01 Restore the group counter from the stack.
  $D22D,$02 Decrease the counter by one and loop back to #R$D21C until all of
. the groups are printed.
  $D22F,$0A Call #R$DAB1 to print characters #N$FB and #N$FA.
  $D239,$02 Set a counter of #N$0A groups in #REGb.
N $D23B The bottom row uses the other three.
@ $D23B label=Draw_Stage_FourthGround_BottomRow_Loop
  $D23B,$01 Stash the group counter on the stack.
  $D23C,$0F Call #R$DAB1 to print characters #N($F8), #N$F7 and #N$F6.
  $D24B,$01 Restore the group counter from the stack.
  $D24C,$02 Decrease the counter by one and loop back to #R$D23B until all of
. the groups are printed.
  $D24E,$0A Call #R$DAB1 to print characters #N$F8 and #N$F7.
N $D258 Print the status panel at the top of the screen.
@ $D258 label=Draw_Stage_StatusPanel
  $D258,$06 Call #R$DAA6 for column #N$00 on row #N$00.
  $D25E,$08 Call #R$D2D8 to print the #N$20 characters of #R$D2E4.
  $D266,$01 Stash the string pointer on the stack, which is now at #R$D304.
  $D267,$06 Call #R$DAA6 for column #N$14 on row #N$05.
  $D26D,$02 Set the length of the string to #N$09 characters.
  $D26F,$01 Restore the string pointer from the stack.
  $D270,$03 Call #R$D2D8.
  $D273,$01 Stash the string pointer on the stack, which is now at #R$D30D.
  $D274,$06 Call #R$DAA6 for column #N$0E on row #N$03.
  $D27A,$01 Restore the string pointer from the stack.
  $D27B,$05 Call #R$D2D8 for #N$02 characters.
  $D280,$06 Jump to #R$D294 if this is a one-player game.
  $D286,$06 Call #R$DAA6 for column #N$19 on row #N$00.
  $D28C,$08 Call #R$D2D8 to print the #N$05 characters of #R$D30F over "STAGE".
N $D294 Print the name of the opponent.
@ $D294 label=Draw_Stage_OpponentName
  $D294,$01 Restore the opponent from the stack.
  $D295,$0A Point #REGhl at the name in #R$ACF0, which has eight characters for
. each one.
  $D29F,$01 Stash the string pointer on the stack.
  $D2A0,$06 Call #R$DAA6 for column #N$01 on row #N$05.
  $D2A6,$01 Restore the string pointer from the stack.
  $D2A7,$05 Call #R$D2D8 for #N$08 characters.
  $D2AC,$03 Call #R$D314.
  $D2AF,$03 Call #R$CF86.
  $D2B2,$03 Call #R$D383.
  $D2B5,$03 Call #R$B188.
N $D2B8 Set the colours of the energy bars and the ground.
  $D2B8,$06 Point #REGix at #N$5860 (attribute buffer), with #COLOUR$04 in
. #REGa.
  $D2BE,$02 Set a counter of #N$0B characters in #REGb.
N $D2C0 The bars are on the same row and are the same length, so both are done
. together.
@ $D2C0 label=Draw_Stage_EnergyColours_Loop
  $D2C0,$03 Write the colour to the opponent's bar.
  $D2C3,$03 Write the colour to the player's bar.
  $D2C6,$02 Move right by one character.
  $D2C8,$02 Decrease the character counter by one and loop back to #R$D2C0 until
. all of them are done.
  $D2CA,$05 Point #REGhl at #N$5AA0 (attribute buffer), with a counter of #N$60
. characters in #REGb.
N $D2CF This covers the ground, and the row below it.
@ $D2CF label=Draw_Stage_GroundColours_Loop
  $D2CF,$03 Write #COLOUR$06 and move on to the next character.
  $D2D2,$02 Decrease the character counter by one and loop back to #R$D2CF until
. all three rows are done.
  $D2D4,$03 Call #R$B046.
  $D2D7,$01 Return.

c $D2D8 Print String
@ $D2D8 label=Print_String
D $D2D8 Prints a string at the current position.
R $D2D8 B Length of the string
R $D2D8 HL Pointer to the string
R $D2D8 O:HL Pointer to the end of the string
E $D2D8 View the equivalent code in;
. #LIST
. { #YAKF$B8F0 }
. { #YAKFOTHER$AB40 }
. LIST#
  $D2D8,$02 Stash the string pointer and the character counter on the stack.
  $D2DA,$04 Call #R$DAB1 to print this character.
  $D2DE,$02 Restore the character counter and the string pointer from the stack.
  $D2E0,$01 Move on to the next character.
  $D2E1,$02 Decrease the character counter by one and loop back to #R$D2D8 until
. the whole string is printed.
  $D2E3,$01 Return.

t $D2E4 Messaging: Status Panel
@ $D2E4 label=Messaging_StatusPanel
D $D2E4 Printed by #R$D1BA at the top of the screen. "ROUND" is printed over
. "STAGE" in a two-player game.
E $D2E4 View the equivalent data in;
. #LIST
. { #YAKFOTHER$B89F }
. LIST#
  $D2E4,$20 "#STR(#PC,$04,$20)".
@ $D304 label=Messaging_LeeYoung
  $D304,$09 "#STR(#PC,$04,$09)".
@ $D30D label=Messaging_KO
  $D30D,$02 "#STR(#PC,$04,$02)".
@ $D30F label=Messaging_Round
  $D30F,$05 "#STR(#PC,$04,$05)".

c $D314 Draw Energy Frames
@ $D314 label=Draw_Energy_Frames
D $D314 Draws the frames around both of the energy bars.
  $D314,$09 Point #REGix at pixel row #N$16 in #R$AD60.
  $D31D,$06 Fetch the address of this row.
  $D323,$03 Call #R$D360 for the top edges.
  $D326,$09 Point #REGix at pixel row #N$20 in #R$AD60.
  $D32F,$06 Fetch the address of this row.
  $D335,$03 Call #R$D360 for the bottom edges.
N $D338 Draw the sides.
  $D338,$09 Point #REGix at pixel row #N$18 in #R$AD60.
  $D341,$06 Fetch the address of this row.
  $D347,$02 Set a counter of #N$08 pixel rows in #REGb.
N $D349 The left and right sides are drawn together, for both of the frames.
@ $D349 label=Draw_Energy_Frames_Sides_Loop
  $D349,$03 Copy the screen address to #REGix (using the stack).
  $D34C,$08 Draw both sides of the opponent's frame.
  $D354,$08 Draw both sides of the player's frame.
  $D35C,$01 Move down a pixel row.
  $D35D,$02 Decrease the row counter by one and loop back to #R$D349 until the
. sides are finished.
  $D35F,$01 Return.

c $D360 Draw Energy Frame Edge
@ $D360 label=Draw_Energy_Frame_Edge
D $D360 Draws the top or bottom edge of the energy frames.
R $D360 HL Screen address
  $D360,$01 Move right to column #N$01.
  $D361,$01 Stash the screen address on the stack.
  $D362,$03 Call #R$D367 for the first pixel row.
  $D365,$01 Restore the screen address from the stack.
  $D366,$01 Move down to the second pixel row.
N $D367 This part draws one pixel row across both of the frames.
@ $D367 label=Draw_Energy_Frame_Edge_Row
  $D367,$03 Draw the left corner of the opponent's frame, and move right.
  $D36A,$02 Set a counter of #N$0B characters in #REGb.
N $D36C The edge is solid all of the way along, between the two corners.
@ $D36C label=Draw_Energy_Frame_Edge_Opponent_Loop
  $D36C,$03 Draw a solid line and move right.
  $D36F,$02 Decrease the counter by one and loop back to #R$D36C until the whole
. edge is drawn.
  $D371,$02 Draw the right corner of the opponent's frame.
  $D373,$03 Skip over the gap between the frames.
  $D376,$03 Draw the left corner of the player's frame, and move right.
  $D379,$02 Set a counter of #N$0B characters in #REGb.
N $D37B The player's frame is the same length.
@ $D37B label=Draw_Energy_Frame_Edge_Player_Loop
  $D37B,$03 Draw a solid line and move right.
  $D37E,$02 Decrease the counter by one and loop back to #R$D37B until the whole
. edge is drawn.
  $D380,$02 Draw the right corner of the player's frame.
  $D382,$01 Return.

c $D383 Draw Progress
@ $D383 label=Draw_Progress
D $D383 Draws the small line at the bottom of the screen, which shows how far
. through the stage the player is.
  $D383,$05 Return if this is a two-player game, as there are no walks.
N $D388 Draw a line along the bottom right of the screen.
  $D388,$03 Point #REGhl at #N$57F7 (screen buffer).
  $D38B,$03 Draw the left end of the line, and move right.
  $D38E,$02 Set a counter of #N$08 characters in #REGb.
N $D390 The line has one section for each two characters.
@ $D390 label=Draw_Progress_Line_Loop
  $D390,$03 Draw a solid line and move right.
  $D393,$02 Decrease the counter by one and loop back to #R$D390 until the whole
. line is drawn.
  $D395,$01 Move back to the last character of the line.
N $D396 Draw a mark at each end of the four sections.
  $D396,$02 Set a counter of #N$02 pixel rows in #REGb.
N $D398 The marks are two pixel rows high, just above the line.
@ $D398 label=Draw_Progress_Marks_Row_Loop
  $D398,$01 Move up a pixel row.
  $D399,$01 Stash the screen address on the stack.
  $D39A,$02 Set a counter of #N$05 marks in #REGc.
N $D39C There are five marks for the four sections, as there is one at each end.
@ $D39C label=Draw_Progress_Marks_Loop
  $D39C,$02 Draw a mark.
  $D39E,$02 Move left by two characters.
  $D3A0,$03 Decrease the mark counter by one and loop back to #R$D39C until all
. of them are drawn.
  $D3A3,$01 Restore the screen address from the stack.
  $D3A4,$02 Decrease the row counter by one and loop back to #R$D398 until both
. rows are drawn.
N $D3A6 Show which section the player is in. This starts on the right, as the
. player walks to the left.
  $D3A6,$03 Fetch *#R$DB06.
  $D3A9,$03 Point #REGhl at #N$54FE (screen buffer).
  $D3AC,$03 Jump to #R$D3B4 if this is the first section.
  $D3AF,$01 Copy the section to #REGb as a counter.
N $D3B0 Each section is two characters wide.
@ $D3B0 label=Draw_Progress_FindSection_Loop
  $D3B0,$02 Move left by two characters.
  $D3B2,$02 Decrease the section counter by one and loop back to #R$D3B0 until
. the right one is found.
N $D3B4 #REGhl is now where the marker goes for this section.
@ $D3B4 label=Draw_Progress_Marker
  $D3B4,$05 Draw the top row of the marker, which is across two characters.
  $D3B9,$06 Move down a pixel row and draw the bottom of the marker.
  $D3BF,$01 Return.

c $D3C0 Handler: Game Keys
@ $D3C0 label=Handler_Game_Keys
D $D3C0 Pauses the game with "P" until ENTER is pressed. CAPS SHIFT and ENTER
. starts a new game, and SYMBOL SHIFT and ENTER goes back to the controller
. menu.
E $D3C0 View the equivalent code in;
. #LIST
. { #YAKF$E459 }
. { #YAKFOTHER$AF27 }
. LIST#
  $D3C0,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$DF | P | O | I | U | Y }
. TABLE#
  $D3C5,$02,b$01 Keep only bit 0.
  $D3C7,$02 Jump to #R$D3D8 if "P" isn't being pressed.
N $D3C9 Pause the game.
  $D3C9,$02 Set a counter of #N$32 frames in #REGb.
N $D3CB This gives the player time to let go of the keys.
@ $D3CB label=Handler_Game_Keys_Pause_Loop
  $D3CB,$01 Halt operation (suspend CPU until the next interrupt).
  $D3CC,$02 Decrease the frame counter by one and loop back to #R$D3CB until one
. second has passed.
N $D3CE Nothing else happens until the player is ready to carry on.
@ $D3CE label=Handler_Game_Keys_WaitForEnter
  $D3CE,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $D3D3,$02,b$01 Keep only bit 0.
  $D3D5,$02 Jump to #R$D3CE until ENTER is pressed.
  $D3D7,$01 Return.
N $D3D8 The game isn't being paused.
@ $D3D8 label=Handler_Game_Keys_TestNewGame
  $D3D8,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | CAPS SHIFT | Z | X | C | V }
. TABLE#
  $D3DD,$02,b$01 Keep only bit 0.
  $D3DF,$02 Jump to #R$D3F9 if CAPS SHIFT isn't being pressed.
  $D3E1,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $D3E6,$02,b$01 Keep only bit 0.
  $D3E8,$02 Jump to #R$D3F9 if ENTER isn't being pressed.
  $D3EA,$01 Take the return address off the stack.
  $D3EB,$08 Jump to #R$DB2B if *#R$DB06 isn't #N($03), as there is no opponent
. yet.
  $D3F3,$03 Call #R$BF65, so that the opponent's graphics are left the right way
. around.
  $D3F6,$03 Jump to #R$DB2B.
N $D3F9 A new game isn't being started.
@ $D3F9 label=Handler_Game_Keys_TestMenu
  $D3F9,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYMBOL SHIFT | M | N | B }
. TABLE#
  $D3FE,$02,b$01 Keep only bit 1.
  $D400,$01 Return if SYMBOL SHIFT isn't being pressed.
  $D401,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $D406,$02,b$01 Keep only bit 0.
  $D408,$01 Return if ENTER isn't being pressed.
  $D409,$01 Take the return address off the stack.
  $D40A,$08 Jump to #R$ACB5 if *#R$DB06 isn't #N($03), as there is no opponent
. yet.
  $D412,$03 Call #R$BF65, so that the opponent's graphics are left the right way
. around.
  $D415,$03 Jump to #R$ACB5.

c $D418 Control Not Pressed
@ $D418 label=Control_Not_Pressed
D $D418 Returns with the zero flag reset.
  $D418,$03 Reset the zero flag.
  $D41B,$01 Restore #REGbc from the stack.
  $D41C,$01 Return.

c $D41D Control Pressed
@ $D41D label=Control_Pressed
D $D41D Returns with the zero flag set.
  $D41D,$01 Set the zero flag.
  $D41E,$01 Restore #REGbc from the stack.
  $D41F,$01 Return.

c $D420 Test Left
@ $D420 label=Test_Left
D $D420 Checks if left is being pressed.
R $D420 O:F Zero flag set if it is pressed
  $D420,$01 Stash #REGbc on the stack.
  $D421,$03 Call #R$D452.
  $D424,$04 Jump to #R$D41D if left is being pressed.
  $D428,$02 Jump to #R$D418.

c $D42A Test Right
@ $D42A label=Test_Right
D $D42A Checks if right is being pressed.
R $D42A O:F Zero flag set if it is pressed
  $D42A,$01 Stash #REGbc on the stack.
  $D42B,$03 Call #R$D452.
  $D42E,$04 Jump to #R$D41D if right is being pressed.
  $D432,$02 Jump to #R$D418.

c $D434 Test Up
@ $D434 label=Test_Up
D $D434 Checks if up is being pressed.
R $D434 O:F Zero flag set if it is pressed
  $D434,$01 Stash #REGbc on the stack.
  $D435,$03 Call #R$D452.
  $D438,$04 Jump to #R$D41D if up is being pressed.
  $D43C,$02 Jump to #R$D418.

c $D43E Test Down
@ $D43E label=Test_Down
D $D43E Checks if down is being pressed.
R $D43E O:F Zero flag set if it is pressed
  $D43E,$01 Stash #REGbc on the stack.
  $D43F,$03 Call #R$D452.
  $D442,$04 Jump to #R$D41D if down is being pressed.
  $D446,$02 Jump to #R$D418.

c $D448 Test Fire
@ $D448 label=Test_Fire
D $D448 Checks if fire is being pressed.
R $D448 O:F Zero flag set if it is pressed
  $D448,$01 Stash #REGbc on the stack.
  $D449,$03 Call #R$D452.
  $D44C,$04 Jump to #R$D41D if fire is being pressed.
  $D450,$02 Jump to #R$D418.

c $D452 Read Controls
@ $D452 label=Read_Controls
D $D452 Reads the player's controls, using the method which was picked from the
. menu.
R $D452 O:A Bits 0-4 are set for fire, up, down, right and left
E $D452 View the equivalent code in;
. #LIST
. { #YAKF$E459 }
. { #YAKFOTHER$F195@bank7 }
. LIST#
  $D452,$03 Fetch *#R$DB08.
  $D455,$04 Jump to #R$D464 if the Sinclair joystick is being used.
  $D459,$04 Jump to #R$D46B if the Kempston joystick is being used.
  $D45D,$04 Jump to #R$D492 if the cursor joystick is being used.
  $D461,$03 Jump to #R$D4CE, as this must be the keyboard.
N $D464 The Sinclair joystick already has its bits in the right order.
@ $D464 label=Read_Controls_Sinclair
  $D464,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. TABLE#
  $D469,$01 Flip the bits, so that they are set for each control in use.
  $D46A,$01 Return.
N $D46B The Kempston joystick has its bits in a different order.
@ $D46B label=Read_Controls_Kempston
  $D46B,$05 Read from the Kempston joystick.
  $D470,$02 Start with no controls in use, in #REGc.
  $D472,$04 Jump to #R$D478 if right isn't being pressed.
  $D476,$02 Set bit 3 for right.
N $D478 Each direction is checked in turn, and moved to the bit which the game
. uses for it.
@ $D478 label=Read_Controls_Kempston_Left
  $D478,$04 Jump to #R$D47E if left isn't being pressed.
  $D47C,$02 Set bit 4 for left.
N $D47E Now do the same for down.
@ $D47E label=Read_Controls_Kempston_Down
  $D47E,$04 Jump to #R$D484 if down isn't being pressed.
  $D482,$02 Set bit 2 for down.
N $D484 Now do the same for up.
@ $D484 label=Read_Controls_Kempston_Up
  $D484,$04 Jump to #R$D48A if up isn't being pressed.
  $D488,$02 Set bit 1 for up.
N $D48A The fire button is the last one.
@ $D48A label=Read_Controls_Kempston_Fire
  $D48A,$04 Jump to #R$D490 if fire isn't being pressed.
  $D48E,$02 Set bit 0 for fire.
N $D490 Every bit has been moved.
@ $D490 label=Read_Controls_Kempston_Return
  $D490,$01 Copy the controls to #REGa.
  $D491,$01 Return.
N $D492 The cursor joystick uses the number keys, and SPACE can also be used for
. fire.
@ $D492 label=Read_Controls_Cursor
  $D492,$03 Set the port for the keys "6" to "0" in #REGbc.
  $D495,$01 Stash #REGde on the stack.
  $D496,$02 Start with no controls in use, in #REGd.
  $D498,$02 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. TABLE#
  $D49A,$04 Jump to #R$D4A7 if "0" is being pressed.
  $D49E,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYMBOL SHIFT | M | N | B }
. TABLE#
  $D4A3,$04 Jump to #R$D4A9 if SPACE isn't being pressed.
N $D4A7 Either of the two keys can be used for fire.
@ $D4A7 label=Read_Controls_Cursor_SetFire
  $D4A7,$02 Set bit 0 for fire.
N $D4A9 The rest of the controls are all on the number keys.
@ $D4A9 label=Read_Controls_Cursor_Right
  $D4A9,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. TABLE#
  $D4AE,$04 Jump to #R$D4B4 if "8" isn't being pressed.
  $D4B2,$02 Set bit 3 for right.
N $D4B4 #REGa still has the same row of keys, so up can be checked as well.
@ $D4B4 label=Read_Controls_Cursor_Up
  $D4B4,$04 Jump to #R$D4BA if "7" isn't being pressed.
  $D4B8,$02 Set bit 1 for up.
N $D4BA Down is on the same row too.
@ $D4BA label=Read_Controls_Cursor_Down
  $D4BA,$04 Jump to #R$D4C0 if "6" isn't being pressed.
  $D4BE,$02 Set bit 2 for down.
N $D4C0 Left is on the other half of the number keys, so this needs another
. read.
@ $D4C0 label=Read_Controls_Cursor_Left
  $D4C0,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. TABLE#
  $D4C5,$04 Jump to #R$D4CB if "5" isn't being pressed.
  $D4C9,$02 Set bit 4 for left.
N $D4CB Every key has been checked.
@ $D4CB label=Read_Controls_Cursor_Return
  $D4CB,$01 Copy the controls to #REGa.
  $D4CC,$01 Restore #REGde from the stack.
  $D4CD,$01 Return.
N $D4CE The keyboard uses "H" and "K" for left and right, "U" and "M" for up and
. down, and "L" for fire.
@ $D4CE label=Read_Controls_Keyboard
  $D4CE,$01 Stash #REGde on the stack.
  $D4CF,$02 Start with no controls in use, in #REGd.
  $D4D1,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $D4D6,$04 Jump to #R$D4DC if "L" isn't being pressed.
  $D4DA,$02 Set bit 0 for fire.
N $D4DC Left and right are on the same row of keys as fire, so it only needs to
. be read once.
@ $D4DC label=Read_Controls_Keyboard_Left
  $D4DC,$04 Jump to #R$D4E2 if "H" isn't being pressed.
  $D4E0,$02 Set bit 4 for left.
N $D4E2 Now do the same for right.
@ $D4E2 label=Read_Controls_Keyboard_Right
  $D4E2,$04 Jump to #R$D4E8 if "K" isn't being pressed.
  $D4E6,$02 Set bit 3 for right.
N $D4E8 Up is on a different row of keys.
@ $D4E8 label=Read_Controls_Keyboard_Up
  $D4E8,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$DF | P | O | I | U | Y }
. TABLE#
  $D4ED,$04 Jump to #R$D4F3 if "U" isn't being pressed.
  $D4F1,$02 Set bit 1 for up.
N $D4F3 Down is on a different row again.
@ $D4F3 label=Read_Controls_Keyboard_Down
  $D4F3,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYMBOL SHIFT | M | N | B }
. TABLE#
  $D4F8,$04 Jump to #R$D4FE if "M" isn't being pressed.
  $D4FC,$02 Set bit 2 for down.
N $D4FE Every key has been checked.
@ $D4FE label=Read_Controls_Keyboard_Return
  $D4FE,$01 Copy the controls to #REGa.
  $D4FF,$01 Restore #REGde from the stack.
  $D500,$01 Return.

g $D501 Player Direction
@ $D501 label=PlayerDirection
D $D501 Is #N$00 when the player is facing left, or #N$01 when they are facing
. right.
B $D501,$01

g $D502 Punch Timer
@ $D502 label=PunchTimer
D $D502 How long is left of a punch, in bits 0-3. Bit 7 is set until the key is
. let go, so that the move doesn't repeat.
B $D502,$01

g $D503 Low Kick Timer
@ $D503 label=LowKickTimer
D $D503 How long is left of a low kick, in bits 0-3. Bit 7 is set until the key
. is let go, so that the move doesn't repeat.
B $D503,$01

g $D504 High Kick Timer
@ $D504 label=HighKickTimer
D $D504 How long is left of a high kick, in bits 0-3. Bit 7 is set until the key
. is let go, so that the move doesn't repeat.
B $D504,$01

g $D505 Jump Counter
@ $D505 label=JumpCounter
D $D505 Which step of the jump the player is on, or #N$00 when they are on the
. ground.
B $D505,$01

g $D506 Jump Speed
@ $D506 label=JumpSpeed
D $D506 How far the player moves sideways in a jump.
B $D506,$01

g $D507 Jump Held Flag
@ $D507 label=JumpHeldFlag
D $D507 Stops the player from jumping again until up is let go.
B $D507,$01

g $D508 Flying Kick Timer
@ $D508 label=FlyingKickTimer
D $D508 How long is left of a flying kick.
B $D508,$01

g $D509 Flying Kick Used Flag
@ $D509 label=FlyingKickUsedFlag
D $D509 Only one flying kick is allowed in each jump.
B $D509,$01

g $D50A Jump Counter Copy
@ $D50A label=JumpCounterCopy
D $D50A The step of the jump which the player is on, for the flying kick.
B $D50A,$01

g $D50B Flying Kick Direction
@ $D50B label=FlyingKickDirection
D $D50B Which way the player was facing when the flying kick started.
B $D50B,$01

g $D50C Player Defeated Flag
@ $D50C label=PlayerDefeatedFlag
D $D50C Is #N$01 when the player has run out of energy.
B $D50C,$01

g $D50D Player Animation Timer
@ $D50D label=PlayerAnimationTimer
D $D50D Counts down until the next frame of the defeated or victory animations.
B $D50D,$01

g $D50E Victory Animation Step
@ $D50E label=VictoryAnimationStep
D $D50E Which frame of the victory animation is next, or #N$00 when it is not
. being used.
B $D50E,$01

g $D50F Victory Animation Flag
@ $D50F label=VictoryAnimationFlag
D $D50F Becomes #N$00 at the end of the victory animation.
B $D50F,$01

g $D510 Walk Timer
@ $D510 label=WalkTimer
D $D510 Counts up to #N($08), when the player takes another step.
B $D510,$01

g $D511 Walk Frame
@ $D511 label=WalkFrame
D $D511 Which of the two walking frames is being used.
B $D511,$01

c $D512 Set Up Section
@ $D512 label=Set_Up_Section
D $D512 Prepares all of the sprites for the start of a section.
  $D512,$08 Jump to #R$BEC1 if *#R$DB06 is #N($03), as this is a fight.
  $D51A,$07 Jump to #R$BEC1 if *#R$DB2A is set, as there are only fights in a
. two-player game.
N $D521 Reserve the space to save the background behind each of the sprites.
  $D521,$03 Point #REGde at #R$DC0B.
  $D524,$03 Point #REGhl at #R$D574.
  $D527,$04 Start from the first sprite, with a counter of #N$08 sprites in
. #REGb.
N $D52B The size of the graphics decides how much space each sprite needs.
@ $D52B label=Set_Up_Section_Sprites_Loop
  $D52B,$01 Stash the sprite counter on the stack.
  $D52C,$02 Fetch the sprite ID from the table, and move on to the next one.
  $D52E,$01 Stash the table pointer on the stack.
  $D52F,$03 Call #R$CF43.
  $D532,$02 Restore the table pointer and the sprite counter from the stack.
  $D534,$01 Move on to the next sprite.
  $D535,$02 Decrease the sprite counter by one and loop back to #R$D52B until
. all of them are set up.
  $D537,$04 Write the end of the reserved space to *#R$AF63.
N $D53B Put each sprite in its starting position.
  $D53B,$0A Point #REGix at #R$5CB6, with the length of each entry in #REGde,
. and point #REGhl at the positions in #R$D57C.
  $D545,$02 Set a counter of #N$08 sprites.
N $D547 Nothing is shown until all of the sprites are in place.
@ $D547 label=Set_Up_Section_Positions_Loop
  $D547,$05 Copy the horizontal position.
  $D54C,$04 Copy the vertical position.
  $D550,$04 Write #N$00 to the sprite ID, so that it isn't shown yet.
  $D554,$03 Move on to the next sprite.
  $D557,$02 Decrease the sprite counter by one and loop back to #R$D547 until
. all of them are done.
  $D559,$05 Set the player to #SPRITE$01.
  $D55E,$03 Call #R$D5C5.
N $D561 This part is also used at the end of #R$BEC1.
@ $D561 label=Set_Up_Section_ClearStatus
  $D561,$05 Point #REGhl at #R$D502 with a counter of #N$0E bytes in #REGb.
N $D566 This stops any move which was still going at the end of the last
. section.
@ $D566 label=Set_Up_Section_ClearStatus_Loop
  $D566,$03 Write #N$00 to this byte and move on to the next one.
  $D569,$02 Decrease the byte counter by one and loop back to #R$D566 until all
. of them are clear.
  $D56B,$05 Write #N$01 to *#R$D510 and *#R$D511.
  $D570,$03 Call #R$CAD9.
  $D573,$01 Return.

b $D574 Table: Walk Sprites
@ $D574 label=Table_WalkSprites
D $D574 How the first eight sprites in #R$5CB6 are set up for a walk. Only the
. player is shown to begin with.
N $D574 The sprite ID to reserve space for, which is the largest size that each
. sprite needs.
  $D574,$01 Unused: #R$8AE7.
  $D575,$01 Unused: #R$8ACF.
  $D576,$01 Player: #R$85D6.
  $D577,$01 Unused: #R$8B1F.
  $D578,$01 Small enemy #N$01: #R$8B56.
  $D579,$01 Small enemy #N$02: #R$8B56.
  $D57A,$01 Small enemy #N$03: #R$8B56.
  $D57B,$01 Small enemy #N$04: #R$8B56.
N $D57C The starting position of each sprite, horizontal then vertical.
  $D57C,$02 Unused.
  $D57E,$02 Unused.
  $D580,$02 Player.
  $D582,$02 Unused.
  $D584,$02 Small enemy #N$01.
  $D586,$02 Small enemy #N$02.
  $D588,$02 Small enemy #N$03.
  $D58A,$02 Small enemy #N$04.

g $D58C Stunned Frame
@ $D58C label=StunnedFrame
D $D58C Switches between the two frames which are used when the player is
. stunned.
B $D58C,$01

g $D58D Stunned Timer
@ $D58D label=StunnedTimer
D $D58D The player can't move until this has counted down to #N$00.
B $D58D,$01

c $D58E Handler: Player
@ $D58E label=Handler_Player
D $D58E Reads the controls, and moves the player.
N $D58E The first two calls only come back here if the animations aren't being
. used.
  $D58E,$03 Call #R$D949.
  $D591,$03 Call #R$D99D.
  $D594,$06 Jump to #R$D5B2 if *#R$D58D is #N$00.
N $D59A The player is stunned, so they can't move.
  $D59A,$06 Decrease *#R$D58D by one, and jump to #R$D5A4 if it isn't #N$00 yet.
  $D5A0,$02 Set the player to #SPRITE($01), as they have recovered.
  $D5A2,$02 Jump to #R$D5AE.
N $D5A4 Switch between the first two frames.
@ $D5A4 label=Handler_Player_Stunned
  $D5A4,$03 Fetch *#R$D58C.
  $D5A7,$02,b$01 Flip bit 0.
  $D5A9,$03 Write it back to *#R$D58C.
  $D5AC,$02 Add #N$01 to get the sprite ID, for #SPRITE$01 or #SPRITE$02.
N $D5AE #REGa has either one of the stunned frames, or the standing frame.
@ $D5AE label=Handler_Player_SetFrame
  $D5AE,$03 Write the player's sprite ID.
  $D5B1,$01 Return.
N $D5B2 See which move the player wants to make. Some of these return past here
. when they have used up the turn.
@ $D5B2 label=Handler_Player_Moves
  $D5B2,$03 Call #R$D805.
  $D5B5,$03 Call #R$D5EE.
  $D5B8,$03 Call #R$D732.
  $D5BB,$03 Call #R$D673.
  $D5BE,$03 Call #R$D637.
  $D5C1,$03 Call #R$D792.
  $D5C4,$01 Return.

c $D5C5 Face Player Left
@ $D5C5 label=Face_Player_Left
D $D5C5 Mirrors the first seven of the player's frames, if they aren't already
. facing left. The two defeated frames are left out, as they are only shown
. facing right.
  $D5C5,$05 Return if *#R$D501 is already #N$00.
  $D5CA,$04 Write #N$00 to *#R$D501.
  $D5CE,$02 Start from #SPRITE$07. This is also the counter.
N $D5D0 The graphics are changed in place, so this only happens when the player
. turns around.
@ $D5D0 label=Face_Player_Left_Loop
  $D5D0,$05 Call #R$CA3B for this sprite, with the counter kept on the stack.
  $D5D5,$01 Restore the counter from the stack.
  $D5D6,$02 Decrease the counter by one and loop back to #R$D5D0 until all of
. the sprites are done.
  $D5D8,$01 Return.

c $D5D9 Face Player Right
@ $D5D9 label=Face_Player_Right
D $D5D9 Mirrors the first seven of the player's frames, if they aren't already
. facing right. The two defeated frames are left out, as they are only shown
. facing right.
  $D5D9,$05 Return if *#R$D501 is already set.
  $D5DE,$05 Write #N$01 to *#R$D501.
  $D5E3,$02 Start from #SPRITE$07. This is also the counter.
N $D5E5 The graphics are changed in place, so this only happens when the player
. turns around.
@ $D5E5 label=Face_Player_Right_Loop
  $D5E5,$05 Call #R$CA3B for this sprite, with the counter kept on the stack.
  $D5EA,$01 Restore the counter from the stack.
  $D5EB,$02 Decrease the counter by one and loop back to #R$D5E5 until all of
. the sprites are done.
  $D5ED,$01 Return.

c $D5EE Player: Punch
@ $D5EE label=Player_Punch
D $D5EE Handles the punch, which is started by pressing fire.
  $D5EE,$04 Copy *#R$D502 to #REGb.
  $D5F2,$02,b$01 Keep only bits 0-3, for the time which is left.
  $D5F4,$02 Jump to #R$D61F if the player is already punching.
  $D5F6,$01 Stash the timer on the stack.
  $D5F7,$03 Call #R$D448.
  $D5FA,$01 Restore the timer from the stack.
  $D5FB,$02 Jump to #R$D602 if fire is being pressed.
  $D5FD,$04 Write #N$00 to *#R$D502, now that fire has been let go.
  $D601,$01 Return.
N $D602 Fire is being pressed, so start a punch unless it is still held from the
. last one.
@ $D602 label=Player_Punch_TestHeld
  $D602,$01 Copy the timer to #REGa.
  $D603,$02,b$01 Keep only bit 7.
  $D605,$01 Return if fire hasn't been let go yet.
  $D606,$0A Return if the player isn't standing or walking.
N $D610 The player is able to punch.
@ $D610 label=Player_Punch_Start
  $D610,$05 Write #N$89 to *#R$D502, for #N$09 turns.
  $D615,$05 Set the player to #SPRITE$03.
  $D61A,$04 Call #R$D6CE for the start of a punch.
  $D61E,$01 Return.
N $D61F Carry on with the punch.
@ $D61F label=Player_Punch_Continue
  $D61F,$02,b$01 Keep only bits 0-6.
  $D621,$06 Decrease the timer by one, set bit 7 and write it back to *#R$D502.
  $D627,$01 Return if the punch isn't over yet.
  $D628,$05 Set the player to #SPRITE$01.
  $D62D,$05 Call #R$D6CE for the end of a punch.
  $D632,$03 Call #R$D9D9.
  $D635,$01 Take the return address off the stack.
  $D636,$01 Return past the caller, as this uses up the turn.

c $D637 Player: Crouch
@ $D637 label=Player_Crouch
D $D637 Handles crouching, which is down without any other direction.
E $D637 View the equivalent code in;
. #LIST
. { #YAKF$EB51 }
. { #YAKFOTHER$E44F@bank7 }
. LIST#
  $D637,$05 Call #R$D43E and jump to #R$D63E if down is being pressed.
  $D63C,$02 Jump to #R$D662.
N $D63E Any other direction makes this a different move.
@ $D63E label=Player_Crouch_Test
  $D63E,$04 Call #R$D420 and return if left is being pressed.
  $D642,$04 Call #R$D42A and return if right is being pressed.
  $D646,$04 Call #R$D434 and return if up is being pressed.
  $D64A,$06 Return if the player is already crouching.
  $D650,$07 Return if the player isn't standing or walking.
N $D657 The player is able to crouch.
@ $D657 label=Player_Crouch_Start
  $D657,$05 Set the player to #SPRITE$04.
  $D65C,$05 Call #R$D6CE for the start of a crouch.
  $D661,$01 Return.
N $D662 Down isn't being pressed, so stand up again.
@ $D662 label=Player_Crouch_TestStand
  $D662,$06 Return if the player isn't crouching.
N $D668 This part is also used by #R$D673, as a low kick can't start while the
. player is crouching.
@ $D668 label=Player_Crouch_Stand
  $D668,$05 Set the player to #SPRITE$01.
  $D66D,$05 Call #R$D6CE for the end of a crouch.
  $D672,$01 Return.

c $D673 Player: Low Kick
@ $D673 label=Player_LowKick
D $D673 Handles the low kick, which is down with left or right.
  $D673,$04 Copy *#R$D503 to #REGb.
  $D677,$02,b$01 Keep only bits 0-3, for the time which is left.
  $D679,$02 Jump to #R$D6BF if the player is already kicking.
  $D67B,$01 Stash the timer on the stack.
  $D67C,$05 Call #R$D43E and jump to #R$D689 if down isn't being pressed.
  $D681,$05 Call #R$D420 and jump to #R$D689 if left is being pressed.
  $D686,$03 Call #R$D42A.
N $D689 The zero flag now says if all of the keys for a low kick are being
. pressed.
@ $D689 label=Player_LowKick_TestKeys
  $D689,$01 Restore the timer from the stack.
  $D68A,$02 Jump to #R$D691 if down is being pressed with left or right.
  $D68C,$04 Write #N$00 to *#R$D503, now that the keys have been let go.
  $D690,$01 Return.
N $D691 Start a kick unless the keys are still held from the last one.
@ $D691 label=Player_LowKick_TestHeld
  $D691,$01 Copy the timer to #REGa.
  $D692,$02,b$01 Keep only bit 7.
  $D694,$01 Return if the keys haven't been let go yet.
  $D695,$0B Jump to #R$D6A7 if the player is standing or walking.
  $D6A0,$03 Return if the player isn't crouching.
  $D6A3,$01 Take the return address off the stack, as this uses up the turn.
  $D6A4,$03 Jump to #R$D668 to stand up first. The kick starts on the next turn.
N $D6A7 Turn the player to face the way they are kicking.
@ $D6A7 label=Player_LowKick_Turn
  $D6A7,$03 Call #R$D420.
  $D6AA,$01 Stash the result on the stack.
  $D6AB,$03 Call #R$D5C5 if left is being pressed.
  $D6AE,$01 Restore the result from the stack.
  $D6AF,$02 Jump to #R$D6B4 if left is being pressed.
  $D6B1,$03 Call #R$D5D9.
N $D6B4 The player is now facing the way that they are kicking.
@ $D6B4 label=Player_LowKick_Start
  $D6B4,$05 Write #N$89 to *#R$D503, for #N$09 turns.
  $D6B9,$05 Set the player to #SPRITE$05.
  $D6BE,$01 Return.
N $D6BF Carry on with the kick.
@ $D6BF label=Player_LowKick_Continue
  $D6BF,$02,b$01 Keep only bits 0-6.
  $D6C1,$06 Decrease the timer by one, set bit 7 and write it back to *#R$D503.
  $D6C7,$01 Return if the kick isn't over yet.
  $D6C8,$05 Set the player to #SPRITE$01.
  $D6CD,$01 Return.

c $D6CE Move Player For Frame
@ $D6CE label=Move_Player_For_Frame
D $D6CE Adjusts the position of the player when they change frame, as the frames
. aren't all the same size. Nothing is changed if this would take them off the
. screen.
R $D6CE A Position in #R$D722
  $D6CE,$08 Point #REGhl at the distances for this position in #R$D722.
  $D6D6,$04 Point #REGix at the sprite for the player.
  $D6DA,$06 Jump to #R$D700 if the player is facing right.
  $D6E0,$04 Add the horizontal distance to the player's position.
  $D6E4,$04 Jump to #R$D6F0 if this is less than #N$E0.
N $D6E8 The player would be off the screen, so leave them where they are. This
. would turn them around too, but they are always facing left already.
@ $D6E8 label=Move_Player_For_Frame_LeftEdge
  $D6E8,$07 Jump to #R$D5C5 if the player is facing right.
  $D6EF,$01 Return.
N $D6F0 Check the other side of the screen.
@ $D6F0 label=Move_Player_For_Frame_SetPosition
  $D6F0,$04 Jump to #R$D6E8 if this is less than #N$02.
  $D6F4,$03 Write the new horizontal position.
  $D6F7,$08 Add the vertical distance to the player's position.
  $D6FF,$01 Return.
N $D700 The distances are for facing left, so go the other way when facing
. right.
@ $D700 label=Move_Player_For_Frame_FacingRight
  $D700,$04 Take the horizontal distance away from the player's position.
  $D704,$04 Jump to #R$D710 if this is less than #N$E1.
N $D708 The player would be off the screen, so leave them where they are. They
. are always facing right already.
@ $D708 label=Move_Player_For_Frame_RightEdge
  $D708,$07 Jump to #R$D5D9 if the player is facing left.
  $D70F,$01 Return.
N $D710 Check the other side of the screen.
@ $D710 label=Move_Player_For_Frame_FacingRight_TestEdge
  $D710,$04 Jump to #R$D716 if this is not less than #N$02.
  $D714,$02 Jump to #R$D708.
N $D716 The new position is on the screen.
@ $D716 label=Move_Player_For_Frame_FacingRight_SetPosition
  $D716,$03 Write the new horizontal position.
  $D719,$08 Add the vertical distance to the player's position.
  $D721,$01 Return.

b $D722 Table: Player Frame Offsets
@ $D722 label=Table_PlayerFrameOffsets
D $D722 The horizontal and vertical distance for each adjustment, when facing
. left.
  $D722,$02 For the start of a punch.
  $D724,$02 For the end of a punch.
  $D726,$02 For the start of a crouch.
  $D728,$02 For the end of a crouch.
  $D72A,$02 For the start of a high kick.
  $D72C,$02 For the end of a high kick.
  $D72E,$02 For the start of a flying kick.
  $D730,$02 For the end of a flying kick.

c $D732 Player: High Kick
@ $D732 label=Player_HighKick
D $D732 Handles the high kick, which is up with left or right.
  $D732,$04 Copy *#R$D504 to #REGb.
  $D736,$02,b$01 Keep only bits 0-3, for the time which is left.
  $D738,$02 Jump to #R$D77B if the player is already kicking.
  $D73A,$01 Stash the timer on the stack.
  $D73B,$05 Call #R$D434 and jump to #R$D748 if up isn't being pressed.
  $D740,$05 Call #R$D420 and jump to #R$D748 if left is being pressed.
  $D745,$03 Call #R$D42A.
N $D748 The zero flag now says if all of the keys for a high kick are being
. pressed.
@ $D748 label=Player_HighKick_TestKeys
  $D748,$01 Restore the timer from the stack.
  $D749,$02 Jump to #R$D750 if up is being pressed with left or right.
  $D74B,$04 Write #N$00 to *#R$D504, now that the keys have been let go.
  $D74F,$01 Return.
N $D750 Start a kick unless the keys are still held from the last one.
@ $D750 label=Player_HighKick_TestHeld
  $D750,$01 Copy the timer to #REGa.
  $D751,$02,b$01 Keep only bit 7.
  $D753,$01 Return if the keys haven't been let go yet.
  $D754,$0A Return if the player isn't standing or walking.
N $D75E Turn the player to face the way they are kicking.
@ $D75E label=Player_HighKick_Turn
  $D75E,$03 Call #R$D420.
  $D761,$01 Stash the result on the stack.
  $D762,$03 Call #R$D5C5 if left is being pressed.
  $D765,$01 Restore the result from the stack.
  $D766,$02 Jump to #R$D76B if left is being pressed.
  $D768,$03 Call #R$D5D9.
N $D76B The player is now facing the way that they are kicking.
@ $D76B label=Player_HighKick_Start
  $D76B,$05 Write #N$89 to *#R$D504, for #N$09 turns.
  $D770,$05 Set the player to #SPRITE$06.
  $D775,$05 Call #R$D6CE for the start of a high kick.
  $D77A,$01 Return.
N $D77B Carry on with the kick.
@ $D77B label=Player_HighKick_Continue
  $D77B,$02,b$01 Keep only bits 0-6.
  $D77D,$06 Decrease the timer by one, set bit 7 and write it back to *#R$D504.
  $D783,$01 Return if the kick isn't over yet.
  $D784,$05 Set the player to #SPRITE$01.
  $D789,$05 Call #R$D6CE for the end of a high kick.
  $D78E,$03 Call #R$D9D9.
  $D791,$01 Return.

c $D792 Player: Walk
@ $D792 label=Player_Walk
D $D792 Walks the player left or right. During a walk, going off the left of the
. screen starts the next section.
E $D792 View the equivalent code in;
. #LIST
. { #YAKF$EC0C }
. { #YAKF$ECA4 }
. { #YAKFOTHER$E455@bank7 }
. { #YAKFOTHER$E48D@bank7 }
. LIST#
  $D792,$0A Return if the player isn't standing or walking.
N $D79C Any of the other controls are for a different move, so they stop the
. player from walking.
@ $D79C label=Player_Walk_TestKeys
  $D79C,$04 Call #R$D434 and return if up is being pressed.
  $D7A0,$04 Call #R$D43E and return if down is being pressed.
  $D7A4,$04 Call #R$D448 and return if fire is being pressed.
  $D7A8,$05 Call #R$D420 and jump to #R$D7BE if left is being pressed.
  $D7AD,$05 Call #R$D42A and jump to #R$D7C9 if right is being pressed.
  $D7B2,$0B Set the player to #SPRITE($01), and write #N$01 to *#R$D510 and
. *#R$D511.
  $D7BD,$01 Return.
N $D7BE The first turn is used to face the right way.
@ $D7BE label=Player_Walk_Left
  $D7BE,$04 Test *#R$D501.
  $D7C2,$04 Jump to #R$D7D2 to move #N$02 pixels to the left, if the player is
. already facing left.
  $D7C6,$03 Jump to #R$D5C5.
N $D7C9 Do the same for the right.
@ $D7C9 label=Player_Walk_Right
  $D7C9,$06 Set the distance to #N$02 pixels to the right, and test *#R$D501.
  $D7CF,$03 Jump to #R$D5D9 if the player is facing left.
N $D7D2 The distance is negative for going left, so adding it works for both
. directions.
@ $D7D2 label=Player_Walk_Move
  $D7D2,$04 Add the distance to the player's horizontal position.
  $D7D6,$04 Jump to #R$D7E3 if the player isn't at the left of the screen.
  $D7DA,$06 Return if *#R$DB06 is #N($03), as the player can't leave a fight.
  $D7E0,$03 Jump to #R$D037.
N $D7E3 The right of the screen just stops the player.
@ $D7E3 label=Player_Walk_SetPosition
  $D7E3,$03 Return if this is not less than #N$D8.
  $D7E6,$01 Write the new horizontal position.
  $D7E7,$08 Add #N$01 to *#R$D511 for the player's sprite ID.
  $D7EF,$08 Increase *#R$D510 by one, and return if it isn't #N$08 yet.
  $D7F7,$02 Reset the timer to #N$01.
  $D7F9,$03 Fetch *#R$D511.
  $D7FC,$02,b$01 Flip bit 0, to use the other frame next.
  $D7FE,$03 Write it back to *#R$D511.
  $D801,$03 Call #R$B3A8 for the sound of the step.
  $D804,$01 Return.

c $D805 Player: Jump
@ $D805 label=Player_Jump
D $D805 Handles the jump, which is up without left or right.
E $D805 View the equivalent code in;
. #LIST
. { #YAKF$EB88 }
. { #YAKFOTHER$E41C@bank7 }
. LIST#
  $D805,$06 Jump to #R$D83C if the player is already jumping.
  $D80B,$04 Call #R$D420 and return if left is being pressed.
  $D80F,$04 Call #R$D42A and return if right is being pressed.
  $D813,$05 Call #R$D434 and jump to #R$D81D if up is being pressed.
  $D818,$04 Write #N$00 to *#R$D507, now that up has been let go.
  $D81C,$01 Return.
N $D81D Start a jump unless up is still held from the last one.
@ $D81D label=Player_Jump_Start
  $D81D,$06 Return if the player isn't standing still.
  $D823,$05 Return if up hasn't been let go yet.
  $D828,$08 Write #N$01 to *#R$D505 and *#R$D507.
  $D830,$05 Set the player to #SPRITE$04.
  $D835,$01 Take the return address off the stack, as this uses up the turn.
  $D836,$05 Write #N$01 to *#R$AF6E.
  $D83B,$01 Return.
N $D83C Carry on with the jump.
@ $D83C label=Player_Jump_Continue
  $D83C,$04 Move *#R$D505 on to the next step.
  $D840,$01 Stash the step on the stack.
  $D841,$03 Call #R$D8E7.
  $D844,$05 Call #R$D448 and jump to #R$D84D if fire is being pressed.
  $D849,$04 Write #N$00 to *#R$AF6E.
N $D84D The step is needed again after this call, to look up the height.
@ $D84D label=Player_Jump_Move
  $D84D,$02 Restore the step from the stack, and keep a copy of it there.
  $D84F,$03 Call #R$D8FC.
  $D852,$01 Restore the step from the stack.
  $D853,$01 Take the return address off the stack, as this uses up the turn.
  $D854,$09 Fetch the height for this step from #R$D894. The steps count from
. #N($01), so this starts from the byte before the table.
  $D85D,$03 Jump to #R$D88A if this isn't the end of the jump.
N $D860 The player has landed.
  $D860,$0C Write #N$00 to *#R$D505, *#R$D506, *#R$D509 and *#R$D508.
  $D86C,$07 Jump to #R$D87E if the player isn't in the middle of a flying kick.
  $D873,$06 Jump to #R$D87E if the kick was to the right.
  $D879,$05 Call #R$D6CE for the end of a flying kick.
N $D87E Every jump ends in the same way, whether or not there was a kick.
@ $D87E label=Player_Jump_Landed
  $D87E,$05 Set the player to #SPRITE$01.
  $D883,$03 Call #R$B3A8 for the sound of landing.
  $D886,$03 Call #R$D9D9.
  $D889,$01 Return.
N $D88A Still in the air.
@ $D88A label=Player_Jump_SetHeight
  $D88A,$06 Move the player up by this height.
  $D890,$03 Call #R$D8B0.
  $D893,$01 Return.

b $D894 Table: Jump Heights
@ $D894 label=Table_JumpHeights
D $D894 How far to move the player up for each step of a jump. The first one
. isn't used, as the step has already moved on to #N$02 by the time that this is
. read.
E $D894 View the equivalent data in;
. #LIST
. { #YAKF$ED66 }
. { #YAKFOTHER$BAE1 }
. LIST#
  $D894,$1B,$01
  $D8AF,$01 Terminator.

c $D8B0 Move Player In Jump
@ $D8B0 label=Move_Player_In_Jump
D $D8B0 Moves the player sideways during a jump, and bounces them off the edges
. of the screen. During a walk, the left edge starts the next section instead.
  $D8B0,$05 Return if *#R$D506 is #N($00), as this jump is straight up.
  $D8B5,$07 Add the speed to the player's horizontal position.
  $D8BC,$04 Jump to #R$D8D7 if the player isn't at the left of the screen.
  $D8C0,$07 Jump to #R$D8CA if *#R$DB06 is #N($03), as the player can't leave a
. fight.
  $D8C7,$03 Jump to #R$D037.
N $D8CA Bounce off the left of the screen.
@ $D8CA label=Move_Player_In_Jump_LeftEdge
  $D8CA,$02 Put the player at the edge.
  $D8CC,$08 Reverse *#R$D506.
  $D8D4,$03 Jump to #R$D5D9.
N $D8D7 Check the other side of the screen.
@ $D8D7 label=Move_Player_In_Jump_TestRightEdge
  $D8D7,$03 Return if the player isn't at the right of the screen.
  $D8DA,$02 Put the player at the edge.
  $D8DC,$08 Reverse *#R$D506.
  $D8E4,$03 Jump to #R$D5C5.

c $D8E7 Start Jump Sideways
@ $D8E7 label=Start_Jump_Sideways
D $D8E7 Makes the jump go sideways if fire is held at the start of it.
R $D8E7 A Jump counter
E $D8E7 View the equivalent code in;
. #LIST
. { #YAKF$EB6F }
. { #YAKF$EB8F }
. { #YAKFOTHER$E1C9@bank7 }
. { #YAKFOTHER$E250@bank7 }
. LIST#
  $D8E7,$03 Return if this isn't the start of the jump.
  $D8EA,$04 Call #R$D448 and return if fire isn't being pressed.
  $D8EE,$04 Test *#R$D501.
  $D8F2,$04 Jump to #R$D8F8 with a speed of #N$03 pixels to the left, if the
. player is facing left.
  $D8F6,$02 Use #N$03 pixels to the right instead.
N $D8F8 The speed can only be set during the first few steps of the jump.
@ $D8F8 label=Start_Jump_Sideways_SetSpeed
  $D8F8,$03 Write the speed to *#R$D506.
  $D8FB,$01 Return.

c $D8FC Player: Flying Kick
@ $D8FC label=Player_FlyingKick
D $D8FC Handles the flying kick, which is fire in the middle of a jump.
R $D8FC A Jump counter
  $D8FC,$03 Write the step to *#R$D50A.
  $D8FF,$06 Jump to #R$D934 if the player is already kicking.
  $D905,$05 Return if a kick has already been used in this jump.
  $D90A,$06 Return if this is less than #N$06 steps into the jump.
  $D910,$05 Return if fire hasn't been let go since the start of the jump.
  $D915,$04 Call #R$D448 and return if fire isn't being pressed.
  $D919,$05 Write #N$04 to *#R$D508.
  $D91E,$05 Set the player to #SPRITE$07.
  $D923,$03 Write this to *#R$D509 as well, as it only needs to be something
. other than #N$00.
  $D926,$06 Copy *#R$D501 to *#R$D50B.
  $D92C,$02 Return if the player is facing right.
  $D92E,$05 Call #R$D6CE for the start of a flying kick.
  $D933,$01 Return.
N $D934 Carry on with the kick.
@ $D934 label=Player_FlyingKick_Continue
  $D934,$05 Decrease *#R$D508 by one, and return if it isn't #N$00 yet.
  $D939,$05 Set the player back to #SPRITE$04.
  $D93E,$05 Return if the kick was to the right.
  $D943,$05 Call #R$D6CE for the end of a flying kick.
  $D948,$01 Return.

c $D949 Animate Defeated Player
@ $D949 label=Animate_Defeated_Player
D $D949 Switches between the two frames of the defeated player.
E $D949 View the equivalent code in;
. #LIST
. { #YAKFOTHER$E062@bank7 }
. LIST#
  $D949,$05 Return if *#R$D50C is not set.
  $D94E,$01 Take the return address off the stack, as nothing else needs to be
. done for the player.
  $D94F,$05 Decrease *#R$D50D by one, and return if it isn't #N$00 yet.
  $D954,$02 Reset the timer to #N$0A.
  $D956,$03 Fetch the player's sprite ID.
  $D959,$02,b$01 Flip bit 0, to switch between #SPRITE$08 and #SPRITE$09.
  $D95B,$03 Write the new sprite ID.
  $D95E,$01 Return.

c $D95F Start Player Defeated
@ $D95F label=Start_Player_Defeated
D $D95F Puts the player on the ground.
E $D95F View the equivalent code in;
. #LIST
. { #YAKFOTHER$E2F6@bank7 }
. LIST#
  $D95F,$03 Call #R$D9D6.
  $D962,$03 Call #R$CAD9.
  $D965,$08 Move the player down by #N$16 pixels, as the frame is a lot shorter.
  $D96D,$05 Set the player to #SPRITE$08.
  $D972,$05 Write #N$01 to *#R$D50C.
  $D977,$05 Write #N$0A to *#R$D50D.
  $D97C,$01 Return.

b $D97D Table: Victory Animation
@ $D97D label=Table_VictoryAnimation
D $D97D The frames to use when the player wins. Each one is a sprite ID and a
. direction, where #N$01 is right and #N$FF is left. The first entry isn't used.
  $D97D,$02
  $D97F,$02 #SPRITE(#PEEK(#PC)), facing left.
  $D981,$02 #SPRITE(#PEEK(#PC)), facing right.
  $D983,$02 #SPRITE(#PEEK(#PC)), facing left.
  $D985,$02 #SPRITE(#PEEK(#PC)), facing right.
  $D987,$02 #SPRITE(#PEEK(#PC)), facing left.
  $D989,$02 #SPRITE(#PEEK(#PC)), facing right.
  $D98B,$02 #SPRITE(#PEEK(#PC)), facing left.
  $D98D,$02 #SPRITE(#PEEK(#PC)), facing right.
  $D98F,$02 #SPRITE(#PEEK(#PC)), facing left.
  $D991,$02 #SPRITE(#PEEK(#PC)), facing right.
  $D993,$02 #SPRITE(#PEEK(#PC)), facing left.
  $D995,$02 #SPRITE(#PEEK(#PC)), facing right.
  $D997,$02 #SPRITE(#PEEK(#PC)), facing left.
  $D999,$02 #SPRITE(#PEEK(#PC)), facing right.
  $D99B,$02 Terminator.

c $D99D Animate Victory
@ $D99D label=Animate_Victory
D $D99D Shows the next frame of the victory animation. This returns past the
. caller while it is being used.
  $D99D,$05 Return if *#R$D50E is #N$00.
  $D9A2,$01 Take the return address off the stack, as nothing else needs to be
. done for the player.
  $D9A3,$09 Point #REGde at this step in #R$D97D.
  $D9AC,$05 Decrease *#R$D50D by one, and return if it isn't #N$00 yet.
  $D9B1,$02 Reset the timer to #N$04.
  $D9B3,$07 Move *#R$D50E on to the next step.
  $D9BA,$05 Copy the frame to the player's sprite ID.
  $D9BF,$05 Write the direction to *#R$D50F.
  $D9C4,$03 Jump to #R$D9D0 if this is the terminator.
  $D9C7,$01 Stash the direction on the stack.
  $D9C8,$03 Call #R$D5C5 if the direction is negative.
  $D9CB,$01 Restore the direction from the stack.
  $D9CC,$03 Call #R$D5D9 if the direction is positive.
  $D9CF,$01 Return.
N $D9D0 The animation has finished.
@ $D9D0 label=Animate_Victory_Finished
  $D9D0,$05 Set the player to #SPRITE$01.
  $D9D5,$01 Return.

c $D9D6 Stand Player Facing Right
@ $D9D6 label=Stand_Player_Facing_Right
D $D9D6 Stands the player on the ground, facing right.
  $D9D6,$03 Call #R$D5D9.
N $D9D9 This part leaves the player facing whichever way they already were.
@ $D9D9 label=Stand_Player
  $D9D9,$05 Set the player's vertical position to #N$7D.
  $D9DE,$05 Set the player to #SPRITE$01.
  $D9E3,$01 Return.

b $D9E4 Graphics: Yen-Pei Flying
@ $D9E4 label=Graphics_YenPeiFlying
D $D9E4 The frame for the second attack of Yen-Pei. The others are at #R$A788.
N $D9E4 Second attack.
  $D9E4,$01 Width in bytes.
  $D9E5,$01 Height in pixels.
  $D9E6,$C0,$06 #UDGARRAY$06,$47,,$06($D9E6-$DA7B-$01-$30)(yen-pei-flying)

c $DAA6 Set Print Position
@ $DAA6 label=Set_Print_Position
D $DAA6 Sets where the next character will be printed.
R $DAA6 H Column
R $DAA6 L Row
  $DAA6,$04 Write the column to *#R$DAAF.
  $DAAA,$04 Write the row to *#R$DAB0.
  $DAAE,$01 Return.

g $DAAF Print Column
@ $DAAF label=PrintColumn
D $DAAF Where the next character will be printed.
B $DAAF,$01

g $DAB0 Print Row
@ $DAB0 label=PrintRow
D $DAB0 Where the next character will be printed.
B $DAB0,$01

c $DAB1 Print Character
@ $DAB1 label=Print_Character
D $DAB1 Prints a character and moves on to the next position. Anything from
. #N$80 upwards comes from #R$D14A instead of the ROM font, where the first
. character is #N$F2.
R $DAB1 A Character to print
E $DAB1 View the equivalent code in;
. #LIST
. { #YAKFOTHER$AB7F }
. LIST#
  $DAB1,$03 Point #REGhl at #SKOOLKID$3D00(CHARSET).
  $DAB4,$04 Jump to #R$DABD if this is an ordinary character.
  $DAB8,$03 Point #REGhl at #R$D14A instead.
  $DABB,$02 Take away #N($D2), so that #N$F2 becomes the first character.
N $DABD #REGhl is now at the right font for this character.
@ $DABD label=Print_Character_FindScreen
  $DABD,$01 Stash the character on the stack.
  $DABE,$04 Copy *#R$DAAF to #REGc.
  $DAC2,$07 Fetch *#R$DAB0, and multiply it by two for the offset into the
. table.
  $DAC9,$01 Stash the font pointer on the stack.
  $DACA,$07 Fetch the screen address of this row from #R$AD30.
  $DAD1,$03 Add the column.
  $DAD4,$01 Restore the font pointer from the stack.
  $DAD5,$01 Restore the character from the stack.
  $DAD6,$01 Stash the screen address on the stack.
  $DAD7,$05 Take away #N$20 for the first character in the font, and store this
. in #REGde.
  $DADC,$0C Multiply by eight, as each character is eight bytes long.
  $DAE8,$01 Add this to the start of the font.
  $DAE9,$01 Restore the screen address from the stack.
  $DAEA,$02 Set a counter of #N$08 pixel rows in #REGb.
N $DAEC The pixel rows of a character are #N($0100,$04,$04) bytes apart on the
. screen, so only #REGh needs to change.
@ $DAEC label=Print_Character_Loop
  $DAEC,$04 Draw a pixel row and move on to the next one.
  $DAF0,$02 Decrease the row counter by one and loop back to #R$DAEC until the
. whole character is drawn.
  $DAF2,$04 Add one to *#R$DAAF.
  $DAF6,$04 Return if this isn't past the end of the row.
  $DAFA,$02 Go back to column #N$00.
  $DAFC,$02 Add one to *#R$DAB0.
  $DAFE,$01 Return.

c $DAFF Wait For Frame
@ $DAFF label=Wait_For_Frame
D $DAFF Waits for the next interrupt.
  $DAFF,$01 Halt operation (suspend CPU until the next interrupt).
  $DB00,$01 Return.

u $DB01
N $DB01 Nothing uses any of these five returns.
C $DB01,$01 Return.
N $DB02 The second return.
C $DB02,$01 Return.
N $DB03 The third return.
C $DB03,$01 Return.
N $DB04 The fourth return.
C $DB04,$01 Return.
N $DB05 The last return.
C $DB05,$01 Return.

g $DB06 Current Section
@ $DB06 label=CurrentSection
D $DB06 The first three sections are the walk, and #N$03 is the fight.
B $DB06,$01

g $DB07 Current Stage
@ $DB07 label=CurrentStage
D $DB07 Bits 0-2 are the current opponent.
B $DB07,$01

g $DB08 Control Method
@ $DB08 label=ControlMethod
D $DB08 One bit is set for the option which was picked from the menu: keyboard,
. Sinclair, Kempston or cursor.
B $DB08,$01

g $DB09 Small Enemy Delay
@ $DB09 label=SmallEnemyDelay
D $DB09 Counts down until the next small enemy can appear.
B $DB09,$01

g $DB0A Small Enemies
@ $DB0A label=SmallEnemies
D $DB0A The four small enemies, in the same format as #R$C6C1.
B $DB0A,$1C,$07
B $DB26,$02

g $DB28 Defeated Counter
@ $DB28 label=DefeatedCounter
D $DB28 Counts how long the defeated player has been shown for.
B $DB28,$01

g $DB29 Second Player Choice
@ $DB29 label=SecondPlayerChoice
D $DB29 One bit is set for the opponent which was picked from the menu.
B $DB29,$01

g $DB2A Two-Player Flag
@ $DB2A label=TwoPlayerFlag
D $DB2A Is #N$01 in a two-player game.
B $DB2A,$01

c $DB2B New Game
@ $DB2B label=New_Game
D $DB2B Starts a new game. The main loop at #R$DB66 runs until the section ends.
E $DB2B View the equivalent code in;
. #LIST
. { #YAKF$731C }
. { #YAKF$E38C }
. { #YAKFOTHER$ABAA }
. LIST#
  $DB2B,$07 Write #N$00 to both bytes of *#R$D146.
  $DB32,$03 Write #N$00 to *#R$DB07.
  $DB35,$09 Write #N$00 to *#R$C5B6, *#R$C5B5 and *#R$C5B4.
  $DB3E,$06 Write #N$00 to *#R$B186 and *#R$B187.
  $DB44,$05 Write #N$03 to *#R$B185.
  $DB49,$03 Call #R$B4E4.
N $DB4C Each stage starts from here.
@ $DB4C label=New_Game_NextStage
  $DB4C,$04 Call #R$ACC6.
  $DB50,$03 Call #R$CF7D.
  $DB53,$05 Write #N$FF to *#R$DB06, so that the next section is the first one.
  $DB58,$03 Call #R$B1D7. This doesn't come back here for a two-player game.
N $DB5B The two-player game joins in here. The routines which end a fight jump
. out from the middle of a call, so the stack has to be reset.
@ $DB5B label=New_Game_Fight
  $DB5B,$04 Point the stack pointer at #N$FFFF.
  $DB5F,$03 Call #R$B548.
N $DB62 #R$D037 takes two return addresses off the stack, so there has to be
. something extra there for it.
  $DB62,$01 Stash a spare value on the stack.
  $DB63,$03 Call #R$D037. This goes straight on to the main loop.
N $DB66 This is the main loop.
@ $DB66 label=Main_Loop
  $DB66,$03 Call #R$CF86.
  $DB69,$03 Call #R$D3C0.
  $DB6C,$03 Call #R$AF93.
  $DB6F,$03 Call #R$C5CC.
  $DB72,$03 Call #R$C139.
  $DB75,$03 Call #R$B9B1.
  $DB78,$03 Call #R$D58E.
  $DB7B,$03 Call #R$CAD9.
  $DB7E,$03 Call #R$C84C.
  $DB81,$03 Call #R$DBE9.
  $DB84,$03 Call #R$DAFF.
  $DB87,$06 Jump back to #R$DB66 until the player is defeated.
  $DB8D,$02 Jump to #R$DBAF.

u $DB8F
N $DB8F Nothing uses this jump back to the main loop, or the routine after it.
. It shows the player's victory animation on its own, but #R$C06C does this
. instead.
C $DB8F,$02 Jump to #R$DB66.
N $DB91 Start the animation.
C $DB91,$0B Write #N$01 to *#R$D50E, *#R$D50F and *#R$D50D.
C $DB9C,$03 Call #R$D9D6.
C $DB9F,$03 Call #R$CAD9.
C $DBA2,$03 Call #R$D58E.
C $DBA5,$06 Jump back to #R$DB9F until *#R$D50F is #N$00.
C $DBAB,$03 Write #N$00 to *#R$D50E.
C $DBAE,$01 Return.

c $DBAF Player Defeated
@ $DBAF label=Player_Defeated
D $DBAF Shows the defeated player for a while, after they have run out of energy
. during a walk.
E $DBAF View the equivalent code in;
. #LIST
. { #YAKFOTHER$AF7E }
. LIST#
N $DBAF Leave only the player and the opponent on the screen.
  $DBAF,$08 Remove the first sprite.
  $DBB7,$08 Remove the noodles.
  $DBBF,$06 Point #REGix at the fifth sprite, with a counter of #N$0C sprites in
. #REGb.
N $DBC5 This removes all of the small enemies.
@ $DBC5 label=Player_Defeated_Sprites_Loop
  $DBC5,$03 Clear the sprite ID.
  $DBC8,$02 Move on to the next sprite.
  $DBCA,$02 Decrease the sprite counter by one and loop back to #R$DBC5 until
. all of them are clear.
N $DBCC Keep showing the defeated animation until the counter gets back around
. to #N$00.
@ $DBCC label=Player_Defeated_Loop
  $DBCC,$03 Call #R$DAFF.
  $DBCF,$03 Call #R$D58E.
  $DBD2,$03 Call #R$CAD9.
  $DBD5,$09 Add one to *#R$DB28, and jump back to #R$DBCC until it is #N$00.
  $DBDE,$04 Write #N$00 to *#R$D50C.
  $DBE2,$03 Call #R$CF2F.
  $DBE5,$01 Set #REGa to #N$00 and set the zero flag, as the player has lost.
  $DBE6,$03 Jump to #R$B203.

c $DBE9 Handler: Energy Refill
@ $DBE9 label=Handler_Energy_Refill
D $DBE9 Refills the player's energy when "T" is pressed, if they have a refill.
  $DBE9,$05 Return if *#R$C5B6 is not set.
  $DBEE,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FB | Q | W | E | R | T }
. TABLE#
  $DBF3,$03 Return if "T" isn't being pressed.
  $DBF6,$05 Write #N$58 to *#R$CF7B, for full energy.
  $DBFB,$07 Write #N$00 to *#R$C5B6 and *#R$C5B5.
  $DC02,$03 Call #R$C9F2.
  $DC05,$03 Jump to #R$C9DC.

u $DC08
  $DC08,$01
C $DC09,$02

g $DC0B Buffer: Sprites
@ $DC0B label=Buffer_Sprites
D $DC0B The background behind each sprite is saved here, and the space after
. that is where overlapping sprites are put together.
S $DC0B,$20D5,$20

u $FCE0
  $FCE0,$0247

c $FF27 Game Entry Point
@ $FF27 label=GameEntryPoint
D $FF27 Everything below here is where the loader was, so it is overwritten with
. part of the ROM.
E $FF27 View the equivalent code in;
. #LIST
. { #YAKF$FDAE }
. { #YAKFOTHER$A6E6 }
. LIST#
  $FF27,$0B Copy #N$022F bytes of the ROM from #SKOOLKID$053F(SA_LD_RET) to
. #R$FCE0.
  $FF32,$04 Point #REGiy at #SKOOLKID$5C3A(ERR_NR).
  $FF36,$02 Set interrupt mode 1.
  $FF38,$04 Write #N$2758 to #REGhl', which is what BASIC expects.
  $FF3C,$03 Set the refresh register to #N$00.
  $FF3F,$01 Enable interrupts.
  $FF40,$03 Jump to #R$ACA8.

u $FF43
  $FF43,$BD
