@echo off
REM =============================================================================
REM GeneXus Language Package Installer for Notepad++
REM Author: Fernando Cañete
REM Version: 1.0.0
REM Date: 2026-02-12
REM =============================================================================

echo.
echo ========================================================================
echo   GeneXus Language Package for Notepad++ - Installer
echo ========================================================================
echo.
echo This installer will copy the GeneXus.xml file to your Notepad++
echo user-defined languages folder.
echo.

REM Check if running as admin (optional but recommended)
net session >nul 2>&1
if %errorLevel% == 0 (
    echo Running with administrator privileges...
) else (
    echo Note: Not running as administrator. This is usually fine.
)
echo.

REM Define paths
set "APPDATA_PATH=%APPDATA%\Notepad++"
set "UDL_FOLDER=%APPDATA_PATH%\userDefineLangs"
set "SOURCE_FILE=GeneXus.xml"
set "DEST_FILE=%UDL_FOLDER%\GeneXus.xml"

REM Check if Notepad++ config folder exists
if not exist "%APPDATA_PATH%" (
    echo ERROR: Notepad++ configuration folder not found!
    echo Expected location: %APPDATA_PATH%
    echo.
    echo Please make sure Notepad++ is installed and has been run at least once.
    echo.
    pause
    exit /b 1
)

echo [OK] Found Notepad++ configuration folder
echo     Location: %APPDATA_PATH%
echo.

REM Create userDefineLangs folder if it doesn't exist
if not exist "%UDL_FOLDER%" (
    echo Creating userDefineLangs folder...
    mkdir "%UDL_FOLDER%"
    if %errorLevel% neq 0 (
        echo ERROR: Could not create folder!
        pause
        exit /b 1
    )
    echo [OK] Folder created successfully
) else (
    echo [OK] Found userDefineLangs folder
)
echo     Location: %UDL_FOLDER%
echo.

REM Check if source file exists
if not exist "%SOURCE_FILE%" (
    echo ERROR: Source file '%SOURCE_FILE%' not found!
    echo.
    echo Please make sure you run this installer from the same folder
    echo where GeneXus.xml is located.
    echo.
    pause
    exit /b 1
)

echo [OK] Found source file: %SOURCE_FILE%
echo.

REM Check if destination file already exists
if exist "%DEST_FILE%" (
    echo WARNING: GeneXus.xml already exists in the destination folder!
    echo.
    echo Do you want to overwrite it? (Y/N)
    set /p "OVERWRITE="
    
    if /i not "%OVERWRITE%"=="Y" (
        echo.
        echo Installation cancelled by user.
        echo.
        pause
        exit /b 0
    )
    echo.
    echo Overwriting existing file...
)

REM Copy the file
echo Installing GeneXus language definition...
copy /Y "%SOURCE_FILE%" "%DEST_FILE%" >nul
if %errorLevel% neq 0 (
    echo ERROR: Could not copy file!
    echo.
    echo Please check that:
    echo 1. You have write permissions to the folder
    echo 2. Notepad++ is closed
    echo 3. The file is not locked by another program
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================================================
echo   Installation Successful!
echo ========================================================================
echo.
echo The GeneXus language package has been installed successfully.
echo.
echo Next steps:
echo 1. Close Notepad++ if it's currently running
echo 2. Start Notepad++
echo 3. Open a .gx or .prg file
echo 4. Go to Language menu - you should see "GeneXus" in the list
echo.
echo The syntax highlighting will be applied automatically to .gx and .prg files.
echo.
echo Installation details:
echo     Source: %SOURCE_FILE%
echo     Destination: %DEST_FILE%
echo.
echo ========================================================================
echo.

REM Ask if user wants to open the installation folder
echo Would you like to open the installation folder? (Y/N)
set /p "OPENFOLDER="

if /i "%OPENFOLDER%"=="Y" (
    explorer "%UDL_FOLDER%"
)

echo.
echo Thank you for using GeneXus Language Package for Notepad++!
echo.
echo Report issues at: https://github.com/fcañete/genexus-notepadpp/issues
echo.
pause
