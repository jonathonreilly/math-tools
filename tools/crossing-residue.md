---
name: Cyclic insertion by crossing residues
does: Evaluate a signed sum of iterated integrals by cutting a path at transverse coincidences with an affine image.
use_when: Insertion positions and cyclic rotations can be summed before integrating.
kind: algebraic
field: Iterated integrals
status: proved
checked: Codex checked the wedge identity, crossing orientation and a straight segment case. General endpoint limit not independently verified.
source: https://arxiv.org/pdf/2612.37419v1 Definitions 1.1, 1.5–1.7, Theorem 1.8 and §§2.1–2.2, PDF pp. 1–2 and 7–12
found: 2026-12-29
---

## Statement

PROVED · Let \(g\) be a complex affine map of finite order \(N\) preserving \(\Sigma\subset\mathbb C\) setwise. For \(p,q\in\Sigma\), let \(\gamma:[0,1]\to\mathbb C\) be continuous piecewise \(C^1\) on finitely many closed pieces, from \(p\) to \(g(q)\), with nonzero one-sided endpoint velocities, interior missing \(\Sigma\) and, for \(g\ne1\), whole path missing its fixed point. Require finitely many solutions \(0<s<t<1\) to \(g\gamma(s)=\gamma(t)\), all at smooth points with \(\epsilon_{st}=\operatorname{sign}\det_{\mathbb R}((g\gamma)'(s),\gamma'(t))\ne0\).

Use letters \(e_a\) for \(a\in\Sigma\). For a full word \(A=e_pWe_q\), the outer letters mark endpoints. Integrate its inner letters in increasing parameter order, each \(e_a\) contributing \(dz/(z-a)\), to obtain \(I(A)\). Empty interior gives 1. Require \(W\) neither starting at \(p\) nor ending at \(q\), with empty \(W\) allowed only if \(p\ne q\). Let \(B=e_{b_1}\cdots e_{b_m}\), \(m\ge1\), extend \(b_{i+m}=g(b_i)\), put \(B_r=e_{b_{r+1}}\cdots e_{b_{r+m}}\) and let \(g_*\) act letterwise. Form
\[
S=\sum_{r=0}^{Nm-1}\left[
\sum_{A=Ue_aV} Ue_a B_r\,g_*(e_aV)
-\sum_{A=UV,\ U,V\ne\emptyset}U e_{b_r} B_r\,g_*V\right].
\]
Cancel identical terms before integrating. Then
\[
 I_\gamma(S)=2\pi i\sum_{s,t}\epsilon_{st} I_{\gamma_{[0,s]}*(g^{-1}\gamma_{[t,1]})}(A)
 \sum_{r=0}^{Nm-1}\int_{\gamma_{[s,t]}} B_r
 +\mathbf1_{g=1}m\zeta(m+1)I_\gamma(A)
 \big((-1)^m\mathbf1_{B=e_q^m}-\mathbf1_{B=e_p^m}\big).
\]
The integral on a cut arc uses **all** letters of \(B_r\), including repeated rotations.

## Why it works

PROVED · On the parameter triangle take \(J=\sum_{W=UV}(\int_{[0,s]}U)(\int_{[t,1]}g_*V)\), \(K=\sum_r\int_{[s,t]}B_r\). Apply Stokes to \(JK\,d\log(y-gx)\), \(x=\gamma(s),y=\gamma(t)\), with crossings excised. Differentiating the two factors creates letter and gap insertions. The triangle edges supply endpoint letters. CHECKED · For \(g(x)=\lambda x+\beta\), the wedge of \(d\log((x-a)/(y-g(a)))\) with \(d\log(y-g(x))\) is \(dx\wedge dy/((x-a)(y-g(a)))\). The negative determinant from differentiating the first variable cancels clockwise hole orientation. Concatenation gives the complementary integral.

## Limits

PROVED · Endpoint truncation leaves the pure powers displayed above. CHECKED · On the straight interval from 0 to 1 with \(A=e_0e_1,B=e_0\), cancellation leaves \(e_0e_1e_0e_1\), integral \(-\zeta(2)\). Tangencies and coinciding arcs require additional analysis.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — Tested conceptually on loop equations. The residue needs two real coordinates and the cyclic sum uses scalar one-forms. A generic pair of four-dimensional arcs has no forced crossings, and noncommuting insertions cannot be factored this way. Outcome failed for direct transfer.
- ARGUED · Multiple zeta dimension conjecture (2026-12-29) — compare the span of insertion relations with known relations weight by weight. Counting generators alone cannot prove independence of periods.
