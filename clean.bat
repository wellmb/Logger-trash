@echo off
:: Включаем поддержку русского языка в консоли
chcp 65001 >nul

:: Умный поиск пути к рабочему столу через реестр
for /f "usebackq tokens=2,*" %%A in (`reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders" /v Desktop`) do set "DESKTOP=%%B"

:: Расширяем переменные среды (типа %USERPROFILE%)
for /f "delims=" %%i in ('echo %DESKTOP%') do set "DESKTOP=%%i"

echo Переходим в: "%DESKTOP%"
cd /d "%DESKTOP%"

:: Создаем папки
if not exist "Programs" mkdir "Programs"
if not exist "TextFiles" mkdir "TextFiles"
if not exist "Images" mkdir "Images"
if not exist "Archives" mkdir "Archives"

:: Перемещаем файлы (скрываем ошибки, если файлов нет)
move *.exe "Programs\" >nul 2>&1
move *.msi "Programs\" >nul 2>&1
move *.txt "TextFiles\" >nul 2>&1
move *.doc* "TextFiles\" >nul 2>&1
move *.pdf "TextFiles\" >nul 2>&1
move *.jpg "Images\" >nul 2>&1
move *.png "Images\" >nul 2>&1
move *.zip "Archives\" >nul 2>&1
move *.rar "Archives\" >nul 2>&1

echo.
echo [ГОТОВО] Стол очищен!
pause
