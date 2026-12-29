---
name: Two-coordinate comparison of block resolvents
does: Iterate a cross-scale form estimate while losing only a summable multiple of the running spectral parameter.
use_when: A fixed loss at each scale would change the desired dynamical exponent.
kind: multiscale
field: Critical Ising dynamics
status: proved
checked: CHECKED by Codex by square completion and the scalar inequality blockSlack in Lean.
source: https://doi.org/10.5281/zenodo.25650533 Props 2.2–2.3 and Thm 3.1, pp. 4–5
found: 2026-12-26
---

## Statement

**PROVED** under the paper's static inputs. **CHECKED** comparison step. Let $H_j$ be bounded nonnegative self-adjoint operators on a common real Hilbert space, $E_j(v)=\langle v,H_jv\rangle$. For adjacent scales $R=Br$ take $\lambda_R=2B^2\lambda_r>0$, $B>1$. Put $h_j=\lambda_j(H_j+\lambda_j I)^{-1}m$ and $d_j=\langle m-h_j,m\rangle$. Suppose for $f=h_r$, $u=h_R$ there is $F$ such that
$$
\|u-F\|\le C\sqrt{E_R(u)},\qquad
|\langle H_r f,F\rangle|\le \frac\theta B\sqrt{E_r(f)+n^2\|H_r f\|^2}\sqrt{E_R(u)}
$$
with $C,n\ge0$, $0\le\theta\le1/4$. Then with $C'=C+\sqrt2\theta n$,
$$
d_r\le(1+4C'^2\lambda_R)d_R .
$$
Uniform constants and final parameter $\lambda_*$ give product loss at most $\exp(4C'^2\lambda_* /(1-1/(2B^2)))$.

## Why it works

**CHECKED.** $d_j=\|m-h_j\|^2+E_j(h_j)/\lambda_j$. Expand $m=(m-u)+(u-F)+F$ against $m-f=H_rf/\lambda_r$. Set $A=\|m-u\|$, $Y=\sqrt{E_R(u)/\lambda_R}$. Bound the two fine coefficients separately and use Cauchy–Schwarz in these two coordinates to get
$$
d_r^2\le d_r\big[(A+C'\sqrt{\lambda_R}Y)^2+2\theta^2Y^2\big].
$$
The bracket is at most $(1+4C'^2\lambda_R)(A^2+Y^2)$ by completing a square. Zero $d_r$ is immediate.

**PROVED** application. On exceptional annulus events the smoothed coarse gradient has small energy. Off them the fine gradient has small energy. Splitting the pairing yields the small cross term. The paper uses increasing resolvent averages and CITED pinned comparison and susceptibility bounds.

## Limits

This controls loss of covariance from above, a slow-mode result. It gives no lower bound on energy. I checked neither those static inputs nor all of §§4–7.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a direct gap argument. $H_j=0$ passes with $F=u$, and $d_j=0$ for every input. For a future comparison first derive a bound in the required direction on the transfer generator, then test whether the loss is summable. Heat-bath time need not be physical time.
