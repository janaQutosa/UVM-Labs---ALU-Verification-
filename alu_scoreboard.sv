`include "uvm_macros.svh"
import uvm_pkg::*;

class ALU_Scoreboard extends uvm_scoreboard;
    uvm_analysis_imp#(alu_sequence_item, ALU_Scoreboard) exp;
    alu_sequence_item packetQueue[$];
    alu_sequence_item refPacket;
    `uvm_component_utils(ALU_Scoreboard)

    function new(string name, uvm_component parent);
        super.new(name, parent);
        refPacket = new();
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        exp = new("exp", this);
    endfunction

    function void write(alu_sequence_item req);
        packetQueue.push_back(req);
    endfunction

    task run_phase(uvm_phase phase);
        alu_sequence_item packet;
        forever begin
            wait(packetQueue.size() > 0);
            packet = packetQueue.pop_front();

            // Reference model calculation
            ALU_RF(packet.A, packet.B, packet.Opcode, refPacket.Result, refPacket.Error);

            // Compare DUT vs Reference
            if (is_equal(packet, refPacket)) begin
                // PASS case
                `uvm_info("PASS", $sformatf(
                    "PASS: Opcode=%3b, A=%0d, B=%0d | DUT Result=%0d, REF Result=%0d, Error=%0b",
                    packet.Opcode, packet.A, packet.B, packet.Result, refPacket.Result, packet.Error
                ), UVM_LOW);
            end
            else begin
                // FAIL case
                `uvm_error("FAIL", $sformatf(
                    "FAIL: Opcode=%3b, A=%0d, B=%0d | DUT Result=%0d, REF Result=%0d | DUT Error=%0b, REF Error=%0b",
                    packet.Opcode, packet.A, packet.B, packet.Result, refPacket.Result, packet.Error, refPacket.Error
                ));
            end
        end
    endtask

    function bit is_equal(alu_sequence_item dut_pkt, alu_sequence_item ref_pkt);
        return (dut_pkt.Result === ref_pkt.Result && dut_pkt.Error === ref_pkt.Error);
    endfunction

    // Reference Model of ALU
    static task ALU_RF(
        input  logic signed [31:0] A, 
        input  logic [31:0] B, 
        input  logic [2:0] Opcode, 
        output logic [31:0] Result, 
        output logic Error
    );
        logic signed [31:0] local_result;
        Error = 0;
        local_result = 0;

        case (Opcode)
            3'b000: begin // Addition
                local_result = A + B;
                if ((A[31] == B[31]) && (local_result[31] != A[31]))
                    Error = 1;
            end
            3'b001: begin // Subtraction
                local_result = A - B;
                if ((A[31] != B[31]) && (local_result[31] != A[31]))
                    Error = 1;
            end
            3'b010: local_result = A & B;
            3'b011: local_result = A | B;
            3'b100: local_result = A ^ B;
            default: begin
                local_result = 0;
                Error = 1;
            end
        endcase

        Result = local_result;
    endtask
endclass
