---
name: Bounding a twisted partition ratio by inconsistent parity circuits
does: Remove signs of interactions and bound the loss by the cost of minimally inconsistent sets of constraints.
use_when: Real many-spin coefficients have arbitrary signs but the twist can be moved off any small connected support.
kind: comparison
field: Spin systems and random clusters
status: proved
checked: Codex checked the two-copy inequality and the expansion weights, and derived the circuit sum by hand.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 55–57 and 62, swap signs and absolute coefficients)
found: 2026-12-26
---

## Statement

PROVED comparison. For finitely many independent uniform signs \(\sigma_i\) write \(\sigma_H=\prod_{i\in H}\sigma_i\) for each member of a finite indexed list. For real \(K_H\) and fixed \(\tau_H=\pm1\) set \(Z(K,\tau)=E\exp\sum_H K_H\tau_H\sigma_H\). Put \(L=Z(K,\tau)/Z(K,1)\), \(B=Z(|K|,\tau)/Z(|K|,1)\). Then
\[
 0<B\le1,\qquad B\le L\le1/B.
\]
CHECKED circuit form. Let \(C\) run over inclusion-minimal sublists whose symmetric difference is empty and whose marks multiply to \(-1\). Then
\[
 1-L\le 1-B\le\sum_C\prod_{H\in C}(1-e^{-2|K_H|}).
\]

## Why it works

CHECKED. Introduce a further uniform sign multiplying exactly the marked terms. Its mean is \((1-L)/(1+L)\). For coefficients \(b_H\ge|h_H|\) and independent replicas \(\sigma,\eta\), set \(x=(\sigma+\eta)/2,\ y=(\sigma-\eta)/2\). The polynomial \(b_H\sigma_H+h_H\eta_H\) has nonnegative coefficients in \(x,y\), as do either sum or difference of corresponding observable monomials. Every monomial has nonnegative expectation under the independent signed coordinate-pair laws. Expand the exponential and normalize. The absolute system's extra-sign mean therefore dominates the absolute mean in the original system.

For the absolute law expand each Boltzmann factor, apart from a constant, as \(1+(e^{2|K_H|}-1)\mathbf1_{\sigma_H=\tau_H}\). A sublist \(S\) has untwisted expansion weight \(\prod_{H\in S}(e^{2|K_H|}-1)2^{-\operatorname{rank}_{\mathbb F_2}S}\), using the incidence vectors. With twists the solution count is unchanged or zero. Thus \(B\) is the untwisted probability of consistency. Adding a constraint cannot increase the solution count, giving the stated upper inclusion probability even conditionally on all other selections. Inconsistency is precisely a negative marked dependency by elimination over \(\mathbb F_2\). Apply the union bound.

## Limits

PROVED. In two Wilson copies write each ordered quaternion link pair as \(a_e\pm \sigma_e b_e\). Complementary plaquette products cancel odd subsets. On a time seam the exchanged edge changes the marks. At most seven interactions per face remain with \(|K_H|\le2\beta\). A connected inconsistent component must meet all \(T\) time cuts because changing sheet labels moves the seam to any unused cut. With \(V\) sites the interaction graph has at most \(42V\) vertices of degree at most 168. Spanning tree walks give \(1-E_0 L\le42V z^T/(1-z)\) when \(z=168^2(1-e^{-4\beta})<1\), where \(E_0\) takes the unordered-link law for two uncrossed copies. Here \(E_0 L\) is the doubled-period partition ratio.

## Tried on

- Yang–Mills (2026-12-26). PROVED failure at weak bare coupling for raw link pairs. Even the exact comparison \(B\) is capped at one. The [winding decoder](seam-decoder.md) shows it then captures a vanishing fraction of the desired ratio on comparable dyadic boxes. ARGUED. A different coarse observation would have to defeat that decoder before a sharper count of circuits can help.
