---
name: Bounding common lift depth by a commutator norm
does: Two noncommuting quadratic actions on the special fibre bound how long their lifts can agree.
use_when: An integral relation in a noncommutative order can be tested on a rank-one tangent space.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by squaring the trace-free products before reduction
source: https://doi.org/10.5281/zenodo.25656612 main.pdf §1.4 Lemma 1.1 pp. 4–5, §1.5 Theorem B p. 6
found: 2026-12-26
---

## Statement

PROVED (noncommuting case). Let O be the valuation ring of a finite extension of Q_p with v(p)=1. Two good elliptic models over O have identified geometric special fibre e and become isomorphic with that marking modulo a nonzero proper ideal (a). Suppose each carries a lifted quadratic generator specializing to u_i in End(e), of reduced trace b_i and discriminant D_i=b_i²−4 nrd(u_i)<0. Suppose their specializations do not commute in the definite quaternion endomorphism algebra. Put
\[
P=D_1D_2,\quad z=2\,\mathrm{trd}(u_1u_2)-b_1b_2,\qquad N=(P-z^2)/4.
\]
Then N is a positive integer and v(a) ≤ v(N) ≤ log(P/4)/log p.

## Why it works

CHECKED. For x_i=2u_i−b_i, one has x_i²=D_i and x₁x₂+x₂x₁=2z. The two products multiply to P, so their difference squared is 4(z²−P). Thus [u₁,u₂]²=−N, with N its integral reduced norm. Compute this identity in characteristic zero in the quaternion algebra, including at p=2. On the identified truncation, rigidity of homomorphisms of abelian schemes (CITED) transports this relation because the two endomorphisms now live on one curve. Their differentials commute on the rank-one Lie module. Hence N annihilates that free module, forcing N ∈ (a).

## Limits

No estimate from a zero commutator. The j-coordinate can be ramified, particularly at 2 and 3. The bound concerns marked models. The paper treats commuting actions and wild fibres separately. I did not verify the whole deformation argument or the automorphic estimates in §3.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. A scalar compression that preserves multiplication would detect a nonzero central commutator square. CHECKED obstruction to naive use. Compression to the first coordinate kills the commutator of two off-diagonal Pauli matrices at the level of compressed generators, while their commutator square is −4I. Compression loses multiplicativity and there is no divisibility scale. No present application.
- The Herrero–Menares–Rivera-Letelier proximity question for algebraic centres, ARGUED. Use separation to exclude two exceptionally close CM approximants at comparable height. It leaves one closest root uncontrolled.
