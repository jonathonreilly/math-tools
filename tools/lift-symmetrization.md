---
name: Gaussian symmetrization across graph lifts
does: Descend binary rules on a graph cover while preserving each marginal and upper-bounding local disagreement.
use_when: Different lifts of the same vertex use independent noise and cycles prevent a consistent choice of lifts.
kind: construction
field: Probabilistic graph theory
status: proved
checked: Codex checked the threshold induction and disagreement comparison. Gaussian isoperimetry is cited.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000088-unconditional-key-agreement-concrete/unconditional-key-agreement-concrete.pdf §17.2, construction and Lemma 17.4, pp. 54–55
found: 2026-12-22
---

## Statement

**PROVED** (§17.2). Split independent standard Gaussian coordinates into finitely many independent blocks, possibly with countably many coordinates each. Take finitely supported Borel Boolean functions $f$ of the coordinates. In a common fixed block order replace the dependence on block $i$ by
$$
 1\{z_i+\Phi^{-1}(\mathbb E_i f)>0\},
$$
where the mean is over that block alone in the current function, $\Phi$ is the standard Gaussian CDF with inverse endpoints infinite, and $z_i$ is a new common standard normal, independent across blocks. Denote the result by $f^*$. It is coordinatewise nondecreasing and has the same mean. Input permutations within blocks give identical outputs. Simultaneously for every finite subfamily,
$$
 \Pr(\text{the }f^*\text{ disagree})\le\Pr(\text{the }f\text{ disagree}).
$$
If $2f-1$ is odd almost everywhere, so is $2f^*-1$.

Moreover if $\forall x,\forall\delta$ with $\|\delta_i\|\le u_i$, $f(x+\delta+h)\ge f(x)$ for a fixed finitely supported $h$ and nonnegative $u$, then
$f^*(z-u+(\|h_i\|)_i)\ge f^*(z)$.

## Why it works

**CHECKED**. A half-line of a given Gaussian mass preserves conditional means and inclusions. Symmetrize the pointwise maximum and minimum as well. They still bracket all the functions, and their expected difference is the original disagreement probability. Block permutations disappear when their block is integrated. In a universal cover group independent variables by their images downstairs and type. Deck transformations only permute variables inside blocks, so any lifted representative gives the same rule. Compare a whole local family using lifts around one common vertex.

For shifts, the new section translated back by $h_i$ contains the old section enlarged by a radius $u_i$. **CITED** Gaussian isoperimetry increases the normal quantile by at least $u_i$ on enlargement, and the half-space translation bound limits the cost of translating back to $\|h_i\|$. Iterate the threshold comparison.

## Limits

**CHECKED**. The new majority variable may cease to equal the majority of the new inputs. Independent fair bits in a single block all become the same threshold bit. This destroys independence and can increase agreement all the way to one. Use this only for inequalities having the correct direction.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, failed as a direct comparison of periodic partition functions. Thresholding can merge independent labels at once, with no accounting for the change of normalization. Test two independent fair labels in one block.
- Extremal graph bisection (2026-12-22) — **PROVED** for the descent step in the paper. Bound local sign disagreements on a regular tree, then handle balance separately with [compensating shifts](shift-holder.md).
