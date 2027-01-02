---
name: Finite witnesses for zeros after conditioning
does: Forces arbitrarily many different zero sites against a fixed finite list of active Fourier tests.
use_when: Orthogonality factors over sites but restricting to a row cylinder can remove the zeros.
kind: rigidity
field: Harmonic analysis
status: proved
checked: Codex checked ideal evaluation, cylinder mass loss and the final projected Parseval estimate
source: https://arxiv.org/pdf/2612.36826v1 §3.2, Lemmas 3.5–3.6, pp. 12–13
found: 2026-12-28
---

## Statement

PROVED. Take a finite set \(D\subset\mathbb R^2\) of \(m\ge2\) digits, uniform independent digits \(d_j\) for \(j\ge1\), a real expanding matrix \(A\) (eigenvalue moduli above 1), and an orthonormal basis \(x_\lambda=\prod_j e^{2\pi i\langle\lambda,A^{-j}d_j\rangle}\) of the product \(L^2\), \(\lambda\in\Lambda\). A zero at \(j\) between \(\xi,\gamma\) means the mean of the single-site factor of \(x_{\xi-\gamma}\) is zero. For each \(K\ge2\) a finite \(B\subset\Lambda\) exists such that no \(\xi\in\mathbb R^2\) has zeros against all of \(B\) on fewer than \(K\) sites.

Partition each site's digits into rows, nontrivially at infinitely many sites. For fixed unit \(f\), sample the row prefix \(\omega\) of length \(N\) and \(\lambda\) jointly with mass \(|\langle P_\omega f,x_\lambda\rangle|^2\), where \(P_\omega\) multiplies by its cylinder indicator. A possibly different finite \(B\) works for every sufficiently large \(N\) with probability at least \(1/2\). Covering all \(\gamma\in B\setminus\{\lambda\}\) with \(\langle P_\omega x_\gamma,x_\lambda\rangle\ne0\) by zeros against \(\lambda\) requires at least \(K\) prefix sites. Each such anchor has a prefix zero and nonzero prescribed row sums.

## Why it works

Set \(q=K-1\). For each anchor form the holomorphic product over \(r\le q\) of \(\sum_{d\in D}z_{rd}\exp(-2\pi i\langle\gamma,T_rd\rangle)\). The germ ring along a closed polydisc containing all inverse powers and unit phases is Noetherian (CITED, Frisch). A finite generating subfamily suffices. Substitute actual inverse powers and phases for \(\xi\), repeating positions to pad the list. Vanishing propagates through the ideal. A cover of the basis would leave the unit product using \(\xi\) only on the distinct selected sites orthogonal to the entire basis.

For conditioning, exhaust the basis by finite lists. If the assertion fails, pass to bad events of mass at least \(1/4\) with \(\lambda\) outside each list. This is possible since each fixed frequency costs at most the largest cylinder probability, tending to zero. Choose a finite simultaneously active sublist with positive limsup bad mass and maximal ideal. Any anchor outside the ideal is active there with probability tending to zero. CHECKED that \(\lambda\) itself lies outside, since its substituted product is \(m^q\). Project \(f\) to the closed span of all cylinder cuts of outside anchors and approximate by a finite sum within \(\delta\). Excluding activation of its finitely many anchors costs \(o(1)\). The sum now pairs to zero on the event, while \(P_\omega x_\lambda\) lies in the span. Parseval bounds remaining mass by \(\delta^2\), a contradiction.

## Limits

Nonzero conditional inner product forces a nonzero tail inner product, hence the zeros are in the prefix. The proof gives no bound on list size. I did not reprove Frisch's theorem. Completeness on the full product space is essential.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. Interacting Wilson densities do not supply this product Fourier basis of phases on independent finite digits. Finite generation alone has no quantitative tail estimate.
