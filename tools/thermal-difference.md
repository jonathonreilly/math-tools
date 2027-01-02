---
name: Time differences with a reflected fourth moment
does: Removes sector-dependent diagonal terms and controls high outer energies without coincident insertions.
use_when: Only the invariant sector has a gap and taking an ordinary square of a local field may be singular.
kind: decay-and-gaps
field: Euclidean quantum field theory
status: proved
checked: CHECKED the finite spectral inequality by hand. The continuum interfaces are cited.
source: https://zenodo.org/records/25865778/files/neutral-gap.pdf#page=4 · K. Rémondière, §§3–4, (6)
found: 2027-01-01
---

## Statement

**PROVED.** Let $T$ be a positive semidefinite self-adjoint contraction with top eigenvalue one, with $T^2$ trace class and a joint eigenbasis with a finite abelian symmetry. Denote eigenvalues by $r_i$, characters by $\chi_i$ and $Z=\operatorname{Tr}T^M$. Let $X$ be a bounded strip insertion commuting with the symmetry. Take integers $D\ge1,t,w\ge0$, $s=tD$ and $M>4w+2(s+D)$, with finite traces below. Let $I$ be an exceptional set of outer indices of weight $\xi=\sum_{i\in I} r_i^M/Z$. For $i\notin I$ assume $r_i>0$ and $r_j/r_i\le e^{-m/D}$ whenever $j\ne i$ and $\chi_j=\chi_i$, for some $m>0$. Put
$$
Y_u=X^* T^uX,\quad C_u=\operatorname{Tr}(T^{M-2w-u}Y_u)/Z,\quad K_u=\operatorname{Tr}(T^{M-4w-2u}Y_u^2)/Z.
$$
Then
$$
-\sqrt{\xi K_{s+D}}\le C_s-C_{s+D}\le e^{-mt} C_0+\sqrt{\xi K_s}.
$$

**CHECKED.** In particular take trivial symmetry, a simple top eigenvalue and all excited indices exceptional. If $r_j\le e^{-m/D}$ for $j>0$ and $\sum_{j>0}r_j^M\le e^{-mM/D}$, then $\xi\le e^{-mM/D}$. No estimate at a shorter time is needed. [Rubtsov, Theorem 1](https://github.com/rgbeast/pc141-purity/blob/822c8f8000a00cc6bdd1eb2629b5e7045dd0e9fe/paper.pdf) supplies these two conclusions conditionally on a full cube at $M$ from purity at least $15/16$ at $3\,500\,000\le n\le\tau D$, $M\ge2\tau D$, with $m=1/(200\tau)$.

## Why it works

**PROVED.** The good outer terms have weights $r_i^{M-2w}(r_j/r_i)^u|X_{ji}|^2/Z$. Time subtraction cancels $i=j$ separately. For the bad terms split off $r_i^{M/2}$, apply Cauchy–Schwarz and use $|(Y_u)_{ii}|^2\le(Y_u^2)_{ii}$. The two reflected pairs can occupy disjoint strips.

## Limits

**CHECKED.** Small $\xi$ alone is insufficient if $K_u$ grows. The difference discards all zero-energy weight, so it cannot prove vacuum uniqueness. The thermodynamic and mesh limits are taken at fixed $t$ before the long-time limit.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** Test local words with distant cuts on the October family. With only a neutral gap, a winding word that changes electric flux violates the block hypothesis and the neutral thermal bound must leave a growing time margin. The full excited-trace variant avoids both restrictions. Both routes require convergence of the four separated insertions.
