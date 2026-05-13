; OpenChrome.ahk
; AutoHotkey script: press Ctrl+Alt+C to open Google Chrome
; Save this file and run it with AutoHotkey (https://www.autohotkey.com/)

^!c::  ; Ctrl+Alt+C
chromePath := "C:\Program Files\Google\Chrome\Application\chrome.exe"
if !FileExist(chromePath)
    chromePath := "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
if FileExist(chromePath)
{
    Run, %chromePath%
}
else
{
    ; fallback: try running chrome if it's registered in PATH
    Run, chrome
}
return

; To change the hotkey, edit the first line (e.g. ^!c:: -> ^#c:: for Ctrl+Win+C).
; To run at Windows startup, create a shortcut to this .ahk file and place it in:
; %AppData%\Microsoft\Windows\Start Menu\Programs\Startup
