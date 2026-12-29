---
name: Inverting on a rough space through a smoothing power
does: Lift an inverse from a smaller invariant space after two applications of the perturbation.
use_when: A critical norm has no contraction but a second iterate has cancellation and lies in a decay space.
kind: decay-and-gaps
field: Navier–Stokes analysis
status: proved
checked: Codex verified the two inverse identities, norm bound and the finite-power variant
source: https://arxiv.org/pdf/2612.40261v1 §3 Lemmas 3.2–3.3 and equation (3.13) pp. 13–15
found: 2026-12-26
---

## Statement

PROVED · Operator step of Proposition 3.1. Let \(Z\hookrightarrow X\) be Banach spaces with embedding \(i\). Suppose \(A:X\to X\) is bounded, preserves \(Z\) boundedly, \(A^2:X\to Z\) is bounded and \(I+A|_Z\) has bounded inverse \(R_Z\). Then on \(X\)
\[
 (I+A)^{-1}=I-A+iR_ZA^2,\qquad
 \|(I+A)^{-1}\|\le1+\|A\|+\|i\|\|R_Z\|\|A^2\|_{X\to Z}.
\]
No small operator norm or density assumption is needed.

## Why it works

CHECKED · Left multiplication cancels \(-A^2\) immediately. Right multiplication uses \(A^2(I+A)=(I+A|_Z)A^2\) with codomain \(Z\). More generally use \(\sum_{j=0}^{m-1}(-A)^j+iR_Z(-A)^m\) if the \(m\)-th power is the bounded smoothing map.

PROVED · For a point vortex, two iterates in similarity variables reach a zero-integral weighted \(L^2\) space. To invert there the paper propagates each local forcing contribution by the composed semigroup, applying a CITED exponential bound once per contribution. Multiplying a prefactor at each short step could destroy decay.

## Limits

I did not rebuild the smoothing estimates or the imported linearized decay. The smaller space needs an inverse with a useful bound. Mere regularization gives none.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open as an operator reduction. For the vacuum-removed semigroup \(T=e^{-\tau H}|_{\Omega^\perp}\), set \(A=-T\). Test whether \(T^2\) has a uniform bound into a space where \(I-T\) has a separately established inverse. On unit vectors with energies approaching zero, \(\|(I-T)v\|\to0\), so at least one bound must fail. A proof using only ultraviolet smoothing also passes the massless model and is insufficient.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Iterated the patch equation a fixed number of times before dividing, then gained one order per spatial layer. Outcome: PROVED (64), (70)–(73). No outside norm remains. Changes involving both a middle and a distant angle still count. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
