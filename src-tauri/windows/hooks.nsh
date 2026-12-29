; G.R.A.C.E.'s Windows installer: an extra step (src-tauri/tauri.conf.json → bundle.windows.nsis.installerHooks).

; Up to 0.8.0 the app was called ALR Grading, and Windows keeps an app under its name, so installing GRACE would leave
; the old one beside it. Before installing, quietly uninstall that old copy: its files, shortcuts and entry in
; Installed apps. The sign-in, settings and unfinished work stay: they're kept under the app's id, which didn't change,
; and a silent uninstall only deletes them when asked to (/DELETEAPPDATA). The same step as A.L.I.C.E.'s, from when it
; stopped being ALR Chat.
!macro NSIS_HOOK_PREINSTALL
  ReadRegStr $R0 SHCTX "Software\Microsoft\Windows\CurrentVersion\Uninstall\ALR Grading" "InstallLocation"
  ${If} $R0 != ""
    ; (saved with quotes around it)
    StrCpy $R1 $R0 1
    ${If} $R1 == '"'
      StrCpy $R0 $R0 "" 1
      StrCpy $R0 $R0 -1
    ${EndIf}
    ${If} ${FileExists} "$R0\uninstall.exe"
      ; _?= runs the uninstaller in place and waits for it (otherwise it copies itself and returns at once)
      ExecWait '"$R0\uninstall.exe" /S _?=$R0'
      Delete "$R0\uninstall.exe"
      RMDir "$R0"
    ${EndIf}
  ${EndIf}
!macroend
