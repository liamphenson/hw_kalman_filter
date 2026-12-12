`timescale 1ns/1ps
`default_nettype none

module top #(
parameter BUS_ADDR_WIDTH = 6, 
parameter BUS_DATA_WIDTH = 32
)(
    input wire clk,
    input wire reset,
    input wire MISO,
    input wire INT,
    output logic RST,
    output logic SCK,
    output logic CS,
    output logic MOSI
);

logic CAN_WR, CAN_RD;
logic [BUS_ADDR_WIDTH-1:0] CAN_WR_ADDR, CAN_RD_ADDR;
logic [BUS_DATA_WIDTH-1:0] CAN_WR_DATA, CAN_RD_DATA;

can_controller #(
    .ADDR_WIDTH(BUS_ADDR_WIDTH),
    .DATA_WIDTH(BUS_DATA_WIDTH)
) can_controller_1 (
    .clk(clk),
    .reset(reset),
    .wr(CAN_WR),
    .rd(CAN_RD),
    .wrAddr(CAN_WR_ADDR),
    .rdAddr(CAN_RD_ADDR),
    .wrData(CAN_WR_DATA),
    .rdData(CAN_RD_DATA),

);

endmodule

`default_nettype wire