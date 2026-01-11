INCLUDE Irvine32.inc
INCLUDELIB winmm.lib 

mciSendStringA PROTO :DWORD, :DWORD, :DWORD, :DWORD

.MODEL large
.STACK 100h
.data
SND_FILENAME EQU 20000h
passengerSoundOpen BYTE "open passenger.mp3 type mpegvideo alias passenger",0
passengerSoundPlay BYTE "play passenger",0
passengerSoundClose BYTE "close passenger",0
crashOpen BYTE "open crash.mp3 type mpegvideo alias crash", 0
crashPlay BYTE "play crash", 0
crashClose BYTE "close crash", 0
pickupOpen BYTE "open pickup.mp3 type mpegvideo alias pickup", 0
pickupPlay BYTE "play pickup", 0
pickupClose BYTE "close pickup", 0
collidingOpen BYTE "open colliding.mp3 type mpegvideo alias colliding", 0
collidingPlay BYTE "play colliding", 0
bellOpen BYTE "open bell.mp3 type mpegvideo alias bell", 0
bellPlay BYTE "play bell", 0
bellClose BYTE "close bell", 0
board Byte 3600 dup(-1)
temp1 DWORD ?
temp2 DWORD ?
randcol DWORD ?
randrow DWORD ?
temp3 DWORD ?
cary Byte 30d
carx Byte 5d
score SDWORD 0d
NPCrand DWORD 'W', 'A', 'S', 'D' ;for random movement of the NPC cars
tempchar DWORD ?
tempx BYTE ?
tempy BYTE ?
temp4 DWORD ?
temp5 BYTE ?
temp6 BYTE ?
temp7 BYTE ?
temp8 BYTE ?
temp9 BYTE ?
temp10 BYTE ?
temp11 BYTE ?
temp12 BYTE ?
sum DWORD 0d
passbool BYTE 0d
greenx BYTE 0d
greeny BYTE 0d
opendiff BYTE 0d ; bool to check if difficulty tab has been opened for randomization of difficulty
currentdiff DWORD 0d ; to keep a track of current difficulty pre game when selecting difficulty 0 = yellow 1 = red
currentmode DWORD 0d ; 0 = time 1 = endless 2 = career
prompt1 BYTE "Press 1 to Start a New Game", 0
prompt2 BYTE "Press 2 to Set Difficulty", 0
prompt3 BYTE "Press 3 to Display Leaderboard", 0
prompt9 BYTE "Press 4 to change mode", 0
prompt4 BYTE "Press D to change difficulty", 0
prompt10 BYTE "Press D to change mode", 0
prompt5 BYTE "EASY ->", 0
prompt11 BYTE "TIME MODE ->", 0
prompt6 BYTE "HARD ->", 0
prompt12 BYTE "ENDLESS MODE ->", 0
promptclear BYTE "              ", 0
prompt7 BYTE "Score: ", 0
prompt13 BYTE "Time: ", 0
prompt14 BYTE "Final Score: ", 0
redcardelay DWORD 400d
yellowcardelay DWORD 500d
passdropped DWORD 0d ; to increase speed on 2 pass drops
prompt8 BYTE "Press P TO RESUME", 0
promptclear2 BYTE "                         ", 0
time SDWORD 120d
promptend BYTE "GAME ENDED!", 0
prompt15 BYTE "Press 5 to choose Career Mode", 0
prompt16 BYTE "Press 6 to view instructions", 0
prompt17 BYTE "Press arrow keys to move", 0
prompt18 BYTE "Hitting obstacles leads to score deduction", 0
prompt19 BYTE "Pick and drop passengers to earn score", 0
prompt20 BYTE "NPC cars move at random, avoid them", 0
.code
main PROC
	INVOKE mciSendStringA, ADDR collidingOpen, 0, 0, 0
	INVOKE mciSendStringA, ADDR collidingPlay, 0, 0, 0
	pregame:
		cmp opendiff, 0d
		JE randdiff
		Jmp skipranddiff
		randdiff:
			call Randomize
			mov eax, 2d
			call randomrange
			mov currentdiff, eax
		skipranddiff:
			call ClrScr
			mov dl, 45d
			mov dh, 5d
			call Gotoxy
			mov eax, white + (black * 16)
			call SetTextColor
			mov edx, OFFSET prompt1
			call WriteString
			mov dl, 45d
			mov dh, 7d
			call Gotoxy
			mov eax, white + (black * 16)
			call SetTextColor
			mov edx, OFFSET prompt2
			call WriteString
			mov dl, 45d
			mov dh, 9d
			call Gotoxy
			mov eax, white + (black * 16)
			call SetTextColor
			mov edx, OFFSET prompt3
			call WriteString
			mov dl, 45d
			mov dh, 11d
			call Gotoxy
			mov eax, white + (black * 16)
			call SetTextColor
			mov edx, OFFSET prompt9
			call WriteString
			mov dl, 45d
			mov dh, 13d
			call Gotoxy
			mov eax, white + (black * 16)
			call SetTextColor
			mov edx, OFFSET prompt15
			call WriteString
			mov dl, 45d
			mov dh, 15d
			call Gotoxy
			mov eax, white + (black * 16)
			call SetTextColor
			mov edx, OFFSET prompt16
			call WriteString
			mov eax, 0d
			call readChar
			cmp al, '1'
			JE Start
			cmp al, '2'
			JE setdiff
			cmp al, '3'
	;		JE displayleaderboard
			cmp al, '4'
			JE setmode
			cmp al, '5'
			JE setcareermode
			cmp al, '6'
			JE viewinstructions
			Jmp pregame
			viewinstructions:
				call ClrScr
				mov dl, 45d
				mov dh, 9d
				call Gotoxy
				mov eax, white + (black * 16)
				call SetTextColor
				mov edx, OFFSET prompt17
				call WriteString
				mov dl, 45d
				mov dh, 11d
				call Gotoxy
				mov eax, white + (black * 16)
				call SetTextColor
				mov edx, OFFSET prompt18
				call WriteString
				mov dl, 45d
				mov dh, 13d
				call Gotoxy
				mov eax, white + (black * 16)
				call SetTextColor
				mov edx, OFFSET prompt19
				call WriteString
				mov dl, 45d
				mov dh, 15d
				call Gotoxy
				mov eax, white + (black * 16)
				call SetTextColor
				mov edx, OFFSET prompt20
				call WriteString
				mov eax, 5000d
				call Delay
				Jmp pregame
			setcareermode:
				mov eax, 2d
				mov currentmode, eax
				Jmp start
			setdiff:
				mov opendiff, 1d
				call Clrscr
				mov dl, 45d
				mov dh, 12d
				call Gotoxy
				mov eax, white + (black * 16)
				call SetTextColor
				mov edx, OFFSET prompt4
				call WriteString
				mov dh, 56d
				mov dh, 14d
				call Gotoxy
				mov eax, white + (black * 16)
				call SetTextColor
				cmp currentdiff, 0d
				JE writeeasy
				Jmp writehard
				comeback:
					mov eax, 0d
					call readChar
					cmp al, 'd'
					JE switchtonext
					cmp al, 'D'
					cmp al, 13d
					JE pregame
					JE switchtonext
					Jmp setdiff
				writeeasy:
					mov dl, 56d
					mov dh, 14d
					call Gotoxy
					mov edx, OFFSET promptclear
					call WriteString
					mov dl, 56d
					mov dh, 14d
					call Gotoxy
					mov edx, OFFSET prompt5
					call WriteString
					Jmp comeback
				writehard:
					mov dl, 56d
					mov dh, 14d
					call Gotoxy
					mov edx, OFFSET promptclear
					call WriteString
					mov dl, 56d
					mov dh, 14d
					call Gotoxy
					mov edx, OFFSET prompt6
					call WriteString
					Jmp comeback
				switchtonext:
					cmp currentdiff, 0d
					JE easydiff
					Jmp hardiff
					easydiff:
						mov currentdiff, 1d
						mov dl, 56d
						mov dh, 14d
						call Gotoxy
						mov edx, OFFSET promptclear
						call WriteString
						mov dl, 56d
						mov dh, 14d
						call Gotoxy
						mov edx, OFFSET prompt6
						call WriteString
						Jmp setdiff
					hardiff:
						mov currentdiff, 0d
						mov dl, 56d
						mov dh, 14d
						call Gotoxy
						mov edx, OFFSET promptclear
						call WriteString
						mov dl, 56d
						mov dh, 14d
						call Gotoxy
						mov edx, OFFSET prompt5
						call WriteString
						Jmp setdiff
			setmode:
				call Clrscr
				mov dl, 45d
				mov dh, 12d
				call Gotoxy
				mov eax, white + (black * 16)
				call SetTextColor
				mov edx, OFFSET prompt10
				call WriteString
				mov dh, 56d
				mov dh, 14d
				call Gotoxy
				mov eax, white + (black * 16)
				call SetTextColor
				cmp currentmode, 0d
				JE writetimed
				Jmp writeendless
				comebacka:
					mov eax, 0d
					call readChar
					cmp al, 'd'
					JE switchtonext2
					cmp al, 'D'
					cmp al, 13d
					JE pregame
					JE switchtonext2
					Jmp setmode
				writetimed:
					mov dl, 50d
					mov dh, 14d
					call Gotoxy
					mov edx, OFFSET promptclear
					call WriteString
					mov dl, 50d
					mov dh, 14d
					call Gotoxy
					mov edx, OFFSET prompt11
					call WriteString
					Jmp comebacka
				writeendless:
					mov dl, 50d
					mov dh, 14d
					call Gotoxy
					mov edx, OFFSET promptclear
					call WriteString
					mov dl, 50d
					mov dh, 14d
					call Gotoxy
					mov edx, OFFSET prompt12
					call WriteString
					Jmp comebacka
				switchtonext2:
					cmp currentmode, 0d
					JE timemode
					Jmp endmode
					timemode:
						mov currentmode, 1d
						mov dl, 50d
						mov dh, 14d
						call Gotoxy
						mov edx, OFFSET promptclear
						call WriteString
						mov dl, 50d
						mov dh, 14d
						call Gotoxy
						mov edx, OFFSET prompt12
						call WriteString
						Jmp setmode
					endmode:
						mov currentmode, 0d
						mov dl, 50d
						mov dh, 14d
						call Gotoxy
						mov edx, OFFSET promptclear
						call WriteString
						mov dl, 50d
						mov dh, 14d
						call Gotoxy
						mov edx, OFFSET prompt11
						call WriteString
						Jmp setmode		







	; ------------------------
	; After pre game stuff
	; ------------------------
	Start:
		mov dl, 30d
		mov dh, 5d
		call Gotoxy
		mov eax, white + (white * 16)
		call setTextColor
		mov al, ' '
		call DrawCanvas
		call Drawroads
		call SpawnBuildings
		call MarkBoundaries
		call GenerateTree
		call GeneratePass
		call GeneratePackage
		call GenerateCars
		call GenerateBonus
		firstone:
			call DisplayTime
			call WriteScore
			call DrawCar
			cmp currentdiff, 0d
			JE moveslow
			Jmp movefast
			moveslow:
				mov eax, yellowcardelay
				call Delay
				Jmp goback
			movefast:
				mov eax, redcardelay
				call Delay
				Jmp goback
			goback:
				call readKey
				jz NoKeyPressed
				cmp al, 'W'
				JE moveup
				cmp al, 'w'
				JE moveup
				cmp al, 'A'
				JE moveleft
				cmp al, 'a'
				JE moveleft
				cmp al, 'S'
				JE movedown
				cmp al, 's'
				JE movedown
				cmp al, 'D'
				JE moveright
				cmp al, 'd'
				JE moveright
				cmp al, ' '
				JE checkPass
				cmp al, 'p'
				JE pausel
				cmp al, 'P'
				JE pausel
				jmp firstone
			pausel:
				call pausegame
				mov dl, 52d
				mov dh, 1d
				call Gotoxy
				mov eax, black + (black * 16)
				call SetTextColor
				mov edx, OFFSET promptclear2
				call WriteString
				Jmp firstone
			moveright:
				mov esi, OFFSET board
				mov dl, cary
				mov dh, carx
				call Gotoxy
				mov eax, white + (white * 16)
				call SetTextColor
				mov al, ' '
				call WriteChar
				movzx eax, dh
				mov ebx, 120d
				mov temp7, dl
				mov temp8, dh
				MUL ebx
				mov dl, temp7
				mov dh, temp8
				movzx ebx, dl
				add eax, ebx
				mov esi, OFFSET board
				mov BYTE PTR [esi + eax], -1
				add cary, 2d
				movzx eax, carx
				mov ebx, 120d
				MUL ebx
				movzx ebx, cary
				add eax, ebx
				cmp BYTE PTR [esi + eax], 1d
				JE hitbuildingright
				cmp BYTE PTR [esi + eax], 2d
				JE hitpassright
				cmp BYTE PTR [esi + eax], 3d
				JE hitcarright
				cmp BYTE PTR [esi + eax], 5d
				JE hitbonusright
				mov bl, 1d
				mov BYTE PTR [esi + eax], bl
				cmp passbool, 1d
				JE makegreen2
				call movecars
				Jmp firstone
				makegreen2:
					call drawGreenBox
					call movecars
					Jmp firstone
				hitcarright:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitcarright
					Jmp redhitcarright
					comebackhitright1:
						sub cary, 2d
						call movecars
						Jmp firstone
				hitpassright:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitpassright
					Jmp redhitpassright
					comebackhitright2:
						sub cary, 2d
						call movecars
						Jmp firstone
				hitbuildingright:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitbuildright
					Jmp redhitbuildright
					comebackhitright3:
						sub cary, 2d
						call movecars
						Jmp firstone
				hitbonusright:
					sub cary, 2d
					call movecars
					Jmp firstone
				yellowhitcarright:
					mov eax, score
					SUB eax, 2d
					mov score, eax
					Jmp comebackhitright1
				redhitcarright:
					mov eax, score
					SUB eax, 3d
					mov score, eax
					Jmp comebackhitright1
				yellowhitpassright:
					mov eax, score
					SUB eax, 5d
					mov score, eax
					Jmp comebackhitright2
				redhitpassright:
					mov eax, score
					SUB eax, 5d
					mov score, eax
					Jmp comebackhitright2
				yellowhitbuildright:
					mov eax, score
					SUB eax, 4d
					mov score, eax
					Jmp comebackhitright3
				redhitbuildright:
					mov eax, score
					SUB eax, 2d
					mov score, eax
					Jmp comebackhitright3
			moveleft:
				mov esi, OFFSET board
				mov dl, cary
				mov dh, carx
				call Gotoxy
				mov eax, white + (white * 16)
				call SetTextColor
				mov al, ' '
				call WriteChar
				movzx eax, dh
				mov ebx, 120d
				mov temp7, dl
				mov temp8, dh
				MUL ebx
				mov dl, temp7
				mov dh, temp8
				movzx ebx, dl
				add eax, ebx
				mov esi, OFFSET board
				mov BYTE PTR [esi + eax], -1
				sub cary, 2d
				movzx eax, carx
				mov ebx, 120d
				MUL ebx
				movzx ebx, cary
				add eax, ebx
				cmp BYTE PTR [esi + eax], 1d
				JE hitbuildingleft
				cmp BYTE PTR [esi + eax], 2d
				JE hitpassleft
				cmp BYTE PTR [esi + eax], 3d
				JE hitcarleft
				cmp BYTE PTR [esi + eax], 5d
				JE hitbonusleft
				mov bl, 1d
				mov BYTE PTR [esi + eax], bl
				cmp passbool, 1d
				JE makegreen3
				call movecars
				Jmp firstone
				makegreen3:
					call drawGreenBox
					call movecars
					Jmp firstone
				hitpassleft:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitpassleft
					Jmp redhitpassleft
					comebackhitleft1:
						add cary, 2d
						call movecars
						Jmp firstone
				hitcarleft:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitcarleft
					Jmp redhitcarleft
					comebackhitleft2:
						add cary, 2d
						call movecars
						Jmp firstone
				hitbuildingleft:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitbuildleft
					Jmp redhitbuildleft
					comebackhitleft3:
						add cary, 2d
						call movecars
						Jmp firstone
				hitbonusleft:
					add cary, 2d
					call movecars
					Jmp firstone
				yellowhitcarleft:
					mov eax, score
					SUB eax, 2d
					mov score, eax
					Jmp comebackhitleft2
				redhitcarleft:
					mov eax, score
					SUB eax, 3d
					mov score, eax
					Jmp comebackhitleft2
				yellowhitpassleft:
					mov eax, score
					SUB eax, 5d
					mov score, eax
					Jmp comebackhitleft1
				redhitpassleft:
					mov eax, score
					SUB eax, 5d
					mov score, eax
					Jmp comebackhitleft1
				yellowhitbuildleft:
					mov eax, score
					SUB eax, 4d
					mov score, eax
					Jmp comebackhitleft3
				redhitbuildleft:
					mov eax, score
					SUB eax, 2d
					mov score, eax
					Jmp comebackhitleft3

			moveup:
				mov esi, OFFSET board
				mov dl, cary
				mov dh, carx
				call Gotoxy
				mov eax, white + (white * 16)
				call SetTextColor
				mov al, ' '
				call WriteChar
				movzx eax, dh
				mov ebx, 120d
				mov temp7, dl
				mov temp8, dh
				MUL ebx
				mov dl, temp7
				mov dh, temp8
				movzx ebx, dl
				add eax, ebx
				mov esi, OFFSET board
				mov BYTE PTR [esi + eax], -1
				DEC carx
				movzx eax, carx
				mov ebx, 120d
				MUL ebx
				movzx ebx, cary
				add eax, ebx
				cmp BYTE PTR [esi + eax], 1d
				JE hitbuildingup
				cmp BYTE PTR [esi + eax], 2d
				JE hitpassup
				cmp BYTE PTR [esi + eax], 3d
				JE hitcarup
				cmp BYTE PTR [esi + eax], 5d
				JE hitbonusup
				mov bl, 1d
				mov BYTE PTR [esi + eax], bl
				cmp passbool, 1d
				JE makegreen4
				call movecars
				Jmp firstone
				makegreen4:
					call drawGreenBox
					call movecars
					Jmp firstone
				hitbuildingup:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitbuildup
					Jmp redhitbuildup
					comebackhitup1:
						INC carx
						call movecars
						Jmp firstone
				hitpassup:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitpassup
					Jmp redhitpassup
					comebackhitup2:
						INC carx
						call movecars
						Jmp firstone
				hitcarup:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitcarup
					Jmp redhitcarup
					comebackhitup3:
						INC carx
						call movecars
						Jmp firstone
				hitbonusup:
					INC carx
					call movecars
					Jmp firstone
				yellowhitcarup:
					mov eax, score
					SUB eax, 2d
					mov score, eax
					Jmp comebackhitup3
				redhitcarup:
					mov eax, score
					SUB eax, 3d
					mov score, eax
					Jmp comebackhitup3
				yellowhitpassup:
					mov eax, score
					SUB eax, 5d
					mov score, eax
					Jmp comebackhitup2
				redhitpassup:
					mov eax, score
					SUB eax, 5d
					mov score, eax
					Jmp comebackhitup2
				yellowhitbuildup:
					mov eax, score
					SUB eax, 4d
					mov score, eax
					Jmp comebackhitup1
				redhitbuildup:
					mov eax, score
					SUB eax, 2d
					mov score, eax
					Jmp comebackhitup1
			movedown:
				mov esi, OFFSET board
				mov dl, cary
				mov dh, carx
				call Gotoxy
				mov eax, white + (white * 16)
				call SetTextColor
				mov al, ' '
				call WriteChar
				movzx eax, dh
				mov ebx, 120d
				mov temp7, dl
				mov temp8, dh
				MUL ebx
				mov dl, temp7
				mov dh, temp8
				movzx ebx, dl
				add eax, ebx
				mov esi, OFFSET board
				mov BYTE PTR [esi + eax], -1
				INC carx
				movzx eax, carx
				mov ebx, 120d
				MUL ebx
				movzx ebx, cary
				add eax, ebx
				cmp BYTE PTR [esi + eax], 1d
				JE hitbuildingdown
				cmp BYTE PTR [esi + eax], 2d
				JE hitpassdown
				cmp BYTE PTR [esi + eax], 3d
				JE hitcardown
				cmp BYTE PTR [esi + eax], 5d
				JE hitbonusdown
				mov bl, 1d
				mov BYTE PTR [esi + eax], bl
				cmp passbool, 1d
				JE makegreen1
				call movecars
				Jmp firstone
				makegreen1:
					call drawGreenBox
					call movecars
					Jmp firstone
				hitcardown:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitcardown
					Jmp redhitcardown
					comebackhitdown1:
						DEC carx
						call movecars
						Jmp firstone
				hitpassdown:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitpassdown
					Jmp redhitpassdown
					comebackhitdown2:
						DEC carx
						call movecars
						Jmp firstone
				hitbuildingdown:
					INVOKE mciSendStringA, ADDR crashClose, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashOpen, 0, 0, 0
					INVOKE mciSendStringA, ADDR crashPlay, 0, 0, 0
					cmp currentdiff, 0d
					JE yellowhitbuilddown
					Jmp redhitbuilddown
					comebackhitdown3:
						DEC carx
						call movecars 
						Jmp firstone
				hitbonusdown:
					DEC carx
					call movecars
					Jmp firstone
				yellowhitcardown:
					mov eax, score
					SUB eax, 2d
					mov score, eax
					Jmp comebackhitdown1
				redhitcardown:
					mov eax, score
					SUB eax, 3d
					mov score, eax
					Jmp comebackhitdown1
				yellowhitpassdown:
					mov eax, score
					SUB eax, 5d
					mov score, eax
					Jmp comebackhitdown2
				redhitpassdown:
					mov eax, score
					SUB eax, 5d
					mov score, eax
					Jmp comebackhitdown2
				yellowhitbuilddown:
					mov eax, score
					SUB eax, 4d
					mov score, eax
					Jmp comebackhitdown3
				redhitbuilddown:
					mov eax, score
					SUB eax, 2d
					mov score, eax
					Jmp comebackhitdown3
			checkPass:
				call movecars 
				cmp passbool, 1d
				JE checkdest
				movzx eax, carx
				SUB eax, 1d
				mov ebx, 120d
				MUL ebx
				movzx ebx, cary
				add eax, ebx
				cmp BYTE PTR [esi + eax], 2d
				JE passfoundabove
				cmp BYTE PTR [esi + eax], 5d
				JE bonusfoundabove
				movzx eax, carx
				add eax, 1d
				mov ebx, 120d
				MUL ebx
				movzx ebx, cary
				add eax, ebx
				cmp BYTE PTR [esi + eax], 2d
				JE passfoundbelow
				cmp BYTE PTR [esi + eax], 5d
				JE bonusfoundbelow
				movzx eax, carx
				mov ebx, 120d
				MUL ebx
				movzx ebx, cary
				sub ebx, 2d
				add eax, ebx
				cmp BYTE PTR [esi + eax], 2d
				JE passfoundleft
				cmp BYTE PTR [esi + eax], 5d
				JE bonusfoundleft
				movzx eax, carx
				mov ebx, 120d
				MUL ebx
				movzx ebx, cary
				add ebx, 2d
				add eax, ebx
				cmp BYTE PTR [esi + eax], 2d
				JE passfoundright
				cmp BYTE PTR [esi + eax], 5d
				JE bonusfoundright
			Jmp firstone
			bonusfoundabove:
				INVOKE mciSendStringA, ADDR passengerSoundClose, 0, 0, 0
				INVOKE mciSendStringA, ADDR passengerSoundOpen, 0, 0, 0
				INVOKE mciSendStringA, ADDR passengerSoundPlay, 0, 0, 0
				call score10
				mov esi, OFFSET board
				mov al, ' '
				mov dl, cary
				mov dh, carx
				SUB dh, 1d
				call Gotoxy
				mov eax, white + (white * 16)
				call WriteChar
				mov temp9, dh
				mov temp10, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp9
				mov dl, temp10
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1
				Jmp firstone		
			passfoundabove:
				INVOKE mciSendStringA, ADDR pickupClose, 0, 0, 0
				INVOKE mciSendStringA, ADDR pickupOpen, 0, 0, 0
				INVOKE mciSendStringA, ADDR pickupPlay, 0, 0, 0
				mov esi, OFFSET board
				cmp passbool, 1d
				JE firstone
				mov al, ' '
				mov dl, cary
				mov dh, carx
				SUB dh, 1d
				call Gotoxy
				mov eax, white + (white * 16)
				call WriteChar
				mov temp9, dh
				mov temp10, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp9
				mov dl, temp10
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1
				call genGreenBox

				INC passbool
				Jmp firstone
			bonusfoundbelow:
				INVOKE mciSendStringA, ADDR passengerSoundClose, 0, 0, 0
				INVOKE mciSendStringA, ADDR passengerSoundOpen, 0, 0, 0
				INVOKE mciSendStringA, ADDR passengerSoundPlay, 0, 0, 0
				call score10
				mov esi, OFFSET board
				mov al, ' '
				mov dl, cary
				mov dh, carx
				add dh, 1d
				call Gotoxy
				mov eax, white + (white * 16)
				call WriteChar
				mov temp9, dh
				mov temp10, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp9
				mov dl, temp10
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1
				Jmp firstone	
			passfoundbelow:
				INVOKE mciSendStringA, ADDR pickupClose, 0, 0, 0
				INVOKE mciSendStringA, ADDR pickupOpen, 0, 0, 0
				INVOKE mciSendStringA, ADDR pickupPlay, 0, 0, 0
				mov esi, OFFSET board
				cmp passbool, 1d
				JE firstone
				mov al, ' '
				mov dl, cary
				mov dh, carx
				add dh, 1d
				call Gotoxy
				mov eax, white + (white * 16)
				call WriteChar
				mov temp9, dh
				mov temp10, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp9
				mov dl, temp10
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1
				call genGreenBox
			
				INC passbool
				Jmp firstone
			bonusfoundleft:
				INVOKE mciSendStringA, ADDR passengerSoundClose, 0, 0, 0
				INVOKE mciSendStringA, ADDR passengerSoundOpen, 0, 0, 0
				INVOKE mciSendStringA, ADDR passengerSoundPlay, 0, 0, 0
				call score10
				mov esi, OFFSET board
				mov al, ' '
				mov dl, cary
				mov dh, carx
				SUB dl, 2d
				call Gotoxy
				mov eax, white + (white * 16)
				call WriteChar
				mov temp9, dh
				mov temp10, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp9
				mov dl, temp10
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1

				Jmp firstone
			passfoundleft:
				INVOKE mciSendStringA, ADDR pickupClose, 0, 0, 0
				INVOKE mciSendStringA, ADDR pickupOpen, 0, 0, 0
				INVOKE mciSendStringA, ADDR pickupPlay, 0, 0, 0
				mov esi, OFFSET board
				cmp passbool, 1d
				JE firstone
				mov al, ' '
				mov dl, cary
				mov dh, carx
				SUB dl, 2d
				call Gotoxy
				mov eax, white + (white * 16)
				call WriteChar
				mov temp9, dh
				mov temp10, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp9
				mov dl, temp10
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1
				call genGreenBox



				INC passbool
				Jmp firstone
			bonusfoundright:
				INVOKE mciSendStringA, ADDR passengerSoundClose, 0, 0, 0
				INVOKE mciSendStringA, ADDR passengerSoundOpen, 0, 0, 0
				INVOKE mciSendStringA, ADDR passengerSoundPlay, 0, 0, 0
				call score10
				mov esi, OFFSET board
				mov al, ' '
				mov dl, cary
				mov dh, carx
				add dl, 2d
				call Gotoxy
				mov eax, white + (white * 16)
				call WriteChar
				mov temp9, dh
				mov temp10, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp9
				mov dl, temp10
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1
				Jmp firstone
			passfoundright:
				INVOKE mciSendStringA, ADDR pickupClose, 0, 0, 0
				INVOKE mciSendStringA, ADDR pickupOpen, 0, 0, 0
				INVOKE mciSendStringA, ADDR pickupPlay, 0, 0, 0
				mov esi, OFFSET board
				cmp passbool, 1d
				JE firstone
				mov al, ' '
				mov dl, cary
				mov dh, carx
				add dl, 2d
				call Gotoxy
				mov eax, white + (white * 16)
				call WriteChar
				mov temp9, dh
				mov temp10, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp9
				mov dl, temp10
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1
				call genGreenBox


				INC passbool
				Jmp firstone
		checkdest:
			mov bl, carx
			cmp bl, greenx
			JE firstmatchdest
			Jmp firstone
		firstmatchdest:
			mov bl, cary
			cmp bl, greeny
			JE perfectmatch
			Jmp firstone
		perfectmatch:
			INVOKE mciSendStringA, ADDR passengerSoundClose, 0, 0, 0
			INVOKE mciSendStringA, ADDR passengerSoundOpen, 0, 0, 0
			INVOKE mciSendStringA, ADDR passengerSoundPlay, 0, 0, 0
			mov eax, 0d
			call score10
			INC passdropped
			cmp passdropped, 2d
			JE increasespeed
			Jmp goback2
			increasespeed:
				mov eax, yellowcardelay
				SUB eax, 100d
				mov yellowcardelay, eax
				mov eax, redcardelay
				SUB eax, 100d
				mov redcardelay, eax
				mov eax, 0d
				mov passdropped, eax
				Jmp goback2
			goback2:
				mov temp11, dh
				mov temp12, dl
				movzx eax, dh
				mov ebx, 120d
				MUL ebx
				mov dh, temp11
				mov dl, temp12
				movzx ebx, dl
				add eax, ebx
				mov BYTE PTR [esi + eax], -1
				mov al, ' '
				mov dh, greenx
				mov dl, greeny
				call Gotoxy
				mov eax, white + (white * 16)
				call SetTextColor
				call WriteChar
				DEC passbool
				cmp currentmode, 2d
				JE regenpass
				Jmp firstone
		regenpass:
			call regeneratePass
			Jmp firstone
		NoKeyPressed:
			cmp passbool, 1d
			JE makegreen
			call movecars
			Jmp firstone
			makegreen:
				call drawGreenBox
				call movecars
				Jmp firstone
