// Bounded formal harness: deterministic 2:1 clocks; arbitrary requests/data.
// Depth 4, width 4. Both resets asserted before operation.
module fifo_formal;
  localparam AW=2, DW=4, DEPTH=1<<AW;
  reg [3:0] phase=0;
  reg [3:0] boot=0;
  always @($global_clock) begin
    phase <= phase+1'b1;
    if (boot!=15) boot <= boot+1'b1;
  end
  wire wclk=phase[0], rclk=phase[1];
  wire reset_n=(boot>=6);
  (* anyseq *) reg wen, ren;
  (* anyseq *) reg [DW-1:0] wdata;
  wire full,empty;
  wire [DW-1:0] rdata;
  async_fifo #(.AW(AW),.DW(DW)) dut(
    .wclk(wclk),.wrst_n(reset_n),.wen(wen),.wdata(wdata),.full(full),
    .rclk(rclk),.rrst_n(reset_n),.ren(ren),.rdata(rdata),.empty(empty));

  // Independent accepted-transaction scoreboard. Modular counts encode
  // occupancy even across a wrap, provided occupancy never exceeds depth.
  reg [4:0] writes, reads;
  reg [DW-1:0] expected_mem [0:DEPTH-1];
  wire [4:0] occupancy=writes-reads;
  reg [DW-1:0] expected_data;
  reg pending;

  always @(posedge wclk or negedge reset_n)
    if (!reset_n) writes <= 0;
    else if(wen&&!full) begin
      expected_mem[writes[AW-1:0]] <= wdata;
      writes <= writes+1'b1;
    end

  always @(posedge rclk or negedge reset_n)
    if(!reset_n) begin reads<=0;pending<=0;expected_data<=0;end
    else begin
      pending<=ren&&!empty;
      if(ren&&!empty) begin
        expected_data<=expected_mem[reads[AW-1:0]];
        reads<=reads+1'b1;
      end
    end

  // Compare between clock edges after the registered DUT read output settles.
  always @($global_clock) if(reset_n) begin
    assert(occupancy<=DEPTH);
    if(pending) assert(rdata==expected_data);
    cover(occupancy==DEPTH);
    cover(writes>=8 && reads>=4);
  end
endmodule
