`timescale 1ns/1ps
module tb_random #(
  parameter integer AW=3, DW=16
);
  localparam integer DEPTH = 1 << AW;
  localparam integer LIMIT = 20000;
  logic wclk=0, rclk=0, wrst_n=0, rrst_n=0, wen=0, ren=0;
  logic [DW-1:0] wdata=0, rdata;
  logic full, empty;
  async_fifo #(.AW(AW), .DW(DW)) dut(.*);

  // Non-coincident rising edges avoid simulation scoreboard races.
  always #3 wclk = ~wclk;
  initial begin #1; forever #5 rclk = ~rclk; end
  logic [DW-1:0] expected [0:LIMIT-1];
  integer writes=0, reads=0, blocked_w=0, blocked_r=0;
  integer seed=42, read_seed=137;
  integer unused;
  reg traffic=0, drain=0;
  reg [31:0] wr_rng, rd_rng;

  initial begin
    if ($value$plusargs("seed=%d", seed)) begin end
    read_seed = seed ^ 32'h71d3;
    wr_rng = seed | 1;
    rd_rng = read_seed | 1;
    #20; wrst_n=1; rrst_n=1;
    #20; traffic=1;
    #12000; traffic=0; drain=1;
    #1500;
    if (writes != reads || !empty || writes < 100 ||
        blocked_w == 0 || blocked_r == 0)
      $fatal(1, "coverage/drain failure writes=%0d reads=%0d blocked_w=%0d blocked_r=%0d empty=%0b",
             writes, reads, blocked_w, blocked_r, empty);
    $display("FIFO random PASS AW=%0d DW=%0d seed=%0d writes=%0d reads=%0d blocked_w=%0d blocked_r=%0d",
             AW, DW, seed, writes, reads, blocked_w, blocked_r);
    $finish;
  end

  function automatic [31:0] advance(input [31:0] x);
    reg [31:0] a;
    begin a=x^(x<<13); a=a^(a>>17); advance=a^(a<<5); end
  endfunction
  // Alternate writer-heavy and reader-heavy bursts; record rejected operations.
  always @(negedge wclk) begin
    wr_rng = advance(wr_rng);
    wen = traffic && (($time / 400) % 2 == 0 ? wr_rng[1:0] != 0 : wr_rng[1:0] == 0);
    wdata = wr_rng[DW-1:0];
  end
  always @(negedge rclk) begin
    rd_rng = advance(rd_rng);
    ren = drain || (traffic && (($time / 400) % 2 == 1 ? rd_rng[1:0] != 0 : rd_rng[1:0] == 0));
  end
  always @(posedge wclk) if (wrst_n && wen) begin
    if (full) blocked_w=blocked_w+1;
    else begin
      if (writes >= LIMIT || writes-reads >= DEPTH) $fatal(1,"overflow");
      expected[writes]=wdata; writes=writes+1;
    end
  end
  always @(posedge rclk) if (rrst_n && ren) begin
    if (empty) blocked_r=blocked_r+1;
    else begin
      if (reads >= writes) $fatal(1,"underflow");
      #0.1;
      if (rdata !== expected[reads])
        $fatal(1,"data mismatch at %0d expected=%h got=%h",reads,expected[reads],rdata);
      reads=reads+1;
    end
  end
  initial #15000 $fatal(1,"timeout");
endmodule
