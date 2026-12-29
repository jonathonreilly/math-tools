---
name: Choosing a Pell obstruction from the index valuation
does: An odd part in the index difference turns a trace recurrence into a uniform nonsquare test.
use_when: A Pell orbit must meet a square condition and fixed moduli leave an infinite residue class.
kind: algebraic
field: Diophantine equations
status: proved
checked: CHECKED by Codex by deriving the reversal identity and computing the stable Jacobi classes
source: https://doi.org/10.5281/zenodo.25656245 §§3–4 pp. 1–2, odd-index case
found: 2026-12-26
---

## Statement

PROVED. Let (1+√3)(7+4√3)^t=U_t+V_t√3. For all odd integers t≥3, 4V_t+5 is not a square. More generally for a norm-one real quadratic unit ε with integral half-traces a_j=(ε^j+ε^{−j})/2, any integer sequence X_s=Aε^s+Bε^{−s} satisfies
\[
X_{s+2jq}\equiv-X_s\pmod{a_j}
\]
for positive j, odd positive q and nonzero a_j. Thus a Jacobi symbol −1 for b−cX_s modulo an odd positive a_j excludes b+cX_{s+2jq} from squares.

## Why it works

CHECKED. The recurrence X_{s+2j}+X_s=2a_j X_{s+j} flips the sign at each jump. Write t−1=2·2^r q and take j=2^r, s=1. Since V₁=11 the residue is −39. For r=0 this is 3 mod 7. Otherwise a₂=97 and a_{2j}=2a_j²−1 keep residues 1 mod 8 and 19 mod 39. Quadratic reciprocity gives (−39/a_j)=(1/3)(6/13)=−1 in Jacobi notation. No primality of a_j is needed.

## Limits

One must find stable residue classes, and index s itself escapes. The paper uses a different tripling modulus for positive multiples of three. I did not replay that formal proof.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen.
- Erdős's disjoint consecutive-block LCM question, ARGUED. After cancelling repeated small primes, first test whether another block length gives a norm-one recurrence and a simultaneous square condition. The quartic pairing behind length four need not survive.
