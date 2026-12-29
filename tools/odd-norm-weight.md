---
name: Forcing an odd norm obstruction by choosing the Gauss weight
does: Rules out polynomial arcs by balancing linear and cubic terms and separating residual exponents into congruence classes.
use_when: An integral specialization fixes anisotropy but higher polynomial coefficients may have denominators.
kind: rigidity
field: Diophantine equations
status: proved
checked: Codex checked the balancing, congruences and odd valuation contradiction by hand.
source: https://doi.org/10.5281/zenodo.25647958 §2, Theorem 1, p. 2.
found: 2026-12-26
---

## Statement

PROVED. Let \(c\in\mathbb Z,\ c\equiv\pm4\bmod9\). If \(x,d,a,b\in\mathbb Q_3[T]\) satisfy \(x^3-d^3-a^3-b^3=c\), \(h=x-d\) constant, and at one common \(T_0\in\mathbb Q_3\) all values are integral, all four polynomials are constant.

## Why it works

CHECKED. Translate \(T_0\) to zero. Write \(s=a+b,\ y=b-a,\ Z=x+d,\ u=s-s_0\). Cubes modulo 9 force \(s_0\equiv-h\ne0,\ y_0=Z_0=0\bmod3\). Pairing gives
\[
 hZ^2-(s_0+u)y^2=C+s_0^2u+s_0u^2+u^3/3,\quad C=hZ_0^2-s_0y_0^2.
\]
For \(u=0\) anisotropy excludes nonconstant leading coefficients. Otherwise take \(\lambda=\max_{u_i\ne0}(1/2-v_3(u_i))/i\). Minimize \(v_3(c_i)+i\lambda\) in each polynomial, retaining the unit residues of minimizing terms. The right side starts at \(1/2\) with \(U+U^3\). Anisotropy over \(\mathbb F_3(T)\) forces the minimum weight of \(Z,y\) to be \(1/4\). For reduced denominator \(e\) of \(\lambda\), \(4\mid e\), and the two weight classes have exponents \(e/2\) and one fixed \(r\in\{e/4,3e/4\}\) modulo \(e\). Set \(W=T^e\) and remove \(T^{e/2}\). This yields
\(\bar h W^{2r/e-1/2}(g^2+k^2)=f(1+Wf^2)\), \(f\ne0\).
The last factor is coprime to \(Wf\) and of odd degree. An odd-degree irreducible occurs oddly, impossible for the norm since its residue field has size \(3\bmod4\).

## Limits

The fixed gap and common specialization are essential to this proof. No bound on isolated integer solutions follows. I did not check the height enumeration.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. The Wilson integral has no such valuation or polynomial arc constraint.
- Polynomial four-cube representations of 4 (2026-12-26) — ARGUED, open beyond fixed pair sums. A varying gap adds terms to the initial form. Check their weights first.
