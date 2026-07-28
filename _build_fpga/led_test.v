module led_counter (
    clock,
    UART_tx
);

    input clock;
    output UART_tx;

    wire [8:0] _34;
    wire _48;
    wire _47;
    wire _46;
    wire _45;
    wire _44;
    wire _43;
    wire _42;
    wire _17;
    wire [95:0] _8;
    wire [7:0] _20;
    wire [87:0] _19;
    wire [95:0] _21;
    wire [95:0] _1;
    reg [95:0] _18 = 96'b010010000110010101101100011011000110111100100000010101110110111101110010011011000110010000100001;
    wire [7:0] _40;
    wire _41;
    wire [7:0] _49;
    wire _39;
    wire [8:0] _50;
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
    wire [8:0] _51;
    wire [8:0] _5;
    reg [8:0] _35 = 9'b000000000;
    wire _52;
    assign _34 = 9'b000000000;
    assign _48 = _40[7:7];
    assign _47 = _40[6:6];
    assign _46 = _40[5:5];
    assign _45 = _40[4:4];
    assign _44 = _40[3:3];
    assign _43 = _40[2:2];
    assign _42 = _40[1:1];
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
    assign _41 = _40[0:0];
    assign _49 = { _41,
                   _42,
                   _43,
                   _44,
                   _45,
                   _46,
                   _47,
                   _48 };
    assign _39 = 1'b0;
    assign _50 = { _39,
                   _49 };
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
    assign _51 = _16 ? _50 : _38;
    assign _5 = _51;
    always @(posedge clock) begin
        if (gnd)
            _35 <= _34;
        else
            if (_13)
                _35 <= _5;
    end
    assign _52 = _35[8:8];
    assign UART_tx = _52;

endmodule
