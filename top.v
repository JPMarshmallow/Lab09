module top(
    input [15:0] sw,
    input btnU, btnD, btnL, btnR, btnC,
    output [15:0] led
);

    wire [3:0] data;

    wire [1:0] mult_sel;
    wire [1:0] demult_sel;

    assign mult_sel[0] = btnL;
    assign mult_sel[1] = btnU;

    assign demult_sel[0] = btnD;
    assign demult_sel[1] = btnR;

    mux mux0(
        .ceo(sw[3:0]),
        .you(sw[7:4]),
        .fred(sw[11:8]),
        .jill(sw[15:12]),
        .data(data),
        .enable(btnC),
        .sel(mult_sel)
    );

    demux demux0(
        .data(data),
        .sel(demult_sel),
        .enable(btnC),
        .local_lib(led[3:0]),
        .fire_dept(led[7:4]),
        .school(led[11:8]),
        .rib_shack(led[15:12])
    );

endmodule
