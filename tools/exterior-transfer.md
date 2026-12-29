---
name: Transferring a valued field embedding by exterior patching
does: Replace branch disks by trivial covers and preserve a specified embedding into a completion through an analytic exterior map.
use_when: A local trivialization exists on every sheet of a collar but need not descend with the cover.
kind: local-to-global
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex for splitting at wild indices, tracking the valued point and the normality step.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-p-adic-section-conjecture-October-6-2026/main.pdf §3, patching and point transfer, §6, realization in the completed tower
found: 2026-12-26
---

## Statement

**PROVED.** Let $k/\mathbb Q_p$ be finite, $\Omega=\widehat{\bar k}$, $C\to X$ a finite surjection of smooth proper connected curves over $\bar k$, degree $d$. Around each branch value $b$ choose disjoint coordinate disks in $X_\Omega^{\rm an}$ with parameter $t_b$ where the inverse cover is a disjoint union of disks $t_b=z^{e_c}$. Let $Y\to X_\Omega$ be finite surjective with $Y$ smooth proper connected. Choose $0<r_b<R_b$ in the value group inside each disk. Suppose $t_b$ admits an analytic $m_b$th root on the full inverse image of $r_b<|t_b|<R_b$, with every $e_c$ over $b$ dividing $m_b$. Then a connected finite étale cover $V_\Omega\to Y$ admits an analytic map over $X_\Omega$ to $C_\Omega$ on the inverse image of $U=X_\Omega^{\rm an}\setminus\bigcup_b\{|t_b|\le r_b\}$.

Suppose $V_\Omega\to X_\Omega$ descends to $V\to X$ over $\bar k$. Fix compatible embeddings $\Omega,\bar k(X)\hookrightarrow H$ into a complete nonarchimedean field with the former isometric, giving an analytic point of $U$. If $\bar k(V)$ embeds in $H$ over this $\bar k(X)$, then so does $\bar k(C)$.

## Why it works

**CHECKED.** On the collar a root $q_b$ gives distinct factors $Z-\zeta q_b^{m_b/e_c}$ for all $e_c$th roots of unity. Differences are analytic units even when $p\mid e_c$, since the coordinate never vanishes and every nonzero field constant is invertible. Glue the pullback over $U$ to the trivial degree-$d$ algebras inside the larger disks. No two interiors meet. Proper GAGA (CITED) algebraizes the result. Take a component, which still surjects.

Transport the actual $H$-point from $V$ to its base change, through the chosen isomorphism and along the analytic exterior map, retaining the map of completed residue fields. The resulting point on $C$ lies over the generic point of $X$, hence is generic. This gives the desired embedding. In a common algebraic closure inside a completion, a finite normal extension has the same image under every base embedding fixing the ground field.

## Limits

The analytic exterior map need not extend over the disks or descend. A single root on one component cannot glue the entire algebra. The geometric input producing suitable $Y$ and descent of covers are separate. I did not verify the invoked algebraization or birational section theorems.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Agreement on an exterior does not imply equality of the weights summed over its fillings.
- Section conjecture over number fields (2026-12-26) — ARGUED, open. Test whether local valued points determine a common global point. The source’s §8 finite-descent criterion requires an extra global equality.
