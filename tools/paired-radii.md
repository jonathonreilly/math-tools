---
name: A common logarithmic barrier at a mixed Serrin threshold
does: Gains one logarithm on every critical radial operator while keeping noncritical operators lower order.
use_when: Several local or fractional diffusions tie at the slowest fundamental exponent.
kind: bound
field: Nonlinear PDE
status: proved
checked: Codex checked the near-diagonal cancellation for both ranges of p and the final comparison of powers
source: https://arxiv.org/pdf/2612.36929v1 §§2–4, Lemmas 3.1 and 3.3, Proposition 3.6, pp. 8–14
found: 2026-12-28
---

## Statement

PROVED. For finitely many pairs \(0<s_i\le1,\ 1<p_i<\infty,\ s_i p_i<N,\ N\ge2\), put \(\kappa_i=(N-s_i p_i)/(p_i-1),\ \kappa=\max\kappa_i,\ d_i=(\kappa-\kappa_i)(p_i-1)\). Let \(A_{1,p}u=-\mathrm{div}(|\nabla u|^{p-2}\nabla u)\), and for \(s<1\) let \(A_{s,p}u(x)=2\,\mathrm{PV}\int J_p(u(x)-u(y))|x-y|^{-N-sp}dy\), \(J_p(z)=|z|^{p-2}z\).
Take \(0<\alpha\le\min(1,\min_{d_i=0}1/(p_i-1))\). With \(R=|x|\), set \(w=e^{-\kappa}\) for \(R\le e\), \(w=R^{-\kappa}(\log R)^\alpha\) outside. For all sufficiently large \(R\),
\[
 A_{s_i,p_i}w(x)\le C_i R^{-N-d_i}(\log R)^{\alpha(p_i-1)-1_{\{d_i=0\}}}.
\]
The threshold radius is common.

## Why it works

CHECKED. In the critical fractional case pair the radii \(Re^{\pm h}\). For \(L=\log R,\ 0<h\le L/2,\ b=1-e^{-\kappa h}\), the terms entering \(J_p\) after scaling are \(P=L^\alpha-e^{-\kappa h}(L+h)^\alpha\) and \(M=(L-h)^\alpha-e^{-\kappa h}L^\alpha\). Both are comparable to \(L^\alpha b\) since \((1-h/L)^\alpha\ge e^{-\kappa h/2}\) for large \(L\). Concavity and the second difference give \(0\le P-M\lesssim L^{\alpha-1}hb\), using \(h/L\lesssim b\). Hence the difference after \(J_p\) costs \(L^{\alpha(p-1)-1}hb^{p-1}\), integrable against the angular kernel near zero since \(p-1-sp>-1\). The far upper tail gains \(R^{-sp/2}\) by nonnegativity. For local terms differentiate the radial flux. Noncritical terms can spend the extra power \(R^{-d_i}\).

PROVED application. First compare with the capped \(R^{-\kappa}(1+R^{-\epsilon})\), \(0<\epsilon<\min s_i p_i\). A positive power lower bound makes the reaction \(u^{N/\kappa}\) at least a constant times \(R^{-N}\). Scale \(w\) down to fit that source and the interior data. In the contact inequality the negative powers of the minimum now give \(O(R^{-d_i}(\log R)^{-\alpha(N/\kappa-p_i+1)})\), which tends to zero even at a tie. Nonnegative powers need only boundedness of the minimum.

## Limits

Needs a positive comparison principle, exterior matching on the whole complement, and a radial kernel. I did not reprove the weak contact principle or principal-value reduction. Constants are not uniform as the exponents degenerate.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. A positive scalar inequality with this radial inversion has not been derived for the Wilson defect. Logarithmic running alone supplies neither comparison nor group sensitivity.
