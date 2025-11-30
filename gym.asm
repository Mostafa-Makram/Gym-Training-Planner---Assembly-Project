.model small
.stack 100h
.data

; Changed 'title' to 'program_title' to avoid reserved keyword conflict
program_title db "==============================",13,10
              db "==== GYM TRAINING PLANNER ====",13,10
              db "==============================",13,10,'$'

menu db "Choose your workout plan:",13,10
     db "*************************",13,10
     db "[1] Push-Pull-Legs",13,10
     db "[2] Upper-Lower",13,10
     db "[3] Full Body",13,10
     db "[4] Arnold Split",13,10
     db "[5] Front-Back",13,10
     db "[6] Pro Split",13,10,'$'

     prompt db "Enter choice ( 1 : 6 ):",13,10, "$"
day_prompt1 db 13,10,"Choose Day: $"


; Push Pull Leg  System

ppl_title db 13,10,"===== Push-Pull-Legs System =====",13,10,'$'
ppl_days db "[1] Push",13,10,"[2] Pull",13,10,"[3] Legs",13,10,'$'

push_day db 13,10,"****************"
         db 13,10,"*** PUSH DAY ***"
         db 13,10,"****************",13,10
         db "[1] Bench Press    --> 4 x (8 -> 12)",13,10
         db "[2] Incline Press  --> 4 x (8 -> 12)",13,10
         db "[3] Chest Fly      --> 4 x (8 -> 12)",13,10
         db "[4] Overhead Press --> 4 x (8 -> 12)",13,10
         db "[5] Dips           --> 4 x (8 -> 12)",13,10
         db "[6] Lateral Raises --> 4 x (8 -> 12)",13,10
         db "[7] Tri Pushdown   --> 4 x (8 -> 12)",13,10
         db 13,10,"*********************************",13,10,'$'

pull_day db 13,10,"****************"
         db 13,10,"*** PULL DAY ***"
         db 13,10,"****************",13,10
         db "[1] Pull Ups    --> 4 x (8 -> 12)",13,10
         db "[2] Barbell Row --> 4 x (8 -> 12)",13,10
         db "[3] Lat Pulldown--> 4 x (8 -> 12)",13,10
         db "[4] Face Pull   --> 4 x (8 -> 12)",13,10
         db "[5] Bicep Curl  --> 4 x (8 -> 12)",13,10
         db "[6] Hammer Curl --> 4 x (8 -> 12)",13,10
         db "[7] Shrugs      --> 4 x (8 -> 12)",13,10
         db 13,10,"****************",13,10,'$'

legs_day db 13,10,"****************"
         db 13,10,"*** LEGS DAY ***"
         db 13,10,"****************",13,10
         db "[1] Squat       --> 4 x (8 -> 12)",13,10
         db "[2] Deadlift    --> 4 x (8 -> 12)",13,10
         db "[3] Leg Press   --> 4 x (8 -> 12)",13,10
         db "[4] Lunges      --> 4 x (8 -> 12)",13,10
         db "[5] Leg Curls   --> 4 x (8 -> 12)",13,10
         db "[6] Calf Raises --> 4 x (8 -> 12)",13,10,'$'


; Upper-Lower System

ul_title db 13,10,"===== Upper - Lower System =====",13,10,'$'
ul_days db "[1] Upper",13,10,"[2] Lower",13,10,'$'

upper_day db 13,10,"*****************"
          db 13,10,"*** Upper DAY ***"
          db 13,10,"*****************",13,10
          db "[1] Bench Press     --> 4 x (8 -> 12)",13,10
          db "[2] Pull Ups        --> 4 x (8 -> 12)",13,10
          db "[3] Shoulder Press  --> 4 x (8 -> 12)",13,10
          db "[4] Biceps Curls    --> 4 x (8 -> 12)",13,10
          db "[5] Triceps Rope    --> 4 x (8 -> 12)",13,10,'$'

lower_day db 13,10,"*****************"
          db 13,10,"*** Lower DAY ***"
          db 13,10,"*****************",13,10
          db "[1] Squat         --> 4 x (8 -> 12)",13,10
          db "[2] Romanian DL   --> 4 x (8 -> 12)",13,10
          db "[3] Leg Extension --> 4 x (8 -> 12)",13,10
          db "[4] Leg Curl      --> 4 x (8 -> 12)",13,10
          db "[5] Calf Raise    --> 4 x (8 -> 12)",13,10,'$'


; Full Body

full_title db 13,10,"*****************"
           db 13,10,"*** Full_Body ***"
           db 13,10,"*****************",13,10

