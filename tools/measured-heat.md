---
name: Logarithmic curvature of off-diagonal heat flow
does: Bound logarithmic derivatives even when spectral coefficients change sign.
use_when: The semigroup preserves nonnegative functions and both endpoint profiles are nonnegative.
kind: bound
field: Analysis
status: proved
checked: Scan author checked the fractional-power counterexample. Source reports formalization only for finite matrices
source: [Abdul-Hadi, measured heat, main inequality and deficit](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/measured-heat.tex#L88-L275) [cycle estimate](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/measured-heat.tex#L516-L624) [The mesh corollary and scope](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/measured-heat.tex#L676-L793) [2026-12-19 L129–147](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L129-L147)
found: 2026-12-19
---

## Statement

For a strongly continuous self-adjoint positivity-preserving contraction semigroup on $L^2$ and nonnegative unit $u,v$, set $m(t)=\langle v,T_tu\rangle$, $\ell=\log m$. Wherever $t>0$ and $m>0$, $t^2\ell''+t\ell'-\ell\ge0$.

## Why it works

In the finite positive model evolve $f=T_su,g=T_{t-s}v$ and use $fg/m$ as probability. With $p=Lf/f$ differentiate $\sum fg\log(f/g)+2s^2(\sum fgp^2-m'')-2sm'$. The negative derivative per edge is $(a-b)\log(a/b)-2(a-b)^2/(a+b)+2(a-b-s(a+b)(p_i-p_j))^2/(a+b)$ for $a=g_if_j,b=g_jf_i$. Both the log remainder and the square are nonnegative. Endpoint entropy and variance give the deficit.

## Limits

For a mesh contraction $R$ keep an integer collar $R^{a/\epsilon}$ and Poissonize with $\exp(s(R-I)/\epsilon)$. Fractional powers may lose positivity. With path adjacency $B$ on three vertices the square root of $I+sB+s^3{\bf1}{\bf1}^\top$ has entry $13$ equal to $-s^2/8+O(s^3)$.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Rare endpoint displacement estimates need $\operatorname{Tr}R^{2a/\epsilon}\le M$ first at fixed volume. $\log M=O(P^3)$ could absorb $P^{-3/2}$ normalization. No uniform exchange of limits.
