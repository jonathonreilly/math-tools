---
name: Extracting a logarithm between moving energy cutoffs
does: Identify the coefficient of a marginal two-energy integral along every vanishing-mass path.
use_when: A large integration range opens between two coupled floors and a high-frequency cutoff.
kind: multiscale
field: Quantum field theory
status: proved
checked: CHECKED by Codex for the Jacobian, both tails, angular normalization and domination for arbitrary relative rates
source: https://hexagonmath.org/2612.07462v1 §§2–3, mass-shell measure and hard logarithm, §6 for the trial states
found: 2026-12-28
---

## Statement

PROVED for the field amplitude. CHECKED integral form. Let $w\downarrow0$, $m=m(w)\ge0$ tend to zero in fixed units and fix $R>0$. Use $r,s>0$, $\theta,\varphi\in[0,2\pi)$, $u\ge\max(R,wr+m^2/(4wr))$ and $v\ge\max(R,ws+m^2/(4ws))$. Let a measurable amplitude satisfy
\[
 |A_w|\le C(1+r+s+w(u+v))^{-n},\qquad n>1.
\]
For almost every fixed $r,s,\theta,\varphi,0<y<1$, assume $A_w$ at $u=yq$, $v=(1-y)q$ tends to $A_0(r,s)$ whenever $q\to\infty$, $wq\to0$ inside the domain. Then
\[
 \frac{(2\pi)^{-6}w^2\int |A_w|^2 (u+v)^{-2}\,dr\,ds\,d\theta\,d\varphi\,du\,dv}
 {w^2\log(1/(m^2+w))}
 \longrightarrow (2\pi)^{-4}\int_0^\infty\int_0^\infty |A_0(r,s)|^2\,dr\,ds.
\]

## Why it works

The paper uses $r=(\omega-k_x)/2$, $h=(\omega+k_x)/2$ so $4rh=m^2+|k_\perp|^2$, $u=h/w+wr$. The invariant one-particle measure becomes $(2\pi)^{-3}w\,dr\,du\,d\theta$. The limiting amplitude is the collinear one.

CHECKED. Write $q=u+v$, $y=u/q$, $d=m^2+w$. The weighted Jacobian gives $dy\,dq/q$. Below $q_0=d/w$, use $q\ge2R$ if $m^2\le w$, otherwise $q\ge m^2/(w(r+s))$. The log length is bounded by $\max(0,\log(1/R))$ or $\max(0,\log(2(r+s)))$ respectively. Both are integrable against $(1+r+s)^{-2n}$. Above $q_1=1/w$ integrate $(1+r+s+z)^{-2n}$ against $dr\,ds\,dz/z$ for $z>1$. Both tails contribute $O_R(w^2)$.

On the interval use $q=q_0d^{-t}$ for $0<t<1$. Then $wq=d^{1-t}$, while the first mass floor divided by $q$ is at most $wr/q+d^t/(4r)$ and likewise for the second. The indicator tends to one for interior $y,t$. Dominated convergence gives two unit intervals and angular factor $(2\pi)^2$.

## Limits

The hard threshold is fixed. Extending the exact inverse-square norm to zero can diverge. If the limit depends on angles or fractions keep their averages. The paper uses a separate weight $T+T^2$ in the squared denominator at low energies. I checked this norm asymptotic only, without reconstructing the full variational matching argument.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. Apply to a proposed pair contribution only after deriving the actual measure and a cutoff-independent majorant. If the collinear limit is nonzero, a marginal positive contribution carries a logarithm. If cancellation is claimed it must occur before squaring or in another exact term. This diagnoses a loss and supplies no mass scale.
