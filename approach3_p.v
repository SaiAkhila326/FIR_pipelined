module approach3_p #(parameter M=100)(
    input clk,
    input rst,
    input signed [15:0] xin,
    output signed [31:0] y
);
integer file;
reg signed [15:0] h [0:M-1];
reg signed [31:0] stage [0:M-1];
integer i;

initial begin
    $readmemh("C:/Users/saiak/OneDrive/Desktop/dsp5/hex_coeff.vh", h);
end

always @(posedge clk or posedge rst) begin
    if (rst)
        stage[0] <= 0;
    else
        stage[0] <= xin * h[M-1];
end

genvar k;
generate
    for (k = 1; k <M; k = k + 1) begin : FIR_STAGE
        always @(posedge clk or posedge rst) begin
            if (rst)
                stage[k] <= 0;
            else
                stage[k] <= stage[k-1] + xin * h[M-k-1];
            
            //$display("y= %d", stage[M-1]);
        end
        
    end
	assign y = stage[M-1];
     
endgenerate


endmodule
