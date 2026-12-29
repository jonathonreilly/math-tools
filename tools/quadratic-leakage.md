---
name: Quantitative support witnesses from flattening minors
does: Bound weight in a forbidden sector by the square root of leakage outside the support using only linear equations for quadratic forms.
use_when: Product vectors in a chosen support appear to avoid a sector and a robust inequality for mixtures is needed.
kind: rigidity
field: Quantum information and algebraic geometry
status: proved
checked: CHECKED by Codex by hand and with a separate rational computation on all seven cuts in work/check_leakage.py.
source: https://doi.org/10.5281/zenodo.25645065 main_ext.pdf §9.2, Lemma 8, pp. 21–22 and §§4.3–5, pp. 9–10.
found: 2026-12-28
---

## Statement

**PROVED** for four qutrits. **CHECKED** general version. Let \(R,T\) be orthogonal projections on a finite complex tensor product with \(T\le R\). Fix a real unit vector \(u\) in the range of \(T\). For each admissible bipartition, suppose every unit product vector can be moved by a unitary commuting with \(R,T\) to a vector \(w\) product on that cut with \(Tw\in\mathbb C u\).

For each cut write the two-by-two minors of the flattened coefficient matrix as \(w^\top E_\nu w\) with \(E_\nu\) symmetric, using transpose without conjugation. Find coefficients, allowed to depend on the cut, such that
\[
 K=uu^\top-\sum_\nu c_\nu E_\nu,\qquad R^\top K R=0,\qquad \|K\|_F^2\le B.
\]
Then on any mixture \(\rho\) of product states across the allowed cuts,
\[
 (\operatorname{Tr} T\rho)^2\le 2B\operatorname{Tr}((I-R)\rho),\qquad
 \operatorname{Tr}\big[(k(I-R)+B I/(2k)-T)\rho\big]\ge0\quad(k>0).
\]

## Why it works

**CHECKED.** On the rotated product all minors vanish, so \(\|Tw\|^2=|w^\top K w|\). Subtract the zero term \((Rw)^\top K(Rw)\) and pair \(K\) with \(w\otimes w-Rw\otimes Rw\). Its squared vector norm is \(1-\|Rw\|^4\le2(1-\|Rw\|^2)\). Cauchy–Schwarz, convexity of the square and the tangent bound for a square root give the claims.

Use any spanning matrix \(L\) for the support and solve \(L^\top K L=0\) linearly. Each distinct rectangle has two opposite monomials, unique to it. With half-coefficients in symmetric off-diagonal positions, the \(E_\nu\) are Frobenius orthonormal. Project \(uu^\top\) onto their span, then solve the remaining equations for a minimum-norm correction to those coefficients.

**CHECKED example.** For the source's rank-54 support, \(T\) selects the retained copy of type \([211]\), isomorphic to the defining representation times determinant. Common rotations suffice. An integer direction of symbol counts \((2,1,1)\) permits restricting minors to total counts \((4,2,2)\). The [independent reconstruction](../work/check_leakage.py) builds the image by acting directly on the initial Young subspaces and orthogonalizes the equations with integer rows. Exact squared norms are [logged](../work/leakage.log), below \(7,4,4,7,7,5,17\) respectively for cuts \(1,2,3,4,12,13,14\) versus their complements. Thus \(B=17\) works and \(k=10^5\) costs \(17/200000\).

## Limits

The operator defining leakage must be the orthogonal projection. An oblique idempotent can generate the support, but lacks the norm identity. Zero leakage for product vectors does not by itself guarantee a degree-two certificate. The rational check is computational, outside Lean, and does not verify all surrounding state constructions.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, untested. For a finite truncation one could bound spurious product contributions to a charged sector. Kill the proposal if rotation to one ray fails or the minimum \(B\) grows without bound along the cutoffs. No candidate Wilson support with these properties was found.
- Multipartite bound entanglement (2026-12-28), CHECKED for the witness inequality on the stated four-qutrit support. It tests mixtures over all cuts simultaneously, including states with small support error.
