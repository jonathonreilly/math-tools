# Survey checkpoint · 26 December 2026

**CHECKED · Completed.** Roster and archive hashes identify the 25 versions. Paper 08301 is v2. The other 24 are v1. All 25 were opened and read to the proof steps in [coverage](../../../coverage/2026-12-26.md). The 30 local tool files include one revision under the original name, slice-affinity.md. No changes were made to the library, the team record or any repository.

**CHECKED · Recovery.** The first Python HTTPS attempt failed certificate verification, recorded in get.log. System curl over HTTPS succeeded with certificate checks enabled, see [get.py](../../../work/2026-12-26/b03/get.py) and fetch.log. A May URL for the Clay description was unavailable. The June PDF linked in coverage supplied the statement. System timing could not query the clock rate, so no timing profile is claimed. Initial Lean failures are retained in lean-first.log, lean.log and kernel.log. Explicit substitution and rewriting fixed the algebraic proof.

**CHECKED · Final verification.** Lean 4.37.1 checked [Stopped.lean](../../../work/2026-12-26/b03/Stopped.lean) and [FirstBit.lean](../../../work/2026-12-26/b03/FirstBit.lean) separately. The tree and observation logs show the axiom reports for eight declarations. The final audit covers titles, versions, hashes, all 78 TeX members, library parsing and links. Commands from the survey directory with the specified Lean toolchain and the read-only library directory set in the shell follow.

```sh
lean -j1 -M640 -T300000 work/Stopped.lean
lean -j1 -M640 -T300000 work/FirstBit.lean
python3 -I work/validate.py "$LIBRARY"
```

**ARGUED · Open research.** The probability and transfer arguments are hand checks. No simulation or full replay of external computation packages was performed, including the DRAT verification in 08307. The first decision for a proposed physical box is whether an opposite-slice witness already excludes it. If it survives, the stopped comparison needs an upper estimate on the coarse contribution and uniform control of the sum over unresolved scales. Both are open for the required SU(2) family. The comparison alone also applies to U(1).
