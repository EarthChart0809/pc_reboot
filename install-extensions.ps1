foreach ($ext in Get-Content .\extensions.txt) {
  if (![string]::IsNullOrWhiteSpace($ext) -and -not $ext.StartsWith('#')) {
    & "C:\Users\kamei\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd" --install-extension "$ext" --force
  }
}