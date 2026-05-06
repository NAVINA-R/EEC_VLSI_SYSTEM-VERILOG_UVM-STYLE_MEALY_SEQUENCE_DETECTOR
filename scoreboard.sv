class scoreboard;

    mailbox #(transaction) in_mbx;
    mailbox #(transaction) out_mbx;

    bit [3:0] shift_reg = 0;

    function new(mailbox #(transaction) in_mbx,
                 mailbox #(transaction) out_mbx);
        this.in_mbx = in_mbx;
        this.out_mbx = out_mbx;
    endfunction

    task run();
        transaction in_tr, out_tr;
        bit expected;   // ✅ DECLARE HERE (TOP)

        forever begin
            in_mbx.get(in_tr);
            out_mbx.get(out_tr);

            // shift logic
            shift_reg = {shift_reg[2:0], in_tr.x};

            // expected output
            if (shift_reg == 4'b1011)
                expected = 1;
            else
                expected = 0;

            if (expected != out_tr.y)
                $error("Mismatch! Expected=%0d Got=%0d", expected, out_tr.y);
            else
                $display("PASS: %b", shift_reg);
        end
    endtask

endclass