---
name: Small-ball bounds by continuous torus smoothing
does: Bound modular box probabilities for an integer matrix without assuming it is invertible modulo the period.
use_when: The map is nonsingular over the reals but its discrete image may sit on a proper subgroup.
kind: concentration
field: Probability and geometry of numbers
status: proved
checked: CHECKED by Codex by Haar pushforward and the moment generating function of a uniform interval. The paper’s fixed-size arithmetic was not replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/designs/d-lattice/proofs.md#1-uniqueness-and-unbiasability §1 Lemma 1 | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Torus/Main.lean#L14-L39 cellsTail and cube_le
found: 2026-12-22
---

## Statement

**PROVED** for signed cyclic multiplication in 000013. **CHECKED** matrix form. Let \(M\in\mathbb Z^{d\times d}\) have nonzero determinant and row norms at most \(s>0\). Let \(a\) be uniform modulo positive integer \(q\) in every coordinate independently and \(o\) a fixed shift. For intervals of lengths \(L_i\) on \(\mathbb R/q\mathbb Z\) and \(t>0\) with \(p=1-2d\exp(-6t^2/s^2)>0\),
\[
 P((Ma+o)_i\in I_i\ \forall i)\le p^{-1}\prod_i \min(1,(L_i+2t)/q).
\]
The shift may also be independent. In the paper \(s=\sqrt d X,\ L_i=2E,\ t=bX\) and \(4d e^{-6b^2/d}\le1\), giving the factor two.

## Why it works

Add an independent uniform vector \(u\in[-1/2,1/2)^d\). The point \(a+u\) is Haar on the continuous torus. Integer \(M\) induces a surjective homomorphism there because it is invertible on the real cover. Haar measure therefore stays uniform. Each coordinate of \(Mu\) has moment generating function at most \(e^{\lambda^2s^2/24}\), since \(\sinh z/z\le e^{z^2/6}\) by comparing series coefficients. Chernoff and a union bound give \(P(\|Mu\|_\infty\le t)\ge p\). This event is independent of the **original** box event. Their intersection puts the uniform image in the enlarged box.

## Limits

The enlarged box pays for every coordinate. Large row norms or a small period can erase the gain. A rank defect over the reals confines the continuous image to a subtorus, invalidating the product volume. Smoothing after multiplication with arbitrary independent noise would not justify the Haar step.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** Possible diagnostic for rounding errors of a torus approximation only. Linearized curl has gauge zero modes. A single unremoved null direction kills the Haar argument, and the abelian calculation cannot establish a gap.
- **Littlewood–Offord problems · ARGUED.** Useful for modular box concentration under integer projections of a full grid. Bernoulli inputs do not tile the torus in this manner.
