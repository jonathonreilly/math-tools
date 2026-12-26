---
name: Universal move cap and shadow policy
does: Turn a finite-horizon lazy server policy into a policy for arbitrarily long inputs at a controlled restart cost.
use_when: Long request strings can be nearly free and the policy may switch to a fallback at a random time.
kind: construction
field: Online algorithms
status: proved
checked: CHECKED by Codex by tracing the request that empties the list and charging restarts
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-computation-of-the-squared-logarithmic-k-server-bound-September-24-2026/Uniform-computation-of-the-squared-logarithmic-k-server-bound-September-24-2026.pdf §§2–4, universal filter, epoch comparison and scheduling
found: 2026-12-22
---

## Statement

PROVED · Take $2\le k<|X|$ on a finite metric of diameter $D$ and minimum nonzero distance $\delta$. Put $R=\lceil kD/\delta\rceil,\ F=R(k+1)D,\ M=\lceil F/\delta\rceil,\ H=\sum_{i=0}^M k^i$. Assume a randomized table starting from a fixed distinct tuple $u$ stays put on hits, moves one labeled server to each miss and costs at most $a\,\mathrm{OPT}_u(w)+D$ in expectation for every fixed word of length at most $H$, $a\ge0$.

On any deterministic suffix of a fixed finite sequence $\sigma$, starting from arbitrary actual positions, there is an online policy of expected suffix cost at most
$$
 (4a+2)\mathrm{OPT}_s(\sigma)+(2a+2)kD
$$
for the optimum of the whole word starting at $s$.

## Why it works

PROVED · End a raw block at its $(k+1)$st distinct request and an epoch at $R$ completed blocks. In each epoch keep all possible lazy trajectories from $u$ with at most $M$ moves. Drop a request if every surviving tuple covers it. Otherwise keep it and branch each missing tuple over its $k$ replacements, deleting over-cap branches. Continue the filter even after switching policies. Every kept letter spends a fresh node of the depth-$M$ tree. The last letter can empty the list and still counts within $H$.

Follow the table virtually on kept letters. On dropped letters choose the virtual occupying label. Always serve with the same actual label. After virtual move $M+1$, protect newly marked points for the rest of each raw block, clearing marks at endpoints. This costs at most $F$.

CHECKED · Couple to a table run of cost $V$ on the entire deterministic filtered word. At switch $V\ge(M+1)\delta>F$, so virtual cost is at most $2V$ without conditioning on switch time. Each label's first use costs at most $D$ extra. Shortcut the whole optimum to kept times at another $kD$ cost. This gives $2a\,\mathrm{OPT}_{\rm epoch}+(2a+2)kD$, using the whole optimum's epoch movement. Each completed epoch forces at least $kD$.

## Limits

ARGUED · Requires an oblivious input. The horizon is enormous. The paper's bit schedule runs the constructor for $\lfloor\log_2(t+1)\rfloor$ steps at time $t$, so a construction of duration $T$ can incur a preactivation cost of $(2^T-2)D$. I did not check all encoding costs.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No use seen. There is no minimum positive field displacement, and a charge growing with the regulated instance would ruin the pressure bound.
- Deterministic k-server conjecture, ARGUED · The filter is deterministic but the coefficient loss already prevents a sharp transfer.
