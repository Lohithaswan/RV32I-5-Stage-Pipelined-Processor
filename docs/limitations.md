# Known limitations

This project is an educational Verilog prototype. Its current RTL and verification do not establish complete RV32I compliance, hardware readiness, or comprehensive functional correctness.

- **Missing IF/ID flush connection:** `if_id_reg` provides `flush_d`, but the core instance leaves it unconnected. A taken branch may leave a wrong-path instruction in decode.
- **JAL is incomplete:** Jump control does not drive the PC selection, and the WB result mux's PC+4 input is tied to zero. JAL is not functional end-to-end.
- **JALR is not implemented:** No decode or indirect target calculation is present.
- **Incomplete branch conditions:** Branch funct3 values are not distinguished. The integrated decision is equality-style and does not implement BNE, signed less/greater comparisons, or unsigned comparisons.
- **Missing ALU operations:** SLTU and SRA/SRAI are absent. Shift encoding validation is incomplete.
- **Missing base instructions:** LUI and AUIPC do not have decode/result paths.
- **Word-only memory interface:** Loads and stores operate on 32-bit words indexed by address bits `[31:2]`. Byte/halfword access, byte enables, sign/zero extension, alignment checks, and explicit bounds handling are absent.
- **Uninitialized arrays:** The register file and data memory arrays are not initialized in RTL. Reading unwritten locations can produce unknown simulation values.
- **Limited processor-level verification:** The core testbench mainly prints internal signals and dumps a waveform. Automated architectural expected-state checking has not been established.
- **No hardware validation documented:** There is no confirmed FPGA implementation, synthesis report, timing result, or board validation.

The instruction categories are summarized in [instruction support](instruction-support.md); verification limits are described in [verification](verification.md).
