class transaction;

    rand bit x;
    bit y;

    function void display(string name);
        $display("[%s] x=%0d y=%0d", name, x, y);
    endfunction

endclass