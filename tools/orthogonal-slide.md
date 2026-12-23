---
name: Convexity after exchanging two angular parameters
does: Exclude an extremal angle configuration by sliding two linked orthogonality constraints.
use_when: The moving angles are convex in different coordinates and one subtotal has known sign of derivative.
kind: rigidity
field: Discrete geometry
status: proved
checked: CHECKED here, reparametrization, composition and endpoint argument by hand
source: https://arxiv.org/pdf/2612.31643v1 Lemmas 3.3–6, 4.4, 6.2 on pp. 3–7
found: 2026-12-22
---

## Statement

PROVED. Use acute or right angles $\theta=\arccos|\langle u,v\rangle|$ of unoriented unit lines in $\mathbb R^3$. Fix $E,E'$ at angle $0<t<\pi/2$ and their common normal $N$. Take unit $n\in N,e\in E$ and $U=\mathbb R(\cos s\,n+\sin s(e\times n))$, $V$ normal to $U,E'$, $0<s<\pi/2$. Set $\alpha=\theta(N,V)=\pi/2-\arctan(\cos t\tan s)$. Define
\[
H(s,t)=\arctan(\tan s\cos t)+\arctan(\tan t\cos s)+\arcsin(\sin s\sin t)-s-t .
\]
For fixed finite line lists $A,B$ and real $\lambda,\mu$, let $F(s)=\sum_A\theta(U,a)-\lambda s$, $G(\alpha)=\sum_B\theta(V,b)-\mu\alpha$. On an open interval with no right angle in either sum, $-H(s,t)+F(s)+G(\alpha)$ is convex in $\alpha$ if $F$ is nonincreasing, or in $s$ if $G$ is nonincreasing.

## Why it works

The internal cross angles sum to $3\pi/2-t-H(s,t)-s-\alpha$. This follows from the right-angle pentagon $N,E,U,V,E'$ and also gives $H(s,t)=H(\alpha,t)$. Lemma 3.4 gives concavity of $H$ in its first argument. CHECKED $\tan s\tan\alpha=\sec t$, so the change is its own inverse, with derivative $-\cos t/(1-\sin^2t\sin^2s)$ decreasing. Each external angle is locally $\arccos(C\cos u)$ where the cosine stays positive and $0<C\le1$. Its second derivative has sign of $C(1-C^2)\cos u$, with an absolute-value corner at $C=1$. Compose the nonincreasing convex bracket with the concave coordinate change.

Among maximizers of total angle choose fewest directions, then most perpendicular pairs. Preserve coincidences and perpendicularities on the slide until either a merger or a new perpendicular pair at each end. Convexity forces a maximizing endpoint, contradicting the tie break.

## Limits

A derivative sign at just one point does not certify the interval. A right angle can make a downward corner. I did not verify the seven-cycle elimination.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use seen. The maximizer argument loses the neighborhood weights needed for a partition integral.
- Fejes Tóth angle sum beyond seven lines (2026-12-22) — ARGUED test the first degree-two chain. If both external brackets increase, the lemma alone gives no exclusion.
