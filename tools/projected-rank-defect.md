---
name: A compensated rank defect for two filtrations
does: Bound the total discrepancy across all cutoffs by the number of events with local rank near those cutoffs.
use_when: An exact comparison stabilizes in high degrees but the actual image mixes low and high labels.
kind: bound
field: Equivariant Morse theory
status: proved
checked: Codex checked the projected lift by hand and the rank arithmetic in Lean (regularCut and exceptionalCut).
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Infinitely-many-closed-geodesic-images-on-every-Riemannian-sphere-September-24-2026/paper.pdf §8, finite-pair localization and finite-cut defect bound
found: 2026-12-26
---

## Statement

PROVED (linear algebra of §8). Work over a field. At each event suppose finite-dimensional spaces in the displayed degrees form commutative diagrams with exact rows for consecutive q,
$$
\begin{array}{ccccccccc}
 A_{q-1}&\to&C^q&\to&A'_q&\to&A_q&\to&C^{q+1}\\
 \downarrow\epsilon_{q-1}&&\downarrow\lambda_q&&\downarrow\epsilon'_q&&\downarrow\epsilon_q&&\downarrow\lambda_{q+1}\\
 V&\xrightarrow{\delta}&W&\xrightarrow f&V'&\xrightarrow i&V&\xrightarrow{\delta}&W .
\end{array}
$$
Primes denote the next stage. The lower spaces are direct sums of integer labels. Maps f and i preserve labels, $\delta$ raises them by one. Put $E_q=\mathrm{im}\,\epsilon_q,\ P=P_{\le j},\ J=2j,\ L=PV$. For $j\ge1$ set
$$
 D_q=\dim L-\dim PE_q,\quad
 H_J=\dim(E_J\cap\ker P),\quad t_J=\dim\ker\epsilon_J,\qquad
 \Phi_j=D_J+D_{J-1}+H_J+t_J .
$$
If $W^j=W^{j+1}=0$ and the three $\lambda_{J-1},\lambda_J,\lambda_{J+1}$ are injections onto PW, then $\Phi'_j-\Phi_j\le0$. At any other j the absolute change is ≤ $6M$ provided the relevant local $C^q,W$ have dimension ≤ M. Thus starting from zero, with at most b exceptional j per event and finitely supported potentials, N events give $\sum_j\Phi_j\le6MbN$.

## Why it works

CHECKED. Write $r=\mathrm{rank}(\delta|_L),\ r_q=\mathrm{rank}(\delta|_{PE_q})$, $a=\dim f(PW)$. For $z\in E_q,\ q=J-1,J$, commutation puts $\delta z$ in PW. Also $\delta Pz$ is low because $W^{j+1}=0$. The high contribution must vanish. Thus a projected vector killed by $\delta$ has an actual lift with zero connecting class by injectivity at $q+1$. Consequently $i(PE'_q)=PE_q\cap\ker\delta$, with kernel $f(PW)$ by local surjectivity onto PW. So
$$
 \Delta\dim L=a-r,\quad \Delta\dim PE_q=a-r_q,\quad
 \Delta\dim A_J=a+r-r_{J-1}-r_J.
$$
Use $H_J+t_J=\dim A_J-\dim PE_J$. The hidden increase $r-r_{J-1}$ cancels against the preceding deficit, leaving $\Delta\Phi_j=r_J-r$. At an exceptional index the kernel and cokernel of each projected restriction cost at most M by exactness and projection of the actual cokernel. Apply the coefficients $2,-2,-1,1$ of $\dim L,\dim PE_J,\dim PE_{J-1},\dim A_J$.

## Limits

In the paper V is reflection cohomology at a half-length cut, A also sees the half-turn at twice that cut. PROVED under finitely many prime images. Uniform crossing windows and localization bound b and M, with $N=O(1+a_{\rm cut})$. I checked the algebra given those inputs, not the analytic crossing models. Replacing $PE_q$ by $E_q\cap L$ changes the argument. Approximate commutation alone need not preserve a rank.

## Tried on

- CHECKED · Yang–Mills (2026-12-26) · The [translate test](../work/openai/b32/translation-test.md) uses the dimension of an actual exceptional subspace. A sublinear exceptional rank plus a trace-norm error of smaller order than the number of translates suffices there. ARGUED · The four-term potential would require exact comparison maps to bound this rank. Those maps are missing.

- ARGUED · Yang–Mills (2026-12-26) · Untested for an energy-filtered comparison of transfer states before and after blocking. Look for a commuting diagram with a physical-energy cutoff and an error summable over complementary sectors. Kill the proposal if it only controls the count of boundary representations. Each representation can carry growing multiplicity, and even tiny off-diagonal errors can change exact ranks.
- ARGUED · Closed-geodesic infinitude on compact rank-one symmetric spaces (2026-12-26) · Test the uniform crossing ranks and the two adjacent empty labels first. The algebra is insensitive to the type of loop space.
