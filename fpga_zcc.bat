@echo off
set "file=%~1"
zcc_compile %file%
asm %file:.c=.asm%
py createverilog.py %file:.c=.bin%
movfile.bat