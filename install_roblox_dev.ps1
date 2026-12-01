# ============================================================================
# install_roblox_dev.ps1
# Полная настройка окружения для разработки Roblox-игр (Luau)
# ЗАПУСКАТЬ ОТ ИМЕНИ АДМИНИСТРАТОРА
# ============================================================================

$ErrorActionPreference = "Stop"

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Настройка окружения для Roblox-разработки" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

# Проверка прав администратора
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Этот скрипт нужно запускать от имени Администратора!"
    Write-Host "Правый клик на PowerShell -> 'Запуск от имени администратора'" -ForegroundColor Yellow
    exit 1
}

# Проверка winget
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Warning "winget не найден. Установите 'App Installer' из Microsoft Store."
    exit 1
}

function Install-WingetPackage {
    param([string]$Name, [string]$DisplayName)
    Write-Host "Установка: $DisplayName..." -ForegroundColor Yellow
    $result = winget install $Name --silent --accept-package-agreements --accept-source-agreements 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✓ $DisplayName установлен" -ForegroundColor Green
    } else {
        Write-Warning "  ✗ $DisplayName не установлен (код $LASTEXITCODE)"
    }
}

# ==================== БАЗОВЫЕ ИНСТРУМЕНТЫ ====================
Write-Host "`n=== Этап 1: Базовые инструменты ===" -ForegroundColor Cyan

Install-WingetPackage "Git.Git" "Git"
Install-WingetPackage "Microsoft.VisualStudioCode" "Visual Studio Code"
Install-WingetPackage "BlenderFoundation.Blender" "Blender (3D модели)"
Install-WingetPackage "GIMP.GIMP" "GIMP (текстуры и 2D арт)"
Install-WingetPackage "Audacity.Audacity" "Audacity (звук)"
Install-WingetPackage "7zip.7zip" "7-Zip (архиватор)"

# ==================== ROJO (синхронизация кода) ====================
Write-Host "`n=== Этап 2: Rojo (скачивание вручную) ===" -ForegroundColor Cyan
Write-Host "Rojo не доступен через winget. Скачай последнюю версию:" -ForegroundColor Yellow
Write-Host "  https://github.com/rojo-rbx/rojo/releases" -ForegroundColor Cyan
Write-Host "  Выбери rojo-x.x.x-win.zip -> распакуй -> rojo.exe добавь в PATH" -ForegroundColor Gray

# ==================== WALLY (менеджер пакетов Luau) ====================
Write-Host "`n=== Этап 3: Wally (скачивание вручную) ===" -ForegroundColor Cyan
Write-Host "Wally не доступен через winget. Скачай:" -ForegroundColor Yellow
Write-Host "  https://github.com/UpliftGames/wally/releases" -ForegroundColor Cyan
Write-Host "  Выбери wally.exe -> положи в папку с Projekтами или в PATH" -ForegroundColor Gray

# ==================== НАСТРОЙКА VS CODE ====================
Write-Host "`n=== Этап 4: Расширения VS Code ===" -ForegroundColor Cyan
Write-Host "Установи в VS Code расширения:" -ForegroundColor Yellow
Write-Host "  1. Roblox LSP (Автодополнение Luau)" -ForegroundColor Gray
Write-Host "  2. Rojo (Синхронизация со Studio)" -ForegroundColor Gray
Write-Host "  3. Lua (подсветка синтаксиса)" -ForegroundColor Gray

# ==================== ИТОГ ====================
Write-Host "`n============================================" -ForegroundColor Green
Write-Host "  Базовая установка завершена!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host "`nСледующие шаги (выполни вручную):" -ForegroundColor Cyan
Write-Host "  1. Установи rojo.exe и wally.exe (см. ссылки выше)"
Write-Host "  2. Установи расширения в VS Code"
Write-Host "  3. Клонируй репозиторий:"
Write-Host "     git clone https://github.com/ProWarm/roblox-hanoi-simulator.git"
Write-Host "  4. Открой папку в VS Code"
Write-Host ""