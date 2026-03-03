IDEAL
MODEL compact

STACK 100h

SCREEN_WIDTH = 320  

Bullet7StaritngX=60
Bullet7Staritngy=29

Bullet6StaritngX=57
Bullet6Staritngy=34

Bullet5StaritngX=56
Bullet5Staritngy=36

Bullet4StaritngX=55
Bullet4Staritngy=39

Bullet3StaritngX=54
Bullet3Staritngy=41

Bullet2StaritngX=53
Bullet2Staritngy=44

Bullet1StaritngX=52
Bullet1Staritngy=43

Bullet0StaritngX=49
Bullet0Staritngy=44


ZombieY=131
ZombieStartingX=280

BirdY=15
BirdStartingX=280

segment Buffer1
	buffer db 320*200 dup(?)
	
ends Buffer1

DATASEG

;for random:
	RndCurrentPos dw start


;for bmp:

    ScrLine 	db SCREEN_WIDTH dup (0)  ; One Color line read buffer

	;BMP File data
	StartScreenName db "start2.bmp" ,0
	DeathScreenName db "end.bmp"	,0
	PlayerName 		db "playerx.bmp",0 ;x= ShootingAngle to see wich frame to draw
	BackroundName	db "back.bmp",0
	
	Mag1Name		db "mag1.bmp",0
	Mag2Name		db "mag2.bmp",0
	Mag3Name		db "mag3.bmp",0
	Mag4Name		db "mag4.bmp",0
	Mag5Name		db "mag5.bmp",0
	Mag6Name		db "mag6.bmp",0
	
	Zombie1Name		db "zombie1.bmp",0
	Zombie2Name		db "zombie2.bmp",0
	Zombie3Name 	db "zombie3.bmp",0
	ZombieA1Name	db "zombiea1.bmp",0
	ZombieA2Name	db "zombiea2.bmp",0
	ZombieA3Name	db "zombiea3.bmp",0
	ZombieA4Name	db "zombiea4.bmp",0
	
	Bird1Name		db "bird1.bmp",0
	Bird2Name		db "bird2.bmp",0
	Bird3Name		db "bird3.bmp",0
	
	Heart0Name		db "heart0.bmp",0
	Heart1Name		db "heart1.bmp",0
	Heart2Name		db "heart2.bmp",0
	Heart3Name		db "heart3.bmp",0
	Heart4Name		db "heart4.bmp",0
	Heart5Name		db "heart5.bmp",0
	Heart6Name		db "heart6.bmp",0
	Heart7Name		db "heart7.bmp",0
	Heart8Name		db "heart8.bmp",0
	Heart9Name		db "heart9.bmp",0
	Heart10Name		db "heart10.bmp",0
	HeartDName		db "heartX.bmp",0
	
	DigitName		db "digitX.bmp",0
	
	FileHandle	dw ?
	Header 	    db 54 dup(0)
	Palette 	db 400h dup (0)
	
	SmallPicName db 'sp1.bmp',0
	
	
	ErrorFile           db 0
    BB db "BB..",'$'
	; array for mouse int 33 ax=09 (not a must) 64 bytes
	
	
	 Image db 40*40 dup(0)
	
	 
	 
	Color db ?
	Xclick dw ?
	Yclick dw ?
	Xp dw ?
	Yp dw ?
	SquareSize dw ?
	 
	BmpLeft dw ?
	BmpTop dw ?
	BmpWidth dw ?
	BmpHeight dw ?

;for buffer
	ZombieBackroundMatriza db 1200 dup(0Ech)
	BirdBackroundMatriza   db 900  dup(0Ech)
	PlayerBackroundMatriza db 450 dup(0Ech)
	BulletBackroundMatriza db 4 dup(0Ech)
	BulletMatriza		   db 4 dup(0fbh)
	
	ShowScoreMatriza db 160 dup(0Ech)
	
	
	matrix dw ?

	
;for game stats:
	MainLoopCnt db 0
	
	;for the game score
	GameScore dw 0
	
	DigitX dw ?
	DigitY dw ?
	
	LastScore dw 0
		;for BestScore
	BestScore dw 0	
		
	BestScoreTxt db 'XXXXX','$'
	FileName db "score1.txt",0
	FileHandle2 dw 0
	FatalError db 0
	FileFound db 0
	
	;for gun
	ShootingAngle db 7
	
	IfGunMoved db 0   ;if the gun moved there will be 1 decimal in IfGunMoved for the single loop that it happend in, if not there will be 0
	
	
	
	
	;Bullet
	;bullet db ?   		first byte is if the bullet is shot 1 if it got shot 2 if used alredy and 0 if still in the mag
	;bulletAngle db ?	Bullet Angle (how much the x and y changes each time that is moved)
	;bulletX dw ?  		Bullet x
	;bulletY dw ?  		Bullet Y
	
	BulletsArray  db 6 dup(0,?,?,?,?,?)

	;for drawing a Bullet
	CurrentBulletXDraw dw ?
	CurrentBulletYDraw dw ?

	;for undrawing a Bullet
	CurrentBulletXUnDraw dw ?
	CurrentBulletYUnDraw dw ?
	
	;for Reload
	ReloadCnt dw 0
	ReloadCheck db 0
	
	;for zombies
	
	;zombie
	;zombie db ? 		the state of the zombie (walking=1,attacking=2,dead and redy to be used=0)
	;zombieHealth db ?	the health left of the zombie
	;zombieX dw ?		zombie x
	
	ZombieArray  db 15 dup(0,2,?,?)
	
	ZombiePrecentArry db 40 dup(1), 60 dup(0)	;the precent that a zombie is spwaned that goes up with the score(gets to 90%)
	
	;for drawing a zombie
	ZombieCurrentX dw ?
	
	;for birds
	
	;bird				
	;bird db ?			the state of the bird (walking=1,,dead and redy to be used=0)
	;BirdHealth db ?	the health left of the bird
	;BirdX dw ?			bird x
	
	BirdArray  db 5 dup(0,1,?,?)
	
	BirdPrecentArry db 10 dup(1), 90 dup(0)	;the precent that a bird is spwaned that goes up with the score (gets to 90%)

	;for drawing a bird
	BirdCurrentX dw ?
	
	;for colisons check 
	CurrentBulletOffset dw ?
	
	;for TowerHealth
	TowerHealth db 10



; --------------------------
; Your variables here
; --------------------------

CODESEG
start:
	mov ax, @data
	mov ds, ax
; --------------------------
; Your code here
; --------------------------

	

	call SetGraphic
StartScreen:
	
	;reset all variables
	mov [MainLoopCnt], 0		
	mov [word ptr GameScore], 0
	mov [word ptr LastScore], 0
	mov [word ptr BestScore], 0				
	mov [ShootingAngle], 7
	mov [IfGunMoved], 0   
	call ReLoad  					;resets bulletArray
	mov [word ptr ReloadCnt], 0
	mov [ReloadCheck], 0
	call ResetZombieArray
	call ResetZombiePrecent
	call ResetBirdArray	
	call ResetBirdPrecent
	mov [TowerHealth], 10
	call DrawStartScreen

WaitForSpace1:

	call CheckAndReadKey
	cmp al,20h
	jne WaitForSpace1
	
	



	call DrawBackround
	call DrawMag1
	call DrawHealth
GameLoop:
	;UndrawAll
	call UnDrawAllBullets
	call UnDrawAllZombies
	call UnDrawAllBirds
	
	cmp [IfGunMoved],1
	jne DontUnDrawPlayer
	call UnDrawPlayer
DontUnDrawPlayer:



	;Update things needed for the loop
	mov ax,0
	mov [IfGunMoved],0
	inc [MainLoopCnt]
	cmp [MainLoopCnt],0
	jne DontResetMainLoop
	inc [MainLoopCnt]
	call UpdateEnemyCreation

