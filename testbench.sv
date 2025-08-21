`include "uvm_macros.svh"
import uvm_pkg::*;

module ALU_TestBench;
    logic clk;
    logic rst;
    ALU_Interface intf(clk, rst);
    
    // Clock generation
    always #5 clk = ~clk;
    
    // Reset generation
    initial begin
        clk = 0;
        rst = 0;
        #1;
        rst = 1;
        #1;
        rst = 0;
    end
    
    // DUT instantiation
    alu alu_dut (
        .clk(clk),
        .rst(rst),
        .A(intf.A),
        .B(intf.B),
        .Opcode(intf.Opcode),
        .Result(intf.Result),
        .Error(intf.Error)
    );
    
    // Set interface in config_db
    initial begin
        uvm_config_db#(virtual ALU_Interface)::set(uvm_root::get(), "*", "vif", intf);
    end
    
    // Run test
    initial begin
        run_test("ALU_Random_Test");
    end
    
    // Simple waveform dumping (comment out if not needed)
    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, ALU_TestBench);
    end

endmodule