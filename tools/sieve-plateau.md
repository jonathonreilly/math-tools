---
name: A unit plateau beyond the squarefree range
does: Build a distinct-prime lower sieve weight that detects few prime factors counted with multiplicity.
use_when: Repeated factors can be excluded only below a smaller threshold than the useful linear weight range.
kind: counting
field: Sieve theory
status: proved
checked: Both endpoint conventions and multiplicity accounting by Codex (hand check)
source: https://hexagonmath.org/2612.09532v1 §5, two-zone weight lemma
found: 2026-12-29
---

## Statement

PROVED. Take $Y>1$, $v>s>u>0$, integer $r\ge1$, $r+1>u$. For $1\le n\le Y$ suppose each prime divisor is at least $Y^{1/v}$ and none below $Y^{1/s}$ occurs twice. For distinct $p\mid n$ put $t_p=\log p/\log Y$. Use
$$w(t)=\begin{cases}(1-ut)/(r+1-u)&t<1/s,\\1&1/s\le t<1/u,\\0&t\ge1/u.\end{cases}$$
Then $1-\sum_{p\mid n} w(t_p)\le1_{\Omega(n)\le r}$, with $\Omega$ counting multiplicity.

## Why it works

CHECKED. One plateau prime already makes the left side nonpositive. Without one, each positive linear contribution has multiplicity one, and the omitted linear contributions are nonpositive even after repeating them. Thus the paid numerator is at least $\Omega(n)-u\log_Y n\ge\Omega(n)-u$. The left endpoint of the plateau matters since equality at the square threshold permits repeats.

## Limits

A lower bound on the averaged weight needs a distribution estimate and must pay the whole plateau. I did not check the analytic prime counts or numerical optimization.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No additive log-size budget with a corresponding multiplicity exclusion identified.
- Almost-prime Frobenius traces (2026-12-29), ARGUED, open beyond the stated hypotheses. Test positivity after charging the full intermediate interval.
