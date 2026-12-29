---
name: Removing a coherent cube contribution from dispersion
does: Bound the residual second moment by matching a family of Poisson frequencies to an independently evaluated mixed term.
use_when: Off-diagonal terms have a coherent contribution at the same size as the proposed main term.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex for the Riesz constant, normalization and mixed-term cancellation, excluding the sieve estimates.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-unconditional-first-moment-for-cubic-Gauss-sums-September-25-2026/paper.pdf §2, comparison of Type I sums, §4, cubic frequencies and the mixed term, Appendix A, angular twists
found: 2026-12-26
---

## Statement

**PROVED.** Use primary elements $a,b\equiv1\bmod3$ of $\mathbb Z[\omega]$, $\omega=e^{2\pi i/3}$, norm $N=|\cdot|^2$, field trace $\operatorname{Tr}$ and ideal Möbius and divisor functions $\mu,\tau$. Write $\chi_b(v)$ for the cubic residue symbol, zero on nonunits modulo $b$, and
$$G(b)=(Nb)^{-1/2}\sum_{v\bmod b}\chi_b(v)e^{2\pi i\operatorname{Tr}(v/b)},\qquad c=(2\pi)^{2/3}/(3\Gamma(2/3)).$$
Let $AB\asymp X$, $X^{.32}\le B\ll X^{1/2}$, $H=B^2/A$, $L=\log X$. Take $W\ge0$ smooth radial on a fixed plane annulus with uniformly bounded derivatives. On $Nb\asymp B$ let $\beta$ have squarefree support and $|\beta_b|\le L^C\tau(b)^C$ for fixed $C$. Require the following.

- If $B>X^{.40}$, $\beta$ is the squarefree restriction of an ordered convolution of a bounded positive number of prime sequences with separate smooth weights $w_i(N\pi_i/F_i)$, $\prod F_i\asymp B$, fixed compact supports in $(0,\infty)$, derivatives of every fixed order bounded by fixed log powers, all primes of norm at least $X^{c_0}$ for fixed $c_0>0$.
- For every fixed conductor and height log power and $D>0$, the sum of $\beta_b(Nb)^{it}$ against any nonprincipal cubic Hecke character in those conductor and $|t|$ ranges is $O_D(BL^{-D})$, also after imposing coprimality to any specified element of norm $X^{O(1)}$.

Set $S=\sum_b\beta_b(Nb)^{iu-1/6}$ and $F(a)=\sum_b\beta_b(Nb)^{iu}G(b)\overline{\chi_b(a)}$. For $|u|\le L^{O(1)}$ and any fixed $K>0$, take $C_r,C_g$ sufficiently large after fixing coefficient bounds. If supported $b$ have every prime norm $>L^{C_r}$ and $H\ge L^{C_g}$, then
$$\sum_a\mu^2(a)W(a/\sqrt A)\left|F(a)-c\overline{G(a)}(Na)^{-1/6}S\right|^2\ll ABH^{1/3}L^{-K}.$$

## Why it works

**PROVED.** Majorize only the positive square. Nonzero cube frequencies survive Poisson. Their leading contribution is the squared norm of the proposed model. Use the exact squarefree weight in the mixed term and $G(a)G(b)\overline{\chi_b(a)}=G(ab)$ to evaluate it by a different Type I calculation.

**CHECKED.** The map $z\mapsto z^3$ gives $|y|^{-4/3}/3$ after accounting for three preimages. The plane Fourier integral with trace pairing and area normalization $2/\sqrt3$ gives $(2\pi/(3\sqrt3))(2\pi)^{-2/3}\Gamma(1/3)/\Gamma(2/3)=c^2$ by reflection. The mixed term uses $G(a)$, hence the conjugation in the model. The three leading coefficients add to $1-2+1=0$. In general, $\|F\|^2\le M+e_1$, $\Re\langle F,g\rangle\ge M-e_2$, $\|g\|^2=M$ give $\|F-g\|^2\le e_1+2e_2$.

## Limits

This uses the earlier Dunn–Radziwiłł correction (CITED) with new exceptional moments. The metaplectic inputs, noncube estimates and all height ranges were not independently verified. A wrong phase can double the amplitude instead of canceling it. At small $H$ the source keeps a separate sparse estimate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing. Fit a rank-one trial to an actual half-period transfer kernel. Bound the positive square and the mixed overlap by different calculations. Reject if their relative mismatch grows with boundary volume. See the [four-rectangle test](../coverage.md#four-rectangle-test) for a sufficient error threshold.
- Patterson’s complementary moment conjecture (2026-12-26) — PROVED in the source for fixed powers prime to three other than $\pm1$. Nonzero multiples of three reduce to angular prime sums requiring a stronger input.
