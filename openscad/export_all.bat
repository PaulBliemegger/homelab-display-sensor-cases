@echo off
rem Windows: writes every STL into the folder "export". Takes a few minutes.
cd /d "%~dp0"
set "SCAD=C:\Program Files\OpenSCAD\openscad.com"
if not exist export mkdir export
call :make test_parts fit_card insert_test screw_test cartridge_foot cartridge_foot_press closure_box closure_lid plunger_coupon plunger screen_frame rail display_gauge cartridge_floor xiao_wall_test holders press_test tv_corner_front tv_corner_back
call :make tv front back rail handle keys plunger knob foot
call :make cartridge floor console cartridge label label_plate label_cat keys
call :make controller front back stand dpad button pills
call :make minimal_frame front back rail foot_left foot_right dot plunger
call :make tile front_fade front_rows back dot
pause
exit /b
:make
set "FILE=%~1"
:next
shift
if "%~1"=="" exit /b
echo %FILE% %~1
"%SCAD%" -q -o "export\%FILE%_%~1.stl" -D "part=\"%~1\"" "%FILE%.scad" || echo   FAILED
goto next
