---
name: Paying local growth with a common Coulomb energy
does: Bounds the joint field-dependent growth of compatible activities before expanding exclusions.
use_when: The apparent activity grows in the field of every other object, and absolute expansion of hard cores loses the energy bound.
kind: bound
field: Constructive quantum field theory
status: proved
checked: Codex checked the inequality and its noisy version below by hand. The subsequent connected estimates and Lean were not checked.
source: https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov, Goldstein and Guevara, (2.10), (10.8), (10.17) and the order of expansion on p. 82.
found: 2026-12-28
---

## Statement

Let $\lambda>0$, $H\ge0$, $\|f_Q\|_2^2\le4\pi^2\lambda H$. For a finite compatible set $P$ let $a_p(l)\ge0$ satisfy $\sum_{p\in P}a_p(l)\le1$ for each coordinate. Write $A_p(f)=\sum_l a_p(l) f_l^2/(8\pi^2\lambda)$ for real $f$. If $|K_p(f)|\le k_p e^{A_p(f)/3}$, then
\[
 \sum_{p\in P} A_p(f_Q)\le H/2,\qquad
 e^{-H/2}\prod_{p\in P}|K_p(f_Q)|\le e^{-H/3}\prod k_p .
\]
For real noise $W$ and any $0<d<2$, the second bound at $f_Q+W$ becomes
\[
 \exp[-(2-d)H/6+(1+1/d)\|W\|_2^2/(24\pi^2\lambda)]\prod k_p .
\]

## Why it works

Sum the shares at each coordinate before estimating the field. For the last bound use $(x+y)^2\le(1+d)x^2+(1+1/d)y^2$. In the paper $H=\langle Q,\Gamma Q\rangle$ is evaluated on the total charge. Keep the objects compatible through the noise and force estimates, then expand exclusions.

## Limits

Overlapping unrestricted copies can spend the same energy repeatedly. The noisy inequality by itself can cost an entire volume after Gaussian integration. It does not prove the cumulant bound of Proposition 10.5.

## Tried on

- Magnetic and electric loops (2026-12-28). Worked in a different form in astra63-polyakov.md §4.5. Conditioning one species first leaves a deletion of the other inventory, so the bound is needed uniformly over deletions. Open for Wilson angular weights.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
