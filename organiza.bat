@echo off
setlocal enabledelayedexpansion
cls
echo *--------------------------------------------------------------------------------------
echo * Utileria que organiza en folders de nombre fecha de creacion, todo los files del tipo 
echo * definido, en este caso: jpg, png gif. 
echo *
echo *     organiza [enter],  en la carpeta actual
echo *
echo *     organiza c:\folder\subfolder [enter], Dentro del path definido
echo *	   
echo *--------------------------------------------------------------------------------------

:: Si se pasa un parámetro, usarlo como ORIGEN; si no, usar el directorio actual
if "%~1"=="" (
    set "ORIGEN=%cd%"
    echo * En este momento el origen es directorio actual: %ORIGEN% !ORIGEN!
) else (
    set "ORIGEN=%~1"
    echo * En este momento el origen es: %ORIGEN% !ORIGEN!
)

echo * RGuzmanT 2026
echo * [ctrl-c] para redefinir o pasar parametro, [enter] continuar para folder actual
echo *--------------------------------------------------------------------------------------

pause


echo Inicia organizacion de archivos en: %ORIGEN%
echo *--------------------------------------------------------------------------------------

:: Lista de extensiones a procesar
for %%E in (jpg png gif) do (
    echo --- Procesando extensión: %%E ---

    :: Recorremos todos los archivos con esa extensión
    for %%F in ("%ORIGEN%\*.%%E") do (
        if exist "%%~fF" (
            echo Archivo: %%~nxF

            :: Obtenemos fecha de modificación con PowerShell en formato YYYY-MM-DD
            for /f "usebackq tokens=* delims=" %%D in (`powershell -NoLogo -NoProfile -Command "(Get-Item '%%~fF').LastWriteTime.ToString('yyyy-MM-dd')"`) do (
                set "FECHA=%%D"
            )

            echo Fecha obtenida: !FECHA!

            :: Carpeta destino
            set "DESTINO=%ORIGEN%\!FECHA!"

            if not exist "!DESTINO!" (
                echo Creando carpeta: !DESTINO!
                mkdir "!DESTINO!"
            )

            echo Moviendo %%~nxF a !DESTINO!
            move "%%~fF" "!DESTINO!\" >nul
            echo *
        )
    )
)

echo ¡Proceso completado!
pause
