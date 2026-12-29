---
name: Balancing a norm equation by integral conjugation
does: Decide two prescribed determinant values with a finite search that retains all divisibility conditions.
use_when: Eliminating a trace constraint leaves a Pell equation with extra congruences.
kind: algebraic
field: Arithmetic of quadratic forms
status: proved
checked: CHECKED expansion, conjugation on the norm factors and the search radius by hand. No search or sieve replay.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/gaussian-trace/paper.pdf §12 Theorem 10, pp. 42–43 and §17 Proposition 7, p. 71
found: 2026-12-28
---

## Statement

PROVED. Over $R=\mathbb Z[i]$ write $(z,u,v)$ for the traceless matrix with top row $(z,u)$ and bottom row $(v,-z)$, $Q=z^2+uv$. Take $T=(z,u,v)\equiv I\bmod(1+i)$ with $D=Q(T)$ nonsquare, $r$ associated to $1+i$, $p$ an odd Gaussian prime. Put $h=D+r-p,\ K=u^2(h^2-4Dr)$. Then $Q(X)=r,Q(T-X)=p$ has an integral solution exactly when
\[
y^2-4Dw^2=K,\quad a=(y+uh)/(2D),\quad x=(w+za)/u,\quad c=(h-2zx-va)/u
\]
with $y,w,a,x,c\in R$. Take $X=(x,a,c)$. For any $s,l\in R$ with $s^2-Dl^2=1,\ |s|^2+|D||l|^2>1$, it suffices to test
$|w|^2\le |K|((|s|^2+1)/|D|+|l|^2)/8$.

## Why it works

CHECKED. Expand with $h=2zx+uc+va,\ w=ux-za,\ y=2Da-uh$. Conjugation by $sI+lT$ is integral with inverse $sI-lT$ and scales $y\pm2\sqrt D w$ by $(s\mp l\sqrt D)^2$. Their product is nonzero by odd valuation of $4Dr$ at $1+i$. Put $E=\max|s\pm l\sqrt D|$. Use an integer power to put the first modulus within a factor $E$ of $\sqrt{|K|}$. Their difference is bounded by $(E+E^{-1})\sqrt{|K|}$. Square and use $E^2+E^{-2}=2(|s|^2+|D||l|^2)$. CITED Dirichlet's unit theorem for orders gives such a unit by taking a fourth power in $R[\sqrt D]$.

## Limits

ARGUED. A unit can be enormous. The field norm equation alone drops the three divisions. This decides a fixed pair, and an infinite orbit need not give even one more prime value.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Compact conjugation cannot provide the expanding and contracting pair used here.
