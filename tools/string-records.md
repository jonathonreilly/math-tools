---
name: Programming spectral comparisons by a Neumann ground state
does: Prescribe every forward comparison sign of the normalized Dirichlet spectrum of a nearly uniform string.
use_when: Perturbative control of finitely many modes must respect both a shape constraint and an infinite tail.
kind: construction
field: Inverse spectral theory
status: proved
checked: Codex checked the inverse change of variable, sideband sum and uniform tail comparison by hand.
source: https://doi.org/10.5281/zenodo.25653990 (Thm. 1 and §§2.1, 5–5.3, pp. 3–4 and 8–11)
found: 2026-12-26
---

## Statement

PROVED. For any finite \(D\subset\{2,3,\ldots\}\), any nonnegative integer \(k\) and tolerance \(\tau>0\), there exists a positive analytic density \(\rho\) on \([0,1]\), symmetric about \(1/2\), strictly decreasing on the left half and within \(\tau\) of 1 in \(C^k\). Its increasing Dirichlet eigenvalues for \(-u''=\lambda\rho u\) satisfy for every \(n>j\ge1\)
\[
 \lambda_n/n^2>\lambda_j/j^2\quad(j\in D),\qquad
 \lambda_n/n^2<\lambda_j/j^2\quad(j\notin D).
\]

## Why it works

PROVED. Take \(M\ge2\) covering \(D\), \(a_1=-1,\ a_j=\pm\delta j^2(M+1-j)\) through \(M\), positive on \(D\) and negative otherwise for \(j\ge2\). Put \(V=\sum a_j\cos(2\pi jt)\). Choose \(\delta\) small, then \(\epsilon>0\) smaller. Take the positive Neumann ground state \(w\) of \(-\partial_t^2+\epsilon V\), normalized to integral one, eigenvalue \(\nu\). Put \(L=1/\int w^{-2}\), \(x(t)=L\int_0^t w^{-2}\), \(\rho(x(t))=w^4\). The first harmonic dominates \(w'=\epsilon\int_0^t V+O_{C^1}(\epsilon^2)\) using \(\sum_{j>1}|a_j|<1/2\) and vanishing at both half-interval endpoints.

CHECKED. Substituting \(wu(x(t))\) gives \(L^2\lambda_j=\eta_j-\nu\), with \(\eta_j\) the Dirichlet levels for the same potential. The first-order normalized shifts are \(-\epsilon a_j/(2j^2)\). For \(j>M\),
\[
 L^2\lambda_j/j^2-\pi^2=(-\nu+\epsilon^2 b_j)/j^2+O(\epsilon^3/j^4),\qquad
 -\nu\sim\epsilon^2\sum_{\ell=1}^M a_\ell^2/(8\pi^2\ell^2).
\]
The complementary resolvent has norm \(O(1/j)\), so replacing it by the free one in the second-order term costs \(O(\epsilon/j^2)\) there. For \(j>2M\), pairing \(j\pm2\ell\) gives \(b_j=\sum a_\ell^2/[8\pi^2(j^2-\ell^2)]\), positive decreasing. At \(\delta=0\) this holds for every \(j>M\), hence the finitely many transition inequalities persist. The common shift alone loses order \(\epsilon^2/j^3\) per step, beating the errors.

## Limits

ARGUED. The parameter choices depend on \(M\). The first index cannot be prescribed this way. The source's singular continuous construction is separate and was not checked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct transfer. The tail uses increasing simple free gaps, which degeneracy in transfer spectra already defeats.
