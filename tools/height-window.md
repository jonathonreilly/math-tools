---
name: Exact squaring from approximate quadratic heights
does: Select the squared index of a uniquely coded representative by two fixed product comparisons.
use_when: A quadratic height has bounded additive log error and a fixed dilation enlarges the main term without enlarging that error.
kind: algebraic
field: Diophantine representations
status: proved
checked: CHECKED by Codex by expanding the six signed errors, checking the sign ambiguity and the initial bracket. Lean checks heightSignal for the log ratio expansion. The rank calculation and height theorem were not reverified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Single-fold-Diophantine-representations-September-24-2026/paper.pdf §4, representatives and square selection (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Single-fold-Diophantine-representations-September-24-2026/build/elliptic.tex#L174-L367)
found: 2026-12-28
---

## Statement

PROVED. Suppose $W_0=1$ and $W_j$ are positive integers with $|\log W_j-Aj^2|\le C$ for $j\ge1$, $A>2C\ge0$. Fix an integer $K$ with $6C<\log K<2A-6C$. Given $u\in\mathbb N$ choose $k\ge1$ by $W_k\le u+W_1<W_{k+1}$. For $r\ge1$,
$$ r=k^2 \quad\Longleftrightarrow\quad
 K^{-1}\le \frac{W_{2k}W_rW_1}{W_k^2W_{r+1}}\le K .$$
If there is one admissible code for each positive index, with uniquely witnessed polynomial tests over the naturals for admissibility and for the values $W_j,W_{j+1},W_{2j}$ from that code, then $g(u)=W_{k^2}$ has a polynomial graph with a unique complete witness, and $\log g(u)\sim(\log u)^2/A$.

## Why it works

CHECKED. Successive log gaps are positive. The log ratio is $2A(k^2-r)$ up to $6C$, counting the doubled error twice. The strict margins separate zero from every nonzero integer. This works at $u=0$ with $k=1$. Since $\log u\sim Ak^2$ at infinity the growth follows. Cross-multiply the comparisons and record unique integer slacks.

PROVED realization. On $y^2=x^3-25x$ the paper uses a generator $P$ modulo the finite torsion subgroup and the height of the reduced $x$-coordinate of a fixed even multiple annihilating torsion. CITED canonical-height comparison has bounded log error independent of that multiple, while $A$ scales quadratically. Maximize $x$ among torsion translates and choose positive $y$. Equal $x$ means equal or opposite points, and opposite points in a nonzero coset would imply torsion of twice the free part. The larger height at $Q\pm P$ gives the next index independently of sign. The indices themselves never enter the witness.

## Limits

Without complete uniqueness of the codes and subroutines the numerical separation only fixes the index. Existence of constants does not supply a small explicit polynomial. The input here is a rank-one infinite group over the rationals and a uniform height comparison.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. An integer-separated quadratic principal term with bounded absolute remainder is missing. A perturbative relative error would not provide the stated window.
