@echo off
set "file=%~1"
zcc_compile %file%
asm %file:.c=.asm%