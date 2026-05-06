class generator;

    mailbox #(transaction) mbx;

    function new(mailbox #(transaction) mbx);
        this.mbx = mbx;
    endfunction
task run();
    transaction tr;
    tr = new(); tr.x = 1; mbx.put(tr);
    tr = new(); tr.x = 0; mbx.put(tr);
    tr = new(); tr.x = 1; mbx.put(tr);
    tr = new(); tr.x = 1; mbx.put(tr);

    repeat (20) begin
        tr = new();
        assert(tr.randomize());
        mbx.put(tr);
    end
endtask
    

endclass