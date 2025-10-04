IDEAL
MODEL small
STACK 100h
DATASEG

BMP_WIDTH = 320
BMP_HEIGHT = 200

TOPPING_WIDTH = 10
TOPPING_HEIGHT = 10

PIZZA_STAGE_WIDTH = 126
PIZZA_STAGE_HEIGHT = 88

CUSTOMER_WIDTH = 50
CUSTOMER_HEIGHT = 95

TAKEORDERBUTTON_WIDTH = 61
TAKEORDERBUTTON_HEIGHT = 15

ORDER_WIDTH = 60
ORDER_HEIGHT = 117

NUM_WIDTH = 5
NUM_HEIGHT = 8

SMALL_SLICE_WIDTH = 4
SMALL_SLICE_HEIGHT = 4

OVEN_TOPPING_WIDTH = 7
OVEN_TOPPING_HEIGHT = 6

ORDER_TIMER_WIDTH = 11
ORDER_TIMER_HEIGHT = 10

SERVE_CUSTOMER_WIDTH = 62
SERVE_CUSTOMER_HEIGHT = 97

BUBBLE_WIDTH = 53
BUBBLE_HEIGHT = 30

BLANK_WIDTH = 46
BLANK_HEIGHT = 36

SLICES_WIDTH = 9
SLICES_HEIGHT = 9

ORDER_CUSTOMER_WIDTH = 33
ORDER_CUSTOMER_HEIGHT = 62

; --------------------------
FileHandle dw ?

bannerPic db "pz_start.bmp",0
creditsPic db "pz_cr.bmp",0
customersPic db "pz_cust.bmp",0
orderPic db "pz_ord.bmp",0
toppingsPic db "pz_top.bmp",0
ovenPic db "pz_ov.bmp",0
toppingsPic2 db "pz_top2.bmp",0
toppingsPic3 db "pz_top3.bmp",0
servePic db "pz_ser.bmp",0
bubblePic db "pz_bub.bmp",0
orderRoomPic db "pz_gOrd.bmp",0
blankPic db "pz_bla.bmp",0
howToPlayPic db "pz_htp.bmp",0

smallPepperoniPic db "pz_sRoni.bmp",0
smallOlivePic db "pz_sOli.bmp",0
smallPepperPic db "pz_sPep.bmp",0
smallAnchoviePic db "pz_sAnc.bmp",0
smallMushroomPic db "pz_sMush.bmp",0

pepperoniPic db "pz_roni.bmp",0
olivePic db "pz_oli.bmp",0
pepperPic db "pz_pep.bmp",0
anchoviePic db "pz_anc.bmp",0
mushroomPic db "pz_mush.bmp",0

sliceTLPic db "pz_tl.bmp",0
sliceBLPic db "pz_bl.bmp",0
sliceTRPic db "pz_tr.bmp",0
sliceBRPic db "pz_br.bmp",0
slices db "pz_sli.bmp",0

takeOrderButtonPic db "pz_to.bmp",0
finishButtonPic db "pz_fin.bmp",0

cookStage1 db "pz_s1.bmp",0
cookStage2 db "pz_s2.bmp",0
cookStage3 db "pz_s3.bmp",0
cookStage4 db "pz_s4.bmp",0
cookStage5 db "pz_s5.bmp",0
cookStage6 db "pz_s6.bmp",0
cookStage7 db "pz_s7.bmp",0
cookStage8 db "pz_s8.bmp",0
cookStage9 db "pz_s9.bmp",0

clockStage1 db "pz_c1.bmp",0
clockStage2 db "pz_c2.bmp",0
clockStage3 db "pz_c3.bmp",0
clockStage4 db "pz_c4.bmp",0
clockStage5 db "pz_c5.bmp",0
clockStage6 db "pz_c6.bmp",0
clockStage7 db "pz_c7.bmp",0
clockStage8 db "pz_c8.bmp",0
clockStage9 db "pz_c9.bmp",0

num1 db "pz_one.bmp", 0
num2 db "pz_two.bmp", 0
num3 db "pz_thr.bmp", 0
num4 db "pz_fou.bmp", 0
num5 db "pz_fiv.bmp", 0
num6 db "pz_six.bmp", 0
num7 db "pz_sev.bmp", 0
num8 db "pz_eig.bmp", 0
num9 db "pz_nin.bmp", 0
num0 db "pz_zer.bmp", 0

matan db "pz_mat.bmp",0 ; type 1
matanServe db "pz_matS.bmp",0
matanOrder db "pz_matO.bmp",0
matan2 db "pz_mat2.bmp",0

mosseri db "pz_mos.bmp",0 ; type 2
mosseriServe db "pz_mosS.bmp",0
mosseriOrder db "pz_mosO.bmp",0
mosseri2 db "pz_mos2.bmp",0

amos db "pz_amo.Bmp",0 ; type 3
amosServe db "pz_amoS.bmp",0
amosOrder db "pz_amoO.bmp",0
amos2 db "pz_amo2.bmp",0

eran db "pz_era.Bmp",0 ; type 4
eranServe db "pz_eraS.bmp",0
eranOrder db "pz_eraO.bmp",0
eran2 db "pz_era2.bmp",0

boobin db "pz_boo.Bmp",0 ; type 5
boobinServe db "pz_booS.bmp",0
boobinOrder db "pz_booO.bmp",0
boobin2 db "pz_boo2.bmp",0

ovenStage db 0 ; current stage of pizza in oven. if the pizza isnt in the oven, value is 0. (ranges 0-9)
miliCounter dw 0 ; counter of milisecs for oven.
miliCounter2 dw 0 ; counter of milisecs for customers.
orderTake db 0 ; 1 if pressed TAKE ORDER button, set to 0 after order served
tip dw 0 ; the tip the customer gives.
		 ; the tip is 0-500 based on how goood and fast the player made the pizza according to the random requests.
		 ; the tip is in $$ * 100. meaning: if the tip is 2 dollars and 40 cents (2.40), in the memory it will be saved as 240 (the player will see 2.40 when served).

ignoreColor db 0 ; color to ignore when printing things with the OpenShowBmpIgnore procedure
roomNum db 0 ; 0 is for start
			 ; 1 is for credits
			 ; 2 is for customers
			 ; 3 is for toppings
			 ; 4 is for oven
			 ; 5 for toppings with pizza
			 ; 6 for serve room
			 ; 7 is for getting order room
			 ; 8 for how to play


hasClicked db 0 ; because i signed up for click and movement, this is used to check if the player clicked (1) or not (0)
topping db 0 ; the topping the user is holding currently. 0 for none, 1 for pepperoni, 2 for olives, 3 for mushrooms, 4 for anchovies and 5 for pepper
pizza db 6 dup(0) ; this is the pizza.
				  ; the first byte is for: is the pizza existing? will be false if player hasnt clicked on "MAKE PIZZA" in the toppings.
				  ; second byte if for: number of pepperoni on pizza
				  ; third byte is for: number of olives on pizza
				  ; fourth byte is for: number of mushrooms on pizza
				  ; fifth byte is for: number of anchovies on pizza
				  ; sixth byte is for: number of peppers on pizza
				  
				  
toppingsList dw 16*3 dup (0) ; this is to save the location of each topping. max amount of toppings is 16 and each topping has 3 words. one for kind of topping, 2nd for X and 3rd for y.
toppingsListCopy dw 16*3 dup (0) ; used in the MoveArrayToLeft proc to move all the values to left and all the 0s to right
toppingCount db 0 ; the amount of toppings currently on the pizza
toppingsLocations db 0b, 0b, 0b, 0b, 0b ; see desiredToppingsLocations decription in dataseg. works the same but is the actual pizza and not what the customer desires
desiredToppings db 0,0,0,0,0,0 ; first byte is for how many topping kinds does customer want (pepperoni and olives is 2, just pepperoni is 1 etc).
							   ; second byte is for pepperoni desired amount
							   ; third byte is for olive desired amount
							   ; fourth byte is for mushroom desired amount
							   ; fifth byte is for anchovie desired amount
							   ; sixth byte is for pepper desired amount
desiredCookStage db 0 ; customer's desired cook amount   
desiredToppingsLocations db 0b,0b,0b,0b,0b ; each topping in his byte (1 pepperoni, 2 olives, 3 mushroom, 4 anchovie, 5 pepper):
									  ; using a nibble (0000bin), each bit activates when a topping is on a certain slice
									  ; MSB: lefttop slice
									  ; MSB-1: leftbottom slice
									  ; MSB-2: righttop slice
									  ; LSB: rightbottom slice
customerType db 0 ; the skin of the customer (which one is it)
				  ; 1 for matan
				  ; 2 for mosseri
				  ; 3 for amos
				  ; 4 for eran
				  ; 5 for boobin
				  
waitCounter dw 0 ; random value 5k-15k. timer for this amount is how much time waited until customer arrives

timesWalked db 0 ; for the walking animation of customers walking in

timeToMake dd 0 ; amount of milisecs the player took to make the pizza.

OneBmpLine 	db 320 dup (0)  ; One Color line read buffer
   
ScrLine 	db 320 dup (0)  ; One Color line read buffer

	;BMP File data

Header 	    db 54 dup(0)
Palette 	db 400h dup (0)
	
	
BmpFileErrorMsg    	db 'Error At Opening Bmp File ', 0dh, 0ah,'$'
ErrorFile           db 0
			  	  			  
	
BmpLeft dw ?
BmpTop dw ?
BmpColSize dw ?
BmpRowSize dw ?

RndCurrentPos dw 0

SEGMENT SCREEN ; used to store the screen at toppings so theres no stutter.
	s db 320*200 dup (?)
ENDS SCREEN

SEGMENT BACKUPSCREEN ; used to store the screen at toppings so theres no stutter.
	bS db 320*200 dup (?)
ENDS BACKUPSCREEN
; --------------------------

CODESEG
start:
	mov ax, @data
	mov ds, ax
; --------------------------
call SetGraphic

mov [BmpLeft],0
mov [BmpTop],0
mov [BmpColSize], BMP_WIDTH
mov [BmpRowSize] ,BMP_HEIGHT
mov dx, offset bannerPic
call OpenShowBmp ; print start banner

call RestoreScreen

mov ax, 1
int 33h ; show mouse

push ds
pop es

mov ax, seg Mouse
mov es, ax
mov dx, offset Mouse
mov ax, 0ch
; es:ax = Click

mov cx, 3 ; checking for left click and mouse movement
int 33h ; signed up!

NotStarted: ; loop that goes on until the game has started or if it is paused
	cmp [roomNum], 2
	jne NotStarted

cmp [ignoreColor], 0
jne GameLoop ; just to check if the game already started or if it is first time
mov bx, 3000
mov dx, 7000
call RandomByCsWord
mov [waitCounter], ax

