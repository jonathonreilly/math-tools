---
name: Reversible recording on full cylinders
does: Compile a deterministic tape step into partial injective local steps with separated whole rectangular images.
use_when: The inverse must work off the simulated orbit and an invertible flow must realize the rules.
kind: construction
field: Symbolic dynamics
status: proved
checked: Codex checked the incoming-symbol cases, travel count and images including interval endpoints.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Instructions-and-Solenoidal-Shear-Flows-September-27-2026/manuscript.pdf §§2 and 4.1, finite recording table and radix table | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Incompressible-Box-Transport-and-Finite-Computation-October-6-2026/manuscript.pdf §§5.1–5.2, one-cell code and recorder
found: 2026-12-26
---

## Statement

**PROVED** Given a finite deterministic two-sided one-tape machine with displacements in \(\{-1,0,1\}\), no instructions from halt states and all others defined, there is a finite partial one-head simulation. Each destination control fixes the incoming displacement, and together with the full symbol written it determines the old control and symbol. This holds on all allowed tapes. An input at head zero with history frontier at \(r_0\ge2\) and marks clear reaches the next checkpoint from step \(n\) in \(2(r_0+n-h')+4\) moves, where \(h'\) is the new work position.

## Why it works

Use work, history (empty \(E\), frontier \(P\), or instruction record), and mark bit tracks. Start history empty except for \(P\). These are all rules. Unmentioned tracks are preserved. Require mark zero and history different from \(P\) unless specified.

1. At \(S_q\) execute instruction \(r=(q,a)\) writing its work output and moving as directed to control \(A_r\).
2. At \(A_r\) mark the new head, enter \(R_r\) moving right. Scan right in \(R_r\) under the default guard.
3. At \(P\) in \(R_r\) write record \([r]\), enter \(F_{q'}\) one step right where \(q'\) is the successor state.
4. At \(F_{q'}\) require empty history, write \(P\), enter \(L_{q'}\) moving left. Scan left under the default guard.
5. At mark one with nonfrontier history in \(L_{q'}\), clear it and enter \(S_{q'}\) without moving.

**CHECKED** Entry and loop at \(R\) differ by written mark, at \(L\) by written frontier. At \(F\) the written record identifies the instruction. The distance to the frontier is \(d=r_0+n-h'\ge1\). There are \(d-1\) right scan loops and \(d\) left loops plus five special moves.

For \(m\) complete symbols, use distinct odd digits below \(B=2m+1\), \(T_a(x)=(d_a+x)/B,\ I_a=T_a[0,1]\). In disjoint equal state squares represent the left and right stacks nearest first, with current symbol at right. For left neighbor \(l\) and read letter \(a\), source \(I_l\times I_a\) goes for right, stay, left respectively to
\(T_b(I_l)\times[0,1],\ I_l\times I_b,\ [0,1]\times T_l(I_b)\)
in the new state, where \(b\) is the written letter. Use the increasing coordinatewise affine map. Incoming direction and the inverse test separate distinct images by at least \(B^{-2}\) within a unit state square.

## Limits

Undefined transitions stay undefined. A malformed tape need not simulate anything. The frontier recedes and running time can be quadratic. The check covers the coding. Fluid uniqueness remains unaudited.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Recording erased variables enlarges the state, with no bound on their trace weight. A natural use is constructing reversible symbolic models for reachability questions in autonomous PDE.
