@COLOR 06 & MODE CON
@ECHO OFF
@CLS

REM ------------------------------------------------------
REM -*- NOEXTRA PROGRAM RG-ASM AND COMPRESSION PROGRAM -*-
REM ------------------------------------------------------

SET NAME=Intro_47
SET NAMEASMFILE=%NAME%.S
SET NAMEPRGFILE=%NAME%.PRG
SET NAMETOSFILE=%NAME%.TOS
SET NAMEERRFILE=%NAME%.ERR

del *.bak 2>NUL 1>NUL
del %NAMEPRGFILE% 2>NUL 1>NUL
del %NAMETOSFILE% 2>NUL 1>NUL
del %NAMEERRFILE% 2>NUL 1>NUL

SET FOLDER-BIN=.\
SET RG-ASM-EXE=%FOLDER-BIN%rg-asm-0.14.16-windows-x64.exe
SET OPTIONS-RG-ASM=-O -m 68000 --warn-level=0 --color --summary --errors %NAMEERRFILE% --error-format default
SET PROGRAM=%RG-ASM-EXE%
IF NOT EXIST %PROGRAM% GOTO :Error_Tools_Access
::
:: # rg-asm :  https://rg.atari.org/tools/rg-asm/
::
:: -m <CPU>	            Target CPU: 68000..68060
:: -o <FILE>	        Output path, honoured verbatim.
:: --warn-level <LEVEL>	silent (0), regular (1, default), verbose (2), strict (3).
:: --error-format <FMT>	Diagnostic style: default, dasm, brief, terse.
:: --errors <FILE>	    Write diagnostics to FILE
:: -O                   Enable the dialect's size-optimisation preset
:: --summary            Show the post-assembly bytes/cycles summary table on interactive stderr
::

ECHO --------------------------------------------------------------
ECHO -*- NOEXTRA COMPILATION with RG-ASM AND COMPRESSION SCRIPT -*-
ECHO ----------------------------------- ASSEMBLE -----------------
ECHO %RG-ASM-EXE% %OPTIONS-RG-ASM% %NAMEASMFILE%
ECHO --------------------------------------------------------------
%RG-ASM-EXE% %OPTIONS-RG-ASM% %NAMEASMFILE%
IF ERRORLEVEL 1 GOTO :Error_Compilation
ECHO ----------------------- COMPILED! ----------------------------
GOTO :End_label

:Error_Tools_Access
ECHO ---------------------- NO TOOL(S) ACCESS ---------------------
ECHO %PROGRAM% not found!
GOTO :End_label

:Error_Compilation
ECHO ------------------- COMPILATION ERROR(S) ---------------------
GOTO :End_label

:End_label
ECHO ------------------------ WARNING(S) --------------------------
IF EXIST %NAMEERRFILE% TYPE %NAMEERRFILE%
PAUSE
@ECHO ON
