package Crc;

export Crc::*;
export Stream::*;

import RegIf::*;
import Stream::*;
import CrcRegs::*;
import Gf2::*;
import CrcWide::*;

typedef struct {
  Bool reflect;
  Bool wordFeed;
  Bool stream;
} CrcCfg;

interface CrcIfc#(numeric type aw, numeric type dw, numeric type maxWidth);
  interface RegIf#(aw, dw)     regs;
  interface StreamSnk#(8, 1)   snk;
endinterface

typedef union tagged {
  void      Idle;
  void      Start;
  Bit#(8)   Feed;
  Bit#(32)  FeedWord;
} Pend deriving (Bits, Eq);

module mkCrc#(CrcCfg cfg)(CrcIfc#(aw, dw, maxWidth))
    provisos (Mul#(TDiv#(dw, 8), 8, dw), Add#(_a, 8, aw), Add#(_b, 1, dw),
              Add#(_c, 6, dw), Add#(_d, 8, dw), Add#(_e, maxWidth, dw),
              Add#(1, _f, maxWidth), Add#(_g, 32, dw));

  CrcRegsIfc#(aw, dw, maxWidth) r <- mkCrcRegs(CrcRegsCfg {
    reflect: cfg.reflect, wordFeed: cfg.wordFeed });

  Reg#(Bit#(maxWidth)) crc <- mkReg(0);
  Reg#(Pend) pend[2] <- mkCReg(2, tagged Idle);

  Wire#(Bool)       snkV <- mkDWire(False);
  Wire#(Beat#(8,1)) snkB <- mkDWire(unpack(0));

  UInt#(6) width = unpack(r.cfg_width);

  rule mark;
    if (r.ctrl_start_wr && r.ctrl_start_wr_val == 1) pend[1] <= tagged Start;
    else if (r.data_wr) pend[1] <= tagged Feed r.data_wr_val;
    else if (cfg.wordFeed && r.word_data_wr) pend[1] <= tagged FeedWord r.word_data_wr_val;
    else if (cfg.stream && snkV && snkB.keep[0] == 1) pend[1] <= tagged Feed snkB.data;
  endrule

  rule step;
    Bool rin = cfg.reflect && r.cfg_refin == 1;
    CrcModel#(maxWidth) m = wideModel(width, rin, r.poly, r.seed);
    case (pend[0]) matches
      tagged Start:       crc <= m.seed;
      tagged Feed .b:     crc <= crcByte(m, crc, b);
      tagged FeedWord .w: if (cfg.wordFeed) begin
        Bit#(maxWidth) c1 = crcByte(m, crc, w[7:0]);
        Bit#(maxWidth) c2 = crcByte(m, c1,  w[15:8]);
        Bit#(maxWidth) c3 = crcByte(m, c2,  w[23:16]);
        crc <= crcByte(m, c3, w[31:24]);
      end
    endcase
    pend[0] <= tagged Idle;
  endrule

  Bit#(8) mw8 = fromInteger(valueOf(maxWidth));
  rule show;
    Bool rout = cfg.reflect && r.cfg_refout == 1;
    r.result_in(narrow(width, rout, r.xorout, crc));
    r.arch_id_in(32'h0600_0018);
    r.cap_in({ 21'h0, pack(cfg.stream), pack(cfg.wordFeed), pack(cfg.reflect), mw8 });
    r.version_in(32'h0001_0000);
  endrule

  interface regs = r.regs;
  interface StreamSnk snk;
    method Action beat(Bool v, Beat#(8, 1) b);
      snkV <= v;
      snkB <= b;
    endmethod
    method Bool ready = cfg.stream;
  endinterface
endmodule

endpackage
