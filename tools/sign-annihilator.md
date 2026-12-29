---
name: "Annihilator test after removing free signs"
does: "Certify an integral presentation from linear independence in one extra finite layer."
use_when: "A surjection onto a flat local algebra has square-zero sign differences in residue characteristic two."
kind: algebraic
field: "Arithmetic deformation theory"
status: proved
checked: "CHECKED by Codex. Reconstructed the lifting and tested truncation at the wrong depth."
source: "https://hexagonmath.org/2612.07214v1 Vol. I, Introduction, “How to rule out one more relation”, and section on integral comparison"
found: 2026-12-28
---

## Statement

**PROVED.** Let \(W\) be a DVR with uniformizer 2 and residue field \(k\). Let \(R\twoheadrightarrow T\) be a local surjection of commutative complete Noetherian local \(W\)-algebras with residue field \(k\), with \(T\) finite free over \(W\). Map
\(P=k[U_1,\ldots,U_a]/(U_i^2:1\le i\le a)\)
to \(R/2R\) by \(U_i\mapsto u_i\). Require \(A=T/2T\) free over \(P\). Empty lists are allowed. Put \(S=(R/2R)/(u_i)\), \(B=A/(u_i)\). Take \(I\subseteq\mathfrak m_S\) with \(S/I\) finite over \(k\) and \(\ell\ge1\) with \(I^\ell B=0\).

Then \(R\to T\) is an isomorphism iff in \(D=S/I^{\ell+1}\) a basis of \(\operatorname{Ann}_D(I)\) maps to independent vectors of \(B\). Equivalently lift those images arbitrarily to \(A\) and test independence after multiplication by \(\prod u_i\).

## Why it works

**CHECKED.** Every nonzero kernel in \(D\) meets the annihilator by taking its last nonzero \(I\)-multiple. Thus passing gives \(D=B\), so \(I^\ell=I^{\ell+1}\) in \(S\), and Nakayama gives \(I^\ell=0\). Lifts of a basis of \(B=S\) generate \(R/2R\) over \(P\) since the sign ideal is nilpotent. The resulting dimension bound \(2^a\dim B\) is attained in \(A\) by freeness. Flatness of \(T\) now identifies the original kernel modulo 2 with zero, so Nakayama finishes. Conversely an isomorphism gives \(D=B\). On every free summand the top monomial maps the constant coefficient injectively and kills the sign ideal.

## Limits

**CHECKED.** With \(R=W[[x]], T=W[x]/(x^\ell), I=(x), a=0\), truncating at \(\ell\) passes falsely. At \(\ell+1\), \(x^\ell\) detects the error. On \(P/(U_1)\) the top monomial is zero if \(a>0\). Verify freeness separately. No verification of the global arithmetic comparison or tables.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. Reduction modulo 2 loses the order and magnitude of real trace weights. An exact presentation of a truncated loop algebra would still need an analytic tail bound.

- **Prime-level embedding dimensions (2026-12-28)** Open. For the Kilford–Wiese question in the introduction, use the test to certify candidate presentations in families, checking free signs first. A pointwise success cannot yield a uniform bound.
