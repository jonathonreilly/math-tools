---
name: Isotropic cubic perturbation of a Frobenius test
does: Keep independent cubic coefficients invisible to pair contractions while detecting a long signed product.
use_when: Relations constrain handles and symmetric contractions, but the candidate alternates only within prescribed colors.
kind: counterexample
field: Tautological relations and tensor algebra
status: proved
checked: Codex checked the super signs, handle, dimension obstruction and nonzero stabilizer factor.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-high-arity-counterexample-to-Pixton-completeness-in-Chow-September-24-2026/paper.pdf §2 corrected cubic and §3, especially the first and last two subsections
found: 2026-12-26
---

## Statement

**PROVED.** Let $g\ge2$. Over $R=\Lambda_{\mathbb Q}(\theta_{ijk}:1\le i<j<k\le g)$ with odd generators extended by alternation, take even $1,e$ and odd $a_i,b_i$ for $1\le i\le g$. Give the free supermodule a unit $1$, trace $\int e=1$ zero on other basis vectors, and supercommutative products
\[
 e^2=ea_i=eb_i=b_ib_j=0,\quad a_i b_j=\delta_{ij}e,
 \qquad a_i a_j=-\sum_k\theta_{ijk} b_k.
\]
This is a Frobenius algebra with handle $\mu\Delta(1)=(2-2g)e$, where $\Delta$ is adjoint to multiplication. On odd inputs, full alternation of any product of $s$ trace pairings and $u$ trace cubics vanishes for $s+3u>g$.

In contrast, concatenate all increasing triples of colors, in lexicographic order. Put a coproduct $\Delta_3(1)$ on each block, adjoint to triple multiplication. Sum over permutations preserving the color word with their ordinary signs, permuting tensor slots by the super rule. Pairing this tensor with the corresponding word of $a_i$ gives
\[
 \pm\left(\binom{g-1}{2}!\right)^g\prod_{i<j<k}\theta_{ijk}\ne0.
\]

## Why it works

**CHECKED.** Moving $a_i$ through an odd coefficient changes sign. Both associations of three $a$'s give $\theta_{ijk}e$. All other triples of odd basis elements vanish, and every fourth odd input kills the product. Pairing is symplectic on the odd part and hyperbolic on the even part. No trace contraction uses two $a$'s, so the handle still counts two even and $2g$ negative odd channels. Each pair uses one $a$ coordinate and each cubic three. Full alternation exhausts the $g$ available coordinates. A color stabilizer instead supplies a second sign from the odd word, leaving identical ordered terms.

**PROVED — Graph use.** In 053 discard graphs except trees with a single genus-$g$ root. Integrate rational branches in top degree and duplicate root slots by coproduct. Undecorated blocks with odd inputs can only be pairs and triples. For symmetric all-one recipes with $m=2s+3u$ labels and degree $r=s+2u$, admissibility forces $3r-m=s+3u>g$. Self-intersection uses the negative handle sign. Bridge corrections are invisible to this test.

## Limits

This gives a formal separating test. Geometric vanishing requires a different argument. **CITED.** The full application uses stability of the original Pixton span under gluing and forgetting. I did not audit every pullback or the untruncated zero-leg identity. Ordinary commuting scalar replacements of the odd generators invalidate the signs.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested as a falsifier.** Try an extra cubic channel against a finite proposed set of trace identities. The first check is compatibility with positive reflection pairings. A nonzero self-adjoint square-zero element cannot act on a positive Hilbert space, since its squared norm on every vector is zero. This model alone cannot test the full Wilson assumptions.
