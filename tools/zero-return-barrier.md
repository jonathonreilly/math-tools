---
name: A no-return test with a quadratic velocity cost
does: Proves that a vector path cannot leave zero and return using a scalar auxiliary function.
use_when: A Lyapunov derivative has the wrong sign away from a level but every crossing of that level is strictly downward.
kind: rigidity
field: Definable gradient dynamics
status: proved
checked: Codex integrated with a one-endpoint bound and constructed a return when strictness is dropped.
source: https://arxiv.org/pdf/2612.33902 §2.4 Lemma 2.57 pp. 45–46, Theorem 2.22 pp. 10 and 147–150
found: 2026-12-22
---

## Statement

PROVED — On a nondegenerate compact interval let \(u:I\to\mathbb R^k,\ w:I\to\mathbb R\) be \(C^1\), \(c,L>0\). Suppose
\[
w'\le L|u|^2-c|u'|^2,\quad u=0\Rightarrow w=0,\quad
u\ne0,\ w=0\Rightarrow w'<0 .
\]
Then \(u^{-1}(0)\) is convex, possibly empty. No definability of either path is needed here.

## Why it works

CHECKED — On any interval of length \(h\) with one endpoint a zero of \(u\), integrate Cauchy–Schwarz from that endpoint to get \(\int |u|^2\le h^2\int |u'|^2/2\). A nonconstant such segment of length \(h<\sqrt{2c/L}\) strictly decreases \(w\). In a gap between consecutive components of the zero set, \(w\) must therefore start negative and end positive. Its first intervening zero has nonnegative left derivative.

The paper uses barriers near a vanishing normal coordinate. Its longer induction selects intervals of unbounded alternation, lowers normal dimension for bounded profiles and excludes larger returning excursions using energy levels on polar caps (§§3–6). This lemma is one local ingredient only.

## Limits

CHECKED — Replace strict by weak crossing and take \(u=\sin t\), \(w=-\sin(2t)/2-\sin(4t)/4\) on \([0,\pi]\). Here \(w=-2\sin t\cos^3t\), and \(w'=6\sin^2 t\cos^2 t-2\cos^4t\le8\sin^2t-\cos^2t\). At the interior zero \(w'=0\), and \(u\) returns. I did not replay the full induction or Lean development.

## Tried on

- Yang–Mills (2026-12-22) — A flow in coupling could use this to prevent a second crossing only after constructing a scalar witness and a normal variable vanishing at the relevant level. Even a constant defect above threshold has no crossings. Failed as a standalone estimate.
