module tb();
reg clk,rst_n,main_power,backup_power_present;
wire power_fail_irq,battery_mode;

power_failure_detector dut (

    .clk                  (clk),
    .rst_n                (rst_n),

    .main_power           (main_power),
    .backup_power_present (backup_power_present),

    .power_fail_irq       (power_fail_irq),
    .battery_mode         (battery_mode)

);

initial begin
clk = 1'b0;
forever #5 clk = ~clk;
end

initial begin
rst_n = 0;
#14;
rst_n = 1;
@(posedge clk);
main_power = $urandom_range(0,1);
backup_power_present = $urandom_range(0,1);
rst_n = 0;
@(posedge clk);
rst_n = 1;
@(posedge clk);
main_power = 0;
backup_power_present = 1;
@(posedge clk );
rst_n = 0;
#30;
$finish;
end

/*initial begin
$dumpfile("dump.vcd");
$dumpvars(1);
end*/
endmodule
