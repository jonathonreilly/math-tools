---
name: Exact bulk agreement by boundary resummation
does: Moves small discrepancies of additive local terms onto enlarged supports at the boundary, preserving the total exactly.
use_when: Two boxes have exponentially close interior coefficients but the next scale needs literal equality.
kind: multiscale
field: Rigorous renormalization group
status: proved
checked: Codex read the Lean proof and checked the loss, including a sharper straight-ray case by hand. No project build.
source: https://github.com/scottnarmstrong/balaban-lean/blob/493e9eb97292ebf6070c1c217a09bcf1adc23857/Balaban/Polymer/TwoTorusResumLimit.lean#L34-L198, lastScale_limit and resum_lastScale_limit. See docs/BLOCKERS.md §7.
found: 2026-12-22
---

## Statement

**PROVED** Use the following sequential version. On a common domain of configurations let $T_{j,X}$ be bounded complex functions in a linear space closed under bounded uniform limits, local in $X$ (agreement there suffices). At size $j$ use a finite set $P_j$ of labels from a common universe, with integer sizes $n_X\ge0$. A subset $G_j$ is good, with integer depths $t_j(X)\ge0$. Every label ever good is eventually good with depth tending to infinity. One can use a cofinal sequence in an ordered family instead.

Assume $a,B\ge0$, $\lambda\ge k'\ge k+\log 2$, $k\ge0$, $t_0$ a nonnegative integer. In sup norm require
\[
 \|T_{j,X}\|\le B e^{-k'n_X},\qquad
 \|T_{j,X}-T_{h,X}\|\le a e^{-\lambda t_j(X)-k'n_X}
\]
for the second bound whenever $j\le h$, $X\in G_j\cap G_h$, $t_j(X)\ge t_0$. Each good $X$ maps to a bad $Z=\phi_j(X)\in P_j\setminus G_j$ containing its support, $n_Z\le n_X+t_j(X)+1$, with at most $2^{n_Z}$ preimages. If imposing root constraints, require admissibility to persist under this enlargement.

There are local replacements in the same space, identical at all good occurrences of each label, with precisely the same sum at each size and bound
\[
  (B+a e^{k'}+2B e^{k't_0})e^{-k n_Z}.
\]

## Why it works

**PROVED** For good labels use the uniform limit $V_X$. To each bad $Z$ add $\sum_{\phi_j(X)=Z}(T_{j,X}-V_X)$. This preserves locality and cancels exactly. Deep errors cost at most $a e^{k'}e^{-k'n_Z}$ each. Shallow ones cost $2B e^{k't_0}e^{-k'n_Z}$ by integrality. The fibre count pays for the exponent loss.

**CHECKED · sharper geometric case, by hand.** Let labels be connected subsets of a rectangular lattice box with one exterior layer, size cardinality, good iff inside the box. Use depth equal to minimum number of steps to an inside face. Extend one minimizing site along a fixed tie-broken shortest normal ray through the **first exterior site**. The unique outside site of the result identifies the face and direction. For a fixed depth $t$ deleting the last $t+1$ sites recovers the only possible preimage. Thus for $\lambda>k'>0$ keep the full $k'$ with prefactor
\[
 B+2B\sum_{t=0}^{t_0-1}e^{k'(t+1)}
 +a e^{k'}\frac{e^{-(\lambda-k')t_0}}{1-e^{-(\lambda-k')}} .
\]
At equality $\lambda=k'$ there are at most $n_Z$ depths, so any loss $\eta>0$ suffices with the correction prefactor multiplied by $1/(e\eta)$, using $\sup_{s\ge0}s e^{-\eta s}$. No additional scale decorations are allowed in this count.

## Limits

**CHECKED** This rearranges an additive sum, for instance a logarithm. It need not preserve a hard-core partition sum of the individual terms. Common local coordinates, the comparison bound and enough bad labels are real hypotheses. A seam on a torus requires a chosen lift and a check on aliases. A surface error alone is too big for an absolute torus estimate.

## Tried on

- **ARGUED · Four-dimensional Yang–Mills (2026-12-22), open.** Apply to log terms rooted at each cell with a box centered at that root, so reaching its boundary costs order the period. First test the paired Wilson fluctuation integral with the same coarse input and unnormalized measure. A period-dependent counterterm or a flat holonomy changing a deep coefficient by an inverse power kills this application.
- **ARGUED · Low-temperature O(N) spin waves (2026-12-22), open.** This is the upstream use. The comparison of actual RG terms is still an input.
