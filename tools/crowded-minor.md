---
name: Product formula obstruction for common low-rank jet charts
does: Rule out independent columns if the same short Taylor description predicts them at many places.
use_when: A global nonzero minor and uniform local approximation are both available.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: none
source: [M17:175–234](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/build/main.tex#L175-L234), [Methods L272–276](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L272-L276)
found: 2026-12-19
---

## Statement

For a nonsingular $n$-square matrix over a number field, normalize absolute values and weights $d_v$ for the product formula. At selected archimedean places assume rank-$r_v$ approximation in spectral norm within $\epsilon_v$, and norm at most $B_v$. Elsewhere bound determinant modulus by $D_v$, one almost everywhere. Then $\prod_{\rm selected}(B_v^{r_v}\epsilon_v^{n-r_v})^{d_v}\prod_{\rm other}D_v^{d_v}\ge1$.

## Why it works

First force independent jets with a marked stabilizer. Every singular value after $r_v$ is at most the common approximation error. Multiply before taking the global comparison.

## Limits

Individual approximants with different spans give no rank deficit. A nonzero real determinant can be arbitrarily small.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. A diagonal with entries $e^{-L^3}$ defeats mere independence. A thermal application needs a lower bound with observation weight.
