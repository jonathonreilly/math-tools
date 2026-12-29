---
name: "Prime-norm lifting with protected residues"
does: "Realize a finite list of soluble inputs over an order by inverting one common prime from a recursive set."
use_when: "Local unit restrictions encode a set but simultaneous witnesses must share the same denominator prime."
kind: construction
field: "Arithmetic and computability"
status: proved
checked: "CHECKED by Codex. Checked the order congruences, LCM, norm obstruction and common denominator. Prime distribution imported."
source: "https://hexagonmath.org/2612.07421v1 §2, prescribing images of units and theorem on one prime for a finite list"
found: 2026-12-28
---

## Statement

**PROVED.** Fix a computably enumerable \(W\subseteq\mathbb N\) with infinite complement and enumerate the odd primes \(\ell_i\) from 3. There are increasing computable primes \(b_i\equiv1\bmod\ell_i\) and a disjoint infinite recursive set \(S\) of odd primes. For every order \(\mathcal O\) in a number field of degree \(h\), \(n\ge2\) and positive integer \(m\), the equation
\[
 (2+mQ_n)Y=1,\quad Q_2=z_1,\qquad Q_n=z_1z_2+\sum_{j=3}^{n-1}z_j^2\quad(n\ge3)
\]
over \(\mathcal O[S^{-1}]\) is soluble iff \(m\) is odd and \(b_i\mid m\) implies \(i\in W\) or \(\ell_i\mid h\). For any finite nonempty list passing this test in the same field, infinitely many individual \(q\in S\) work for all those inputs and arities, with \(z\) integral in the order and common \(Y\in q^{-1}\mathcal O\setminus\mathcal O\).

## Why it works

**PROVED.** Require 2 outside the subgroup \(H_i\) of \(\ell_i\)-th powers modulo \(b_i\) while all previously selected denominators are inside. **CITED** Chebotarev supplies markers by adjoining roots of earlier odd primes and roots of unity first. This extension is unramified at 2, so the extra root of 2 has degree \(\ell_i\). Future primes must lie in \(H_i\) until \(i\) appears in \(W\). Dovetail field, order, modulus and residue requests repeatedly, after markers exceed the modulus. Choose each new prime larger than previous choices, yielding recursive membership.

**CHECKED.** A localized unit has norm in every permanently protected subgroup, so reduction forces \(2^h\in H_i\). Take \(M\) the lcm of accepted inputs. Seek \(\alpha\equiv2\bmod M\mathcal O\) of prime norm. Choose \(f\mathcal O_K\subset\mathcal O\), write \(f=f_1f_2\) with \(f_1\) supported on \(M,\ (f_2,M)=1\). Impose 2 modulo \(Mf_1\) and 1 modulo \(f_2\) and remaining protected primes outside \(Mf\) in \(\mathcal O_K\). Localization at each prime gives the required order congruence. **CITED** the narrow ray class prime theorem supplies degree-one generators in these invertible classes. Then \(q=N\alpha,\ q/\alpha\in\mathcal O\) by Cayley–Hamilton. Use \(Q_n=(\alpha-2)/m,\ Y=1/\alpha\), taking \(z_1=1\) for \(n\ge3\).

## Limits

Only finitely many marker primes divide \(M\), hence temporary restrictions there eventually stabilize. The prime depends on the list. No algorithm recognizing an accepted list is implied. I did not check polynomial-time membership or the companion classification.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. The common witness is arithmetic and the statement gives no uniform analytic control.

- **Hilbert's tenth problem for localizations of the integers (2026-12-28)** Try to freeze the denominator set before the inputs. The ray class choice depends on the combined modulus, so this construction gives no such finite set.
