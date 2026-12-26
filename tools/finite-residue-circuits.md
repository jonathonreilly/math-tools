---
name: Finite-interval residue comparison for shallow circuits
does: Replace a long integer interval by independent residues for shallow Boolean tests without traversing the joint period.
use_when: Many translated divisibility tests occur but the Boolean depth is fixed and each small collection of moduli fits inside the interval.
kind: comparison
field: Analytic number theory and Boolean circuits
status: proved
checked: CHECKED by Codex by hand for decoding, nonnegative density correction and error scales. Braverman theorem cited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf Part I §3, finite residue comparison
found: 2026-12-22
---

## Statement

**PROVED using CITED bounded-independence theorem.** There is an absolute $C_1$ such that for fixed $A>C_1+20$, fixed integer $l\ge1$ and sufficiently large $L$, take any subset of primes $\le e^L$ not dividing $l$, and optionally the single modulus $l$. Consider a Boolean circuit of depth at most 20, size at most $\exp(L^6)$, with unbounded fan-in AND/OR and negated or positive residue equalities at arbitrary offsets. Its acceptance probability on one uniform integer in any interval of at least $\exp(L^A/2)$ consecutive integers differs by at most $e^{-L^{10}}$ from that on independent uniform residues, sharing a draw among all tests of the same modulus.

## Why it works

For residue $R_s$ adjoin independent uniform jitter $U_s\in[0,1)$ and take $B=\lceil L^{15}\rceil$ bits of $(R_s+U_s)/s$. Under the ideal law all bits are fair independent. Conditional on any residue the two ambiguous boundary cells give error at most $2s2^{-B}$ for all its tests at once. Decode by truth tables, depth at most 22 and size $\le\exp(L^{17})$.

**CHECKED.** Any $t=\lceil L^{C_1}\rceil$ selected bits use a joint modulus at most $le^{tL}$. Counting residues gives total variation $\Delta\le le^{tL}/|I|$. With $n\le e^{2L}$ bits the absolute mass of nonconstant Walsh coefficients of degrees through $t$ in the actual density $f$ is at most $2\Delta(t+1)n^t\le a=e^{-L^{11}}$. If their sum as a function is $H$, use $(f-H+a)/(1+a)$. It is nonnegative even where $f=0$, is exactly $t$-wise uniform and costs at most $3a/2$ in variation. In fact its distance is at most $a/(1+a)$ by viewing it as a mixture with density $1-H/a$. Take $C_1$ large enough for Braverman's fixed-depth theorem at error $a$. Both decoding errors and both distribution errors fit inside the stated bound.

## Limits

CITED antecedent for the correction is Alon–Goldreich–Mansour. This concerns test probabilities only. Large weighted sums must budget the absolute mass of coefficients multiplying these tests. Arbitrary computational gates are not allowed.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. Low-order marginal control of a Gibbs field does not give the tiny joint Fourier mass needed here.
- ARGUED (2026-12-22) · Untested. For higher shifted multiplicative correlations, first count the circuit depth of the path-deletion predicates and the number of weighted tests.
