---
name: Logarithmic cost of inserting projections
does: Control the change in a product of contractions by integrated squared-norm losses along one common softening parameter.
use_when: Successive orthogonal deletions do not commute and a separate error for every factor costs too much.
kind: bound
field: Operator theory and quantum information
status: proved
checked: Codex rederived the disk derivative estimate and endpoint splice, including the case of one projection.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000103-o2h-constant-loss/o2h-constant-loss.pdf §14.2, Lemma 14.4 and Corollary 14.5, p. 26
found: 2026-12-22
---

## Statement

**PROVED**. For $d\ge1$, orthogonal projections $P_j$ (not necessarily mutually orthogonal), linear contractions $V_0,\ldots,V_d$ on a complex Hilbert space and a unit vector $u$, let
$$
 F(z)=V_d(I-P_d+zP_d)\cdots V_1(I-P_1+zP_1)V_0u,\quad p(t)=1-\|F(t)\|^2 .
$$
With $h=\tfrac12\log d,\ t_*=\tanh h$,
$$
 \|F(1)-F(0)\|\le\int_0^h\sqrt{p(\tanh y)}\,dy+\sqrt{p(t_*)}
 \le(1+h)\max_{0\le t\le1}\sqrt{p(t)} .
$$
The integral form is in the proof. The source uses finite spaces. **CHECKED** the same proof applies in Hilbert space since the polynomial has finitely many vector coefficients.

## Why it works

**CHECKED**. Each softened factor is contractive on the closed unit disk. Expand $F((z+t)/(1+tz))$ at zero. Its first two coefficients $F(t),(1-t^2)F'(t)$ have squared norms summing to at most one by circle integration. Integrate the derivative to $t_*=(d-1)/(d+1)$. For the last interval restore factors from the output end. If $a_j$ is the norm in $P_j$ immediately before that factor at $t_*$, norm telescoping gives $(1-t_*^2)\sum a_j^2\le p(t_*)$. The remaining cost is at most $(1-t_*)\sum a_j$, bounded by $\sqrt{p(t_*)}$ because $d(1-t_*)/(1+t_*)=1$.

## Limits

**CHECKED**. Small endpoint losses do not supply the whole integral by monotonicity. In two dimensions take unit input $(1,1)/\sqrt2$, delete the second coordinate softly and project onto $(1,-1)/\sqrt2$ afterwards. Then $p(t)=1-(1-t)^2/4$ increases. The loss includes all contractions, even ones unrelated to a deletion.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, open for a fixed number of macroscopic slab projections. Compare a normalized state with and without removing bad block components. Kill the microscopic version if the mean square-root loss with the displayed integral and endpoint weight fails to beat $1/\log D$ when $d$ grows like $D$. A bound on one vacuum vector cannot control the excited trace.
- Quantum many-body gaps (2026-12-22) — **ARGUED**, untested as a stability test for products of local constraint projections. First check whether intermediate softening destroys the norm even on approximate ground states.