GameLoop:
	cmp [roomNum], 0
	je NotStarted
	
	cmp [customerType], 0
	jne CheckedCustomerSpawn
	
	
	push 100
	call LoopDelay
	add [miliCounter2], 100
	push 100
	call AddToTimeToMake
	push ax
	mov ax, [miliCounter2]
	cmp ax, [waitCounter]
	pop ax
	jbe CheckedCustomerSpawn
	mov [miliCounter2], 0
	mov bx, 300
	mov dx, 7000
	call RandomByCsWord
	mov [waitCounter], ax
	call CreateCustomer
	cmp [roomNum], 2
	jne GameLoop
	call CustomerWalk
	
	jmp CheckedCustomerSpawn
	
CheckedCustomerSpawn:
	cmp [ovenStage], 0 ; check if in the oven
	jne InOven
	
	push 50
	call LoopDelay
	push 50
	call AddToTimeToMake
	
To_GameLoop:
	jmp GameLoop
	
	
InOven: ; if pizza is in the oven, start waiting. when 10s passed, stage it up
	push 100
	call LoopDelay
	add [miliCounter], 100
	push 100
	call AddToTimeToMake
	cmp [miliCounter], 10000
	jae StageUp
	jmp GameLoop
	

	
StageUp:
	inc [ovenStage]
	
	mov [miliCounter], 0
	cmp [roomNum], 4
	jne To_GameLoop
	call UpdateScreen
	jmp GameLoop

	; make oven check for stage and load the picture in the correct position.


; --------------------------

exit:
	call ExitGame

; put some data in Code segment in order to have enough bytes to xor with 
	SomeRNDData	    db 227	,111	,105	,1		,127
					db 234	,6		,116	,101	,220
					db 92	,60		,21		,228	,22
					db 222	,63		,216	,208	,146
					db 60	,172	,60		,80		,30
					db 23	,85		,67		,157	,131
					db 120	,111	,105	,49		,107
					db 148	,15		,141	,32		,225
					db 113	,163	,174	,23		,19
					db 143	,28		,234	,56		,74
					db 223	,88		,214	,122	,138
					db 100	,214	,161	,41		,230
					db 8	,93		,125	,132	,129
					db 175	,235	,228	,6		,226
					db 202	,223	,2		,6		,143
					db 8	,147	,214	,39		,88
					db 130	,253	,106	,153	,147
					db 73	,140	,251	,32		,59
					db 92	,224	,138	,118	,200
					db 244	,4		,45		,181	,62

; ------------------------
; ======= PROC ZONE ======
; ------------------------
proc AddToppingToList ; adds the topping to the list. adds kind,x,y
	
	push ax
	push bx
	push cx
	push dx
	push si
	
	mov bl, [toppingCount]
	mov al, 6
	mul bl ; each topppings holds 3 words, 6 bytes. to not erase others data.
	mov bx, offset toppingsList
	add bx, ax
	mov al, [topping]
	xor ah, ah
	mov [bx], ax
	
	mov si, offset pizza
	add si, ax
	inc [byte si]
	
	sub si, offset pizza
	add si, offset toppingsLocations
	dec si
	
	cmp cx, 115
	ja @@Right
	cmp dx, 107
	jb @@AboveLeft
	
	test [byte si], 0100b
	jnz @@Cont
	add [byte si], 0100b
	jmp @@Cont
@@Right:
	cmp dx, 107
	jb @@AboveRight
	
	test [byte si], 0010b
	jnz @@Cont
	add [byte si], 0010b
	jmp @@Cont
	
@@AboveLeft:
	test [byte si], 1000b
	jnz @@Cont
	add [byte si], 1000b
	jmp @@Cont
@@AboveRight:
	test [byte si], 0001b
	jnz @@Cont
	add [byte si], 0001b
	jmp @@Cont
@@Cont:
	
	sub cx, 5
	sub dx, 5
	
	mov [bx+2], cx
	mov [bx+4], dx
	; [bx] = kind of topping
	; +2 = X
	; +4 = Y
	
	inc [toppingCount]
	
	pop si
	pop dx
	pop cx
	pop bx
	pop ax
	ret
endp AddToppingToList

addition equ [bp+4]
proc AddToTimeToMake

	
	push bp
	mov bp, sp
	
	push ax
	push dx
	
	mov ax, [word timeToMake]
	mov dx, [word timeToMake+2]
	
	add ax, addition
	jnc @@Not_Carry
	inc dx

	
@@Not_Carry:
	mov [word timeToMake], ax
	mov [word timeToMake+2], dx
	
	pop dx
	pop ax
	
	pop bp
	ret 2
endp AddToTimeToMake

proc Buttons ; will check for a click in the top-right buttons in customers,toppings and oven screens.
			 ; buttons are: go back to start screen, and move to other rooms.
			 ; also moves 1 into di if any button was pressed, 0 otherwise.

	xor di, di
	
	push 20
	push 240
	push 2
	push 219
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@NotExit
	mov di, 1
	call Back
	jmp @@Finish
@@NotExit:
	push 20
	push 264
	push 1
	push 244
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@NotCustomers
	cmp [roomNum], 2
	je @@To_Finish
	mov [roomNum], 2
	call UpdateScreen
	mov di, 1
@@To_Finish:
	jmp @@Finish
@@NotCustomers:
	
	push 20
	push 292
	push 2
	push 270
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@NotToppings
	cmp [roomNum], 3
	je @@Finish
	cmp [roomNum], 5
	je @@Finish
	cmp [pizza], 1
	jne @@New
	cmp [ovenStage], 0
	jne @@New
	mov [roomNum], 5
	call UpdateScreen
	mov di, 1
	jmp @@Finish
@@New:
	mov [roomNum], 3
	call UpdateScreen
	mov di, 1
	jmp @@Finish

@@NotToppings:
	push 20
	push 318
	push 2
	push 296
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@Finish
	cmp [roomNum], 4
	je @@Finish
	mov [roomNum], 4
	mov di, 1
	call UpdateScreen
	
@@Finish:
	ret
endp Buttons

proc CalculateTip ; after the player serves the pizza, this procedure is called. the procedure calculates the tip:
				  ; each wrong oven stage (the differece between what customer wanted and what player made) is -0.2 $
				  ; each topping in the wrong spot is -0.1$
				  ; each extra topping is -0.1$
				  ; each missing topping is -0.1$
				  ; each second after [desiredCookStage]*12 + 15 + 17 seconds is -0.05$				  
	
	
	xor ah, ah
	xor bh, bh
	
	mov al, [desiredCookStage]
	mov bl, [ovenStage]
	
	cmp al, bl
	ja @@UnderCooked
	jb @@OverCooked
	; if here, cooked just right!
	jmp @@FinishCheckOven
@@UnderCooked:
	sub al, bl
	mov bl, 20
	
	mul bl
	cmp ax, 100
	ja @@ReachedMaxOven
	sub [tip], ax
	jmp @@FinishCheckOven
	
@@OverCooked:
	sub bl, al
	mov al, bl
	mov bl, 20
	
	mul bl
	cmp ax, 100
	ja @@ReachedMaxOven
	sub [tip], ax
	jmp @@FinishCheckOven
	
@@ReachedMaxOven:
	sub [tip], 100
	
@@FinishCheckOven:
	
	mov cx, 5
	cmp [desiredToppings], 0
	je @@CheckTimes
	mov si, offset pizza
	mov di, offset desiredToppings
@@CheckTops:
	inc si
	inc di
	mov al, [si]
	cmp al, [byte di]
	jne @@WrongAmount
	
@@Good:
	loop @@CheckTops
	jmp @@CheckTopsLocations

@@WrongAmount:
	ja @@TooMuch
	
	mov bl, [byte di]
	sub bl, al
	mov al, bl
	mov bl, 10
	mul bl
	xor ah, ah
	sub [tip], ax
	jmp @@Good
	
@@TooMuch:
	
	sub al, [byte di]
	mov bl, 10
	mul bl
	xor ah, ah
	sub [tip], ax
	jmp @@Good
	
@@CheckTopsLocations:
	
	
	mov si, offset desiredToppingsLocations
	mov di, offset toppingsLocations
	mov cx, 5
@@TopLocationLoop:
	mov al, [byte si]
	not al
	and al, [byte di]
	jnz @@WrongLoc
	inc si
	inc di
	loop @@TopLocationLoop
	jmp @@CheckTimes
	
@@WrongLoc:
	sub [tip], 10
	inc si
	inc di
	loop @@TopLocationLoop
	
@@CheckTimes:
	
	mov al, [desiredCookStage]
	mov bl, 12
	xor ah, ah
	mul bl
	
	add ax, 15
	add ax, 17
	
	mov cx, ax ; ax: good time to make
	
	mov si, offset timeToMake
	mov dx, [si+2]
	mov ax, [si]
	
	mov bx, 1000
	div bx
	
	cmp ax, cx
	
	ja @@WrongTime
	jmp @@Finish

@@WrongTime:
	sub ax, cx
	mov bx, 5
	xor dx,dx
	mul bx
	
	cmp ax, 200
	ja @@ReachMaxTime
	sub [tip], ax
	jmp @@Finish
@@ReachMaxTime:
	sub [tip], 200
	
@@Finish:
	cmp [tip], 0
	jge @@Calculated
	mov [tip], 0
@@Calculated:
	ret
endp CalculateTip

proc ClickTopping ; checks if clicked a topping in the pizza, if so picks it up (removes from pizza and goes on curser)
	
	; pizza topping size is 10x10
	; middle location of the topping is in the toppingsList along with the kind.
	; check the toppingsList until either find a 0 or clicked in the topping.
	
	push si
	push ax
	push di
	
	mov si, offset toppingsList
	sub si, 6
	xor bx, bx
	; toppingsList is 3 words per topping. first word is kind, second is X, third is Y.
@@LoopToppings:
	inc bx
	cmp bx, 16
	ja @@To_Finish
	add si, 6
	cmp [word si], 0
	je @@To_Finish ; if found a 0 (meaning kind is 0, meaning end of the list, finish.)
	mov ax, [si+4]
	add ax, 10
	push ax
	mov ax, [si+2]
	add ax, 10
	push ax
	
	mov ax, [si+4]
	push ax
	mov ax, [si+2]
	push ax
	
	push dx
	push cx
	
	call IsIn
	cmp di, 0
	je @@LoopToppings
	mov ax, [si]
	mov [word si], 0
	mov [word si+2], 0
	mov [word si+4], 0
	mov [topping], al
	call MoveArrayToLeft
	dec [toppingCount]
	mov si, offset pizza
	mov al, [topping]
	xor ah, ah
	add si, ax
	
	dec [byte si]
	sub si, offset pizza
	add si, offset toppingsLocations
	dec si
	
	cmp cx, 115
	ja @@Right
	cmp dx, 107
	jb @@AboveLeft
	
	sub [byte si], 0100b
	jmp @@ClickedOnTopping
@@To_Finish:
	jmp @@Finish
@@Right:
	cmp dx, 107
	jb @@AboveRight
	
	sub [byte si], 0010b	
	jmp @@ClickedOnTopping
	
