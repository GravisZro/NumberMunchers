# Ghidra headless script: export sorted function inventory with flattened
# original load-module addresses.  The DOS MZ loader mapped the image at
# paragraph 0x1000, so flat = seg*16 + offset - 0x10000.
# Usage: analyzeHeadless <proj> <name> -process NM_UNP.EXE -noanalysis \
#          -scriptPath re/tools/ghidra -postScript ExportFunctions.py <outdir>
import os
args = getScriptArgs()
outdir = args[0] if len(args) > 0 else "/tmp/opencode/ghidra_export"
if not os.path.isdir(outdir):
    os.makedirs(outdir)
rows = []
for f in currentProgram.getFunctionManager().getFunctions(True):
    s = f.getEntryPoint().toString()
    p = s.split(":")
    try:
        seg = int(p[0], 16); off = int(p[1], 16)
        flat = seg * 16 + off - 0x10000
    except Exception:
        flat = -1
    rows.append((flat, s, f.getName(), f.getBody().getNumAddresses()))
rows.sort()
with open(os.path.join(outdir, "functions.tsv"), "w") as fp:
    for r in rows:
        fp.write("%x\t%s\t%s\t%d\n" % r)
print("EXPORTED %d functions to %s" % (len(rows), outdir))
