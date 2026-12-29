---
name: Two exact counts inside one permanent
does: Realize a bivariate diagonal coefficient as one affine permanent of linear size.
use_when: Interpolation would require adding many independent copies of a matching polynomial.
kind: construction
field: Algebraic complexity
status: proved
checked: CHECKED by Codex by classifying the six balanced boundary cases and recounting dimensions and factorials.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-cubic-lower-bound-for-border-determinantal-complexity-of-the-permanent-September-24-2026/A-cubic-lower-bound-for-border-determinantal-complexity-of-the-permanent-September-24-2026.pdf §3, coefficient projection.
found: 2026-12-26
---

## Statement

PROVED · Let \(k\ge1,\ 0\le q\le\lfloor k/2\rfloor\) be integers, \(X\) an indeterminate \(k\times k\) matrix and \(D=\operatorname{diag}(\theta_i)\) any complex diagonal. For every integer \(m\ge11k-2q\) there is an affine matrix \(A(X)\) of size \(m\) with
\[
 \operatorname{per} A(X)=(-2)^{2k}((k-q)!)^4
 [s^qt^q]\operatorname{per}(X+sI+tD).
\]
Homogenizing each entry multiplies the right side by \(z^{m-k+2q}\).

## Why it works

PROVED · Give the main bipartite graph two extra diagonal choices of weights \(1,\theta_i\). For each color separately use a gate with \(k\) original rows and columns joined diagonally, and \(h=k-q\) extra rows and columns joined completely across types, all weights one. Every matching selects \(q\) diagonals, with \((h!)^2\) completions per specified set.

Couple each extra main edge of weight \(w\) to its gate diagonal. Delete both and add three internal pairs with matrix
\[
 \begin{pmatrix}-1&-1&1\\-1&-1&1\\1&1&1\end{pmatrix}.
\]
For edge \(i=1,2\) connect its outer row to internal column \(i\), and internal row \(i\) to its outer column. All four weights are one except the main incoming weight \(-2w\).

CHECKED · Unbalanced interfaces have no completion. No external use gives permanent \(-2\). Any one incoming and one outgoing, even crossed, leaves permanent \(-1+1=0\). Full use leaves the bottom-right one and the weight \(-2w\). Hence both edges are effectively used together or omitted with common factor \(-2\). The size is \(k+2(k+h)+6k\). Pad by an identity block.

## Limits

Signed cancellation is essential. In characteristic two the multiplier vanishes. The paper specializes the integral coefficient polynomial before using the complex gadget, a distinction essential for its geometric argument.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A count of marked plaquettes needs a matching encoding first, and taking absolute weights already destroys the zero of a crossed interface.