@@AboveLeft:
	sub [byte si], 1000b
	jmp @@ClickedOnTopping
@@AboveRight:
	sub [byte si], 0001b
	
@@ClickedOnTopping:	
	call UpdateScreen
	
	mov ax, 2
	int 33h
	
	call SaveBackupScreen
	call ToppingsMove
	
@@Finish:
	
	pop di
	pop ax
	pop si
	
	ret
endp ClickTopping

proc CreateCustomer ; creates a new customer:

					; puts in [desiredToppings], [desiredToppingsLocations] and [desiredCookStage] random but also calculated values to make sure a good random pizza will be created
	
	; get random customer and put its value (1 matan, 2 mosseri... see dataseg) in [customerType]
	
	mov bl, 1
	mov bh, 5
	call RandomByCs
	mov [customerType], al
	
	
	mov [tip], 500
	call ToppingsAmount ; puts in desiredToppings and desiredToppingsLocations
	call OvenAmount ; puts in desiredCookStage
	ret
endp CreateCustomer

proc CreditsClick ; comes here when clicking in the credits room, only checks for leaving the room.
	
	push 200
	push 320
	push 179
	push 259
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@FinishClick
	
	mov [roomNum], 0
	call UpdateScreen
	
@@FinishClick:
	ret
endp CreditsClick
 
proc CustomersClick ; when clicking in the customers room, comes here
	
	call Buttons
	cmp di, 1
	je @@Finish ; check if clicked in the righttop side buttons
	
	cmp [customerType], 0 ; checks if theres no customer
	je @@Finish
	cmp [orderTake], 1
	je @@Finish
	; but if there is and havent taken order yet, check if clicked the TakeOrder button, if yes call GetOrder
	push 182
	push 311
	push 166
	push 250
	push dx
	push cx
	call IsIn
	cmp di, 1
	jne @@Finish
	call GetOrder
	
@@Finish:
	ret
endp CustomersClick

proc CustomerWalk ; animation for customer getting into the store. ax is for the left pos, cx is for loop counter
	
	mov ax, 2
	int 33h
	
	mov ax, 185
	mov cx, 16
	
@@LoopPrint:
	
	mov [BmpLeft], ax
	mov [BmpTop], 89
	
	cmp [timesWalked], 2
	je @@Up
	jmp @@Cont
	
@@Up:
	sub [BmpTop], 5
	mov [timesWalked], 0
	
@@Cont:
	mov [BmpColSize], CUSTOMER_WIDTH
	mov [BmpRowSize], CUSTOMER_HEIGHT
	mov [ignoreColor], 177 ; good location, color, width and height
	
	cmp [customerType], 1 ; check type and mov dx the correct offset
	je @@Matan
	cmp [customerType], 2
	je @@Mosseri
	cmp [customerType], 3
	je @@Amos
	cmp [customerType], 4
	je @@Eran
	cmp [customerType], 5
	je @@Boobin
	jmp @@Finish
@@Matan:
	cmp [BmpTop], 84
	je @@Matan2
	mov dx, offset matan
	jmp @@Print
@@Matan2:
	mov dx, offset matan2
	jmp @@Print
@@Mosseri:
	cmp [BmpTop], 84
	je @@Mosseri2
	mov dx, offset mosseri
	jmp @@Print
@@To_Loop:
	jmp @@LoopPrint
@@Mosseri2:
	mov dx, offset mosseri2
	jmp @@Print
@@Amos:
	cmp [BmpTop], 84
	je @@Amos2
	mov dx, offset amos
	jmp @@Print
@@Amos2:
	mov dx, offset amos2
	jmp @@Print
@@Eran:
	cmp [BmpTop], 84
	je @@Eran2
	mov dx, offset eran
	jmp @@Print
@@Eran2:
	mov dx, offset eran2
	jmp @@Print
@@Boobin:
	cmp [BmpTop], 84
	je @@Boobin2
	mov dx, offset boobin
	jmp @@Print
@@Boobin2:
	mov dx, offset boobin2
	
@@Print:
	call OpenShowBmpIgnore
	
	call RestoreScreen
	sub ax, 7
	
	push 15
	call LoopDelay
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize] ,BMP_HEIGHT
	mov dx, offset customersPic
	call OpenShowBmp
	inc [timesWalked]
	loop @@To_Loop
@@Finish:
	call UpdateScreen
	
	mov ax, 1
	int 33h
	
	
	ret
endp CustomerWalk
proc ExitGame ; will exit the game
	
	mov ax, 2
	int 10h ; exit graphic mode
	
	mov ax, 4c00h
	int 21h ; terminate
	
	
	ret
endp ExitGame

proc Back
	
	mov [roomNum], 0
	call UpdateScreen
	
	ret
endp Back

proc GetOrder ; animation for getting the order. checks the desiredCookStage, desiredToppings, desiredToppingsLocations in memory and displays on the screen while writing the order.
	
	mov ax, 2
	int 33h
	
	mov [orderTake], 1
	
	mov [roomNum], 7
	call UpdateScreen
	
	
	mov si, offset desiredToppings
	mov cl, [si]
	xor ch, ch
	
@@LoadToppings:
	cmp cl, 0
	je @@To_LoadTimer
	
	inc si
	
	cmp [byte si], 0
	jne @@PrintTopping
	jmp @@LoadToppings
	
@@PrintTopping:
	
	mov [BmpLeft], 126
	mov [BmpTop], 29
	mov [BmpColSize], SLICES_WIDTH
	mov [BmpRowSize], SLICES_HEIGHT
	mov dx, offset slices
	call OpenShowBmp
	
	push si
	push ax
	sub si, offset desiredToppings
	dec si
	add si, offset desiredToppingsLocations
	mov al, [si]
	xor ah, ah
	push ax
	push 29
	push 126
	call PrintLocation
	pop ax
	pop si
	
	push 29
	push 114
	mov ax, si
	sub ax, offset desiredToppings
	push ax
	call PrintTopping
	jmp @@Cont
@@To_LoadTimer:
	jmp @@LoadTimer	
@@Cont:
	mov bx, 21
	xor dx, dx
	mul bx
	
	mov di, 48
	mov dx, 47
	
	add di, ax
	add dx, ax
	
	mov al, [byte si]
	xor ah, ah
	push ax
	push di
	push 269
	call PrintNumber ; prints the amount of topping 
	mov ax, si
	
	push si
	
	sub si, offset desiredToppings
	add si, offset desiredToppingsLocations
	dec si
	
	mov bl, [byte si]
	xor bh, bh
	push bx
	push dx
	push 250
	call PrintLocation ; prints the location of the topping
	mov ax, si
	pop si
	
	mov al, [si]
	xor ah, ah
	push ax
	
	push 31
	push 107
	call PrintNumber
	
	call RestoreScreen
	
	push 2500
	call LoopDelay
	
	mov [BmpLeft], 96
	mov [BmpTop], 17
	mov [BmpColSize], BLANK_WIDTH
	mov [BmpRowSize], BLANK_HEIGHT
	mov dx, offset blankPic
	call OpenShowBmp
	
	dec cx
	
	jmp @@LoadToppings
	
	
@@LoadTimer:
	mov [BmpLeft], 114
	mov [BmpTop], 29
	mov [BmpColSize], ORDER_TIMER_WIDTH
	mov [BmpRowSize], ORDER_TIMER_HEIGHT
	cmp [desiredCookStage], 2
	je @@Two
	cmp [desiredCookStage], 3
	je @@Three
	cmp [desiredCookStage], 4
	je @@Four
	cmp [desiredCookStage], 5
	je @@Five
	cmp [desiredCookStage], 6
	je @@Six
	cmp [desiredCookStage], 7
	je @@Seven
	cmp [desiredCookStage], 8
	je @@Eight
	
	mov dx, offset clockStage9
	jmp @@PrintClock
@@Two:
    mov dx, offset clockStage2
    jmp @@PrintClock
@@Three:
    mov dx, offset clockStage3
    jmp @@PrintClock
@@Four:
    mov dx, offset clockStage4
    jmp @@PrintClock
@@Five:
    mov dx, offset clockStage5
    jmp @@PrintClock
@@Six:
    mov dx, offset clockStage6
    jmp @@PrintClock
@@Seven:
    mov dx, offset clockStage7
    jmp @@PrintClock
@@Eight:
    mov dx, offset clockStage8
@@PrintClock:
	call OpenShowBmp
	
	call RestoreScreen
	cmp [BmpLeft], 114
	jne @@Finish
	mov [BmpLeft], 248+25
	mov [BmpTop], 46+9
	jmp @@PrintClock
@@Finish:
	push 2500
	call LoopDelay
	
	mov [roomNum], 2
	call UpdateScreen
	
	mov ax, 1
	int 33h
	
	ret
endp GetOrder
x equ [bp+4]
proc GetOvenX ; push the X of a topping in the toppings room, get the X of the topping in oven room in ax! 
			  ; i calculated a formula to approximate the location. it is:
			  ; OVENX = (X*18/28), then take the differece between the result and the middle, divide it by 8 and add/sub that from the original result, add if right side and sub if left side.
	
	push bp
	mov bp, sp
	
	push dx
	push bx
	push cx
	mov ax, x
	
	mov bx, 18
	xor dx, dx
	mul bx
	mov bx, 28
	div bx
	xor dx, dx
	cmp ax, 71; mid of pizza
	jb @@BelowMid
	mov cx, ax
	sub ax, 71
	mov bx, 8
	div bx
	xor dx, dx
	add ax, cx
	
	; here if above middle
	; ax = new Y value
	jmp @@GotX
@@BelowMid:
	mov bx, 71
	mov cx, ax
	sub bx, ax
	; bx is differece between x of middle and x of topping
	mov ax, bx
	mov bx, 8
	div bx
	xor dx, dx
	sub cx, ax
	mov ax, cx
	
	
@@GotX:
	; ax = new X value
	pop cx
	pop bx
	pop dx
	
	pop bp
	
	ret 2
endp GetOvenX

y equ [bp+4]
proc GetOvenY ; push the Y of a topping in the toppings room, get the Y of the topping in oven room in ax! 
			  ; i calculated a formula to approximate the location. it is:
			  ; OVENY = (Y*29/35), then take the differece between the result and the middle, divide it by 4 and add/sub that from the original result, add if above middle and sub if below middle
	
	push bp
	mov bp, sp
	
	push dx
	push bx
	push cx
	
	mov ax, y
	
	mov bx, 29
	xor dx, dx
	mul bx
	mov bx, 35
	div bx
	xor dx, dx
	cmp ax, 89; mid of pizza
	ja @@BelowMid
	; here if above middle
	mov bx, 89
	mov cx, ax
	sub bx, ax
	; bx is differece between y of middle and y of topping
	mov ax, bx
	mov bx, 4
	div bx
	xor dx, dx
	add ax, cx
	; ax = new Y value
	jmp @@GotY
@@BelowMid:
	mov cx, ax
	sub ax, 89
	mov bx, 4
	div bx
	xor dx, dx
	sub cx, ax
	mov ax, cx
	
	