exit
main ENDP
DisplayTime Proc
	cmp currentmode, 1d
	JE gotoend
	mov dh, 0d
	mov dl, 56d
	call Gotoxy
	mov eax, black + (black * 16)
	call SetTextColor
	mov edx, OFFSET promptclear2
	call WriteString
	mov dh, 0d
	mov dl, 56d
	call Gotoxy
	mov eax, white + (black * 16)
	call SetTextColor
	mov edx, OFFSET prompt13
	call WriteString
	mov eax, time
	call WriteInt
	DEC time
	cmp eax, 0d
	JE endscreen
	Jmp gotoend
	endscreen:
		call displayend
	gotoend:
		ret
DisplayTime ENDP
displayend PROC
	INVOKE mciSendStringA, ADDR bellClose, 0, 0, 0
	INVOKE mciSendStringA, ADDR bellOpen, 0, 0, 0
	INVOKE mciSendStringA, ADDR bellPlay, 0, 0, 0
	call ClrScr
	topend:
		mov dl, 55d
		mov dh, 13d
		mov eax, black + (black * 16)
		call SetTextColor
		mov edx, OFFSET promptclear2
		call WriteString
		mov dl, 55d
		mov dh, 13d
		call Gotoxy
		mov eax, red + (black * 16)
		call SetTextColor
		mov edx, OFFSET promptend
		call WriteString
		mov dl, 55d
		mov dh, 14d
		mov eax, black + (black * 16)
		call SetTextColor
		mov edx, OFFSET promptclear2
		call WriteString
		mov dl, 55d
		mov dh, 14d
		call Gotoxy
		mov eax, red + (black * 16)
		call SetTextColor
		mov edx, OFFSET prompt14
		call WriteString
		mov eax, score
		call WriteInt
		Jmp topend
	ret
