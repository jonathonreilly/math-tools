---
name: Sparse recoloring by literal event signatures
does: Combines many well-balanced words and a small number of exceptional event descriptions in a single random recoloring.
use_when: A union bound is affordable for common patterns only with rare flips and exceptional patterns prescribe repeated events.
kind: construction
field: Ramsey theory
status: proved
checked: CHECKED by Codex — derived the two event budgets and a stronger constant using half-open bands. The strengthened asymptotic conclusion is a hand deduction.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quantitative-Superexponential-Bounds-for-van-der-Waerden-Numbers-September-23-2026/paper.pdf §§3–7, outer coloring, sparse perturbation and digit product
found: 2026-12-27
---

## Statement

PROVED, abstracted. Let a finite set carry a bit $c(x)$ and a key $\kappa(x)$. Cover a family of length-$k$ words in these points by two classes. The first has at most $R$ words, each with at least $\gamma k$ occurrences of each bit. The second has at most $T$ distinct **literal** words of pairs $(c,\kappa)$. In either class any key occurs at most $m$ times in a word. For $0<p\le1/2$ a recoloring $c(x)\oplus E_{\kappa(x)}$ with no constant word exists if
$$2R p^{\gamma k/m}+2T(1-p)^{k/m}<1.$$
Here the $E$ are independent bits, one per key, with probability $p$ of a flip. The classes may overlap.

## Why it works

CHECKED. For a specified target bit, a balanced word prescribes at least $\gamma k/m$ particular flips. An exceptional word prescribes at least $k/m$ values, each costing at most $1-p$. Contradictory prescriptions have probability zero. Two equal literal signatures give one event. No independence between words or extra subset count is needed.

PROVED application. Use [the mesh](return-mesh.md) on $\mathbb Z/q^D$, $q$ the least power of a prime $k<P\le2k^2$ reaching $k^{ck/D}$. The paper proves such a prime exists for large $k$. A full cyclic label word has $2D$ scalar starts and steps. In each scalar use $\le3k^2 F$ comparisons, including wraps, for $F=k^2\lambda+O(k^3\log k)$ endpoints. Thus $\log T_{\rm glob}=O(D\log(k\lambda))=O(k^{3/10}\log k)$. For labels appearing at most $k/M$ times, distribute equal labels consecutively around as many rows as the maximum multiplicity. When at least $k/10$ positions are light each row contains distinct labels and has size $\ge M/10-1$. Their total event weight is $\le kT_{\rm glob}e^{-(M/10-1)/32}=o(1)$. Combine with [the local tests](anchored-patterns.md). Such words have at least $k/40$ of each bit. Otherwise long full blocks containing a heavy visit cover at least $4k/5$ positions, and give at least $k/10$ of each bit, or there is a global affine lift. This yields $R\le q^{2D}$ and by [norm-band](norm-band.md), $\log\max(1,T)=O(k^{9/10}\log k)=o(pk)$ for $p=k^{-1/20}$.

PROVED. With $m=4$, $\gamma=1/100$, $c=10^{-5}$ the paper obtains $W_r(k)>k^{ck\lfloor\log_2r\rfloor}$ for all sufficiently large $k$, uniformly for integers $r\ge2$. Here $W_r(k)$ is the least interval length forcing a constant $k$-term positive-step progression in any $r$-coloring. Color each base-$q^D$ digit by the cyclic coloring. At the first nonzero digit of the difference, division by that power of the base introduces no carry from below.

CHECKED extension. The displayed case counts actually give $\gamma=1/40$. Use $m=2$ from the half-open bands. The first log bound now has leading coefficient $2c-1/1600$ on $k\log k$. Take $c=1/4000$, giving $-1/8000$. The other cost $2D\log(2k^2)+\log2$ is lower order. This changes $\log q$ only by a fixed factor in the upper estimates, preserves the mesh floor relative to $q^{-D}$ and keeps $\log T=o(pk)$. Thus the argument gives the same conclusion with $1/4000$ in place of $10^{-5}$, with a possibly different absolute threshold. The [Lean check](../work/Checks.lean) verifies the same-side exclusion and cleared integer margin. This is a hand deduction from the manuscript, with no priority claim.

## Limits

Renaming keys within each word can conflate different events. An abstract equality pattern is insufficient. The probability must simultaneously make $\log R$ affordable against $\gamma k\log(1/p)/m$ and $\log T$ against $pk/m$. Neither the manuscript nor this check computes a practical threshold.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use seen. The existence of one good choice of signs does not bound a weighted sum over all signs in a partition function.
- Asymptotic growth of van der Waerden numbers (2026-12-27) · CHECKED · Improved the lower-bound constant in this construction. To increase the order of growth test first whether the logarithm of the affine-signature count still fits below $pk/m$. Open.