DontResetMainLoop:	
	
	inc [ReloadCnt]
	
	
	
	;Check keys used
	call CheckAndReadKey
	
	cmp ah,48h				;check if up Arrow is pressed
	jnz n1
	
	cmp [ShootingAngle],7   ;check if the gun is at its highest piont
	je NoUpOrDownKey
	inc [ShootingAngle]
	mov [IfGunMoved],1
	jmp NoUpOrDownKey

n1:
	cmp ah,50h				;check if down Arrow is pressed	
	jnz NoUpOrDownKey
	cmp [ShootingAngle],0   ;check if the gun is at its lowest piont
	je NoUpOrDownKey
	dec [ShootingAngle]
	mov [IfGunMoved],1
	jmp NoUpOrDownKey
 
NoUpOrDownKey:


	cmp al, 'f'     		;cheks if player tried to shoot a bullet (pressed f)
	jne No_F_Pressed
	call BulletShot
No_F_Pressed:

	cmp al ,'r'				;cheks if player tried to reload  (pressed r)
	jne No_R_Pressed
	cmp [ReloadCheck],1
	je No_R_Pressed
	
	call StartReLoad
	
	jmp No_R_Pressed

	
No_R_Pressed:

	cmp [ReloadCheck],1
	jne IfReloadCntIsntCounting
	cmp [ReloadCnt],200
	jne IfReloadCntIsntCounting
	call ReLoad
IfReloadCntIsntCounting:

	call CreateZombie
	call CreateBird
	
	;Check Bounderies,coalitions,and game stats 
	call CheckIfZombiesDead
	call CheckIfBirdsDead
	call CheckBulletBoundaries
	call CheckZombieBounderies
	call CheckBirdBounderies
	call CheckBulletsEnemyColision
	call ZombieDealDamageToTower
	

	
	;check if the game is over
	cmp [TowerHealth],0
	je LosingScreen
	

	;Move all object
	call MoveBullets
	call MoveZombies
	call MoveBirds
	
	;Draw everithing
	call DrawPlayer
	call DrawAllBullets
	call DrawAllZombies
	call DrawAllBird
	call DrawHealth
	call ShowScore
	
	call BuffToScreen
	;Delay
	call GameDelay
	
	
	

	jmp GameLoop

LosingScreen:

	call OpenScoreFile2Read
	call ReadBestScore
	call ScoreFileClose
	call ConvertScoreTxt2Dec
	call UpdateBestScore
	call DrawEndScreen
	call ShowEndScore
	call ShowBestScore
	call BuffToScreen
WaitForSpace2:

	call CheckAndReadKey
	cmp al,20h
	jne WaitForSpace2
	jmp StartScreen



exit:
	mov ax, 4c00h
	int 21h

proc ResetZombiePrecent
	push di

	mov di,0
FirstPartZPrecent:
	
	cmp di,40
	je SecondPartZPresent
	mov [ZombiePrecentArry+di],1
	inc di
	jmp FirstPartZPrecent

SecondPartZPresent:

	
	cmp di,100
	je EndZReset
	mov [ZombiePrecentArry+di],0
	inc di
	
	jmp SecondPartZPresent

EndZReset:
	pop di
	ret
endp ResetZombiePrecent

proc ResetBirdPrecent
	push di

	mov di,0
FirstPartBPrecent:
	
	cmp di,10
	je SecondPartBPresent
	mov [BirdPrecentArry+di],1	
	inc di

	jmp FirstPartBPrecent

SecondPartBPresent:

	
	cmp di,100
	je EndBReset
	mov [BirdPrecentArry+di],0	
	inc di

	jmp SecondPartBPresent

EndBReset:
	pop di
	ret
endp ResetBirdPrecent

proc ResetBirdArray
	push di	
		
	mov di,0
ResetBirdLoop:
	cmp di,20
	je EndBirdReset
	
	mov [BirdArray+di],0
	mov [BirdArray+di+1],1
	
	add di,4
	jmp ResetBirdLoop
	
EndBirdReset:
	pop di
	ret 
endp ResetBirdArray

proc ResetZombieArray
	push di	
		
	mov di,0
ResetZombieLoop:
	cmp di,60
	je EndZombieReset
	
	mov [ZombieArray+di],0
	mov [ZombieArray+di+1],2
	
	add di,4
	jmp ResetZombieLoop
	
EndZombieReset:
	pop di
	ret 
endp ResetZombieArray

proc UpdateBestScore
	push ax

	mov ax,[BestScore]
	cmp [GameScore],ax
	jbe EndUpdateBestScore
	call ConvertGameScore2Txt
	call OpenScoreFile2Write
	call Write2ScoreFile
	call ScoreFileClose
	
EndUpdateBestScore:
	pop ax
	ret
endp UpdateBestScore

proc ConvertGameScore2Txt	;puts in BestScoreTxt, GameScore in char
	push di
	push dx
	push bx
	push ax
	
	mov ax,[GameScore]
	mov di,5
	mov bx,10
@@ConvertLoop:
	cmp di, 0
	je @@EndConvert
	xor dx,dx
	div bx
	add dl,'0'
	mov [byte ptr BestScoreTxt+di-1],dl
	dec di
	jmp @@ConvertLoop

@@EndConvert:
	pop ax
	pop bx
	pop dx
	pop di
	ret
endp ConvertGameScore2Txt



proc ConvertScoreTxt2Dec	;puts in BestScore ,BestScoreTxt in dec
	push di
	push dx
	push bx
	push ax
	
	mov di,5
	mov bx,1
@@ConvertLoop:
	cmp di, 0
	je @@EndConvert
	xor ax,ax
	xor dx,dx
	mov al,[byte ptr BestScoreTxt+di-1]
	sub al,'0'
	mul bx
	add [BestScore],ax
	mov ax,10
	mul bx
	mov bx,ax
	dec di
	jmp @@ConvertLoop

@@EndConvert:
	pop ax
	pop bx
	pop dx
	pop di
	ret
endp ConvertScoreTxt2Dec

proc ShowBestScore
    push ax
	push bx
	push dx
	push cx
	
	
	
	mov cx,0
	mov [DigitX],140
	mov [DigitY],145
	mov ax ,[BestScore]
	
	mov bx,10
ShowBestScoreLoop:
	cmp ax,0
	je BestScoreZeroDrawing

	xor dx,dx
	div bx
	
	add dl,'0'
	mov [byte ptr DigitName+5],dl
	call DrawDigit
	
	sub [DigitX],7
	inc cx
	jmp ShowBestScoreLoop

BestScoreZeroDrawing:
	mov [byte ptr DigitName+5],'0'
BestScoreZeroDrawingLoop:
	cmp cx,5
	je EndShowBestScore
	
	call DrawDigit
	sub [DigitX],7
	inc cx
	jmp BestScoreZeroDrawingLoop
	
EndShowBestScore:
	pop cx
    pop dx
	pop bx
	pop ax

    ret
endp ShowBestScore

proc Write2ScoreFile
	push cx
	push ax
	push bx
	push dx
	
	mov cx,5
	mov ah, 40h
	mov bx, [FileHandle]
	mov dx, offset BestScoreTxt
	int 21h
	jnc @@ok
	mov [FatalError], 1
	
@@ok:	
	
	pop dx
	pop bx
	pop ax
	pop cx
	ret
endp Write2ScoreFile

proc ScoreFileClose
	push bx 
	push ax
	
	mov bx, [FileHandle2]
	mov ah, 3Eh
	int 21h
	jnc @@ProcEnd
	
@@Fatal_Error:
	mov [FatalError], 1
	
@@ProcEnd:
	pop ax
	pop bx
	ret 
endp ScoreFileClose 	

proc ReadBestScore
	push cx
	push ax
	push bx
	push dx

	mov ah,3fh
    mov bx,[FileHandle2]
    mov cx,5         
    mov dx,offset BestScoreTxt
    int 21h
	jnc @@ok
	mov [FatalError], 1
	
@@ok:
	pop dx
	pop bx
	pop ax
	pop cx
	ret
endp ReadBestScore
	
