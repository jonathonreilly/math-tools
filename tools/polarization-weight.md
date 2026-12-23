---
name: Transporting an eigenline through opposite polarizations
does: Determine the exact character lost on changing a Whittaker polarization and compare opposite endpoint inequalities on the same line.
use_when: Two torus exponent bounds may contradict each other only if one tracks the same eigenvector.
kind: rigidity
field: Nonarchimedean representation theory
status: proved
checked: Codex checked the Haar sign, crossing count and final exponent contradiction
source: https://hexagonmath.org/2612.05879v1 §2.2–2.3, polarization comparison and opposite deformations
found: 2026-12-22
---

## Statement

PROVED. Over a nonarchimedean local field $F$ of characteristic zero let $H$ be a Heisenberg group, $L,R$ preimages of Lagrangians and $J=L\cap R$. Smooth characters $\chi_L,\chi_R$ extend the same nontrivial central character and agree on $J$. A cocharacter $a$ preserves both subgroups and characters. For any smooth compatible semidirect-product representation $V$, write $V_{L,\chi_L}$ for the quotient by $\pi(l)v-\chi_L(l)v$ and similarly for $R$. For the ordinary actions $A_L,A_R$, an isomorphism $T$ of these vector spaces satisfies
\[
 T A_L(z)=|\det(\mathrm{Ad}(a(z))|_{\mathrm{Lie}(L/J)})|_F A_R(z) T .
\]

## Why it works

PROVED. Integrate $\chi_L(l)^{-1}[\pi(l)v]_R$ over $J\backslash L$. A compact open lattice on the other side fixing $v$ cuts the integral down to its compact annihilator. Reduce by the common isotropic part, then Fourier inversion with dual measures gives the inverse (CITED root exchange).

CHECKED. Substitute $l=a(z)l'a(z)^{-1}$. A line of modulus $|z|^\epsilon$ leaves with exponent $\epsilon-\sum m$ over integrated weights $m$, with multiplicities. In the paper each negative weight $m$ at grading $j\ge2$ crosses $j+tm=1$ once. Opposite deformations give the same accumulated gain $b$. For joint multiplicities $n_{j,m}$ put $s=\sum_{m>0}mn_{1,m}$ and $D=\frac12\sum_{m>0}mn_{0,m}$. Initial exchange gives $\epsilon_+-\epsilon_-=s$. Subtracting the half-modulus $b+s+D$ at both ends, temperedness requires $\epsilon_+,-\epsilon_-\ge s+D$. Thus $s+2D\le0$, impossible if a positive weight occurs since each such $\mathfrak{sl}_2$ module contains weight zero or one.

## Limits

CITED maximal-orbit comparison and Casselman criterion supply invertibility and the two inequalities in that application. They are not consequences of the change of variables. I did not audit the exceptional-group rational incidence calculation.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct use. A compact torus has no expanding modulus of this type.
