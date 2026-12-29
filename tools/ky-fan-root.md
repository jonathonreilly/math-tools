---
name: Singular-value control of a square-root intertwiner
does: Pass from a defect in trace norm to a squared Hilbert–Schmidt defect with control of every partial singular sum.
use_when: The bounded intertwiner need not have a small Schatten norm and the operators may have kernels.
kind: comparison
field: Matrix analysis
status: proved
checked: Codex checked the block spectra, the quarter-period integration and Abel summation.
source: https://hexagonmath.org/2612.06703v1 §4 Bernstein lemma and §5 matrix proposition
found: 2026-12-26
---

## Statement

PROVED. For positive complex $n\times n$ matrices $A,B$ and $\|X\|_{\rm op}\le1$, with singular values in decreasing order,
$$\sum_{j=1}^m s_j(\sqrt A X-X\sqrt B)^2\le\sum_{j=1}^m s_j(AX-XB),\qquad1\le m\le n.$$

## Why it works

Set $C=\operatorname{diag}(\sqrt A,\sqrt B)$ and $Y$ self-adjoint with upper block $X$, lower block $X^*$ and diagonal zero. Write $D=i[Y,C]$, $Z=i[Y,C^2]=DC+CD$. The spectra are paired signed singular values. With $P_k$ projecting onto the top $k\le n$ eigenvectors of $D$, let $F(t)=\operatorname{Tr}(P_k e^{itY}Ce^{-itY})$. CHECKED. $F\ge0$, $F'$ has type at most two and $|F'(t)|\le F'(0)=\sum_{j\le k}\lambda_j(D)$ by Ky Fan. The Bernstein inequality in §4 gives $F'(t)\ge F'(0)\cos(2t)$ on $[-\pi/4,0]$, hence $2F(0)\ge F'(0)$. Sum this with coefficients $\lambda_k-\lambda_{k+1}$ for $k<m$ and $\lambda_m$ at the end. Then $\operatorname{Tr}(P_mZ)=2\operatorname{Tr}(CDP_m)\ge\sum_{j\le m}\lambda_j^2$. Apply Ky Fan to $Z$.

## Limits

The derivative comparison uses the strengthened real Bernstein inequality, not the elementary derivative norm bound. No check of the general noncommutative $L^p$ extension. The right side includes a trace cost at $m=n$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. For a finite transfer truncation compare a full density with a lifted approximation in trace norm before passing to amplitudes. Test the complement first. If its trace stays appreciable as the mesh shrinks, even perfect agreement on the retained block fails. No cutoff-uniform truncation is established.
