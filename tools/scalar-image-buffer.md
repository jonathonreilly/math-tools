---
name: Directed implications from separate linear images
does: Encode acyclic monotone logic by equality of individual images of nonempty binary vector sets.
use_when: Equality constraints are symmetric but forcing a singleton should propagate in only one direction.
kind: logic
field: Constraint satisfaction
status: proved
checked: Codex verified all possible nonempty destination images and the two-copy contradiction.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Variable-dimension-Weisfeiler-Leman-equivalence-on-general-and-subcubic-graphs-September-25-2026/paper.pdf §3, circuit consistency | https://github.com/openai/math/blob/25d68c071b/preprints/The-complexity-of-identifying-a-graph-by-Weisfeiler-Leman-refinement-September-25-2026/paper.pdf §7, buffered connections | https://github.com/openai/math/blob/25d68c071b/preprints/Unconditional-time-lower-bounds-for-Weisfeiler-Leman-equivalence-September-25-2026/paper.pdf §4, directed circuit simulation
found: 2026-12-26
---

## Statement

PROVED. A finite acyclic network has scalar gates (true when seeded or reached by a true input), two-port AND gates (each port takes the OR of its incoming signals), and designated terminal scalar tests. Empty OR is false. Require nonempty subsets of $\mathbb F_2$ for scalars and of $\mathbb F_2^2$ for AND gates. Scalar input and output are identity. AND inputs are coordinates and output is their sum. Constrain a seed to $\{0\}$ and a test to $\{1\}$. For each connection introduce a fresh nonempty set of pairs $(z,z')$ and require
$$\mathrm{im}(o)=\mathrm{im}(z)=\mathrm{im}(z'),\qquad \mathrm{im}(z+z')=\mathrm{im}(s),$$
where $o,s$ are its output and input forms. Feasibility is equivalent to all tests being false.

## Why it works

PROVED. A zero singleton forces both buffer bits zero. Induct over true gates. Conversely set true scalar images to zero, false ones to full except for tests. At AND gates constrain only true ports to zero. A false source has full output. For any desired nonempty destination image $D$ use all pairs with sum in $D$.

CHECKED. For $D=\{0\},\{1\}$ these are respectively the diagonal and antidiagonal, both projecting fully. If a scalar is wired to itself twice, once with the sum flipped, full image still works. A point assignment would require the bit to equal both zero and one. With shifts $a,b,c$ on a single self-loop, a singleton is forced to $a+b+c$ by cancellation. This recovers the dependence on adjacent address pairs when the shifts have that form.

## Limits

The individual equalities must allow different supporting points. Joint comparisons defeat the construction. A false test used as a source would invalidate the witness above.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. The two-copy example gives a fast test for arguments inferring joint feasibility from separate marginals. It yields no information about a Gibbs weight.
