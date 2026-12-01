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
    vfile.write("module ROM(clk, mem_rd, address, byte_mode, q);" + "\n")
    vfile.write("\t" + "input clk;" + "\n" + "\t" + "input [19:0] address;" + "\n" + "\t" + "input byte_mode;" + "\n" + "\t" + "output [31:0] q;" + "\n" + "\t" + "input mem_rd;" + "\n")
    vfile.write("\t" + "reg [31:0] internal_q = 0;" + "\n")
    vfile.write("\t" + "assign q[31:0] = internal_q[31:0];" + "\n")
    vfile.write("\t" + "always @ (posedge clk) begin" + "\n")
    #vfile.write("\t" + "\t" + "internal_q[31:0] = 0;" + "\n")
    vfile.write("\t" + "\t" + "if (mem_rd) begin" + "\n")
    vfile.write("\t" + "\t" + "\t" + "case({address[19:2], 2'b00})" + "\n")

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
            line = "\t\t\t\t" + "20'h" + str(hex(address)[2:]) + ": internal_q = 32'h" + format(data[i+3], '02X') + format(data[i+2], '02X') + format(data[i+1], '02X') + format(data[i], '02X') + ";" + "\n"
        address += 4
        vfile.write(line)

    vfile.write("\t\t\t\t" + "default: internal_q = 32'b0;" + "\n")
    vfile.write("\t\t\t" + "endcase" + "\n")
    vfile.write("\t" + "\t" + "\t" + "if (byte_mode) begin" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" +"if (address[1:0] == 2'b00) begin" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" + "\t" + "internal_q[31:0] = {24'd0, internal_q[7:0]};" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" + "end else if (address[1:0] == 2'b01) begin" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" + "\t" + "internal_q[31:0] = {24'd0, internal_q[15:8]};" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" + "end else if (address[1:0] == 2'b10) begin" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" + "\t" + "internal_q[31:0] = {24'd0, internal_q[23:16]};" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" + "end else if (address[1:0] == 2'b11) begin" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" + "\t" + "internal_q[31:0] = {24'd0, internal_q[31:24]};" + "\n")
    vfile.write("\t" + "\t" + "\t" + "\t" + "end" + "\n")
    vfile.write("\t" + "\t" + "\t" + "end" + "\n")
    vfile.write("\t" + "\t" + "end" + "\n")
    vfile.write("\t" + "end" + "\n")
    vfile.write("endmodule" + "\n")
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
vfile = open("ROM.v", 'w')
create_verilogROM(vfile, hfile)