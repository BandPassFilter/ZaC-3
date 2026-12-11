def read_data(data, i):
    if i < len(data):
        return data[i]
    else:
        return data[len(data)-1]

def create_verilogROM(vfile, hfile):
    """
    create_verilogROM(file)
    creates a verilog ROM binary file to be used in FPGA RTL simulation testbenches.

    input: file = filename string for input binary file
    output: testROM.v
    """

    # initialise header block

    # write main data loop
    hfile.seek(0)
    data = hfile.read()
    byte = 0
    line = ""
    address = 0

    if len(data) < 0x50000:
        max_address = len(data)
    else:
        max_address = 0x50000

    for i in range(0, max_address, 4):
        if (format(read_data(data, i), '02X') + format(read_data(data, i+1), '02X') + format(read_data(data, i+2), '02X') + format(read_data(data, i+3), '02X') == "00000000"):
            line = ""
        else:
            line = format(data[i+3], '02X') + format(data[i+2], '02X') + format(data[i+1], '02X') + format(data[i], '02X') + "\n"
        address += 4
        vfile.write(line)
    vfile.close()
   
import sys
#os.system('cls' if os.name == 'nt' else 'clear')
args = sys.argv
filename = args[1]

output_filename = filename[:-4] + ".bin"
#output_file = open(output_filename, "wb+") # create output.
v_filename = filename[:-4] + ".v"
v_file = open("testROM.v", "w")

hfile = open(output_filename, 'rb')
vfile = open("ROM.mem", 'w')
create_verilogROM(vfile, hfile)