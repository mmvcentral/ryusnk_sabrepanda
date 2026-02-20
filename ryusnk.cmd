; The CMD file.
;
; Two parts: 1. Command definition and  2. State entry
; (state entry is after the commands def section)
;
; 1. Command definition
; ---------------------
; Note: The commands are CASE-SENSITIVE, and so are the command names.
; The eight directions are:
;   B, DB, D, DF, F, UF, U, UB     (all CAPS)
;   corresponding to back, down-back, down, downforward, etc.
; The six buttons are:
;   a, b, c, x, y, z               (all lower case)
;   In default key config, abc are are the bottom, and xyz are on the
;   top row. For 2 button characters, we recommend you use a and b.
;   For 6 button characters, use abc for kicks and xyz for punches.
;
; Each [Command] section defines a command that you can use for
; state entry, as well as in the CNS file.
; The command section should look like:
;
;   [Command]
;   name = some_name
;   command = the_command
;   time = time (optional -- defaults to 15 if omitted)
;
; - some_name
;   A name to give that command. You'll use this name to refer to
;   that command in the state entry, as well as the CNS. It is case-
;   sensitive (QCB_a is NOT the same as Qcb_a or QCB_A).
;
; - command
;   list of buttons or directions, separated by commas.
;   Directions and buttons can be preceded by special characters:
;   slash (/) - means the key must be held down
;          egs. command = /D       ;hold the down direction
;               command = /DB, a   ;hold down-back while you press a
;   tilde (~) - to detect key releases
;          egs. command = ~a       ;release the a button
;               command = ~D, F, a ;release down, press fwd, then a
;          If you want to detect "charge moves", you can specify
;          the time the key must be held down for (in game-ticks)
;          egs. command = ~30a     ;hold a for at least 30 ticks, then release
;   dollar ($) - Direction-only: detect as 4-way
;          egs. command = $D       ;will detect if D, DB or DF is held
;               command = $B       ;will detect if B, DB or UB is held
;   plus (+) - Buttons only: simultaneous press
;          egs. command = a+b      ;press a and b at the same time
;               command = x+y+z    ;press x, y and z at the same time
;   You can combine them:
;     eg. command = ~30$D, a+b     ;hold D, DB or DF for 30 ticks, release,
;                                  ;then press a and b together
;   It's recommended that for most "motion" commads, eg. quarter-circle-fwd,
;   you start off with a "release direction". This matches the way most
;   popular fighting games implement their command detection.
;
; - time (optional)
;   Time allowed to do the command, given in game-ticks. Defaults to 15
;   if omitted
;
; If you have two or more commands with the same name, all of them will
; work. You can use it to allow multiple motions for the same move.
;
; Some common commands examples are given below.
;
; [Command] ;Quarter circle forward + x
; name = "QCF_x"
; command = ~D, DF, F, x
;
; [Command] ;Half circle back + a
; name = "HCB_a"
; command = ~F, DF, D, DB, B, a
;
; [Command] ;Two quarter circles forward + y
; name = "2QCF_y"
; command = ~D, DF, F, D, DF, F, y
;
; [Command] ;Tap b rapidly
; name = "5b"
; command = b, b, b, b, b
; time = 30
;
; [Command] ;Charge back, then forward + z
; name = "charge_B_F_z"
; command = ~60$B, F, z
; time = 10
;
; [Command] ;Charge down, then up + c
; name = "charge_D_U_c"
; command = ~60$D, U, c
; time = 10
;

;-| Super Motions |--------------------------------------------------------
;The following two have the same name, but different motion.
;Either one will be detected by a "command = TripleKFPalm" trigger.
;Time is set to 20 (instead of default of 15) to make the move
;easier to do.
;
[Command]
name = "shinkuhadoux"
command = ~D, DF, F, D, DF, F, x
time = 20

[Command]
name = "shinkuhadouy"
command = ~D, DF, F, D, DF, F, y
time = 20

[Command]
name = "shinkutatsua"
command = ~D, DB, B, D, DB, B, a
time = 20

[Command]
name = "shinkutatsub"
command = ~D, DB, B, D, DB, B, b
time = 20

[Command]
name = "shinshoryuken"
command = ~D, DF, F, D, DF, F, z
time = 20

