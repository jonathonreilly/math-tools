---
name: Rational descent by matching finite jets
does: Descends a formal nonlinear solution through a linear retraction by realigning the known solution before each projection.
use_when: A symmetry matches partial solutions and the next unknown coefficient enters the equations linearly.
kind: construction
field: Drinfeld associators
status: proved
checked: Codex proved the affine recursion and checked why projecting an entire series can fail.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/drinfeld-kohno-associators.html §4, EA 6.45–6.47 and 6.53, §5, EA 3.62
found: 2026-12-28
---

## Statement

**PROVED** in [EA 6.53](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/drinfeld-kohno-associators-background.html) for a chord-diagram associator over a commutative $\mathbb Q$-algebra with a $\mathbb Q$-linear map back sending $1$ to $1$.

**CHECKED** general form. Let $k$ be a field, $R$ a commutative $k$-algebra with a $k$-linear retraction $\rho:R\to k$. Unknowns are sequences in finite-dimensional $k$-spaces with prescribed rational (over $k$) constant term. Require a system through degree $n$ to be the system through $n-1$ plus affine-linear equations on degree $n$ with coefficients over $k$ once the lower data are over $k$. Assume satisfying all finite systems suffices. Fix one full solution over $R$. Suppose for every partial $k$-solution through $n-1$ starting at that constant term a symmetry of full solutions over $R$ can make the fixed solution agree with the prefix. Then a full solution over $k$ exists.

## Why it works

Match the prefix, read the next coefficient of the transformed solution, and apply $\rho$ to it. The known right side is unchanged and the linear operator commutes with coefficient projection. Hence the new prefix still solves its equations. Repeat with a fresh alignment. No convergence of the chosen symmetries is needed.

The paper's symmetry is a two-strand twist fixed under interchange with unit deletions. The first mismatch of two associators solves linearized equations. **CITED** the one-degree primitive and matching lemmas for those equations. They do the work of making an arbitrary rational prefix extendible.

## Limits

**CHECKED** with $R=\mathbb Q(\sqrt2)$, averaging the conjugates sends $\sqrt2$ to zero and its square to two. For $y=x^2$, $x=\sqrt2\,t$, projecting the whole solution violates the degree-two equation. A linear map fixing one cannot replace matching. Formal existence gives neither analytic convergence nor bounds on correction norms.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, untested for short distances only.** To compare renormalization choices, first ask whether a discrepancy at the first unmatched order lies in the image of allowed finite field redefinitions while retaining Ward identities. A nonzero class in the cokernel kills the alignment premise. Even formal agreement cannot see effects flat at zero coupling, so this is outside the gap shortlist.
