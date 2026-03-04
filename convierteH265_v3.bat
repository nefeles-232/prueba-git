
@echo off
setlocal enabledelayedexpansion

REM PROBADO Y FUNCIONANADO
rem  convierte los archivos de un directorio y los coloca en otro directorio que se indican al ppio del script
rem  si los ficheros estan en un directorio, en la salida estan SIN el directorio

rem === DIRECTORIOS  ===
set "directorio_inicial=D:\convierte\h265-in"
set "directorio_salida=D:\convierte\h265-out"

REM rem === COMPROBAR DIRECTORIOS ===
REM if not exist "%directorio_inicial%" (
    REM echo [ERROR] El directorio de entrada no existe: %directorio_inicial%
    REM exit /b
REM )

REM if not exist "%directorio_salida%" (
    REM echo [INFO] Creando directorio de salida: %directorio_salida%
    REM mkdir "%directorio_salida%"
REM )

rem === PROCESAR TODOS LOS ARCHIVOS ===
for /r "%directorio_inicial%" %%f in (*) do (
    rem Obtener nombre y extensión del archivo
    set "nombre_archivo=%%~nxf"
	echo Fichero entrada: !nombre_archivo!

    rem Crear ruta de salida (mismo nombre de archivo en el directorio de salida)
    set "OUTPUT_FILE=%directorio_salida%\!nombre_archivo!"
	echo Fichero salida: !OUTPUT_FILE!
	
    echo ----------------------------------------------------
    echo Procesando: %%f
    echo Guardando en: !OUTPUT_FILE!

  REM Ejecutar FFMPEG
  REM --------------------------------------------
  REM Convierte en formato H265; CRF por defecto: 28
  REM  ffmpeg -y -i "%%f" -c:v libx265 -vtag hvc1 -map 0 -c:a copy -c:s copy "!OUTPUT_FILE!"
  
  
  REM Convierte H265, Salida .mkv  ######  OPCION MAS NORMAL######
  REM  -crf 23  # calidad media alta
  REM  -map 0 → incluye todo lo que ya trae la película: vídeo,audios, todos los subtítulos existentes (los que sean)
  REM  -map 1 → añade el nuevo SRT
  
 ffmpeg -y -i "%%f" -map 0 -c:v libx265 -crf 23 -c:a copy -c:s copy "!OUTPUT_FILE!"

rem Con SUBTITULOS soft- se pueden activar y desactivar 
REM ------------------------------------------------------
rem Para etiquetarlo con el idioma, hay que indicar el indice s:indice

REM #### AÑADE SUBTITULO EN PISTA S:0 Y LO ETIQUETA como spanish. No hay mas subtitulos
rem  ffmpeg -y -i "%%f" -i "subtitulos.srt" -map 0 -map 1:0 -c:v libx265 -crf 23 -c:a copy -c:s srt  -metadata:s:s:0 language=eng "!OUTPUT_FILE!"

REM ###### AÑADE SUBTITULO EN PISTA S:1 Y LO ETIQUETA como spanish. En la pista s:0 ya hay otro subtitulo.
REM ffmpeg -y -i "%%f" -i "subtitulos.srt" -map 0 -map 1:0 -c:v libx265 -crf 23 -c:a copy -c:s copy -metadata:s:s:1 language=eng "!OUTPUT_FILE!"

REM  ### AÑADE SUBTITULO A CONTINUACION, NO SE ETIQUETA
rem ffmpeg -y -i "%%f" -i "subtitulos.srt" -map 0 -map 1 -c:v libx265 -crf 23 -c:a copy -c:s copy  "!OUTPUT_FILE!"

	
    rem Verificar si ffmpeg se ejecutó correctamente
    if errorlevel 1 (
        echo [ERROR] Fallo al procesar: %%f
    ) else (
        echo [OK] Archivo convertido correctamente: %%f
    )
)

echo.
echo === PROCESAMIENTO COMPLETADO ===
pause
