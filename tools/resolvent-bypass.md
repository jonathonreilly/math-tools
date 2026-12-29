---
name: Positive detours around negative arcs
does: Bounds the full signed resolvent entrywise by charging each negative arc to a positive bypass.
use_when: A few negative transitions spoil positivity but detours visit extra slowly decaying states.
kind: comparison
field: Matrix semigroups
status: proved
checked: CHECKED by Codex using a first-hit factorization and a finite geometric sum.
source: https://hexagonmath.org/2612.07626v1 Lemma 2.3 and §3, pp. 5–7, equations (3.1)–(3.3)
found: 2026-12-28
---

## Statement

**PROVED** (quantitative step of the proof). Let \(P\) be a real finite matrix with nonnegative off-diagonals. For real \(z\) above its spectral abscissa put \(G=(zI-P)^{-1}\). Suppose \(N\ge0\), \(GN\) nilpotent, and \(G_{st}>0\) on the support of \(N\). Set
\[
d=\sum_{N_{st}>0} N_{st}G_{ss}G_{tt}/G_{st}.
\]
If \(d\le1/3\), then \((zI-P+N)^{-1}\ge G/2\) entrywise. In particular a detour giving \(G_{st}\ge\kappa_{st}G_{ss}G_{tt}/z\) with fixed positive constants suffices near \(z=0^+\) if the spectral abscissa is zero.

**CHECKED strengthening here.** Drop nilpotence. For \(d<1\) the inverse exists and is at least \((1-d)G\). Thus \(d\le1/2\) suffices for the half bound. The condition on \(G_{st}\) stays in force.

## Why it works

**CHECKED.** Shift \(P\) by a scalar to a nonnegative matrix, shifting \(z\) equally. In its resolvent walk expansion \(G_{xs}/G_{ss}\) is the generating sum of first visits to \(s\) (without the last holding factor). Thus \(G_{xs}G_{sy}\le G_{ss}G_{xy}\). Apply twice to \(G_{xs}G_{st}G_{ty}\) to get \(GNG\le dG\). Induct on insertions and subtract the absolute tail \(d/(1-d)\) in the finite alternating expansion. In the paper negative edges cross a triangular block order. At spectral bound zero an interior singleton of diagonal zero on a positive detour gives the extra \(1/z\) by summing its holding time.

**CHECKED strengthening.** Put \(v=G\mathbf1>0\). Then \(GNv\le dv\), so \(GN\) has norm at most \(d\) in the weighted supremum norm \(\max_i |x_i|/v_i\). Pair successive terms of its convergent alternating series to obtain
\[
 (I+GN)^{-1}G=\sum_{j\ge0}(GN)^{2j}(G-GNG)\ge (1-d)G.
\]
For a single scalar with \(GN=d\) the ratio to \(G\) is \(1/(1+d)\), checking the first-order loss.

## Limits

**ARGUED.** A detour alone gives no small constant. Sum the costs over arcs and track volume. To infer eventual signs one must separately control the leading pole and competitors. The paper proves sufficiency of the three sign conditions and also gives counterexamples to necessity. I did not check its small-order classification.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED, open as a diagnostic.** In a signed expansion of boundary transitions, test whether each recoupling sign admits a positive route through an extra neutral channel. Check for a missing positive detour, then try to keep the whole cost strictly below one uniformly. Cycles alone do not defeat the strengthened lemma. Positivity by itself also holds in Abelian models and gives no gap.
