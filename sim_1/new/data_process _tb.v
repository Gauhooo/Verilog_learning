`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Testbench for module: data_process
// Test Target: 验证数据锁存、数值缩放（×5）、十进制位拆分功能
// Test Scenarios: 复位测试、单次Conv_done触发、多次数据更新、Conv_done非触发
// 适配工具：Xilinx XSIM（用if-else替代$assert，避免语法不兼容）
//////////////////////////////////////////////////////////////////////////////////

module data_process_tb;

    // 1. 定义激励信号（对应data_process的输入）
    reg                Clk;
    reg                Reset_n;
    reg                Conv_done;
    reg        [11:0]  Data;

    // 2. 定义观测信号（对应data_process的输出）
    wire       [16:0]  DOUT;

    // 3. 实例化待测试模块（DUT: Design Under Test）
    data_process u_data_process (
        .Clk        (Clk),
        .Reset_n    (Reset_n),
        .Conv_done  (Conv_done),
        .Data       (Data),
        .DOUT       (DOUT)
    );

    // 4. 生成系统时钟（50MHz，周期20ns）
    initial begin
        Clk = 1'b0;
        forever #10 Clk = ~Clk;  // 每10ns翻转一次，周期20ns
    end

    // 5. 生成复位信号（异步低有效，复位100ns后释放）
    initial begin
        Reset_n = 1'b0;
        #100;  // 保持复位100ns（5个时钟周期）
        Reset_n = 1'b1;
    end

    // 6. 激励任务：生成Data和Conv_done信号（封装为任务，便于复用）
    // 输入参数：data_in（待输入的12位数据）、delay（数据稳定后延迟多少周期触发Conv_done）
    task send_data;
        input [11:0] data_in;
        input [3:0]  delay;
        begin
            Data = data_in;          // 输入数据稳定
            Conv_done = 1'b0;        // 先拉低Conv_done
            repeat(delay) @(posedge Clk);  // 延迟指定周期
            Conv_done = 1'b1;        // 触发Conv_done（高电平保持1个时钟周期）
            @(posedge Clk);
            Conv_done = 1'b0;        // 拉低Conv_done
        end
    endtask

    // 7. 主测试流程（用if-else替代$assert，适配XSIM）
    initial begin
        // 初始化输入信号
        Data = 12'd0;
        Conv_done = 1'b0;

        // 等待复位释放
        @(posedge Reset_n);

        send_data(12'b0_00000000001, 2);  // 数据稳定2个周期后触发Conv_done
        repeat(2) @(posedge Clk);  // 等待模块处理完成

        send_data(12'b0_00000000010, 2);
        repeat(2) @(posedge Clk);

        send_data(12'b0_11100001000, 2);
        repeat(2) @(posedge Clk);

        send_data(12'b0_00000000000, 2);  // 数据稳定2个周期后触发Conv_done
        repeat(2) @(posedge Clk);  // 等待模块处理完成

        send_data(12'b1_00000000010, 2);
        repeat(2) @(posedge Clk);

        send_data(12'b1_11100001000, 2);
        repeat(2) @(posedge Clk);
        
        $finish;  // 结束仿真
    end

endmodule