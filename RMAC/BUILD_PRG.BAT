@COLOR 06 & MODE CON
@ECHO OFF
@CLS

REM ----------------------------------------------------
REM -*- NOEXTRA PROGRAM RMAC AND COMPRESSION PROGRAM -*-
REM ----------------------------------------------------

SET NAME=Intro_46
SET NAMEASMFILE=%NAME%.S
SET NAMEPRGFILE=%NAME%.PRG
SET NAMETOSFILE=%NAME%.TOS
SET NAMEERRFILE=%NAME%.ERR

del *.bak 2>NUL 1>NUL
del %NAMEPRGFILE% 2>NUL 1>NUL
del %NAMETOSFILE% 2>NUL 1>NUL
del %NAMEERRFILE% 2>NUL 1>NUL

SET FOLDER-BIN=E:\Steem\E\RMAC\
SET RMAC-EXE=%FOLDER-BIN%rmac-2.2.24-win64.exe
SET RMAC-EXE-NEW=%FOLDER-BIN%rmac-2.7.3-win64.exe
SET OPTIONS-RMAC=-px -v -m68000 -v -l%NAMETXTFILE% -e%NAMEERRFILE%
SET OPTIONS-RMAC-DEBUG=-px -v -s -x -m68000 -l%NAMETXTFILE% -e%NAMEERRFILE%
SET PROGRAM=%RMAC-EXE-NEW%
IF NOT EXIST %PROGRAM% GOTO :Error_Tools_Access

::
:: http://rmac.is-slick.com/manual/rmac.html#the-command-line
::
:: -px  -> Generate executable with extended debug symbols
:: -v   -> Exports the list of all the sections
:: -s   -> Warns about non optimized jumps
:: -m   -> Switch CPU type
::

ECHO ------------------------------------------------------------
ECHO -*- NOEXTRA COMPILATION with RMAC AND COMPRESSION SCRIPT -*-
ECHO ----------------------- ASSEMBLE ---------------------------
ECHO %RMAC-EXE-NEW% %OPTIONS-RMAC% %NAMEASMFILE%
ECHO --------------------------------------------------------------
%RMAC-EXE% %OPTIONS-RMAC% %NAMEASMFILE%
IF ERRORLEVEL 1 GOTO :Error_Compilation
ECHO ----------------------- COMPILED! ----------------------------
GOTO :End_label

:Error_Compilation
ECHO ------------------- COMPILATION ERROR(S) ---------------------
GOTO :End_label

:End_label
ECHO ------------------------ WARNING(S) --------------------------
IF EXIST %NAMEERRFILE% TYPE %NAMEERRFILE%
PAUSE
@ECHO ON