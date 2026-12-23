---
name: Splitting a short lattice shell to place spectral zeros
does: Constructs flat tori whose spectral zeta zeros escape arbitrarily far to the left and right.
use_when: A proposed zero bound uses homogeneity with no quantitative separation of low eigenvalues.
kind: counterexample
field: Spectral geometry
status: proved
checked: CHECKED by Codex, shell count, tail scale and reflected centers by hand
source: https://arxiv.org/pdf/2612.33218v1#page=30 (§13, Theorem 13.1, pp. 30–32)
found: 2026-12-22
---

## Statement

PROVED. Take integer $N\ge12$, $Q=m^2+mn+2^{2/N}n^2$, and continue $Z(s)=\sum_{(m,n)\ne(0,0)}Q^{-s/2}$ from $\Re s>2$. This is the flat $2\pi$-periodic torus with inverse metric given by $Q$. Put $t_j=(2j+1)\pi N/\log2$ for $j\in\mathbb Z$. Each open unit disk centered at $N+it_j$ or $2-N+it_j$ contains one simple zero within $40N3^{-N/2}$ of its center. These exhaust the nonreal zeros for $\Re s\ge N-1$ or $\Re s\le3-N$.

## Why it works

CHECKED. The hexagonal radius $r=\max(|m|,|n|,|m+n|)$ has $6r$ sites and $Q\ge3r^2/4$. The first shell yields $2+4e^{-s\log2/N}$. With $p=(N-1)/2$, the rest is at most $3^{-p}(12+24/(2p-2))<\log2/N$ on the right. In $|\Re s-N|\le1$, relative to the closest center put $z=(s-N-it_j)\log2/N$. Then $2|1-e^{-z}|\ge |z|$ by $|\Im z|\le\pi$ and the half-angle formula. Apply Rouché and the reverse triangle inequality farther right. CITED Epstein reflection after determinant normalization exchanges $s$ and $2-s$ since the inverse form is a quarter-turn of the normalized form. Use conjugation for the height.

## Limits

The exponent is $-s/2$. Keeping the degeneracies but ignoring the small shell splitting destroys the cancellation. I did not rederive Poisson summation.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A useful warning for complex continuations based on spectral positivity, with no claim about real-axis clustering.