displayend ENDP
regeneratepass Proc
	mov esi, OFFSET board
	mov ecx, 1d
	call Randomize
	L1:
		mov edx, 0d
		mov eax, 60
		call RandomRange      
		add eax, 30           
		mov edx, 0d
		mov ebx, 2
		mov temp3, eax
		DIV ebx
		cmp edx, 1d
		JE L1
		mov eax, temp3
		mov edx, 0d
		mov randcol, eax
		mov eax, 20
		call RandomRange     
		add eax, 5           
		mov randrow, eax
		mov ebx, 120d
		MUL ebx
		mov ebx, randcol
		add eax, ebx
		cmp BYTE PTR [esi + eax], 1d
		JE L1
		cmp BYTE PTR [esi + eax], 2d
		JE L1
		cmp BYTE PTR [esi + eax], 3d
		JE L1
		cmp BYTE PTR [esi + eax], 5d
		JE L1
		mov BYTE PTR [esi + eax], 2d ; 5 for bonus packages, 4 for green boxes , 3 for npc cars , 2 for passengers, 1 for other obstacles
		mov edi, OFFSET randrow
		mov dh, BYTE PTR [edi]
		mov edi, OFFSET randcol
		mov dl, BYTE PTR [edi]
		mov eax, red + (white * 16)
		call SetTextColor
		call Gotoxy
		mov al, 'P'
		call WriteChar
		DEC ecx
		cmp ecx, 0d
		JG L1
	ret
