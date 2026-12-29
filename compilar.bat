@echo off
rem Compila los documentos LaTeX de este repositorio con MiKTeX (o TeX Live).
rem Uso: doble clic y elegir un numero, o "compilar.bat N", o "compilar.bat todos".
rem Cada documento se compila en su carpeta: motor, bibliografia, motor, motor.
rem No necesita Perl ni latexmk. Ver COMPILAR.md.
setlocal EnableExtensions
cd /d "%~dp0"

if not "%~1"=="" (set OPCION=%~1& goto :elegido)
echo.
echo Documentos de este repositorio:
echo     1  example.tex
echo.
set /p OPCION=Numero del documento (o "todos"): 
:elegido
if "%OPCION%"=="1" call :compilar "." "example" pdflatex ninguna & goto :fin
if /i "%OPCION%"=="todos" (
  call :compilar "." "example" pdflatex ninguna
  goto :fin
)
echo Opcion no valida: %OPCION%
goto :fin

:compilar
rem %1 carpeta, %2 archivo sin .tex, %3 motor, %4 bibliografia
echo.
echo === %~1\%~2.tex  (%3, %4) ===
pushd "%~1"
%3 -interaction=nonstopmode "%~2.tex" >nul
if /i "%4"=="biber" biber "%~2" >nul
if /i "%4"=="bibtex" bibtex "%~2" >nul
%3 -interaction=nonstopmode "%~2.tex" >nul
%3 -interaction=nonstopmode -synctex=1 "%~2.tex" >nul
if exist "%~2.pdf" (echo    listo: %~1\%~2.pdf) else (echo    ERROR: revisa %~1\%~2.log)
popd
exit /b

:fin
echo.
pause
endlocal
