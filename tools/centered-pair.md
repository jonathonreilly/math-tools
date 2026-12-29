---
name: Maximal correlation from a centered quadratic tensor
does: Bound all two-site correlations of a bilinear tilt from linear and quadratic one-site covariance norms.
use_when: A crude exponential remainder misses a contraction threshold and shifted reference laws are available.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: Codex checked the tensor recursion, variance normalization and projection inequality by hand. Vertex computation not replayed.
source: https://doi.org/10.5281/zenodo.25653854 (§§3.1–4.1, pp. 5–7, Prop. 3.2 and Lemma 4.1)
found: 2026-12-26
---

## Statement

PROVED in the SU(3) application. CHECKED abstract form. Let independent centered vectors \(X,Y\) in a finite-dimensional real Euclidean space have norms at most \(R>0\), second moments \(\mathbb E|X|^2,\mathbb E|Y|^2\le M\), and covariance operator norms at most \(b\). Assume the covariance operators of \(X^{\otimes2},Y^{\otimes2}\) on Hilbert–Schmidt tensors have norms at most \(d\). Tilt the product law by \(K=\exp(s\langle X,Y\rangle)\), \(|s|\le t\), normalizing to probability. Set \(v=tR^2,\ u=b(e^v-1-v)/R^2\), \(A_1=\sqrt b,\ A_2=\sqrt d\) and
\[
 A_k=R^{k-2}\sqrt d+\sqrt{Mb}\,A_{k-2}\quad(k\ge3).
\]
For integer \(N\ge2,\ v<N+2\), the supremum of absolute correlations of nonconstant square-integrable functions on opposite sites satisfies
\[
 \rho\le u^2/4+\sum_{k=1}^N t^k A_k^2/k!+
 \frac{v^{N+1}}{(N+1)!(1-v/(N+2))}.
\]

## Why it works

CHECKED. Standardize each test in its untilted marginal. Both integrated kernels lie in \([1,1+u]\) by Jensen, zero linear mean and the bounded exponential series. Thus tilted variances are at least \(1/\mathbb E K\) by minimizing over constant centers. Subtraction of the two means costs at most \(u^2/4\) by the interval variance bound. At order \(k\) independence pairs \(\mathbb E fX^{\otimes k}\) with its opposite. Subtract the mean tensor \(\Sigma\) from the last two factors. For each prefix index \(I\) test against a unit quadratic tensor and bound the square by \(d\,\mathbb E f^2 X_I^2\). Summing gives \(dR^{2k-4}\). The removed tensor costs \(\|\Sigma\|_{HS}A_{k-2}\le\sqrt{Mb}A_{k-2}\).

PROVED setup. For an interaction \(A\cdot x+B\cdot y+s x\cdot y\) absorb means into one-site fields \(H=A+s m_J,\ J=B+s m_H\), with \(m\) the tilted mean. A closed convex invariant field domain and \(tb<1\) give a fixed point by contraction since the mean derivative is the covariance.

## Limits

CITED. The source uses \(M=3,R=2.31,b=.245,d=.145,t=4/15,N=17\). Its vertex enclosures and the resulting numerical margin were not replayed. The bounds concern the conditional pair uniformly over exteriors when used for propagation.

## Tried on

- Yang–Mills (2026-12-26). CHECKED. For two conditional expectation projections \(P,Q\) after centering on a fixed exterior, \(S=PQP|_{\mathrm{ran}P}\le\rho^2 I\). Thus \(S-S^2\le\rho^2(I-S)\), giving \(\|(1-Q)Pf\|\le\|(1-Q)f\|+\rho\|(1-P)f\|\) by orthogonally splitting \(f\). ARGUED. Try on blocked SU(2) pairs only if interactions have the required form and weighted neighbor sums stay below one. On a bare weak-coupling pair with zero external fields the tilt concentrates on equal spins, forcing correlation toward one. Failed as a uniform bare-link route.
