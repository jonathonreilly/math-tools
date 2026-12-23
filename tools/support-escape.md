---
name: Random cylinder growth via a Hamming kernel
does: Bound the enlargement of a real polynomial support under random coordinate release independently of dimension.
use_when: A rare event has short minimal flip witnesses and a low-degree real support representation.
kind: concentration
field: Analysis of Boolean functions
status: proved
checked: Codex verified the overlap second moment, projection dimension bound and optimization.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000209-or-probabilistic-degree-real/or-probabilistic-degree-real.pdf (p. 3, Lemma 2.1 and pp. 8–10, Lemmas 4.1–4.3)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(B=\{x:Q(x)\ne0\}\) on the uniform binary cube with \(Q\) real of degree at most \(k\). Release each coordinate independently with probability at most \(\eta\in[0,1]\). Write \(B_R\) for the points agreeing off the released set \(R\) with some point of \(B\). Then for \(0<\rho<1\),
\[
 \mathbb E\mu(B_R)\le
 \left[\frac{1+\rho}{1-\rho}\big(1+\eta(\rho^{-2}-1)\big)\right]^k\mu(B).
\]
Taking \(\rho=\tanh(\eta^{1/3})\) for \(\eta>0\) gives \(e^{3k\eta^{1/3}}\mu(B)\). At zero there is equality.

## Why it works

**CHECKED.** Realize \(\rho^{d_H(x,y)}\) as the Gram kernel of unit vectors \(v_x(S)=\sqrt{w_S}\chi_S(x)\), with Walsh signs, \(t=(1-\rho)/(1+\rho)\), \(w_S=t^{|S|}/(1+t)^n\). Project onto the span of \(v_y\) for \(y\in B\) by \(\Pi\). The compressed trace on levels through \(j\) is at most the dimension of degree-\(j\) functions restricted to \(B\). Multiplication by \(Q\) identifies this dimension with a subspace supported on \(B\) of degree at most \(j+k\). Its projection diagonal there is at most \(2^{-n}\sum_{i\le j+k}\binom ni\). Geometric summation gives \(\mathbb E_x\|\Pi v_x\|^2\le t^{-k}\mu(B)\).

On successful release choose a minimal flip witness \(S\subseteq R\). Its size is at most \(k\), since the restricted polynomial is supported on one vertex of that face. Average \(\rho^{-|S|}v_{x\oplus S}\) on success, using zero on failure. Its inner product with \(v_x\) is the success probability \(\sigma\). In the squared norm only \(\rho^{-2|S\cap S'|}\) remains. Enlarge the second witness to the independent second release, obtaining at most \(\sigma(1+\eta(\rho^{-2}-1))^k\). Cauchy–Schwarz proves the bound. The optimization uses \(\sinh s\ge s\).

## Limits

Exact zeros matter. Parity over characteristic two has degree one but its support grows to nearly the whole cube at any fixed positive release rate. I did not check all the multiscale degree bookkeeping in §5.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, untested.** Seek a low-degree real witness for a bad block on independent auxiliary signs. Kill the proposal if badness is an inequality with no low-degree support representation, or if \(k\eta^{1/3}\) diverges. The result does not apply to dependent Wilson signs.
- **Polynomial threshold sensitivity (2026-12-22), ARGUED, open direction.** Test whether a narrow sign-changing layer can be represented with comparable degree. The support argument alone cannot see a crossing away from exact zeros.