full_day db "[1] Squat           --> 4 x (8 -> 12)",13,10
         db "[2] Bench Press     --> 4 x (8 -> 12)",13,10
         db "[3] Deadlift        --> 4 x (8 -> 12)",13,10
         db "[4] Rows            --> 4 x (8 -> 12)",13,10
         db "[5] Shoulder Press  --> 4 x (8 -> 12)",13,10
         db "[6] Curls           --> 4 x (8 -> 12)",13,10,'$'


; Arnold Split

arnold_title db 13,10,"===== ARNOLD SPLIT =====",13,10,'$'
arnold_days db "[1] Chest/Back",13,10,"[2] Shoulder/Arms",13,10,"[3] Legs",13,10,'$'

arnold_chest db 13,10,"************************"
             db 13,10,"*** Chest & Back Day ***"
             db 13,10,"************************",13,10
             db "[1] Bench Press     --> 4 x (8 -> 12)",13,10
             db "[2] Pullups         --> 4 x (8 -> 12)",13,10
             db "[3] Barbell Row     --> 4 x (8 -> 12)",13,10
             db "[4] Cable Fly       --> 4 x (8 -> 12)",13,10,'$'

arnold_shoulder db 13,10,"************************"
                db 13,10,"*** Shoulders & Arms ***"
                db 13,10,"************************",13,10
                db "[1] OHP            --> 4 x (8 -> 12)",13,10
                db "[2] Lateral Raise  --> 4 x (8 -> 12)",13,10
                db "[3] Biceps Curls   --> 4 x (8 -> 12)",13,10
                db "[4] Skull Crusher  --> 4 x (8 -> 12)",13,10,'$'

arnold_legs   db 13,10,"****************"
                db 13,10,"*** LEGS DAY ***"
                db 13,10,"****************",13,10
                db "[1] Squats       --> 4 x (8 -> 12)",13,10
                db "[2] Leg Press    --> 4 x (8 -> 12)",13,10
                db "[3] Calf Raises  --> 4 x (8 -> 12)",13,10,'$'


; Front-Back

fb_title db 13,10,"===== FRONT-BACK SYSTEM =====",13,10,'$'
fb_days db "[1] Front Muscles",13,10,"[2] Back Muscles",13,10,'$'

front_day db 13,10,"*********************"
          db 13,10,"*** Front Muscles ***"
          db 13,10,"*********************",13,10
          db "[1] Bench Press   --> 4 x (8 -> 12)",13,10
          db "[2] Squat         --> 4 x (8 -> 12)",13,10
          db "[3] Leg Extension --> 4 x (8 -> 12)",13,10
          db "[4] Chest Fly     --> 4 x (8 -> 12)",13,10,'$'

back_day db 13,10,"********************"
         db 13,10,"*** Back Muscles ***"
         db 13,10,"********************",13,10
         db "[1] Deadlift    --> 4 x (8 -> 12)",13,10
         db "[2] Barbell Row --> 4 x (8 -> 12)",13,10
         db "[3] Leg Curl    --> 4 x (8 -> 12)",13,10
         db "[4] Pull Ups    --> 4 x (8 -> 12)",13,10,'$'

; Pro Split
pro_title db 13,10,"======= PRO SPLIT =======",13,10,'$'
pro_days db "[1] Chest",13,10,"[2] Back",13,10,"[3] Shoulders",13,10,"[4] Legs",13,10,"[5] Arms",13,10,'$'

pro_chest db 13,10,"**************"
          db 13,10,"*** CHEST  ***"
          db 13,10,"**************",13,10
          db "[1] Bench Press    --> 4 x (8 -> 12)",13,10
          db "[2] Incline Press  --> 4 x (8 -> 12)",13,10
          db "[3] Cable Fly      --> 4 x (8 -> 12)",13,10,'$'

pro_back db 13,10,"*************"
         db 13,10,"*** BACK  ***"
         db 13,10,"*************",13,10
         db "[1] Deadlift  --> 4 x (8 -> 12)",13,10
         db "[2] Pullups   --> 4 x (8 -> 12)",13,10
         db "[3] Rows      --> 4 x (8 -> 12)",13,10,'$'

pro_shoulders db 13,10,"******************"
              db 13,10,"*** Shoulders  ***"
              db 13,10,"******************",13,10
              db "[1] OHP            --> 4 x (8 -> 12)",13,10
              db "[2] Lateral Raise  --> 4 x (8 -> 12)",13,10
              db "[3] Reverse Fly    --> 4 x (8 -> 12)",13,10,'$'

pro_legs db 13,10,"**************"
         db 13,10,"*** Legs   ***"
         db 13,10,"**************",13,10
         db "[1] Squat       --> 4 x (8 -> 12)",13,10
         db "[2] Leg Press   --> 4 x (8 -> 12)",13,10
         db "[3] Lunges     --> 4 x (8 -> 12)",13,10
         db "[4] Calf Raise  --> 4 x (8 -> 12)",13,10,'$'