[Command]
name = "shinhadouken"
command = ~D, DB, B, DB, D, DF, F, z
time = 20

;-| Special Motions |------------------------------------------------------
[Command]
name = "shoryux"
command = ~F, D, DF, x

[Command]
name = "shoryuy"
command = ~F, D, DF, y

[Command]
name = "joudana"
command = ~B, DB, D, DF, F, a

[Command]
name = "joudanb"
command = ~B, DB, D, DF, F, b

[Command]
name = "shakux"
command = ~B, DB, D, DF, F, x

[Command]
name = "shakuy"
command = ~B, DB, D, DF, F, y

[Command]
name = "shakuxb"
command = /$B, DB, D, DF, F, x

[Command]
name = "shakuyb"
command = /$B, DB, D, DF, F, y

[Command]
name = "tatsua"
command = ~D, DB, B, a

[Command]
name = "tatsub"
command = ~D, DB, B, b

[Command]
name = "hadoux"
command = ~D, DF, F, x

[Command]
name = "hadouy"
command = ~D, DF, F, y

[Command]
name = "hadous"
command = ~D, DF, F, start

[Command]
name = "FF_ab"
command = F, F, a+b

[Command]
name = "FF_a"
command = F, F, a

[Command]
name = "FF_b"
command = F, F, b

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

[Command]
name = "DU"
command = D, U
time = 10

[Command]
name = "DU1"
command = DB, UF
time = 10

[Command]
name = "DU2"
command = DF, UB
time = 10

[Command]
name = "DU3"
command = DF, UF
time = 10

[Command]
name = "DU4"
command = DB, UB
time = 10

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery";Required (do not remove)
command = x+y
time = 1

[Command]
name = "evade"
command = a+x
time = 1

[Command]
name = "charge"
command = /$b+y
time = 1

[Command]
name = "burst"
command = c+z
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

;-| Single Button |---------------------------------------------------------
[Command]
name = "up"
command = U
time = 1

[Command]
name = "up"
command = UB
time = 1

[Command]
name = "up"
command = UF
time = 1

