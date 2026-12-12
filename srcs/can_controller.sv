`timescale 1ns/1ps
`default_nettype none

module can_controller #(
    parameter ADDR_WIDTH = 6, 
    parameter DATA_WIDTH = 32
    )(
    // On-chip communication bus
    input logic clk,
    input logic reset,
    input logic wr,
    input logic rd,
    input logic [ADDR_WIDTH-1:0] wrAddr,
    input logic [ADDR_WIDTH-1:0] rdAddr,
    input logic [DATA_WIDTH-1:0] wrData,
    output logic [DATA_WIDTH-1:0] rdData,
    // SPI bus
    input logic MISO,
    input logic INT,
    output logic RST,
    output logic SCK,
    output logic CS,
    output logic MOSI
);



endmodule

`default_nettype wire