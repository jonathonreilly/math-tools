---
name: A variational bound by redraws in a half-box
does: Replaces opposite-cut covariance by an optimized quadratic form of conditional innovations on one side.
use_when: The two changing cuts are exchanged by reflection and an absolute bound is needed for their integrated covariance.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: Codex derived the identity from reflection and the path derivative and checked the finite inner-product algebra in work/Variational.lean.
source: https://doi.org/10.5281/zenodo.25687462 §5 and https://doi.org/10.5281/zenodo.25556016 §2 for inputs, coverage/su2-lattice-2026-12-notes.md (B)–(C) for the new test
found: 2027-01-01
---

## Statement

CHECKED. In 4D SU(2) Wilson theory with positive $\beta$, even spatial periods at least four, $N$ spatial sites and time period $s=4q+2,\ q\ge1$, use equal multipliers $t\in[0,1]$ on the temporal plaquettes in steps $0,k=s/2$. Let $\mu_t$ denote this law, $S_i$ the sum of $1-\operatorname{tr}U_p/2$ at step $i$ across space. Let $W$ record spatial links on times $q+1,3q+2$. Take trials $G=\sum_e(I-P_e)h_e$ supported on the half containing step zero plus the walls. Use only free links of this half for $e$, with $P_e$ conditional expectation off that link. Trials may depend on $t$, with all functions square integrable against $dt\,d\mu_t$. Then
\[
\begin{aligned}
 B(G)&=\beta(3N-E_1 S_0)-\beta^2\int_0^1 E_t(2S_0G-G^2)\,dt\\
 &=2\beta^2\int_0^1\operatorname{Cov}_t(S_0,S_k)\,dt
 +\beta^2\int_0^1 E_t(S_0-E_t[S_0\mid W]-G)^2\,dt .
\end{aligned}
\]
The infimum equals the first term in the second line. $B(G)\le1/8$ suffices for $2\log Z_s-\log Z_{2s}<\log(7/6)$ at homogeneous coupling.

## Why it works

The open halves are conditionally independent reflected copies. Consequently their covariance is the variance of the prediction from the walls. The negative derivative of $E_t S_0$ equals $\beta$ times variance plus $\beta$ times that covariance. At zero, Haar temporal links give mean $3N$. Also $E_t[G\mid W]=0$. Complete the square. The closure of the trial space is the space centered conditionally on the walls and $t$, since membership in its orthogonal complement requires independence of every interior coordinate as a function. Use equivalence to product Haar at finite volume. For the implication, the squared length of the normalized Hilbert–Schmidt path in [diagonal-seam](diagonal-seam-su2-lattice-2026-12.md) is at most the integrated covariance times $\beta^2$, hence at most $1/16$.

For a finite dictionary $g_i=(I-P_{e_i})h_i$ put $A_{ij}=\int E_t g_i g_j\,dt,\ b_i=\int E_t S_0g_i\,dt$. The optimal subtracted amount is $\beta^2 b^\top A^\dagger b$ by orthogonal projection, since every null vector annihilates $b$. Any proposed coefficients $v$ give the safe amount $\beta^2(2 b^\top v-v^\top A v)$ without inverting an uncertain matrix. Only faces containing $e_i$ contribute to $b_i$. In $A_{ij}$ the support of each innovation must include the other's refreshed link for a nonzero term.

## Limits

The estimate needs absolute accuracy after summing over the cut. Exact $t$ integrals or certified enclosures are needed. There is no uniform rate of approximation by local dictionaries. U(1) also satisfies the variational identity.

## Tried on

- SU(2) staples (2027-01-01), FAILED for one parity alone. Summing the innovations of incident deficits over the even-base temporal links at step zero removes conditional variance $\sum r_e^2 m'(\beta t r_e)$ in expectation, $r_e$ the six-staple length and $m$ the tilted quaternion mean. The residual variance of $\sum r_e m(\beta t r_e)$ is still at least $36 N p_0^{110}m(9\beta/4)^2/62$ for $t\ge1/2$. Here $p_0$ is $e^{-12\beta}$ times the Haar mass of a chord ball of radius $1/48$. See coverage/su2-lattice-2026-12-notes.md after (C) for the disjoint star proof.
