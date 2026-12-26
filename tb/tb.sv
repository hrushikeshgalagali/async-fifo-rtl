module tb;
  logic wclk=0,rclk=0,wrst_n=0,rrst_n=0,wen=0,ren=0;
  logic [7:0] wdata=0,rdata;logic full,empty;
  async_fifo dut(.*);
  always #3 wclk=~wclk;
  always #5 rclk=~rclk;
  initial begin
    $dumpfile("fifo.vcd");$dumpvars(0,tb);
    #20;wrst_n=1;rrst_n=1;
    for(int round=0;round<4;round++)begin
      for(int i=0;i<8;i++)begin
        @(negedge wclk); if(full)$fatal(1,"early full");wen=1;wdata=round*8+i;
      end
      @(negedge wclk);wen=0;
      if(!full)$fatal(1,"missing full");
      @(negedge wclk);wen=1;wdata=255;
      @(negedge wclk);wen=0;
      repeat(4)@(negedge rclk);
      for(int i=0;i<8;i++)begin
        if(empty)$fatal(1,"early empty");ren=1;
        @(posedge rclk);#1;if(rdata!==8'(round*8+i))$fatal(1,"mismatch");
        @(negedge rclk);
      end
      ren=0;if(!empty)$fatal(1,"missing empty");
      repeat(4)@(negedge wclk);
    end
    $display("FIFO directed tests passed");$finish;
  end
  initial #5000 $fatal(1,"timeout");
endmodule
