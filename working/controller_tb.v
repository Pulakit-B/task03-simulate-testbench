`timescale 1ns / 1ps

module tb_controller;

    reg  clk;
    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire out;

    integer pass_count = 0;
    integer fail_count = 0;

    // Instantiate DUT (from Task 02)
    controller uut (
        .clk     (clk),
        .reset   (reset),
        .enable  (enable),
        .input_a (input_a),
        .input_b (input_b),
        .out     (out)
    );

    // 100 MHz clock (10 ns period)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Reusable self-checking task
    task run_case;
        input [8*10-1:0] case_name;
        input rst_in;
        input en_in;
        input a_in;
        input b_in;
        input exp_out;
        begin
            @(negedge clk);
            reset   = rst_in;
            enable  = en_in;
            input_a = a_in;
            input_b = b_in;

            @(posedge clk);
            #1; // wait for non-blocking assignment to settle

            if (out === exp_out) begin
                pass_count = pass_count + 1;
                $display("PASS | %s | rst=%b en=%b a=%b b=%b | Expected=%b | Observed=%b",
                         case_name, rst_in, en_in, a_in, b_in, exp_out, out);
            end else begin
                fail_count = fail_count + 1;
                $display("FAIL | %s | rst=%b en=%b a=%b b=%b | Expected=%b | Observed=%b",
                         case_name, rst_in, en_in, a_in, b_in, exp_out, out);
            end
        end
    endtask

    initial begin
        // Initialize inputs
        reset   = 1'b1;
        enable  = 1'b0;
        input_a = 1'b0;
        input_b = 1'b0;

        $display("======================================================================");
        $display("  Task 03: Self-Checking Testbench Simulation (T01-T16 + Synthetic)   ");
        $display("======================================================================");

        // All 16 supplied cases from practice-data.csv
        run_case("T01       ", 1'b0, 1'b0, 1'b0, 1'b0, 1'b0);
        run_case("T02       ", 1'b0, 1'b0, 1'b0, 1'b1, 1'b0);
        run_case("T03       ", 1'b0, 1'b0, 1'b1, 1'b0, 1'b0);
        run_case("T04       ", 1'b0, 1'b0, 1'b1, 1'b1, 1'b0);
        run_case("T05       ", 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);
        run_case("T06       ", 1'b0, 1'b1, 1'b0, 1'b1, 1'b0);
        run_case("T07       ", 1'b0, 1'b1, 1'b1, 1'b0, 1'b0);
        run_case("T08 (Norm)", 1'b0, 1'b1, 1'b1, 1'b1, 1'b1);
        run_case("T09       ", 1'b1, 1'b0, 1'b0, 1'b0, 1'b0);
        run_case("T10       ", 1'b1, 1'b0, 1'b0, 1'b1, 1'b0);
        run_case("T11       ", 1'b1, 1'b0, 1'b1, 1'b0, 1'b0);
        run_case("T12       ", 1'b1, 1'b0, 1'b1, 1'b1, 1'b0);
        run_case("T13       ", 1'b1, 1'b1, 1'b0, 1'b0, 1'b0);
        run_case("T14       ", 1'b1, 1'b1, 1'b0, 1'b1, 1'b0);
        run_case("T15       ", 1'b1, 1'b1, 1'b1, 1'b0, 1'b0);
        run_case("T16       ", 1'b1, 1'b1, 1'b1, 1'b1, 1'b0);

        // Synthetic edge cases
        run_case("T17_SYN   ", 1'b0, 1'b1, 1'b1, 1'bx, 1'bx); // Missing/unknown input
        run_case("T18_SYN   ", 1'b1, 1'b1, 1'b1, 1'b1, 1'b0); // Constraint violation (rst & en)

        $display("======================================================================");
        $display("  SUMMARY: TOTAL = %0d | PASSED = %0d | FAILED = %0d",
                 pass_count + fail_count, pass_count, fail_count);
        $display("======================================================================");

        #10;
        $finish;
    end

endmodule
