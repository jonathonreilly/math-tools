---
name: A class-four obstruction using an augmentation ideal and a shear
does: Construct a nilpotent group violating the subgroup Ingleton inequality by a factor of two.
use_when: One needs a small-prime countermodel to a proposed universal intersection inequality.
kind: counterexample
field: Finite groups and entropy
status: proved
checked: CHECKED by Codex on intersection counts and the fourth commutator
source: https://hexagonmath.org/2612.09558v1 p. 6, §7, specializing the earlier construction cited there as [5]
found: 2026-12-28
---

## Statement

**PROVED.** Let \(P=\mathbb F_2^3,\ J\) the even-sum arrays on \(P\), \(e_i\) the coordinate vectors in the full array space, \(V=\mathbb F_2\oplus P,\ v_i=(1,i)\). Multiply on \(J\times J\times V\) by adding entries and adding \(\sum_i x_i y'_i v_i\) to the last coordinate for inputs \((x,y,z),(x',y',z')\). Take the semidirect product by \(P\) translating arrays by \(k\) and sending \((c,w)\) to \((c,w+ck)\). In the fiber at shift \(k\) use subgroups with the following base coordinates, \(x,y\in J,\ t=e_0+e_k\):
\[
 A=(x,0,0),\ B=(0,y,0),\ C=(t,y,y_0v_0),\ D=(x,t,x_kv_k).
\]
The group has order \(2^{21}\) and class four. With concatenation denoting intersection,
\[
 \frac{|AB||AC||AD||BC||BD|}{|A||B||CD||ABC||ABD|}=2.
\]

## Why it works

**CHECKED.** Bilinearity gives associativity and the shear sends \(v_i\) to \(v_{i+k}\). Conjugate the axes in the full array group by an opposite-axis \(e_0\) to get \(C,D\). Each subgroup has \(8\cdot128\) elements. The numerator factors are \(8,8,64,64,8\). The two 64s require shift zero and one extra zero bit. In \(CD\) a nonzero shift would require \(v_0=v_k\), so all three denominator intersections are trivial. In the group algebra the three basis translation differences square to zero and their product is the all-ones array. Modulo \(V\), the third lower central term has constant arrays. A further commutator lands in central \(0\oplus P\), and pairing a constant first array with \(e_i+e_0\) on the second gives \(v_i+v_0\ne0\) for \(i\ne0\).

## Limits

The coordinate vectors used for conjugation are outside \(J\). The construction certifies a class threshold together with the paper's lower bound. It says nothing about minimum order. No replay of the author's Lean project.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Use only as a rejection test. A proposed entropy inequality for arbitrary noncommuting coset observations fails on uniform cosets here. No Wilson Gibbs realization is established.
