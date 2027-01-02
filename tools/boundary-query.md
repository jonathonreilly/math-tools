---
name: Boundary rank by commuting Bellman updates
does: Find one adaptive policy optimal for all increasing hit utilities and every finite query budget.
use_when: One noisy coordinate moves one lattice step and other actions cannot jump past a boundary label.
kind: comparison
field: Sequential decision theory
status: proved
checked: CHECKED by hand the terminal exchange, harmonicity and tie-preserving induction. Error exponent not independently verified.
source: https://hexagonmath.org/2612.09460v1 Thm 1, §2 pp. 1–3
found: 2026-12-29
---

## Statement

PROVED. For \(K\ge2\) let a random subset \(S\) have probability \(c_{|S|}\) per set with nonnegative normalized weights. Query one item at a time with replacement, receiving its membership bit flipped independently with common probability \(0<p<1/2\). Start scores at zero and add \(+1\) for a positive response or \(-1\) otherwise to the queried score. For every integer \(T\ge0\), \(1\le r<K\), query any item of descending rank \(r\) or \(r+1\) at each step and return any top \(r\) as \(A\). This maximizes \(E U_{|S|}(|S\cap A|)\) for every family of nondecreasing real utilities. Random relabeling makes the policy minimax at each fixed size.

## Why it works

CHECKED. Under the all-absent law put \(\rho=(1-p)/p\). Each set's likelihood \(\rho^{\sum_{i\in S}x_i}\) is harmonic for \(L_i v=pv(x+e_i)+(1-p)v(x-e_i)\). Pairing sets interchanged across a proposed list swap proves the terminal top rule. With one step, a strict boundary gap allows a common optimal list after either response. At a tie, querying outside its class cannot improve the value, while actions in the class are equivalent and cannot hurt. For the induction fix a boundary label \(j\). After moving any unequal label \(i\) by one, \(j\) remains eligible with suitable tie choices. Thus \(L_i v_n=L_iL_jv_{n-1}=L_jL_i v_{n-1}\le L_jv_n\). Use symmetry for equal labels. Uniform relabeling equalizes utility over sets of each size.

## Limits

Unequal noise, nonexchangeable sets or larger jumps remove parts of the proof. The paper treats a single-target prior extension separately. Fixed deadline and confidence stopping are different problems.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Neighboring Wilson conditional updates generally fail the commutation identity.
