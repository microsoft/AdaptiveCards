REM @echo off
REM This script copies the dll and winmd files to have different names to be signed and copies them back

REM setting platform variables
set AC=AdaptiveCards
set ACUWP=AdaptiveCards.Rendering.WinUI3
set ACOM=AdaptiveCards.ObjectModel.WinUI3

REM setting path variables
set ACROOT=source\uwp\winui3\
set ACPATH=AdaptiveCardRenderer\
set ACPATHOM=AdaptiveCardsObjectModel\
set BINPATH=Release\

if "%2" == "" goto :usage
if "%1" == "sign" goto :sign
if "%1" == "afterSign" goto :afterSign

goto :usage

:sign
pushd "%2"

REM AdaptiveCards
echo %ACPATH%
REM AdaptiveCards UWP

mkdir tosign\%ACPATH%\Win32
mkdir tosign\%ACPATH%\x64
mkdir tosign\%ACPATH%\ARM64
mkdir tosign\%ACPATH%\AnyCPU

call :checkedCopy %ACROOT%\Release\%ACPATH%%ACUWP%.winmd tosign\%ACPATH%%ACUWP%.winmd
call :checkedCopy %ACROOT%Release\%ACPATH%%ACUWP%.dll tosign\%ACPATH%Win32\%ACUWP%.dll
call :checkedCopy %ACROOT%x64\Release\%ACPATH%%ACUWP%.dll tosign\%ACPATH%x64\%ACUWP%.dll
call :checkedCopy %ACROOT%ARM64\Release\%ACPATH%%ACUWP%.dll tosign\%ACPATH%ARM64\%ACUWP%.dll
for %%F in (net6.0 net8.0 net10.0) do (
    mkdir tosign\%ACPATH%AnyCPU\%%F
    call :checkedCopy %ACROOT%AnyCPU\RendererCsProjection\Release\%%F-windows10.0.17763.0\RendererCsProjection.dll tosign\%ACPATH%AnyCPU\%%F\RendererCsProjection.dll
)

REM AdaptiveCards
echo %ACPATHOM%
REM AdaptiveCards ObjectModel

mkdir tosign\%ACPATHOM%\Win32
mkdir tosign\%ACPATHOM%\x64
mkdir tosign\%ACPATHOM%\ARM64
mkdir tosign\%ACPATHOM%\AnyCPU

call :checkedCopy %ACROOT%\Release\%ACPATHOM%%ACOM%.winmd tosign\%ACPATHOM%%ACOM%.winmd
call :checkedCopy %ACROOT%Release\%ACPATHOM%%ACOM%.dll tosign\%ACPATHOM%Win32\%ACOM%.dll
call :checkedCopy %ACROOT%x64\Release\%ACPATHOM%%ACOM%.dll tosign\%ACPATHOM%x64\%ACOM%.dll
call :checkedCopy %ACROOT%ARM64\Release\%ACPATHOM%%ACOM%.dll tosign\%ACPATHOM%ARM64\%ACOM%.dll
for %%F in (net6.0 net8.0 net10.0) do (
    mkdir tosign\%ACPATHOM%AnyCPU\%%F
    call :checkedCopy %ACROOT%AnyCPU\ObjectModelCsProjection\Release\%%F-windows10.0.17763.0\ObjectModelCsProjection.dll tosign\%ACPATHOM%AnyCPU\%%F\ObjectModelCsProjection.dll
)

popd
goto :end

:afterSign
pushd "%2"

REM AdaptiveCards
call :checkedCopy signed\%ACPATH%%ACUWP%.winmd %ACROOT%Release\%ACPATH%%ACUWP%.winmd
call :checkedCopy signed\%ACPATH%Win32\%ACUWP%.dll %ACROOT%Release\%ACPATH%%ACUWP%.dll
call :checkedCopy signed\%ACPATH%x64\%ACUWP%.dll %ACROOT%x64\Release\%ACPATH%%ACUWP%.dll
call :checkedCopy signed\%ACPATH%ARM64\%ACUWP%.dll %ACROOT%ARM64\Release\%ACPATH%%ACUWP%.dll
for %%F in (net6.0 net8.0 net10.0) do (
    call :checkedCopy signed\%ACPATH%AnyCPU\%%F\RendererCsProjection.dll %ACROOT%AnyCPU\RendererCsProjection\Release\%%F-windows10.0.17763.0\RendererCsProjection.dll
)

REM AdaptiveCardsObjectModel
call :checkedCopy signed\%ACPATHOM%%ACOM%.winmd %ACROOT%Release\%ACPATHOM%%ACOM%.winmd
call :checkedCopy signed\%ACPATHOM%Win32\%ACOM%.dll %ACROOT%Release\%ACPATHOM%%ACOM%.dll
call :checkedCopy signed\%ACPATHOM%x64\%ACOM%.dll %ACROOT%x64\Release\%ACPATHOM%%ACOM%.dll
call :checkedCopy signed\%ACPATHOM%ARM64\%ACOM%.dll %ACROOT%ARM64\Release\%ACPATHOM%%ACOM%.dll
for %%F in (net6.0 net8.0 net10.0) do (
    call :checkedCopy signed\%ACPATHOM%AnyCPU\%%F\ObjectModelCsProjection.dll %ACROOT%AnyCPU\ObjectModelCsProjection\Release\%%F-windows10.0.17763.0\ObjectModelCsProjection.dll
)

popd
goto :end

:checkedCopy
copy %1 %2
if %errorlevel% NEQ 0 (
    popd
    echo "copy failed"
    REM exit 1
)
REM exit /b

:usage
echo "Usage: CopySignFiles <sign | afterSign> <root of the repo>"
echo "Will copy the binary release from <root>\Release to be sent to signed"

:end
