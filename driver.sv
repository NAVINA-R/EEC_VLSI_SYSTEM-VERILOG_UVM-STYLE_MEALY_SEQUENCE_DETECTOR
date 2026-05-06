class driver;

    virtual seq_if vif;
    mailbox #(transaction) mbx;

    function new(virtual seq_if vif, mailbox #(transaction) mbx);
        this.vif = vif;
        this.mbx = mbx;
    endfunction

    task run();
        transaction tr;
        forever begin
            mbx.get(tr);
            @(posedge vif.clk);
            vif.x <= tr.x;
        end
    endtask

endclass