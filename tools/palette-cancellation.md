---
name: Permutation cancellation after lifting variable-length word tests
does: Prove nilpotence of every fixed matrix in a positive-degree ideal by moving weighted tests to larger alphabets.
use_when: Long words contain permutable runs and have bounded end pieces around a hierarchy of locally recognizable blocks.
kind: algebraic
field: Finitely presented algebras
status: proved
checked: CHECKED by Codex for permutation freeness, distinct segmentations, dimension growth and coefficient extraction. The self-simulating finite verifier was not independently audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-periodic-group-September-23-2026/paper.pdf §2, hierarchy hypotheses, §3, cancellation and coefficient extraction (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-periodic-group-September-23-2026/build/sections/cancellation.tex#L96-L302) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-periodic-group-September-23-2026/paper.pdf §3, automaton and termination (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-periodic-group-September-23-2026/build/sections/cancellation.tex#L303-L530)
found: 2026-12-28
---

## Statement

PROVED criterion. Over characteristic two take word algebras $A_j$ on finite alphabets $\Sigma_j$ given by equal-length replacements and zero substrings. Assume the following properties persist under extension of scalars.

1. Immediately before specified letters are cuts. Every sufficiently long surviving word decomposes into a bounded prefix before its first cut, complete tokens between successive cuts from a finite list, and a bounded suffix from its last cut. For each token $t$ fix an upper label $u_t$, $1\le|u_t|\le k$, with $|t|=L_j|u_t|$ and $[t]=E_j([u_t])$ for an algebra homomorphism $E_j:A_{j+1}\to A_j$ and integer $L_j\ge1$.
2. Every sufficiently long surviving word has a consecutive run of length $\ge q_j/100$ of letters agreeing except for distinct colors. Arbitrary adjacent swaps there preserve the class. The run can be selected from the color-erased word alone.
3. With fixed positive integers $k,c,h_0$, let $h_j=h_0D^j$, $D>1+2kc$ integral, $|\Sigma_j|\le2^{ch_j}$, $q_j=2^{h_j}$.

Then every finite square matrix over the positive-degree part of $A_0$ is nilpotent. If each level has a surviving letter and the substitutions preserve nonzero words with unbounded products of expansion lengths, the ideal itself is not nilpotent.

## Why it works

PROVED. Give finitely many identified chunks of lengths $1$ through $b$ weights in $M_d(K)$. Sum their ordered products tensored with word classes over all sequences spelling total length $n$. Keep different segmentations separate. If $q_j/100>b(d^2+3)$, in each surviving sequence permute all whole chunks inside the selected run. At most two straddle its ends, so more than $d^2$ remain. The erased run and packet endpoints are unchanged. First colors distinguish the chunks, making the permutation action free. The sum of matrix products over permutations is multilinear and alternating in characteristic two by pairing equal inputs. It vanishes in dimension $d^2$.

To reach this regime, a letter test passes up one level to a chunk test with labels $u_t$ and weights the original products on **literal** $t$. For fixed prefix and suffix the upper length is $(n-|p|-|s|)/L_j$. Summing all cut concatenations counts each nonzero word once. For the reverse conversion use states given by proper label prefixes, including the empty word. On reading a letter, extend with identity weight or return to empty with the completed chunk’s weight. Keep both options when available. The empty-to-empty block counts all segmentations. The dimension cost is at most $b|\Sigma_j|^bd$. After the initial conversion, upper lengths are bounded by $k$. The log base two of the squared dimension at incoming level $j$ is at most $O(j)+2kc h_j/(D-1)$, eventually less than $h_j$ by an unbounded margin. Descend through finitely many reductions.

CHECKED. Write $T=\sum A_i\otimes[v_i]$ with nonempty labels of lengths $\le b$. Use weights $zA_i$ over $K(z)$ to obtain length polynomials $P_n(z)$ vanishing for all large $n$. A vector-space basis shows polynomial coefficients inject after scalar extension. Then $T^a=\sum_{n=a}^{ab}[z^a]P_n(z)$, zero for large $a$.

## Limits

Nilpotence depends on the matrix. Survival of clean encodings proves infinitude separately. The paper needs internal rollback or a forced zero even for words with unfinished verification states. The construction does not justify a finite threshold uniform in matrix dimension.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · failed directly. With positive real weights even equal scalar matrices contribute $m!$ times the product, so the alternating cancellation disappears.
- Köthe’s conjecture (2026-12-28) · ARGUED · a sufficient test for the matrix-nil property in this family. A nil ring admitting the test cannot give a failure of matrix nilpotence. For other presentations first check stability of the chosen interval under unequal-length chunk permutations.
