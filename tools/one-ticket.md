---
name: One-ticket obstruction and rounding with slack
does: Identifies an exact denominator penalty and a linear saving away from the next probability grid.
use_when: A continuous lottery has binding nonnegative rows and a nearby integer grid misses its total by one.
kind: bound
field: Discrete optimization and metric voting
status: proved
checked: Codex checked all three integer cases, the off-grid rounding and the local Taylor loss by hand. Lean checked the signed ticket obstruction for integer-scaled shares.
source: https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/three-candidate-lottery/paper/Three-Candidate-Lottery-EN-HJ-Yeo.pdf §§1–2 and §§5–7, Lemma 4 and equations (7)–(11), pp. 6–8
found: 2026-12-28
---

## Statement

**PROVED.** For $a,b,c>0,\ a+b+c=1$, put $t=(a,b,c),\ \ell=(1-a,a,0)$ and
$$
M=\begin{pmatrix}0&a&a\\1-a&0&b\\1-a&1-b&0\end{pmatrix}.
$$
Let $u$ be the least value admitting a probability vector $p$ with $2Mp\le u(\mathbf1-t)$ and $2\ell_i p_i\le u(1-\ell_i)$ for every $i$. Define $u_K$ by requiring $Kp$ integral for integer $K\ge1$, and set $N=K+1$. If all three matrix rows bind at an optimizer $p$ and $Np$ is integral, then $Ku_K=Nu$. **CITED** metric interpretation via the paper's distortion reduction for rankings $132,231,321$ of shares $a,b,c$.

**PROVED · Quantitative rounding.** Assume $0.47<a<0.48,\ 0.42<b<0.43,\ c>0.09$. For any probability $p$, write $v=Np,\ f_i=\{v_i\},\ s=\sum f_i$. Let $\rho$ be $0,1-\max f_i,\min f_i$ for $s=0,1,2$, respectively. Some nonnegative integer $n$ of sum $K$ satisfies $\|n-v\|_\infty\le1,\ M(n-v)\le-(\rho/20)\mathbf1$. A separate integer vector of sum $N$ lies within $\rho$ of $v$ in the same norm.

## Why it works

**CHECKED.** At an integral $v$, deleting one occupied ticket works by monotonicity. Conversely $\delta=n-v$ is integral of sum $-1$. If $\delta_1\le-1$, row one gives $a(-1-\delta_1)\ge0$. Otherwise $\delta_1\ge0$. For $\delta_2\ge0$ use row three, and for $\delta_2\le-1$ use $\delta_3\ge-\delta_1$ in row two to obtain at least $c\delta_1$. A binding row cannot improve.

For sum $N$ round up the largest $s$ fractions. For sum $K$ delete one ticket if $s=0$, and floor if $s=1$, when every row sees two fractions summing to at least $\rho$. At $s=2$ add $e_3$ to the floors if $1-f_1\ge\rho/4$. The three errors are
$$
-a(1-f_1),\quad -cf_1-b(1-f_2),\quad -(1-a)f_1-(1-b)f_2 .
$$
Otherwise add $e_1$. Row one loses $a(f_2+f_3)$. In the other rows the increase is at most $0.53\rho/4$ and the decrease at least $0.42\rho$. This proves the common saving.

## Limits

Extra constraints must be slack uniformly to use the off-grid gain for large $K$. For a worst case near a smooth stationary maximum, one can tune the **instance** by rounding $Np$ and locally inverting the map to optimal probabilities. An invertible derivative and a bounded Hessian then give only $O(N^{-2})$ loss. Neither the local inverse nor the global exclusion of other faces follows from rounding. I did not check all interval bounds for the global maximum.

## Tried on

- Denominator costs for voting lotteries (2026-12-28) · **PROVED** for three alternatives in the source. **ARGUED** in larger dimensions first seek an integral vector of sum $-1$ strictly improving every active row. Such a vector invalidates the obstruction for positive large ticket counts.
- Yang–Mills (2026-12-28) · **ARGUED** no comparable integer deficit on a simplex of transfer states is known here.
