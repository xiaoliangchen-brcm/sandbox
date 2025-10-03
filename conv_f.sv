module conv_f(in, vdd, out);

parameter width = 1;

`ifndef ANA_INIT_DELAY
    `define ANA_INIT_DELAY 1
`endif

input wrealmax in[width-1:0];
input wrealmax vdd;
output logic [width-1:0] out;

logic en; 

initial begin
en = 1'b0;
#`ANA_INIT_DELAY;
en = 1'b1;
end

wrealmax vdd_min,vdd_max;
assign vdd_min= vdd*0.9;
assign vdd_max= vdd*1.1;

always @ (in or en) begin
for(int i=0; i<=width-1; i++) begin
   if(in[i]<=0.1)
    out[i] = 1'b0;
   else if ((in[i]>=vdd_min) && (in[i]<=vdd_max))
    out[i] = 1'b1;
   else begin
    out[i] = 1'bx;
    if (en && vdd>=0.01)
                $display("CHECK THIS : %m=%3.2f is not within domain=%3.2fV (min=%3.2fV max=%3.2fV) at %0tns\n", in[i],vdd,vdd_min,vdd_max, $realtime/1000.00);
    
   end 
end
end

endmodule
