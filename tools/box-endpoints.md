---
name: Lex compression at both ends of a box
does: Decrease an upper shadow and the bottom slice while increasing the top slice, even for unsorted capacities.
use_when: Transfers from late to early coordinates are allowed up to individual caps and the two faces enter with opposite signs.
kind: counting
field: Extremal combinatorics
status: proved
checked: Codex · Checked the filling identity and enumerated 2,283 stable sets in 55 ordered boxes with work/slices.py.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Artinian-Lex-Plus-Powers-Betti-Theorem-September-23-2026/paper.pdf §6, shadows and end slices
found: 2026-12-27
---

## Statement

PROVED · Let $b_i$ be arbitrary positive integers, $1\le i\le r$. Fix a layer $B(d)=\{u\in\mathbb N^r:|u|=d,\ u_i\le b_i\}$ with zero allowed. Call $X\subseteq B(d)$ stable if every move $u\mapsto u+e_i-e_j$ with $i<j$ that stays in the box preserves membership. Write $X(s)$ for the slice at last coordinate $s$, $\partial X$ for all legal additions of one unit, and $Y$ for the $|X|$ lexicographically largest elements of $B(d)$. Then $\partial Y$ is also a lex prefix, and
$$
|\partial Y|\le|\partial X|,\qquad |Y(0)|\le |X(0)|,\qquad
|Y(b_r)|\ge |X(b_r)|.
$$
Consequently replacing each layer of a stable upward-closed set by that prefix preserves upward closure inside the box.

## Why it works

PROVED · The largest predecessor removes the last nonzero unit and is weakly order preserving. This proves prefix closure for the shadow. Induct on $r$ and compress each slice separately to $Z(s)$. By induction the new shadow of slice $s>0$ still fits in slice $s-1$, since both are prefixes. If $v$ is the first missing element at zero, no $(u,s)\in Z$ can fall below $(v,0)$. At the first difference $k$, fill available tail slots after $k$ from the last coordinate and put any surplus at $k$. The result is at most $v$, contrary to the zero slice being a prefix. This gives the bottom inequality. Reflect the complement by $u\mapsto b-u$ for the top inequality. Finally every shadow element with positive last coordinate descends by removing its last unit, by stability. Hence
$$
|\partial X|=|\partial'X(0)|+|X|-|X(b_r)|,
$$
where the prime suppresses the last coordinate. Apply induction to the first term.

CHECKED · The surplus before truncation at zero is $v_k-u_k-\sum_{k<j<r}(b_j-v_j)$. Equality with the full gap forces the tail of $v$ full. Direct enumeration tested all cap vectors in $\{1,2,3\}^r$ for $r\le3$ and $\{1,2\}^4$, including empty sets. See work/slices.log.

## Limits

Stability matters. With caps $(3,1)$ and $X=\{(0,1)\}$ the prefix $\{(1,0)\}$ has two successors instead of one. Its bottom slice is bigger. Sorting capacities is a different sufficient setting for the classical shadow comparison alone.

## Tried on

- Betti extremality (2026-12-27) — PROVED, §7 needs both face inequalities to compare submodules at one end and quotients at the other.
- Yang–Mills (2026-12-27) — ARGUED, no direct use. Even a two-edge singlet with equal spin labels loses invariance under transferring one unit to the other edge. Admissible labels fail stability.
