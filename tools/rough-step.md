---
name: Removing a rough stride by interpolation
does: Replace a residue-class average of a joint polynomial nilsequence by its full average for almost every rough stride.
use_when: The test and sampling window are chosen after the stride, but the underlying orbit has bounded joint degree.
kind: comparison
field: Additive combinatorics
status: proved
checked: Codex checked the rational separation and coprime cancellation by hand, not the nilmanifold induction in full.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monochromatic-finite-sums-and-products-in-the-positive-integers-September-23-2026/paper.pdf (§6, interpolation and progression comparison) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monochromatic-finite-sums-and-products-in-the-positive-integers-September-23-2026/build/sections/06_rough_progressions.tex#L167-L589
found: 2026-12-28
---

## Statement

PROVED. Fix a connected simply connected nilpotent Lie group \(G\), lattice \(\Gamma\), rational log coordinates and smooth metric on \(G/\Gamma\). Fix \(d,D\ge1\) integers and \(c,C,B>0\). As \(w\to\infty\) let \(W=\prod_{p\le w}p\mid L\), with all primes of \(L\) at most \(w\), \((r,W)=1\), \(S/L\to\infty\), \(Z/S^a\to\infty\) for every fixed \(a>0\). For each stage let \(\log P_t(x)\) be a real polynomial vector in \((t,x)\) of total degree at most \(D\).

For every fixed \(\eta>0\), all but an \(o(1)\) fraction of \(t\in[S,2S)\cap(r+L\mathbb Z)\) satisfy
\[
\left|\mathbb E_{Q\cap\mathbb Z^d}F(P_t(x)\Gamma)
 -\mathbb E_{Q\cap(b+t\mathbb Z^d)}F(P_t(x)\Gamma)\right|<\eta
\]
simultaneously for every axis box \(Q\subset[-CZ,CZ]^d\) of sides at least \(cZ\), \(b\in\mathbb Z^d\) and complex \(F\) with supremum plus Lipschitz constant at most \(B\). Each average is normalized separately. Coefficients can vary between stages.

## Why it works

CITED inputs include density recurrence and quantitative polynomial equidistribution. Dense bad strides give arbitrarily long *fixed* progressions \(t_z=t_0+mz\) with smooth \(m\) (use bounded index blocks). After thinning, one horizontal character works throughout. Its spatial coefficients pose the problem of dividing near-integers by \(t_z^e\).

PROVED and CHECKED by hand. If \(0\le z<H\), fixed \(H\ge 2q+2\), \(1\le e\le q\), \(T=t_z^e\theta(z)\) polynomial of degree at most \(q\) with polynomial \(\theta\), and \(\|T(z)\|_{\mathbb R/\mathbb Z}\le A(S/Z)^e=\epsilon\), interpolate the nearest integers at \(q+1\) well-spaced nodes. The interpolant \(R\) differs by \(O_q(\epsilon)\) throughout. Its denominators divide a fixed \(D_H\). At \(-t_0/m\), derivatives of orders below \(e\) have size \(O_q(\epsilon(1+2S)^q)\), yet a nonzero one has size at least \(1/(D_Hm^q)\). As \(m\le S\) these bounds separate. Thus \(R=t_z^e M\) exactly. All sampled values of \(R\) are integral by the same denominator separation. Division introduces only primes of \(mD_H\), so coprimality forces \(M(z)\) integral there and \(|M-\theta|\ll_q A/Z^e\).

Freeze the slow error on smaller boxes, split the integral polynomial into fixed residues and descend to the character kernel. The stride permutes those residues. Taking a piece by convex averaging keeps a fixed fraction of the discrepancy.

## Limits

No rate for the exceptional fraction. Thresholds can depend on \(H\). Dropping joint polynomial dependence fails on the circle with phase \(x/t\) and fixed test \(F(u)=e^{2\pi iu}\). Multiples of \(t\) give one while complete periods average to zero.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Neither a fixed nilpotent orbit nor superpolynomially separated physical and sampling scales is supplied by Wilson blocking.
- Infinite monochromatic sums and products (2026-12-28) — ARGUED, open. Test whether the exceptional sets can be made summable along a nested sequence with compatible models. Fixed complexity at each isolated stage gives no such compatibility.
