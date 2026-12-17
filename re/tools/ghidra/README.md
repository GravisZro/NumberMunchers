# Ghidra audit export

The source-vs-original conformance audit used Ghidra 11.1.2 in headless mode
on `re/work/NM_UNP.EXE` (unpacked original `NM.EXE`).

```sh
mkdir -p /tmp/opencode/ghidra_proj
GHIDRA=/home/gravis/tools/ghidra_11.1.2_PUBLIC
"$GHIDRA/support/analyzeHeadless" /tmp/opencode/ghidra_proj nm \
  -import re/work/NM_UNP.EXE -overwrite
"$GHIDRA/support/analyzeHeadless" /tmp/opencode/ghidra_proj nm \
  -process NM_UNP.EXE -noanalysis -scriptPath re/tools/ghidra \
  -postScript ExportFunctions.py /tmp/opencode/ghidra_export
"$GHIDRA/support/analyzeHeadless" /tmp/opencode/ghidra_proj nm \
  -process NM_UNP.EXE -noanalysis -scriptPath re/tools/ghidra \
  -postScript DecompileAll.py /tmp/opencode/ghidra_export
```

The DOS MZ loader maps the load module at paragraph `0x1000`; Ghidra's
segmented address `SSSS:OOOO` maps to the flat load-module address used by
`re/disasm/` as `SSSS*16 + OOOO - 0x10000`.  Ghidra 11.1.2 recovered 825
functions (823 decompiled; 12 complex jump-table functions failed the
decompiler and were checked with the flat disassembly / Unicorn oracles).

See `re/notes/ghidra_audit.md` for findings and remediation status.