@@GotY:
	pop cx
	pop bx
	pop dx
	
	pop bp
	
	ret 2
endp GetOvenY

proc HowToPlayClick
	
	push 199
	push 319
	push 179
	push 260
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@Finish
	
	mov [roomNum], 0
	call UpdateScreen
	
	
@@Finish:
	ret
endp HowToPlayClick
proc IntoOven ; when clicked into oven, comes here
	
	mov [roomNum], 4 ; 
	mov [ovenStage], 1 ; sets oven stage to 1 in order to make sure a pizza is printed and start clocks to stage up
	call UpdateScreen
	
	
	ret
endp IntoOven

x1 equ [bp+4]
y1 equ [bp+6]
x2 equ [bp+8]
y2 equ [bp+10]
x3 equ [bp+12]
y3 equ [bp+14] ; PUSH ORDER: y3,x3,y2,x2,y1,x1
proc IsIn ; check if x1,y1 is in the rect within x2,y2 and x3,y3
		  ; x2,y2 is the top left corner
		  ; x3,y3 is the bottom right corner
		  ; x1,y1 is the point you would like to check
		  
		  ; di -> 1 if true, 0 if false.
	
	push bp
	mov bp, sp
	
	push ax
	
	xor di, di
	
	mov ax, x2
	cmp x1, ax
	jb @@False
	
	mov ax, x3
	cmp x1, ax
	ja @@False
	
	mov ax, y2
	cmp y1, ax
	jb @@False
	
	mov ax, y3
	cmp y1, ax
	ja @@False
	
	inc di
	
@@False:
	pop ax
	
	pop bp
	
	ret 12
endp IsIn

mili equ [bp+4]
proc LoopDelay ; push milisec amount to wait
	
	push bp
	mov bp, sp
	
	push cx 
	mov cx, mili
	
@@Self1:
	push cx
	mov cx,3000
@@Self2:
	loop @@Self2
	pop cx 
	loop @@Self1
	pop cx
	
	pop bp
	ret 2
endp LoopDelay

proc MakePizza ; comes here when clicked the "MAKE PIZZA" button
	
	mov [pizza], 1 ; to say that theres a pizza
	mov [roomNum], 5 ; to switch to toppings with pizza room
	call UpdateScreen
	
	ret
endp MakePizza
 
proc Mouse far ; comes here when there is any click!
	
	
	shr cx, 1
	dec dx
	
	cmp ax, 1
	je @@NotClick
	mov [hasClicked], 1
	jmp @@Cont
@@NotClick:
	mov [hasClicked], 0
@@Cont:
	cmp [roomNum], 0 ; checks which room to handle (which one is the player in) and what situation needs handling (click or move)
	je @@Start
	cmp [roomNum], 1
	je @@Credits
	cmp [roomNum], 2
	je @@Customers
	cmp [roomNum], 3
	je @@Toppings
	cmp [roomNum], 5
	je @@ToppingsWithPizza
	cmp [roomNum], 8
	je @@HowToPlay
	cmp [roomNum], 4
	je @@Oven
	jmp @@FinishMouse
	
@@Oven:
	cmp [hasClicked], 1
	jne @@OvenMove
	call OvenClick
	jmp @@FinishMouse
@@OvenMove:
	jmp @@FinishMouse
	
@@Start: ; start room: check for press and move, if move go to @@StartMove
	
	cmp [hasClicked], 1
	jne @@StartMove
	call StartClick ; call to StartClick if clicked
	jmp @@FinishMouse
@@StartMove:
	jmp @@FinishMouse
	

	
@@Credits: ; credits roomL check for press and move, if move go to @@CreditsMove
	cmp [hasClicked], 1
	jne @@CreditsMove
	call CreditsClick ; call to CreditsClick if clicked
	jmp @@FinishMouse
@@CreditsMove:
	jmp @@FinishMouse
	
@@Customers: ; customers room: check for press and move, if move go to @@CustomersMove
	cmp [hasClicked], 1
	jne @@CustomersMove
	call CustomersClick ; call to CustomersClick if clicked
	jmp @@FinishMouse
@@CustomersMove:
	jmp @@FinishMouse

@@Toppings: ; toppings room: check for press and move
	cmp [hasClicked], 1
	jne @@ToppingsMove
	call ToppingsClick ; if clicked call to ToppingsClick
	jmp @@FinishMouse
@@ToppingsMove:
	jmp @@FinishMouse
	
@@ToppingsWithPizza: ; toppings with pizza room: version on the toppings room but with different buttons and ability to grab toppings
	cmp [hasClicked], 1
	jne @@ToppingsWithPizzaMove
	call ToppingsWithPizzaClick ; call to ToppingsWithPizzaClick if clicked
	jmp @@FinishMouse
@@ToppingsWithPizzaMove:
	call ToppingsMove ; call to ToppingsMove if moved
	jmp @@FinishMouse
@@HowToPlay:
	cmp [hasClicked], 0
	je @@FinishMouse
	call HowToPlayClick
@@FinishMouse:

	retf
endp Mouse

proc MoveArrayToLeft ; moves all non zero elements in a word array sized 16*3 to the left (toppingsList)
	
	push si
	push di
	push cx
	push ax
	
	mov si, offset toppingsList
	mov di, offset toppingsListCopy
	mov cx, 16*3
	
@@LoopCopy:
	cmp [word si], 0
	jne @@CopyValue
	add si, 2
	loop @@LoopCopy
	
	mov cx, 16*3
	mov si, offset toppingsList
	mov di, offset toppingsListCopy
	jmp @@CopyArray
	
@@CopyValue:
	mov ax, [word si]
	mov [di], ax
	add si, 2
	add di, 2
	loop @@LoopCopy
	mov cx, 16*3
	mov si, offset toppingsList
	mov di, offset toppingsListCopy
@@CopyArray:
	mov ax, [di]
	mov [si], ax
	mov [word di], 0
	add si, 2
	add di, 2
	loop @@CopyArray
	
	pop ax
	pop cx
	pop di
	pop si
	
    ret
endp MoveArrayToLeft

proc OvenAmount ; puts a value in [desiredCookStage]. chances for each value are below.	
				; chances are more rare the more the pizza is cooked, to make the player wait less time between customers.
	
	push ax
	push bx
	
	; CHANCES:
	; 33% for 2: 1 - 32
	; 20% for 3: 33 - 52
	; 15% for 4: 53 - 67
	; 10% for 5: 68 - 77
	; 8% for 6: 78 - 85
	; 7% for 7: 86 - 92
	; 4% for 8: 93 - 96
	; 3% for 9: 97 - 99
	;
	mov bl, 1
	mov bh, 99
	call RandomByCs
	
	cmp ax, 32
	jbe @@Two
	cmp ax, 52
	jbe @@Three
	cmp ax, 67
	jbe @@Four
	cmp ax, 77
	jbe @@Five
	cmp ax, 85
	jbe @@Six
	cmp ax, 92
	jbe @@Seven
	cmp ax, 96
	jbe @@Eight
	; according to the number rolled, puts a value in [desiredCookStage]
	mov [desiredCookStage], 9
	jmp @@Finish
@@Two:
	mov [desiredCookStage], 2
	jmp @@Finish
@@Three:
	mov [desiredCookStage], 3
	jmp @@Finish
@@Four:
	mov [desiredCookStage], 4
	jmp @@Finish
@@Five:
	mov [desiredCookStage], 5
	jmp @@Finish
@@Six:
	mov [desiredCookStage], 6
	jmp @@Finish
@@Seven:
	mov [desiredCookStage], 7
	jmp @@Finish
@@Eight:
	mov [desiredCookStage], 8
@@Finish:
	pop bx
	pop ax
	
	ret
endp OvenAmount

proc OvenClick ; comes here when clicked in oven
	
	call Buttons
	cmp di, 1
	je @@Finish
	cmp [ovenStage], 0
	je @@Finish
	
	push 178
	push 306
	push 164
	push 246
	push dx
	push cx
	call IsIn
	cmp di, 1
	jne @@Finish ; check if clicked finish button
	call Serve
	
@@Finish:
	ret
endp OvenClick
 
proc PrintCustomer ; prints the customer on the screen, make sure only called in the customers room
	
	cmp [roomNum], 6
	je @@InServe
	cmp [roomNum], 7
	je @@To_InOrder
	cmp [orderTake], 1
	je @@To_OrderTaken
	mov [BmpLeft], 76
	mov [BmpTop], 89
	mov [BmpColSize], CUSTOMER_WIDTH
	mov [BmpRowSize], CUSTOMER_HEIGHT
	mov [ignoreColor], 177 ; good location, color, width and height
	
	cmp [customerType], 1 ; check type and mov dx the correct offset
	je @@To_Matan
	cmp [customerType], 2
	je @@To_Mosseri
	cmp [customerType], 3
	je @@To_Amos
	cmp [customerType], 4
	je @@To_Eran
	cmp [customerType], 5
	je @@To_Boobin
	jmp @@Finish
	
@@To_InOrder:
	jmp @@InOrder
@@To_OrderTaken:
	jmp @@OrderTaken
	
@@InServe:
	mov [BmpLeft], 118
	mov [BmpTop], 41
	mov [BmpColSize], SERVE_CUSTOMER_WIDTH
	mov [BmpRowSize], SERVE_CUSTOMER_HEIGHT
	
	mov [ignoreColor], 183
	cmp [customerType], 1
	je @@To_MatanServe
	cmp [customerType], 2
	je @@To_MosseriServe
	cmp [customerType], 3
	je @@To_AmosServe
	cmp [customerType], 4
	je @@To_EranServe
	cmp [customerType], 5
	je @@To_BoobinServe
	jmp @@Finish



@@To_Matan:
	jmp @@Matan
@@To_MatanServe:
	jmp @@MatanServe
@@To_Mosseri:
	jmp @@Mosseri
@@To_MosseriServe:
	jmp @@MosseriServe
@@To_Amos:
	jmp @@Amos
@@To_AmosServe:
	jmp @@AmosServe
@@To_Eran:
	jmp @@Eran
@@To_EranServe:
	jmp @@EranServe
@@To_Boobin:
	jmp @@Boobin
@@To_BoobinServe:
	jmp @@BoobinServe
@@InOrder:
	mov [BmpLeft], 165
	mov [BmpTop], 37
	mov [BmpColSize], SERVE_CUSTOMER_WIDTH
	mov [BmpRowSize], SERVE_CUSTOMER_HEIGHT
	mov [ignoreColor], 183
	cmp [customerType], 1
	je @@MatanServe
	cmp [customerType], 2
	je @@MosseriServe
	cmp [customerType], 3
	je @@AmosServe
	cmp [customerType], 4
	je @@To_EranServe
	cmp [customerType], 5
	je @@To_BoobinServe
	jmp @@Finish
	
