module approach2_p #(parameter M=100) (
    input clk,
    input rst,
    input signed [15:0] xin,
    output reg signed [31:0] y
);

    reg signed [15:0] x_pipe [0:M-1];
    reg signed [15:0] h [0:M-1];

    reg signed [31:0] mult_pipe [0:M/2-1];

    integer i, fd, r;

    initial begin
    $readmemh("hex_coeff.vh", h);
    end

    always @(posedge clk or posedge rst) begin
        if(rst) begin
            for(i=0;i<M;i=i+1)
                x_pipe[i] <= 0;
        end else begin
            x_pipe[0] <= xin;
            for(i=1;i<M;i=i+1)
                x_pipe[i] <= x_pipe[i-1];
        end
    end

    always @(posedge clk or posedge rst) begin
        if(rst) begin
            for(i=0;i<M/2;i=i+1)
                mult_pipe[i] <= 0;
        end else begin
            for(i=0;i<M/2;i=i+1)
                mult_pipe[i] <= (x_pipe[i] + x_pipe[M-1-i]) * h[i];
        end
    end

    reg signed [31:0] acc;
    always @(*) begin
        acc = 0;
        for(i=0;i<M/2;i=i+1)
            acc = acc + mult_pipe[i];
    end

    always @(posedge clk or posedge rst) begin
        if(rst)
            y <= 0;
        else
            y <= acc;
    end

endmodule
