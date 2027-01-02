---
name: Renewal equation for birational degree growth
does: Read the first dynamical degree and two orbit growth rates from one sequence of pole orders.
use_when: Every new denominator zero restarts the same valuation dynamics with a multiplicity factor.
kind: algebraic
field: Algebraic dynamics
status: proved
checked: Codex checked birational inversion, no repeat zero, normalization and the positive lower product.
source: https://hexagonmath.org/2612.09424v1 § Pole orders and growth rates, lines 241–342
found: 2026-12-29
---

## Statement

**PROVED.** For m≥2 build each \(P_i\) from 1 and m variables by addition and multiplication. Let \(G_i=(\prod_j X_j)P_i\). Compute D as m plus the largest formal degree of a P (max at sums, addition at products). Choose integers \(c_i>1\), an index ν with \(c_\nu>D\), and iterate the same max-plus evaluation of G on \(v_0=c\), writing \(u_n=(v_n)_\nu\). At every addition in every evaluated expression require unequal input orders for every n. On projective \(2m\)-space over any field use the affine map
\[
 Y_i'=X_i,\qquad X_i'=Y_i+G_i(X)+1/(1+X_\nu)^{c_i} .
\]
Its first dynamical degree (exponential growth of iterate degrees) is the unique \(\lambda>D\) satisfying \(1=\sum_{n\ge0}u_n\lambda^{-n-1}\). The same height growth holds from \(Y=0\), \(X_i=t^{c_i}\) over a rational function field and \(X_i=2^{-c_i}\) over the rationals.

## Why it works

**CHECKED.** Recover X from Y′ and subtract the known terms to recover Y. At an existing pole the common product outgrows the delay, and the inverse power vanishes. At a first zero of order b all old terms are regular and the new orders are bc. Homogeneity now rules out any later zero there. Write \(B_n\) for the weighted degree of the zero divisor of \(1+X_\nu(n)\). Counting zeros by the pole degree yields \(B_n=u_n+\sum_{j<n}B_j u_{n-j-1}\) over the function field. Over the rationals the first term is multiplied by log 2 and a nonnegative archimedean correction of order \(O(D^n)\) is added.

With \(r=1/\lambda\), \(rU(r)=1\) for \(U=\sum u_n z^n\) has a unique root below 1/D because \(u_0>D\). After multiplying by \(r^n\) the convolution weights \(u_i r^{i+1}\) sum to one. The forcing is summable and positive initially. The successive lower factors are their first n partial sums, whose deficits decay geometrically, giving a positive product.

## Limits

Ties can cancel even an entire leading term in finite characteristic. This check covers the recurrence. The paper's passage via generic coordinates to multidegrees and its undecidability constructions were not independently verified.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. A positive renewal expansion would require a nonnegative restart law. Overlapping Wilson surfaces do not come with unique first births or positive independent continuations.
