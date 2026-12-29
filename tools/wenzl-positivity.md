---
name: Excluding overlap parameters by the first negative Wenzl trace
does: Convert a finite string of one-sided compression and trace laws into a polynomial sign test.
use_when: Neighboring projections have scalar compression, distant projections commute and each fresh trace factors.
kind: rigidity
field: Subfactor theory
status: proved
checked: CHECKED by Codex. Derived the one-sided recursion including the first zero and the infinite-string restriction.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-index.html — §5, HQ 1.3–4, 1.6 and 1.23, §7 for tower normalization
found: 2026-12-28
---

## Statement

PROVED (HQ 1.4), using the following indexing. In a unital complex star algebra take $K$ self-adjoint idempotents $e_0,\ldots,e_{K-1}$ and a cyclic linear trace $T$ with $T(1)=1$, $\Re T(p)\ge0$ for every self-adjoint idempotent. For real $t$, assume
$$e_{i+1}e_i e_{i+1}=t e_{i+1},\qquad [e_i,e_j]=0\ (|i-j|\ge2),\qquad T(w e_i)=t T(w)$$
for all valid indices and all $w$ in the unital algebra of earlier projections. Put $P_1=P_2=1$, $P_{j+1}=P_j-tP_{j-1}$ for $j\ge2$. If $2\le m\le K+1$ and $P_1,\dots,P_m>0$, then $P_{m+1}\ge0$. For arbitrarily long strings with the same $t>0$, either $t\le1/4$ or $1/t=4\cos^2(\pi/n)$ for an integer $n\ge3$.

## Why it works

CHECKED. Put $f_0=1$ and for $1\le j\le m-1$ set $e=e_{j-1}$, $f=f_{j-1}$,
$$ f_j=f-(P_j/P_{j+1})fef.$$
For $j=1$, $efe=e$. For $j\ge2$ insert the preceding recursion. Since $h=f_{j-2}$ commutes with $e$, the one-sided compression gives $efe=(1-tP_{j-1}/P_j)he=(P_{j+1}/P_j)he$. By induction $hf=fh=f$. Thus $(fef)^2=(P_{j+1}/P_j)fef$, proving self-adjoint idempotence and nesting of the new $f_j$. Cyclicity and the fresh trace law give $T(f_j)=P_{j+1}-tP_j=P_{j+2}$. This rederives the part of HQ 1.3 used here.

For $t>1/4$ set $\cos\theta=1/(2\sqrt t)$ with $0<\theta<\pi/2$. The recurrence gives $P_j=t^{(j-1)/2}\sin(j\theta)/\sin\theta$. The first nonpositive term must be zero, so $\pi/\theta$ is an integer.

## Limits

Stop before division by zero. Short strings impose only a finite test. I did not check conversion of an index infimum into a tower or realization of the permitted values.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, failed for ordinary conditional expectations on the full space. Both fix constants, so scalar compression forces $t=1$ there. For spin-singlet projections on three fundamental legs one instead gets $t=1/4$ by two contractions of a normalized antisymmetric tensor. This is exactly the continuous threshold, with no strict gap implied.
