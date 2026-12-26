---
name: Casimir mean and center parity of character products
does: Read the quadratic stiffness and the opposite-center response from two statistics of one positive occupation law.
use_when: A proposed SU(2) action is a superposition of products of characters and has been matched only near the identity.
kind: comparison
field: Lattice gauge theory
status: proved
checked: CHECKED by scan author by summing squared weights and constructing a matched-slope control by hand.
source: https://arxiv.org/pdf/2612.40411v1 §§III–IV pp. 4–6, (4), (6), (8), (10)
found: 2026-12-26
---

## Statement

PROVED for the finite, trivial-boost stack. Let $m\ge1$ be integral, $\lambda>0$, $E_k=k(k+2)$ and $E(n)=\sum_{k\ge1}E_kn_k$ for nonnegative integer occupations with $0<E(n)\le3m+1$. Put $F(U)=\sum_n\prod_k[\lambda(k+1)\chi_{k/2}(U)]^{n_k}$, where $\chi$ is the ordinary spin character. At $I$ normalize weights $\prod_k[\lambda(k+1)^2]^{n_k}$ to probabilities. For $U_\theta=\mathrm{diag}(e^{i\theta/2},e^{-i\theta/2})$,
\[
 -8\partial_{\theta^2}\log F(U_\theta)|_0=\mathbb E E/3,\qquad
 F(-I)/F(I)=\mathbb E(-1)^E.
\]
For $B=E/3$, its reweighted mean at $U_\theta$ equals $\mathbb E B-\theta^2\mathrm{Var}(B)/8+O(\theta^4)$ at fixed cap.

## Why it works

CHECKED. The weights $-k/2,\ldots,k/2$ have mean square $k(k+2)/12$, giving normalized character $1-E_k\theta^2/24+O(\theta^4)$. Differentiate the product, then its normalization. The central sign is $(-1)^k=(-1)^{E_k}$. The derivation also works with arbitrary fixed nonnegative coefficients on finite stacks of positive total weight.

## Limits

Pointwise center cancellation says nothing uniform about the surrounding peak. No estimate here controls boosts, the many-step remainder in (25)–(27), or the continuum identification in §VI E. Those claims carry no proof weight in this entry.

## Tried on

- Yang–Mills (2026-12-26), CHECKED as a falsifier. For even $m\ge4$ and $x=\tfrac12\operatorname{tr}U$, compare $x^m$ with $x^{m-2}(1+x^2)^2/4$ and with the Wilson factor $e^{m(x-1)}$. All have stiffness $m$. Both even polynomials give center ratio 1 versus $e^{-2m}$ for Wilson. Thus a test reading stiffness alone loses the center cost. This does not disprove a gap for any of these actions.