proc OpenScoreFile2Write	
	push ax
	push dx
	
	mov ah, 3Dh
	mov al, 1 ; write
	lea dx, [FileName]
	int 21h
	jnc @@Success
	mov [FatalError],1
	jmp @@Ret
@@Success:
	mov [FileHandle2],ax
@@Ret:
	pop dx
	pop ax
	ret
endp OpenScoreFile2Write		
	
proc OpenScoreFile2Read	
	push ax
	push dx
		
	mov ah, 3Dh
	mov al, 0  ; read
	lea dx, [FileName]
	int 21h
	jnc @@Success
	mov [FatalError],1
	jmp @@Ret
@@Success:
	mov [FileHandle2],ax
@@Ret:
	pop dx
	pop ax
	ret
endp OpenScoreFile2Read	
	
proc UpdateEnemyCreation	
	push ax
	
	mov ax,[LastScore]
	add ax,5
	cmp [GameScore],ax
	jb EndUpdateEnemyCreation
	call AddPrecentToZombieCreation
	call AddPrecentsToBirdCreation
	add [LastScore],5

EndUpdateEnemyCreation:	
	pop ax
	ret
endp UpdateEnemyCreation	


proc AddPrecentsToBirdCreation
	push di
	
	mov di,0

BirdPrecentLoop:
	cmp di ,89
	je EndBirdPrecent
	
	cmp [BirdPrecentArry+di],0
	je AddTwoPrecent_B
	inc di
	jmp BirdPrecentLoop
AddTwoPrecent_B:
	mov [BirdPrecentArry+di],1
	mov [BirdPrecentArry+di+1],1
EndBirdPrecent:
	pop di
	ret
endp AddPrecentsToBirdCreation


proc AddPrecentToZombieCreation
	push di
	
	mov di,0

ZombiePrecentLoop:
	cmp di ,89
	je EndZombiePrecent
	
	cmp [ZombiePrecentArry+di],0
	je AddPrecent_Z
	inc di
	jmp ZombiePrecentLoop
AddPrecent_Z:
	mov [ZombiePrecentArry+di],1

EndZombiePrecent:
	pop di
	ret
endp AddPrecentToZombieCreation

proc DrawHealth
	push dx
	push ax
	
	cmp [TowerHealth],10
	jne HeartNot10
	mov dx, offset Heart10Name
	mov [BmpLeft],200
	mov [BmpTop],170
	mov [BmpWidth], 113
	mov [BmpHeight] ,30
	call OpenShowBmp
	jmp EndDrawHealth
HeartNot10:	
	mov al,[TowerHealth]
	add al,'0'
	mov [HeartDName+5],al
	mov dx, offset HeartDName
	mov [BmpLeft],200
	mov [BmpTop],170
	mov [BmpWidth], 113
	mov [BmpHeight] ,30
	call OpenShowBmp
	
EndDrawHealth:
	pop ax
	pop dx
	ret 
endp DrawHealth

proc ShowEndScore
    push ax
	push bx
	push dx
	push cx
			
	mov cx,0
	mov [DigitX],140
	mov [DigitY],124
	mov ax ,[GameScore]
	
	mov bx,10
ShowEndScoreLoop:
	cmp ax,0
	je ZeroDrawing2

	xor dx,dx
	div bx
	
	add dl,'0'
	mov [byte ptr DigitName+5],dl
	call DrawDigit
	
	sub [DigitX],7
	inc cx
	jmp ShowEndScoreLoop

ZeroDrawing2:
	mov [byte ptr DigitName+5],'0'
ZeroDrawingLoop2:
	cmp cx,5
	je EndShowEndScore
	
	call DrawDigit
	sub [DigitX],7
	inc cx
	jmp ZeroDrawingLoop2
	
EndShowEndScore:
	pop cx
    pop dx
	pop bx
	pop ax

    ret
endp ShowEndScore


proc ShowScore
    push ax
	push bx
	push dx
	push cx
	
	mov ax,1600
	add ax,12
	mov di,ax
	mov [matrix],offset ShowScoreMatriza
	mov dx,32
	mov cx,5
	call putMatrixInBuffer
	
	mov cx,0
	mov [DigitX],40
	mov [DigitY],5
	mov ax ,[GameScore]
	mov bx,10
ShowScoreLoop:
	cmp ax,0
	je ZeroDrawing

	xor dx,dx
	div bx
	
	add dl,'0'
	mov [byte ptr DigitName+5],dl
	call DrawDigit
	
	sub [DigitX],7
	inc cx
	jmp ShowScoreLoop

ZeroDrawing:
	mov [byte ptr DigitName+5],'0'
ZeroDrawingLoop:
	cmp cx,5
	je EndShowScore
	
	call DrawDigit
	sub [DigitX],7
	inc cx
	jmp ZeroDrawingLoop
	
EndShowScore:
	pop cx
    pop dx
	pop bx
	pop ax

    ret
endp ShowScore



proc DrawDigit
	push dx
	push ax
	push bx

	mov dx, offset DigitName
	mov ax,[DigitX]
	mov [BmpLeft],ax
	mov ax,[DigitY]
	mov [BmpTop],ax
	mov [BmpWidth], 4
	mov [BmpHeight],5
	call OpenShowBmp

	pop bx
	pop ax
	pop dx
	ret
endp DrawDigit


proc ZombieDealDamageToTower
	push di
	
	
	mov ax,0
	mov al,[MainLoopCnt]
	mov bx,230
	div bl
	cmp ah,0
	jne EndZombieDealDamageToTower
	
	mov di,0
ZombieDealDamageToTowerLoop:
	cmp di,60
	je EndZombieDealDamageToTower
	
	cmp [ZombieArray+di],2
	jne ZombieNotDealingDamage
	dec [TowerHealth]
	cmp [TowerHealth],0
	je EndZombieDealDamageToTower
ZombieNotDealingDamage:
	add di,4
	jmp ZombieDealDamageToTowerLoop
	
EndZombieDealDamageToTower:

	pop di
	ret
endp ZombieDealDamageToTower	
	
proc CheckIfZombiesDead
	push di
	
	mov di,0
CheckIfZombiesDeadLoop:
	
	cmp di,60
	je EndCheckIfZombiesDead
	cmp [ZombieArray+di+1],0
	jne ZombieNotDead
	
	mov [ZombieArray+di],0
	add [ZombieArray+di+1],2
	
	add [GameScore],2
ZombieNotDead:
	add di,4
	jmp CheckIfZombiesDeadLoop
EndCheckIfZombiesDead:	
	pop di
	ret
endp CheckIfZombiesDead	

proc CheckIfBirdsDead
	push di
	
	mov di,0
CheckIfBirdssDeadLoop:
	
	cmp di,20
	je EndCheckIfBirdsDead
	cmp [BirdArray+di+1],0
	jne BirdNotDead
	
	mov [BirdArray+di],0
	add [BirdArray+di+1],1
	
	add [GameScore],1
BirdNotDead:
	add di,4
	jmp CheckIfBirdssDeadLoop
EndCheckIfBirdsDead:	
	pop di
	ret
endp CheckIfBirdsDead	
	
proc CheckBulletsEnemyColision
	push di
	
	mov di,0
CheckEnemysHitLoop:
	cmp di,30
	je EndCheckEnemysHit	
	
	cmp [byte ptr BulletsArray+di],1
	jne BulletDidntHit

	mov [CurrentBulletOffset],di
	call CheckBulletZombieColision
	call CheckBulletBirdColision

BulletDidntHit:
	add di,6
	jmp CheckEnemysHitLoop
EndCheckEnemysHit:	
	pop di
	ret
endp CheckBulletsEnemyColision

proc CheckBulletBirdColision	
	push di
	push ax
	push bx
	push cx
	push si
	
	mov si,[CurrentBulletOffset]
	
	mov ax,[word ptr BulletsArray+si+2]		;the bullet X
	mov cx,BirdY							;the bird Y
	add cx, 30								;the bird leangth
	mov di,0
	