pro_arms db 13,10,"************"
         db 13,10,"*** ARM  ***"
         db 13,10,"************",13,10
         db "[1] Bicep Curls  --> 4 x (8 -> 12)",13,10
         db "[2] Tricep Rope  --> 4 x (8 -> 12)",13,10
         db "[3] Hammer Curls --> 4 x (8 -> 12)",13,10,'$'

choice db ?
day_choice db ?

.code
main:
    mov ax,@data
    mov ds,ax

    lea dx,program_title
    mov ah,09h
    int 21h

    lea dx,menu
    mov ah,09h
    int 21h
    
    lea dx,prompt
    mov ah,09h
    int 21h

    mov ah,01h
    int 21h
    sub al,'0'
    mov choice,al
    
    cmp choice,1
    je PPL
    cmp choice,2
    je UL
    cmp choice,3
    je FULL
    cmp choice,4
    je ARNOLD
    cmp choice,5
    je FB
    cmp choice,6
    je PRO
    jmp exit

PPL:
    lea dx,ppl_title
    mov ah,09h
    int 21h
    lea dx,ppl_days
    mov ah,09h
    int 21h
    jmp AskDay

UL:
    lea dx,ul_title
    mov ah,09h
    int 21h
    lea dx,ul_days
    mov ah,09h
    int 21h
    jmp AskDay

FULL:
    lea dx,full_title
    mov ah,09h
    int 21h
    lea dx,full_day
    mov ah,09h
    int 21h
    jmp exit

ARNOLD:
    lea dx,arnold_title
    mov ah,09h
    int 21h
    lea dx,arnold_days
    mov ah,09h
    int 21h
    jmp AskDay

FB:
    lea dx,fb_title
    mov ah,09h
    int 21h
    lea dx,fb_days
    mov ah,09h
    int 21h
    jmp AskDay

PRO:
    lea dx,pro_title
    mov ah,09h
    int 21h
    lea dx,pro_days
    mov ah,09h
    int 21h

AskDay:
    lea dx,day_prompt1
    mov ah,09h
    int 21h
    mov ah,01h
    int 21h
    sub al,'0'
    mov day_choice,al

;================= SHOW DAYS =================

ShowDay:
    cmp choice,1 ; PPL
    je PPL_Show
    cmp choice,2 ; UL
    je UL_Show
    cmp choice,4 ; Arnold
    je ARNOLD_Show
    cmp choice,5 ; Front-Back
    je FB_Show
    cmp choice,6 ; Pro Split
    je PRO_Show
    jmp exit

PPL_Show:
    cmp day_choice,1
    je ShowPush
    cmp day_choice,2
    je ShowPull
    cmp day_choice,3
    je ShowLegs
    jmp exit

UL_Show:
    cmp day_choice,1
    je ShowUpper
    cmp day_choice,2
    je ShowLower
    jmp exit

ARNOLD_Show:
    cmp day_choice,1
    je ShowAChest
    cmp day_choice,2
    je ShowAShould
    cmp day_choice,3
    je ShowALegs
    jmp exit

FB_Show:
    cmp day_choice,1
    je ShowFront
    cmp day_choice,2
    je ShowBack
    jmp exit

PRO_Show:
    cmp day_choice,1
    je ShowPChest
    cmp day_choice,2
    je ShowPBack
    cmp day_choice,3
    je ShowPShould
    cmp day_choice,4
    je ShowPLegs
    cmp day_choice,5
    je ShowPArms
    jmp exit

;======== DISPLAY EACH DAY ========
ShowPush: 
    lea dx,push_day
    jmp Print
ShowPull: 
    lea dx,pull_day
    jmp Print
ShowLegs: 
    lea dx,legs_day
    jmp Print

ShowUpper: 
    lea dx,upper_day
    jmp Print
ShowLower: 
    lea dx,lower_day
    jmp Print

ShowAChest: 
    lea dx,arnold_chest
    jmp Print
ShowAShould:
    lea dx,arnold_shoulder
    jmp Print
ShowALegs: 
    lea dx,arnold_legs
    jmp Print

ShowFront: 
    lea dx,front_day
    jmp Print
ShowBack:  
    lea dx,back_day
    jmp Print

ShowPChest: 
    lea dx,pro_chest
    jmp Print
ShowPBack:  
    lea dx,pro_back
    jmp Print
    ShowPShould: 
    lea dx,pro_shoulders
    jmp Print
ShowPLegs:  
    lea dx,pro_legs
    jmp Print
ShowPArms:  
    lea dx,pro_arms
    ; Fall through to Print

Print:
    mov ah,09h
    int 21h
    jmp exit

exit:
    mov ah,4Ch
    int 21h
end main