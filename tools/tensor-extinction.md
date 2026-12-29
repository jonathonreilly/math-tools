---
name: Two-step simulation of tensor extinction
does: Turns vanishing times for a bounded bimodule complex into finite projective dimensions over a single ordinary algebra.
use_when: A derived tensor process is available but the question concerns ungraded modules.
kind: algebraic
field: Homological algebra
status: proved
checked: Codex · Checked the resolution orientation, shift sign and bar-degree lower bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-algebra-of-infinite-little-finitistic-dimension-September-23-2026/paper.pdf §5, ordinary simulation and §6, bar splitting and projective dimension
found: 2026-12-27
---

## Statement

PROVED · Let $B$ be finite-dimensional over $k$ with ordered primitive vertex idempotents, diagonal corners $k$ and nonzero off-diagonal paths only forward. Let $P$ be a bounded finite-dimensional $B$-bimodule complex, termwise projective on the right, supported in $[a,b]$ with $a\le0\le b$. For the paper's three-vertex $B$ (and by the same ordering argument any such $B$), construct $D$ of finite global dimension on both sides and an ordinary $D$-bimodule $X$ as below. On the first factor of $D$, $(X\otimes_D^{\mathbf L}-)^2\simeq P[b]\otimes_B^{\mathbf L}-$.

Consequently for a finite-dimensional left $B$-module $N$ surviving $m-1$ but killed by $m$ iterations of $P\otimes_B^{\mathbf L}-$, $m\ge1$, its inflation to $A=D\ltimes X$ satisfies $2m-2\le\operatorname{pd}_A N<\infty$. The algebra depends on $P$, not $N$ or $m$.

## Why it works

Let $C$ be the radical-square-zero chain $0\to\cdots\to l=b-a$ with paths composed right to left. Put $D=B\times(B\otimes C)$. Let $O$ go from the first factor to the second, vertex $i$ carrying $P^{a+i}$, arrows its differentials. In the reverse direction use $T=B\otimes W$ with $W$ the right simple at $l$. Set $X=O\oplus T$.

CHECKED · The resolution of $W$ runs through $\varepsilon_0 C,\ldots,\varepsilon_l C$ ending in degree zero. Tensoring gives $P^{b+n}$ in degree $n$ with differential $d_P$, identified with the shifted complex by $(-1)^{bn}$. For the extension with $X^2=0$, split the absolute bar complex computing $D\otimes_A^{\mathbf L}N$ by the number $r$ of $X$ letters. A face joining two such letters or acting by one on an endpoint is zero. Intervening bars compute derived tensor, giving summands $(X\otimes_D^{\mathbf L}-)^r(N)[r]$. A nonzero summand contributes in degree at most $-r$. If the iterates die, base changing further to $D/\operatorname{rad}D=A/\operatorname{rad}A$ gives bounded cohomology. This tensor kills the differentials of a minimal resolution and detects every nonzero projective term.

## Limits

The bar argument uses a field, inflation and the split square-zero product. Do not replace derived powers by ordinary powers. CITED · Minamoto–Yamaura give a stronger dimension formula. The useful additional operation is simulation by an ordinary bimodule. I did not independently check the full multibar sign convention.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. Square-zero multiplication removes entire interaction terms. Wilson link integration does not supply this splitting.