CheckBulletHitBirdLoop:	
	cmp di,20
	je EndCheckBulletHitBird
	cmp [BirdArray+di],0
	je BulletDidntHitBird
	cmp [BirdArray+di],2
	je BulletDidntHitBird
	
	cmp [word ptr BulletsArray+si+4],cx		;Bullet Y
	ja BulletDidntHitBird

	mov bx ,[word ptr BirdArray+di+2]
	
	cmp ax, bx
	jb BulletDidntHitBird
	
	add bx,30
	cmp ax ,bx
	ja BulletDidntHitBird
	
	dec [byte ptr BirdArray+di+1]
	mov [byte ptr BulletsArray+si],2
	jmp EndCheckBulletHitBird
BulletDidntHitBird:
	add di,4
	jmp CheckBulletHitBirdLoop
	
EndCheckBulletHitBird:
	pop si
	pop cx
	pop bx
	pop ax
	pop di
	ret
endp CheckBulletBirdColision

	
proc CheckBulletZombieColision	
	push di
	push ax
	push bx
	push cx
	push si
	
	mov si,[CurrentBulletOffset]
	
	mov ax,[word ptr BulletsArray+si+2]		;the bullet X
	mov cx,[word ptr BulletsArray+si+4]		;the bullet Y
	
	mov di,0
CheckBulletHitZombieLoop:	
	cmp di,60
	je EndCheckBulletHitZombie
	cmp [ZombieArray+di],0
	je BulletDidntHitZombie
	
	cmp cx,ZombieY
	jb BulletDidntHitZombie

	mov bx ,[word ptr ZombieArray+di+2]
	
	cmp ax, bx
	jb BulletDidntHitZombie
	
	add bx,30
	cmp ax ,bx
	ja BulletDidntHitZombie
	
	dec [byte ptr ZombieArray+di+1]
	mov [byte ptr BulletsArray+si],2
	jmp EndCheckBulletHitZombie
BulletDidntHitZombie:
	add di,4
	jmp CheckBulletHitZombieLoop
	
EndCheckBulletHitZombie:
	pop si
	pop cx
	pop bx
	pop ax
	pop di
	ret
endp CheckBulletZombieColision	
	
proc UnDrawAllZombies	
	push di
	push dx
	push ax
	push bx
	
	mov di,0
UnDrawingZombiesLoop:
	
	cmp di,60
	jne StartUnDrawingLoop
	jmp EndUnDrawingZombies
StartUnDrawingLoop:	
	push di
	
	cmp [byte ptr ZombieArray+di],1
	jne ZombieNotWalking2
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call UndrawZombie
ZombieNotWalking2:
	cmp [byte ptr ZombieArray+di],2
	jne DontUndrawZombie
	
	mov ax,0
	mov al,[MainLoopCnt]
	mov bx,200
	div bl
	cmp ah,0
	jne UndrawZombieANot1
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call UndrawZombie
	jmp DontUndrawZombie
UndrawZombieANot1:
	cmp ah,8
	jne UndrawZombieANot2
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call UndrawZombie
	jmp DontUndrawZombie
UndrawZombieANot2:
	cmp ah,16
	jne UndrawZombieANot3
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call UndrawZombie
	jmp DontUndrawZombie
UndrawZombieANot3:
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call UndrawZombie
	
	
DontUndrawZombie:
	pop di
	add di,4
	jmp UnDrawingZombiesLoop
	
EndUnDrawingZombies:
	pop bx
	pop ax
	pop dx
	pop di
	ret
endp UnDrawAllZombies
	
proc UnDrawAllBirds	
	push di
	push dx
	push ax
	push bx
	
	mov di,0
UnDrawingBirdsLoop:
	
	cmp di,20
	jne StartUnDrawingLoopBird
	jmp EndUnDrawingBirds
StartUnDrawingLoopBird:	
	push di
	
	cmp [byte ptr BirdArray+di],1
	jne DontUndrawBird
	mov ax,[word ptr BirdArray+di+2]
	mov [BirdCurrentX],ax
	call UndrawBird
	
	
DontUndrawBird:
	pop di
	add di,4
	jmp UnDrawingBirdsLoop
	
EndUnDrawingBirds:
	pop bx
	pop ax
	pop dx
	pop di
	ret
endp UnDrawAllBirds
	
proc UndrawBird
	push ax
	push bx
	push di
	push dx
	push cx

	
	mov ax,3200
	add ax,[BirdCurrentX]
	mov di,ax
	mov [matrix],offset BirdBackroundMatriza
	mov dx,30
	mov cx,30
	call putMatrixInBuffer
	
	pop cx
	pop dx
	pop di
	pop bx
	pop ax
	ret
endp UndrawBird		
	
proc UndrawZombie
	push ax
	push bx
	push di
	push dx
	push cx

	
	mov ax,41920
	add ax,[ZombieCurrentX]
	mov di,ax
	mov [matrix],offset ZombieBackroundMatriza
	mov dx,30
	mov cx,37
	call putMatrixInBuffer
	
	pop cx
	pop dx
	pop di
	pop bx
	pop ax
	ret
endp UndrawZombie	
	
proc DrawAllZombies	
	push di
	push dx
	push ax
	push bx
	
	mov di,0
DrawingZombiesLoop:
	
	cmp di,60
	jne StartDrawingLoop
	jmp EndDrawingZombies
StartDrawingLoop:	
	push di
	
	cmp [byte ptr ZombieArray+di],1
	jne ZombieNotWalking1
	
	mov dx,0
	mov ax,[word ptr ZombieArray+di+2]
	mov bx,8
	div bx
	cmp dx,0
	jne ZombieXNotDivdedBy8
	
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call DrawZombie3
	jmp ZombieNotMoving
	
ZombieXNotDivdedBy8:
	
	cmp dx,4
	jne ZombieXNotDivdedBy4
	
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call DrawZombie2
	jmp ZombieNotMoving
	
ZombieXNotDivdedBy4:
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call DrawZombie1
	
	jmp ZombieNotMoving
	
	
ZombieNotWalking1:
	cmp [byte ptr ZombieArray+di],2
	jne ZombieNotMoving
	
	mov ax,0
	mov al,[MainLoopCnt]
	cmp al,200
	jb ZombieANot3
	mov bx,200
	div bl
	cmp ah,10
	
	ja ZombieANot1
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call DrawZombieA1
	jmp ZombieNotMoving
ZombieANot1:
	cmp ah,20
	ja ZombieANot2
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call DrawZombieA2
	jmp ZombieNotMoving
ZombieANot2:
	cmp ah,30
	ja ZombieANot3
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call DrawZombieA3
	jmp ZombieNotMoving
ZombieANot3:
	mov ax,[word ptr ZombieArray+di+2]
	mov [ZombieCurrentX],ax
	call DrawZombieA4
	
	
ZombieNotMoving:
	pop di
	add di,4
	jmp DrawingZombiesLoop
	
EndDrawingZombies:
	pop bx
	pop ax
	pop dx
	pop di
	ret
endp DrawAllZombies	

proc DrawAllBird	
	push di
	push dx
	push ax
	push bx
	
	mov di,0
DrawingBirdsLoop:
	
	cmp di,20
	jne StartDrawingLoopBirds
	jmp EndDrawingBirds
StartDrawingLoopBirds:	
	push di
	
	cmp [byte ptr BirdArray+di],1
	jne BirdNotMoving
	
	mov dx,0
	mov ax,[word ptr BirdArray+di+2]
	mov bx,8
	div bx
	cmp dx,0
	jne BirdXNotDivdedBy8
	
	mov ax,[word ptr BirdArray+di+2]
	mov [BirdCurrentX],ax
	call DrawBird3
	jmp BirdNotMoving
	
BirdXNotDivdedBy8:
	
	cmp dx,4
	jne BirdXNotDivdedBy4
	
	mov ax,[word ptr BirdArray+di+2]
	mov [BirdCurrentX],ax
	call DrawBird2
	jmp BirdNotMoving
	
