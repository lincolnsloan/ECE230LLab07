module ones_compliment (
    //Input A bits
    input A0,
    input A1,
    input A2,
    input A3,
    //Input B bits
    input B0,
    input B1,
    input B2,
    input B3,
    //carry out bits
    output C0,
    output C1,
    output C2,
    output C3,
    output C4,
    output C5,
    output C6,
    //sum bits for first 4 adders
    output S0,
    output S1,
    output S2,
    output S3,
    //output bits from carry around
    output Y0,
    output Y1,
    output Y2,
    output Y3
);

full_adder bit_0_adder (
    .A(A0),
    .B(B0),
    .Cin(1'b0),
    .Cout(C0),
    .Y(S0)
);
full_adder bit_1_adder (
    .A(A1),
    .B(B1),
    .Cin(bit_0_adder.Cout),
    .Cout(C1),
    .Y(S1)
);
full_adder bit_2_adder (
    .A(A2),
    .B(B2),
    .Cin(bit_1_adder.Cout),
    .Cout(C2),
    .Y(S2)
);
full_adder bit_3_adder (
    .A(A3),
    .B(B3),
    .Cin(bit_2_adder.Cout),
    .Cout(C3),
    .Y(S3)
);


full_adder final_bit_0_adder (
    .A(bit_0_adder.Y),
    .B(bit_3_adder.Cout),
    .Cin(1'b0),
    .Cout(C4),
    .Y(Y0)
);
full_adder final_bit_1_adder (
    .A(bit_1_adder.Y),
    .B(1'b0),
    .Cin(final_bit_0_adder.Cout),
    .Cout(C5),
    .Y(Y1)
);
full_adder final_bit_2_adder (
    .A(bit_2_adder.Y),
    .B(1'b0),
    .Cin(final_bit_1_adder.Cout),
    .Cout(C6),
    .Y(Y2)
);
full_adder final_bit_3_adder (
    .A(bit_3_adder.Y),
    .B(1'b0),
    .Cin(final_bit_2_adder.Cout),
    .Y(Y3)
);

endmodule