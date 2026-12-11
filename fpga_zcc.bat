@echo off
set "file=%~1"
zcc_compile %file%
asm %file:.c=.asm%
py createverilog_mem.py %file:.c=.bin%
copy ROM.mem C:\Documents\Shared\ZaC-3_FPGA