BirdXNotDivdedBy4:
	mov ax,[word ptr BirdArray+di+2]
	mov [BirdCurrentX],ax
	call DrawBird1
	

	
	
BirdNotMoving:
	pop di
	add di,4
	jmp DrawingBirdsLoop
	
EndDrawingBirds:
	pop bx
	pop ax
	pop dx
	pop di
	ret
endp DrawAllBird	



proc DrawBird1
	push dx
	push bx
	
	mov dx, offset Bird1Name
	mov bx,[BirdCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],BirdY
	mov [BmpWidth], 30
	mov [BmpHeight] ,30
	call OpenShowBmp
	
	
	pop bx
	pop dx
	ret
endp DrawBird1

proc DrawBird2
	push dx
	push bx
	
	mov dx, offset Bird2Name
	mov bx,[BirdCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],BirdY
	mov [BmpWidth], 30
	mov [BmpHeight] ,30
	call OpenShowBmp
	
	
	pop bx
	pop dx
	ret
endp DrawBird2

proc DrawBird3
	push dx
	push bx
	
	mov dx, offset Bird3Name
	mov bx,[BirdCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],BirdY
	mov [BmpWidth], 30
	mov [BmpHeight] ,30
	call OpenShowBmp
	
	
	pop bx
	pop dx
	ret
endp DrawBird3

proc DrawZombie3
	push dx
	push bx
	
	mov dx, offset Zombie3Name
	mov bx,[ZombieCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],ZombieY
	mov [BmpWidth], 30
	mov [BmpHeight] ,40
	call OpenShowBmp
	
	
	pop bx
	pop dx
	ret
endp DrawZombie3


proc DrawZombie2
	push dx
	push bx
	
	mov dx, offset Zombie2Name
	mov bx,[ZombieCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],ZombieY
	mov [BmpWidth], 30
	mov [BmpHeight] ,40
	call OpenShowBmp
	
	
	pop bx
	pop dx
	ret
endp DrawZombie2


proc DrawZombie1
	push dx
	push bx
	
	mov dx, offset Zombie1Name
	mov bx,[ZombieCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],ZombieY
	mov [BmpWidth], 30
	mov [BmpHeight] ,40
	call OpenShowBmp
	
	
	pop bx
	pop dx
	ret
endp DrawZombie1

proc DrawZombieA1
	push dx
	push bx
	
	mov dx, offset ZombieA1Name
	mov bx,[ZombieCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],ZombieY
	mov [BmpWidth], 30
	mov [BmpHeight] ,40
	call OpenShowBmp
	
	
	pop bx
	pop dx

	ret
endp DrawZombieA1

proc DrawZombieA2
	push dx
	push bx
	
	mov dx, offset ZombieA2Name
	mov bx,[ZombieCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],ZombieY
	mov [BmpWidth], 30
	mov [BmpHeight] ,40
	call OpenShowBmp
	
	
	pop bx
	pop dx

	ret
endp DrawZombieA2

proc DrawZombieA3
	push dx
	push bx
	
	mov dx, offset ZombieA3Name
	mov bx,[ZombieCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],ZombieY
	mov [BmpWidth], 30
	mov [BmpHeight] ,40
	call OpenShowBmp
	
	
	pop bx
	pop dx

	ret
endp DrawZombieA3

proc DrawZombieA4
	push dx
	push bx
	
	mov dx, offset ZombieA4Name
	mov bx,[ZombieCurrentX]
	mov [BmpLeft],bx
	mov [BmpTop],ZombieY
	mov [BmpWidth], 30
	mov [BmpHeight] ,40
	call OpenShowBmp
	
	
	pop bx
	pop dx

	ret
endp DrawZombieA4

proc CheckBirdBounderies	
	push di

	mov di,0
BirdBounderiesLoop:
	cmp di,20
	je EndBirdBounderies
	
	cmp [byte ptr BirdArray+di],1
	jne BirdStillFlying
	cmp [word ptr BirdArray+di+2],49
	jae BirdStillFlying
	mov [byte ptr BirdArray+di],0
	dec [TowerHealth]
BirdStillFlying:
	add di,4
	jmp BirdBounderiesLoop
EndBirdBounderies:
	pop di
	ret
endp CheckBirdBounderies
	
proc CheckZombieBounderies	
	push di

	mov di,0
ZombieBounderiesLoop:
	cmp di,60
	je EndZombieBounderies
	
	cmp [byte ptr ZombieArray+di],1
	jne ZombieStillWalking
	cmp [word ptr ZombieArray+di+2],49
	jae ZombieStillWalking
	mov [byte ptr ZombieArray+di],2
ZombieStillWalking:
	add di,4
	jmp ZombieBounderiesLoop
EndZombieBounderies:
	pop di
	ret
endp CheckZombieBounderies

proc MoveZombies
	push di
	push bx
	push ax
	push dx
	
	;this part checks if the maincnt can be div by 4
	mov ax,0
	mov al,[MainLoopCnt]
	mov bx,8
	div bl
	cmp ah,0
	jne EndMoveZombies
	
	mov di,0
MoveZombiesLoop:
	cmp di,60
	je EndMoveZombies

	cmp [byte ptr ZombieArray+di],1
	jne ZombieDidntMove
	sub [word ptr ZombieArray+di+2],2	
	
ZombieDidntMove:
	add di,4

	jmp MoveZombiesLoop
	
	
EndMoveZombies:
	pop dx
	pop ax
	pop bx
	pop di
	ret
endp MoveZombies

proc MoveBirds
	push di
	push bx
	push ax
	push dx
	
	;this part checks if the maincnt can be div by 4
	mov ax,0
	mov al,[MainLoopCnt]
	mov bx,4
	div bl
	cmp ah,0
	jne EndMoveBirds
	
	mov di,0
MoveBirdsLoop:
	cmp di,20
	je EndMoveBirds

	cmp [byte ptr BirdArray+di],1
	jne BirdDidntMove
	sub [word ptr BirdArray+di+2],2	
	
BirdDidntMove:
	add di,4

	jmp MoveBirdsLoop
	
	
EndMoveBirds:
	pop dx
	pop ax
	pop bx
	pop di
	ret
endp MoveBirds		
	
proc CreateZombie	
	push di
	push bx
	push ax
	push si
	
	mov ax,0
	mov al,[MainLoopCnt]
	mov bl,200
	mov bh,0
	div bl
	cmp ah,0
	jne NoZombieCrated
	
	
	mov di ,0
	mov al,0
CheckZombie:   
	
	cmp di,60
	je NoZombieCrated
	
	cmp [byte ptr ZombieArray + di],0
	je RandomizeNumToCrateZombie
	

	add di,4

	jmp CheckZombie
	
RandomizeNumToCrateZombie:
	mov bl,0
	mov bh,99
	call RandomByCs
	mov ah ,0
	mov si,ax
	mov al,[byte ptr ZombiePrecentArry+si]
	cmp al,1
	jne NoZombieCrated
	
	mov [byte ptr ZombieArray + di],1
	mov [word ptr ZombieArray + di+2],ZombieStartingX
	
NoZombieCrated:	
	pop si
	pop ax
	pop bx
	pop di
	ret
endp CreateZombie	

proc CreateBird	
	push di
	push bx
	push ax
	push si
	
	mov ax,0
	mov al,[MainLoopCnt]
	mov bl,100
	mov bh,0
	div bl
	cmp ah,0
	jne NoBirdCrated
	
	
	mov di ,0
	mov al,0
CheckBird:   
	
	cmp di,20
	je NoBirdCrated
	
	cmp [byte ptr BirdArray + di],0
	je RandomizeNumToCrateBird
	

	add di,4

	jmp CheckBird
	
RandomizeNumToCrateBird:
	mov bl,0
	mov bh,99
	call RandomByCs
	mov ah ,0
	mov si,ax
	mov al,[byte ptr BirdPrecentArry+si]
	cmp al,1
	jne NoBirdCrated
	
	mov [byte ptr BirdArray + di],1
	mov [word ptr BirdArray + di+2],BirdStartingX
	
