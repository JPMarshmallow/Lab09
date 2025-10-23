module demux(
    input [3:0] data,
    input [1:0] sel,
    input enable,
    output [3:0] local_lib,
    output [3:0] fire_dept,
    output [3:0] school,
    output [3:0] rib_shack
);
    assign local_lib = enable ? (sel == 0 ? data : 0) : 0;
    assign fire_dept = enable ? (sel == 1 ? data : 0) : 0;
    assign school    = enable ? (sel == 2 ? data : 0) : 0;
    assign rib_shack = enable ? (sel == 3 ? data : 0) : 0;
endmodule

