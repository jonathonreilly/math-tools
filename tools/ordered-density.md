---
name: Ordered density comparison for matrix fields
does: A positive block and opposite frequency supports bound a similarity factor by two in all matrix sizes.
use_when: Both left and right multiplier identities survive a projection but direct operator norm estimates lose dimension.
kind: bound
field: Operator theory
status: proved
checked: Codex checked the adjoints, zero frequency accounting and signed trace identity. The analytic construction of the fields was not audited.
source: https://github.com/openai/math/blob/main/preprints/The-complete-Crouzeix-theorem-September-23-2026/build/main.tex local projection proposition and ordered density comparison lemma via https://arxiv.org/html/2610.17090v1 §9.4.6
found: 2026-12-22
---

## Statement

**PROVED** in the source under analytic hypotheses. **CHECKED** abstract version. In $L^2(\mathbb T,M_k)$ with normalized measure and Hilbert–Schmidt norm let $C$ be bounded, $D=C^\dagger$ its Hilbert adjoint and $\bar D u=(D(u^*))^*$. Suppose $Du$ has nonnegative frequencies, $(Du)_0=u_0$ and $\|Du\|_2^2+\|u_0\|_{HS}^2\le2\|u\|_2^2$ for all $u$. Let $F$ be a measurable contraction field with
$C(F\,Cu)=F\,Cu,\ C((Cu)F)=(Cu)F$.
Assume $p=F^*r$ and $q=rF^*$ are Hermitian, $r\in L^2$, $r_0=0$, $\operatorname{tr}p_0>0$. Set
\[
 P=(D+\bar D)p,\quad Q=(D+\bar D)q,\quad
 R=\kappa Dr+\kappa^{-1}\bar D r,\qquad\kappa>0 .
\]
If $\Delta=\left(\begin{smallmatrix}P&R^*\\ R&Q\end{smallmatrix}\right)$ is positive semidefinite almost everywhere, then $\kappa\le2$.

## Why it works

Adjoint the two multiplier identities separately. With $g=Dr$ one gets $Dp=D(F^*g)$ and $Dq=D(gF^*)$. Mean preservation and the trace assumption imply $g\ne0$. For $U=Dp,Dq$, Parseval gives $\|U+U^*\|_2^2=2(\|U\|_2^2+\|U_0\|_{HS}^2)$ since the constant is Hermitian. Thus $\|P\|_2,\|Q\|_2\le2\|g\|_2$. The two terms of $R$ have disjoint frequencies, so $\|R\|_2\ge\kappa\|g\|_2$. For $J=\operatorname{diag}(I,-I)$, $\operatorname{tr}(\Delta J\Delta J)\ge0$ by positivity of both $\Delta,J\Delta J$. Integration gives $2\|R\|_2^2\le\|P\|_2^2+\|Q\|_2^2$, as required.

## Limits

Zero trace of the mean of $r$ does not remove its matrix constant. An example of the weighted hypothesis is $Du=u_0+u_++Bu_-$ with $B$ a contraction from negative to strictly positive frequencies, by the two-term squared norm bound. One must still check the two multiplier identities. Positivity must hold in the original representation.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** Try splitting reflected boundary fields into two orthogonal time-frequency parts before taking norms. Check the full matrix mean of the cross field and whether multiplication on both sides closes the projected space. A surviving singlet or the failure of either identity stops this comparison. The constant two alone gives no strict decay.