NoBirdCrated:	
	pop si
	pop ax
	pop bx
	pop di
	ret
endp CreateBird	

proc CheckBulletBoundaries
	push di


	mov di,0
BounderiesLoop:

	cmp di,30
	je EndBounderiesLoop
	
	cmp [word ptr BulletsArray+di+4],165
	jb IFNotYBounderies
	mov [word ptr BulletsArray+di],2
	mov [word ptr BulletsArray+di+4],57
	
IFNotYBounderies:

	cmp [word ptr BulletsArray+di+2],320
	jb IFNotXBounderies
	mov [word ptr BulletsArray+di],2
	mov [word ptr BulletsArray+di+2],34

IFNotXBounderies:



	add di,6
	jmp BounderiesLoop

EndBounderiesLoop:
	pop	di 
	ret
endp CheckBulletBoundaries
	
proc MoveBullets	
	push di
	push ax
	push bx
	push dx
	
	mov di ,0
	
MovingBulletsLoop:	

	cmp di,30
	jne MoveTheBullets
	jmp EndMovingBullets
	
MoveTheBullets:	
	cmp [byte ptr BulletsArray+di],1
	je CheckBulletAngle
	jmp REturnTo_MBL
	
CheckBulletAngle:

	mov ax ,0
	mov al,[MainLoopCnt]

	mov dl,[byte ptr BulletsArray+di+1]
	cmp dl,7
	jne BulletAngleNot_7
	
	inc [word ptr BulletsArray + di+2]
	inc [word ptr BulletsArray + di+2]

	jmp REturnTo_MBL
	
BulletAngleNot_7:
	
	
	cmp dl,6
	jne BulletAngleNot_6
	inc [word ptr BulletsArray + di+2]
	inc [word ptr BulletsArray + di+2]
	mov bl,2
	div bl
	cmp ah,0
	jne IfYShouldentChange1
	
	inc [word ptr BulletsArray + di+4]
	inc [word ptr BulletsArray + di+4]
IfYShouldentChange1:
	jmp REturnTo_MBL
	
BulletAngleNot_6:

	
	cmp dl,5
	jne BulletAngleNot_5
	inc [word ptr BulletsArray + di+2]
	inc [word ptr BulletsArray + di+4]
	mov bl,2
	div bl
	cmp ah,0
	jne IfxShouldentChange1
	inc [word ptr BulletsArray + di+2]
IfxShouldentChange1:	
	
	jmp REturnTo_MBL
	
BulletAngleNot_5:

	
	cmp dl,4
	jne BulletAngleNot_4
	inc [word ptr BulletsArray + di+2]
	inc [word ptr BulletsArray + di+4]
	mov bl,5
	div bl
	cmp ah,0
	jne IfxShouldentChange2
	inc [word ptr BulletsArray + di+2]
IfxShouldentChange2:	
	
	jmp REturnTo_MBL
	
BulletAngleNot_4:

	
	cmp dl,3
	jne BulletAngleNot_3
	inc [word ptr BulletsArray + di+2]
	inc [word ptr BulletsArray + di+4]
	mov bl,5
	div bl
	cmp ah,0
	jne IfyShouldentChange2
	inc [word ptr BulletsArray + di+4]
IfyShouldentChange2:	
	
	jmp REturnTo_MBL
	
BulletAngleNot_3:

	
	cmp dl,2
	jne BulletAngleNot_2
	inc [word ptr BulletsArray + di+2]
	inc [word ptr BulletsArray + di+4]
	mov bl,2
	div bl
	cmp ah,0
	jne IfyShouldentChange3
	inc [word ptr BulletsArray + di+4]
IfyShouldentChange3:	
	
	
	jmp REturnTo_MBL
BulletAngleNot_2:

	cmp dl,1
	jne BulletAngleNot_1
	inc [word ptr BulletsArray + di+2]
	inc [word ptr BulletsArray + di+4]
	inc [word ptr BulletsArray + di+4]
	jmp REturnTo_MBL
BulletAngleNot_1:

	inc [word ptr BulletsArray + di+4]
	inc [word ptr BulletsArray + di+4]
	
	
	

REturnTo_MBL:
	add di,6
	
	jmp MovingBulletsLoop
	
EndMovingBullets:

	pop dx
	pop bx
	pop ax
	pop di
	ret
endp MoveBullets


proc DrawAllBullets
	push di
	push ax
	
	mov di,0
	
DrawingBulletsLoop:
	
	cmp di,30
	je EndBulletsDarwing
	cmp [byte ptr BulletsArray+di],1 
	jne ReturnTo_DBL

	mov ax,[word ptr BulletsArray+di+2]
	mov [CurrentBulletXDraw], ax
	mov ax,[word ptr BulletsArray+di+4]
	mov[CurrentBulletYDraw],ax
	call DrawBullet
ReturnTo_DBL:
	add di,6
	jmp DrawingBulletsLoop
	
EndBulletsDarwing:


	pop ax
	pop di
	ret
endp DrawAllBullets


proc UnDrawAllBullets
	push di
	push ax
	
	mov di,0
	
UnDrawingBulletsLoop:
	
	cmp di,30
	je EndBulletsUnDarwing
	cmp [byte ptr BulletsArray+di],1 
	jne ReturnTo_UDBL

	mov ax,[word ptr BulletsArray+di+2]
	mov [CurrentBulletXUnDraw], ax
	mov ax,[word ptr BulletsArray+di+4]
	mov[CurrentBulletYUnDraw],ax
	call UnDrawBullet
ReturnTo_UDBL:
	add di,6
	jmp UnDrawingBulletsLoop
	
EndBulletsUnDarwing:


	pop ax
	pop di
	ret
endp UnDrawAllBullets


proc DrawBullet ;

	push ax
	push bx
	push di
	push dx
	push cx

	
	mov ax,[CurrentBulletYDraw]
	mov bx,320
	mul bx 
	add ax,[CurrentBulletXDraw]
	mov di,ax
	mov [matrix],offset BulletMatriza
	mov dx,2
	mov cx,2
	call putMatrixInBuffer
	
	pop cx
	pop dx
	pop di
	pop bx
	pop ax

	ret
endp DrawBullet

proc UnDrawBullet ;
	
	push ax
	push bx
	push di
	push dx
	push cx

	
	mov ax,[CurrentBulletYUnDraw]
	mov bx,320
	mul bx 
	add ax,[CurrentBulletXUnDraw]
	mov di,ax
	mov [matrix],offset BulletBackroundMatriza
	mov dx,2
	mov cx,2
	call putMatrixInBuffer
	
	pop cx
	pop dx
	pop di
	pop bx
	pop ax


	ret
endp UnDrawBullet

	
proc BulletShot	; checks when the bullet is shot which bullet it is then sets the shooting angle of the bullet

	push cx
	push ax
	push di
	
	
	
	mov cx ,0  ;cnt
	mov di ,0
CheckBullet:   ;loop to check which bullet to shoot and if the Magazine is full and draws the state of the magazine
	
	inc cx

	cmp [byte ptr BulletsArray + di],0
	je IfBulletShot
	

	add di,6

	cmp cx,6
	je JmpToEmptyMagazine
	jmp CheckBullet


JmpToEmptyMagazine:
	jmp EmptyMagazine



IfBulletShot: 	;put in the bullet that is shot 1 and its angle shot
	mov [byte ptr BulletsArray + di],1
	mov al,[ShootingAngle]
	mov [byte ptr BulletsArray + di+1],al
	
	cmp al,7
	jne ShootingAngleNot_7
	mov [word ptr BulletsArray + di+2],Bullet7StaritngX
	mov [word ptr BulletsArray + di+4],Bullet7Staritngy
	jmp MagazineDrawingCheck
	
