---
name: Extracting an exchangeable subset by alternating subtraction
does: Split off a constant insertion weight from a weakly repulsive partition function with uniformly positive conditional selection odds.
use_when: A selected set must forget its endpoints exactly even though the original trajectories interact.
kind: construction
field: Interacting particle systems
status: proved
checked: CHECKED by Codex · filled in the outline by a simultaneous induction with external pins, giving explicit insertion bounds
source: https://hexagonmath.org/2612.09600v1 · Healing-Scale Worldline Selection Below Diffusion Time, alternating repulsive subset selection and two-sided cell symmetry
found: 2026-12-29
---

## Statement

PROVED (paper outline, CHECKED derivation below). On a finite label set \(I\) take finite positive measures \(a_i\) of mass in \([16t,C]\), \(t>0\), and nonnegative measurable pair costs \(c_{ij}(u,v)=c_{ji}(v,u)\). Assume
\[
 \int c_{ij}(u,v)da_i(u)\le\epsilon_{ij}\quad\text{for every allowed }v,\qquad
 \epsilon_{ij}=\epsilon_{ji}\ge0,\quad\sum_{j\ne i}\epsilon_{ij}\le t.
\]
Let \(Z(S)\) integrate \(e^{-\sum_{i<j\in S}c_{ij}}\) against the product on \(S\), \(Z(\varnothing)=1\). For \(b=4t\) define
\[
 R(S)=\sum_{J\subseteq S}(-b)^{|J|}Z(S\setminus J)
\]
including all subsets. Then \(R>0\), \(8t\le R(S+i)/R(S)\le C\) for \(i\notin S\), and \(\Pr(T)=b^{|T|}R(I\setminus T)/Z(I)\) is a probability on subsets. Each label has conditional inclusion probability at least \(b/(C+b)\) given every other membership.

## Why it works

CHECKED. Induct on set size simultaneously allowing each measure to be attenuated by interactions with fixed outside labels (at most one pin per outside label, possibly only for some rows). Its mass is still at least \(15t\) by \(1-e^{-c}\le c\). On smaller sets \(R\) decreases under extra attenuation by an unused pin \(i\). Indeed, change one row \(j\) at a time. Its difference is the lost measure integrated against the residual on the other rows with \(j\) pinned, positive by induction. This residual is at most the unmodified \(R(S-j)\) by the same monotonicity on fewer rows. Thus the total loss on \(S\) is at most
\(\sum_{j\in S}\epsilon_{ji}R(S-j)\le R(S)/8\).

Expand in the added row. The new residual equals the integral against the attenuated \(a_i\) of \(R(S)\) with \(i\) pinned, minus \(bR(S)\). Its ratio lies between \(15t(7/8)-4t\) and \(C\), closing induction from the empty set. [Lean](../work/2026-12-27/b04/Checks.lean) checks the cleared insertion inequality. Binomial inversion normalizes the law. The odds follow by deleting one row. In joint weights the factor \(Z(I)\) cancels, so rewirings changing only selected rows preserve weight if admissibility is invariant.

## Limits

The last symmetry requires a separate invariant choice of candidate set and base counting measure. Selection is dependent. I did not check the paper’s bridge estimates. The pin bound tests every allowed outside path, even rare ones.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Test a two-block disintegration for the uniform integrated loss before assuming dilution. CHECKED · The [optimal common proposal](pinning-cost.md) fails already for a single Wilson plaquette with two links fixed when \(\beta>1/16\). A blocked description with new conditional laws remains untested.
- Interacting Bose gas cycle statistics (2026-12-29) · ARGUED. For a continuum gas first test the uniform pinned bridge bound at short separation. Open here.
