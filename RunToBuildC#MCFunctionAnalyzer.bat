@echo off
setlocal
cd /d "%~dp0"
if "%~1"=="" goto root
if /i "%~1"=="all" goto all

set "VER=%~1"
if not exist "MCFunctionRule\Versions\%VER%\MCCommandLexer.g4" (
  echo Unknown command grammar version: %VER% 1>&2
  exit /b 1
)
if not exist "MCFunctionRule\Versions\%VER%\MCCommandParser.g4" (
  echo Missing parser grammar for version: %VER% 1>&2
  exit /b 1
)

set "PKG_VER=%VER:.=_%"
set "PKG=MinecraftLanguageServer.CommandParsers.V%PKG_VER%"
set "LEX_OUT=.\MCFunctionRuleToken\Versions\%VER%\Lexer\C#"
set "PAR_OUT=.\MCFunctionRuleToken\Versions\%VER%\Parser\C#"
if not exist "%LEX_OUT%" mkdir "%LEX_OUT%"
if not exist "%PAR_OUT%" mkdir "%PAR_OUT%"

java -jar antlr-4.13.2-complete.jar -package %PKG% -o "%LEX_OUT%" "%cd%\MCFunctionRule\Versions\%VER%\MCCommandLexer.g4"
if errorlevel 1 exit /b 1
java -jar antlr-4.13.2-complete.jar -lib "%LEX_OUT%" -package %PKG% -o "%PAR_OUT%" "%cd%\MCFunctionRule\Versions\%VER%\MCCommandParser.g4"
if errorlevel 1 exit /b 1
exit /b 0

:all
for /d %%D in ("MCFunctionRule\Versions\*") do (
  if exist "%%~fD\MCCommandLexer.g4" (
    call "%~f0" "%%~nxD"
    if errorlevel 1 exit /b 1
  )
)
exit /b 0

:root
java -jar antlr-4.13.2-complete.jar -o .\MCFunctionRuleToken\Lexer\C# %cd%\MCFunctionRule\MCCommandLexer.g4
java -jar antlr-4.13.2-complete.jar -lib .\MCFunctionRuleToken\Lexer\C# -o .\MCFunctionRuleToken\Parser\C# %cd%\MCFunctionRule\MCCommandParser.g4
exit /b %errorlevel%