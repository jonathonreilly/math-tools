---
name: Separated failure witnesses with a retained history
does: Bound persistent local failures from chronological conditional probabilities without assuming spatial independence.
use_when: An adaptive multiscale procedure can undo a trial but cannot forget the variables it inspected.
kind: multiscale
field: Random operators and probability
status: proved
checked: Verified the product for deterministic labels, the geometric separation and the induction exponents (Codex, by hand)
source: OpenAI 261 [§2, conditional freshness and §8, pending-site bound](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolutely-Continuous-Spectrum-for-Weak-Disorder-Anderson-Models-in-Dimensions-at-Least-Three-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in a lattice construction. CHECKED sufficient abstract version. Use a finite, deterministic ordered list of possible failure labels, with skipped slots counted as zero. Conditional on the full information just before each slot of scale $s>j_0$, suppose failure probability is at most $p_s=\exp(-4^{cs})$ with $c>0$. Retain all queried data even if a trial is rolled back. Let $d\ge1,\ \nu>0,\ \alpha=\nu/(100d)<1,\ W_j=4^{10j},\ k_j=\lfloor4^{.2\nu j}\rfloor,\ r=\lfloor\alpha j\rfloor$.

Assume a bad site at scale $j>j_0$ implies a finite tree rooted there with failed leaves, of the following deterministic family. Either a leaf of scale $\max(j_0,r)<s\le j$ has anchor within $W_j/2$, or $r>j_0$ and there are $k_j$ child trees of scale $r$ centered within $W_j/2$ and mutually more than $3W_r$ apart. Assume at most $C j W_j^d$ possible leaves, $C W_j^d$ possible individual centers per root, one anchor per label, no bad sites at $j_0$, and $W_r<W_j/2$ when branching. For sufficiently large $j_0$, the bad probability at a specified site is at most
$\exp[-4^{c'j}]$, $c'=\min(c\alpha/4,\nu/20)$.

## Why it works

CHECKED. All descendant labels lie within $W_j$ of their root. Disjoint child balls force distinct labels. For any deterministic tree, condition backwards in chronological order to multiply the $p_s$. Union over all deterministic trees instead of conditioning on the realized one. The worst total weight satisfies

$$
 Z_j\le C j W_j^d e^{-4^{c\max(j_0,r)}}
      +(C W_j^d Z_r)^{k_j}
$$

with the branch absent for $r\le j_0$. The first exponent dominates the target since $c'>0,\ c'\le c\alpha/4$. When $r\le j_0$, $j<(j_0+1)/\alpha$ handles the long initial range. For the branch $4^{c'r}$ absorbs $\log(C W_j^d)$ and $.2\nu+c'\alpha>c'$. Each term is eventually at most half the target.

## Limits

ARGUED. A rollback restores numerical state only. Reusing a revealed digit as fresh can make its conditional failure probability one. I checked the counting implication. The paper must additionally prove local trial bounds and extract the tree by packing an uncleared component. I did not verify all its stopped martingales.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing for a multiscale large-field exclusion. Identify deterministic trial locations and bound a *conditional* failure after the full prior record. An exterior forcing failure with substantial conditional probability, or two children that reuse the same defect, kills this argument. Avoid assuming that a Wilson Gibbs field has independent unrevealed digits.
- Many-body localization (2026-12-22). ARGUED, open here. In a resonant-block construction retain every failed diagonalization test in the past. Check whether a new resonance has a small conditional probability even after nearby failures. A single reused small denominator appearing in separated child events defeats the tree bound.
