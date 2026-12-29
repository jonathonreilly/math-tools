---
name: "Bridge one bad overlap at many dyadic lengths"
does: "One finite near-giant on local markers plus intensity on dyadic lengths forces infinite percolation."
use_when: "Connections exist only at sparse distances, so consecutive good blocks must overlap and several unused lengths can repair one gap."
kind: multiscale
field: "One-dimensional long-range percolation"
status: proved
checked: "CHECKED by Codex. Checked the conditional independence, positions across the gap, error induction and limiting density. Did not audit all seed constructions."
source: "https://hexagonmath.org/2612.07433v1 §3, renormalization with overlapping blocks, definitions in §2"
found: 2026-12-28
---

## Statement

**PROVED.** On \(\mathbb Z\), independently place Poisson edges of mean \(\lambda' J_d\) on pairs at distance \(d\), \(J_d\ge0,\sum_d J_d<\infty\). Fix \(\lambda_0>0,\,0<\theta_0\le1\) and a positive integral power of two \(Q\) (allow \(1\)) with \(J_Q>0\). Let \(\lambda'\ge\lambda_0\), \(N=2^s\), \(L\) dyadic, \(4Q\le L\le N/R_0\). For \(n_1>0\) mark a point \(x\) when its cluster in the induced window \([x-L/4,x+L/4]\) has at least \(n_1\) vertices. Write \(F(A)\) for marked points in \(Q\mathbb Z\) whose entire window lies in \(A\). Choose \(W_0\) with \(\lambda_0W_0\ge256Q/(3\theta_0^2)\).

For \(R_0\) sufficiently large and \(\epsilon_0>0\) sufficiently small depending only on \(\theta_0,Q\), the following imply \(\Pr(0\leftrightarrow\infty)\ge\theta_0/(16Q)\).
1. \(2^jJ_{2^j}\ge W_0\) for every \(j\ge s\).
2. The origin is marked with probability \(\theta\ge\theta_0\).
3. With probability at least \(1-\epsilon_0\) one cluster induced on \(I=(0,N]\) misses at most \(\epsilon_0 N/Q\) points of \(F(I)\).

## Why it works

**CHECKED.** Use half-blocks of lengths \(h_0=N/2,\ h_{n+1}=2^r h_n,\ r=r_0+n,\ r_0\ge10\). A good double block has at least \(\theta h_n/(2Q)\) internal markers in each half and a single cluster missing at most \(\epsilon_n' h_n/Q\) block markers per half. Start at \(2\epsilon_0\), increase by \(L/h_n+2\cdot2^{-r/2}\) each step, keeping \(\epsilon_n'+L/h_n\le\theta_0^2/16\). The first loss pays for windows hitting a seam. Consecutive good clusters intersect.

Two disjoint failures cost at most \(2\cdot4^r p_n^2\) for bad probability \(p_n\). Otherwise all failures have adjacent indices, leaving at most one uncovered half-block between nonempty good runs. Drop a side shorter than \(2^{r/2}\) half-blocks using the second loss. For two longer sides and \(d=2^ih_n,\ 2\le i\le\lfloor r/2\rfloor\), an interval of length at least \(3d/4\) translates across the gap. Paired markers there use disjoint endpoint windows. Hoeffding on alternating length-\(L\) subintervals and subtraction of misses leave at least \(\theta_0^2(3d/4)/(4Q)\) aligned pairs on the two clusters. Union the count failures over possible gaps before selecting the runs.

The selection used lengths below \(2h_n\). Fresh lengths therefore miss with conditional probability at most \(q=\exp[-3\lambda_0\theta_0^2W_0r/(64Q)]\le e^{-4r}\). Thus
\[
 p_{n+1}\le2\cdot4^r p_n^2+2\cdot2^r p_n q+Cr2^r e^{-c\theta_0^4 h_n/L}.
\]
The first two terms at \(p_n\le2^{-4r}\) are at most \(2^{1-6r}+2^{1-7r}\). Choose \(R_0\) large to absorb the last term and \(\epsilon_0\) small for the initial step. Good blocks then have probability at least \(1/2\), with a cluster of size at least \(\theta_0 h_n/(4Q)\). Average over \(2h_n\) sites and let \(n\to\infty\).

## Limits

**ARGUED.** Building the initial block is a separate obligation. Many disjoint endpoint pairs alone cannot justify the fresh edge law. Reusing the tested long edges when choosing the runs breaks the product bound.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, untested.** Look for overlapping good transfer regions only if a reserve of conditionally fresh bridges is available. Test whether conditioning on the chosen regions fixes the proposed repair variables. No such reserve is supplied by nearest-neighbor gauge dynamics.
- **Bäumler–Hutchcroft continuity question (2026-12-28), ARGUED, open in this use.** A dense kernel with \(d^2J_d\to\infty\) can have \(dJ_d\to0\). The direct dyadic test then fails. Sum over a band of translations and check that marker concentration survives simultaneous alignment before attempting a continuity proof.
