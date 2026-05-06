class environment;

    generator gen;
    driver drv;
    input_monitor in_mon;
    output_monitor out_mon;
    scoreboard scb;

    mailbox #(transaction) gen2drv = new();
    mailbox #(transaction) in2scb = new();
    mailbox #(transaction) out2scb = new();

    virtual seq_if vif;

    function new(virtual seq_if vif);
        this.vif = vif;

        gen = new(gen2drv);
        drv = new(vif, gen2drv);
        in_mon = new(vif, in2scb);
        out_mon = new(vif, out2scb);
        scb = new(in2scb, out2scb);
    endfunction

    task run();
        fork
            gen.run();
            drv.run();
            in_mon.run();
            out_mon.run();
            scb.run();
        join_none
    endtask

endclass