regeneratepass ENDP
pausegame Proc
	top:
		mov dh, 1d
		mov dl, 52d
		call Gotoxy
		mov eax, white + (black * 16)
		call SetTextColor
		mov edx, OFFSET prompt8
		call WriteString
		call ReadChar
		cmp al, 'p'
		JE movetolast
		cmp al, 'P'
		JE movetolast
		Jmp top
	movetolast:
		ret
pausegame ENDP
WriteScore Proc
	mov dh, 3d
	mov dl, 56d
	call Gotoxy
	mov eax, white + (black * 16)
	call SetTextColor
	mov edx, OFFSET prompt7
	call WriteString
	mov edx, OFFSET promptclear
	call WriteString
	mov dh, 3d
	mov dl, 63d
	call Gotoxy
	mov eax, score
	call WriteInt
	ret
WriteScore ENDP
score10 Proc
	mov eax, score
	add eax, 10d
	mov score, eax
	ret
score10 ENDP
generateBonus Proc
	mov esi, OFFSET board
	mov ecx, 3d
	call Randomize
	L1:
		mov edx, 0d
		mov eax, 60
		call RandomRange      
		add eax, 30           
		mov edx, 0d
		mov ebx, 2
		mov temp3, eax
		DIV ebx
		cmp edx, 1d
		JE L1
		mov eax, temp3
		mov edx, 0d
		mov randcol, eax
		mov eax, 20
		call RandomRange     
		add eax, 5           
		mov randrow, eax
		mov ebx, 120d
		MUL ebx
		mov ebx, randcol
		add eax, ebx
		cmp BYTE PTR [esi + eax], 1d
		JE L1
		cmp BYTE PTR [esi + eax], 2d
		JE L1
		cmp BYTE PTR [esi + eax], 3d
		JE L1
		cmp BYTE PTR [esi + eax], 5d
		JE L1
		mov BYTE PTR [esi + eax], 5d ; 5 for bonus packages, 4 for green boxes , 3 for npc cars , 2 for passengers, 1 for other obstacles
		mov edi, OFFSET randrow
		mov dh, BYTE PTR [edi]
		mov edi, OFFSET randcol
		mov dl, BYTE PTR [edi]
		mov eax, magenta + (white * 16)
		call SetTextColor
		call Gotoxy
		mov al, 'O'
		call WriteChar
		DEC ecx
		cmp ecx, 0d
		JG L1
	ret
