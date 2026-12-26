---
name: Clipping trace-preserving shifts around a mean-one quadratic form
does: Get a sharp leading spectral threshold from a one-row exponential moment bound.
use_when: Matrix rows are independent but coordinates inside a row need not be independent.
kind: concentration
field: Random matrix theory
status: proved
checked: CHECKED the rank-one comparisons and clipped mean argument by hand. Used cited moment bounds. Did not replay the external Lean project or check its optimized constants.
source: https://arxiv.org/pdf/2612.40048 Lemma 2.1 p. 4 and §§3.1–3.5 pp. 6–10
found: 2026-12-26
---

## Statement

PROVED. Let $a\in\mathbb R^n$ be centered and isotropic, $\mathbb E aa^T=I$, and $\mathbb E e^{t v^Ta}\le e^{K^2 t^2/2}$ for all unit $v$, real $t$, $K\ge1$. Put $L=\log(eK)$. There is an absolute $C>0$ such that for deterministic $R\succ0$ with $\mathrm{tr}R+CL\|R\|_F\le\epsilon$, the unique nonnegative shifts determined by
$$R^{-1}\mp aa^T\pm\Delta_\pm I\succ0,\quad
\mathrm{tr}(R^{-1}\mp aa^T\pm\Delta_\pm I)^{-1}=\mathrm{tr}R$$
satisfy, with matched signs and $0\le\lambda\le1/(CK^2L)$,
$$\log\mathbb E\exp\big(\pm\lambda[(1\mp K^2\epsilon)\Delta_\pm-1]\big)
\le CK^2L\lambda^2.$$
With $m\ge n$ independent such rows, Theorem 1.1 bounds each singular-value tail beyond $\sqrt m\pm(K\sqrt n+C_1 KL+C_2 K\sqrt L\,t)$ by $e^{-t^2/2}$ for $t\ge0$, for absolute $C_1,C_2$.

## Why it works

CHECKED. Write $F=\|R\|_F$, $U=a^TR^2a/F^2$, $R_s=(R^{-1}+sI)^{-1}$, $V_s=a^T(R_s+R_s^2/F)a$. Isotropy gives $\mathbb E U=1$. Then
$$(1-V_s)\Delta_+\le U\le(1+V_0)\Delta_-,\qquad0\le s\le\Delta_+.$$
For the upper shift set $s=\Delta_+$ first. Sherman–Morrison gives $s(1-a^TR_s a)\mathrm{tr}(RR_s)=a^TR_s^2a$. Use $\mathrm{tr}(RR_s)\ge F^2/(1+sF)$, then monotonicity of $V_s$. For the lower shift the rank-one update loses trace $F^2 U/(1+a^TRa)$ and restoration adds at most $\Delta_- F^2/(1-\Delta_-F)$ if $\Delta_- F<1$. Otherwise the lower comparison is immediate.

Set $b=K^2\epsilon$ and
$$X_-=(1+b)\min(\Delta_-,U/(1+b/2)),\qquad
X_+=(1-b)\max(\Delta_+,U/(1-b/2))$$
with $X_+=0$ for $b\ge1$. CITED quadratic-form MGF in Lemma 3.2 gives the paper's (3.6) with $q_s=1/F+s/2$, controlling $\mathbb E\exp(q_s(V_s-b)/(6K^2))\le\exp((3-CL)/6)$. At $s=t/(1-b)$ the upper comparison shows $X_+>t,\ U\le t/2$ forces $q_s(V_s-b)\ge t/4$. Together with $X_-\le2U$ this gives subexponential norms $O(K^2)$.

CHECKED. For $\eta=1/(12K^2F)$, Cauchy–Schwarz and (3.6) give $\mathbb E X_\pm e^{\eta(V_0-b)}\le1$ for large $C$. The comparisons and $e^x\ge1+x$ give
$$\pm\eta(1\mp b)(X_\pm-U)\le X_\pm(e^{\eta(V_0-b)}-1)$$
on the active branches. On the clipped branches the left side is $-\eta b X_\pm/2\le-X_\pm$. Taking expectations gives $\mathbb E X_+\le1\le\mathbb E X_-$ since $\eta(1+b)>1$. CITED centered subexponential MGF, Lemma 3.1, now gives the claim. Use the [slack bound](reciprocal-slack.md) after each row.

## Limits

For the upper branch take $b<1$ for nontrivial use. A random $R$ needs the stated hypotheses conditionally given the past. A generic tail convention for $K$ can change the leading constant.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A conditional link innovation might supply a centered row, but controlling all conditional directional MGFs after whitening and producing the required rank-one update are both missing. Check the smallest conditional covariance first. This argument by itself does not distinguish a photon.
- Random matrix edge universality (2026-12-26). ARGUED. Tests rough edge location for dependent coordinates, without fluctuation-scale universality.
