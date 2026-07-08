module approach1_p #(parameter M=100)
(
    input clk,
    input rst,
    input signed [15:0] xin,
    output reg signed [31:0] y
);

reg signed [15:0] x_pipe [0:M-1];
reg signed [15:0] x_pipe_1 [0:M-1];
reg signed [15:0] h [0:M-1];
reg signed [31:0] acc_pipe [0:M-1];

integer i;
integer fd;
integer r;


initial begin
    $readmemh("hex_coeff.vh", h);
end


always @(posedge clk or posedge rst) begin
    //$display("acc_pipe[%0d] = %d", M-1, xin);
    if(rst) begin
        for(i=0;i<M;i=i+1) begin
            x_pipe[i] <= 0;
            acc_pipe[i] <= 0;
        end
        y <= 0;
    end
    else begin
        x_pipe[0] <= xin;
        x_pipe_1[0] <= x_pipe[0];
        for(i=1;i<M;i=i+1) begin
            x_pipe[i] <= x_pipe_1[i-1];
            x_pipe_1[i] <= x_pipe[i]; 
        end

        
        acc_pipe[0] <= x_pipe[0] * h[0];
        //$display("acc_pipe[%0d] = %d", 0, acc_pipe[0]);
        for(i=1;i<M;i=i+1) begin
            acc_pipe[i] <= acc_pipe[i-1] + x_pipe[i] * h[i];
             end
        y <= acc_pipe[M-1];
        
    end
end

endmodule
