---
name: A finite gauge factor that breaks coupling induction
does: Build a local positive transfer model with a small initial pressure defect and a large defect after a coupling step.
use_when: A proposed uniform induction uses reflection positivity, a linear action and smallness on the previous box.
kind: counterexample
field: Lattice gauge theory
status: proved
checked: Codex checked the plane factorization by hand and derived a 4D variant with seven Lean arithmetic checks
source: https://github.com/altair-veyr/su2-3d-lattice-gap/blob/5c88519c8559e01e7922325afd29680813f8ca6d/note-continuum-2026-v3/note.pdf §9, Proposition 9.5, pp. 23–24
found: 2026-12-26
---

## Statement

PROVED in 3D. On periodic tori take independent Haar links in $SU(2)\times(\mathbb Z/32)^3$, reversing by inversion. Write $(u,z)$ for half the fundamental trace and finite curvature. Weight each plaquette normal to $i$ by $\exp(-bE_p)$ with
\[
 E_p=\tfrac74 1_{z_i\ne0}+32^{-6}[2-1_{z=0}(1+u)] .
\]
For $F=\log Z$, $e(s;b)=2F(s,2s,2s)-F((2s)^3)$ and $\Delta(s;b)=8F(s^3)-F((2s)^3)$, the paper gives, throughout $1.76<b\le1.80$,
$\Delta(4;b)\le0.001986$, $e(4;b)\le5.2\cdot10^{-6}$ but $e(8;2b)-e(8;b)\ge0.447477$.

## Why it works

CHECKED. The indicators of zero are averages of characters. Expand the exponential in positive-type factors to see positivity in every direction. Without the tiny term, each active factor splits into independent parallel planes. On a plane of area $A$, link differences generate every zero-sum curvature by moving charge along a dual tree. Fourier projection gives
$m^A(1+31r^A)$, $m=(1+31e^{-7b/4})/32$, $r=(e^{7b/4}-1)/(e^{7b/4}+31)$. Extensive terms and entirely transverse planes cancel. Thus $e_0=4s[2\log(1+31r^{2s^2})-\log(1+31r^{4s^2})]$. The balanced error is at most $24s^3 b\,2\cdot32^{-6}$ since both normalized log errors belong to the same one-sided interval.

## Limits

I did not certify the tight 3D endpoints, variance bound or the cited Wilson asymptotic in the paper's fixed-size matching argument. The mechanism differs from the library's coupling-warp example because the action is fixed and linear in the coupling. Extra finite factors matter.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED failure of an induction from generic inputs. Here is a four-dimensional example for an **additive** step. Take $SU(2)\times(\mathbb Z/2)^6$, one bit for each coordinate plane type $P$, and
\[
 E_p=12\,1_{z_P\ne0}+10^{-20}(1-u+\sum_{J\ne P}1_{z_J\ne0}).
\]
Axes permute the factors. The unique minimizing curvature is identity. The positive-character expansion again gives positive transfer. With $n=200$, $b=2/3$ the full $16F(n^4)-F((2n)^4)<1/100$, but at $s=2n$, $b'=b+1/4$ the directional $2F(s,2s,2s,2s)-F((2s)^4)>18$.

  CHECKED by hand. Set the tiny coefficient to zero. Now $r=(e^{12b}-1)/(e^{12b}+1)$, with one nonconstant character. Six orientations with $n^2$ planes each give the upper bound $96 n^2 r^{n^2}$ for the full defect. Since $e^8<2999$, $r<1499/1500$ and $r^{40000}<(3/8)^{26}$. At $b'$ we have $e^{11}>57999$, so $r'>1-1/29000$ and $x=(r')^{320000}\ge(28/29)^{320}>10^{-5}$ by Bernoulli in blocks of 1000. Three orientations with $(2s)^2$ planes each give $12s^2[2\log(1+x)-\log(1+x^2)]$. The bracket increases up to one and exceeds $10^{-5}$ at $10^{-5}$ by the quadratic log bound. Both perturbations cost less than $10^{-6}$ using $7\cdot6\cdot800^4\,10^{-20}$.

  CHECKED in the Lean kernel, [Bounds.lean](../work/2026-12-23/b03/Bounds.lean) and log, the seven rational comparisons only. The bounds on $e$ use the degree-seven sum $13700/5040$ and tail at most $9/(64\cdot5040)$. The model, reductions and transcendental inequalities above are hand work. This falsifies a universal step with those inputs. An argument using the exact Wilson action, physical calibration or pure SU(2) group remains open.