generateBonus ENDP
drawGreenBox Proc
	mov dh, greenx
	mov dl, greeny
	call Gotoxy
	mov eax, green + (green * 16)
	call SetTextColor
	mov al, ' '
	call WriteChar
	ret
drawGreenBox ENDP
genGreenBox Proc
	mov esi, OFFSET board
	mov ecx, 1d
	call Randomize
	L1:
		mov edx, 0d
		mov eax, 60
		call RandomRange      
		add eax, 30           
		mov edx, 0d
		mov ebx, 2
		mov temp3, eax
		DIV ebx
		cmp edx, 1d
		JE L1
		mov eax, temp3
		mov edx, 0d
		mov randcol, eax
		mov eax, 20
		call RandomRange     
		add eax, 5           
		mov randrow, eax
		mov ebx, 120d
		MUL ebx
		mov ebx, randcol
		add eax, ebx
		cmp BYTE PTR [esi + eax], 1d
		JE L1
		cmp BYTE PTR [esi + eax], 2d
		JE L1
		cmp BYTE PTR [esi + eax], 3d
		JE L1
		mov BYTE PTR [esi + eax], 4d ; 4 for green boxes , 3 for npc cars , 2 for passengers, 1 for other obstacles
		mov edi, OFFSET randrow
		mov dh, BYTE PTR [edi]
		mov edi, OFFSET randcol
		mov dl, BYTE PTR [edi]
		mov greenx, dh
		mov greeny, dl
		mov eax, green + (green * 16)
		call SetTextColor
		call Gotoxy
		mov al, ' '
		call WriteChar
		DEC ecx
		cmp ecx, 0d
		JG L1

	ret
