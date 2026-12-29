---
name: Moment correction with quadratic loss of affinity
does: Eliminate a first-order moment error by positive reweighting while losing only its square in square-root overlap.
use_when: A discrete approximation nearly matches two diagonal constraints and the objective depends on amplitudes.
kind: construction
field: Quantum information
status: proved
checked: CHECKED conservation, positivity, the quadratic bound and the least-squares property by hand. Did not replay the protocol's other allocation constraint.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/locc-fourth-power/locc-fourth-power.pdf §6.3, (25)–(28), pp. 14–15
found: 2026-12-28
---

## Statement

PROVED (reweighting step). For finitely many $H_j\ge0$ and real $K_j$, put $v=\sum H_j>0$, $\bar K=\sum H_jK_j/v$, $V=\sum H_j(K_j-\bar K)^2>0$. For target $s$ put $\Delta=\sum H_jK_j-s$. If $|\Delta|\max_j|K_j-\bar K|<V$, the numbers
\[
 c_j=1-\Delta(K_j-\bar K)/V
\]
are positive, $\sum H_j c_j=v$ and $\sum H_jK_j c_j=s$. The affinity loss satisfies
\[
 0\le v-\sum H_j\sqrt{c_j}
 =\tfrac12\sum H_j(1-\sqrt{c_j})^2
 \le\Delta^2/(2V).
\]

## Why it works

CHECKED. Centering annihilates the mass correction and leaves $V$ as the moment response. The perturbation has weighted squared norm $\Delta^2/V$, minimal by Cauchy–Schwarz. Use mass conservation to make the affinity loss a square, then divide each $(1-c_j)^2$ by $(1+\sqrt{c_j})^2$. If $\max|1-c_j|\to0$ the leading coefficient is $1/(8V)$ multiplying $\Delta^2$.

PROVED application. With $m$ steps of size $h=s/m$ for fixed $s>0$, the paper obtains local residuals $O(h^3)$ and bounded products of their propagation factors. Thus $\Delta=O(m^{-2})$. Bounded $K_j$ and a variance limit $e^s-1-s^2/(1-e^{-s})>0$ yield $O(m^{-4})$ affinity loss.

## Limits

CHECKED. Vanishing variance makes the response ill-conditioned. The improvement is for overlap. The signed change of a general observable can still be linear in $\Delta$.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · A candidate variational boundary state could be corrected to match a specified observable before estimating its fidelity. Test first whether fidelity actually controls the trace defect. One matched state can miss a whole orthogonal sector, so this direct use fails. Reweighting the Wilson measure would change the target.
- Round complexity of local quantum measurements (2026-12-28). ARGUED · Look for positive residual variance in other near-optimal discrete protocols. Exact remaining output constraints can still preclude the correction. Open.
