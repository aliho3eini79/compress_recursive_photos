@echo off
setlocal enabledelayedexpansion
set ROOT_PATH=%~dp0

:: فرمت‌های تصویری که می‌خواهید فشرده شوند
for /R "%ROOT_PATH%" %%F in (*.jpg *.jpeg *.png *.bmp *.gif *.tiff) do (
  echo Processing: "%%F"
  set "FILENAME=%%~nF"
  set "EXT=%%~xF"
  set "DIR=%%~dpF"
  set "TEMPFILE=!DIR!!FILENAME!_temp!EXT!"

  :: فشرده‌سازی با ImageMagick، حفظ ابعاد، کیفیت 85%
  magick "%%F" -strip -quality 85 "!TEMPFILE!"

  if exist "!TEMPFILE!" (
    :: جایگزینی فایل اصلی با فایل فشرده
    del "%%F"
    ren "!TEMPFILE!" "%%~nxF"
  ) else (
    echo Failed to compress "%%F"
  )
)

echo Done.
pause
