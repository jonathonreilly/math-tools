---
name: Mellin subtraction when the leading response can vanish
does: Compute power and logarithmic coefficients with uniform errors through directions of zero leading response.
use_when: Expanding a logarithm under a radial integral creates divergences and the angular leading term has no positive lower bound.
kind: multiscale
field: Asymptotic analysis of pressure integrals
status: proved
checked: CHECKED by Codex for the scalar kernel by continuation strip by strip and a direct solvable sign test.
source: https://doi.org/10.5281/zenodo.25650043 §4, Theorem 4.2, pp. 18–19
found: 2026-12-26
---

## Statement

**PROVED** for the source polarizations. **CHECKED** scalar version with explicit hypotheses. Let $N\ge2$ be an integer, $M>0$, and $\theta$ have finite positive measure $\nu$. Let $\Pi(x,\theta)$ be measurable, nonnegative, positive for $0<x\le M$, and $C^{N-1}$ in $x$ on $[0,M]$ with the function and these derivatives uniformly bounded. No positive lower bound on $\Pi(0,\theta)$ is required. For $a\downarrow0$ define
$$
I(a)=\tfrac12\int d\nu\int_0^M x\{\log(1+a\Pi/x)-a\Pi/x\}\,dx,\quad
C_n(s)=\int [x^{n-2}]\Pi(x,\theta)^s\,d\nu,
$$
$$
F_n=\tfrac12\int d\nu\,\operatorname{FP}\int_0^M x^{1-n}\Pi(x,\theta)^n\,dx .
$$
Here $[x^j]$ is the Taylor coefficient at zero, defined for $s$ near $n$. At a zero base take the continuous extension from $x>0$. For the finite part integrate from $\epsilon$ and drop all divergent powers and logarithms of $\epsilon$, keeping the constant. Then
$$
I(a)=\sum_{n=2}^N\frac{(-1)^{n+1}a^n}{n}
\left(F_n-\tfrac12 C_n'(n)+\frac{C_n(n)}{2n}-\tfrac12 C_n(n)\log a\right)+O(a^{N+1/2}).
$$

## Why it works

**CHECKED.** Integrate $\pi a^s/(s\sin\pi s)$ times $\tfrac12\int d\nu\int_0^M x^{1-s}\Pi^s dx$ upwards on $1<\Re s<2$ with measure $ds/(2\pi i)$ by Mellin inversion. For $j=2,\ldots,N$, in $j-1<\Re s<j+1$ subtract through Taylor degree $j-2$ in $\Pi^s$ and integrate the polynomial explicitly. On closed substrips the weighted remainder is bounded by
$$
C(1+|s|)^{j-1}x^{j-\Re s}.
$$
The derivatives contain powers $\Pi^{s-\ell}$ with $\ell\le j-1$, all of positive real exponent. Thus no reciprocal of the endpoint strength occurs. Consecutive continuations agree on overlaps.

At $n$ the exceptional term is $-C_n(s)M^{n-s}/(2(s-n))$. The radial factor has residue $-C_n(n)/2$ and constant $F_n-C_n'(n)/2$. Shift right to $N+1/2$ and subtract the residues of the product. Exponential decay of the reciprocal sine controls the new line. For $\Pi=1$, $M=1$ and unit parameter mass, direct differentiation gives $I'=-a\log((1+a)/a)/2$, confirming $a^2(\log a/4-1/8)$ at leading order.

## Limits

Apply this to the positive small-radius piece only. The rest of the integral and any vacuum subtraction require separate estimates. Constants can depend on $N$, $M$, the measure and derivative bounds. The argument gives a finite-order expansion. I did not verify the physical response formulas or the high-order numerical tables.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED untested as a perturbative subtraction. For a proposed radial determinant term, vary the box and cutoff first and test the derivative bounds near zero modes. Growth with the cutoff or loss of positivity defeats the stated uniform application. An Abelian determinant can pass this test. It gives no control of a nonperturbative mass.
