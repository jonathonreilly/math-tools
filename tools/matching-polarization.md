---
name: Binary polarization on disjoint sets
does: Cancel all intermediate terms in a simultaneous Boolean shift while keeping each product on disjoint supports.
use_when: A product of shares is visible to a team only if its factor labels are disjoint.
kind: algebraic
field: Circuit complexity
status: proved
checked: Codex checked the marginal construction and independently built the degree-two weights
source: https://hexagonmath.org/pdf/2612.08020v1 §4, Lemmas 4.1–4.3, pp. 17–20
found: 2026-12-26
---

## Statement

PROVED. Take \(r\ge1\), \(D\ge1\) a power of two, \(k=rD+D-1\). For each \(r\)-set \(S\subset[k]\) let \(z_S\) be a bit. Put \(\alpha_A=\prod_{i\in A}\alpha_i\) for bits \(\alpha_i\). There are binary weights on matchings \(M\) of \(D\) disjoint \(r\)-sets such that over \(\mathbb F_2\)
\[
G(z,\alpha)=\sum_M g_M\alpha_{[k]\setminus\cup M}\prod_{S\in M}z_S,\qquad
G((z_S+\sigma\alpha_S)_S,\alpha)+G(z,\alpha)=\sigma\alpha_{[k]}
\]
for both bits \(\sigma\). Compute the weights by solving \(\sum_{M\supset L}g_M=1_{L=\emptyset}\) for every smaller matching \(L\).

## Why it works

PROVED. First give ordered \(j\)-tuples weights whose marginal after deleting **any** position is the previous weight, starting at one for the empty tuple. The complex of disjoint sets with distinct colors from \(j\) colors fills mod-two cycles through dimension \(s\le j-2\) for ground size \(N\ge rj+s+1\). Attach stars of the last color in lexical order. For set \(A\) the attachment is a union of smaller complexes avoiding \(A\) and one \(x\notin A,\ x<\max A\). A \(b\)-fold intersection has \(N-r-b\) points, enough for dimension \(s-b\). Glue by splitting a cycle and filling the common boundary. Weight the faces missing one color by the previous rule. Each face missing two has two equal contributions, so fill this cycle to obtain the next rule. Forget order. For \(|L|=j\) the marginal acquires factor \(\binom Dj\), even at all interior ranks. Only the empty submatching survives the shift.

CHECKED independently for \(D=2\). On \(2r+1\) points cyclically take the consecutive \(r\)-sets. Join starts differing by \(r\) modulo \(2r+1\). This odd cycle has disjoint endpoints on each edge, even incidence and odd total weight.

## Limits

A full table of matchings can be enormous. Even \(D\) alone does not suffice for this proof. For \(D=6\) the rank-two coefficient is odd. The circuit lower bounds were not verified.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. XOR cancellation is lost over real Boltzmann weights.
