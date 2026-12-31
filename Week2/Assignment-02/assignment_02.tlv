\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   $reset = *reset;

   |calc
      @0
         // ROLL NO: 24014
         $A[7:0] = 10 * 2 + 4;
         $B[7:0] = 0;
         $C[7:0] = 10 * 1 + 4;
         $D[7:0] = 2 + 4 + 0 + 1 + 4;
         $valid_in = 1'b1;

         // Stage 1: partial sum
         $sum[8:0] = $A + $B;

      @1
         // Stage 2: multiply and add
         $Y[15:0] = ($sum * $C) + $D;
         $valid_out = $valid_in;

   // Assert these to end simulation (before the cycle limit).
   *passed = *cyc_cnt > 40;
   *failed = 1'b0;
\SV
   endmodule
