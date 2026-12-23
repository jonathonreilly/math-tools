---
name: Exact adaptive cost of smooth valuation probes
does: Recover independent parameters despite nuisance terms by lifting one root on each of several paths.
use_when: The oracle returns a capped valuation and one can choose transverse paths on which nuisance terms vanish.
kind: counting
field: Arithmetic interpolation and query complexity
status: proved
checked: Codex checked the root-digit count and lower-bound coset adversary, using the cited covering theorem.
source: https://hexagonmath.org/2612.05781v1 §4 half-class lemma and §7 smooth probes theorem
found: 2026-12-22
---

## Statement

PROVED. Let $p$ be prime, $H\ge2$, and at allowed integral inputs $X$ observe $\min(H,v_p(Q(X)))$ with zero read as $H$. Suppose
$$Q=Q_0+p\sum_{i=1}^r a_iU_i+p\sum_{j=1}^s b_jV_j$$
with fixed integral polynomials and independent unknown residues modulo $p^{H-1}$. Assume $r$ integral polynomial paths $X_k(T)$ allow every integer $T$, each $Q_0(X_k(T))$ has a simple zero at $T=0$ modulo $p$, all $V_j$ vanish identically along each path and $(U_i(X_k(0)))_{k,i}$ is invertible modulo $p$. The optimal worst-case deterministic number of queries to recover $a$ is $(p-1)r(H-1)$. With no nuisance and all inputs allowed this is also the cost of the full profile.

## Why it works

Lift the root on each path one digit at a time. The derivative is a unit and exactly one of $p$ lifts succeeds, so $p-1$ calls suffice by elimination. At the final roots divide the equations by $p$. The coefficient matrix stays invertible.

For necessity fix $b$. Respond with the smallest available valuation $d$. If $d<H$, excluded candidates lie exactly in the intersection of the survivors with a congruence modulo $p^{d+1}$, a coset on the original group if nonempty. Thus all removed cosets plus the final singleton cover the original group and the singleton is indispensable. The CITED Lettl–Sun covering bound gives at least $1+(p-1)r(H-1)$ members. For two, an alternative rule on any affine subgroup is that an informative query has a largest answer class of exactly half, since its image is an ideal coset containing zero.

## Limits

The adversary does not require the survivors at odd primes to form a coset. Query count ignores the cost of finding admissible probes. I did not independently prove the covering theorem or reproduce the computer-assisted profile census.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Wilson pressures are real-valued, without the required congruence oracle.
