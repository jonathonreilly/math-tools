---
name: Separating pole motion from residue error in a two-sided projection
does: Identifies the linear error in a transfer function whose compressed state matrix is quadratically accurate.
use_when: Both invariant subspaces are approximated and a small eigenvalue error is being used to infer small observable error.
kind: comparison
field: Linear systems and model reduction
status: proved
checked: CHECKED by Codex the graph expansion and the unchanged-pole example by direct multiplication.
source: https://arxiv.org/pdf/2612.41024v1 §III Thm. 1 and Prop. 3, (5)–(10), pp. 2–4
found: 2026-12-26
---

## Statement

**PROVED.** In invariant coordinates take real finite matrices $A=\operatorname{diag}(A_1,A_2)$ with blocks of sizes $r,n-r$, $0<r<n$, $B=(B_1^t,B_2^t)^t$, $C=[C_1,C_2]$. Approximate the first right and left spaces by $U=[I;X]$, $V=[I;L]$ (vertical stacking), with $\eta=\max(\|X\|_2,\|L\|_2)<1$. Put $H=I+L^t X$, $M=H^{-1}V^t$, $A_r=MAU$, $R_i=(sI-A_i)^{-1}$. Then
$$A_r-A_1=H^{-1}L^t(A_2X-XA_1),$$
$$CU(sI-A_r)^{-1}MB-C_1R_1B_1=C_1R_1L^tB_2+C_2XR_1B_1+O(\eta^2)$$
uniformly on each fixed compact set disjoint from $\sigma(A_1)$ as $\eta\to0$. On a fixed circle centered at a semisimple $\lambda$ enclosing only that eigenvalue of $A_1$ and no spectrum of $A_2$ (no poles on the circle), the normalized contour integral of this difference weighted by $s-\lambda$ is $O(\eta^2)$. Its unweighted integral can be linear.

## Why it works

**CHECKED.** Subtract $HA_1$ from $V^tAU$ and use $\|H^{-1}\|\le(1-\eta^2)^{-1}$. If $J=\sup\|R_1\|$ and $J\|A_r-A_1\|\le1/2$, the resolvent change is at most $2J^2\|A_r-A_1\|$. Expanding $(C_1+C_2 X)$ and $H^{-1}(B_1+L^tB_2)$ leaves the two linear terms. Multiplication by $s-\lambda$ removes their simple poles.

## Limits

**CHECKED.** For $A=\operatorname{diag}(1,-1)$, $B=C^t=(1,1)^t$, $X=0$, $L=\ell$, the compressed pole stays at one while its residue becomes $1+\ell$. Even zero right residual can miss an unstable error pole. A weighted moment can also cancel across split poles. Conditioning and separation enter $J$. I did not test convergence of the Oja flow.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Open as a diagnostic for projected transfer operators. Test whether proposed retained loop spaces control both omitted spectral weight and angle uniformly as the cutoff is removed. A decoupled slow mode orthogonal to the probes kills any inference from the reduced poles alone. Identifying the full spectral splitting already needs extra information.
