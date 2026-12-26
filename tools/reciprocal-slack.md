---
name: Charging resolvent corrections to reciprocal trace slack
does: Bound the total regularizing shift in a long matrix iteration by one initial slack budget.
use_when: Each raw update preserves inverse trace but may concentrate the resolvent on a few modes.
kind: bound
field: Random matrix theory
status: proved
checked: CHECKED the telescoping inequality and initialization by hand, plus a shift removal criterion with its scalar algebra checked in Lean. The authors' separate formalization was not replayed.
source: https://arxiv.org/pdf/2612.40048 §2, pp. 4–5, regularity shifts after (2.3)
found: 2026-12-26
---

## Statement

PROVED. Let $c,\epsilon>0$ and $R_0$ a real positive definite $n\times n$ matrix with $\Phi(R_0)=\mathrm{tr}R_0+c\|R_0\|_F\le\epsilon$. For each step choose any positive definite $\widehat R_k$ with $\mathrm{tr}\widehat R_k=\mathrm{tr}R_{k-1}$. Take the least $\omega_k\ge0$ for which
$$R_k=(\widehat R_k^{-1}+\omega_k I)^{-1},\qquad \Phi(R_k)\le\epsilon.$$
With $b_k=\epsilon-\mathrm{tr}R_k$ one has
$$\sum_{k=1}^m\omega_k\le c^2(1/b_0-1/b_m)\le c^2(1/b_0-1/\epsilon).$$
Starting at $R_0=\epsilon I/(n+c\sqrt n)$ gives total at most $c\sqrt n/\epsilon$ for **any** number of steps.

**CHECKED extension for removing the shifts.** Suppose the target $A$ satisfies $A^{-1}=R_m^{-1}-uI$ with $u=\sum\omega_k$. It suffices to know the right side, since the next condition makes it positive. Set
$$D_*=(1+c)^2/\epsilon-c^2/b_0.$$
If $D_*>0$, then $\mathrm{tr}A\le1/D_*$. The condition on the inverse is automatic if the raw updates add prescribed matrices to the current inverse and the desired final inverse is the initial one plus exactly those increments. The increments need not commute.

## Why it works

CHECKED. Both parts of the potential decrease continuously to zero as the shift increases. The raw and corrected matrices commute, and the resolvent identity gives
$$b_k-b_{k-1}=\omega_k\mathrm{tr}(\widehat R_k R_k)\ge\omega_k\|R_k\|_F^2.$$
On a paid step the constraint is tight, so $b_k=c\|R_k\|_F$. Thus $\omega_k b_{k-1}b_k\le\omega_k b_k^2\le c^2(b_k-b_{k-1})$. Divide by the positive product and telescope. Initially $b_0=c\epsilon/(\sqrt n+c)$ in the stated example.

CHECKED. Put $T=\mathrm{tr}R_m=\epsilon-b_m$. Then
$$1/T-u\ge1/T+c^2/b_m-c^2/b_0\ge D_*,$$
by Cauchy–Schwarz on the split $T+b_m=\epsilon$. In particular $uT<1$. Each eigenvalue $r$ of $R_m$ becomes $r/(1-ur)\le r/(1-uT)$, proving the bound. For $D_*\ge2$, [Slack.lean](../work/2026-12-25/b03/Slack.lean) and its kernel output verify the scalar implications $2T\le1-uT$ and $2\mathrm{tr}A\le1$ from the budget and spectral loss inequality. The latter input follows by summing $r/(1-ur)-r=ur^2/(1-ur)$ and using $r\le T$. The matrix steps are hand proofs.

## Limits

Arbitrary overcorrection can break tightness. Trace-preserving raw updates are an input. The cost depends on initial slack and may diverge with dimension. The paper separately controls the trace-preserving shifts by conditional exponential moments. CHECKED. Applying the same Cauchy inequality at $b_0$ gives $D_*\le1/\mathrm{tr}R_0$. Thus the extension can propagate a small reference trace. It cannot certify $1/2$ starting from a trace above $1/2$.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open. For S1c take finite positive spectral truncations of the neutral transfer power divided by the top power, with the vacuum removed. The test is $D_*\ge2$ uniformly, e.g. $c=1,\epsilon=3/4,b_0=1/3$ gives $D_*=7/3$. A trace-preserving path from a controlled reference, exact removal of the accumulated inverse shift and exhaustion of the excited spectrum would then suffice for the trace threshold. Reject a path if one step leaves an unaccounted scalar shift or starts from a large trace. The saturated scalar initialization also loses $\sqrt n$ in the shift budget. No such Wilson path, uniform reference or nonabelian input is established here.
