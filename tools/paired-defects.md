---
name: Pairing polar and compact defects in a gluing lattice
does: Force a large kernel on a compact coordinate from a rank bound on its paired polar coordinate.
use_when: A global map must respect a discrete subspace while one coordinate of its source is compact.
kind: construction
field: Homotopy theory and linearly topologized vector spaces
status: proved
checked: CHECKED here by quotient injection, rank-nullity and compact-discrete intersection
source: [Family 319, §5, simultaneous defect pairs and global maps, §6, dual detection](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Counterexamples-to-the-Hahn-Wilson-conjecture-at-height-two-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED mechanism in the Laurent setting. CHECKED abstract version. Over a finite field let $E=Q\oplus K$ be a Hausdorff topological vector space with compact open subspace $C$. Suppose $(q_i,0)$ are independent modulo $C$ and $(0,k_i)\in C$. There is a closed discrete cocompact subspace $\mathcal L$ complementary to $C$ containing every $(q_i,k_i)$. Let $A:E\to E'$ be continuous linear to another Hausdorff topological vector space with $A\mathcal L$ contained in a closed discrete subspace $D$. Choose compact open $C'\subset E'$ containing all $A(0,k_i)$.

For any finite list $I$ of $m$ pairs whose $k_i$ are independent modulo a subspace $K_N$, if the $A(q_i,0)$ have rank at most $r$ modulo $C'$, there is a subspace of the paired span killed by $A$ whose projection to $K/K_N$ has dimension at least
$m-r-\dim(D\cap C')$.

## Why it works

CHECKED. Extend the quotient classes to a basis of $E/C$ and lift with the prescribed pairs. Its span meets every open coset exactly once, making it discrete and closed, and the quotient is an image of $C$. Modulo $C'$ the paired images have just their polar rank. Inside $C'$ their remaining rank is bounded by the finite intersection with $D$. Projection on the kernel preserves dimension by independence. To pair two lists controlled by different increasing precision costs, sort each by its own cost. Exactly the smaller of the two cumulative counts passes both cutoffs.

## Limits

The target compact space and hence its rank loss must stay fixed as precision grows. Continuous maps need not preserve a discrete lattice. In the paper the lattice comes from an open piece, and kernel growth above $N^{1/3}$ defeats an independent joint-kernel bound. I did not check the construction of the full infinite operation.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, no direct use seen. Compactness over a finite field supplies an exact finite rank loss. A compact ball in a real normed space would not supply the same linear-subspace argument.
