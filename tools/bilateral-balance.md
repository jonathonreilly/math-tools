---
name: Recovering stationary mass from nonexpanding finite windows
does: Finds a balanced transition by recentering large interior peaks and normalizing by total mass.
use_when: Both ends stay controlled but interior mass can spike or be summable along an infinite trajectory.
kind: local-to-global
field: Geometric group theory and dynamics
status: proved
checked: Codex checked the endpoint distances and derived the quantitative fixed-type separation alternative.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Baumslag-Solitar-free-one-relator-groups-are-hyperbolic-September-25-2026/paper.pdf §3.5, bilateral limit and §4.1–4.2, atom exclusion and stationarity
found: 2026-12-28
---

## Statement

**PROVED in the current setting. CHECKED abstraction.** Use finitely many state and transition cones in real Hausdorff locally convex spaces. Each has a continuous positive linear mass $m$, strictly positive off zero, with compact metrizable sets $m\le C$ in the cone. A transition type $t$ has continuous linear positive maps $L_t,R_t$ into the respective state spaces, with image masses between $c$ and $C$ times source mass for fixed $0<c\le C$. For arbitrarily large $n$ suppose there are paths on $[-n,n]$ with
$x_s=L_{t_s}y_s,\ x_{s+1}=R_{t_s}y_s$, center mass one and both endpoint masses at most $B$.

There is a bounded two-sided path with center mass one and all states nonzero. If a separate argument forces every such path to use a single repeated type (possibly after time reversal), then for some such type $Ly=Ry\ne0$. It suffices that **one** bounded nonzero path has that form.

## Why it works

**PROVED.** With bounded maxima along a subsequence take diagonal limits. Otherwise normalize at a largest state of mass $D\to\infty$. Its distance from either end is at least $\log_{\max(2,C/c)}(D/B)$. Thus every fixed bilateral window survives. Finite labels stabilize locally and neighboring mass ratios keep each state nonzero.

On a constant-type path sum the $y_s$ from $-N$ to $N$ and divide by their total mass. The difference of the two images is $(x_{N+1}-x_{-N})$ divided by that mass. If the denominator diverges this tends to zero. If bounded, summability and mass comparison force both endpoint masses to zero, hence the endpoints tend to zero by compactness. A normed limit has equal nonzero images. In the paper, atoms would give periodic axes. Exceptional matches force a repeated root in a finite list, and otherwise constant atom mass bounds the primitive length. Repetition in the same traversal direction contradicts the subgroup exclusion. Apply that argument again to the constant limiting trajectory since atomlessness need not be closed.

**CHECKED alternative.** With a single allowed type on a common state space and no balance, the compact convex image $(R-L)\{m=1\}$ misses zero (assume nonempty slice). Strict separation gives a continuous functional $f$ and $\delta>0$ with $f(Ry)-f(Ly)\ge\delta m(y)$. If $M=\max_{m(x)=1}|f(x)|$, every finite path satisfies
\[
 m(x_{\rm first})+m(x_{\rm last})\ge
 \delta\sum_{s<{\rm last}}m(x_s)/(CM).
\]
This exposes the constant needed in a family of cutoffs.

## Limits

Types can alternate. Scalar steps with multipliers $2,1/2$ give bounded paths but neither step balances. Weak convergence allowing escape of mass also breaks the proof. Strict separation alone gives no uniform $\delta/M$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), diagnostic only.** Apply to normalized positive excitation weights across block scales if a common compact topology preserves their total mass. First try states spreading uniformly over ever more orthogonal modes. They tend to zero on finite-rank probes with trace fixed, defeating that topology. No compactness or exclusion of stationary defects is supplied here.
- **PROVED · Gersten’s conjecture (2026-12-28), worked.** Noncyclic aligned intersections leave only one pair of maps. The two-stage limit avoids any uniform estimate over all actual annular bridges.
