---
name: Two-sided deletion in current switching
does: Bound the weight of a wrong four-point pairing by two deterministic correlations on smaller graphs.
use_when: A switching argument leaves a nonconnection event and full-graph correlation bounds lose too much.
kind: comparison
field: Ising random currents
status: proved
checked: CHECKED by factoring the two restricted sums and tracing the split probabilities by hand.
source: https://doi.org/10.5281/zenodo.25651779 pp. 2–3, Theorem 2.1 and Lemma 2.2
found: 2026-12-26
---

## Statement

PROVED. On a finite connected simple graph with positive Ising couplings \(J_e\) and zero field, let \(Z_H(T)\) sum \(\prod_e J_e^{n_e}/n_e!\) over nonnegative integer edge counts on \(H\) with odd-degree set \(T\). Write \(g_H(T)=Z_H(T)/Z_H(\varnothing)\). Fix any open background and disjoint nonempty even vertex sets \(A,B\). Restrict \(Z_G(T)\) to no connection from \(A\) to \(B\) through background or positive counts, obtaining \(W_T\). Then
\[
 W_{A\cup B}\le g_{G-A}(B)W_A\le g_{G-A}(B)g_{G-B}(A) W_\varnothing.
\]
Deletions remove vertices and incident edges.

For four distinct vertices write \(F=g_G(abcd)\) and for each pairing \(i=(A_i,B_i)\) put \(x_i=g_G(A_i)g_G(B_i)\), \(u_i=g_{G-A_i}(B_i)g_{G-B_i}(A_i)\), \(K=(\sum_i x_i-F)/2\). For two independent normalized sourceless currents, let \(D\) be the probability both target pairs are connected in the union. Then \(0\le F^2-D\le\sum_{i\ne\mathrm{target}}u_i(x_i-K)\), sharp on a cycle.

## Why it works

PROVED. Expose the set reached from \(A\). The inside weight cancels and the complement ratio is at most \(g_{G-A}(B)\) by ferromagnetic monotonicity (CITED). Expose from \(B\) for the second inequality. On a cycle a feasible split leaves the entire necessary opposite arc.

CHECKED. With all four sources in the first current alone, switching one pair gives \(F(p_{\rm all}+p_i)=x_i\), hence \(Fp_{\rm all}=K\). Switching both target pairs turns the deficit into the weight of the two other splits with all four sources in each current. Freeze the first and apply the restricted bound to the second. This accounts for exactly \(x_i-K\), with no independence assumption on the two paths.

## Limits

Requires positive deletion monotonicity, even sources and a switching identity preserving the union. This is stronger than an unrestricted second-moment estimate only when deletion actually changes the correlations. No infinite-volume check.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open for a different representation. Expose the two sides of a winding defect and retain compulsory deletions. First require a positive switching law for surfaces with controlled boundary. A fixed-lift ferromagnetic center model fails the cube test in the batch notes.
- Critical Ising scaling in three dimensions (2026-12-26). ARGUED, untested. Test whether removed sets force extra decay beyond the full-graph four-point bound. Bounded local deletions may give only a constant gain.
