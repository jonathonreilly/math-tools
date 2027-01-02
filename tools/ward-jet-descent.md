---
name: Ward descent on constrained jets
does: Detects forbidden relations by lowering a nonzero restriction to protected degree zero.
use_when: The available lowering modes include curl shifts and the odd jets obey a divergence equation.
kind: algebraic
field: Supersymmetric field theory
status: conditional
checked: Codex checked the curl right inverse and the descent on independent odd variables
source: https://arxiv.org/pdf/2612.37300 Appendix A pp. 6–8, especially p. 8
found: 2026-12-29
---

## Statement

ARGUED. This is the algebraic criterion in the paper with the physical assumptions explicit. Work in characteristic zero. Suppose restrictions of candidate exact expressions are homogeneous polynomials in jets at zero of even \(x,y\) on three variables and odd \(\psi_j\), modulo only \(\sum\partial_j\psi_j=0\) and its derivatives. Give scalar jets of order \(n\) weight \(n\), odd ones \(n+1/2\), and use additive weight. Assume the following.

1. Multiplying by powers of \(x^2\) preserves exactness and puts the expression in the domain of the modes below. This multiplication is injective on restrictions.
2. The following infinitesimal variations, prolonged by differentiation, act by derivations on restrictions and preserve exactness for all polynomial parameters.
\[
D_f=(fx,-fy,0),\quad N_f=(0,fx,0),\quad
U_{i,f}=(0,f\psi_i,(\epsilon_{ijk}\partial_k(fx))_j).
\]
3. Exact expressions of weight zero restrict to zero.

Then every such exact expression restricts to zero. Apply degree by degree when exactness respects the grading.

## Why it works

ARGUED. Choose a letter of greatest weight. For scalar order \(n>0\), take \(f=z^\alpha/\alpha!\) of that order and use \(N_f\) if the corresponding \(y\)-jet occurs, otherwise \(D_f\) on an occurring \(x\)-jet. This differentiates in one variable and multiplies by \(x\). For a highest odd jet use parameters homogeneous of degree \(n+1\). Only the leading curl shift survives.

CHECKED. Any homogeneous divergence-free \(v\) of degree \(n\) is the curl of \(-z\times v/(n+2)\) by the vector triple product identity. Thus one can shift along a single independent jet direction. Writing \(P=P_0+\theta P_1\) gives \(xP_1\ne0\). Total weight strictly decreases, yielding the contradiction.

## Limits

ARGUED. The protected base, the Ward action on composite operators and compatibility with restriction are substantive. If localization kills torsion or the odd constraints exceed divergence, the test can miss classes. I did not verify the physical identification.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. Ordinary Wilson theory supplies neither this protected ring nor a lowering symmetry. This counts classes, with no bound on their energies.
