---
name: Induction Gram matrix for two dimensions
does: Bound all conjugates of a pivotal index by the Frobenius–Perron index.
use_when: A unital algebra inclusion lacks a positivity assumption on the chosen categorical trace.
kind: algebraic
field: Fusion categories
status: proved
checked: CHECKED the adjunction and conjugate argument, exactness and cyclotomicity imported
source: https://hexagonmath.org/2612.05817v1 Thm 1.5 and §§2.1–2.3 pp. 5–8
found: 2026-12-22
---

## Statement

PROVED. In a complex fusion category let $Y\hookrightarrow X$ be a unital inclusion of nonzero Frobenius algebras (nondegenerate product pairing), with $\dim\operatorname{Hom}(1,X)=1$. For simple right modules $M_a,N_b$ over $Y,X$ set $F_{ab}=[M_a\otimes_Y X:N_b]$. Then $q=\mathrm{FPdim}(X)/\mathrm{FPdim}(Y)=\rho(FF^t)$. If pivotal dimension $d(X)\ne0$, then $d(Y)\ne0$ and every conjugate of $d(X)/d(Y)$ lies in $\mathrm{Spec}(FF^t)\cap(0,q]$. Both indices are totally positive cyclotomic integers. If $q<4$ then $q=4\cos^2(\pi/n)$ for $n\ge3$.

## Why it works

Connectedness descends. Nondegeneracy forces every nonzero right ideal to map onto the unit by the counit, hence to contain the unique unit copy. CITED exactness of simple algebras here gives semisimple modules. For either dimension character let $u,v$ be its values on the two lists. Restriction gives $F^tu=v$. Relative tensor product scales dimension by the index $c$, giving $Fv=cu$. For pivotal dimension the scaling uses a separability projector and proportional regular characters since $\dim\operatorname{Hom}(Y,1)=1$. Applying the same equations first to $1\to Y$ gives $\sum_N|d(N)|^2=d(Y)\sum_V|d(V)|^2$ over simple modules and objects, ruling out zero because $X$ is a module. The integral Gram matrix captures conjugates. Below four apply Kronecker to $z^2-(q-2)z+1$ and take the largest conjugate.

## Limits

CITED cyclotomicity of fusion-ring characters. I did not check all pivotal trace conventions or the later classification and enumerations. Positivity of the FP vector selects the top eigenvalue. A pivotal vector need not do so.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct application. The full SU(2) representation category has infinitely many simple objects. Truncation without a compatible tensor product invalidates the induction step. Natural target is the possible indices of finite-depth subfactors.
