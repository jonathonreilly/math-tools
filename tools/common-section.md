---
name: One common slice of a fibre power
does: Control total exceptional degree in every fibre by one global degree sum.
use_when: An exceptional component costs at least one unit of an integer defect when enlarged.
kind: local-to-global
field: Hodge theory and unlikely intersections
status: proved
checked: CHECKED the abstract projection inequalities, common-slice quantifiers and telescoping argument
source: https://hexagonmath.org/2612.05830v1 Prop. 6.1, (6.1)–(6.5) pp. 34–36
found: 2026-12-22
---

## Statement

PROVED for mixed flag-orbit dimension. CHECKED abstract form. Work over $\mathbb C$ with quasi-projective $P,B$ in fixed projective embeddings, $t=\dim P$, $Y$ relatively closed in $P\times B$, $m=t+1$. Let $R_i$ parametrize $(p,x_1,\ldots,x_i)$ with every $(p,x_j)\in Y$, $R_0=P$. Use Segre degrees of closures. On irreducible constructible sets and projections suppose an integer $d$ is monotone under inclusion, unchanged by relative closure, attained at very general points, zero on parameter-only sets, and for coordinate projections forgetting factors
$$0\le d(A)-d(\pi A)\le d(A')-d(\pi A')\quad(A\subseteq A').$$
Here very general excludes at most countably many proper closed analytic subsets. Set $e=d-\dim$. In an ambient set call a nonempty irreducible relatively closed subset optimal if every strict irreducible closed enlargement has larger $e$. Write $\Sigma$ for the sum of degrees of all optimal subsets, allowing infinity. Then for every $p$, $\Sigma(Y_p)\le\Sigma(R_m)$.

## Why it works

Fix finitely many fibre optima. For each position and each optimum choose a separate jointly very general point. If no one prefix slice of the projections of global optima realizes all these optima as components, at step $i$ take a missed $Z_i$ and append its chosen point. Enlarge $Q=\{p\}\times\prod Z_i$ to a maximal-dimensional $T$ with $e(T)\le e(Q)$, necessarily optimal. Let $T_i,Q_i$ denote closed prefix projections. The slice of $T_i$ over the chosen prefix contains some component $W_i$ strictly larger than $Z_i$. Applying the increment inequality first to the slice and then to the last coordinate yields
$$\Delta_i d(T)-\Delta_i d(Q)\ge d(W_i)-d(Z_i)\ge1+\dim T_i-\dim T_{i-1}-\dim Z_i.$$
The first step uses genericity on $Q_i$. Summing leaves $e(T)-e(Q)\ge m-\dim T_0\ge1$, impossible. On the common slice, projection does not increase Segre degree by multidegree expansion. Cutting by the fixed-prefix linear space bounds total component degree by Bézout. Take the supremum over finite lists.

## Limits

Separate slices for separate components would not bound the sum. CITED the flag-orbit increment input and arithmetic comparison. I did not verify the arithmetic degree bound, the mixed realization or the global Zilber–Pink claim.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No present Wilson use. One would need an integer defect with the projection inequality and a parameter dimension independent of the lattice. The method targets uniform unlikely-intersection bounds.
