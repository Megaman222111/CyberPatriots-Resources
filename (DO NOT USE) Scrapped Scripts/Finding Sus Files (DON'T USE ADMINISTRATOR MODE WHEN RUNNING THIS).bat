@echo

REM Looking for sus files. It will return a lot fo files, but only some will actually be sus.

dir /s /b C:\Users\*.jpg C:\Users\*.png C:\Users\*.gif C:\Users\*.mp3 C:\Users\*.mpa C:\Users\*.7z C:\Users\*.zip C:\Users\*.deb C:\Users\*.pkg C:\Users\*.tar.gz C:\Users\*.bat C:\Users\*.msi C:\Users\*.exe C:\Users\*.ai C:\Users\*.bmp C:\Users\*.jpeg C:\Users\*.ps C:\Users\*.psd C:\Users\*.3g2 C:\Users\*.3gp C:\Users\*.avi C:\Users\*.flv C:\Users\*.h264 C:\Users\*.m4v C:\Users\*.mp4 C:\Users\*.mkv C:\Users\*.mov C:\Users\*.mpg C:\Users\*.mpeg C:\Users\*.pdf C:\Users\*.doc C:\Users\*.docx>temp.txt

pause