---
name: Separate a shared factor before discarding weakly mixed draws
does: Control the full operator norm of a residue channel by coupling a pair of splits, then bounding the exceptional part of a single draw.
use_when: A conditional draw retains a random subset, two draws usually have disjoint private factors and a small private factor can preserve its residue.
kind: comparison
field: Probability and analytic number theory
status: proved
checked: CHECKED by Codex. Factoring the comparison law before the exceptional-set estimate gives a stronger exponent conditional on the paper's local product laws. I did not prove those laws.
source: Channels, conditional splits and coupling https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/channels.tex#L19-L164 | Small private products and residue projection https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/channels.tex#L165-L300 | Local product estimates (2) and (3) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/arithmetic.tex#L313-L355
found: 2026-12-26
---

## Statement

PROVED in the manuscript for the fair prime split below, with norm saving \(B^{-1/80}\) in the proof. CHECKED the following more general comparison and improvement by hand.

On finitely many cells \(A\) with reference masses \(\mu_A\ge m>0\), let \(p_A(S)\) be conditional draw probabilities given a random source \(S\), with any missing mass sent to a cemetery state. Write
\[
 (Ug)_A=E[g(S)p_A(S)]/\mu_A,\qquad
 U:L^2(S)\to\ell^2(\mu).
\]
Suppose a conditionally iid pair given \(S\) can be coupled, with failure probability \(\delta\) or less, to a conditionally iid pair given another random source \(C\) with probabilities \(q_A(C)\). Let \(Q\) be an orthogonal projection on the cell space. Split \(q=b+h\) into nonnegative parts. Assume
\[
 \sum_A b_A(C)\le s,\qquad E b_A(C)\le t\mu_A,\qquad
 E\left\|Q(h_A(C)/\mu_A)_A\right\|_{\ell^2(\mu)}^2\le\epsilon^2 .
\]
Then
\[
 \|Q U\|\le\sqrt{(\epsilon+\sqrt{st})^2+2\delta/m}.
\]
In particular if \(t=O(s)\) the exceptional cost in the channel norm is linear in \(s\).

## Why it works

Extend each unit cell test by zero to the cemetery. Its supremum is at most \(m^{-1/2}\). Its quadratic form against \(UU^*\) is the expected product of the two endpoint values, conjugating one. Coupling therefore costs \(2\delta/m\) on the squared norm. Apply this to tests in the range of \(Q\). In the comparison model the good conditional average has \(L^2(C)\) norm at most \(\epsilon\). For the bad one use
\[
 E|\sum_A b_A f_A|^2\le s\sum_A E b_A |f_A|^2\le st .
\]
Add these bounds in \(L^2(C)\) before squaring. This avoids bounding a joint event where just one of the two draws is bad.

**Application.** For integer \(B\to\infty\), include each prime \(B^{1000}<p\le e^{4B}\) independently in \(S\) with probability \(1/p\). Retain each included prime with probability \(1/2\) and record the product's log divided by \(B\) in equal cells of width \(\asymp B^{-11/10}\) on \([1/2,3]\), and its residue among units modulo \(d\le B\). Use Lebesgue times uniform residue measure, \(Q\) removing the residue average in each cell. For two draws each prime is shared, first-only or second-only with probability \(1/(4p)\) each. Replace these three mutually exclusive choices by independent Bernoulli choices at cost \(O(p^{-2})\). Thus \(\delta=O(B^{-1000})\). The synthetic draws are \(CE_1,CE_2\) with independent products \(C,E_1,E_2\) using probabilities \(1/(4p)\).

CITED from the paper's local estimates, the chance \(s\) of \(\log E_i/B\le B^{-1/10}\) is \(O(B^{-1/40})\). For such fixed \(E_i\), the shifted cell for \(C\) lies in \([2/5,3]\) with prescribed unit residue. Its probability is \(O(\mu_A)+O(B^{-80})\) by bounded density there. Hence \(t=O(s)\). For a fixed common \(C\), the retained part of the private draw has a residue-independent main term in each cell, with error \(O(B^{-80})\), since the shifted interval is intersected with \((B^{-1/10},3]\). Thus \(\epsilon=O(B^{-80}/m)\), as the total measure is \(5/2\). Since \(m\gg B^{-21/10}\), the result is \(\|QU\|=O(B^{-1/40})\) uniformly in \(d\) under these inputs.

## Limits

Small **total** failure probability without the cell scale or a finer coupling estimate can leave a large operator on rare cells. Both bad estimates matter. A private draw concentrating on a single exceptional cell can have small mass and high density. The comparison pair must be conditionally independent given the synthetic source. Closeness of its one-point marginals is insufficient.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, worth testing). Use the joint law of two opposite short-box slices. Condition on two intervening slices to obtain independent bridges. For a coarse label, project off its conditional mean. Try to compare to a bridge with independent interior noise, estimating exceptional probability both given the guards and given the output. Test a rare winding label before refining cells. The [trace estimate](slice-compression.md) gives the exact price of a successful operator bound.
- Chowla correlations (2026-12-26, ARGUED, untested). Use on rough factorizations when an auxiliary residue modulus grows. First check that the coupling error still beats the finest cell mass.
