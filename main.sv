module main(
    input logic         clk,
    input logic         rst_n,
    input logic         en,
    input logic         wr,
    input logic         rd,
    input logic[`ADDR_WIDTH-1:0]    addr_i,
    input logic[`DATA_WIDTH-1:0]   data_i,

    output logic[`DATA_WIDTH-1:0]  data_o
);

logic [`DATA_WIDTH-1:0] mem [`ADDR_WIDTH-1:0];
logic [7:0] i;

always @(posedge clk, negedge rst_n) begin
    if(!rst_n)begin
        data_o <= {`DATA_WIDTH{1'b0}};
        for (i = 8'h00; i < `ADDR_WIDTH-1; i++) begin
            mem[i] <= {`DATA_WIDTH{1'b0}};
        end
    end else begin
        if(en)begin
            if(wr)begin
                mem[addr_i] <= data_i;
            end else if(rd)begin
                data_o <= mem[addr_i];
            end
        end
    end
end

endmodule