ShootingAngleNot_7:
	
	
	cmp al,6
	jne ShootingAngleNot_6
	mov [word ptr BulletsArray + di+2],Bullet6StaritngX
	mov [word ptr BulletsArray + di+4],Bullet6Staritngy
	jmp MagazineDrawingCheck
	
ShootingAngleNot_6:

	
	cmp al,5
	jne ShootingAngleNot_5
	mov [word ptr BulletsArray + di+2],Bullet5StaritngX
	mov [word ptr BulletsArray + di+4],Bullet5Staritngy
	jmp MagazineDrawingCheck
	
ShootingAngleNot_5:

	cmp al,4
	jne ShootingAngleNot_4
	mov [word ptr BulletsArray + di+2],Bullet4StaritngX
	mov [word ptr BulletsArray + di+4],Bullet4Staritngy
	jmp MagazineDrawingCheck
	
ShootingAngleNot_4:

	cmp al,3
	jne ShootingAngleNot_3
	mov [word ptr BulletsArray + di+2],Bullet3StaritngX
	mov [word ptr BulletsArray + di+4],Bullet3Staritngy
	jmp MagazineDrawingCheck
	
ShootingAngleNot_3:

	cmp al,2
	jne ShootingAngleNot_2
	mov [word ptr BulletsArray + di+2],Bullet2StaritngX
	mov [word ptr BulletsArray + di+4],Bullet2Staritngy
	jmp MagazineDrawingCheck
ShootingAngleNot_2:

	cmp al,1
	jne ShootingAngleNot_1
	mov [word ptr BulletsArray + di+2],Bullet1StaritngX
	mov [word ptr BulletsArray + di+4],Bullet1Staritngy
	jmp MagazineDrawingCheck
ShootingAngleNot_1:

	mov [word ptr BulletsArray + di+2],Bullet0StaritngX
	mov [word ptr BulletsArray + di+4],Bullet0Staritngy

MagazineDrawingCheck:
	
	cmp cx,1
	jne BulletsFiredNot_1
	call DrawMag2
	jmp EmptyMagazine

BulletsFiredNot_1:

	cmp cx,2
	jne BulletsFiredNot_2
	call DrawMag3
	jmp EmptyMagazine

BulletsFiredNot_2:
	
	cmp cx,3
	jne BulletsFiredNot_3
	call DrawMag4
	jmp EmptyMagazine
	
BulletsFiredNot_3:

	cmp cx,4
	jne BulletsFiredNot_4
	call DrawMag5
	jmp EmptyMagazine
	
BulletsFiredNot_4:

	call DrawMag6
	
	
	
	
EmptyMagazine:




	pop di
	pop ax
	pop cx
	
	ret	
endp BulletShot
	
	
proc StartReLoad
	push di
	
	
	
	mov di,0

EmptyTheMag:

	cmp di,30
	je FinishEmptyTheMag
	cmp [byte ptr BulletsArray + di],0
	jne DontEmptyTheBullet
	mov [byte ptr BulletsArray + di],2
	
DontEmptyTheBullet:	
	add di,6
	jmp EmptyTheMag
FinishEmptyTheMag:
	
	call DrawMag6
	mov [ReloadCnt],0
	mov [ReloadCheck],1
	
	pop di	
	ret
endp StartReLoad		
	
proc ReLoad
	push di

	mov di,0

ReLoadBullet:

	cmp di,30
	je FinishReLoad
	mov [byte ptr BulletsArray + di],0

	add di,6

	jmp ReLoadBullet
FinishReLoad:
	
	call DrawMag1
	mov [ReloadCheck],0
	
	pop di	
	
	ret
endp ReLoad	
	
proc DrawEndScreen

	mov dx, offset DeathScreenName
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpWidth], 320
	mov [BmpHeight] ,200
	call OpenShowBmp
	ret
endp DrawEndScreen
	
proc DrawStartScreen

	mov dx, offset StartScreenName
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpWidth], 320
	mov [BmpHeight] ,200
	call OpenShowBmp
	call BuffToScreen
	ret
endp DrawStartScreen	
	


proc DrawMag1
	
	mov dx, offset Mag1Name
	mov [BmpLeft],0
	mov [BmpTop],170
	mov [BmpWidth], 114
	mov [BmpHeight] ,30
	call OpenShowBmp
	ret

endp DrawMag1

proc DrawMag2
	
	mov dx, offset Mag2Name
	mov [BmpLeft],0
	mov [BmpTop],170
	mov [BmpWidth], 114
	mov [BmpHeight] ,30
	call OpenShowBmp
	ret

endp DrawMag2


proc DrawMag3
	
	mov dx, offset Mag3Name
	mov [BmpLeft],0
	mov [BmpTop],170
	mov [BmpWidth], 114
	mov [BmpHeight] ,30
	call OpenShowBmp
	ret

endp DrawMag3

proc DrawMag4
	
	mov dx, offset Mag4Name
	mov [BmpLeft],0
	mov [BmpTop],170
	mov [BmpWidth], 114
	mov [BmpHeight] ,30
	call OpenShowBmp
	ret

endp DrawMag4

proc DrawMag5
	
	mov dx, offset Mag5Name
	mov [BmpLeft],0
	mov [BmpTop],170
	mov [BmpWidth], 114
	mov [BmpHeight] ,30
	call OpenShowBmp
	ret

endp DrawMag5

proc DrawMag6
	
	mov dx, offset Mag6Name
	mov [BmpLeft],0
	mov [BmpTop],170
	mov [BmpWidth], 114
	mov [BmpHeight] ,30
	call OpenShowBmp
	ret

endp DrawMag6

proc DrawBackround


	mov dx, offset BackroundName
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpWidth], 320
	mov [BmpHeight] ,200
	call OpenShowBmp
	ret
endp DrawBackround	
	
	
proc DrawPlayer
	push ax
	
	mov al ,[ShootingAngle]
	add al ,'0'
	mov [PlayerName+6],al

	mov dx, offset PlayerName
	mov [BmpLeft],28
	mov [BmpTop],10
	mov [BmpWidth], 70
	mov [BmpHeight] ,40
	call OpenShowBmp
	
	
	pop ax
	ret
endp DrawPlayer

 

proc UnDrawPlayer
	push ax
	push bx
	push di
	push dx
	push cx

	
	
	mov di,8990
	mov [matrix],offset PlayerBackroundMatriza
	mov dx,30
	mov cx,15
	call putMatrixInBuffer
	
	pop cx
	pop dx
	pop di
	pop bx
	pop ax
	ret


endp UnDrawPlayer





	
proc CheckAndReadKey
	  mov ah,1
	  int 16h
	  jz @@setC
	   
	  mov ah ,0
	  int 16h
	  clc
	  jmp @@ret
@@setC:
	  stc
@@ret:
	  ret
endp CheckAndReadKey
	
	
	
	
proc OpenShowBmp  
	mov [ErrorFile],0
	 
	call OpenBmpFile
	cmp [ErrorFile],1
	je @@ExitProc
	
	call ReadBmpHeader
	
	call ReadBmpPalette
	
	call CopyBmpPalette
	
	call ShowBMP
	
	 
	call CloseBmpFile

@@ExitProc:
	ret
endp OpenShowBmp
 
 

 
	
; input dx filename to open
proc OpenBmpFile	 near						 
	mov ah, 3Dh
	xor al, al
	int 21h
	jc @@ErrorAtOpen
	mov [FileHandle], ax
	jmp @@ExitProc
	
@@ErrorAtOpen:
	mov [ErrorFile],1
@@ExitProc:	
	ret
endp OpenBmpFile
 
 
 



proc CloseBmpFile  near
	mov ah,3Eh
	mov bx, [FileHandle]
	int 21h
	ret
endp CloseBmpFile




; Read 54 bytes the Header
proc ReadBmpHeader	 near					
	push cx
	push dx
	
	mov ah,3fh
	mov bx, [FileHandle]
	mov cx,54
	mov dx,offset Header
	int 21h
	
	pop dx
	pop cx
	ret
endp ReadBmpHeader