genGreenBox ENDP
DrawCanvas Proc
	mov ecx, 20d
	L1:
		mov temp1, ecx
		mov ecx, 60d
	L2:
		call WriteChar
		Loop L2
		INC dh
		call Gotoxy
		mov ecx, temp1
		Loop L1
	ret
DrawCanvas ENDP
DrawCar Proc
	mov dl, cary
	mov dh, carx
	call Gotoxy
	cmp currentdiff, 0d
	JE draweasytax
	Jmp drawhardtax
	draweasytax:
		mov eax, yellow + (white * 16)
		call setTextColor
		mov al, 'C'
		call WriteChar
		Jmp afterdrawing
	drawhardtax:
		mov eax, red + (white * 16)
		call setTextColor
		mov al, 'C'
		call WriteChar
	afterdrawing:
		movzx eax, dh
		mov ebx, 120d
		mov temp7, dl
		mov temp8, dh
		MUL ebx
		mov dl, temp7
		mov dh, temp8
		movzx ebx, dl
		add eax, ebx
		mov esi, OFFSET board
		mov BYTE PTR [esi + eax], 1d
	ret
DrawCar ENDP
DrawRoads Proc
	push dx
	mov dl, 31
	mov dh, 5
	push dx
	mov eax, black + (white * 16)
	call setTextColor
	mov al, '|'
	call Gotoxy
	mov ecx, 20d
	L1:
		mov temp1, ecx
		mov ecx, 29d
	L2:
		call WriteChar
		add dl, 2
		call Gotoxy
		Loop L2
		pop dx
		INC dh
		push dx
		call Gotoxy
		mov ecx, temp1
		Loop L1
	add esp, 2d
	pop dx
	ret
DrawRoads ENDP
SpawnBuildings Proc
	mov esi, OFFSET board
	push dx
	mov dl, 34d
	mov dh, 7d
	mov eax, black + (white * 16)
	call SetTextColor
	mov al, 'B'
	mov ecx, 3d
	L0:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2
		Loop L0
	mov dl, 68d
	mov dh, 7d
	mov ecx, 11d
	L1:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop L1
	mov dl, 44d
	mov dh, 8d
	mov ecx, 4d
	L2:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dh, 1d
		Loop L2
	mov dl, 42d
	mov dh, 11d
	mov ecx, 2d
	L3:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		Sub dl, 2d
		Loop L3
	mov dl, 36d
	mov dh, 11d
	mov ecx, 3d
	L4:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dh, 1d
		Loop L4
	mov eax, 120d
	mov dl, 34d
	mov dh, 11d
	MUL dh
	movzx ebx, dl
	add eax, ebx
	mov bl, 1d
	mov [esi + eax], bl
	call Gotoxy
	mov al, 'B'
	call WriteChar
	mov dl, 74d
	mov dh, 9d
	mov ecx, 6d
	L5:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dh, 1d
		Loop L5
	mov dh, 11d
	mov dl, 76d
	mov ecx, 3d
	L6:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop L6
	mov dl, 86d
	mov dh, 9d
	mov ecx, 5d
	L7:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dh, 1d
		Loop L7

	mov dl, 68d
	mov dh, 15d
	mov ecx, 3d
	L8:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		Sub dl, 2d
		Loop L8
	mov dl, 68d
	mov dh, 14d
	mov ecx, 3d
	Lfix:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		DEC dh
		Loop Lfix
	mov dl, 60d
	mov dh, 22d
	mov ecx, 7d
	L9:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		DEC dh
		Loop L9
	mov dl, 56d
	mov dh, 18d
	mov ecx, 3d
	L10:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L10
	mov dl, 54d
	mov dh, 18d
	mov ecx, 3d
	L11:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L11
	mov dl, 64d
	mov dh, 19d
	mov ecx, 5d
	L12:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop L12
	mov dl, 72d
	mov dh, 18d
	mov ecx, 2d
	L13:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		DEC dh
		Loop L13
	mov dl, 78d
	mov dh, 18d
	mov ecx, 6d
	L14:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop L14
	mov dl, 78d
	mov dh, 19d
	mov ecx, 3d
	L15:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L15
	mov dl, 84d
	mov dh, 23d
	mov ecx, 2d
	L16:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop L16
	mov dl, 68d
	mov dh, 22d
	mov ecx, 3d
	L17:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L17
	mov dl, 60d
	mov dh, 12d
	mov ecx, 6d
	L18:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		SUB dl, 2d
		Loop L18
	mov dl, 50d
	mov dh, 13d
	mov ecx, 3d
	L19:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L19
	mov dl, 44d
	mov dh, 16d
	mov ecx, 6d
	L20:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L20
	mov dl, 42d
	mov dh, 16d
	mov ecx, 6d
	L21:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L21
	mov dl, 40d
	mov dh, 16d
	mov ecx, 6d
	L22:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L22
	mov dl, 32d
	mov dh, 15d
	mov ecx, 5d
	L23:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		INC dh
		Loop L23
	mov dl, 34d
	mov dh, 19d
	mov ecx, 2d
	Lfix2:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop Lfix2
	mov dl, 34d
	mov dh, 22d
	mov ecx, 2d
	L24:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop L24
	mov dl, 52d
	mov dh, 8d
	mov ecx, 6d
	L25:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop L25
	mov dl, 52d
	mov dh, 9d
	mov ecx, 6d
	L26:
		call Gotoxy
		mov al, 'B'
		call WriteChar
		mov eax, 120d
		MUL dh
		movzx ebx, dl
		add eax, ebx
		mov bl, 1d
		mov [esi + eax], bl
		add dl, 2d
		Loop L26

	pop dx
	ret
