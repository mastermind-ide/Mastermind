; Custom NSIS hooks: register "Open with Mastermind" in the Windows Explorer
; context menu for files, folders, and folder backgrounds — like VS Code.

!macro customInstall
  ; Path to the installed executable and its icon.
  DetailPrint "Registering 'Open with Mastermind' context menu entries"

  ; --- Right-click on a FILE ---
  WriteRegStr HKCU "Software\Classes\*\shell\Mastermind" "" "Открыть с помощью Mastermind"
  WriteRegStr HKCU "Software\Classes\*\shell\Mastermind" "Icon" "$\"$INSTDIR\${APP_EXECUTABLE_FILENAME}$\""
  WriteRegStr HKCU "Software\Classes\*\shell\Mastermind\command" "" "$\"$INSTDIR\${APP_EXECUTABLE_FILENAME}$\" $\"%1$\""

  ; --- Right-click ON a folder ---
  WriteRegStr HKCU "Software\Classes\Directory\shell\Mastermind" "" "Открыть с помощью Mastermind"
  WriteRegStr HKCU "Software\Classes\Directory\shell\Mastermind" "Icon" "$\"$INSTDIR\${APP_EXECUTABLE_FILENAME}$\""
  WriteRegStr HKCU "Software\Classes\Directory\shell\Mastermind\command" "" "$\"$INSTDIR\${APP_EXECUTABLE_FILENAME}$\" $\"%1$\""

  ; --- Right-click on the folder BACKGROUND (empty area inside a folder) ---
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\Mastermind" "" "Открыть с помощью Mastermind"
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\Mastermind" "Icon" "$\"$INSTDIR\${APP_EXECUTABLE_FILENAME}$\""
  WriteRegStr HKCU "Software\Classes\Directory\Background\shell\Mastermind\command" "" "$\"$INSTDIR\${APP_EXECUTABLE_FILENAME}$\" $\"%V$\""
!macroend

!macro customUnInstall
  DetailPrint "Removing 'Open with Mastermind' context menu entries"
  DeleteRegKey HKCU "Software\Classes\*\shell\Mastermind"
  DeleteRegKey HKCU "Software\Classes\Directory\shell\Mastermind"
  DeleteRegKey HKCU "Software\Classes\Directory\Background\shell\Mastermind"
!macroend
