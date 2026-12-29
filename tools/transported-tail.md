---
name: Cancelling repeated boundary crossings with a transported tail
does: Convert a moving-boundary flux inequality into a lower bound on the initial reserve using only one tail moment.
use_when: The boundary may be crossed repeatedly but all outward crossings have an identifiable exceptional initial label.
kind: bound
field: Transport equations and relativity
status: proved
checked: CHECKED by Codex. Checked the flux sign, the integrating factor and the optimal threshold.
source: https://hexagonmath.org/2612.10650v1 §5, Theorem 2 steps 3–5. Earlier statement at https://hexagonmath.org/pdf/2612.09648v1#page=8.
found: 2026-12-28
---

## Statement

PROVED in the retitled paper. CHECKED general form. Let $X\ge0$ be absolutely continuous on $[0,T]$, $\mu$ a finite positive measure on nonnegative initial labels $Z$ with $\int Z\,d\mu\le M$, and $b>0$. For every $\ell>k\ge b$ suppose there is an absolutely continuous reserve $P\ge0$ with $P(0)\le\mu\{Z>k\}$. Suppose a signed integrable flux $J$ (possibly depending on $\ell,k$) satisfies
\[
X'\le a X-f/\ell+J,\quad P'\le a P-J
\]
a.e. with the same integrable $a,f$ for every threshold, $f\ge0$, $c=\int_0^T e^{-\int_0^s a} f(s)\,ds>0$. Here $X$ may also depend on the thresholds provided $X(0)$ is common. Then
\[
X(0)+\mu\{Z>k\}\ge c/k,\qquad X(0)\ge (c/b)e^{-M/c}.
\]

## Why it works

CHECKED. Advect a cutoff $\chi$ of initial labels equal to one on every outward crossing, between zero and one otherwise. If $J$ integrates signed relative velocity times positive energy, the negative flux in $P'$ is at most $-J$ even on inward trips. This charges current stored energy instead of accumulating unsigned crossings. Add the inequalities, integrate, and send $\ell$ down to $k$. Integrating the resulting tail inequality from zero to $K\ge b$, using $c/b$ below $b$, gives $KX(0)+M\ge c(1+\log(K/b))$. Choose $K=b e^{M/c}$.

PROVED instance. In advanced time $v$ on $[0,R/6]$ set $d=3R/4$, $w=1+v/d$, $a=1/[2(d+v)]$, $f=1/(2Rw^8)$ after dividing the two reserves by $R$. Then $c=(1-(9/11)^{15/2})/20$. The metric-weighted radius deficit is paired with the energy of tagged particles inside the moving sphere. Characteristics with initial label $\le\ell$ cannot cross outward.

## Limits

ARGUED. All thresholds must be available with one common initial deficit. A threshold-dependent moment bound destroys the exponential estimate. I did not check exterior evolution or the cited Einstein–Vlasov inputs. The detailed proof used here is from the retitled version.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open for budgeting errors only. In an interpolation separating rare large fields, test whether the signed loss of one observable reappears with the opposite sign in the derivative of a transported reserve. Kill on a two-way crossing if only an absolute flux bound is available. No such Wilson transport or group-selective drift has been established.