SpawnBuildings ENDP
MarkBoundaries Proc
	push dx
	mov ecx, 29d
	mov esi, OFFSET board
	L1:
		mov temp2, ecx
		mov ecx, 119d
	L2:
		cmp temp2, 25d
		JGE L3
		cmp temp2, 5d
		JL L3
		cmp ecx, 29d
		JLE L3
		cmp ecx, 90d
		JGE L3
		DEC ecx
		cmp ecx, 0d
		JGE L2
		mov ecx, temp2
		DEC ecx
		cmp ecx, 0d
		JGE L2
	L3:
		mov eax, 120d
		MUL temp2
		add eax, ecx
		mov bl, 1d
		mov BYTE PTR [esi + eax], bl
		DEC ecx
		cmp ecx, 0d
		JGE L2
		mov ecx, temp2
		DEC ecx
		cmp ecx, 0d
		JGE L1
	pop dx
	ret
MarkBoundaries ENDP
GeneratePass Proc
	mov esi, OFFSET board
	push dx
	mov ecx, 4d
	call Randomize
	L1:
		mov edx, 0d
		mov eax, 60
		call RandomRange      
		add eax, 30           
		mov edx, 0d
		mov ebx, 2
		mov temp3, eax
		DIV ebx
		cmp edx, 1d
		JE L1
		mov eax, temp3
		mov edx, 0d
		mov randcol, eax
		mov eax, 20
		call RandomRange     
		add eax, 5           
		mov randrow, eax
		mov ebx, 120d
		MUL ebx
		mov ebx, randcol
		add eax, ebx
		mov bl, 1d
		cmp BYTE PTR [esi + eax], bl
		mov bl, 1d
		JE L1
		mov bl, 2d
		cmp BYTE PTR [esi + eax], bl
		JE L1
		mov BYTE PTR [esi + eax], bl
		mov edi, OFFSET randrow
		mov dh, BYTE PTR [edi]
		mov edi, OFFSET randcol
		mov dl, BYTE PTR [edi]
		mov eax, red + (white * 16)
		call SetTextColor
		call Gotoxy
		mov al, 'P'
		call WriteChar
		DEC ecx
		cmp ecx, 0d
		JG L1
	pop dx
	ret
GeneratePass ENDP
moveCars Proc
	mov eax, 0d
	mov sum, eax
	mov ebp, esp
	call Randomize
	mov ecx, 4d
	L1:
		mov esi, OFFSET NPCrand
		mov eax, 4d
		call RandomRange
		mov ebx, 4d
		MUL ebx
		mov eax, [esi + eax]
		mov tempchar, eax
		cmp tempchar, 'W'
		JE L2
		cmp tempchar, 'A'
		JE L3
		cmp tempchar, 'S'
		JE L4
		cmp tempchar, 'D'
		JE L5
		Loop L1
		Jmp END_IF
	intermediate:
		Loop L1
		Jmp END_IF
	L2: ; row baad mein hai
		mov eax, sum
		add eax, 4d
		mov sum, eax
		mov eax, [ebp + eax]
		mov tempx, al
		DEC tempx
		mov eax, sum
		add eax, 4d
		mov sum, eax
		mov edx, [ebp + eax]
		mov tempy, dl
		movzx eax, tempx
		mov ebx, 120d
		MUL ebx
		movzx ebx, tempy
		add eax, ebx
		mov esi, OFFSET board
		cmp BYTE PTR [esi + eax], 1d
		JE L6
		cmp BYTE PTR [esi + eax], 2d
		JE L6
		cmp BYTE PTR [esi + eax], 3d
		JE L6
		cmp BYTE PTR [esi + eax], 5d
		JE L6
		mov BYTE PTR [esi + eax], 3d
		movzx eax, tempy
		movzx edx, tempx
		push eax
		push edx
		mov dl, tempy
		mov dh, tempx
		INC dh
		movzx eax, dh
		mov temp5, dl
		mov temp6, dh
		mov ebx, 120d
		MUL ebx
		mov dl, temp5
		mov dh, temp6
		movzx ebx, dl
		add eax, ebx
		mov esi, OFFSET board
		mov BYTE PTR [esi + eax], -1
		mov eax, white + (white * 16)
		call SetTextColor
		mov eax, 0d
		mov al, ' '
		call Gotoxy
		call WriteChar
		DEC dh
		mov eax, Gray + (white * 16)
		call SetTextColor
		mov eax, 0d
		mov al, 'N'
		call Gotoxy
		call WriteChar
		Jmp Intermediate
		Jmp END_IF
	L6:
		mov eax, sum
		SUB eax, 8d
		mov sum, eax
		Jmp L1
	L3:
		mov eax, sum
		add eax, 4d
		mov sum, eax
		mov eax, [ebp + eax]
		mov tempx, al
		mov eax, sum
		add eax, 4d
		mov sum, eax
		mov edx, [ebp + eax]
		SUB edx, 2d
		mov tempy, dl
		movzx eax, tempx
		mov ebx, 120d
		MUL ebx
		movzx ebx, tempy
		add eax, ebx
		mov esi, OFFSET board
		cmp BYTE PTR [esi + eax], 1d
		JE L7
		cmp BYTE PTR [esi + eax], 2d
		JE L7
		cmp BYTE PTR [esi + eax], 3d
		JE L7
		cmp BYTE PTR [esi + eax], 5d
		JE L7
		mov BYTE PTR [esi + eax], 3d
		movzx eax, tempy
		movzx edx, tempx
		push eax
		push edx
		mov dl, tempy
		mov dh, tempx
		add dl, 2d
		mov temp5, dl
		mov temp6, dh
		movzx eax, dh
		mov ebx, 120d
		MUL ebx
		mov dl, temp5
		mov dh, temp6
		movzx ebx, dl
		add eax, ebx
		mov esi, OFFSET board
		mov BYTE PTR [esi + eax], -1
		mov eax, white + (white * 16)
		call SetTextColor
		mov eax, 0d
		mov al, ' '
		call Gotoxy
		call WriteChar
		SUB dl, 2d
		mov eax, Gray + (white * 16)
		call SetTextColor
		mov eax, 0d
		mov al, 'N'
		call Gotoxy
		call WriteChar
		Jmp Intermediate
		Jmp END_IF
	L7:
		mov eax, sum
		SUB eax, 8d
		mov sum, eax
		Jmp L1		
	L4:
		mov eax, sum
		add eax, 4d
		mov sum, eax
		mov eax, [ebp + eax]
		mov tempx, al
		INC tempx
		mov eax, sum
		add eax, 4d
		mov sum, eax
		mov edx, [ebp + eax]
		mov tempy, dl
		movzx eax, tempx
		mov ebx, 120d
		MUL ebx
		movzx ebx, tempy
		add eax, ebx
		mov esi, OFFSET board
		cmp BYTE PTR [esi + eax], 1d
		JE L8
		cmp BYTE PTR [esi + eax], 2d
		JE L8
		cmp BYTE PTR [esi + eax], 3d
		JE L8
		cmp BYTE PTR [esi + eax], 5d
		JE L8
		mov BYTE PTR [esi + eax], 3d
		movzx eax, tempy
		movzx edx, tempx
		push eax
		push edx
		mov dl, tempy
		mov dh, tempx
		DEC dh
		mov temp5, dl
		mov temp6, dh
		movzx eax, dh
		mov ebx, 120d
		MUL ebx
		mov dl, temp5
		mov dh, temp6
		movzx ebx, dl
		add eax, ebx
		mov esi, OFFSET board
		mov BYTE PTR [esi + eax], -1
		mov eax, white + (white * 16)
		call SetTextColor
		mov eax, 0d
		mov al, ' '
		call Gotoxy
		call WriteChar
		INC dh
		mov eax, Gray + (white * 16)
		call SetTextColor
		mov eax, 0d
		mov al, 'N'
		call Gotoxy
		call WriteChar
		Jmp Intermediate
		Jmp END_IF
	intermediate2:
		Jmp Intermediate
	L8:
		mov eax, sum
		SUB eax, 8d
		mov sum, eax
		Jmp L1	
	L5:
		mov eax, sum
		add eax, 4d
		mov sum, eax
		mov eax, [ebp + eax]
		mov tempx, al
		mov eax, sum
		add eax, 4d
		mov sum, eax
		mov edx, [ebp + eax]
		add edx, 2d
		mov tempy, dl
		movzx eax, tempx
		mov ebx, 120d
		MUL ebx
		movzx ebx, tempy
		add eax, ebx
		mov esi, OFFSET board
		cmp BYTE PTR [esi + eax], 1d
		JE L9
		cmp BYTE PTR [esi + eax], 2d
		JE L9
		cmp BYTE PTR [esi + eax], 3d
		JE L9
		cmp BYTE PTR [esi + eax], 5d
		JE L9
		mov BYTE PTR [esi + eax], 3d
		movzx eax, tempy
		movzx edx, tempx
		push eax
		push edx
		mov dl, tempy
		mov dh, tempx
		SUB dl, 2d
		mov temp5, dl
		mov temp6, dh
		movzx eax, dh
		mov ebx, 120d
		MUL ebx
		mov dl, temp5
		mov dh, temp6
		movzx ebx, dl
		add eax, ebx
		mov esi, OFFSET board
		mov BYTE PTR [esi + eax], -1
		mov eax, white + (white * 16)
		call SetTextColor
		mov eax, 0d
		mov al, ' '
		call Gotoxy
		call WriteChar
		add dl, 2d
		mov eax, gray + (white * 16)
		call SetTextColor
		mov eax, 0d
		mov al, 'N'
		call Gotoxy
		call WriteChar
		Jmp Intermediate2	
		Jmp END_IF
	L9:
		mov eax, sum
		SUB eax, 8d
		mov sum, eax
		Jmp L1
	END_IF:
		push [ebp]
		ret
