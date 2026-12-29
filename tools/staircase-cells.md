---
name: Interval transport through substituted itineraries
does: Find all launches realizing a recursively substituted path in linear time in the substitution depth.
use_when: A piecewise translation has a closed family of induced profiles and path lengths grow under substitution.
kind: multiscale
field: Polygonal billiards
status: proved
checked: CHECKED by Codex (reconstructing the seed interval, profile transformations and end constraints). The full geometric classification was not checked.
source: https://hexagonmath.org/2612.07489v2 §§3–5, staircase exchange, one-step lemma and exact-cell theorem
found: 2026-12-27
---

## Statement

PROVED in the paper. This is the positive-profile, open-interior version. For $0<\alpha<\pi/2$, let $P=(\kappa_f,\kappa_g,\phi)$ give
$$
g_h=\kappa_g\cos(\phi+2h\alpha),\quad f_h=\kappa_f\cos(\phi+(2h+1)\alpha),\quad L_h=f_h+g_h .
$$
A level $h\ge0$ has coordinate $0<y<L_h$. Use only strict interiors. Start at $h=0$ with $f_0<y<L_0$. Below $g_h$ take $D$ to $h-1$ adding $f_{h-1}-g_h$ to $y$, or finish with $F$ if $h=0$. Between $g_h$ and $g_h+g_{h+1}$ take $U$ to $h+1$ adding $f_{h+1}-g_h$. Above that take $Z$ at the same level subtracting $g_h+g_{h+1}$.

For $W=L_1'\cdots L_n'$ on $S,R,T$ seek the launches for $\tau_{L_1'}\cdots\tau_{L_n'}(ZF)$, rightmost first. Each operator first substitutes simultaneously, fixing unlisted letters, then prepends the indicated prefix. Put $\lambda=2\cos\alpha$.

| operator | substitutions | prefix | matrix on the two amplitudes |
|---|---|---|---|
| $S$ | $U\to UZ,\ D\to DZ$ | $Z$ | $\left(\begin{smallmatrix}1&\lambda\\0&1\end{smallmatrix}\right)$ |
| $R$ | $Z\to UZD$ | empty | $\left(\begin{smallmatrix}\lambda&-1\\1&0\end{smallmatrix}\right)$ |
| $T$ | $U\to UZ,\ D\to ZD,\ Z\to UZD,\ F\to ZF$ | $Z$ | $\left(\begin{smallmatrix}\lambda&1\\1&0\end{smallmatrix}\right)$ |

Let $r_i$ count $R,T$ in the first $i$ letters, $H=r_n$. Require $-\pi/2<\phi_0$ and $\phi_0+(2H+2)\alpha\le\pi/2$. From the desired profile $P_0$ obtain $P_i$ by the **inverse** matrix of $L_i'$ on the previous amplitude column, with phase $\phi_0+r_i\alpha$. Here assume positive amplitudes and $f_h\ge g_{h+1}$ at $0\le h\le H-r_i$ for each $i$.

At $P_n$ initialize
$$
(l,u,c)=(\max(f_0,g_0+g_1),\ \min(L_0,2g_0+g_1),\ -g_0-g_1).
$$
For $i=n,\ldots,1$ use the gaps of $P_i$ and $G=g_0(P_{i-1})$. Update as follows.

- $S$ adds $g_0+g_1$ to both endpoints and subtracts it from $c$.
- $R$ adds $G-g_0$ to both endpoints, keeping $c$.
- $T$ sets $(l,u,c)=(K-u,K-l,g_0-c-K)$ for $K=2G+L_0+f_0$.

Then use **the new profile** $P_{i-1}$ and clip to
$$
l\gets\max(l,f_0,-c),\qquad u\gets\min(u,L_0,g_0-c).
$$
The answer at $P_0$ is $(l,u)$, empty for $l\ge u$. Given admissibility, this takes $O(n)$ real arithmetic operations.

## Why it works

CHECKED. The launch must start in $(f_0,L_0)$ and close at $y+c\in(0,g_0)$, which gives both clips. One $Z$ before closing gives the initialization. The cosine addition identity gives the matrices, for example the new $g_{h+1}$ under $R$ equals the old $f_h$ and makes the new $f_h$ equal to $f_{h-1}+f_h-g_h$ with $f_{-1}=G$.

PROVED. The one-step lemma conjugates whole substituted blocks to one old translation. The intermediate inequalities follow from adjacent landings. In particular an up move needs its landing below $L_{h+1}$, supplied by the next block opening with an up move for $R,T$. This works because $UD$ never occurs. The only free constraints left are at the two ends. The $T$ conjugacy reverses orientation, so the two endpoints must be swapped.

## Limits

ARGUED. A general word with immediate reversals needs a new proof of intermediate admissibility. This version discards boundary conventions, does not extend the dynamics past the used levels and omits the paper's treatment of signed inverse profiles. I did not audit the passage from triangles to all panels or the companion branch thresholds.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use seen. A block integration would need exact closure on a few parameters and deterministic feasibility constraints. Sums over noncommuting holonomies lack the interval ordering used here.
