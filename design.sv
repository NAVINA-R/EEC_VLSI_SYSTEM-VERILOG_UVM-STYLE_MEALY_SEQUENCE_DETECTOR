module mealy_1011_detector (
    input clk,
    input reset,
    input x,        // input bit
    output reg y    // output (1 when sequence detected)
);

    // State encoding
    parameter S0 = 2'b00,
              S1 = 2'b01,
              S2 = 2'b10,
              S3 = 2'b11;

    reg [1:0] present_state, next_state;

    // State transition
    always @(posedge clk or posedge reset) begin
        if (reset)
            present_state <= S0;
        else
            present_state <= next_state;
    end

    // Next state logic + Mealy output
    always @(*) begin
        case (present_state)
            S0: begin
                if (x == 1)
                    next_state = S1;
                else
                    next_state = S0;
                y = 0;
            end

            S1: begin
                if (x == 0)
                    next_state = S2;
                else
                    next_state = S1;
                y = 0;
            end

            S2: begin
                if (x == 1)
                    next_state = S3;
                else
                    next_state = S0;
                y = 0;
            end

            S3: begin
                if (x == 1) begin
                    next_state = S1;  // overlap happens here
                    y = 1;            // sequence detected
                end else begin
                    next_state = S2;
                    y = 0;
                end
            end

            default: begin
                next_state = S0;
                y = 0;
            end
        endcase
    end

endmodule