moveCars ENDP
GenerateTree Proc
	mov esi, OFFSET board
	push dx
	mov ecx, 4d
	call Randomize
	L1:
		mov edx, 0d
		mov eax, 60
		call RandomRange      
		add eax, 30           
		mov edx, 0d
		mov ebx, 2
		mov temp3, eax
		DIV ebx
		cmp edx, 1d
		JE L1
		mov eax, temp3
		mov edx, 0d
		mov randcol, eax
		mov eax, 20
		call RandomRange     
		add eax, 5           
		mov randrow, eax
		mov ebx, 120d
		MUL ebx
		mov ebx, randcol
		add eax, ebx
		mov bl, 1d
		cmp BYTE PTR [esi + eax], bl
		JE L1
		mov BYTE PTR [esi + eax], bl
		mov edi, OFFSET randrow
		mov dh, BYTE PTR [edi]
		mov edi, OFFSET randcol
		mov dl, BYTE PTR [edi]
		mov eax, green + (white * 16)
		call SetTextColor
		call Gotoxy
		mov al, 'T'
		call WriteChar
		DEC ecx
		cmp ecx, 0d
		JG L1
	pop dx
	ret
GenerateTree ENDP
GeneratePackage Proc
	push dx
	mov esi, OFFSET board
	mov ecx, 4d
	call Randomize
	L1:
		mov edx, 0d
		mov eax, 60
		call RandomRange      
		add eax, 30           
		mov edx, 0d
		mov ebx, 2
		mov temp3, eax
		DIV ebx
		cmp edx, 1d
		JE L1
		mov eax, temp3
		mov edx, 0d
		mov randcol, eax
		mov eax, 20
		call RandomRange     
		add eax, 5           
		mov randrow, eax
		mov ebx, 120d
		MUL ebx
		mov ebx, randcol
		add eax, ebx
		mov bl, 1d
		cmp BYTE PTR [esi + eax], bl
		JE L1
		mov bl, 2d
		cmp BYTE PTR [esi + eax], bl
		JE L1
		mov bl, 1d
		mov BYTE PTR [esi + eax], bl
		mov edi, OFFSET randrow
		mov dh, BYTE PTR [edi]
		mov edi, OFFSET randcol
		mov dl, BYTE PTR [edi]
		mov eax, brown + (white * 16)
		call SetTextColor
		call Gotoxy
		mov al, 'K' ; K for package
		call WriteChar
		DEC ecx
		cmp ecx, 0d
		JG L1
	pop dx
	ret
GeneratePackage ENDP
GenerateCars Proc
	mov ebp, esp
	mov esi, OFFSET board
	mov ecx, 4d
	call Randomize
	L1:
		mov edx, 0d
		mov eax, 60
		call RandomRange      
		add eax, 30           
		mov edx, 0d
		mov ebx, 2
		mov temp3, eax
		DIV ebx
		cmp edx, 1d
		JE L1
		mov eax, temp3
		mov edx, 0d
		mov randcol, eax
		mov eax, 20
		call RandomRange     
		add eax, 5           
		mov randrow, eax
		mov ebx, 120d
		MUL ebx
		mov ebx, randcol
		add eax, ebx
		mov bl, 1d
		cmp BYTE PTR [esi + eax], bl
		JE L1
		mov bl, 2d
		cmp BYTE PTR [esi + eax], bl
		JE L1
		mov bl, 3d ; 3 for npc cars
		cmp BYTE PTR [esi + eax], bl
		JE L1
		push randcol
		push randrow
		mov BYTE PTR [esi + eax], bl
		mov edi, OFFSET randrow
		mov dh, BYTE PTR [edi]
		mov edi, OFFSET randcol
		mov dl, BYTE PTR [edi]
		mov eax, gray + (white * 16)
		call SetTextColor
		call Gotoxy
		mov al, 'N' ; N for npc cars
		call WriteChar
		DEC ecx
		cmp ecx, 0d
		JG L1
	push [ebp]
	ret
GenerateCars ENDP
END main