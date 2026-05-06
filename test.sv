class test;

    environment env;

    function new(virtual seq_if vif);
        env = new(vif);
    endfunction

    task run();
        env.run();
    endtask

endclass