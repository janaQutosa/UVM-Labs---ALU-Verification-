`include "uvm_macros.svh"
import uvm_pkg::*;

class ALU_Subscriber extends uvm_subscriber #(alu_sequence_item);
    alu_sequence_item sub;
    covergroup aluCoverage;
        A: coverpoint sub.A;
        B: coverpoint sub.B;
        Opcode: coverpoint sub.Opcode;
        Result: coverpoint sub.Result;
        Error: coverpoint sub.Error;
    endgroup
    `uvm_component_utils(ALU_Subscriber)

    function new(string name, uvm_component parent);
        super.new(name, parent);
        aluCoverage = new();
        sub = new();
    endfunction

    function void write(alu_sequence_item t);
        sub.A = t.A;
        sub.B = t.B;
        sub.Opcode = t.Opcode;
        sub.Result = t.Result;
        sub.Error = t.Error;
        aluCoverage.sample();
    endfunction

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info(get_type_name(), 
            $sformatf("Coverage: %0.2f%%", aluCoverage.get_coverage()), UVM_HIGH);
    endfunction

endclass