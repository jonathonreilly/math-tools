---
name: Coset Plancherel with a cover by small subgroup types
does: Bound an entire Fourier matrix in Hilbert–Schmidt norm from complementary marginal caps.
use_when: Several quotient laws of the same positive measure are controlled and the subgroup projections cover each ambient representation.
kind: local-to-global
field: Finite group harmonic analysis
status: proved
checked: Recomputed the coset normalization, multiplicity accounting, convolution exponent and parity obstruction (Codex, by hand)
source: OpenAI 238 [§§2–3, Theorem 1.1 and central isotypic estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/From-partial-permutation-information-to-Fourier-bounds-September-26-2026/main.pdf) and OpenAI 238 [§6, eight-block orbit argument](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Optimal-order-mixing-of-the-Thorp-shuffle-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $f\ge0$ be a mass function of total mass $z\le1$ on a finite group $G$, $\widehat f(\rho)=\sum_g f(g)\rho(g)$. For $H\le G$ assume $f(gH)\le B/[G:H]$ for every left coset. If $P_{\rho,H,\tau}$ selects all copies of an irreducible $H$-type of dimension $a$ in unitary $\rho|_H$, then, writing $D_\rho=\dim\rho$ and using ordinary trace

$$
 \sum_{\rho\in\widehat G}D_\rho\|\widehat f(\rho)P_{\rho,H,\tau}\|_{\rm HS}^2
 \le Bza^2 .
$$

For $G=S_n$, partition the labels into $b\ge1$ nonempty blocks. Suppose this cap holds for each subgroup permuting one block and fixing its complement. For $u>0$ set $C_u=\sup_{m\ge1}\sum_{\tau\in\widehat{S_m}}(\dim\tau)^{-u}$. Then

$$
 \|\widehat f(\rho)\|_{\rm HS}^2\le bBz C_uD_\rho^{-1+(2+u)/b}.
$$

CITED here. Finiteness of $C_u$ and vanishing of the sum excluding trivial and sign as $m\to\infty$ are proved separately in the companion. I did not audit its tableau estimates.

## Why it works

CHECKED. Convolve on the right by $e(h)=a\overline{\chi_\tau(h)}/|H|$ on $H$, zero outside. This projects onto the stated copies. The squared counting norm on coset $Q$ is at most $f(Q)^2 a^2/|H|$ by the triangle inequality and character orthogonality. Sum, use $\sum f(Q)^2\le Bz/[G:H]$ and multiply by $|G|$ for Plancherel. More generally if a collection of such projections sums to at least $c I$ on a fixed $\rho$, the bound there is $z\sum B_i a_i^2/(cD_\rho)$. This trace argument needs no commutation once the cover is proved.

For blocks every product constituent has one degree at most $D_\rho^{1/b}$. Thus $c=1$ works, counting each small type once even with huge multiplicity. A single vector in a type moves in the image of $\operatorname{End}(\mathbb C^a)$ acting identically on all copies, giving the earlier orbit proof for operator norm. The central projection saves the cost of bounding the other columns separately.

## Limits

CHECKED. If the complement marginals have TV errors $\delta_i$, scale down each overfull coset to uniform mass and take the pointwise minimum over the resulting submeasures. It loses at most $\sum_i\delta_i$ with $B=1$. For eight blocks and $u=1$, two independent factors cost $D^{1-2(5/8)}=D^{-1/4}$ per nonsign, nontrivial irrep up to a common constant. For convergence also require vanishing discarded mass and sign bias. Uniform even permutations pass every complement test omitting at least two labels, yet keep parity forever.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing on a spatial slice. Replace subgroup types by low-spin projectors on disjoint groups of links and seek a lower frame bound on the transfer band that matters. Kill the unrestricted cover by a gauge-invariant spin network with high spin in every group, or the projected version by detecting such a mode in the low-energy band. Local gauge invariance alone acts trivially on physical states. No cap, band restriction or cutoff-uniform sum has been shown.
- Cutoff for the Thorp shuffle (2026-12-22). ARGUED, open here. Test whether a typical-time common trim can be made at a relative time window shrinking to zero. The two-factor argument spends a fixed fraction of the total time. That loss must disappear or be matched by a lower bound to locate cutoff.
