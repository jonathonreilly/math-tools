---
name: Equal-weight theta series without common zeros
does: Descend compatible modular identities from finitely many stabilizations of the same rank by a smooth division formula.
use_when: A single added positive lattice raises the weight enough but its theta series may vanish.
kind: construction
field: Arithmetic geometry
status: proved
checked: Codex checked the parity filter, Fourier inversion, Newton argument and division law. No verification of the integral-cycle specialization theorem.
source: https://github.com/fireflySentinel-experiments/wp-open-math-problem-llm-experiment/blob/912d4edc8afd0cdaffa56dc2e66c747b7f5a3202/kudla-modularity/paper/kudlamodular.pdf §9.1, (9.1)–(9.6), pp. 35–37
found: 2026-12-28
---

## Statement

**PROVED.** Fix $r\ge1$. Choose any positive common multiple $M$ of $1,\ldots,4^r$. Write $D_N=\{x\in\mathbb Z^N:\sum x_i\text{ even}\}$ and $D_N^+=D_N\cup(D_N+\mathbf1/2)$ for $8\mid N$. The positive even unimodular lattices $\Lambda_m=(D_{8m}^+)^{\oplus M/m}$, $1\le m\le4^r$, have rank $8M$. In every genus $1\le g\le r$ their theta series
$$
 t_m(\tau)=\sum_{Y\in\Lambda_m^g}\exp(\pi i\,\mathrm{tr}(Y^tY\tau)),\quad \tau=\tau^t,\quad\Im\tau>0
$$
have no common zero. Here the vectors form columns. For compatible smooth vector-valued numerators $A_m$ with $t_j A_m=t_m A_j$, the unique simultaneous quotient is $S=\sum_m\bar t_m A_m/\sum_m |t_m|^2$. Holomorphic numerators give a holomorphic quotient by local division.

## Why it works

**CHECKED.** The half-vector pairs integrally with $D_N$, has even norm squared, and the extension restores covolume one. Put $\theta_{ab}(\tau,z)=\sum_{y\in\mathbb Z^g+a/2}\exp(\pi i y^t\tau y+2\pi i y^t(z+b/2))$ for binary $a,b$. Filtering column parities gives the unreplicated series $2^{-g}\sum_{a,b}(\theta_{ab}(\tau,0)^8)^m$. The shift phase disappears since $8m$ is divisible by four.

If all $\theta_{0b}(\tau,0)$ vanished, evaluating
$\theta_{00}(\tau,z)^2=\sum_a\theta_{a0}(2\tau,0)\theta_{a0}(2\tau,2z)$
at $z=b/2$ would kill every squared coefficient by inversion of $((-1)^{a\cdot b})$. The identity follows by grouping the two indices by parity of their sum. Its left side cannot vanish identically since the unsquared series has constant coefficient one. Newton identities force some power sum among the first $4^g$ to survive. Direct sums raise it to a power.

## Limits

**PROVED** in §9 the same lower-genus property controls escaping reduced sequences by degeneration to a shorter initial block. This does not give a usable small rank or explicit conditioning constant. For arithmetic groups lacking a suitable topology the paper tests the compatibility identities against compactly supported parameter distributions upstairs. **ARGUED** the unrestricted arithmetic modularity theorem also needs §§3–8, including specialization of relations. This card verifies only division.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** For several auxiliary partition factors first test whether their quotient identities hold on every common refinement. If all factors inherit the same unmatched Wilson zero then smooth division fails there. No Wilson stabilizations with the required identity are known here.
- Kudla's arithmetic modularity problem (2026-12-28) · **PROVED** descent step in the manuscript assuming its restriction maps. This isolates one issue in extending stable-range formulas.
