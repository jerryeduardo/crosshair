$pythonExe = "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe"
$pythonDestinationDir = "$env:USERPROFILE\Documents\Crosshair"
$venvDir = "$pythonDestinationDir\ch-env"
$startMenuShortcut = "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\Crosshair.lnk"
$desktopShortcut = "$env:USERPROFILE\Desktop\Crosshair.lnk"

function install_python {
    Write-Output "Verificando se o Python está instalado. Se não estiver, a instalação será iniciada..."
    Start-Sleep -Seconds 15
    # Verifica Python
    try {
        if (Test-Path $pythonExe) {
            $pythonVersion = & $pythonExe --version
            Write-Output "Python já está instalado: ($pythonVersion)"
        } else {
            throw "Python não está instalado."
        }
    } catch {
        Write-Output "Python não está instalado. Instalando via winget..."
        winget install -e --id Python.Python.3.13
    }
}

function install_venv_libs_files {
    Write-Output "Iniciando a criação do ambiente virtual do Python e a instalação da biblioteca necessária..."
    & $pythonExe -m venv $venvDir
    Write-Output "O ambiente virtual 'ch-env' foi criado no diretório $venvDir"

    & "$venvDir\Scripts\python.exe" -m pip install PyQt5
    Write-Output "A biblioteca PyQt5 foi instalada."    

    Write-Output "Criação do ambiente virtual e a instalação da biblioteca concluída com sucesso."

    Write-Output "Iniciando a instalação dos arquivos..."
    New-Item -ItemType Directory -Force -Path $pythonDestinationDir | Out-Null
    Copy-Item *.py $pythonDestinationDir
    Write-Output "Todos os arquivos .py foram copiados para $pythonDestinationDir"

    New-Item -ItemType Directory -Force -Path "$pythonDestinationDir\assets\icons\64x64" | Out-Null
    Copy-Item "assets\icons\64x64\crosshair.ico" "$pythonDestinationDir\assets\icons\64x64" -Force
    $WshShell = New-Object -ComObject WScript.Shell 
    $Shortcut = $WshShell.CreateShortcut($startMenuShortcut) 
    $Shortcut.TargetPath = "$pythonDestinationDir\ch-env\Scripts\pythonw.exe"
    $Shortcut.Arguments = "$pythonDestinationDir\crosshair.py"
    $Shortcut.IconLocation = "$pythonDestinationDir\assets\icons\64x64\crosshair.ico"
    $Shortcut.Save()
    Copy-Item $startMenuShortcut $desktopShortcut -Force
    Write-Output "O atalho do programa foi copiado para o Menu Iniciar e para a Área de Trabalho."

    Write-Output "Instalação dos arquivos concluída com sucesso."
    Write-Output "Instalação concluída com sucesso."
}

install_python
install_venv_libs_files