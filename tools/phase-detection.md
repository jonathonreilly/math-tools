---
name: Detecting a stable central kernel by coprime phase shifts
does: Upgrade eventual vanishing of a graded transfer to separation by finite degree truncations.
use_when: An element can be represented arbitrarily deep in a graded word algebra with compatible odd phase periods.
kind: rigidity
field: Algebraic K-theory
status: proved
checked: CHECKED by Codex for phase mismatch, the movable cut, the rank-one substitution and quantifier order. No independent proof of integral stabilization or of the companion hierarchy.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/residually-finite-torsion.pdf §§5–6, opposite roots and relocation (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/build/sections/long-entries.tex#L21-L228) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/residually-finite-torsion.pdf §6, transfer and separation (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/build/sections/detection.tex#L15-L252)
found: 2026-12-28
---

## Statement

PROVED. Let $R$ be a unital graded $\mathbb F_2$ word algebra on a finite alphabet with degree word length, $R_0=\mathbb F_2$, defined by length-preserving replacements and zero substrings of bounded length $\le k$. Surviving equivalence classes of words are a basis. For arbitrarily large odd $L$, assume there is $N\ge1$ and a start residue $\sigma$ modulo $L$ on surviving classes of length at least $N$, adding the offset on every such subword. Put $\tau(w)=\sigma(w)+|w|$. Then in the stable Steinberg group (countably many indices, finite words, root relations as in [shift-wrap](shift-wrap.md)),
$$\bigcap_{D\ge1}\ker\big(\mathrm{St}(R)\to\mathrm{St}(R/R_{\ge D})\big)=1,\qquad R_{\ge D}=\bigoplus_{j\ge D}R_j.$$

## Why it works

PROVED. An invisible $z$ has identity matrix by grading and trivial reduction at degree zero. Use one fixed word to choose a large odd phase period $L$ for which graded cyclic evaluation $W_z(C_L)=1$ by wrap removal. Also $z$ has 2-power order. **Only now** put $M\ge2N+k+1$ and use invisibility at $2M$. Each conjugated kernel root of degree at least $2M$ splits as a commutator through a spare coordinate outside the conjugator. Conjugation there acts by matrix multiplication on two rectangular strips. All resulting entries stay in $R_{\ge M}$, giving a representative made of long words.

Move each root $x_{ij}(w)$ to $x_{(i,\sigma(w)),(j,\tau(w))}(w)$. To justify this upstairs use substitutions $w\mapsto u_{\sigma(w)}v_{\tau(w)}w$ on the tail with numerical columns and rows satisfying $v_su_s=1$. These preserve products by phase matching. Start with all columns and rows supported at zero. Add basis row $e_s^*$ for $s\ne0$ to row $v_s=e_0^*$. The extra factors lie in a faithful strip. Conjugate by the matrix of these rows to get all-ones columns and coordinate rows. Delete the factors with wrong source phase.

The deletion uses a special lemma. For $ca=0$ a spare index gives
$$[x_{ij}(ab),x_{ji}(c)]=[x_{ih}(a),x_{hi}(bc)].$$
With mismatched outside phases a cut between two pieces of lengths at least $N$ can thus move. Some legal cut avoids any one rewrite since at most $k-1$ cuts straddle it. A zero substring then kills the commutator, or else it depends only on the concatenated class and the first index, giving a diagonal correction. Wrong-source, right-target generators including these diagonals commute, are involutions and are normalized by correct roots. Their matrix additions multiply to zero and are independent by the word basis. Hence deletion leaves no invisible error.

CHECKED. In cyclic evaluation the relocated roots occur with every common offset. At unequal offsets a matching coordinate forces mismatched unshifted phases, hence zero product. For opposite roots use the moving-cut zero case in addition. Different offsets commute. Each offset copy equals $z$ by stable centrality under coordinate permutations, giving $1=W_z(C_L)=z^L$. Coprimality finishes.

## Limits

One cannot choose $L$ from the long representative after fixing its required length. Zero matrix commutators alone need not imply commutation in the lift. Returning to rank twelve uses the paper’s integral stability theorem with additional ring hypotheses. Finiteness of the truncated Steinberg groups there uses centrality, perfectness and Schur’s theorem (CITED).

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. Finite central charge alone does not give compatible phase grading of long words, or eliminate neutral excitations.
