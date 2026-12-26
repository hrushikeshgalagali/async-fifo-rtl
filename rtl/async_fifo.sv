module async_fifo #(parameter int AW=3, DW=8)(
  input logic wclk, wrst_n, wen,
  input logic [DW-1:0] wdata,
  output logic full,
  input logic rclk, rrst_n, ren,
  output logic [DW-1:0] rdata, output logic empty);
  // AW >= 2. Assert both resets together before operation.
  logic [DW-1:0] mem [0:(1<<AW)-1];
  logic [AW:0] wb,wg,rb,rg,wb_n,wg_n,rb_n,rg_n;
  (* ASYNC_REG = "TRUE" *) logic [AW:0] rg1,rg2,wg1,wg2;
  logic full_n,empty_n;
  assign wb_n=wb+(wen && !full);
  assign rb_n=rb+(ren && !empty);
  assign wg_n=(wb_n>>1)^wb_n;
  assign rg_n=(rb_n>>1)^rb_n;
  assign full_n=(wg_n=={~rg2[AW:AW-1],rg2[AW-2:0]});
  assign empty_n=(rg_n==wg2);
  always_ff @(posedge wclk or negedge wrst_n)
    if(!wrst_n)begin wb<=0; wg<=0; full<=0; rg1<=0;rg2<=0;end
    else begin
      rg1<=rg;rg2<=rg1; wb<=wb_n;wg<=wg_n;full<=full_n;
      if(wen&&!full)mem[wb[AW-1:0]]<=wdata;
    end
  always_ff @(posedge rclk or negedge rrst_n)
    if(!rrst_n)begin rb<=0;rg<=0;empty<=1;wg1<=0;wg2<=0;rdata<=0;end
    else begin
      wg1<=wg;wg2<=wg1; rb<=rb_n;rg<=rg_n;empty<=empty_n;
      if(ren&&!empty)rdata<=mem[rb[AW-1:0]];
    end
endmodule
