---
name: Pinning opposite ends of a continuant collision
does: Bound simultaneous word and frequency collisions by forcing a prefix from the error and a suffix from the rational part.
use_when: Polynomial continued fractions have bounded letters and the Fourier frequencies have a common approximation scale.
kind: counting
field: Function-field continued fractions
status: proved
checked: CHECKED the ultrametric separation, prefix inequality and count of boundary-straddling words by hand. Global numerical constants and enumerations were not replicated.
source: https://hexagonmath.org/2612.09677v1 §§3–7, especially §6 common prefix and major arc lemmas
found: 2026-12-29
---

## Statement

PROVED. Over $A=\mathbb F_2[T]$, use $|x|=2^{\deg x}$ in $\mathbb F_2((1/T))$, max norm for vectors and $\|x\|$ for distance to the polynomial lattice. A word has letters of degree 1 or 2 and degree their sum. Let $c_Y$ be the first column of the ordered product of matrices $\left(\begin{smallmatrix}a&1\\1&0\end{smallmatrix}\right)$ for letters $a$ and $F_n=2^n\mathrm{Fib}_{n+1}$ the number of degree-$n$ words.

Take integer $L\ge0,\kappa\ge2$, $s=2L+\kappa+2$, $t=\lfloor L/2\rfloor$, $j=\lfloor(\kappa-1)/2\rfloor$ and $d-s\ge j+t+2$. Let $Z$ consist of Laurent fractions with digits only at $T^{-1},\ldots,T^{-d}$ whose last continued-fraction convergent $a/m$ of denominator degree $\le\lfloor d/2\rfloor$ has $\deg m=L$. Require $|\theta-a/m|=2^{\kappa-d}$ for $\kappa>2$, or at most $2^{2-d}$ when $\kappa=2$. For $i=0,1$ put $\sigma=s-i$, $N'=d-\sigma$. Allow degree-$N'$ words, requiring first letter degree two if $i=1$. For each fixed allowed $(\theta',Y')$, at most $3F_{N'-j-t}$ allowed $(\theta,Y)$ satisfy
$$\|\theta c_Y-\theta'c_{Y'}\|<2^{-\sigma-1}.$$

## Why it works

The error part has size at most $2^{\kappa-\sigma}<2^{-2L}$, below the first nonzero rational separation. Thus the rational difference is integral and primitivity forces $m=m'$ and $ac_Y=a'c_{Y'}\bmod m$. Eliminate the second error by a determinant. When $\kappa>2$, this gives degree below $2N'-1-\kappa$. Removing the longest common prefix of degree $j_c$ preserves the determinant. Distinct first remaining letters give degree at least $2(N'-j_c)-4$ by expanding the first column once. Hence $j_c\ge j$.

Take the shortest prefix reaching $j$ and the longest remaining suffix of degree at most $t$. Fix the middle word. Invert the prefix and middle matrices modulo $m$. Two candidate suffixes have determinant divisible by $m$ and degree at most $2t-1<L$, forcing equality by primitivity and monicity. This fixes $a$, then the first coordinate fixes all $d$ digits. For $t=0$ the suffix is empty. The only extra middle words arise when the suffix boundary cuts a degree-two letter, giving at most $F_{N'-j-t}+4F_{N'-j-t-1}$.

## Limits

Uses exact digit separation and two possible letter degrees. The paper combines this with a complementary determinant exclusion and level sets to bound the second moment of denominator multiplicities. Positive proportion leaves exceptional denominators.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use. The real Wilson action has no ultrametric separation.
- Mesirov–Sweet conjecture (2026-12-29) · PROVED by the paper that a positive proportion of denominators work. A uniform positive count for every denominator remains beyond this second-moment argument.