[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "start"
command = s
time = 1

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

;---------------------------------------------------------------------------
; 2. State entry
; --------------
; This is where you define what commands bring you to what states.
;
; Each state entry block looks like:
;   [State -1, Label]           ;Change Label to any name you want to use to
;                               ;identify the state with.
;   type = ChangeState          ;Don't change this
;   value = new_state_number
;   trigger1 = command = command_name
;   . . .  (any additional triggers)
;
; - new_state_number is the number of the state to change to
; - command_name is the name of the command (from the section above)
; - Useful triggers to know:
;   - statetype
;       S, C or A : current state-type of player (stand, crouch, air)
;   - ctrl
;       0 or 1 : 1 if player has control. Unless "interrupting" another
;                move, you'll want ctrl = 1
;   - stateno
;       number of state player is in - useful for "move interrupts"
;   - movecontact
;       0 or 1 : 1 if player's last attack touched the opponent
;                useful for "move interrupts"
;
; Note: The order of state entry is important.
;   State entry with a certain command must come before another state
;   entry with a command that is the subset of the first.
;   For example, command "fwd_a" must be listed before "a", and
;   "fwd_ab" should come before both of the others.
;
; For reference on triggers, see CNS documentation.
;
; Just for your information (skip if you're not interested):
; This part is an extension of the CNS. "State -1" is a special state
; that is executed once every game-tick, regardless of what other state
; you are in.


; Don't remove the following line. It's required by the CMD standard.
[Statedef -1]

;===========================================================================
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;Shinkuu Hadou Ken LDM
[State -1, Shinkuu Hadou Ken LDM]
type = ChangeState
value = 2020
triggerall = command = "shinhadouken"
trigger1 = statetype = S && Power >= 2000
trigger1 = ctrl
trigger2 = StateNo = 2000 && Time >= 22 && Time < 32 && Power >= 3000
trigger3 = StateNo = 2001 && Time >= 22 && Time < 32 && Power >= 3000

;---------------------------------------------------------------------------
;Shin Shouryuu Ken LDM
[State -1, Shin Shouryuu Ken HSDM]
type = ChangeState
value = 2015
triggerall = command = "shinshoryuken"
trigger1 = Power >= 2000
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Shinkuu Hadou Ken DM
[State -1, Shinkuu Hadou Ken DM]
type = ChangeState
value = 2000
triggerall = command = "shinkuhadoux" && Power >= 1000
triggerall = Life > 300
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 215 && MoveContact
trigger10 = StateNo = 1000 && Time >= 17 && Time < 27
trigger11 = StateNo = 1005 && Time >= 22 && Time < 32
trigger12 = StateNo = 1025 && Time < 9
trigger13 = StateNo = 1030 && Time < 9

;---------------------------------------------------------------------------
;Shinkuu Hadou Ken DM - Far
[State -1, Shinkuu Hadou Ken DM - Far]
type = ChangeState
value = 2001
triggerall = command = "shinkuhadouy" && Power >= 1000
triggerall = Life > 300
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 215 && MoveContact
trigger10 = StateNo = 1000 && Time >= 17 && Time < 27
trigger11 = StateNo = 1005 && Time >= 22 && Time < 32
trigger12 = StateNo = 1025 && Time < 9
trigger13 = StateNo = 1030 && Time < 9

;---------------------------------------------------------------------------
;Shinkuu Tatsumaki Sempuu Kyaku DM
[State -1, Tatsumaki Sempuu Kyaku DM]
type = ChangeState
value = 2005
triggerall = command = "shinkutatsua" || command = "shinkutatsub" && Power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 225 && MoveContact

;===========================================================================

;---------------------------------------------------------------------------
;Weak Kuuchuu Tatsumaki Senpuu Kyaku
[State -1, Weak Kuuchuu Tatsumaki Senpuu Kyaku]
type = ChangeState
value = 1045
triggerall = command = "tatsua"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Strong Kuuchuu Tatsumaki Senpuu Kyaku
[State -1, Strong Kuuchuu Tatsumaki Senpuu Kyaku]
type = ChangeState
value = 1050
triggerall = command = "tatsub"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Weak Tatsumaki Senpuu Kyaku
[State -1, Weak Tatsumaki Senpuu Kyaku]
type = ChangeState
value = 1035
triggerall = command = "tatsua"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 420 && MoveContact
trigger10 = StateNo = 225 && MoveContact
trigger11 = StateNo = 200 && MoveContact

;---------------------------------------------------------------------------
;Strong Tatsumaki Senpuu Kyaku
[State -1, Strong Tatsumaki Senpuu Kyaku]
type = ChangeState
value = 1040
triggerall = command = "tatsub"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 420 && MoveContact
trigger10 = StateNo = 225 && MoveContact
trigger11 = StateNo = 200 && MoveContact

;---------------------------------------------------------------------------
;Weak Shakunetsu Hadou Ken
[State -1, Weak Shakunetsu Hadou Ken]
type = ChangeState
value = 1010
trigger1 = command = "shakux" || command = "shakuxb"
trigger1 = statetype = S
trigger1 = ctrl && NumProj = 0
trigger2 = StateNo = 205 && MoveContact && command = "shakux"
trigger3 = StateNo = 220 && MoveContact && command = "shakux"
trigger4 = StateNo = 235 && MoveContact && command = "shakux"
trigger5 = StateNo = 400 && MoveContact && command = "shakux"
trigger6 = StateNo = 405 && MoveContact && command = "shakux"
trigger7 = StateNo = 410 && MoveContact && command = "shakux"
trigger8 = StateNo = 415 && MoveContact && command = "shakux"
trigger9 = StateNo = 420 && MoveContact && command = "shakux"
trigger10 = StateNo = 200 && MoveContact && command = "shakux"
trigger11 = StateNo = 215 && MoveContact && command = "shakux"
trigger12 = StateNo = 225 && MoveContact && command = "hadoux"

;---------------------------------------------------------------------------
;Strong Shakunetsu Hadou Ken
[State -1, Strong Shakunetsu Hadou Ken]
type = ChangeState
value = 1015
trigger1 = command = "shakuy" || command = "shakuyb"
trigger1 = statetype = S
trigger1 = ctrl && NumProj = 0
trigger2 = StateNo = 205 && MoveContact && command = "shakuy"
trigger3 = StateNo = 220 && MoveContact && command = "shakuy"
trigger4 = StateNo = 235 && MoveContact && command = "shakuy"
trigger5 = StateNo = 400 && MoveContact && command = "shakuy"
trigger6 = StateNo = 405 && MoveContact && command = "shakuy"
trigger7 = StateNo = 410 && MoveContact && command = "shakuy"
trigger8 = StateNo = 415 && MoveContact && command = "shakuy"
trigger9 = StateNo = 420 && MoveContact && command = "shakuy"
trigger10 = StateNo = 200 && MoveContact && command = "shakuy"
trigger11 = StateNo = 215 && MoveContact && command = "shakuy"
trigger12 = StateNo = 225 && MoveContact && command = "hadouy"

;---------------------------------------------------------------------------
;Weak Shouryuu Ken
[State -1, Weak Shouryuu Ken]
type = ChangeState
value = 1025
triggerall = command = "shoryux" || command = "hadoux" && StateNo = 100
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 200 && MoveContact

;---------------------------------------------------------------------------
;Strong Shouryuu Ken
[State -1, Strong Shouryuu Ken]
type = ChangeState
value = 1030
triggerall = command = "shoryuy" || command = "hadouy" && StateNo = 100
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 415 && MoveContact
trigger5 = StateNo = 200 && MoveContact

;---------------------------------------------------------------------------
;Weak Hadou Ken
[State -1, Weak Hadou Ken]
type = ChangeState
value = 1000
triggerall = command = "hadoux"
trigger1 = statetype = S
trigger1 = ctrl && NumProj = 0
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 420 && MoveContact
trigger10 = StateNo = 200 && MoveContact
trigger11 = StateNo = 215 && MoveContact

;---------------------------------------------------------------------------
;Strong Hadou Ken
[State -1, Weak Hadou Ken]
type = ChangeState
value = 1005
triggerall = command = "hadouy"
trigger1 = statetype = S
trigger1 = ctrl && NumProj = 0
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 420 && MoveContact
trigger10 = StateNo = 200 && MoveContact
trigger11 = StateNo = 215 && MoveContact

;---------------------------------------------------------------------------
;Fake Hadou Ken
[State -1, Kage Hadou Ken]
type = ChangeState
value = 1020
triggerall = command = "hadous"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 420 && MoveContact
trigger10 = StateNo = 200 && MoveContact
trigger11 = StateNo = 215 && MoveContact
trigger12 = StateNo = 225 && MoveContact

;===========================================================================
;---------------------------------------------------------------------------
;Emergency Roll
[State -1, Emergency Roll]
type = ChangeState
value = 6000
triggerall = command = "evade"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Guard Cancel Emergency Roll
[State -1, Guard Cancel Emergency Roll]
type = ChangeState
value = 6005
triggerall = command = "evade" && Power >= 1000
triggerall = StateNo = 150 || StateNo = 152
trigger1 = statetype != A

;---------------------------------------------------------------------------
;Fallbreaker (Emergency Roll)
[State -1, Fallbreaker]
type = ChangeState
value = 6000
triggerall = command = "evade"
triggerall = StateNo = 5050
trigger1 = Pos Y >= 25

;---------------------------------------------------------------------------
;Guard Cancel Blowback Attack
[State -1, Guard Cancel Blowback Attack]
type = ChangeState
value = 6006
triggerall = command = "z" && Power >= 1000
triggerall = StateNo = 150 || StateNo = 152
trigger1 = statetype != A

;---------------------------------------------------------------------------
;High Jump
[State -1, High Jump]
type = ChangeState
value = 710
triggerall = command = "DU" || command = "DU1" || command = "DU2" || command = "DU3" || command = "DU4"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Run Back
[State -1, Run Back]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Punch Throw
[State -1, Punch Throw]
type = ChangeState
value = 800
triggerall = command = "y"
triggerall = statetype = S
triggerall = ctrl
triggerall = stateno != 100
trigger1 = command = "holdfwd"
trigger1 = p2bodydist X < 3
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger1 = p2movetype != H

;---------------------------------------------------------------------------
;Kick Throw
[State -1, Kick Throw]
type = ChangeState
value = 805
triggerall = command = "b"
triggerall = statetype = S
triggerall = ctrl
triggerall = stateno != 100
trigger1 = command = "holdfwd"
trigger1 = p2bodydist X < 3
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger1 = p2movetype != H


;===========================================================================
;---------------------------------------------------------------------------
;Strong Joudan Sokutou Geri (Blow Back)
[State -1, Strong Joudan Sokutou Geri]
type = ChangeState
value = 1060
triggerall = command = "z"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Aerial Blow Back
[State -1, Aerial Blow Back]
type = ChangeState
value = 1065
triggerall = command = "z"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Forward Punch
[State -1, Stand Forward Punch]
type = ChangeState
value = 210
triggerall = command = "x"
triggerall = command = "holdfwd"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Back Punch
[State -1, Stand Back Punch]
type = ChangeState
value = 225
triggerall = command = "x"
triggerall = command = "holdback"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 420 && MoveContact
trigger10 = StateNo = 200 && MoveContact

;---------------------------------------------------------------------------
;Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = command = "x"
triggerall = command != "holddown"
triggerall = command != "holdfwd" || command != "holdback"
triggerall = p2bodydist x > 20
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Near Light Punch
[State -1, Stand Near Light Punch]
type = ChangeState
value = 205
triggerall = command = "x"
triggerall = command != "holddown"
triggerall = command != "holdfwd" || command != "holdback"
triggerall = p2bodydist x <= 20
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 215
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = p2bodydist x > 22
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Near Strong Punch
[State -1, Stand Near Strong Punch]
type = ChangeState
value = 220
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = p2bodydist x <= 22
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Forward Kick
[State -1, Stand Forward Kick]
type = ChangeState
value = 240
triggerall = command = "a" && command = "holdfwd"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Light Kick
[State -1, Stand Light Kick]
type = ChangeState
value = 230
triggerall = command = "a" 
triggerall = command != "holddown" && command != "holdfwd"
trigger1 = p2bodydist x > 22
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Near Light Kick
[State -1, Stand Near Light Kick]
type = ChangeState
value = 235
triggerall = command = "a"
trigger1 = p2bodydist x <= 22 && command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Standing Strong Kick
[State -1, Standing Strong Kick]
type = ChangeState
value = 245
triggerall = command = "b"
triggerall = command != "holddown"
triggerall = p2bodydist x > 25
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Near Strong Kick
[State -1, Stand Near Strong Kick]
type = ChangeState
value = 250
triggerall = command = "b"
trigger1 = p2bodydist x <= 25
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Taunt
[State -1, Taunt]
type = ChangeState
value = 195
triggerall = command = "start"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Crouching Light Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
;Crouching Strong Punch
[State -1, Crouching Strong Punch]
type = ChangeState
value = 405
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
;Crouching Light Kick
[State -1, Crouching Light Kick]
type = ChangeState
value = 410
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = StateNo = 400 && MoveContact

;---------------------------------------------------------------------------
;Crouching Strong Diagonal Kick
[State -1, Crouching Strong Diagonal Kick]
type = ChangeState
value = 420
triggerall = command = "b"
triggerall = command = "holddown" && command = "holdback"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = StateNo = 205 && MoveContact
trigger3 = StateNo = 220 && MoveContact
trigger4 = StateNo = 235 && MoveContact
trigger5 = StateNo = 400 && MoveContact
trigger6 = StateNo = 405 && MoveContact
trigger7 = StateNo = 410 && MoveContact
trigger8 = StateNo = 415 && MoveContact
trigger9 = StateNo = 200 && MoveContact

;---------------------------------------------------------------------------
;Crouching Strong Kick
[State -1, Crouching Strong Kick]
type = ChangeState
value = 415
triggerall = command = "b"
triggerall = command = "holddown" && command != "holdback"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
;Jump Light Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = command = "x" && stateno != 105
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
value = 610
triggerall = command = "y" && stateno != 105
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Jump Light Kick
[State -1, Jump Light Kick]
type = ChangeState
value = 620
triggerall = command = "a" && stateno != 105
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Jump Strong Kick
[State -1, Jump Strong Kick]
type = ChangeState
value = 630
triggerall = command = "b" && stateno != 105
trigger1 = statetype = A
trigger1 = ctrl
