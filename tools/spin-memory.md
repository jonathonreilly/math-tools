---
name: Spin attenuation against a joint matrix weight
does: Bounds an adaptively weighted tensor of unitary transports by the size of the auxiliary register and one conjugation estimate per line.
use_when: Several conditioned Wilson lines are exposed and the rest of the observable can react jointly to them.
kind: decay-and-gaps
field: Compact groups and lattice gauge theory
status: conditional
checked: CHECKED by Codex — local derivation by hand and finite scalar induction in Lean 4.33.1, work/Packet.lean
source: https://hexagonmath.org/2612.09721v2 §3 Contraction from many features (motivation only). Local extension below and work/Packet.lean. Compare library line-holonomy-2026-12-25-b12 and two-axes
found: 2026-12-28
---

## Statement

CHECKED local extension inspired by the branching-program argument. Let $U_i$ be independent random unitary matrices of finite sizes $d_i$, $1\le i\le k$. On matrices with Hilbert–Schmidt norm, suppose $X\mapsto\mathbb E\,U_i XU_i^*$ has norm at most $q_i\in[0,1]$ on trace-zero matrices. Put
$$U=\bigotimes_i U_i,\qquad B=\prod_i \left(q_i+(1-q_i)/d_i\right).$$
For **any** jointly distributed random complex $r\times r$ matrix $W$ with finite second moment,
$$\left\|\mathbb E(U\otimes W)\right\|_{\rm op}^2
\le B\,\mathbb E\|W\|_{\rm HS}^2.$$
In particular an operator contraction costs at most $rB$ in squared norm, even when it reads every increment. The statement holds conditionally with parameters fixed by the exterior.

CHECKED Wilson instance. Use the periodic four-dimensional SU(2) plaquette law with all side lengths at least three, Haar probability per link, weight $\exp(\beta\sum_p \Re\operatorname{tr}(U_p)/2)$, $\beta\ge0$. Select disjoint segments of straight time lines, one per spatial site, with no selected sites nearest neighbors on the spatial torus. Do not repeat links. Condition on all other links. Take $U_i$ to be a finite-dimensional irreducible unitary representation of the ordered product of $\ell_i$ links of segment $i$. One may use
$$m=\lceil\pi\sqrt{1+6\beta}\rceil,\qquad q_i=(1-1/(8m^2))^{\ell_i}.$$

## Why it works

CHECKED product argument. For unit vectors $v,w$ on the full tensor, write $X=vv^*$ and $Y=ww^*$. The scalar second moment $\mathbb E|\langle w,Uv\rangle|^2$ is the pairing of $Y$ with the product of conjugation channels applied to $X$. Each channel fixes the scalar line and preserves its orthogonal complement. Decompose into the mutually orthogonal sectors indexed by the set $S$ of trace-zero factors. By independence and Cauchy–Schwarz the moment is at most the geometric mean of
$$\sum_S \|X_S\|_{\rm HS}^2\prod_{i\in S}q_i$$
and the same expression for $Y$. Expand the weight by choosing $q_i$ times the identity or $(1-q_i)$ times the scalar projection. For a subset $J$ forced scalar the sum over $S$ avoiding $J$ equals
$$\frac{\|\operatorname{Tr}_J X\|_{\rm HS}^2}{\prod_{j\in J}d_j}
\le\frac1{\prod_{j\in J}d_j},$$
since the partial trace is positive of trace one. Expansion gives $B$. This handles entangled vectors. For unit vectors on the enlarged space write components $v_b,w_a$ in the register basis. Cauchy–Schwarz in the matrix entries and probability bounds the squared pairing by $\mathbb E\|W\|_{\rm HS}^2$ times $\sum_{a,b}\mathbb E|\langle w_a,Uv_b\rangle|^2\le B$. No independence of $W$ was used.

