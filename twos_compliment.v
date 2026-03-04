module twos_compliment (
    input b0,
    input b1,
    input b2,
    input b3,
    input b4,
    input b5,
    input b6,
    input b7,
    //carry outs
    output C0,
    output C1,
    output C2,
    output C3,
    output C4,
    output C5,
    output C6,
    //output bits
    output Y0,
    output Y1,
    output Y2,
    output Y3,
    output Y4,
    output Y5,
    output Y6,
    output Y7
);

full_adder bit_0_adder (
    .A(~b0),
    .B(1'b1),
    .Cin(1'b0),
    .Cout(C0),
    .Y(Y0)
);
full_adder bit_1_adder (
    .A(~b1),
    .B(1'b0),
    .Cin(bit_0_adder.Cout),
    .Cout(C1),
    .Y(Y1)
);
full_adder bit_2_adder (
    .A(~b2),
    .B(1'b0),
    .Cin(bit_1_adder.Cout),
    .Cout(C2),
    .Y(Y2)
);
full_adder bit_3_adder (
    .A(~b3),
    .B(1'b0),
    .Cin(bit_2_adder.Cout),
    .Cout(C3),
    .Y(Y3)
);
full_adder bit_4_adder (
    .A(~b4),
    .B(1'b0),
    .Cin(bit_3_adder.Cout),
    .Cout(C4),
    .Y(Y4)
);
full_adder bit_5_adder (
    .A(~b5),
    .B(1'b0),
    .Cin(bit_4_adder.Cout),
    .Cout(C5),
    .Y(Y5)
);
full_adder bit_6_adder (
    .A(~b6),
    .B(1'b0),
    .Cin(bit_5_adder.Cout),
    .Cout(C6),
    .Y(Y6)
);
full_adder bit_7_adder (
    .A(~b7),
    .B(1'b0),
    .Cin(bit_6_adder.Cout),
    .Cout(C7),
    .Y(Y7)
);

endmodule