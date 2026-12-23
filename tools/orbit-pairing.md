---
name: Pairing cyclic blocks by saturation of a size bound
does: Turn repeated coordinate characters in an isotropic subgroup into independently supported pairs of equal size.
use_when: A Fourier cancellation forces repetitions and a half-size condition leaves no room for multiplicity three.
kind: rigidity
field: Knot concordance and finite abelian groups
status: proved
checked: Codex checked the orbit length, sharp cardinality bounds and zero-extension argument. Twisted signature formulas not rederived.
source: https://hexagonmath.org/2612.05779v1 §6 Counting deck orbits and §7 paired summands
found: 2026-12-22
---

## Statement

PROVED in the deck-action setting. Let $n,\ell$ be distinct primes and $d_i>1$ powers of $\ell$. Write $C_d=(1/d)\mathbb Z/\mathbb Z$, $V_i=\{x\in C_{d_i}^n:\sum x_j=0\}$. Suppose $H=V\perp W$ is a finite abelian group with nonsingular symmetric pairing into $\mathbb Q/\mathbb Z$, $V=\bigoplus_iV_i$ nonempty. An automorphism preserves $V,W$, cyclically permuting the $n$ coordinates in each block. Let $N=N^\perp$ be invariant, $P$ its projection to $V$. Regard the coordinate restrictions $h_{ij}$ to $P$ as maps into $C_D$, $D=\max d_i$. Let $\Gamma\le(\mathbb Z/D)^\times$ have order coprime to $n$. If every nonzero $\Gamma$-class of coordinate maps occurs at least twice, the blocks split into pairs of equal modulus. On each pair $P$ is the full graph $x\mapsto a\Pi x$ for one unit from $\Gamma$ and a cyclic reindexing. The graphs vary independently and $N=P\oplus(N\cap W)$.

## Why it works

If $\sigma^kh=ah$ for a nonzero coordinate, $0<k<n$, cyclicity gives $a^nh=h$. Coprimality forces $ah=h$, then primeness gives $\sigma h=h$. Augmentation implies $nh=0$, impossible. Thus each nonzero block supplies $n$ distinct classes. Sharing one determines the whole block up to one scalar and shift. Group blocks sharing orbits and select the smallest modulus in each group $I$. Projection there is injective, so
$$|P|\le\prod_I(\min_{i\in I}d_i)^{n-1}\le\sqrt{|V|}.$$
But $K=N\cap W$ is isotropic, giving $|P|=|N|/|K|\ge\sqrt{|V|}$. Equality removes zero blocks, forces pairs and makes the projection onto representatives onto. Also $K=K^{\perp_W}$, so the $W$ component of any lift can be subtracted.

## Limits

Repeated individual values are insufficient. One needs repetitions of maps on the entire projected subgroup. The source obtains these from character independence and a separate odd-frequency projection for the prime 2. I did not verify the cover calculation, local jump formula or complete knot classification argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct application. A centre sector decomposition does not give a self-annihilating subgroup or repeated characters.
- ARGUED — natural for testing concordance relations among iterated cable knots outside the algebraic class, provided the required jump isolation can be shown.
