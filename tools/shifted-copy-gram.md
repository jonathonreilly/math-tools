---
name: Translated Gram bound for conditional copies
does: Bound information about a hidden input by the information between two independent outputs given that input and the mean channel rank.
use_when: An extra sample from the same posterior is available but small cells make unweighted variances unreliable.
kind: bound
field: Information theory
status: proved
checked: CHECKED by Codex on the translation, resolvent integration and a finite equality example
source: https://hexagonmath.org/2612.08293v1 §6, conditional copies, bound and equality
found: 2026-12-26
---

## Statement

PROVED. Let \(A,B,Z,Z'\) be finite random variables. Given \((A,B)\), let \(Z,Z'\) be independent with the same law. In nats put \(x=I(Z;B\mid A),\ y=I(Z;Z'\mid A)\). Set \(k=\mathbb E_a(\operatorname{rank}_{\mathbb R}P_{BZ\mid A=a}-1)\), ignoring null cells. If \(k=0\) both informations vanish. Otherwise \(m=e^x-1\le k\) and, with \(\phi(t)=t\log t-t+1,\ \phi(0)=1\),
\[
 y\ge\frac{\phi(1+m)+k\phi(1-m/k)}{k+1},\qquad ky\ge\phi(e^x)\ge x^2/2 .
\]

## Why it works

Within each cell write \(q_i=P(Z=i)\), \(X_i=P(Z=i\mid B)/q_i-1\) on supported labels, \(s_{ij}=\mathbb E_B X_iX_j,\ v_i=s_{ii}\). Average indices independently from \(q\) after selecting the cell. The copy likelihood is \(1+s_{ij}\). Posterior Jensen gives \(x\le E\log(1+v_i)\). The frame operator \(E_i X_i\otimes X_i\) in each centered span is a contraction by conditional expectation, so \(E v_i\le k\).

Translate the Gram product by \(c=m/k\) via \(U_i=(X_i,\sqrt c)\). For \(0\le t<1\) use \(M_a=\sum q_i U_iU_i^t/\sqrt{1+t v_i}\) in orthonormal coordinates. Cauchy on \((1,\sqrt t X_i)\), then the rank bound on \(\mathrm{tr}(M_a^2)\), give
\[
 E\frac{(s+c)^2}{1+ts}\ge E_a\mathrm{tr}(M_a^2)
 \ge\frac{(E_a\mathrm{tr}M_a)^2}{1+k}
 \ge\frac{(m+c)^2}{(1+k)(1+tm)} .
\]
The last Jensen step uses increasing convex \(h(z)=(e^z-1+c)/\sqrt{1+t(e^z-1)}\). Writing \(d=1+t(e^z-1),b=1-tc\), its second derivative has sign \(d(d-b)+(1-t)(d+3b)\).

## Limits

CHECKED. Since \(Es=0\), subtract \(c^2\) and divide by \((1-tc)^2\) to bound \(E[s^2/(1+ts)]\) below by \(kc^2/((1+tm)(1-tc))\). Integrate with weight \(1-t\) to get both inequalities, including \(s=-1\) by a limit. For a uniform deterministic \(n\)-label output, \(x=y=\log n,\ k=m=n-1\), with equality in the first bound. I did not check the support-size certificates or full equality classification.

## Tried on

- Yang–Mills (2026-12-26) — A full cut can have unbounded rank. Apply instead to one balanced bit at a time, with a single revealed prefix and conditionally independent continuations. See [the stopped test](slice-affinity.md) for a rank-free variant. Reject an unrestricted sum if rare labels dominate.
- Entropy cone — Test proposed finite-alphabet witnesses near equality in a copy inequality by retaining the otherwise discarded copy information.
