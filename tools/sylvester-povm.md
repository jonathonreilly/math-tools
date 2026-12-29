---
name: Turning entropy comparison into a measurement with fixed probabilities
does: Produces a finite semidefinite bound on information loss with the outcome probabilities fixed by the input marginal.
use_when: A relative entropy is compared across diagonal filters and dropping the marginal constraints makes the relaxation too weak.
kind: bound
field: Quantum information
status: proved
checked: CHECKED by Codex by hand for the two integrals and the quadratic remainders. Channel identities and integer Gram certificates not replayed.
source: https://doi.org/10.5281/zenodo.25644033 §3.1 pp. 3–4, Lemma 3 and (7)–(9), equality use in §5
found: 2026-12-28
---

## Statement

**PROVED** for the channel branches there. **CHECKED** sufficient algebraic hypotheses. Work in finite dimensions with natural logs. Let $A$ be a state on $R\otimes B$, $b=\mathrm{Tr}_R A>0$, $E_j$ coordinate rank-one projections on $B$. Suppress identity factors on $R$. Take $A_i\ge0$, $b_i=\mathrm{Tr}_R A_i$, diagonal $D_i\ge0$, $d_{ij}=(D_i^2)_{jj}$, $P_i$ the support projections of $D_i$. Require $A_i=P_i A_i P_i$ and
$$
\sum_iD_i^2 A_i P_i=A,\qquad A-\sum_i d_{ij}A_i\succeq0\quad(\text{every }j),
$$
and $\Theta=\bigoplus_i D_i A_i D_i$ a state with the same $R$ marginal. For $Z$ the flagged output define $H_j=b-\sum_{i:d_{ij}>0}D_i^2 b_i D_i^2/d_{ij}$. Then
$$
 I_A(R;B)-I_\Theta(R;Z)
 \le \max_{N_j\succeq0,\ \sum N_j=I,\ \mathrm{Tr}(bN_j)=b_{jj}}
 -\sum_j\mathrm{Tr}(H_jN_j).
$$

## Why it works

**CHECKED.** Put $C=I_R\otimes b$ and solve $AZ_t+tZ_t C=A$. In left and right eigenbases the entry is the overlap times $a/(a+tc)$ for eigenvalues $a,c$. Set $N_j=\int_0^\infty\mathrm{Tr}_R(Z_t^*E_j Z_t)\,dt$. Integrating $Z_t C Z_t^*$ gives $A$ because $\int_0^\infty c a^2/(a+tc)^2\,dt=a$ and off-diagonals cancel by orthogonality. This fixes the probabilities. Integrating $Z_t^* Z_t$ gives the entries of $A$ in the $C$ basis times the divided differences of $\log$. After partial trace this is $D\log_b[b]=I$.

For the entropy of $X$ relative to $Y$ integrate the maximum of $2\Re\mathrm{Tr} XZ-\mathrm{Tr}XZZ^*-t\mathrm{Tr}YZ^*Z$ minus $\mathrm{Tr}(X)/(1+t)$ against $dt/t$. Completion of squares gives the displayed Sylvester solution. Test branch $i$ with $D_i^+Z_tD_i$ (inverse on support). The linear parts sum exactly. The left quadratic savings have coefficients $A-\sum_i d_{ij}P_i A_iP_i$, and the right savings give $H_j$. The support hypothesis makes each left coefficient positive semidefinite. Integrating and reversing the sign bounds the information loss.

## Limits

**CHECKED.** Without support compression one must check the two identities with the compressed matrices. A singular marginal needs a support-preserving approximation. The paper uses a channel-specific limit. Its global optimum also needs the separate certificates of §4.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** A finite channel comparison would require compatible positive branch blocks. Kill it if the filter identities fail even on the first two representation sectors. A mutual information bound alone does not control the full transfer trace.