@@OrderTaken:
	mov [BmpLeft], 118
	mov [BmpTop], 44
	mov [BmpColSize], ORDER_CUSTOMER_WIDTH
	mov [BmpRowSize], ORDER_CUSTOMER_HEIGHT
	mov [ignoreColor], 177
	cmp [customerType], 1
	je @@MatanOrder
	cmp [customerType], 2
	je @@MosseriOrder
	cmp [customerType], 3
	je @@AmosOrder
	cmp [customerType], 4
	je @@EranOrder
	cmp [customerType], 5
	je @@BoobinOrder
	jmp @@Finish
	
@@MatanServe:
	mov dx, offset MatanServe
	jmp @@Print
@@Matan:
	mov dx, offset matan
	jmp @@Print
@@MatanOrder:
	mov dx, offset matanOrder
	jmp @@Print
	
@@Mosseri:
	mov dx, offset mosseri
	jmp @@Print
@@MosseriServe:
	mov dx, offset mosseriServe
	jmp @@Print
@@MosseriOrder:
	mov dx, offset mosseriOrder
	jmp @@Print

@@Amos:
	mov dx, offset amos
	jmp @@Print
@@AmosServe:
	mov dx, offset amosServe
	jmp @@Print
@@AmosOrder:
	mov dx, offset amosOrder
	jmp @@Print

@@Eran:
	mov dx, offset eran
	jmp @@Print
@@EranServe:
	mov dx, offset eranServe
	jmp @@Print
@@EranOrder:
	mov dx, offset eranOrder
	jmp @@Print

@@Boobin:
	mov dx, offset boobin
	jmp @@Print
@@BoobinServe:
	mov dx, offset boobinServe
	jmp @@Print
@@BoobinOrder:
	mov dx, offset boobinOrder
	
@@Print:
	call OpenShowBmpIgnore
	
@@Finish:
	ret
endp PrintCustomer

x equ [bp+4]
y equ [bp+6]
slicesToPrint equ [bp+8]
proc PrintLocation ; prints the location of which slices need to be topped in the order ticket using and x,y, slicesToPrint parameters. see how slices work in [desiredToppingsLocations] descrption i wrote in dataseg
	
	push bp
	mov bp, sp
	
	push ax
	push si
	push cx
	push bx
	push dx
	
	mov [BmpColSize], SMALL_SLICE_WIDTH
	mov [BmpRowSize], SMALL_SLICE_HEIGHT
	
	mov ax, slicesToPrint
	mov cx, 4
	
@@PrintSlices:
	cmp al, 1000b
	jae @@TopLeft
	cmp al, 0100b
	jae @@Bottomleft
	cmp al, 0010b
	jae @@BottomRight
	cmp al, 0001b
	jae @@TopRight
	jmp @@Finish
	
@@TopLeft:
	mov bx, x
	mov [BmpLeft], bx
	mov bx, y
	mov [BmpTop], bx
	mov dx, offset sliceTLPic
	call OpenShowBmp
	sub al, 1000b
	jmp @@PrintSlices
@@BottomLeft:
	mov bx, x
	mov [BmpLeft], bx
	mov bx, y
	add bx, 6
	mov [BmpTop], bx
	mov dx, offset sliceBLPic
	call OpenShowBmp
	sub al, 0100b
	jmp @@PrintSlices
@@BottomRight:
	mov bx, x
	add bx, 6
	mov [BmpLeft], bx
	mov bx, y
	add bx, 6
	mov [BmpTop], bx
	mov dx, offset sliceBRPic
	call OpenShowBmp
	sub al, 0010b
	jmp @@PrintSlices
@@TopRight:
	mov bx, x
	add bx, 6
	mov [BmpLeft], bx
	mov bx, y
	mov [BmpTop], bx
	mov dx, offset sliceTRPic
	call OpenShowBmp
	sub al, 0001b
	jmp @@PrintSlices
	
@@Finish:
	pop dx
	pop bx
	pop cx
	pop si
	pop ax
	
	pop bp
	
	ret 6
endp PrintLocation

x equ [bp+4]
y equ [bp+6]
numPrint equ [bp+8]
proc PrintNumber ; prints a graphic bmp of the number pushed 0-9 in the position pushed
	
	push bp
	mov bp, sp
	
	push ax
	push bx
	push dx
	
	mov ax, x
	mov [BmpLeft], ax
	mov ax, y
	mov [BmpTop], ax
	mov [BmpColSize], NUM_WIDTH
	mov [BmpRowSize], NUM_HEIGHT
	
	mov bl, numPrint

	
	cmp bl, 1
	je @@One
	cmp bl, 2
	je @@Two
	cmp bl, 3
	je @@Three
	cmp bl, 4
	je @@Four
	cmp bl, 5
	je @@Five
	cmp bl, 6
	je @@Six
	cmp bl, 7
	je @@Seven
	cmp bl, 9
	je @@Nine
	cmp bl, 0
	je @@Zero
	jmp @@Eight
@@One:
	mov dx, offset num1
	jmp @@Print
@@Two:
	mov dx, offset num2
	jmp @@Print
@@Three:
	mov dx, offset num3
	jmp @@Print
@@Four:
	mov dx, offset num4
	jmp @@Print
@@Five:
	mov dx, offset num5
	jmp @@Print
@@Six:
	mov dx, offset num6
	jmp @@Print
@@Seven:
	mov dx, offset num7
	jmp @@Print
@@Eight:
	mov dx, offset num8
	jmp @@Print
@@Nine:
	mov dx, offset num9
	jmp @@Print
@@Zero:
	mov dx, offset num0
	
@@Print:
	cmp [roomNum], 6
	je @@PrintIgnore
	call OpenShowBmp
	jmp @@Finish

@@PrintIgnore:
	
	call OpenShowBmpIgnore
	
@@Finish:
	pop dx
	pop bx
	pop ax
	
	pop bp
	
	ret 6
endp PrintNumber

proc PrintOrder ; prints the order ticket with the topping amounts, locations and oven stage

	cmp [roomNum], 5
	je @@PrintedBase
	mov [BmpLeft], 248
	mov [BmpTop], 46
	mov [BmpColSize], ORDER_WIDTH
	mov [BmpRowSize], ORDER_HEIGHT
	mov dx, offset orderPic ; empty order ticket
	call OpenShowBmp
@@PrintedBase:
	mov si, offset desiredToppings
	mov cl, [si]
	
	mov di, 48
	mov dx, 47
@@PrintToppingsOnOrder:
	
	add di, 21
	add dx, 21
	
	cmp cl, 0 ; check if there are any toppings
	je @@PrintTimer
	inc si
	
	cmp [byte si], 0 ; check if the topping should be on the pizza
	jne @@Cont
	
	jmp @@PrintToppingsOnOrder

@@Cont:
	mov al, [byte si]
	xor ah, ah
	push ax
	push di
	push 269
	
	call PrintNumber ; prints the amount of topping 
	mov ax, si
	
	push si
	
	sub si, offset desiredToppings
	add si, offset desiredToppingsLocations
	dec si
	
	mov bl, [byte si]
	xor bh, bh
	push bx
	push dx
	push 250
	call PrintLocation ; prints the location of the topping
	mov ax, si
	pop si
	loop @@PrintToppingsOnOrder ; loops
@@PrintTimer: ; prints the timer according to [desiredCookStage]
	mov [BmpLeft], 248+25
	mov [BmpTop], 46+9
	mov [BmpColSize], ORDER_TIMER_WIDTH
	mov [BmpRowSize], ORDER_TIMER_HEIGHT
	
	cmp [desiredCookStage], 2
	je @@Two
	cmp [desiredCookStage], 3
	je @@Three
	cmp [desiredCookStage], 4
	je @@Four
	cmp [desiredCookStage], 5
	je @@Five
	cmp [desiredCookStage], 6
	je @@Six
	cmp [desiredCookStage], 7
	je @@Seven
	cmp [desiredCookStage], 8
	je @@Eight
	
	mov dx, offset clockStage9
	jmp @@PrintClock
@@Two:
    mov dx, offset clockStage2
    jmp @@PrintClock
@@Three:
    mov dx, offset clockStage3
    jmp @@PrintClock
@@Four:
    mov dx, offset clockStage4
    jmp @@PrintClock
@@Five:
    mov dx, offset clockStage5
    jmp @@PrintClock
@@Six:
    mov dx, offset clockStage6
    jmp @@PrintClock
@@Seven:
    mov dx, offset clockStage7
    jmp @@PrintClock
@@Eight:
    mov dx, offset clockStage8
@@PrintClock:
	call OpenShowBmp
@@Finish:
	
	call RestoreScreen
	
	ret
endp PrintOrder

proc PrintPizzaInOven ; prints the pizza in the oven according to the cook stage
	
	push dx
	push cx
	
	mov [BmpLeft], 0
	mov [BmpTop], 41
	mov [BmpColSize], PIZZA_STAGE_WIDTH
	mov [BmpRowSize], PIZZA_STAGE_HEIGHT
	
	cmp [ovenStage], 1
	je @@Stage1
	cmp [ovenStage], 2
	je @@Stage2
	cmp [ovenStage], 3
	je @@Stage3
	cmp [ovenStage], 4
	je @@Stage4
	cmp [ovenStage], 5
	je @@Stage5
	cmp [ovenStage], 6
	je @@Stage6
	cmp [ovenStage], 7
	je @@Stage7
	cmp [ovenStage], 8
	je @@Stage8
	mov dx, offset cookStage9
	jmp @@PrintPizza

@@Stage1:
	mov dx, offset cookStage1
	jmp @@PrintPizza
@@Stage2:
	mov dx, offset cookStage2
	jmp @@PrintPizza
@@Stage3:
	mov dx, offset cookStage3
	jmp @@PrintPizza
@@Stage4:
	mov dx, offset cookStage4
	jmp @@PrintPizza
@@Stage5:
	mov dx, offset cookStage5
	jmp @@PrintPizza
@@Stage6:
	mov dx, offset cookStage6
	jmp @@PrintPizza
@@Stage7:
	mov dx, offset cookStage7
	jmp @@PrintPizza
@@Stage8:
	mov dx, offset cookStage8
@@PrintPizza:
	mov [ignoreColor], 177
	call OpenShowBmpIgnore
	cmp [toppingCount], 0 ; check if there are any toppings
	je @@Finish
	mov si, offset toppingsList
	mov cl, [toppingCount]
	xor ch, ch
@@LoadOvenToppings: ; uses GetOvenX and GetOvenY to print the topping in the correct location
	
	push [si+4]
	call GetOvenY
	push ax
	
	push [si+2]
	call GetOvenX
	push ax
	
	push [si]
	call PrintTopping
	
	add si, 6
	
	loop @@LoadOvenToppings ; loops for the amount of toppings
@@Finish:	
	pop cx
	pop dx
	
	ret
endp PrintPizzaInOven

