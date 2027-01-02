---
name: Congruence diagonalization for trace rigidity
does: Makes every trace-scaling endomorphism integral scalar by avoiding countably many eventual residues.
use_when: The trace is dyadic and reduced coordinates persist under all endomorphisms.
kind: rigidity
field: Operator algebras
status: proved
checked: Codex checked the exceptional row argument and the integrality test
source: https://arxiv.org/pdf/2612.37334 §3 Lemmas 3.1–3.2 and Proposition 3.3 pp. 7–8
found: 2026-12-29
---

## Statement

PROVED · algebraic form. Let \(K\) be torsion-free abelian with surjective homomorphism \(\tau:K\to\mathbb Z[1/2]\), \(G=\ker\tau\), and \(\tau(u)=1,\ \tau(e_m)=2^{-m}\). Write \(R=\mathbb Z_{(2)}\) for rationals with odd denominator. Suppose homomorphisms \(\pi_n:G\to R^{r_n}\) separate points, every endomorphism of \(G\) acts on each image by a rational matrix, and \(\pi_0(G)=\mathbb Z^{r_0}\) with \(r_0>0\). Put \(h_m=u-2^m e_m\). Suppose for every \(n\), primitive integer row \(\lambda\) and \(t\in R\) some \(j\) satisfies
\(\lambda\pi_n(h_m)\not\equiv t\bmod 2^j R\) for every \(m\ge j\).
Then \(\tau F=c\tau\) for an endomorphism of \(K\) implies \(c\in\mathbb Z,\ F=cI\).

## Why it works

PROVED. Arrange the assumption by enumerating triples at increasing fresh positions \(j\). In an expansion \(h_m=\sum_{i\le m}2^{i-1}\ell_i\), it suffices to have two choices for the projected digit differing by an odd unit under the assigned row, with later contributions integral at 2 and earlier projections unchanged. The source realizes the choices by line bundles.

CHECKED. Let \(c=a/2^b\) by evaluating on \(u\), and \(P=2^bF-aI:K\to G\). For any nonzero induced matrix \(P_n\) on the image choose a rational row \(\mu\) with \(\mu P_n=\lambda\) primitive integral. Clear its powers of two by \(2^l\). Then
\(\lambda\pi_n(h_m)=\mu\pi_nP(u)-2^m\mu\pi_nP(e_m)\).
The last term belongs to \(2^{m-l}R\), so the first term on the right lies in \(R\), contradicting avoidance. Thus \(P|_G=0\), and \(\pi_nP(u)\) is divisible by all powers of two in \(R^{r_n}\), hence zero. Clear denominators of any trace to get \(P=0\). The nonzero integral lattice at index zero forces integral \(c\).

## Limits

ARGUED. The coordinate invariance is essential. The paper uses characteristic subgroups of elements divisible by all powers of selected odd primes. I did not reconstruct the entire inductive system.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no use seen. The Wilson weights have no compatible digit choices.
