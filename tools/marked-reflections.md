---
name: Repairing several reflection cuts by marking blocks
does: Restore simultaneous reflection positivity with a positive mixture whose terminal support violation costs a high power of the repair weight.
use_when: A nearly positive cut has a defect controlled by the same half-space norm that a coarser component dominates.
kind: comparison
field: Additive combinatorics and reflection positivity
status: proved
checked: Codex checked the marked Gram bound, list restriction and pairing, not every mixing estimate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-intersective-polynomial-differences-with-an-exponent-depending-only-on-the-degree-October-5-2026/power-saving-intersective-polynomial-differences.pdf (§3, cut domination, mixture and covariance) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-intersective-polynomial-differences-with-an-exponent-depending-only-on-the-degree-October-5-2026/build/manuscript/sections/tuples.tex#L245-L522
found: 2026-12-28
---

## Statement

PROVED, abstracted from §3. Let \(w=2t+1,\ t\ge1\). For each \(S\subseteq[w]\) with \(|S|\le t+1\) let \(\nu_S\) be a nonnegative measure on the same finite array space. Each cut belongs to one block \(b\), and all reflected half-array matrices are symmetric. Write \(Q_S\) for their quadratic forms at this cut. For each \(S\) omitting \(b\) with \(|S|\le t\), suppose for all real half-tests \(F\)
\[
 Q_S(F)\ge-a D_S(F),\qquad Q_{S\cup\{b\}}(F)\ge cD_S(F),
 \quad D_S(F)\ge0,\quad a\ge0,\ c>0.
\]
Allow \(D_S\) to depend on the cut. Require \(Q_S\ge0\) at terminal sets of size \(t+1\) omitting \(b\). If \(0<m\le\nu_\varnothing(1)\), \(\nu_S(1)\le B\), and \(u\ge a/c\), then the normalized sum of \(u^{|S|}\nu_S\) is reflection positive at every cut. If all nonterminal measures have a support property, failure has probability at most
\({w\choose t+1}Bu^{t+1}/m\).

## Why it works

CHECKED. Pair separately for each cut. Every set containing \(b\) is used exactly once. The residual coefficient is \(u^{|S|}(uc-a)\). Unpaired components are terminal. The mass bound divides by the leading term alone.

PROVED realization. Use slots \((\mathfrak S_L)^w,\ L>2\), cuts swapping two symbols in one block, plus side ordered by their positions. Forget marked words. Each remaining address has a list of \(r^{|S|}\) iid uniform labels, \(r=L!/2\). Require a weight in \([0,1]\) on **all** pairs of entries between addresses related by one fixed cyclic position shift in at least \(t+1\) clean blocks. The diagonal sequence of powers of that shift retains its cycle until the terminal level. Pick one index per slot, reweighting by the exponential of the sum of \(\Delta^g\) for equal-index pairs related by a transposition at gap \(g\) in one marked block, \(\Delta=1/(10L^2)\).

At a marked cut, the interaction matrix has diagonal \(\Delta^g\) and off-diagonal row sum at most \(L^2\Delta^{g+1}\). Split off \(\kappa I,\ \kappa=.9\Delta^{L-1}\). Entrywise exponentiation on one-hot indices gives a tensor of all-ones matrices plus \((e^\kappa-1)I\) in each factor, Schur multiplied by a positive Gram kernel with diagonal at least one. For \(n\) half slots and list length \(m_s\), the lower bound against the uniform half square is \(((e^\kappa-1)/m_s)^n\). Concatenate the old plus lists at each new address. Restricting each new index to its old word costs \(r^{-n}\). Every new constraint was already present internally, so its product is at least the old one. At unmarked cuts the cross kernel must separately be close in operator norm to a nonnegative constant.

## Limits

The lower constant can be extremely small. [Square version §3](https://github.com/openai/math/blob/25d68c071b/preprints/A-power-saving-for-square-difference-free-sets-September-24-2026/paper.pdf) uses \(L=24,t=80,u=p^{-1/16}\), unmarked error \(O(p^{-1/8})\). Thus exceptions are \(O(p^{-81/16})\), eventually at most \(p^{-4}\). Deleting them can destroy positivity. For polynomial increments the weight counts regular preimages divided by degree, so a bijective affine change of argument rescales all lists without a normalization loss.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open for auxiliary slab comparisons. The original Wilson measure already has positivity. Try only for a useful modified constraint. Check the relative cut norm and the two-volume correction in [the transfer note](../work/transfer.md) first. Kill if the half-test lower bound deteriorates with the number of boundary links.
- Polynomial difference avoidance (2026-12-28) — PROVED use across all three companions. The construction can handle a directed increment law even when the individual edge is not symmetric. Test the operator norm of a single centered edge before attempting the list construction.