proc PrintTip
	
	mov [BmpLeft], 107
	mov [BmpTop], 9
	mov [BmpColSize], BUBBLE_WIDTH
	mov [BmpRowSize], BUBBLE_HEIGHT
	mov dx, offset bubblePic
	call OpenShowBmp
	
	call RestoreScreen
	mov [ignoreColor], 255
	
	mov ax, [tip]
	mov bl, 100
	div bl
	mov bx, ax
	xor ah, ah
	push ax
	
	push 16
	push 121
	
	push 500
	call LoopDelay
	
	call PrintNumber
	call RestoreScreen
	push 500
	call LoopDelay
	
	mov ax, bx
	mov al, ah
	xor ah, ah
	mov bl, 10
	div bl
	mov bl, ah
	xor ah, ah
	push ax
	push 16
	push 130
	call PrintNumber
	call RestoreScreen
	push 500
	call LoopDelay
	
	mov al, bl
	push ax
	push 16
	push 136
	call PrintNumber
	call RestoreScreen
	ret
endp PrintTip
kind equ [bp+4]
x equ [bp+6]
y equ [bp+8]
proc PrintTopping ; push y, x, kind and prints the topping. checks room because if in oven room will print it smaller (because pizza is smaller visually there).
	
	push bp
	mov bp, sp
	
	push ax
	push dx
	push bx
	
	mov ax, 2
	int 33h
	
	mov ax, x
	mov [BmpLeft], ax
	mov ax, y
	mov [BmpTop], ax
	
	cmp [roomNum], 4 ; oven is smaller toppings
	je @@SmallToppings
	
	mov [BmpColSize], TOPPING_WIDTH
	mov [BmpRowSize], TOPPING_HEIGHT
	xor bx, bx ; bx =0, indicating big toppings
@@Cont:
	mov ax, kind
	
	cmp ax, 1
	je @@LoadPepperoni
	cmp ax, 2
	je @@LoadOlive
	cmp ax, 3
	je @@LoadMushroom
	cmp ax, 4
	je @@LoadAnchovie
	jmp @@Pepper
	
@@SmallToppings:
	mov [BmpColSize], OVEN_TOPPING_WIDTH
	mov [BmpRowSize], OVEN_TOPPING_HEIGHT
	mov bx, 1 ; bx = 1, indicating small toppings
	jmp @@Cont
@@Pepper:
	mov [ignoreColor], 232
	cmp bx, 1
	je @@SmallPepper
	mov dx, offset pepperPic
	jmp @@Print
@@SmallPepper:
	mov dx, offset smallPepperPic
	jmp @@Print
@@LoadPepperoni:
	mov [ignoreColor], 177
	cmp bx, 1
	je @@SmallPepperoni
	mov dx, offset pepperoniPic
	jmp @@Print
@@SmallPepperoni:
	mov dx, offset smallPepperoniPic
	jmp @@Print
@@LoadOlive:
	mov [ignoreColor], 177
	cmp bx, 1
	je @@SmallOlive
	mov dx, offset olivePic
	jmp @@Print
@@SmallOlive:
	mov dx, offset smallOlivePic
	jmp @@Print
@@LoadMushroom:
	mov [ignoreColor], 177
	cmp bx, 1
	je @@SmallMushroom
	mov dx, offset mushroomPic
	jmp @@Print
@@SmallMushroom:
	mov dx, offset smallMushroomPic
	jmp @@Print
@@LoadAnchovie:
	mov [ignoreColor], 177
	cmp bx, 1
	je @@SmallAnchovie
	mov dx, offset anchoviePic
	jmp @@Print
@@SmallAnchovie:
	mov dx, offset smallAnchoviePic
@@Print:
	call OpenShowBmpIgnore
	
	
	mov ax, 1
	int 33h
	
	pop bx
	pop dx
	pop ax
	
	pop bp
	ret 6
endp PrintTopping

proc ReleaseTopping ; adds the topping to the list in the dataseg (see toppingsList in dataseg), 
	
	call ToppingsMove
	call AddToppingToList
	
	mov ax, 1
	int 33h
	
	mov [topping], 0 ; reset topping held
	
	ret
endp ReleaseTopping

proc Reset ; will reset all values (useful when pizza served)
	
	mov [ovenStage],0
	mov [miliCounter], 0
	mov [orderTake], 0
	mov [timesWalked], 0
	
	mov cx, 16*3
	mov si, offset toppingsList
	dec si
@@LoopReset:
	add si, cx
	mov [byte si], 0
	sub si, cx
	loop @@LoopReset
	
	mov [toppingCount], 0
	mov cx, 6
	mov si, offset desiredToppings
	dec si
@@LoopReset2:
	add si, cx
	mov [byte si], 0
	sub si, cx
	loop @@LoopReset2
	
	mov si, offset desiredToppingsLocations
	dec si
	mov cx, 5
@@LoopReset3:
	add si, cx
	mov [byte si], 0
	sub si, cx
	loop @@LoopReset3
	
	mov cx, 6
	mov si, offset pizza
	dec si
@@LoopReset4:
	add si, cx
	mov [byte si], 0
	sub si, cx
	loop @@LoopReset4
	
	mov si, offset ToppingsLocations
	dec si
	mov cx, 5
@@LoopReset5:
	add si, cx
	mov [byte si], 0
	sub si, cx
	loop @@LoopReset5
	

	mov [miliCounter2], 0
	
	xor ax, ax
	mov [word timeToMake], ax
	mov [word timeToMake+2], ax
	
	mov [customerType], 0
	
	
	call UpdateScreen
	ret
endp Reset

proc RestoreScreen

	push es
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push ds
	
	mov ax, 2
	int 33h
	
    mov ax, 0A000h
    mov es, ax

    mov ax, SCREEN
    mov ds, ax
    xor si, si
    xor di, di

    mov cx, 320 * 200
    rep movsb
	
	
	mov ax, 1
	int 33h
	
    pop ds
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
	pop es
	
    ret
endp RestoreScreen

proc SaveBackupScreen

    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push ds

    mov ax, BACKUPSCREEN
    mov es, ax

    mov ax, 0A000h
    mov ds, ax
    xor si, si
    xor di, di

    mov cx, 320 * 200
    rep movsb

    pop ds
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

	
    ret
endp SaveBackupScreen

proc RestoreBackupScreen

	
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push ds

    mov ax, SCREEN
    mov es, ax

    mov ax, BACKUPSCREEN
    mov ds, ax
    xor si, si
    xor di, di

    mov cx, 320 * 200
    rep movsb

    pop ds
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

	
    ret
endp RestoreBackupScreen

proc Serve
	
	call CalculateTip
	mov [roomNum], 6
	call UpdateScreen
	push 3000
	call LoopDelay
	mov [roomNum], 2
	call Reset
	
	ret
endp Serve

proc  SetGraphic
	mov ax,13h   ; 320 X 200 
				 ;Mode 13h is an IBM VGA BIOS mode. It is the specific standard 256-color mode 
	int 10h
	ret
endp 	SetGraphic

proc StartClick ; comes here when clicked in start room
	
	push 186
	push 200
	push 170
	push 116
	push dx
	push cx
	call IsIn ; check if clicked the "Credits" button
	cmp di, 0 ; if false, skip
	je @@NotCredits
	
	mov [roomNum], 1 ; 1 is for credits room
	
	call UpdateScreen
	jmp @@FinishClick
	
@@NotCredits: ; here if player didnt press "CREDITS", so check for start game
	push 143
	push 199
	push 127
	push 116
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@NotStart
	mov [roomNum], 2 ; 2 is for customers room
	call UpdateScreen
	jmp @@FinishClick
@@NotStart:
	push 164
	push 200
	push 148
	push 116
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@NotHelp
	mov [roomNum], 8
	call UpdateScreen
	jmp @@FinishClick
	
@@NotHelp:
	push 29
	push 317
	push 3
	push 286
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@FinishClick
	call ExitGame
@@FinishClick:
	ret
endp StartClick

proc ToppingsAmount ; puts in [desiredToppings] amounts of toppings and in [desiredToppingsLocations] the location of toppings (see in dataseg)
	
	push ax
	push bx
	push cx
	push dx
	push di
	push si
	
	mov cx, 5
	mov si, offset desiredToppings
	mov di, 16 ; make sure topping amount is smaller than 16 (max topping count per pizza)
	mov dx, 1 ; topping kind
	
@@LoopToppings:
	mov bl, 0
	mov bh, 2
	call RandomByCs ; 66% chance for a topping to be in the pizza
	cmp ax, 0 
	jne @@IsOnPizza
	; if its not on the pizza
	push si
	
	mov si, offset desiredToppingsLocations
	dec si
	add si, dx
	mov [byte si], 0
	; move to the location 0
	pop si
	
	inc dx
	cmp dx, 6 ; check if went through all kinds of toppings
	jae @@To_Done
	loop @@LoopToppings
@@To_Done:
	jmp @@Done

@@IsOnPizza:
	inc [desiredToppings] ; holds the amount of kinds of toppings the pizza includes
	
	mov bl, 2
	mov bh, 8
	call RandomByCs ; ax will be amount of topping
	cmp di, ax
	jl @@DiffToppingAmount
	jmp @@Cont
	
@@DiffToppingAmount: ; if 16 is greater, make sure that this will be the last topping and the amount will sum up the toppings to 16
	mov ax, di
@@Cont:
	sub di, ax
	add si, dx
	mov [si], al
	sub si, dx
	
	push cx
	push si
	
	mov si, offset desiredToppingsLocations
	dec si
	add si, dx
@@BeginChooseSlices:
	mov cx, 4
@@ChooseSlices:
	mov bl, 0
	mov bh, 1
	call RandomByCs ; will this slice be? 50%
	cmp ax, 1
	je @@IncludeSlice
	loop @@ChooseSlices
	jmp @@FinishedAllSlices
@@IncludeSlice:
	cmp cx, 4
	je @@MSB
	cmp cx, 3
	je @@MSB1
	cmp cx, 2
	je @@MSB2
	
	add [byte si], 0001b
	jmp @@FinishSlice
@@To_LoopToppings:
	jmp @@LoopToppings
@@MSB:
	add [byte si], 1000b
	jmp @@FinishSlice
@@MSB1:
	add [byte si], 0100b
	jmp @@FinishSlice
@@MSB2:
	add [byte si], 0010b
	jmp @@FinishSlice
	; see DATASEG to understand how slices work.
@@FinishSlice:
	loop @@ChooseSlices
@@FinishedAllSlices:
	
	cmp [byte si], 0
	je @@BeginChooseSlices ; if none were selected, do it again.
	pop si
	pop cx
	inc dx
	
	cmp di, 0
	jle @@Done
	
	; only loop again if there can still be toppings, if not already went through all toppings
	
	loop @@To_LoopToppings
	
@@Done:
	pop si
	pop di
	pop dx
	pop cx
	pop bx
	pop ax
	
	ret
endp ToppingsAmount

proc ToppingsClick ; comes here when clicking in the toppings room
	
	call Buttons
	cmp di, 1
	je @@Finish ; button already pressed, no need to check for anything else.
	
	
	cmp [topping], 0
	je @@CheckPizza
	; here if already holding a topping
	
	
	jmp @@Finish