proc ReadBmpPalette near ; Read BMP file color palette, 256 colors * 4 bytes (400h)
						 ; 4 bytes for each color BGR + null)			
	push cx
	push dx
	
	mov ah,3fh
	mov cx,400h
	mov dx,offset Palette
	int 21h
	
	pop dx
	pop cx
	
	ret
endp ReadBmpPalette


; Will move out to screen memory the colors
; video ports are 3C8h for number of first color
; and 3C9h for all rest
proc CopyBmpPalette	 near						
										
	push cx
	push dx
	
	mov si,offset Palette
	mov cx,256
	mov dx,3C8h
	mov al,0  ; black first							
	out dx,al ;3C8h
	inc dx	  ;3C9h
CopyNextColor:
	mov al,[si+2] 		; Red				
	shr al,2 			; divide by 4 Max (cos max is 63 and we have here max 255 ) (loosing color resolution).				
	out dx,al 						
	mov al,[si+1] 		; Green.				
	shr al,2            
	out dx,al 							
	mov al,[si] 		; Blue.				
	shr al,2            
	out dx,al 							
	add si,4 			; Point to next color.  (4 bytes for each color BGR + null)				
								
	loop CopyNextColor
	
	pop dx
	pop cx
	
	ret
endp CopyBmpPalette


 


 
   
proc  SetGraphic near
	push ax
	mov ax,13h   ; 320 X 200 
				 ;Mode 13h is an IBM VGA BIOS mode. It is the specific standard 256-color mode 
	int 10h
	pop ax
	ret
endp 	SetGraphic

 

 
 
proc ShowBMP  near
; BMP graphics are saved upside-down.
; Read the graphic line by line (BmpHeight lines in VGA format),
; displaying the lines from bottom to top.
	push cx
	push es
	
	
	mov ax, seg buffer
	mov es, ax
	
 
	mov ax,[BmpWidth] ; row size must dived by 4 so if it less we must calculate the extra padding bytes
	mov bp, 0
	and ax, 3
	jz @@row_ok
	mov bp,4
	sub bp,ax
	
	
@@row_ok:	
	mov cx,[BmpHeight]
    dec cx
	add cx,[BmpTop] ; add the Y on entire screen
	; next 5 lines  di will be  = cx*320 + dx , point to the correct screen line
	mov di,cx
	shl cx,6
	shl di,8
	add di,cx
	add di,[BmpLeft]
	cld ; Clear direction flag, for movsb forward
	; rep movsb  = mov [es:di++/--], [ds:si ++/--]
	mov cx, [BmpHeight]
@@NextLine:
	push cx
 
	; small Read one line
	mov ah,3fh
	mov cx,[BmpWidth]  
	add cx,bp  ; extra  bytes to each row must be divided by 4
	mov dx,offset ScrLine
	int 21h
	; Copy one line into video memory es:di
	
	mov cx,[BmpWidth]  
	mov si,offset ScrLine
	
nextPixle:
    cmp [byte ptr ds:si],0D5h
    jz invisible
    movsb
loop nextPixle
    jmp @@finish 
invisible:
    inc si
    inc di
loop nextPixle
@@finish:	
	
	
	push ax
	
	
	
	pop ax
	
	sub di,[BmpWidth]            ; return to left bmp
	sub di,SCREEN_WIDTH  ; jump one screen line up
	
	;push ax
	;ov ah,1
	;nt 21h
	;op ax
	
	pop cx
	loop @@NextLine
	
	pop es
	pop cx
	ret
endp ShowBMP


 
proc CopyBmpToImage
	push es
	push cx
	push si
	push di
	
	mov ax, seg buffer
	mov es, ax
	
	push ds
	push es
	pop ds
	pop es
	
	cld
	mov di, offset image
	mov si,320*60
	
	mov cx,320*10
	rep movsb
	
	push ds
	push es
	pop ds
	pop es
	
	pop di
	pop si
	pop cx
	pop es
	ret
endp  CopyBmpToImage

 
proc moveImageToScreen near
	push es
	push ax
	push cx
	push si
	push di
	cld
	
	mov ax, seg buffer
	mov es, ax
	
	mov si, offset image
	mov cx, 320 * 10
	mov di,3200
	rep movsb
	
	pop di
	pop si
	pop cx
	pop ax
	pop es
	
	ret
endp moveImageToScreen
 

	
proc GameDelay
	
	call _100MiliSecDelay
	call _100MiliSecDelay
	
	
	ret
endp GameDelay	
	

proc _100MiliSecDelay
	push cx
	
	mov cx ,500 
@@Self1:
	
	push cx
	mov cx,600 

@@Self2:	
	loop @@Self2
	
	pop cx
	loop @@Self1
	
	pop cx
	ret
endp _100MiliSecDelay	


; in dx how many cols 
; in cx how many rows
; in matrix - the bytes
; in di start byte in screen (0 64000 -1)

proc putMatrixInBuffer
    push es
    push ax
    push si

    mov ax,seg buffer
    mov es, ax
    cld

    push dx
    mov ax,cx
    mul dx
    mov bp,ax
    pop dx


    mov si,[matrix]

NextRow:
     push cx

    mov cx, dx
    rep movsb ; Copy line to the screen
@@finish:
    sub di,dx
    add di, 320


    pop cx
    loop NextRow


endProc:

    pop si
    pop ax
    pop es
    ret
endp putMatrixInBuffer

proc BuffToScreen
    push ds
    mov ax,seg buffer
    mov ds,ax
    mov ax,0A000h
    mov es,ax
    mov cx,200*320
    shr cx,1
    xor si,si
    xor di,di
    rep movsw
    pop ds
endp BuffToScreen
	
; Description  : get RND between any bl and bh includs (max 0 -255)
; Input        : 1. Bl = min (from 0) , BH , Max (till 255)
; 			     2. RndCurrentPos a  word variable,   help to get good rnd number
; 				 	Declre it at DATASEG :  RndCurrentPos dw ,0
;				 3. EndOfCsLbl: is label at the end of the program one line above END start		
; Output:        Al - rnd num from bl to bh  (example 50 - 150)
; More Info:
; 	Bl must be less than Bh 
; 	in order to get good random value again and agin the Code segment size should be 
; 	at least the number of times the procedure called at the same second ... 
; 	for example - if you call to this proc 50 times at the same second  - 
; 	Make sure the cs size is 50 bytes or more 
; 	(if not, make it to be more) 	
proc RandomByCs
    push es
	push si
	push di
	push bx
	
	mov ax, 40h
	mov	es, ax
	
	sub bh,bl  ; we will make rnd number between 0 to the delta between bl and bh
			   ; Now bh holds only the delta
	cmp bh,0
	jz @@ExitP
 
	mov di, [word RndCurrentPos]
	call MakeMask ; will put in si the right mask according the delta (bh) (example for 28 will put 31)
	
RandLoop: ;  generate random number 
	mov ax, [es:06ch] ; read timer counter
	mov ah, [byte cs:di] ; read one byte from memory (from semi random byte at cs)
	xor al, ah ; xor memory and counter
	
	; Now inc di in order to get a different number next time
	inc di
	cmp di,(EndOfCsLbl - start - 1)
	jb @@Continue
	mov di, offset start
@@Continue:
	mov [word RndCurrentPos], di
	
	and ax, si ; filter result between 0 and si (the nask)
	cmp al,bh    ;do again if  above the delta
	ja RandLoop
	
	add al,bl  ; add the lower limit to the rnd num
		 
@@ExitP:
	pop bx
	pop di
	pop si
	pop es
	ret
endp RandomByCs
	
Proc MakeMask    
    push bx

	mov si,1
    
@@again:
	shr bh,1
	cmp bh,0
	jz @@EndProc
	
	shl si,1 ; add 1 to si at right
	inc si
	
	jmp @@again
	
@@EndProc:
    pop bx
	ret
endp  MakeMask	

	
	
	
	
EndOfCsLbl:	
END start


