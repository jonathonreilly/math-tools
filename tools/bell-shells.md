---
name: Bell measurements that retain every shell outcome
does: Converts exact local decoupling and a pure-product overlap estimate into exponential overlap decay for a whole stabilizer span.
use_when: Selecting a single purification outcome would have exponentially small probability.
kind: local-to-global
field: Quantum information
status: conditional
checked: CHECKED by Codex by contracting the doubled indices and summing the complete measurement records.
source: https://hexagonmath.org/2612.08184v2, Section Bell measurements on separating shells, Separating shells theorem and pure-product estimate
found: 2026-12-26
---

## Statement

PROVED conditional on a pure-product bound. On qubits let $\chi(v)$ be the least number of pure stabilizer rays spanning $v$, with $\chi(0)=0$. For a unit $x$ take disjoint register pairs $A_i,B_i$, $i=1,\ldots,m$, all registers mutually disjoint and uniformly bounded in size. Write $C_i=(A_i\cup B_i)^c$. Assume
$\rho_{A_i C_i}=\rho_{A_i}\otimes\rho_{C_i}$ and $\rho_{\cup B_i}=\bigotimes_i\rho_{B_i}$ for $x$. Put $z_i=\mathrm{vec}(\rho_{A_i})/\|\rho_{A_i}\|_{\rm HS}$. Suppose for all subsets $S$ and vectors $w$ on their doubled interiors,
\[
|\langle\bigotimes_{i\in S}z_i,w\rangle|^2\le K^2 q^{|S|}\chi(w)\|w\|^2,\quad K\ge1,\quad0<q<1.
\]
Then $|\langle x,v\rangle|^2\le K\chi(v)\|v\|^2\prod_i(1-p_i+p_i q)^{1/2}$ where $p_i=\mathrm{Tr}(\rho_{B_i}^2)/\dim B_i\ge(\dim B_i)^{-2}$ and dimensions are Hilbert dimensions.

## Why it works

Measure each pair of shells in $x\otimes\bar x$ in the Bell basis. CHECKED contracting the identity bra on $B_i$ gives $\mathrm{vec}(\rho_{A_i C_i})/\sqrt{\dim B_i}$, so success detaches $z_i$. Independence of successes follows from the shell law. Resolve all unused registers in the computational basis. Each record map $K_h$ sends a stabilizer to zero or a stabilizer ray, so $K_h(v\otimes\bar v)$ has rank at most $\chi(v)^2$. Cauchy–Schwarz over **all** records uses $\sum K_h^*K_h=I$ on the comparison side. The reference side contributes $E q^{\#\mathrm{successes}}=\prod_i(1-p_i+p_iq)$.

## Limits

CITED the paper invokes Gamboa Salazar under a stated exponential approximate-rank bound on tensor powers of the T state, plus uniform distance from normalized stabilizer code projectors for the disk marginals. I did not reprove that input. Perfectly correlated shell bits can give no successes with probability one half even with good one-shell marginals. Growing shell dimensions lose the probability floor.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct Wilson bound. Exact disk–exterior independence would already be very strong, and a growing physical shell pays a vanishing dimension factor. A projected sector with bounded effective rank and a bound on the generating function of successes would need its own proof.
