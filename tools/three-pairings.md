---
name: Optimally pricing a third current pairing
does: Turn three Cauchy bounds with a shared quadratic constraint into a strictly stronger weighted four-point bound.
use_when: Two equivalent pairings and one more expensive pairing share a connected count.
kind: bound
field: Ising model and random currents
status: proved
checked: CHECKED the finite minimization and pole comparison by hand. The input current identities, analyticity and continuum passage were not independently verified.
source: https://github.com/tnflas/papers/blob/adfea5b6b7dfec4190cb72e5c10a71c411cf09be/Mathematics/Ising/35-High-Temperature-Ising-Mass-Curvature.pdf §§4.2–4.3, pp. 17–20, (4.6)–(4.15)
found: 2026-12-28
---

## Statement

PROVED. Let $T,B_i,Q_i\ge0$, $S$ real, $i=1,2,3$, satisfy $\sum_{i<j} B_iB_j\le T^2$ and $S^2\le (T+B_i)Q_i$ for each $i$. For $1/2\le q<1$ take
\[
x=\frac{2(1-q)}{1+2q+\sqrt{1+8q^2}},\quad w=\frac{(1+2x-x^2)^2}{2(1+x^2)}.
\]
Then $(1+x)(1+wq)S^2\le T(Q_1+Q_2+wQ_3)$. The factor $1+x$ after division by $1+wq$ is optimal among fixed third weights. In particular if $Q_3\le q(Q_1+Q_2)$ then $(1+x)S^2\le T(Q_1+Q_2)$.

## Why it works

CHECKED. At $T=0$ at least two $B_i$ vanish. Otherwise write $\tan\theta_i=B_i/T$. The constraint makes the cosine of the angle sum nonnegative, hence the sum at most $\pi/2$. The sum of the first two reciprocal factors $1/(1+\tan\theta_i)$ is smallest for equal angles saturating the remaining budget (differentiate at fixed sum). Put $y=\tan(\theta_3/2)$. The remaining minimum is that of $1+y+wG(y)$ on $[0,1]$ with $G(y)=(1-y^2)/(1+2y-y^2)$. Its derivative is $1-w/W(y)$, $W(y)=(1+2y-y^2)^2/[2(1+y^2)]$. The sign of $W'$ is that of $2-3y-y^3$, and $W(2-\sqrt3)=W(1)=1$. Thus the minimum for $w=W(x)$ is at $x\le2-\sqrt3$. Since $G(x)=q(1+x)$, testing this same point for any weight proves optimality. Equality in the reciprocal bounds is possible with equal first angles and all three Cauchy inequalities tight.

## Limits

CITED inputs in the paper are Huang's graph-count identities. PROVED application compares $-\partial_u^2 L_u(a)|_0$ with a multiple of $L_0(a)^2$. For an even isolated pole $Z(u)/(m(u)^2-a^2)$ with bounded analytic remainder, multiplying by $(m_0^2-a^2)^2$ and letting $a\uparrow m_0$ isolates $2Zm_0m''(0)$. ARGUED. This reads curvature of an existing massive pole.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Untested. Test a four-fundamental SU(2) integral for a positive common allocation and the quadratic constraint before optimizing. The three pair contractions obey a signed linear relation. Treating them as independent positive events is unjustified.
