# Ghidra headless script: decompile all discovered functions in the original
# game image range (flat 0..0x27340) into <outdir>/decomp/<flat>_<name>.c.
# Usage: analyzeHeadless <proj> <name> -process NM_UNP.EXE -noanalysis \
#          -scriptPath re/tools/ghidra -postScript DecompileAll.py <outdir>
import os
from ghidra.app.decompiler import DecompInterface
from ghidra.util.task import ConsoleTaskMonitor

args = getScriptArgs()
outdir = args[0] if len(args) > 0 else "/tmp/opencode/ghidra_export"
ddir = os.path.join(outdir, "decomp")
if not os.path.isdir(ddir):
    os.makedirs(ddir)
ifc = DecompInterface()
ifc.openProgram(currentProgram)
monitor = ConsoleTaskMonitor()
count = errs = 0
for f in currentProgram.getFunctionManager().getFunctions(True):
    s = f.getEntryPoint().toString()
    p = s.split(":")
    try:
        seg = int(p[0], 16); off = int(p[1], 16)
        flat = seg * 16 + off - 0x10000
    except Exception:
        continue
    if flat < 0 or flat > 0x27340:
        continue
    res = ifc.decompileFunction(f, 60, monitor)
    if res is not None and res.decompileCompleted():
        txt = res.getDecompiledFunction().getC()
    else:
        txt = "/* DECOMPILE FAILED: %s */\n" % (
            res.getErrorMessage() if res else "null")
        errs += 1
    fn = "%05x_%s.c" % (flat, f.getName().replace("/", "_").replace(":", "_"))
    with open(os.path.join(ddir, fn), "w") as fp:
        fp.write("// Ghidra entry %s flat 0x%x\n" % (s, flat))
        fp.write(txt.encode('utf-8') if isinstance(txt, unicode) else txt)
    count += 1
print("DECOMPILED %d functions (%d failed) to %s" % (count, errs, ddir))
