@echo off
echo "Starting build for project LEAP"

:: Gets the date to be used to address the builds
echo %date% 
SET mm=%date:~4,2% 
SET dd=%date:~7,2% 
SET yyyy=%date:~10,4% 

cd ..

:: Creates the directory for builds and game if they do not already exist
mkdir Builds
mkdir game

:: Rebuilds the Leap.sln file in Debug mode
devenv "Leap.sln" /rebuild Debug

:: Copy DLLs and Exe to the game
xcopy /Y SDL2\lib\x64\*.dll game\ 
xcopy /Y x64\Debug\Leap.exe game\ 

:: Builds a new zip file with all the required files to run that build and puts build into Builds folder
tar.exe -a -c -f "Builds\LEAP_%mm%_%dd%_%yyyy%_DEBUG.zip" "SFX" "Sprites" "CSVs" "game"
rmdir /s /q "game"

echo . 
echo "All builds completed."
pause