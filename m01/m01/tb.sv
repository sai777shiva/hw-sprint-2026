module tb;
    logic a, b, sel;
    logic clk = 0;
    logic rst = 1;

    logic and_y, mux_y;
    logic [3:0] count;

    and_gate u_and (
        .a(a), .b(b), .y(and_y)
    );

    mux2 u_mux (
        .a(a), .b(b), .sel(sel), .y(mux_y)
    );

    counter4 u_counter (
        .clk(clk), .rst(rst), .count(count)
    );

    always #5 clk = ~clk;

    initial begin
        a = 0; b = 0; sel = 0;
        #1;
        if (and_y !== 0 || mux_y !== 0)
            $fatal(1, "First gate/mux check failed");

        a = 1; b = 0; sel = 0;
        #1;
        if (and_y !== 0 || mux_y !== 1)
            $fatal(1, "Second gate/mux check failed");

        sel = 1;
        #1;
        if (mux_y !== 0)
            $fatal(1, "Mux selection check failed");

        b = 1;
        #1;
        if (and_y !== 1 || mux_y !== 1)
            $fatal(1, "Final gate/mux check failed");

        repeat (2) @(posedge clk);
        #1;
        if (count !== 0)
            $fatal(1, "Counter reset check failed");

        @(negedge clk);
        rst = 0;

        @(posedge clk);
        #1;
        if (count !== 1)
            $fatal(1, "Counter first increment failed");

        @(posedge clk);
        #1;
        if (count !== 2)
            $fatal(1, "Counter second increment failed");

        $display("PASS: AND gate, mux, and counter");
        $finish;
    end
endmodule
