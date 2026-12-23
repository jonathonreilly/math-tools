---
name: Scaling derivation for a Cartan 3-form
does: Give an explicit primitive or rule out an entire family of candidate cohomology witnesses.
use_when: An invariant form pairs homogeneous pieces of fixed nonzero total weight.
kind: algebraic
field: Lie algebra cohomology
status: proved
checked: Codex expanded the differential with the stated sign and checked the low-dimensional module pairing argument.
source: https://hexagonmath.org/2612.05762v1 §2.2 graded vanishing, §§3–4 construction and minimality, also https://hexagonmath.org/2612.05778v1 §2.1
found: 2026-12-22
---

## Statement

PROVED. Let $\mathfrak g$ be a Lie algebra in characteristic zero, $B$ a symmetric invariant scalar form, $D$ a derivation, and $B(Dx,y)+B(x,Dy)=wB(x,y)$ for all $x,y$ and a fixed $w\ne0$. With trivial coefficients and $d\xi(x,y,z)=-\sum_{\rm cyc}\xi([x,y],z)$, the form
$$\xi(x,y)=(B(x,Dy)-B(Dx,y))/w$$
satisfies $d\xi(x,y,z)=B([x,y],z)$. Apply componentwise to sums of homogeneous forms.

## Why it works

CHECKED. In $w\,d\xi$ each insertion of $D$ into the alternating Cartan tensor occurs twice positively from differentiating brackets and once negatively from differentiating the third argument. The remaining sum is $wB([x,y],z)$.

The stronger use is after quotienting by the radical of $B$. Exactness below pulls back. With an isotropic nonzero complex Levi factor in dimension at most eight, dimension forces $\mathfrak{sl}_2$ and a paired three-dimensional coadjoint copy. The remaining orthogonal module has dimension at most two, hence is trivial because the standard doublet has only an alternating invariant pairing. Solvability eliminates a bracket on the coadjoint copy and invariance kills its self-pairing and action by the remainder. Scale just that copy by degree one. This removes the mixed contribution without classifying all extensions.

## Limits

Weight zero gives no primitive. Failure to find a scaling derivation does not prove nonexactness. The paper instead pairs its example with a 3-cycle. The solvable bound and class identification use CITED results. I did not verify the group integration or the full example tables.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED, fails on the compact simple Killing form. Derivations are inner there and invariance forces weight zero. There is no spectral bound.
- ARGUED — screens low-dimensional nilpotent candidates for a nonzero reduced Koszul map, in particular the dimension 10 and 11 cases raised in §4.
