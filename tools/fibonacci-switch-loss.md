---
name: Exact switching loss for two Fibonacci matrices
does: Compute the loss of a fixed-count matrix product from its optimal block ordering as a sum of local charges.
use_when: Two positive-coordinate updates compete and one needs the cost of interruptions as well as the maximum.
kind: bound
field: Extremal continuants
status: proved
checked: CHECKED the recursions for the potential and the clean-gap reduction by hand.
source: https://doi.org/10.5281/zenodo.25651253 pp. 4–6, Lemma 3.1, Theorem 4.1 and Corollary 4.2
found: 2026-12-26
---

## Statement

PROVED. Set \(P=\left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right)\), \(B=\left(\begin{smallmatrix}0&1\\1&1\end{smallmatrix}\right)\), \(F_0=0,F_1=1\), \(F_{i+2}=F_{i+1}+F_i\). For a word \(W\) with \(a,b\) copies respectively, start a row \((u,v)=(1,1)\). Before each right multiplication let \(s,t\) be the respective remaining counts including this letter. Charge \(2F_s F_t (v-u)_+\) for \(P\) and \(2F_s F_t (u-v)_+\) for \(B\). Then
\[
 {\bf1}^T W{\bf1}=F_{a+b+3}-F_a F_b-\sum\mathrm{charges}.
\]
Only the two block orders maximize, coinciding if one count vanishes.

## Why it works

CHECKED. Put \(C(s,t)=F_{s+t+3}-F_sF_t,\ X(s,t)=F_s F_{t+2}+F_{s+1}F_{t+1}\).
The potential is \(\min(u,v)C+(u-v)_+X(s,t)+(v-u)_+X(t,s)\). After \(P\) it equals \(uC(s-1,t)+vX(s-1,t)\). Use \(X(s,t)=C(s-1,t)\), \(C(s,t)=C(s-1,t)+X(s-1,t)\), \(X(t,s)=X(s-1,t)+2F_s F_t\). Swap letters for the other step. Only a switch leaving a later return costs anything.

For the signed continuant \(D_{i+1}=D_i+\epsilon_iD_{i-1},D_0=D_1=1\), act on \((D_{i-1},D_i-D_{i-1})\) by \(P\) for plus and \(N:(x,y)\mapsto(x+y,-x)\) for minus. Since \(N^3=-I,\ PN=B\), reduce minus gaps modulo three. With at least one plus, zero end residues and internal residues zero or one, the magnitude is the stated product on the internal gaps, reading the signs in reverse for the action.

## Limits

A residue two gives a reflection, outside this positive product. A nonzero end residue changes the test vector. The fixed-count identity does not choose the optimal admissible counts on its own. No Lean replay.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, untested. A recursion with two distinct blocking operations might admit a potential in the remaining counts. First check closure of a positive two-coordinate update and nonnegative switch loss. No such reduction is known here.
