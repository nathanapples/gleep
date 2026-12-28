; Adds gleep to "Open with" and to Default apps for pictures, without taking any file type over.
!macro gleepType EXT
  WriteRegStr HKCU "Software\Classes\.${EXT}\OpenWithProgids" "gleep.picture" ""
  WriteRegStr HKCU "Software\gleep\Capabilities\FileAssociations" ".${EXT}" "gleep.picture"
  WriteRegStr HKCU "Software\Classes\Applications\gleep.exe\SupportedTypes" ".${EXT}" ""
!macroend
!macro ungleepType EXT
  DeleteRegValue HKCU "Software\Classes\.${EXT}\OpenWithProgids" "gleep.picture"
!macroend
!macro customInstall
  WriteRegStr HKCU "Software\Classes\gleep.picture" "" "Picture"
  WriteRegStr HKCU "Software\Classes\gleep.picture\DefaultIcon" "" "$INSTDIR\gleep.exe,0"
  WriteRegStr HKCU "Software\Classes\gleep.picture\shell\open\command" "" '"$INSTDIR\gleep.exe" "%1"'
  WriteRegStr HKCU "Software\Classes\Applications\gleep.exe" "FriendlyAppName" "gleep"
  WriteRegStr HKCU "Software\Classes\Applications\gleep.exe\shell\open\command" "" '"$INSTDIR\gleep.exe" "%1"'
  WriteRegStr HKCU "Software\gleep\Capabilities" "ApplicationName" "gleep"
  WriteRegStr HKCU "Software\gleep\Capabilities" "ApplicationDescription" "Picture editor with editable text and word art"
  WriteRegStr HKCU "Software\RegisteredApplications" "gleep" "Software\gleep\Capabilities"
  !insertmacro gleepType "png"
  !insertmacro gleepType "jpg"
  !insertmacro gleepType "jpeg"
  !insertmacro gleepType "webp"
  !insertmacro gleepType "gif"
  !insertmacro gleepType "bmp"
  WriteRegStr HKCU "Software\Classes\.gleep" "" "gleep.project"
  WriteRegStr HKCU "Software\Classes\gleep.project" "" "gleep project"
  WriteRegStr HKCU "Software\Classes\gleep.project\DefaultIcon" "" "$INSTDIR\gleep.exe,0"
  WriteRegStr HKCU "Software\Classes\gleep.project\shell\open\command" "" '"$INSTDIR\gleep.exe" "%1"'
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
!macroend
!macro customUnInstall
  !insertmacro ungleepType "png"
  !insertmacro ungleepType "jpg"
  !insertmacro ungleepType "jpeg"
  !insertmacro ungleepType "webp"
  !insertmacro ungleepType "gif"
  !insertmacro ungleepType "bmp"
  DeleteRegKey HKCU "Software\Classes\gleep.picture"
  DeleteRegKey HKCU "Software\Classes\gleep.project"
  DeleteRegKey HKCU "Software\Classes\.gleep"
  DeleteRegKey HKCU "Software\Classes\Applications\gleep.exe"
  DeleteRegKey HKCU "Software\gleep"
  DeleteRegValue HKCU "Software\RegisteredApplications" "gleep"
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
!macroend
