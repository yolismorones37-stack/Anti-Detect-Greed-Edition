Set WshShell = CreateObject("WScript.Shell")
Set FSO = CreateObject("Scripting.FileSystemObject")
RootDir = FSO.GetParentFolderName(WScript.ScriptFullName)
WshShell.Run """" & RootDir & "\Launch-Firefox.bat""", 0, False
