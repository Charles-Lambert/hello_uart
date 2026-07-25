module led_counter (
    clock,
    UART_tx
);

    input clock;
    output UART_tx;

    wire [8:0] _34;
    wire _17;
    wire [95:0] _8;
    wire [7:0] _20;
    wire [87:0] _19;
    wire [95:0] _21;
    wire [95:0] _1;
    reg [95:0] _18 = 96'b001000010110010001101100011100100110111101010111001000000110111101101100011011000110010101001000;
    wire [7:0] _40;
    wire _39;
    wire [8:0] _41;
    wire _37;
    wire [7:0] _36;
    wire [8:0] _38;
    wire [10:0] _15;
    wire [9:0] _12;
    wire [9:0] _10;
    wire [9:0] _25;
    wire [9:0] _22;
    wire _23;
    wire [9:0] _27;
    wire [9:0] _2;
    reg [9:0] _11 = 10'b0000000000;
    wire _13;
    wire [10:0] _9;
    wire gnd;
    wire [10:0] _30;
    wire [10:0] _31;
    wire _29;
    wire [10:0] _33;
    wire [10:0] _4;
    reg [10:0] _14 = 11'b00000000000;
    wire _16;
    wire [8:0] _42;
    wire [8:0] _5;
    reg [8:0] _35 = 9'b000000000;
    wire _43;
    assign _34 = 9'b000000000;
    assign _17 = _16 & _13;
    assign _8 = 96'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _20 = _18[95:88];
    assign _19 = _18[87:0];
    assign _21 = { _19,
                   _20 };
    assign _1 = _21;
    always @(posedge clock) begin
        if (gnd)
            _18 <= _8;
        else
            if (_17)
                _18 <= _1;
    end
    assign _40 = _18[7:0];
    assign _39 = 1'b0;
    assign _41 = { _39,
                   _40 };
    assign _37 = 1'b1;
    assign _36 = _35[7:0];
    assign _38 = { _36,
                   _37 };
    assign _15 = 11'b00000010101;
    assign _12 = 10'b0000000001;
    assign _10 = 10'b0000000000;
    assign _25 = _11 + _12;
    assign _22 = 10'b0011101001;
    assign _23 = _11 == _22;
    assign _27 = _23 ? _10 : _25;
    assign _2 = _27;
    always @(posedge clock) begin
        if (gnd)
            _11 <= _10;
        else
            _11 <= _2;
    end
    assign _13 = _11 == _12;
    assign _9 = 11'b00000000000;
    assign gnd = 1'b0;
    assign _30 = 11'b00000000001;
    assign _31 = _14 + _30;
    assign _29 = _14 == _15;
    assign _33 = _29 ? _9 : _31;
    assign _4 = _33;
    always @(posedge clock) begin
        if (gnd)
            _14 <= _9;
        else
            if (_13)
                _14 <= _4;
    end
    assign _16 = _14 == _15;
    assign _42 = _16 ? _41 : _38;
    assign _5 = _42;
    always @(posedge clock) begin
        if (gnd)
            _35 <= _34;
        else
            if (_13)
                _35 <= _5;
    end
    assign _43 = _35[8:8];
    assign UART_tx = _43;

endmodule
