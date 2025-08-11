module main(
    input logic         clk,
    input logic         en,
    input logic         rst_n,
    input logic[15:0]   data_i,

    output logic[15:0]  data_o,
);

always @(posedge clk, negedge rst_n) begin
    if(!rst_n)begin
        data_o <= 16'h0;
    end else begin
        if(en)begin
            if(!(|data_o))begin
                data_o <= data_i;
            end else begin
                data_o <= data_o - 1'b1;
            end
        end
    end
end

endmodule