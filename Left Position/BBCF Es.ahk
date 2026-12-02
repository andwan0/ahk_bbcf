; BlazBlue: Central Fiction - Es - Left Position
; Movement: Arrow keys
; A/Weak=U, B/Medium=I, C/Strong=O, D/Drive=J
; Taunt=L, SP=;, Function 1=K, Function 2=P

#NoEnv
;SendMode Input
SetWorkingDir %A_ScriptDir%
SetKeyDelay, 50, 50

HotkeyText := "Es - Left Position`n"
. "Numpad1 ~ Breunor [236A]`n"
. "Numpad2 ~ Air Breunor [j.236A]`n"
. "Numpad3 ~ Griflet [623C] (ground version)`n"
. "Numpad4 ~ Erec [214A]`n"
. "Numpad5 ~ Gawain [214B] (hold B for charged version)`n"
. "Numpad6 ~ Mordred [214C] (repeat Numpad6 for rekka follow-up)`n"
. "Numpad7 ~ Bors [214D]`n"
. "Numpad8 ~ Tristan [j.2B] first strike`n"
. "Numpad9 ~ Tristan follow-up [j.2B] (press up to twice after first strike)`n"
. "NumpadEnter ~ Palamedes [632146A] (ground version)`n"
. "NumpadAdd ~ Galahad [632146C]`n"
. "NumpadSub ~ Percival [632146D]`n"
. "Numpad0 ~ Artorius [236236C] (Astral conditions required)`n"
. "NumpadDot ~ Exceed Accel [A+B+C+D] (during Overdrive)`n"

HotkeyFile := A_ScriptDir . "\hotkeys_list.txt"
FileDelete, %HotkeyFile%
FileAppend, %HotkeyText%, %HotkeyFile%

;=======================================================================================
;SPECIALS
;=======================================================================================

; Type: Shooter "Breunor" - 236A
; First listed button version. 236B is an alternate not bound here.
Numpad1::
Send {Down down}
Send {Right down}
Send {Down up}U{Right up}
return

; Type: Slasher "Griflet" - 623C (Air OK)
; Air OK is not duplicated; this hotkey uses the ground version.
Numpad3::
Send {Right}
Send {Down down}
Send {Right down}O{Down up}{Right up}
return

; Type: Assaulter "Erec" - 214A
Numpad4::
Send {Down down}
Send {Left down}
Send {Down up}U{Left up}
return

; Type: Slasher "Gawain" - 214B (Hold OK)
; This sends the normal B version; hold I manually for the charged version.
Numpad5::
Send {Down down}
Send {Left down}
Send {Down up}I{Left up}
return

; Type: Slasher "Mordred" - 214C
Numpad6::
Send {Down down}
Send {Left down}
Send {Down up}O{Left up}
return

; Type: Enchanter "Bors" - 214D
Numpad7::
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
Numpad8::
Send {Up}
Send {Down down}I{Down up}
return

; Tristan follow-up input: press after the first hit, up to two times.
Numpad9::
; Numpad9 performs the additional sequence input, up to twice.
Send {Down down}I{Down up}
return

;=======================================================================================
;DISTORTION DRIVES
;=======================================================================================

; Type: Shooter "Palamedes" - 632146A (Air OK)
; Ground version only. The first listed A/B button version is A.
NumpadEnter::
Send {Right down}
Send {Down down}
Send {Right up}
Send {Left down}
Send {Down up}
Send {Right down}
Send {Left up}U{Right up}
return

; Type: Slasher "Galahad" - 632146C
NumpadAdd::
Send {Right down}
Send {Down down}
Send {Right up}
Send {Left down}
Send {Down up}
Send {Right down}
Send {Left up}O{Right up}
return

; Type: Enchanter "Percival" - 632146D
NumpadSub::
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
Numpad0::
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
NumpadDot::
Send {Down down}
Send {Right down}
Send {Down up}
Send {Right up}
Send {Down down}
Send {Right down}
Send {Down up}O{Right up}
return
