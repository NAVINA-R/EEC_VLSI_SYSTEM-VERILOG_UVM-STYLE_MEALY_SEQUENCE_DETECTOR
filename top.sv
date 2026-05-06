module top;

    logic clk;
    always #5 clk = ~clk;

    seq_if vif(clk);

    // DUT instance
    mealy_1011_detector dut (
        .clk(clk),
        .reset(vif.reset),
        .x(vif.x),
        .y(vif.y)
    );

    test t;

    // ---------------- WAVE DUMP ----------------
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, top);
    end

    // ---------------- ASSERTION ----------------
    property detect_1011;
        @(posedge clk)
        disable iff (vif.reset)
        (vif.x ##1 !vif.x ##1 vif.x ##1 vif.x) |-> vif.y;
    endproperty

    assert property (detect_1011)
        $display(" ASSERTION PASS: 1011 detected correctly at time %0t", $time);
    else
        $error(" ASSERTION FAIL: 1011 not detected at time %0t", $time);

    // ---------------- COVERAGE ----------------
    bit [3:0] shift_reg;

    covergroup seq_cov;
        coverpoint shift_reg {
            bins detect_1011 = {4'b1011};
        }
    endgroup

    seq_cov cov;

    // Initialize coverage
    initial begin
        cov = new();
    end

    // Sample coverage
    always @(posedge clk) begin
        if (!vif.reset) begin
            shift_reg <= {shift_reg[2:0], vif.x};
            cov.sample();
        end
    end

    // ---------------- TEST CONTROL ----------------
    initial begin
        clk = 0;
        vif.reset = 1;

        #10 vif.reset = 0;

        t = new(vif);
        t.run();

        #200 $finish;
    end

    // ---------------- COVERAGE REPORT ----------------
    final begin
        $display("\n====================================");
        $display("FUNCTIONAL COVERAGE REPORT");
        $display("====================================");
        $display("Coverage = %0.2f%%", cov.get_coverage());
    end

endmodule