---
name: Positive divisor weights with logarithmic oscillation
does: Perturbs cumulative power weights by a cosine without losing positivity after Möbius inversion.
use_when: A fractional cover is too expensive in a power moment and its divisibility constraints must survive a signed correction.
kind: construction
field: Multiplicative combinatorics
status: proved
checked: Codex checked the local phase inequality and factorization with a general normalization
source: https://arxiv.org/pdf/2612.36937v1 §9, (14)–(15), pp. 16–18
found: 2026-12-28
---

## Statement

PROVED mechanism. Fix \(n\ge1\) integral, \(d,\rho,C>0,\ 0\le u<1,\ \theta\in\mathbb R\). Let \(B\) be real multiplicative, \(B(1)=1\), and for each \(\ell^j\mid n\), prime \(\ell,\ j\ge1\), require
\[
 |B(\ell^j)-\ell^{-\rho-i\theta}B(\ell^{j-1})|\le1-\ell^{-\rho}.
\]
Put \(V(t)=(d/t)^\rho[1+u B(n/t)\cos(\theta\log(d/t))]/C\) on divisors of \(n\). Then \(w_e=\sum_{e\mid k\mid n}\mu(k/e)V(k)>0\) and \(\sum_{t\mid e\mid n}w_e=V(t)\), where \(\mu\) denotes the Möbius function. In particular these weights cover every \(t\) with \(V(t)\ge1\).

## Why it works

CHECKED. Divide \(w_e\) by \((d/e)^\rho C^{-1}\prod_{\ell\mid n/e}(1-\ell^{-\rho})\). The result is one plus \(u\) times the real part of a unit phase times the product of the displayed normalized differences for exact powers in \(n/e\).

To build the amplitude take \(q=\ell^{-\rho},\ z=\theta^2(\log\ell)^2 q/(1-q)^2,\ \kappa=41/40\), and \(B(\ell^j)=1-\kappa z(1-q^j)/2\). If \(\theta^2/\rho^2\le0.087\), then \(z\le0.087\) by \(\sinh x\ge x\). The normalized squared modulus is at most \((1-\kappa z/2)^2+z\le1\) using \(2(1-\cos x)\le x^2\) and \(\kappa^2 z/4\le\kappa-1\).

## Limits

Positivity is separate from coverage. A safe but possibly expensive choice is \(C=1-u\) for \(t\le d\) when \(|B|\le1\). The paper optimizes this. I did not verify its full Fourier majorant or numerical comparison at the prime threshold.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Untested. For positive contributions classified by winding divisors one might choose a common majorant with cheaper moments. First check nonnegative, non-overcounted weights for a single winding type. Signed character expansions need not admit these.
