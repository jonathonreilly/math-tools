---
name: Contraction from a randomly chosen separating shell
does: Turns a strict power gain in susceptibility and a local oscillation estimate into arbitrarily small transmission across one annulus.
use_when: Separated pin odds are bounded and a variance bound is available only before conditioning.
kind: decay-and-gaps
field: Statistical mechanics
status: conditional
checked: CHECKED by Codex — both powers of the scale ratio, patch multiplicity and the order of conditioning
source: https://github.com/david44hello/paper_3d-ising-magnetic-mass-gap/blob/14b1891ffa4ef98c8f511a0575a574c5c429c010/paper/3d_ising_magnetic_mass_gap_v3.pdf §§2–3, Lemmas 3.1–3.2, pp. 5–9
found: 2026-12-26
---

## Statement

PROVED given CITED inputs. Use the infinite nearest-neighbor ferromagnetic Ising model on $\mathbb Z^3$ at $\beta_c$, with constant field $h=t/s_R$, $t$ in a compact subinterval of $(0,\infty)$, $R\ge1$, and $s_R^2=\mathrm{Var}_0\sum_x e^{-|x|_2^2/R^2}\sigma_x$. For max-norm cubes $Q_a$, put $\chi_a=\sum_{x\in Q_a}E_0[\sigma_0\sigma_x]$, $A_a=\chi_a/a^3$, and $D(F,V)=E_h[F\mid V+]-E_h[F\mid V-]$ for all-plus and all-minus assignments. For every $\eta>0$ one can take an integer $R\le L\le C_\eta R$ so that for any increasing local $F$ off $Q_{8L}$ and $V\subset Q_a$, $1\le a\le L$,
$$D(F,V)\le\eta\sqrt{A_L/A_a}\,D(F,Q_{8L}).$$

## Why it works

Write $Z_B=\sum_{x\in B}\sigma_x/(|B|\sqrt{A_d})$ on a radius-$d$ cube. CITED inputs from the paper's [15] include $\chi_u/\chi_v\le C(u/v)^{2-\epsilon}$ for $u\ge v\ge1$, $0<\epsilon<1/2$, separated pin ratios, and a zero-interior-field inequality $D(F,B)\le\theta D(F,HB)+M_\theta\operatorname{Cov}(F,Z_B)$ for a fixed enlargement $H$. To restore the field on $HB$, differentiate pinned means and the covariance. The conditional mean given $HB$ stays fixed. Pinned variance control bounds the integrated error by $C(2+M_\theta)hs_{Hd}D(F,HB)$, absorbable for $d\le\kappa R$ starting at half the desired $\theta$.

Reveal a uniform integer shell of radius $3L$ to $4L$ in patches covered by radius-$d$ cubes. The normalized pin indicator changes by at most $CA_L/\sqrt{A_aA_d}$ per reveal by the ratio bounds. Expected absolute increments of $F$ cost at most the unconditioned patch range by association. Iterate the local inequality at radii $d_i=H^id$ until first exceeding $\kappa R$, with $\theta=H^{-J}$. A site is exposed for $O(d_i/L)$ of the radii and in $O((d_i/d)^2)$ enlarged patches. Nonnegative covariances allow summing into the normalized spin of the annulus $Q_{5L}\setminus Q_{2L}$, whose variance is $O(\chi_R/\chi_L)$ by the unpinned susceptibility estimate.

CHECKED. After extracting the displayed square root and large range, the cost is
$$C_J(L/d)^2[(A_L/A_d)\sqrt{\chi_R/\chi_L}+(d/R)^J].$$
Put $L\asymp KR,d\asymp RK^{-\gamma}$. The first term equals, up to constants, $(d/L)(\chi_R/\chi_d)\sqrt{\chi_L/\chi_R}$. Its power is at most $-\epsilon/2+\gamma(1-\epsilon)$, the second $2+2\gamma-\gamma J$. Choose $\gamma$ small then $J$ large, then $K$, then $R$. For bounded $R$ use singleton patches and $L^2A_L\sqrt{\chi_R/\chi_L}=O(L^{-\epsilon/2})$.

## Limits

The sign, pin bounds and strict gain are load-bearing. The global susceptibility bound is used before revealing spins. The paper's six Huang inputs are not proved by its Lean statements (p. 1 note 2). I did not verify [15] or replay Lean.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as an annulus test. In four dimensions patch count becomes $(L/d)^3$ and $A_r=\chi_r/r^4$, giving the same first power if every other input holds. At $\chi_r\propto r^2$ it costs $K^\gamma$, so a free massless comparison cannot close it. First test a gauge-invariant response with a genuinely subquadratic susceptibility and a pin-to-average bound. Wilson loops have no supplied extremal spin order. 
- Three-dimensional Ising thermal perturbation (2026-12-26) · ARGUED, untested here. Check the analogue of the local comparison under bond tilts before using thermal susceptibility.
