---
name: Mixed-sign transport across one wall
does: Give a weight-preserving product bijection when a wall acts positively on the total exponent but not on all factors.
use_when: Individual packets admit positive jumps in opposite directions and their types are unchanged by jumps.
kind: construction
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex by verifying invertibility on retained states and the zero-total example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elementary-Positivity-of-Chromatic-Quasisymmetric-Functions-September-24-2026/paper.pdf §6, local packet switch, especially the automorphism identity
found: 2026-12-26
---

## Statement

**PROVED (local statement with hypotheses made explicit).** In the quantum torus \(X_a X_b=v^{\Omega(a,b)}X_{a+b}\) of a lattice with integral alternating form, let an automorphism \(W\) and its inverse add only \(jp\), \(j\ge0\), to exponents for fixed \(p\ne0\). Fix a sign \(\epsilon=\pm1\) and let \(s(a)=\epsilon\Omega(p,a)\). Require nonnegative integral Laurent coefficients for \(W(X_a)\) when \(s(a)\ge0\), and for \(W^{-1}(X_a)\) when \(s(a)<0\), with identity at zero. For an ordered finite list of pairs of positive series \(F_i^+=W(F_i^-)\), assume all stated expansions are defined, with finite enumerable decompositions at fixed exponent and energy (power of \(v\)). Count coefficients as decorated copies.

For \(s(y)\ge0\), states of \(\prod F_i^+\) at \((y,h)\) correspond bijectively to states of \(\prod F_i^-\) at \((z,h-e)\) together with one decorated jump \(v^e X_y\) from \(W(X_z)\), summed over \(z,e\).

## Why it works

Retain the minus-side state for packets with nonnegative sign and the plus-side state otherwise. This is recoverable since \(s(a+jp)=s(a)\). Match single-packet states of a given exponent and energy to their positive forward or inverse expansions by finite rank. For fixed retained exponents \(x_i\) use
\[
 (L_i,R_i)=(W(X_{x_i}),X_{x_i})\quad\text{or}\quad
 (X_{x_i},W^{-1}(X_{x_i}))
\]
respectively. Now \(\prod L_i=W(\prod R_i)\). At \(y\), the final input on the right has sign \(s(y)\), so both sides count honest sets. Match their jump tuples by lexicographic rank within each energy and restore the retained decorations. The total energy includes \(\sum_{i<j}\Omega(x_i+j_ip,x_j+j_jp)\) on each expanded side.

## Limits

**CHECKED.** All sign choices are determined after reversal and the same ordered lists are matched backwards. For pairings \(+1,-1\), shifting the first or second packet by \(p\) changes the cross term by \(-1\) either way. Zero total jump need not fix the packets. No complexity bound from finite enumeration. I did not check all the paper's global history and mask refinements.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no present use.** An expansion by electric labels would first need nonnegative inverse coefficients on a complementary class stable under all jumps. A single sign-changing recoupling inside that class defeats the construction.
