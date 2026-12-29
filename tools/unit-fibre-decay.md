---
name: Shared-divisor projection for rotated sawtooths
does: Obtain summable covariance by projecting each periodic term onto its shared prime coordinates before multiplying.
use_when: Many dependent residue sums have nonsummable individual suprema.
kind: decay-and-gaps
field: Probabilistic number theory
status: proved
checked: Codex derived the grid estimate and double-sum convergence by hand. No verification of the full limiting law.
source: https://doi.org/10.5281/zenodo.25655122 §10 pp. 13–14, §11.2 and §12 pp. 15–16, Prop. 12.2
found: 2026-12-26
---

## Statement

PROVED, in the squarefree case used in the paper. Let $n_p$ be independent uniform units modulo each odd prime. Write $n_t$ for their CRT combination modulo odd squarefree $t$. Let $\rho$ be periodic of period one, mean zero, variation $V$ on the circle. Form $Y_t=\sum_j c_{tj}\rho(r_{tj}n_t/t)$ for units $r_{tj}$ and $\sum_j|c_{tj}|\le A_t$. Then for $g\mid t$,
$$\|E[Y_t\mid n_g]\|_\infty\le A_t V\,\tau(t/g)/\varphi(t/g).$$
Here $\tau$ counts divisors. For $g=(t,b)$ multiply the two right sides to bound $|E[Y_t\overline{Y_b}]|$. The same result holds using the sup operator norm $A_t$ of the rotation sum on odd functions if $\rho$ is odd. In particular $A_t\ll_\epsilon Jt^{-1+\epsilon}$ for every $\epsilon>0$ gives absolute double summability for fixed $J$.

## Why it works

CHECKED. Write $t=gm$. Among lifts of a unit class, inclusion-exclusion over $d\mid m$ gives grids of $m/d$ equally spaced points. Each **sum** differs from its integral multiple by at most $V$. Divide by the $\varphi(m)$ unit lifts. Projection commutes with unit rotations on the lifted space and preserves oddness. Conditional on $n_g$ the two outside sets of coordinates are independent. Absorbing divisor factors gives $O_\epsilon(J^2 g^2(tb)^{-2+\epsilon})$. Writing $t=ga,b=gc$ leaves a convergent $g^{-2+2\epsilon}$ sum for $\epsilon<1/2$.

PROVED application. Freeze the set of primes at which residues vanish. On the remaining units harmonic rotation sums $\sum_{j\le M,(j,t)=1} U_j/j$, $U_j f(a)=f(j^{-1}a)$, have odd-space norm $O(\log(2t))$ by pairing opposite units in full periods and partial summation. Peel off this harmonic product before bounding absolutely summable corrections.

## Limits

The odd-space argument needs odd inputs. Partial periods are handled with integer period $t$ or by enumerating units. A random $J$ needs $EJ^2<\infty$ to uncondition. The later computer-assisted fourth-cumulant certificate is separate and was not replayed.

## Tried on

- Limiting laws of prime tuples (2026-12-26) — ARGUED, try a fourth shift by estimating its projected grid discrepancy first. A nonzero mean surviving on coprime supports kills this simple summation.
- Yang–Mills (2026-12-26) — ARGUED, no direct application. Overlap conditioning on spatial links does not generally make the remaining Gibbs coordinates independent.
