---
name: Prescribing carries on resonant prime phases
does: Find many primes occurring exactly once in a reduced denominator by choosing an open set on each limiting torus.
use_when: Several powers of one prime matter and two large phase coefficients may remain rationally related.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED by Codex — rederived the character constraint, the two choices on the circle and the higher-power exclusion
source: https://github.com/Javilop/erdos-686-block-ratios/blob/3e0e184585cd446284eeec03cf7506a1f6d9d581/paper.pdf §2 Lemma 1, pp. 2–4 and §§3–4, pp. 4–7, especially (3)–(4)
found: 2026-12-26
---

## Statement

PROVED. Write $P_k(w)=\prod_{i=1}^k(w+i)$. Fix $\delta,C>0$. For all large integers $k$ and integers $k^\delta\le n,\ n+k\le m\le k^C$, put $X=\min(k,n)$. There is $c=c(\delta,C)>0$ such that at least $cX/\log X$ primes in $[cX,X/c]$ have $v_p(P_k(m)/P_k(n))=-1$.

Here is the part for $n=o(k)$, where one must prescribe several powers simultaneously. At level $j$, subtract the lower carry $\mathbf1_{\{k/p^j\}+\{n/p^j\}\ge1}$ from the analogous upper carry with $m$. Summing gives the valuation, by counting multiples.

## Why it works

PROVED. Take $t=n/p,\ K_j=k/n^j,\ M_j=m/n^j$, up to a fixed $d>C/\delta+1$. Pass to limits of the coefficients, $\rho=m/k$ and, when $\rho\to u/v$ in lowest terms, $\lambda_j=\lim(vM_j-uK_j)$, allowing infinities. With prime weights $(\log p)/n$ on compact positive $t$ intervals the base measure tends to $dt/t^2$. Given $t$, different levels are independent in the limit. Finite coefficients $B$ give $\{Bt^j\}$. A sole divergent coordinate is uniform. Two divergent coordinates are independent uniforms except at rational limiting ratio and finite $\lambda_j$. There the pair is
$$ (\{v\theta\},\{u\theta+\lambda_j t^j/v\}),\qquad \theta\ \text{uniform mod }1. $$
Lemma 1 kills any fixed character for which some coefficient of $\sum_j(h_j K_j+g_j M_j)t^j$ diverges in modulus. The coefficients are polynomially bounded. The paper uses a prime sum decomposition and derivative tests, switching derivative order by a nonsingular matrix of rising factorials, and a prime number theorem integral for small coefficients.

CHECKED. In the exceptional pair only multiples of $(-u,v)$ survive, exactly as in the display. For $b\ge1$ and any shift $z$, try $x=1/(8b)$ if $0<\{1/8+z\}\le3/4$, otherwise $x=3/(8b)$. Then $0<\{bx+z\}<1-x$ in either case. Set $\theta=x/v$ and $b=u/v$, or use $(1/4,1/4)$ for free pairs. This avoids every upper carry. Choose $t$ just below a large integer within $1/(16\lim\rho)$, or $1/16$ for infinite limit. The first $x$ exceeds this width, forcing the lower carry. If a level has two positive finite limits $B,bB$, its index $s$ is at least two. On that short interval $Bt^s$ sweeps a whole unit interval $[a,a+1]$. Use the same choice at $a+x$ with $z=ba$. Otherwise avoid integer endpoints for positive finite limits and choose a free second coordinate in $(0,1-x)$. Zero limits approach from above. Higher $n/p^j$ tend to zero. All constraints hold on a neighborhood of positive measure. A sequence defeating every $c$ would contain just such a subsequence.

## Limits

ARGUED. The carry construction described here needs the small-start regime. For comparable or larger starts the paper uses a return of a floor difference or detects unequal first carries by a Fourier coefficient, then excludes lower square divisors. No effective threshold follows from subsequence selection. I did not audit the uniform prime exponential sum estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The time or momentum scale would have to carry a nonlinear arithmetic phase with a verified cancellation estimate. A positive Wilson integral alone gives no such prime average.
- Erdős 686 (2026-12-26) · PROVED in the source for polynomial heights. The argument leaves arbitrary heights open.
