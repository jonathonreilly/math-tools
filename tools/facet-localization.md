---
name: Eliminating signed mass on shared facets
does: Turns cancellation in a global boundary sum into individual vanishing on every internal face.
use_when: Cellwise lower bounds are available only on convex tests and the signed measures can cancel.
kind: local-to-global
field: Convex geometry and toric stability
status: proved
checked: Codex checked two-sided localization and the quadratic spanning argument
source: https://arxiv.org/pdf/2612.36819v1 §§5.1–5.3, Lemmas 5.5–5.6, Proposition 5.8 and (5.12)–(5.15), pp. 19–25
found: 2026-12-28
---

## Statement

PROVED (isolating the limiting step). Let a compact full-dimensional polytope \(P\subset\mathbb R^n\) be subdivided face-to-face into finitely many full-dimensional convex polytopes \(Q_i\). Finite signed measures \(\nu_i\) on \(\partial Q_i\) vanish in total variation on the codimension-two and lower skeleton. Suppose \(\sum\nu_i=\sigma\) is supported on \(\partial P\), and, for each \(i\) and every smooth nonnegative convex \(\eta\) on a neighborhood of \(P\),
\[
 \nu_i(\eta)\ge -C_i\int_{Q_i}\eta\,dx,\quad C_i<\infty .
\]
Then \(\nu_i=\sigma|_{\partial P\cap\partial Q_i}\).

## Why it works

CHECKED. On a common facet \(F\) only two restrictions survive and they sum to zero. In affine coordinates \(F\subset\{s=0\}\) use \((h(z)-s/\epsilon)_+\) in the cell on the positive side, for globally smooth nonnegative convex \(h\) on the hyperplane. Mollify first at fixed \(\epsilon\). On the cell the test is bounded by \(h\), converges to \(h1_F\), and its volume integral vanishes. Reverse \(s\) in the neighbor. Both restrictions thus integrate \(h\) to zero. For arbitrary smooth compactly supported \(f\), take \(q=M(1+|z|^2)\) with \(M\ge\max(\|f\|_\infty,\|D^2f\|_\infty/2)\). Subtract the identities for \(q+f,q\). Exterior facets have one owner.

## Limits

The constant must be independent of the steepness of the test. Global cancellation alone allows opposite point masses. In the paper the growth estimate for smeared measures removes the skeleton and a two-term Euler–Maclaurin formula (CITED) identifies the sum. I did not audit the preceding secondary-polytope construction.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Untested. For an effective action split into cells in a finite-dimensional boundary variable, look for signed discrepancies with a known exterior sum. First disprove a uniform convex-test lower bound by concentrating a ramp on one interior face. Even exact cancellation would leave smooth and winding contributions. No group distinction follows.
