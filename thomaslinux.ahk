#Requires AutoHotkey v2.0

; configuration
cord := "Cordialement,{Enter}Thomas"
:**:cord:: {
    Send cord
}

; Correcteur
:**:é  ::É
:**:à  ::À
:**:ç  ::Ç
:**:Etait::Était
:**:bjr ::Bonjour,

:C:Ca::Ça

; Speakers/Heaphones/Output Controls/Multimedia
#WheelUp:: Send "{Volume_Up 2}"	    ; #Winkey + Scroll mouse wheel up = increase volume
#WheelDown:: Send "{Volume_Down 2}"	; #Winkey + Scroll mouse wheel down = decrease volume

#MButton::Volume_Mute	              ; #Winkey + Pressing mouse wheel = mute speakers
; CapsLock & Space:: {		   ; Bascule sur la fenêtre YouTube Music, met pause à la musique avec Espace, retourne sur la fenêtre précédente
; WinExist("A")                ; Enregistre la fenêtre actuelle pour WinActivate
; Sleep 50
; WinActivate "Music"          ; Passe sur la fenêtre de YouTube Music
; Sleep 50
; SendInput "{Space}"          ; Appuie sur Espace pour mettre en pause
; Sleep 50
; WinActivate                  ; retourne sur la fenêtre précédente
; }
CapsLock & Space:: {
    SendInput "{Media_Play_Pause}"
}

CapsLock & é:: Send "{Volume_Down 2}"                       ; verr maj + 2
CapsLock & ":: Send "{Volume_Up 2}"                    ; "'   verr maj + 3
CapsLock & &::Media_Prev    ; passe à la musique précédente   verr maj + 1
CapsLock & '::Media_Next    ; passe à la musique suivante "   verr maj + 4

; # gestionnaire de presse papier copyq
#V:: {
    if WinExist("ahk_exe copyq.exe")
        WinActivate
    else
        Run "C:\Users\Utilisateur\AppData\Local\Programs\CopyQ\copyq.exe --start-server show"
}
; ouvrir l'explorateur windows
#e:: {
    if WinExist("ahk_class CabinetWClass")
        WinActivate
    else
        Run 'explorer.exe "' EnvGet("USERPROFILE") "\Downloads" '"'
}
; ouvrir un nouvel onglet dans explorateur quand il est en focus
#HotIf WinActive("ahk_class CabinetWClass")
#e::Send("^t")
#HotIf

; Override Ctrl + C with Ctrl + Insert
; $^c:: {
    ; KeyWait("Ctrl")           ; Wait for physical Ctrl release so modifiers don't clash
    ; Send("^{Insert}")
	; Send "^c"
; }

; Override Ctrl + V with Shift + Insert
; ^v:: {
    ; KeyWait("Ctrl")           ; Prevent sending Ctrl + Shift + Insert
    ; Send("+{Insert}")
	; Send "^v"
; }
; # Insertion de dates
;CapsLock & A:: {
;Send(FormatTime(A_Now, "/MM/yyyy"))          ; insère le mois et l'année
;}
;CapsLock & &:: {
;Send(FormatTime(A_Now, "dd/MM/yyyy HH:mm"))  ; insère la date du jour
;}
CapsLock & X:: {
    KeyWait("CapsLock")
    SendText(
        StrUpper(SubStr(A_Clipboard, 1, 1))                    ; insère la première lettre du presse-papier
        SubStr(StrLower(A_Clipboard), 2)              ; insère le reste des lettres du presse-papier en minuscules
    )
}
CapsLock & C:: {
    KeyWait("CapsLock")
    SendText(StrLower(A_Clipboard))                  ; insère le presse-papier en minuscules
}
CapsLock & V:: {
    KeyWait("CapsLock")
    SendText(A_Clipboard)                            ; insère le presse-papier sans mise en forme en simulant l'écriture de caractères
}
CapsLock & B:: {
    KeyWait("CapsLock")
    SendText(StrUpper(A_Clipboard))                  ; insère le presse-papier en majuscules
}
CapsLock & D:: {
    ; if WinExist("cmd")
    if WinExist("ahk_exe WindowsTerminal.exe")   ; pour Windows 11
        WinActivate                              ; bascule sur la fenêtre du cmd actuellement ouverte
    else
        Run 'cmd /k cd "C:\Users\%username%\"'    ; ouvre la fenêtre du CMD dans le dossier utilisateur
}

CapsLock & N:: {
    if WinExist("OneNote")
        WinActivate                              ; bascule sur la fenêtre de OneNote actuellement ouverte
    else
        Run "C:\Program Files\Microsoft Office\root\Office16\ONENOTE.EXE"     ; lance OneNote
}
CapsLock & T:: {
    hwnd := WinExist("TeamViewer - Google Chrome")
    
    if (hwnd) {
        WinActivate(hwnd) ; Force le focus sur cet ID précis
    } else
        Run '"C:\Program Files\Google\Chrome\Application\chrome.exe" https://web.teamviewer.com/'                ; lance TeamViewer
}
CapsLock & W:: {
    Run "shell:startup"                          ; ouvre le dossier shell:startup dans explorer
}

CapsLock & F:: {                             ; ouvre le script autohotkey dans Notepad++
    Run 'C:\Program Files\Notepad++\notepad++.exe "' EnvGet("USERPROFILE") "\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\thomaslinux.ahk" '"'
}

; petit 2 pour supprimer
; ²::Del

; tranparency
; WinSetTransparent 254, "ahk_exe msedge.exe"
; WinSetTransparent 254, "ahk_class Chrome_WidgetWin_1"

; si la fenêtre est Google Chrome
#HotIf WinActive("ahk_exe chrome.exe")
#HotIf

#HotIf WinActive("ahk_exe msedge.exe")
; Verr Maj devient utile
CapsLock & A:: {
    ; Send(FormatTime(A_Now, "/MM/yyyy"))
    SendText "example"
}
#HotIf

#HotIf WinActive("ahk_exe WindowsTerminal.exe")
CapsLock & Z:: {
    SendText "user "
    Send(A_Clipboard)
}
CapsLock & E:: {
    SendText "checkin "
    Send(A_Clipboard)
}
; 2 pour supprimer
²:: {
    Send "{Ctrl & BS}"
}
MButton:: {
    Send(A_Clipboard)
}
#HotIf
