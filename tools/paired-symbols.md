---
name: Making two Boolean tests succeed by allocating differences
does: Force simultaneous ones across a finite family of pairs of nonzero polynomials by adjoining shared difference operators.
use_when: The two tests can each succeed but their successful assignments might be disjoint.
kind: algebraic
field: Combinatorics and arithmetic nonvanishing
status: proved
checked: Codex checked the degree budget, the ordinary product coefficient and the incompatible one-bit example. Realization by primes is outside this check.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-pointwise-2-converse-for-elliptic-curves-with-rational-two-torsion-October-7-2026/paper.pdf §§8.2 and 8.5, simultaneous testing and proof of the address lemma
found: 2026-12-26
---

## Statement

**PROVED** At each address \(x\) in a finite set take two nonzero multilinear polynomials \(P_x,R_x\) over \(\mathbb F_2\) in shared bits (some may be ignored). Fix arbitrary baseline inputs. Use commuting finite differences \(\Delta_z f=f|_{z=0}+f|_{z=1}\). Assume arbitrarily many independent copies of the following programs are available for each target \((x,z)\), acting on **both** polynomials and across **all** addresses.

* \(S\) acts by \(\Delta_z\) plus terms of degree at least two at \(x\), and has constant one elsewhere.
* Each \(N^\epsilon\), \(\epsilon=0,1\), has constant one everywhere. The degree-one part of \(N^0+N^1\) is \(\Delta_z\) at \(x\), zero elsewhere.

All terms are linear combinations of products of differences, degree counted by the number of differences. Disjoint copies act by composition. Then a common finite choice of programs makes both outputs equal one at every baseline. A constant second polynomial covers the one-test case.

## Why it works

**CHECKED** For each address multiply the highest homogeneous parts in the **ordinary** polynomial ring. The product is nonzero. Choose a monomial of coefficient one, with exponents in \(\{0,1,2\}\). For each exponent two install one \(S\), for each exponent one a fresh \(N^\epsilon\) with independent choice bit. Form the product of all resulting test evaluations at all addresses, then sum over the choices in \(\mathbb F_2\).

Each \(S\) costs at least one difference in each targeted factor. Each switch costs at least one somewhere since only using its constants cancels in the sum. Total minimum equals the sum of the degrees of all factors. Any extra difference kills a factor. Thus every minimum is attained, and summing a switch leaves just its targeted degree-one difference. Every factor is differentiated all the way to its top coefficient, independently of baseline. If \(U,V\) are the bits with exponents two and one, respectively, and \(z_J=\prod_{j\in J}z_j\), the sum over allocations at one address is
\[
 \sum_{J\subseteq V}[z_Uz_J]P_x^{\rm top}\ [z_Uz_{V\setminus J}]R_x^{\rm top}
 =[z_U^2z_V]\, (P_x^{\rm top}R_x^{\rm top})=1,
\]
where the sum includes both endpoints. Multiplying over the addresses gives one. Hence at least one choice works.

## Limits

This conclusion allows auxiliary operators. With \(P=z,\ R=1+z\) the tests have no common successful assignment on the original bit. Their top product is \(z^2\), and a shared difference makes both one. Reducing modulo \(z^2=z\) before allocating would destroy this argument. [Address networks](address-networks.md) supply the assumed operators only under specific forest and activation rules. Three tests would need additional allocation controls.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. A parity result with no lower bound on real weight cannot control a partition ratio. For simultaneous nonvanishing in Birch–Swinnerton-Dyer, first check that one network acts consistently on both symbol alphabets and leaves all previously fixed primes unchanged.
