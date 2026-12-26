---
name: Bounding invisible trace weight by erasing boundary factors
does: Control the part of a transfer trace orthogonal to every observation missing a prescribed number of boundary coordinates.
use_when: A half-period kernel is a positive mixture of products with coordinatewise floors, even under a correlated slice measure.
kind: decay-and-gaps
field: Transfer operators and lattice gauge theory
status: conditional
checked: Codex derived the bound by hand. Lean 4.37.1 checked the one-erasure product expansion, error product, compression arithmetic and budget
source: https://arxiv.org/pdf/2612.40278v1 Theorems A–B and Supplementary Note 8 pp. 15, 31–32 motivate the observation test. New derivation here, not asserted by the paper.
found: 2026-12-26
---

## Statement

CHECKED · Let \(\nu\) be a finite positive measure on \(m\) coordinates, without an independence assumption. Let \(A\ne0\) be a real Hilbert–Schmidt kernel in \(L^2(\nu\otimes\nu)\) with a positive mixture representation
\[
 A(x,y)=\int c(y,z)\prod_{i=1}^m w_i(x_i,y,z)\,d\lambda(z),
 \qquad c\ge0,\quad 0<\epsilon w_i\le b_i(y,z)\le w_i
\]
for \(0<\epsilon\le1\), measurable finite factors, positive sigma-finite mixing measure and a.e. finite integral. The \(b_i\) are independent of **all** \(x\). Choose \(1\le r\le m\) and let \(R\) be the orthogonal projection onto the closed linear span of functions of at most \(m-r\) input coordinates, allowing all subsets. Put
\[
 \rho=AA^*/\|A\|_{\rm HS}^2,\quad
 z_*=\mathrm{Tr}((I-R)\rho),\qquad
 d_r=\Pr(\mathrm{Binomial}(m,\epsilon)<r).
\]
Then \(z_*\le d_r^2\). With \(\sigma=R\rho R/(1-z_*)\),
\[
 \mathrm{Tr}(\rho^2)\ge(1-z_*)^2\mathrm{Tr}(\sigma^2).
\]
All assertions are for the actual slice measure. In particular there is no cost for comparing it with product Haar.

## Why it works

CHECKED · Expand each \(w_i=b_i+(w_i-b_i)\) **before** integrating. Retain terms choosing \(b_i\) at least \(r\) times. They are each independent of those \(x_i\), even after integrating. They lie in the required slice space because every term lies between zero and \(A\). At fixed full arguments the discarded fraction of the product equals the probability of fewer than \(r\) successes in independent Bernoulli trials of parameters \(b_i/w_i\). Couple by the same uniform random numbers with trials of parameter \(\epsilon\). Thus the discarded kernel lies between zero and \(d_r A\) pointwise. Projection gives the best square-norm approximation, so
\[
 \mathrm{Tr}((I-R)AA^*)=\|(I-R)A\|_{\rm HS}^2
 \le d_r^2\|A\|_{\rm HS}^2 .
\]
Compression cannot increase the Hilbert–Schmidt norm of \(\rho\). This proves the purity bound. In particular \(z_*\le(1-\epsilon)^{2m}\) for \(r=1\).

CHECKED · For \(r\le m\epsilon/2\), \(d_r\le e^{-m\epsilon/8}\). Indeed for the binomial variable \(N\), Markov applied to \(2^{-N}\) gives \(2^{m\epsilon/2}(1-\epsilon/2)^m\le e^{-(1-\log 2)m\epsilon/2}\), and \(\log 2<3/4\) by the exponential series. This variant lets the number of omissions grow.

## Limits

This bounds a projection of the **amplitude**. Knowing only probabilities of local events need not determine the compressed operator. To determine \(R\rho R\) by linear data, one needs matrix elements between all retained functions, including two different coordinate subsets, and stability still matters. A sum of many nearly full slices may carry slow modes. There is no claim of a gap for the compression.

CHECKED · A simple control rules out obtaining the missing estimate from floors alone. On \(m\ge2\) independent fair signs take \(A(x,y)=1+x_1 y_1/2\). The first factor admits floor \(1/2\), the others are constant one, and \(\epsilon=1/3\) works independently of \(m\). For any \(1\le r<m\) the entire range lies in the retained space. Yet \(A\) has nonzero eigenvalues \(1,1/2\), so \(\rho=\sigma\) has purity \(17/25\). This failure persists with arbitrarily many erased coordinates.

CHECKED · [Lean source](../work/2026-12-25/b06/Residual.lean) and axiom report. For one omission the finite expansion is partitioned at the first constant choice. The kernel checks this split, the all-residual product estimate, the compression arithmetic given the discarded-weight and norm bounds, and the rational budget. The integral argument, binomial extension, log inequality and Wilson realization are hand proofs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · CHECKED · Worked for the discarded part only. Use a four-dimensional periodic SU(2) rectangle with spatial side lengths at least three, time length \(D\ge4\) even and weight \(e^{\beta\,\mathrm{ReTr}(U_p)/2}\) per face, \(\beta\ge0\). The spatial slice \(x\) has \(m=3V_{\rm spatial}\) oriented positive links. Include **all** spatial plaquette weights on that slice in \(d\nu(x)\) against product Haar. Let \(T(x,y)\) integrate the temporal links between neighboring slices with precisely the intervening temporal plaquette factors. Then \(T\) is real symmetric by reversal of the temporal links. Gluing the slices counts each plaquette once, so \(Z_D=\mathrm{Tr}(T^D)\). With \(A=T^{D/2}\) the above \(\rho=T^D/Z_D\) has purity \(Z_{2D}/Z_D^2\) at fixed spatial shape.

Hold the intermediate slices and temporal links fixed inside \(A\). Each initial spatial link occurs in exactly one outgoing temporal face, and that face uses no other initial spatial link. Thus \(e^{-\beta}\le w_i\le e^\beta\) and we may take \(b_i=e^{-\beta},\ \epsilon=e^{-2\beta}\). For one omission,
\(z_*\le\exp(-2m e^{-2\beta})\).
This tends to zero whenever \(D^3 e^{-2\beta}\to\infty\) on the four doubling rectangles, for example if \(\beta\le b\log D+O(1)\) with \(b<3/2\). No trajectory is inferred from that example.

ARGUED · Open remainder. If in each of the four successive doublings \(z_*\le1/6001\) and \(\mathrm{Tr}(\sigma^2)\ge3000/3001\), then the defect is at most
\[
 (8+4+2+1)\left[2\log(6001/6000)+\log(3001/3000)\right]\le1/100.
\]
The discarded-weight bound follows once \(2m e^{-2\beta}\ge\log 6001\) for one omission. The second premise remains unproved. The dimensions here refer to the four directions doubled one at a time with the **same** bare coupling. Test the retained space against a winding observable or transverse photon first. The floor argument works for U(1) as well, so any group distinction must enter the retained bound.