@@CheckPizza:
	cmp [pizza], 1
	je @@Finish
	
	; here, check if pressed "MAKE PIZZA"
	push 179
	push 309
	push 165
	push 252
	push dx
	push cx
	call IsIn
	cmp di, 1
	jne @@Finish
	cmp [orderTake], 0
	je @@Finish
	call MakePizza
	jmp @@Finish
	


	
	
@@Finish:
	
	ret
endp ToppingsClick
 
proc ToppingsMove ; comes here when moving in the toppings with pizza room
	
	cmp [topping], 0 ; check if holding a topping and if not dont do anything and just exit the procedure
	je @@Finish
	
	
	
	call RestoreBackupScreen ; erases the topping off the screen
	
	
	push cx
	push dx
	push ax
	
	sub dx, 5
	sub cx, 5
	
	push dx
	push cx
	
	mov al, [topping]
	xor ah, ah
	push ax
	
	call PrintTopping
	
	call RestoreScreen
	pop ax
	pop dx
	pop cx
@@Finish:
	ret
endp ToppingsMove


proc ToppingsWithPizzaClick ; comes here when clicking in the toppings with pizza room.
	call Buttons
	cmp di, 1
	je @@To_Finish ; checks if clicked in the righttop side buttons, if yes leave the proceedure
	cmp [topping], 0
	jne @@To_ClickWithTopping
	; only come here if there isnt a topping held
	push 179
	push 309
	push 167
	push 253
	push dx
	push cx
	call IsIn
	cmp di, 1
	jne @@CheckToppings
	; here if clicked INTO OVEN
	
	call IntoOven
	
@@To_Finish:
	jmp @@Finish
@@To_ClickWithTopping:
	jmp @@ClickWithTopping	
@@CheckToppings: ; checks if clicked any topping and updates [topping] accordingly
	
	cmp [toppingCount], 16
	je @@To_CheckClickToppingInPizza
	
	push 184
	push 55
	push 144
	push 21
	push dx
	push cx
	call IsIn ; check if clicked pepperoni
	cmp di, 0
	je @@NotPepperoni
	
	push ax
	
	mov ax, 2
	int 33h
	
	call SaveBackupScreen
	
	
	
	
	pop ax
	
	mov [topping], 1
	jmp @@To_Finish

@@To_CheckClickToppingInPizza:
	jmp @@CheckClickToppingInPizza
@@NotPepperoni:
	push 199
	push 94
	push 161
	push 63
	push dx
	push cx
	call IsIn ; check if cicked olives
	cmp di, 0
	je @@NotOlives
	mov [topping], 2
	push ax
	
	mov ax, 2
	int 33h
	
	call SaveBackupScreen
	
	pop ax
	jmp @@Finish

@@ClickWithTopping: ; here if clicked with a topping held.
	
	push 157
	push 164
	push 57
	push 65
	push dx
	push cx
	call IsIn ; check if clicked in pizza
	cmp di, 1
	je @@ReleaseTopping
	mov [topping], 0
	mov ax, 1
	int 33h
	call UpdateScreen
	jmp @@Finish
@@ReleaseTopping:
	call ReleaseTopping ; if yes, release the topping
	jmp @@Finish
	

@@NotOlives:
	push 199
	push 135
	push 166
	push 98
	push dx
	push cx
	call IsIn ; check if clicked mushrooms
	cmp di, 0
	je @@NotMushrooms
	push ax
	
	mov ax, 2
	int 33h
	
	call SaveBackupScreen
	
	pop ax
	mov [topping], 3
	jmp @@Finish

@@NotMushrooms:
	push 199
	push 175
	push 161
	push 140
	push dx
	push cx
	call IsIn ; check if clicked anchovies
	cmp di, 0
	je @@NotAnchovies
	mov [topping], 4
	push ax
	
	mov ax, 2
	int 33h
	
	call SaveBackupScreen
	
	
	pop ax
	jmp @@Finish
@@NotAnchovies:
	push 184
	push 212
	push 146
	push 177
	push dx
	push cx
	call IsIn ; check if clicked peppers
	cmp di, 0
	je @@CheckClickToppingInPizza
	mov [topping], 5
	push ax
	
	mov ax, 2
	int 33h
	
	call SaveBackupScreen
	
	pop ax
	jmp @@Finish
	
@@CheckClickToppingInPizza:
	push 162
	push 169
	push 51
	push 60
	push dx
	push cx
	call IsIn
	cmp di, 0
	je @@Finish
	call ClickTopping
	
@@Finish:
	
	ret
endp ToppingsWithPizzaClick
 
proc UpdateScreen ; will update the screen according to the roomNum in memory and other factors, like if theres a customer, if there is a pizza in the oven etc
				  ; 0 is for start
				  ; 1 is for credits
				  ; 2 is for customers
				  ; 3 is for toppings
				  ; 4 is for oven
				  ; 5 is for toppings with pizza
				  
	push ax
	push dx
	push si
	push cx
	push di
	
	mov ax, 2
	int 33h
	
	mov al, [roomNum]
	
	cmp al, 0
	je @@Start
	cmp al, 1
	je @@To_Credits
	cmp al, 2
	je @@To_Customers
	cmp al, 3
	je @@To_Toppings
	cmp al, 5
	je @@To_Toppings2
	cmp al, 6
	je @@To_Serve
	cmp al, 7
	je @@To_Order
	cmp al, 8
	je @@To_HowToPlay
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize] ,BMP_HEIGHT
	mov dx, offset ovenPic
	call OpenShowBmp
	
	cmp [ovenStage], 0
	je @@To_Finish
	call PrintPizzaInOven
	
	mov [BmpLeft], 246
	mov [BmpTop], 164
	mov [BmpColSize], TAKEORDERBUTTON_WIDTH
	mov [BmpRowSize], TAKEORDERBUTTON_HEIGHT
	mov dx, offset finishButtonPic
	call OpenShowBmp
	jmp @@To_Finish
	
@@To_Credits:
	jmp @@Credits
@@To_Customers:
	jmp @@Customers
@@To_Toppings:
	jmp @@Toppings
	
@@Start:
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize] ,BMP_HEIGHT
	mov dx, offset bannerPic
	call OpenShowBmp
	jmp @@Finish
	
@@To_Toppings2:
	jmp @@Toppings2
@@To_Serve:
	jmp @@Serve
@@To_Order:
	jmp @@Order
@@To_HowToPlay:
	jmp @@HowToPlay
	
@@Credits:
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize] ,BMP_HEIGHT
	mov dx, offset creditsPic
	call OpenShowBmp
	
@@To_Finish:
	jmp @@Finish
	
@@Customers:
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize] ,BMP_HEIGHT
	mov dx, offset customersPic
	call OpenShowBmp
	
	cmp [customerType], 0
	je @@To_Finish
	
	call PrintCustomer
	cmp [orderTake], 1
	je @@To_Finish
@@PrintedCustomer:
	mov [BmpLeft], 250
	mov [BmpTop], 166
	mov [BmpColSize], TAKEORDERBUTTON_WIDTH
	mov [BmpRowSize], TAKEORDERBUTTON_HEIGHT
	mov dx, offset takeOrderButtonPic
	call OpenShowBmp
	jmp @@Finish


@@Toppings:
	cmp [orderTake], 0
	je @@To_Toppings3
	cmp [ovenStage], 0
	jne @@To_Toppings3
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize] ,BMP_HEIGHT
	mov dx, offset toppingsPic
	call OpenShowBmp
	jmp @@Finish
@@To_Toppings3:
	jmp @@Toppings3
@@Toppings2:
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize] ,BMP_HEIGHT
	mov dx, offset toppingsPic2
	call OpenShowBmp
	cmp [toppingCount], 0
	je @@To_Finish2
	mov cl, [toppingCount]
	xor ch, ch
	mov si, offset toppingsList
	jmp @@LoadToppings
	
@@Serve:
	mov [BmpLeft], 0
	mov [BmpTop], 0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize], BMP_HEIGHT
	mov dx, offset servePic
	call OpenShowBmp
	call PrintOrder
	call PrintCustomer
	call PrintTip
	jmp @@Finish
@@Order:
	mov [BmpLeft], 0
	mov [BmpTop], 0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize], BMP_HEIGHT
	mov dx, offset orderRoomPic
	call OpenShowBmp
	
	call PrintCustomer
	
	mov [BmpLeft], 248
	mov [BmpTop], 46
	mov [BmpColSize], ORDER_WIDTH
	mov [BmpRowSize], ORDER_HEIGHT
	mov dx, offset orderPic ; empty order ticket
	call OpenShowBmp
@@To_Finish2:
	jmp @@Finish
@@HowToPlay:
	mov [BmpLeft], 0
	mov [BmpTop], 0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize], BMP_HEIGHT
	mov dx, offset howToPlayPic
	call OpenShowBmp
	jmp @@Finish
@@Toppings3:
	mov [BmpLeft],0
	mov [BmpTop],0
	mov [BmpColSize], BMP_WIDTH
	mov [BmpRowSize] ,BMP_HEIGHT
	mov dx, offset toppingsPic3
	call OpenShowBmp
	jmp @@Finish
@@LoadToppings:
	
	push [si+4]
	push [si+2]
	push [si]
	call PrintTopping
	
	add si, 6

	loop @@LoadToppings
	

@@Finish:
	
	cmp [orderTake], 1
	jne @@Done
	cmp [roomNum], 1
	jbe @@Done
	cmp [roomNum], 7
	jae @@Done
	call PrintOrder
@@Done:

	call RestoreScreen

	mov ax, 1
	int 33h
	
	pop di
	pop cx
	pop si
	pop dx
	pop ax
	
	ret
endp UpdateScreen





















proc OpenShowBmp near
	
	 push si
	 push ax
	 push di
	 push dx
	 
	call OpenBmpFile
	cmp [ErrorFile],1
	je @@ExitProc
	
	call ReadBmpHeader
	
	call ReadBmpPalette
	
	call CopyBmpPalette
	
	call  ShowBmp
	
	 
	call CloseBmpFile

@@ExitProc:
	pop dx
	pop di
	pop ax
	pop si
	
	ret
endp OpenShowBmp


proc OpenShowBmpIgnore near
	
	push si
	 push ax
	 push di
	 push dx
	 
	call OpenBmpFile
	cmp [ErrorFile],1
	je @@ExitProc
	
	call ReadBmpHeader
	
	call ReadBmpPalette
	
	call CopyBmpPalette
	
	

	
	call  ShowBmpIgnoreColor
	
	 
	call CloseBmpFile
@@ExitProc:
	pop dx
	pop di
	pop ax
	pop si
	
	ret 
endp OpenShowBmpIgnore

; input dx filename to open
proc OpenBmpFile	near
					
	push bp
	mov bp, sp
	
	mov ah, 3Dh
	xor al, al
	int 21h
	jc @@ErrorAtOpen
	mov [FileHandle], ax
	jmp @@ExitProc
	
