---
name: Krawtchouk envelope from a Jacobi matrix
does: Control parity bias without replacement by a power bound and recover monotonicity and convexity above a root threshold.
use_when: Replacing sampling without replacement by independent signs loses accuracy near zero bias.
kind: bound
field: Orthogonal polynomials and probability
status: proved
checked: CHECKED by Codex by a determinant recurrence and paired-root factorization for arbitrary order.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000025-kem-from-constant-noise-lpn/tex/failure.tex#L109-L133 The score of the true symbol, Krawtchouk lemma
found: 2026-12-22
---

## Statement

**PROVED** in 000025 for order 27 with its large population. **CHECKED** general form. Draw \(w\ge1\) signs without replacement from \(n\ge w\) signs of mean \(b\). Their expected product is \(K_w(b)\) where \(K_0=1,\ K_1=b\) and
\[
 (n-j)K_{j+1}=nbK_j-jK_{j-1}\qquad(1\le j<w).
\]
Let \(u=4(w-1)/n<1\), \(c=\sqrt{u/(1-u)}\). For all real \(|b|\le1\),
\[
 |K_w(b)|\le\max(|b|,c)^w .
\]
On \([\sqrt u,1]\) the polynomial is nonnegative, nondecreasing and convex. One may replace \(c\) by any larger threshold.

## Why it works

Multiply a sample product by the population sum and split the terms according to whether the additional index was already drawn. After making the polynomials monic, the recurrence is that of principal determinants of a symmetric tridiagonal matrix with zero diagonal and off-diagonal entries \(\sqrt{j(n-j+1)}/n,\ 1\le j<w\). Its row sums in absolute value bound every root by \(\sqrt u\). Eigenvalues pair by changing alternate signs. Since \(K_w(1)=1\), factor it into \((b^2-r^2)/(1-r^2)\) for each root pair and an extra \(b\) for odd \(w\). Each factor is bounded in absolute value by \(\max(b^2,u/(1-u))\) and has nonnegative first two derivatives and value on the indicated positive interval. Multiply.

## Limits

The power bound is trivial for \(u\ge1/2\). Near zero it needs a floor, since \(K_2(0)=-1/(n-1)\). The signs can be fixed, but the sample must be uniform among sets of the prescribed size. The full numerical tail calculation was not checked.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** Test a proposed exchangeable center-sign approximation by checking whether adjacent and separated plaquette pairs have the same law conditional on the count. Geometry usually survives that conditioning. No such exchangeability has been proved here.
