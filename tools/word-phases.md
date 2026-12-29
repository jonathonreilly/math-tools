---
name: Recovering modular positions from local block cuts
does: Give long nonzero word classes intrinsic start and end residues that obstruct concatenation.
use_when: Short rewrites can change a parsing locally but every long surviving subword has recognizable internal cuts.
kind: algebraic
field: Graded word algebras
status: proved
checked: CHECKED by Codex by rederiving the offset identity and the unchanged-flank threshold. Existence of the self-simulating rule tables was not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/residually-finite-torsion.pdf §2, extraction of phases (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/build/sections/ring-phases.tex#L35-L231) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-periodic-group-September-23-2026/paper.pdf §2, hierarchy and token normalization (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-periodic-group-September-23-2026/build/sections/finite-rules.tex#L904-L1047)
found: 2026-12-28
---

## Statement

PROVED. Consider levels $0,\ldots,d+1$ of associative word algebras over a field with homogeneous word replacements and word-zero relations, of lengths at most $k$. A nonzero word class is a replacement component containing no word with a zero substring. For $0\le j\le d$ assume:

- A length-$L_j$ substitution from level $j+1$ induces an algebra homomorphism. Here $L_j\ge2$.
- Cuts are just before letters in a fixed subset, using only letters present. Each nonzero word of length at least $T_j$ has a prefix before the first cut and suffix from the last cut, each of length at most $B_j$. Each complete token $t$ between consecutive cuts has a fixed nonempty upper word $u_t$ such that $|t|=L_j|u_t|$ and $[t]=[E_j(u_t)]$.

Set $n_{d+1}=1$, $n_j=\max(1,T_j,2B_j+L_jn_{j+1})$, $N=2n_0+k$, $L=\prod_{j=0}^d L_j$. Every nonzero word of length $\ge N$ has a class-invariant phase $\sigma(w)\bmod L$ with $\sigma(v)=\sigma(w)+b$ for every subword $v$ of length $\ge N$ at offset $b$. Thus if $u,v$ meet the threshold, $uv\ne0$ requires $\tau(u)=\sigma(v)$, where $\tau(w)=\sigma(w)+|w|$.

## Why it works

CHECKED. Ignore replacement invariance first. Concatenate $u_t$ for complete tokens to get $U(w)$. Its length is at least $n_{j+1}$, and it cannot be zero since its image between the end pieces equals the nonzero class. Starting modulo one upstairs, set
$$\sigma_j(w)=L_j\sigma_{j+1}(U(w))-|p_w|.$$
For a subword, complete tokens form a consecutive subsequence. If its upper offset is $a$, then $b+|p_v|=|p_w|+L_ja$. This proves the subword law by downward induction. Each length-preserving replacement inside a word of length $N$ or more leaves a common flank of length at least $n_0$ at the same offset. Read the phase there and chain the equalities.

## Limits

Use the same normalization at every occurrence of a given literal token. A boundary-dependent cut could shift every token. No nonzero-preservation hypothesis on the substitution is needed in this direction. Odd block sizes matter for later coprime detection, not phase extraction.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. Generic Wilson transfer coefficients do not satisfy the exact zero rule for mismatched phases.
