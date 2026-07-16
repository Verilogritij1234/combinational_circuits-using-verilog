module nbit_comparator #(parameter CMP_WIDTH = 4)(greater,equal,smaller,a,b);
input [(CMP_WIDTH-1):0]a;
input [(CMP_WIDTH-1):0]b;
output reg greater;
output reg equal;
output reg smaller;

function  [2:0]compare(input [(CMP_WIDTH-1):0]a,input [(CMP_WIDTH-1):0]b);
reg greater_local;
reg equal_local;
reg smaller_local;
begin
greater_local = (a>b);
equal_local   = (a==b);
smaller_local = (a<b);
compare={greater_local,equal_local,smaller_local};
end
endfunction

always @(*) begin
    {greater,equal,smaller} = compare(a,b);
end
endmodule





