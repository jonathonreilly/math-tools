---
name: Amortizing separation across moving centers
does: Bounds linear oracle calls across repeated changes of origin by a single telescoping volume ratio.
use_when: A primal cut changes the separator inequalities but leaves all previously obtained atoms valid.
kind: bound
field: Convex optimization
status: proved
checked: CHECKED by Codex by deriving both inclusions and the block sum, without auditing the full stopping-time argument.
source: https://arxiv.org/pdf/2612.41315 §3.2 and Appendix, pp. 19–22, Lemmas 11–12, (25)–(29)
found: 2026-12-26
---

## Statement

PROVED (geometric part of the algorithm). In \(\mathbb R^d,\ d\ge1\), take \(D>0\), a compact convex oracle set of diameter at most \(D\) containing \(x_0\), a growing finite archive \(A\) of its points starting with \(x_0\), and nested full-dimensional compact convex sets \(X\) starting at \(x_0+[-2D,2D]^d\). Fix \(0<\beta\le1/2\), \(\alpha=\beta/(2d^2)\). In a block fix \(z\in X\) and \(\delta>0\) (initially \(D\)). Write
\[
 W(q)=\max\{\operatorname{width}_X(q),\delta\|q\|_2\},\qquad
 B_b=\{q:W(q)\le1,\ q\cdot(a-z)\ge b\ \forall a\in A\}.
\]
Only call with \(B_\alpha\ne\emptyset\). Query a point \(p\) of halfspace depth at least \(\beta\) for volume on \(P=B_{\alpha/2}\), meaning every closed halfspace through it holds at least that fraction. Archive an atom minimizing \(p\cdot a\). End the block if its margin is at least \(\alpha/2\), otherwise intersect \(P\) with its new inequality. Blocks can also end without success. At a boundary either halve \(\delta\) alone or cut \(X\), retaining at least \(\beta/d\) of **every directional width**, moving \(z\) within the retained set. Keep all atoms and recompute margins.

With \(J\) cuts, \(H\) halvings, \(k=1+J+H\) blocks and \(N\) calls,
\[
 (N-k)\log(1/(1-\beta))\le d[k\log(4/\alpha)+
 \log(4\sqrt d)+J\log(1+d/\beta)+H\log 2].
\]

## Why it works

CHECKED. Use \(Q=B_{-1}\) even when \(P\) vanishes. For \(v\in B_\alpha\), mix in a fraction \(t=\alpha/4\) of any point of \(Q\). Its margin is at least \(\alpha-t(1+\alpha)\ge\alpha/2\), so \(t^d|Q|\le |P|\le|Q|\). Each failure costs at least a fraction \(\beta\) of \(P\) by depth. Compare just **before** the last call of a block of \(n>0\) calls. Since \(Q\) shrinks inside a block, \(t^d|Q_{\rm end}|\le (1-\beta)^{n-1}|Q_{\rm start}|\). This also holds for zero calls.

A new admissible direction for \(Q\) sees the old width at most \(d/\beta\). Center drift loses at most that much margin. Dividing by \(1+d/\beta\) restores both old constraints. Halving costs only a dilation by two. Multiply over blocks and use \(Q_0\subset D^{-1}\mathbb B_2\) and \((4D\sqrt d)^{-1}\mathbb B_2\subset Q_{\rm final}\) from the initial box diameter.

## Limits

The paper proves the width condition for its cuts and separately budgets the number of blocks. This lemma alone does neither. It counts oracle calls, leaving the cost of centers and exact optimization open. Throwing away atoms breaks the inclusion.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A dual search for pressure witnesses could reuse exact extremizers at fixed dimension. A basis growing with the cutoff or an oracle already requiring the unknown Wilson expectations defeats this use. No certified oracle identified.
