function uninstall_crosshair{
    $pythonExe = "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe"
    $pythonDestinationDir = "$env:USERPROFILE\Documents\Crosshair"
    $startMenuShortcut = "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Crosshair.lnk" 
    $desktopShortcut = "$env:USERPROFILE\Desktop\Crosshair.lnk"

    Write-Output "Iniciando a desinstalação do Python, ambiente virtual do Python, bem como das bibliotecas e arquivos (.py, atalhos)..." 
    Start-Sleep -Seconds 1 # Espera um segundo

    $respPython = Read-Host "Você deseja desinstalar o Python? (Responda com 's' para sim ou 'n' para não)"
    $respPython = $respPython.ToLower()
    if (($respPython -eq "s") -and (Test-Path $pythonExe)) {
        winget uninstall -e --id Python.Python.3.13
    } else {
        Write-Output "Você optou por não desinstalar o Python."
    }

    if (Test-Path $pythonDestinationDir) {
        Remove-Item $pythonDestinationDir -Recurse -Force
        Write-Output "Ambiente virtual do Python, bibliotecas e arquivos foram removidos."
    } else {
        Write-Output "Diretório $pythonDestinationDir não foi encontrado." 
    }

    if (Test-Path $startMenuShortcut) {
        Remove-Item $startMenuShortcut -Force 
        Write-Output "Atalho do Menu Iniciar foi removido."
    } else {
        Write-Output "Atalho do Menu Iniciar $startMenuShortcut não foi encontrado."
    }
    
    if (Test-Path $desktopShortcut) {
        Remove-Item $desktopShortcut -Force 
        Write-Output "Atalho da Área de Trabalho foi removido."
    } else {
        Write-Output "Atalho da Área de Trabalho $desktopShortcut não foi encontrado."
    }

    Write-Output "Desinstalação concluída com sucesso."
}

uninstall_crosshair