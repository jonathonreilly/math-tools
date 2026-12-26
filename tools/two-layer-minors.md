---
name: Cancelling two denominator layers in a pool of minors
does: Control all full minors by using the deepest poles to cancel weaker poles across an entire column family.
use_when: Many columns share leading residues, but their next digits are unknown.
kind: algebraic
field: Diophantine approximation
status: proved
checked: CHECKED by Codex via exterior powers, including the unknown second digit and all three size regimes. Source moment congruences not independently derived.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Catalans-constant-is-irrational-September-24-2026/paper.pdf (§3 central residues and local column elimination) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Catalans-constant-is-irrational-September-24-2026/build/sections/odd-primes.tex#L328-L508
found: 2026-12-26
---

## Statement

**PROVED** In the following general form of the elimination let \(\mathcal O\) be a DVR with uniformizer \(\pi\), residue field \(k\) and \(v(\pi)=1\). A pool of height \(n\) over the fraction field has \(R\) columns \(Y_i\in\pi^{-2}\mathcal O^n\) and remaining columns \(Z_j\in\pi^{-1}\mathcal O^n\), possibly after an invertible integral column change. In \(k^n/\operatorname{span}\{\pi^2Y_i\bmod\pi\}\) suppose the images of \(\pi Z_j\bmod\pi\) span dimension at most \(S\). Every \(n\)-rowed square minor, also after arbitrary integral column combinations, has valuation at least
\[
 -\min(2n,n+R,2R+S).
\]

## Why it works

Choose a residue basis change on the weaker columns leaving at most \(S\) independent images in the quotient. Lift it integrally, possible since its determinant remains a unit. For each remaining weak column subtract \(\pi\) times a linear combination of the deep columns to make it integral. The unknown next digits of \(Y_i\) are integral after that multiplication. This operation is an invertible shear. The paper first pairs high and low columns with opposite leading residues and uses the untouched representatives against a Cauchy-type residue array.

## Limits

**CHECKED** The top exterior power is unchanged as a fractional ideal by these basis changes. It costs 2 per deep column, 1 per remaining weak column. Filling the \(n\) slots from the most expensive down gives \(2n\) if \(R\ge n\), \(n+R\) if \(R<n\le R+S\), and \(2R+S\) otherwise. Do not drop a deep column because its first digit is dependent. Two columns \(\pi^{-2}e_1,\pi^{-2}e_1+\pi^{-1}e_2\) still cost 3 together.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. Real ultraviolet subtractions would also require bounds for the shear coefficients in a physical norm.
- **ARGUED** Irrationality of \(\zeta(5)\), open. In a candidate determinant measure the quotient rank after each pole layer before charging every column the full common denominator.
