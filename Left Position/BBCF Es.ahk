; BlazBlue: Central Fiction - Es - Left Position
; Movement: Arrow keys
; A/Weak=U, B/Medium=I, C/Strong=O, D/Drive=J
; Taunt=L, SP=;, Function 1=K, Function 2=P

#NoEnv
;SendMode Input
SetWorkingDir %A_ScriptDir%
SetKeyDelay, 50, 50

HotkeyText := "Es - Left Position`n"
. "Numpad9 ~ Breunor [236A]`n"
. "Numpad8 ~ Griflet [623C] (ground version)`n"
. "Numpad7 ~ Erec [214A]`n"
. "Numpad6 ~ Gawain [214B] (hold B for charged version)`n"
. "Numpad5 ~ Mordred [214C]`n"
. "Numpad4 ~ Mordred follow-up [214C] (after Mordred)`n"
. "Numpad3 ~ Bors [214D]`n"
. "Numpad2 ~ Air Breunor [j.236A]`n"
. "Numpad1 ~ Tristan [j.2B] first strike`n"
. "NumpadDot ~ Tristan follow-up [j.2B] (press up to twice after first strike)`n"
. "NumpadAdd ~ Palamedes [632146A] (ground version)`n"
. "NumpadMult ~ Galahad [632146C]`n"
. "NumpadDiv ~ Percival [632146D]`n"
. "NumpadSub ~ Exceed Accel [A+B+C+D] (during Overdrive)`n"
. "Numpad0 ~ Artorius [236236C] (Astral conditions required)`n"

HotkeyFile := A_ScriptDir . "\hotkeys_list.txt"
FileDelete, %HotkeyFile%
FileAppend, %HotkeyText%, %HotkeyFile%

Return

;=======================================================================================
;SPECIALS
;=======================================================================================

; Type: Shooter "Breunor" - 236A
; First listed button version. 236B is an alternate not bound here.
Numpad9::
Send {Down down}
Send {Right down}
Send {Down up}U{Right up}
return

; Type: Slasher "Griflet" - 623C (Air OK)
; Air OK is not duplicated; this hotkey uses the ground version.
Numpad8::
Send {Right}
Send {Down down}
Send {Right down}O{Down up}{Right up}
return

; Type: Assaulter "Erec" - 214A
Numpad7::
Send {Down down}
Send {Left down}
Send {Down up}U{Left up}
return

; Type: Slasher "Gawain" - 214B (Hold OK)
; This sends the normal B version; hold I manually for the charged version.
Numpad6::
Send {Down down}
Send {Left down}
Send {Down up}I{Left up}
return

; Type: Slasher "Mordred" - 214C
Numpad5::
Send {Down down}
Send {Left down}
Send {Down up}O{Left up}
return

; Type: Slasher "Mordred" follow-up - input 214C again
Numpad4::
Send {Down down}
Send {Left down}
Send {Down up}O{Left up}
return

; Type: Enchanter "Bors" - 214D
Numpad3::
Send {Down down}
Send {Left down}
Send {Down up}J{Left up}
return

; Type: Shooter "Breunor" - j.236A
; Jumping special attack. Uses the first listed A/B version.
Numpad2::
Send {Up}
Send {Down down}
Send {Right down}
Send {Down up}U{Right up}
return

; Type: Assaulter "Tristan" - j.2B first hit
Numpad1::
Send {Up}
Send {Down down}I{Down up}
return

; Tristan follow-up input: press after the first hit, up to two times.
NumpadDot::
Send {Down down}I{Down up}
return

;=======================================================================================
;DISTORTION DRIVES
;=======================================================================================

; Type: Shooter "Palamedes" - 632146A (Air OK)
; Ground version only. The first listed A/B button version is A.
NumpadAdd::
Send {Right down}
Send {Down down}
Send {Right up}
Send {Left down}
Send {Down up}
Send {Right down}
Send {Left up}U{Right up}
return

; Type: Slasher "Galahad" - 632146C
NumpadMult::
Send {Right down}
Send {Down down}
Send {Right up}
Send {Left down}
Send {Down up}
Send {Right down}
Send {Left up}O{Right up}
return

; Type: Enchanter "Percival" - 632146D
NumpadDiv::
Send {Right down}
Send {Down down}
Send {Right up}
Send {Left down}
Send {Down up}
Send {Right down}
Send {Left up}J{Right up}
return

;=======================================================================================
;EXCEED ACCEL
;=======================================================================================

; Type: Braver "Lancelot" - A+B+C+D during Overdrive
NumpadSub::
SetKeyDelay, 0
Send {U down}{I down}{O down}{J down}
Sleep, 50
Send {U up}{I up}{O up}{J up}
SetKeyDelay, 50, 50
return

;=======================================================================================
;ASTRAL HEAT
;=======================================================================================

; Type: Exterminator "Artorius" - 236236C
; Requires Astral Heat conditions to be met.
Numpad0::
Send {Down down}
Send {Right down}
Send {Down up}
Send {Right up}
Send {Down down}
Send {Right down}
Send {Down up}O{Right up}
return
