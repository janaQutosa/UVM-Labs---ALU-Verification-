`include "uvm_macros.svh"
import uvm_pkg::*;

class ALU_Monitor extends uvm_monitor;
    virtual ALU_Interface vif;
    uvm_analysis_port#(alu_sequence_item) port;
    alu_sequence_item packet;
    `uvm_component_utils(ALU_Monitor)

    function new(string name, uvm_component parent);
        super.new(name, parent);
        port = new("monitor_port", this);
        packet = new();
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual ALU_Interface)::get(this, "", "vif", vif))
            `uvm_fatal(get_type_name(), "Virtual interface not set at top level");
    endfunction

    task run_phase(uvm_phase phase);
        forever begin
            @(vif.MONITOR_CB);
            packet.A = vif.MONITOR_CB.A;
            packet.B = vif.MONITOR_CB.B;
            packet.Opcode = vif.MONITOR_CB.Opcode;
            `uvm_info(get_type_name(), $sformatf("Monitor: input signals are A=%0d, B=%0d, Opcode=%h", 
                packet.A, packet.B, packet.Opcode), UVM_HIGH);
            packet.Result = vif.MONITOR_CB.Result;
            packet.Error = vif.MONITOR_CB.Error;
            `uvm_info(get_type_name(), $sformatf("Monitor: output signals Result=%d, Error=%b", 
                packet.Result, packet.Error), UVM_HIGH);
            port.write(packet);
        end
    endtask

endclass