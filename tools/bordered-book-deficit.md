---
name: Bordering common-neighbor deficits
does: Convert two book exclusions into an integer matrix square and spectral norm constraints.
use_when: Local pair slack is nonnegative but irregular degrees prevent simultaneous diagonalization.
kind: algebraic
field: Extremal graph theory
status: proved
checked: Unified border identity and integral spectral shift by Codex (hand check)
source: https://hexagonmath.org/2612.09523v1 §§2–3 and https://hexagonmath.org/2612.09524v1 §2
found: 2026-12-29
---

## Statement

PROVED for $k=23,24$ in the respective papers. CHECKED the following common identity for any integer $k\ge10$. In a red-blue complete graph on $n=2k+3$ vertices, suppose every red edge has at most 8 common red neighbors and every blue edge at most $k-9$ common blue neighbors. Let $A$ be red adjacency, $x_i=k-d_i$, $E_{ij}$ the appropriate bound minus the count, $E_{ii}=0$. Put $h=k-18$, $c=n+(h-1)^2$, $J={\bf1}{\bf1}^T$. Then
$$T=\begin{pmatrix}3-h&{\bf1}^T\\{\bf1}&2A-J+\mathrm{diag}(h-2x)\end{pmatrix},
\quad K=\begin{pmatrix}h-2&x^T\\x&E+\mathrm{diag}((h-1)x-x^2)\end{pmatrix},
\qquad T^2=cI-4K.$$
The squares of vectors and diagonal expressions are coordinatewise. Hence the matrices commute. For any integer $a$ with $a^2\equiv c\bmod4$, each eigenvalue $t$ of $T$ gives an algebraic integer $(t-a)/2$.

## Why it works

CHECKED. Off the diagonal $A^2_{ij}=k-10-x_i-x_j-(h-x_i-x_j)A_{ij}-E_{ij}$ by complement counting. Squaring the lower block cancels adjacency and offsets off diagonal after adding $J$ from the border. The mixed row is $-4x$ and the vertex diagonal is $n+(h-1-2x_i)^2$. For the matching eigenvalue $u$ of $K$, $X=(t-a)/2$ solves $X^2+aX+u+(a^2-c)/4=0$. Integrality follows by transitivity.

PROVED usage. Delete whole Galois orbits of exceptions. Over remaining eigenvalues with multiplicity, any integer polynomial $f$ nonzero there satisfies $\sum\log |f(X)|\ge0$ by the integer norm. Majorize logs by rational tangents to the log of $f^2$ divided by two. Combine with moments and bound polynomials intervalwise using Bernstein coefficients.

## Limits

An arbitrary fractional spectral measure need not respect the norm. Zero polynomial values require a separate branch. I did not replay either paper's finite exclusions or verify the Ramsey numbers. The general identity supplies no existence assertion.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No direct use seen. Continuous Wilson weights lack the integral spectrum constraint.
- Book Ramsey numbers (2026-12-29), ARGUED, open. Try nearby parameters with the border recomputed. Reject if the resulting slack has no small-support rows and its spectral relaxation remains feasible.
