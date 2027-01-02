---
name: A nilpotent enlargement preserving a balanced form
does: Approximates a simple-spectrum block plus a controlled complement by a nilpotent without increasing the norm of its bilinear form.
use_when: Operator approximants need simultaneous right and left residuals and an obstruction to weak mixing.
kind: construction
field: Linear dynamics
status: proved
checked: CHECKED by the reader for the flip, residual, similarity loss and form restriction.
source: https://arxiv.org/pdf/2612.37573 §6.4 Lemma 6.6 and Proposition 6.7 pp. 40–43, §2 Lemmas 2.2 and 2.5
found: 2026-12-26
---

## Statement

PROVED. Let $S$ on a complex Hilbert space of dimension $L\ge1$ have distinct eigenvalues $|\zeta_k-1|<1/2$ with unit eigenvectors forming the columns of $X$. Let the bilinear form $\beta$ satisfy $\beta(Sx,y)=\beta(x,Sy)$. Fix $0<\alpha<1/2$, $f(z)=1-\alpha+\alpha z$, $c\ge1$ integral, $\gamma>0$. For integer $N\ge2$ with
\[
(45/4)N^{-1/2}\max(\mathrm{cond}_2 X,c(3/2)^{c-1})\le\gamma
\]
one can adjoin $L(N-1)$ dimensions with operator $Y$ and form $\beta'$ and find $Q$ with
\[
Q^N=0,\quad \ker Q^{N-1}\cap E=\{0\},\quad
\|Q-(S\oplus Y)\|\le\gamma,\quad
\|Y\|\le1+\max|\zeta_k-1|,\quad \|f(Y)^c\|\le\max|f(\zeta_k)|^c+\gamma
\]
where $E$ is the old space. The form $\beta\oplus\beta'$ is balanced for $Q$ with norm $\|\beta\|$.

## Why it works

CHECKED. For each $\zeta$ set $b=(1-\alpha)(\zeta-1)/|f(\zeta)|$ and use the forward truncated shift $U$ of length $N$. Take $A=|f(\zeta)|(1-|b|^2)U(I-\bar b U)^{-1}$. It has no constant term. Writing it as a translated disk automorphism of $U$ gives $\|f(A)\|\le|f(\zeta)|$. Set $\omega=f(\zeta)/|f(\zeta)|$, $z=(\omega+b)/(1+\bar b\omega)$. The unit vector $y_j=N^{-1/2}(\sqrt z)^{N-1-2j}$, $0\le j<N$, is fixed by conjugate reversal $C$. Only the first coordinate of $(U-z)y$ survives. As $|b|<1/2$, the residual for $A-\zeta$ is at most $15/(4\sqrt N)$ and the adjoint residual agrees by $CAC=A^*$.

Compress to $y^\perp$ for each summand of $Y$. The three discarded errors cost at most three residuals. Telescope powers before using the similarity $X\oplus I$ on the distinguished directions. Distinct eigenvalues force off-diagonal pairings to vanish. Weight each flip form $\langle x,Cx'\rangle$ (linear first) by $\beta(v_k,v_k)$ and transport it by inverse similarity. Mixed terms vanish since $Cy=y$. The nonzero initial coordinate ensures the last power survives.

## Limits

Large dimension may be necessary. This produces a nonnormal operator. The full tower proving hypercyclicity was not checked. A nonzero balanced form obstructs simultaneous transitivity by comparing $\beta(T^nx,y)$ and $\beta(x,T^ny)$ on small neighbourhoods.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Failed for a positive self-adjoint transfer matrix. A self-adjoint nilpotent vanishes.
