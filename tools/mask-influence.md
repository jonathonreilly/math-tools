---
name: Choosing an output mask by influence balance
does: Bounds the image of a monotone deletion map on an increasing domain and identifies all equality cases.
use_when: Outputs can retain a coordinate only when that input is present, with dependent monotone retention rules.
kind: counting
field: Extremal combinatorics
status: proved
checked: Codex checked the two density inequalities, influence directions and the strict bound for longer cycles.
source: https://doi.org/10.5281/zenodo.25646309 §§2–4, pp. 2–3, Theorem 1
found: 2026-12-27
---

## Statement

**PROVED** Let \(I\) be finite, \(X\) uniform on \(2^I\), \(F:2^I\to2^I\) inclusion-preserving with \(F(x)\subseteq x\). For increasing \(U\subseteq2^I\) of density \(\delta\),
\[
|F(U)|\ge\delta\,2^{2\mathbb E|F(X)|}.
\]
For nonempty \(U\), equality holds precisely for disjoint copied coordinates, discarded coordinates, and pairs whose two outputs equal their input conjunction, with \(U\) depending only on copied coordinates.

## Why it works

**CHECKED** Write \(F_i=x_i m_i(x_{-i})\). Put \(p_i=\mathbb E m_i\), \(e_i=\sum_{j\ne i}\operatorname{Inf}_j m_i\), \(d_i=\sum_{j\ne i}\operatorname{Inf}_i m_j\), with influence the probability of a change on flipping the bit. Choose \(d_i\ge e_i\) by equality of totals. Fourier expansion gives \(e_i\ge4p_i(1-p_i)\), equality at mean \(1/2\) only for a single bit. With \(D=\sum p_i\), deleting coordinate \(i\) gives section exponents \(D_1-D_0=d_i,\ D=p_i+(D_0+D_1)/2\) and densities \(\delta_1\ge\delta_0\).

If \(p=p_i\le1/2\), \(D_1\ge D\), so induction on the upper section suffices. Otherwise take the entire lower section and the part of the upper section with \(m_i=1\). Their output bits differ. Positive association gives the latter density at least \(p\delta_1\). Since \(d_i\ge2(1-p)\ge-\log_2 p\),
\[
\delta_0 2^{D_0}+\delta_1 p2^{D_1}\ge\delta(2^{D_0}+p2^{D_1})\ge\delta 2^D
\]
by AM–GM and \(2\sqrt p\ge2^p\).

**CHECKED** Equality forces every selectable coordinate to have \(p_i\in\{0,1/2,1\}\) and \(d_i=e_i\). Equality of totals makes every coordinate selectable. Noncopy sections coincide, and the nonconstant masks form permutation cycles. Odd cycles are strict by integrality. In an even cycle of length at least four, alternating fixed ones give \(2^{k/2}\) outputs in repeated pairs, while two adjacent ones alone give an extra singleton. Pairs attain the bound.

## Limits

**CHECKED** The expectation uses the full uniform cube. A decreasing domain can throw away the large image. On three bits retain all bits if the first is present and discard everything otherwise. On the lower first-bit section the image has size one but \(\delta 2^D=2\). Even the identity restricted to a singleton has equality, so the density factor matters.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. There is no supplied monotone deletion rule on independent input bits encoding Wilson links.
