---
name: Sieve exceptional prime values on affine fibers
does: Represent any integer by three slopes whose contact forms are primes times bounded multipliers and whose conjugate reduction orders have gcd four.
use_when: A prime-pattern theorem allows fixed congruences but the condition to enforce involves arbitrarily large common divisors.
kind: counting
field: Analytic number theory
status: proved
checked: Codex checked uniform pair independence, the common-factor obstruction, distinct forbidden lines on fibers and the order of the limits. The prime-pattern lower bound is imported.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf §6, prime patterns lemma, §§6.1–6.7
found: 2026-12-26
---

## Statement

**PROVED** Fix four primitive forms \(L_b(U,V)=\alpha_b U+\gamma_b V\) for the four finite points of [the five-point configuration](five-point-height.md). Thus \(\alpha_b\ne0\) and all pair determinants are nonzero. Set \(F=\mathbb Q(\sqrt2)\), \(d=75-53\sqrt2\), \(E:y^2=x^3-d^2x\), and write \(\sigma\) for conjugation. A finite set of positive integers \(\mathcal K\) works for every integer \(A\) and \(B>0\). There are integers \(u_1,u_2,v\), \(v\ne0\), such that with \(u_3=Av-u_1-u_2\), all thirteen values
\[
 v,\qquad L_b(u_j,v)\quad(1\le j\le3)
\]
are of the form \(\pm kr\), \(k\in\mathcal K\), \(r>B\) prime. Each \(r\) splits in \(F\), is good for \(E,E^\sigma\), and at either place their orders \(d_1,d_2\) satisfy \(\gcd(d_1,d_2)=4,\ r\nmid d_1d_2\).

## Why it works

The first two coordinates of the form normals point along \((1,0),(0,1),(-1,-1)\) or vanish for \(v\). Within one family the fixed two-by-two determinants cancel \(A\). Thus all pairs are independent modulo large primes uniformly in \(A\). At small primes cap valuations at \(H-1\) by \(13\cdot2^{-H}<1\). Catalogue the finitely many possible remaining unit residues and preselect an auxiliary prime per form to correct each residue by division. Impose valuation one at its own auxiliary prime, avoiding the other forms there. This fixes \(\mathcal K\) first.

**CHECKED** Impose \(r=1\bmod8,\ r=3\bmod7\). Since \(d d^\sigma=7\) is a nonsquare there, the two traces are opposite. CM gives orders \(r+1\pm2a\), \(a^2+b^2=r\). Full two-torsion and \(v_2(2r+2)=2\) give the gcd's 2-part. Hasse excludes a multiple of \(r\) for large \(r\). A common odd prime \(\ell\) requires \(a=0,\ b^2=-1\bmod\ell\).

**PROVED** Remove \(\ell\le L\) by congruences avoiding \(r=-1\bmod\ell\). The **CITED** linear forms theorem for primes, with the paper's local density estimates, gives at least \(c_A(\log L)^{-C} X^3/(\log X)^{13}\) patterns for fixed large \(L\), then large \(X\). For each position the count of bad prime values is
\[
 O_A\big(X/(L\log X)+X^{7/8}+\sqrt X\log X\big).
\]
For \(\ell\le X^{1/8}\) sieve the at most two Gaussian residue classes, whose combined density is \(O(\ell^{-2})\). For larger \(\ell\le O_A(\sqrt X)\) count lattice points directly.

**CHECKED** Freeze one form to \(c=\pm kr\). At sieving primes where \(c\) is a unit the remaining twelve zero lines in this affine plane are distinct. Coincidence implies \(F_j-\lambda F_k=\mu(F_i-c)\). Homogeneity forces \(\mu=0\), contradicting pair independence. Discard the lower-bound congruences. An upper sieve therefore costs \(O_A(X^2/(\log X)^{12})\) per bad value, uniformly in \(L\). Relative to \(X^3/(\log X)^{13}\), the loss is \(O_A(1/L)+o(1)\). Choose \(L\) before \(X\).

## Limits

There is no uniform size estimate in \(A\). A zero fiber or proportional forms can collapse sieve dimension. I did not audit the remainder sums or the linear forms theorem.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. For extensions of Hilbert’s tenth problem to other fields, first check whether a bad reduction pair forces two independent congruences. A one-dimensional exclusion with density \(1/\ell\) loses the tail saving.
