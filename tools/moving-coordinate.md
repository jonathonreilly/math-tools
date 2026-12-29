---
name: Moving a shared coordinate in a two-root certificate
does: Extends strict sign witnesses for two positive roots even when a shared coordinate has no strict witness.
use_when: Independent constant and diagonal terms are adjustable but fixing the same coordinate at both roots imposes a fragile equality.
kind: construction
field: Positive polynomial systems
status: proved
checked: CHECKED by Codex by hand, including a fixed point extension to several coordinates. Author certificates not replayed.
source: https://doi.org/10.5281/zenodo.25643868 English PDF §4 Lemma 7 and §5 Lemma 8 pp. 4–5
found: 2026-12-28
---

## Statement

**PROVED for one shared coordinate in three variables. CHECKED extension.** Consider
$$F_i(z)=u_i-d_i z_i+\sum_r K_r\delta_{ri}z^{a_r}$$
with finitely many fixed real columns $\delta_r$, nonnegative integer multi-indices $a_r$, and positive $K_r$. Let $\lambda>0$ differ from $\mathbf1$, and put
$$S_i=\sum_r K_r\delta_{ri},\quad A_i=\sum_r K_r\delta_{ri}(\lambda^{a_r}-1),\quad B_i=A_i-(\lambda_i-1)S_i.$$
Suppose $(\lambda_i-1)A_i$ and $(\lambda_i-1)B_i$ are positive for every changed coordinate. For any fixed finite extension by extra terms with sufficiently small positive coefficients, there are positive $u,d$ giving roots $\mathbf1$ and $\lambda'$ with unchanged active coordinates and arbitrarily small movement of the originally shared coordinates. The old $K_r$ stay fixed in this normalized system.

## Why it works

**PROVED.** At changed coordinates use $d_i=A_i/(\lambda_i-1)$ and $u_i=B_i/(\lambda_i-1)=d_i-S_i$. The strict signs persist for small extra coefficients and movements $t_e=\lambda'_e-1$ in a closed box of radius $0<\tau<1$. Evaluate $S,A,B$ with all terms and the moved point. At a shared coordinate choose $M_e>\max(0,S_e,\sup|A_e|/\tau)$ and put $d_e=M_e,\ u_e=M_e-S_e$. Solve $M_et_e=A_e(t)$ by the intermediate value theorem. **CHECKED** for several such coordinates the continuous map $(A_e(t)/M_e)_e$ maps the box into itself, so Brouwer suffices. Strict inequality in one active coordinate keeps the roots distinct.

**PROVED dual test.** For the exact ratio $\lambda$ write $s_i=\operatorname{sgn}(\lambda_i-1)$. If $p_i,q_i\ge0$ with $p_i+q_i>0$ somewhere active make
$$\sum_i s_i\delta_{ri}\big[p_i(\lambda^{a_r}-1)+q_i(\lambda^{a_r}-\lambda_i)\big]\le0$$
for each present term, two roots at this ratio are impossible. Summing with weights $K_r$ would give $\sum_i|\lambda_i-1|(p_id_i+q_iu_i)>0$. To certify a family, divide log ratios by the ordering hyperplanes of the monomials, include lower dimensional faces and parametrize simplicial cones by integer generators. Exponentiating replaces each positive ray parameter by $1+t$, $t>0$. Clear positive denominators and check coefficient signs. A tree on which terms are present can stop at a contained witness or a containing excluded set.

## Limits

**CHECKED.** The construction can require unbounded diagonal coefficients as the allowable movement shrinks. It gives neither stable nor isolated roots. Fixed $u,d$ invalidate the repair. Complete exclusion requires covering every nontrivial ratio, including ties.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No direct use. Independent balancing coefficients would change the prescribed Wilson action. A dual sign test could only be used after deriving a suitable finite family of constraints.
