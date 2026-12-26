---
name: Tagging a contact cluster to diagonalize exchanges
does: Replaces a sum of bosonic contact projections by a Gram operator with explicit signed oscillator factors.
use_when: The ground space is large but contacts impose equality of particle coordinates in a holomorphic Gaussian space.
kind: comparison
field: Fractional quantum Hall Hamiltonians
status: proved
checked: Codex · Derived the exchange substitution for arbitrary cluster size and the four-body gap on the plane. No verification of the large-system certificates.
source: https://arxiv.org/abs/2612.41373 pp. 18–20, (30)–(41), and §IV A, (67)
found: 2026-12-26
---

## Statement

**PROVED for triples.** Work with symmetric holomorphic polynomials in $N\ge3$ variables in the Bargmann norm, with orthogonal monomials of squared norm $\prod_i\alpha_i!$. For $m=3$, let $H$ sum over $m$-subsets the operations of replacing their coordinates by their common average. Set $C=\binom Nm$ and
\[
 Bf(z;t)=\sqrt C\, f(z,t/\sqrt m,\ldots,t/\sqrt m)
\]
with $N-m$ spectator variables $z$. Then $H=B^*B$. In each homogeneous degree its positive eigenvalues with multiplicity are precisely those of $BB^*$ off $\ker B^*$.

**CHECKED extension to $2\le m\le N$.** For a spectator subset $J$ of size $b\ge1$ write $x=\sum_{j\in J}z_j/\sqrt b$, $r_J=(\sqrt m\,x-\sqrt b\,t)/\sqrt{m+b}$. Let $P_J$ set the internal relative coordinates of $J$ to zero and let $N_{r_J}$ count powers of $r_J$ in orthogonal coordinates. On the space symmetric in the spectators,
\[
 BB^*=I+\sum_{b=1}^{\min(m,N-m)}\binom mb
 \sum_{|J|=b}P_J(-b/m)^{N_{r_J}}.
\]
For $b=m$ the summand acts as $P_J$ on the image of $B$.

## Why it works

**CHECKED.** In orthogonal coordinates evaluation at zero in the relative variables is vacuum extraction. Restoring their vacuum and averaging over placements gives $B^*g=C^{-1/2}\sum_{|A|=m}g(z_{\widehat A};\sum_{i\in A}z_i/\sqrt m)$. For $b$ exchanged particles the $\binom mb$ choices give the same term. All incoming spectator slots are evaluated at $t/\sqrt m$. Their relative coordinates vanish, and
\[
 (x,t)\longmapsto(\sqrt{b/m}\,t,\ \sqrt{b/m}\,x+(1-b/m)t).
\]
This fixes the joint center and sends $r_J$ to $-(b/m)r_J$. Two entire collapsed clusters can be interchanged by symmetry in the original variables. At $m=3,N=4$ the eigenvalues are $1+3(-1/3)^q$. Degree one in the relative oscillator is null and the smallest positive value is $8/9$ at $q=3$.

## Limits

A contact on a subset need not preserve the fully symmetric space by itself. Keep the full sum. Different $J$ do not generally diagonalize together. Odd pair degrees for triples still have negative sign and there are quadratically many pairs. The exchange formula alone proves no uniform gap.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A Wilson contact would need an isometric extraction with a controlled return on overlaps. Already two adjacent plaquettes share group variables without a Gaussian relative oscillator.
- Quantum Hall gap problem (2026-12-26) — **ARGUED, open.** At $m=4$ test whether the odd three-spectator terms can be absorbed uniformly by positive insertion Gram forms before seeking a system-size bound.
