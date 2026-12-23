---
name: Low-degree matrix interpolation in relative rank
does: Represent any binary matrix table after tensor amplification by a low-degree polynomial plus a pointwise rank error.
use_when: An approximation may move its exceptional subspace with the input and extra identity factors are inexpensive.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex checked the field sum, nilpotent expansion and two rank losses by hand
source: Note 000065 [Lemma 11.2, p. 18](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000065-pke-from-planted-xor/pke-from-planted-xor.pdf)
found: 2026-12-22
---

## Statement

**PROVED** with the paper's bit parameters. **CHECKED** with the degree condition made explicit. Let $p=ah$, $a,h\ge1$, $h\le2^a$. Set $q=4^a$. Given any $f:\{0,1\}^p\to\mathbb F_2^{D\times D}$ and integer $k\ge0$, there is a multilinear matrix polynomial $P$ over $\mathbb F_2$ of degree at most $2k$ and size $N=D\,2^{2p}$, its coefficients linear in the table, such that for every $x$,
$$N^{-1}\operatorname{rank}(f(x)\otimes I_{2^{2p}}-P(x))\le4q\exp(-k^2/(2p)).$$

## Why it works

Embed $x$ as $h$ blocks in an $a$-dimensional binary subspace of $\mathbb F_q$. Interpolate $f$ there, degree $<2^a$ per block. For every $v\in\mathbb F_q^h$ the polynomial in $z$ at $x+zv$ has degree at most $h(2^a-1)<q-1$. Its sum over the field vanishes, including the constant term in characteristic two. Thus the nonzero $z$ terms sum to $f(x)$. Project entries linearly back to bits fixing one. Put the projected values on the diagonal blocks of $A$ indexed by the whole grid. With $X_x$ translation by $x$ and $S_z$ dilation by $z$,
$$f(x)\otimes I=\sum_{z\ne0} S_z^{-1} X_x A X_x S_z.$$

**CHECKED.** Choose coordinates so only $p$ bits translate. On each bit the swap is $I+\partial$ with $\partial e_0=e_0+e_1$ and $\partial(e_0+e_1)=0$. Expand $\prod_i(I+x_i\partial_i)$ and discard degrees above $k$. The tail sends weight $\ge(p-k)/2$ to weight $>(p+k)/2$ or zero, counting factors $e_0+e_1$. Low input and high output subspaces together cost at most $2e^{-k^2/(2p)}$ of the dimension by binomial tails. Telescope the two translations for each $z$ and reduce $x_i^2=x_i$.

## Limits

A pointwise relative-rank bound allows different exceptional spaces at every input. Amplification is exponential in $p$. No corresponding operator norm estimate and no formal replay.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, no direct use.** Real transfer spectra are sensitive to even a single large eigenvalue. A rank-one projector has vanishing relative rank and trace one. This kills a trace estimate from relative rank alone.
