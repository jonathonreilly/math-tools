---
name: A finite difficulty by subtracting generic blowups
does: Replace an infinite discrepancy count by a signed finite sum whose exact drop survives changes of center.
use_when: Generic centers contribute predictable towers, while exceptional centers and normalization ranks change at each move.
kind: counting
field: Termination of flips
status: proved
checked: CHECKED by Codex for the ceiling loss, echo cutoff and rank cancellation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-of-generalized-log-canonical-flips-on-compact-Kahler-fourfolds-October-7-2026/build/sections/07-difficulty.tex#L11-L106 (§6, weights and echoes) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-of-generalized-log-canonical-flips-on-compact-Kahler-fourfolds-October-7-2026/build/sections/07-difficulty.tex#L256-L376 (§6, lower bound) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-of-generalized-log-canonical-flips-on-compact-Kahler-fourfolds-October-7-2026/build/sections/07-difficulty.tex#L384-L559 (§6, rank and change formulas) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-for-projective-log-canonical-fourfolds-with-rational-boundary-September-24-2026/build/sections/05-difficulty.tex#L100-L221 (§7, projective calculation)
found: 2026-12-26
---

## Statement

**PROVED (prepared form).** Use a chain of terminal fourfold models with persistent prime labels \(S_h\) and nonincreasing \(0\le b_h<1\), finitely many labels. Moves decrease coefficients on one model or are small birational steps with unchanged coefficients. Take \(N\ge1\) integral clearing constant coefficients. For exceptional divisorial places and labels put
\[
 w_E=\lceil N(2-a_E)_+\rceil,\quad
 d_h=\sum_{j\ge1}\lceil N(1-j(1-b_h))_+\rceil .
\]
Here \(a_E\) is log discrepancy and \(x_+=\max(x,0)\). Work after the integers \(d_h\) stabilize. Let \(r_{Vh}\) count normalized prime branches of \(S_h\) over a surface \(V\), \(s_h\) the rational surface-class rank on its normalization. Use these hypotheses, which the paper establishes on its prepared generalized terminal chain.

1. Exceptional places correspond, their weights never increase, and on the common open of a small step the local data agree. Only finitely many weights are positive over any one surface or in total at centers of codimension at least three. Except at finitely many surfaces the entire weight over \(V\) is \(\sum_h r_{Vh}d_h\).
2. Each small step changes only loci of dimension at most two. For each label the old minus new \(s_h\) equals old minus new total branch count over the respective exceptional surfaces. Coefficient moves leave ranks and branches unchanged.
3. At marked models each local difference between actual and generic weight is at least \(-(\sum_{h\ {\rm varying}}r_{Vh}-1)_+\). The sum of these positive-part allowances is at most \(\sum d_hs_h+\sum_{\operatorname{codim}c(E)\ge3}w_E\).

Then the integer
\[
 D=\sum_{\operatorname{codim}c(E)\ge3}w_E+
 \sum_V\left(\sum_{c(E)=V}w_E-\sum_h r_{Vh}d_h\right)+\sum_h d_hs_h
\]
is finite and nonnegative at marked models. On every move \(D-D'=\sum_E(w_E-w_E')\), a finite sum of nonzero differences after deleting zeros. Between successive marked models any strict weight drop costs at least one unit.

## Why it works

**CHECKED.** A generic repeated blowup along the strict label gives discrepancy \(1+j(1-b_h)\). Thus \(j<1/(1-b_h)\) contributes, with strict cutoff. The integers stabilize by monotonicity even for moving denominators. At a surface with multiplicities \(m_h\ge r_{Vh}\), terminality gives \(\sum m_h b_h<1\) and the first blowup has \(2-a\ge\sum m_h b_h\). For \(t\) varying branches their separate ceilings exceed the combined ceiling by at most \((t-1)_+\). At most one label exceeds \(1/2\), then with multiplicity one. Only that label can need later blowups. The [branch inequality](branch-excess.md) pays the total loss when varying labels map to curves or points and every counted singular-curve place gets positive weight.

**CHECKED.** On a small step subtract the common-open terms. Changing centers transfer between the two raw sums exactly once. The change in subtractions is \(-\sum d_h(s_h-s_h')\), canceled by the last term. On a coefficient step outside the two finite supports of local differences the unchanged totals and monotonicity force every individual loss to vanish. Never subtract two infinite raw sums.

## Limits

**PROVED.** In §6 the rank identity comes from restricting both normalizations to their common open. Localization spans each kernel by removed divisors, independent by negativity after resolution. **CITED.** I did not reprove negativity, the finite-exception theorem or construction of the chain. Strict discrepancy increase within one ceiling interval need not register. To prove termination one also needs a detectable event or another decreasing rank on every remaining tail.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** The extensive term already cancels in the two-box difference. A second subtraction would need finite residual support or summable tails and an exact compensation for changed weights. No such invariant identified.
- **ARGUED · Higher-dimensional flip termination (2026-12-26).** Check the kernel ranks of restriction before introducing weights. A single dependent family of removed classes can ruin the equality. Open.