@@ErrorAtOpen:
	mov [ErrorFile],1
@@ExitProc:
	pop bp
	ret
endp OpenBmpFile

	
; output file dx filename to open
proc CreateBmpFile	near						 
	 
	push bp
	mov bp, sp
	
CreateNewFile:
	mov ah, 3Ch 
	mov cx, 0 
	int 21h
	
	jnc Success
@@ErrorAtOpen:
	mov [ErrorFile],1
	jmp @@ExitProc
	
Success:
	mov [ErrorFile],0
	mov [FileHandle], ax
@@ExitProc:
	pop bp
	ret
endp CreateBmpFile





proc CloseBmpFile near
	push bp
	mov bp, sp
	
	mov ah,3Eh
	mov bx, [FileHandle]
	int 21h
	pop bp
	ret
endp CloseBmpFile

; Read 54 bytes the Header
proc ReadBmpHeader	near					
	push bp
	mov bp, sp
	
	push cx
	push dx
	
	mov ah,3fh
	mov bx, [FileHandle]
	mov cx,54
	mov dx,offset Header
	int 21h
	
	pop dx
	pop cx
	pop bp
	ret
endp ReadBmpHeader

proc ReadBmpPalette near ; Read BMP file color palette, 256 colors * 4 bytes (400h)
						 ; 4 bytes for each color BGR + null)			
	push bp
	mov bp, sp
	
	push cx
	push dx
	
	mov ah,3fh
	mov cx,400h
	mov dx,offset Palette
	int 21h
	
	pop dx
	pop cx
	pop bp
	ret
endp ReadBmpPalette


; Will move out to screen memory the colors
; video ports are 3C8h for number of first color
; and 3C9h for all rest
proc CopyBmpPalette		near					
										
	push bp
	mov bp, sp
	
	push cx
	push dx
	push si
	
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
	
	pop si
	pop dx
	pop cx
	pop bp
	ret
endp CopyBmpPalette

 
proc ShowBMP 
; BMP graphics are saved upside-down.
; Read the graphic line by line (BmpRowSize lines in VGA format),
; displaying the lines from bottom to top.
	push bp
	mov bp, sp
	
	push cx
	
	mov ax, SCREEN
	mov es, ax
	
	mov cx,[BmpRowSize]
	
 
	mov ax,[BmpColSize] ; row size must dived by 4 so if it less we must calculate the extra padding bytes
	xor dx,dx
	mov si,4
	div si
	cmp dx,0
	mov bp,0
	jz @@row_ok
	mov bp,4
	sub bp,dx

@@row_ok:	
	mov dx,[BmpLeft]
	
@@NextLine:
	push cx
	push dx
	
	mov di,cx  ; Current Row at the small bmp (each time -1)
	add di,[BmpTop] ; add the Y on entire screen
	
 
	; next 5 lines  di will be  = cx*320 + dx , point to the correct screen line
	mov cx,di
	shl cx,6
	shl di,8
	add di,cx
	add di,dx
	 
	; small Read one line
	mov ah,3fh
	mov cx,[BmpColSize]  
	add cx,bp  ; extra  bytes to each row must be divided by 4
	mov dx,offset ScrLine
	int 21h
	
	; Copy one line into video memory
	cld ; Clear direction flag, for movsb
	mov cx,[BmpColSize]  
	mov si,offset ScrLine
	rep movsb ; Copy line to the screen
	
	pop dx
	pop cx
	 
	loop @@NextLine
	
	pop cx
	pop bp
	ret
endp ShowBMP 




proc ShowBMPIgnoreColor

; prints the bmp but ignores the color in [ignoreColor]
	push bp
	mov bp, sp
	
	push cx
	push si
	
	mov ax, SCREEN
	mov es, ax
	
	mov cx,[BmpRowSize]
	
 
	mov ax,[BmpColSize] ; row size must dived by 4 so if it less we must calculate the extra padding bytes
	xor dx,dx
	mov si,4
	div si
	cmp dx,0
	mov bp,0
	jz @@row_ok
	mov bp,4
	sub bp,dx

@@row_ok:	
	mov dx,[BmpLeft]
	
@@NextLine:
	push cx
	push dx
	
	mov di,cx  ; Current Row at the small bmp (each time -1)
	add di,[BmpTop] ; add the Y on entire screen
	
 
	; next 5 lines  di will be  = cx*320 + dx , point to the correct screen line
	mov cx,di
	shl cx,6
	shl di,8
	add di,cx
	add di,dx
	 
	; small Read one line
	mov ah,3fh
	mov cx,[BmpColSize]  
	add cx,bp  ; extra  bytes to each row must be divided by 4
	mov dx,offset ScrLine
	int 21h
	
	; Copy one line into video memory
	
	mov cx,[BmpColSize]  
	mov si,offset ScrLine
	push bx
	xor bh, bh
	mov dl, [ignoreColor]

	@@copy_loop:
    ; Load next pixel color index
	mov al, [si]
    cmp al, dl
    je @@skip_pixel  
    mov [es:di], al
    @@skip_pixel:
    inc si
    inc di
	
	
    loop @@copy_loop  ; Repeat for each pixel in the line
	pop bx
	pop dx
	pop cx
	
	loop @@NextLine
	
	pop si
	pop cx
	pop bp
	ret
endp ShowBMPIgnoreColor
; Read 54 bytes the Header
proc PutBmpHeader	near	
	push bp
	mov bp, sp
	
	
	mov ah,40h
	mov bx, [FileHandle]
	mov cx,54
	mov dx,offset Header
	int 21h
	pop bp
	ret
endp PutBmpHeader
 

proc PutBmpPalette near ; Read BMP file color palette, 256 colors * 4 bytes (400h)
		
				 ; 4 bytes for each color BGR + null)			
	push bp
	mov bp, sp
	
	mov ah,40h
	mov cx,400h
	mov dx,offset Palette
	int 21h
	pop bp
	ret
endp PutBmpPalette

proc PutBmpDataIntoFile near
			
    push bp
	mov bp, sp
	
	mov dx,offset OneBmpLine  ; read 320 bytes (line) from file to buffer
	
	mov ax, SCREEN ; graphic mode address for es
	mov es, ax
	
	mov cx,BMP_HEIGHT
	
	cld 		; forward direction for movsb
@@GetNextLine:
	push cx
	dec cx
										 
	mov si,cx    ; set si at the end of the cx line (cx * 320) 
	shl cx,6	 ; multiply line number twice by 64 and by 256 and add them (=320) 
	shl si,8
	add si,cx
	
	mov cx,BMP_WIDTH    ; line size
	mov di,dx
    
	 push ds 
     push es
	 pop ds
	 pop es
	 rep movsb
	 push ds 
     push es
	 pop ds
	 pop es
 
	
	
	 mov ah,40h
	 mov cx,BMP_WIDTH
	 int 21h
	
	 pop cx ; pop for next line
	 loop @@GetNextLine
	
	
	 pop bp
	 ret 
endp PutBmpDataIntoFile


proc ShowAxDecimal
	   push ax
       push bx
	   push cx
	   push dx
	   
	   ; check if negative
	   test ax,08000h
	   jz PositiveAx
			
	   ;  put '-' on the screen
	   push ax
	   mov dl,'-'
	   mov ah,2
	   int 21h
	   pop ax

	   neg ax ; make it positive
PositiveAx:
       mov cx,0   ; will count how many time we did push 
       mov bx,10  ; the divider
   
put_mode_to_stack:
       xor dx,dx
       div bx
       add dl,30h
	   ; dl is the current LSB digit 
	   ; we cant push only dl so we push all dx
       push dx    
       inc cx
       cmp ax,9   ; check if it is the last time to div
       jg put_mode_to_stack

	   cmp ax,0
	   jz pop_next  ; jump if ax was totally 0
       add al,30h  
	   mov dl, al    
  	   mov ah, 2h
	   int 21h        ; show first digit MSB
	       
pop_next: 
       pop ax    ; remove all rest LIFO (reverse) (MSB to LSB)
	   mov dl, al
       mov ah, 2h
	   int 21h        ; show all rest digits
       loop pop_next
		
	   mov dl, ','
       mov ah, 2h
	   int 21h
   
	   pop dx
	   pop cx
	   pop bx
	   pop ax
	   
	   ret
endp ShowAxDecimal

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
	pop di
	pop si
	pop es
	ret
endp RandomByCs


; Description  : get RND between any bl and bh includs (max 0 - 65535)
; Input        : 1. BX = min (from 0) , DX, Max (till 64k -1)
; 			     2. RndCurrentPos a  word variable,   help to get good rnd number
; 				 	Declre it at DATASEG :  RndCurrentPos dw ,0
;				 3. EndOfCsLbl: is label at the end of the program one line above END start		
; Output:        AX - rnd num from bx to dx  (example 50 - 1550)
; More Info:
; 	BX  must be less than DX 
; 	in order to get good random value again and again the Code segment size should be 
; 	at least the number of times the procedure called at the same second ... 
; 	for example - if you call to this proc 50 times at the same second  - 
; 	Make sure the cs size is 50 bytes or more 
; 	(if not, make it to be more) 
proc RandomByCsWord
    push es
	push si
	push di
 
	
	mov ax, 40h
	mov	es, ax
	
	sub dx,bx  ; we will make rnd number between 0 to the delta between bx and dx
			   ; Now dx holds only the delta
	cmp dx,0
	jz @@ExitP
	
	push bx
	
	mov di, [word RndCurrentPos]
	call MakeMaskWord ; will put in si the right mask according the delta (bh) (example for 28 will put 31)
	
@@RandLoop: ;  generate random number 
	mov bx, [es:06ch] ; read timer counter
	
	mov ax, [word cs:di] ; read one word from memory (from semi random bytes at cs)
	xor ax, bx ; xor memory and counter
	
	; Now inc di in order to get a different number next time
	inc di
	inc di
	cmp di,(EndOfCsLbl - start - 2)
	jb @@Continue
	mov di, offset start
@@Continue:
	mov [word RndCurrentPos], di
	
	and ax, si ; filter result between 0 and si (the nask)
	
	cmp ax,dx    ;do again if  above the delta
	ja @@RandLoop
	pop bx
	add ax,bx  ; add the lower limit to the rnd num
		 
@@ExitP:
	
	pop di
	pop si
	pop es
	ret
endp RandomByCsWord

; make mask acording to bh size 
; output Si = mask put 1 in all bh range
; example  if bh 4 or 5 or 6 or 7 si will be 7
; 		   if Bh 64 till 127 si will be 127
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


Proc MakeMaskWord    
    push dx
	
	mov si,1
    
@@again:
	shr dx,1
	cmp dx,0
	jz @@EndProc
	
	shl si,1 ; add 1 to si at right
	inc si
	
	jmp @@again
	
@@EndProc:
    pop dx
	ret
endp  MakeMaskWord
EndOfCsLbl:
END start