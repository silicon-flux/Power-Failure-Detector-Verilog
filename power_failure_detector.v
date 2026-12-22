module power_failure_detector (

    input  wire clk,
    input  wire rst_n,

    input  wire main_power,             // 1 = OK, 0 = fail
    input  wire backup_power_present,  // 1 = battery available

    output reg  power_fail_irq,
    output reg  battery_mode
);

reg main_power_d; // delayed version

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        main_power_d   <= 1;
        power_fail_irq <= 0;
        battery_mode   <= 0;
    end
    else begin
        main_power_d <= main_power;

        // Detect falling edge (power failure)
        if (main_power_d == 1 && main_power == 0)
            power_fail_irq <= 1;
        else
            power_fail_irq <= 0;

        // Battery mode control
        if (main_power == 0 && backup_power_present)
            battery_mode <= 1;
        else if (main_power == 1)
            battery_mode <= 0;
    end
end

endmodule