CHECKED link estimate. Write $\operatorname{Re}g$ for half trace in unit quaternion coordinates. No plaquette contains two chosen links. The six staples give each link a translated density proportional to $\exp(\kappa\operatorname{Re}g)$, $0\le\kappa\le6\beta$, since each plaquette contributes a unit linear functional. Absorb the translation as a fixed unitary on the left. For a right shift $h$ of angle $\theta$, compare density $p(g)$ with $p(gh)$. Their symmetric relative entropy in natural units is $2\kappa(1-\cos\theta)\mathbb E_p\operatorname{Re}g\le\kappa\theta^2$ by inversion symmetry. It is at least four times total variation squared by $(x-y)\log(x/y)\ge2(x-y)^2/(x+y)$ and Cauchy–Schwarz. Hence for $\theta\le\pi/m$ the common mass is at least $1/2$.

For a unit vector $x$ in a unitary action $R$ without fixed vectors let $y=\mathbb E_p R(g)x$. Integrate
$$\|x-R(h)x\|^2\le2\|R(g)x-y\|^2+2\|R(gh)x-y\|^2$$
against the common density. This bounds the left side by $8(1-\|y\|^2)$. Every group element has an $m$th root of angle at most $\pi/m$ by the quaternion angle formula. Telescope, square, then average the resulting displacement over Haar. Its mean is two since the Haar average projects onto fixed vectors. Thus $2\le8m^2(1-\|y\|^2)$, giving $\|y\|\le1-1/(8m^2)$. Use conjugation on traceless matrices. An invariant matrix commutes with the irreducible representation, so an eigenspace forces it to be scalar. Multiply the single-link bounds in order.

CHECKED formal scope. In work/Packet.lean, sector_bound proves the finite subset estimate over linearly ordered commutative rings from every partial-sum cap. Use scale one and weights $\|X_S\|_{\rm HS}^2$. The other lemmas check additivity, the scalar displacement implication and a half-norm threshold. No operator integrations or Wilson estimates are formalized.

CHECKED gauge-invariant example. Take $k$ Wilson loops, each traversing its designated segment once, with every other part of every loop in the conditioned exterior. Let $A_i$ be the exterior return transport in the same representation. Even for a scalar $|f|\le1$ reading the entire configuration,
$$\left|\mathbb E\!\left[f\prod_i d_i^{-1}\operatorname{tr}(A_i U_i)\mid\text{exterior}\right]\right|^2
\le\prod_i\left(q_i+(1-q_i)/d_i^2\right).$$
Indeed apply Cauchy–Schwarz to remove $f$, then conditional independence. The squared character is the trace of conjugation on matrices. That trace after averaging has one scalar contribution and at most $(d_i^2-1)q_i$ in absolute value from the complement, since exterior conjugation is unitary. This gives a dimension gain for the selected loops. It leaves a floor $d_i^{-2}$ per loop even with perfect randomization.

## Limits

CHECKED sharp obstruction. With $r=\prod d_i$ take $W=\overline U$. The vectorized identity is fixed by $U\otimes\overline U$ on every sample. For a U(1) character, $d=1$ and even a scalar phase cancels it. Shared plaquettes, endpoint postselection or an unaccounted normalization can invalidate a proposed application. A bound on the operator norm alone does not sum a trace.

## Tried on

- Yang–Mills (2026-12-28). CHECKED — Worked for conditional spin transports. ARGUED — Open for the full transfer operator. For nontrivial spins with $d_i\ge2$ and $\ell_i\ge8m^2\log 3$, each factor is at most $2/3$. If $4r(2/3)^k\le1$ a single such average contracts by at least half in norm. For macroscopic lines with $\beta=O(\log D)$ and $\ell_i\ge cD$, $c>0$, one has $k\max q_i\to0$ even for $k=O(D^3)$. Test a proposed decomposition on the conjugate singlet before using this. If the register must carry the entire returning representation, the estimate is vacuous. No bound on the physical register or a full-field decomposition was obtained.
