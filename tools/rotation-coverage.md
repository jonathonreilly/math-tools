---
name: Simultaneous overlap coverage by Gaussian rotation
does: Turns a strict energy deficit into a lower bound on neighborhood masses inside every disorder-selected set.
use_when: A bad subset can be chosen before independent perturbation and weakly correlated pairs would amplify its weight.
kind: concentration
field: Gaussian spin glasses
status: proved
checked: Codex checked the two-moment split, rotation scale, sign of trimming and quantifier order by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Stretched-exponential-barriers-for-typical-SK-initial-states-September-24-2026/paper.pdf §§5–6, rotation lemma and coverage proposition, Appendix A
found: 2026-12-22
---

## Statement

**PROVED** at $L=n^{1/10000}$ for fixed $\beta>1$ in zero-field Gaussian SK. **CHECKED** the following conditional version works for any deterministic $L\to\infty$, $L=o(n)$. On $\{\pm1\}^n$ put $R(x,y)=x\cdot y/n$, $H_J(x)=n^{-1/2}\sum_{i<j}J_{ij}x_ix_j$ with independent standard normals, and $\pi(x)=e^{\beta H_J(x)}/Z_J$. Suppose $\pi(H_J>ne)\le e^{-cn}$ with probability tending to one for fixed $c>0$, $0<e<\beta/2$. Set $g=\beta^2/4-\beta e/2$ and choose $0<q<1$ with $\beta^2q<g/8$.

For every fixed $A>0$, take $M>8(A+1)/g$, $B>\beta^2M/2+1$, $C>A+B$. With probability tending to one, simultaneously for every subset $S$,
\[
 \pi\{x\in S:\pi\{y\in S:|R(x,y)|\ge q\}<e^{-CL}\}<e^{-AL}.
\]
Both masses are absolute.

## Why it works

**CHECKED.** Choose the first set of mass at least $e^{-AL}$ with conditional pair probability below $e^{-BL}$ before drawing fresh Gaussian $G$. Trim the high energies, losing at most half the mass, and condition on the remainder to get $\nu$. Put $t=ML/n$ and $W=\nu(e^{\beta\sqrt t H_G})$. The covariance is $(nR^2-1)/2$, so
\[
 EW=e^{\beta^2t(n-1)/4},\qquad EW^2/(EW)^2\le e^{\beta^2ntq^2/2}+4e^{(\beta^2M/2-B)L}.
\]
Paley–Zygmund and the Gaussian upper then lower tails of the $\beta\sqrt{nt/2}$-Lipschitz $\log W$ give $\log W\ge\log EW-\beta^2ntq-O_\beta(\sqrt{nt}+1)$ with probability at least half. Shrinking $J$ by $\sqrt{1-t}$ costs at most $\beta ne(1-\sqrt{1-t})$ on the trimmed set. Even after paying $AL+\log2$, log partition growth exceeds $gnt/2$.

But along the rotation through $\theta=\arcsin\sqrt t$ the tangent is independent Gaussian at each angle. Jensen on the integrated directional derivative gives upper tail $\exp[-u^2/(\theta^2\beta^2(n-1))]$ at growth $u$. This excludes the selected violation without counting subsets. Apply the pair conclusion to the bad targets themselves. If their mass were at least $e^{-AL}$, their conditional pair probability would be below $e^{-(C-A)L}$.

## Limits

The strict deficit pays for rotation. I did not reprove the paper's scalar variational estimate giving it. The argument uses a fresh independent copy and a covariance small on separated pairs. It gives no geometric connectedness.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** Wilson links are integrated variables. Rotating artificial Gaussian couplings changes the target. First require an exact marginal identity and a strict normalized energy deficit independent of the cutoff.
- **ARGUED · Mixed spin glass barriers (2026-12-22) · untested.** Substitute the actual covariance function in the second moment. A term that stays large at zero overlap defeats this separation unless it factors out.
