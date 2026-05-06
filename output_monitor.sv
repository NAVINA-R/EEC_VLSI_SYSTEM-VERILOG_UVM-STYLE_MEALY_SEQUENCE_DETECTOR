class output_monitor;

    virtual seq_if vif;
    mailbox #(transaction) mbx;

    function new(virtual seq_if vif, mailbox #(transaction) mbx);
        this.vif = vif;
        this.mbx = mbx;
    endfunction

    task run();
        transaction tr;
        forever begin
            @(posedge vif.clk);
            tr = new();
            tr.y = vif.y;
            mbx.put(tr);
        end
    endtask

endclass