---
name: Two shifted Frobenius tests for a sparse leading form
does: Pack simultaneous homogeneous equations into a single congruence in two extra polynomial variables.
use_when: A high Frobenius power is affordable but introducing one witness per coefficient is expensive.
kind: construction
field: Positive characteristic Diophantine equations
status: proved
checked: Codex by hand, degree separation, forbidden exponents and the converse
source: https://hexagonmath.org/2612.08149v1 §2 subsection on two indeterminates for coefficients
found: 2026-12-26
---

## Statement

PROVED. Let $D=k[T]$ for a finite field of characteristic $p$. Let $B_j(x)=b_j$, $1\le j\le m$, be a system in $n\ge2$ unknowns over $D$, each left side a linear combination of $x_ix_a$ if $p\ne2$, or $x_i^2x_a$ if $p=2$. Write $r=2,3$ respectively. There is an equivalent single equation over $D[U,V]$
$$
 AX^Q+BX^r-U^NY-V^NZ=C,
$$
with $C$ linear in the targets. Here $q=m-1,\ d_i=(q+2)5^i$ for $0\le i<n,\ k_0=d_{n-1}$, $Q$ a $p$-power exceeding $r,k_0,q+1$, and $N>Qk_0+q+1$.

## Why it works

PROVED. Work modulo $U^N,V^N$. Represent a degree-$j$ functional by complementary monomials so multiplication and extraction of $U^{N-1}V^{N-1}$ applies it. For $A$ use degree $Qk_0+q+1$, giving value $T^a$ only at $U^{Qa}V^{Q(k_0-a)+q+1}$ with $0\le a\le k_0,\ a\notin I=\{d_i\}$, zero elsewhere. Set $H=\sum x_i U^{d_i}V^{k_0-d_i}$, $G_j=U^{j-1}V^{q+1-j}$. Define $B$ in the same way on degree $rk_0+q$ to read $B_j$ from $G_jH^r$. Base five separates $d_i+d_a$ or $2d_i+d_a$ and their shifts by $0,\ldots,q$. Divide by 2 for distinct indices in odd characteristic. Let $C$ read $b_j$ from $G_j$.

CHECKED. A lowest part of $X$ of degree $l<k_0$ with coefficients $z_a$ first contributes through $A$, since $1+(Q-r)(k_0-l)>0$. Pair with exponent shifts $Qh$ in $U$ and $Q(k_0-l-h)+q+1$ in $V$ for $h=0,1$. Then $\sum_{a+h\notin I}T^{a+h}z_a^Q=0$. Residue classes of degrees modulo $Q$ separate terms. No adjacent positions belong to $I$, so all vanish. At $k_0$ shift zero leaves just $H$. The next degree reads the equations because Frobenius skips it. Conversely $AH^Q=0$ since a shift of size at most $q+1<Q$ cannot move an allowed multiple onto a forbidden one. Lift by the two ideal generators.

## Limits

Exponential degree and an extra coefficient indeterminate $T$ are essential to this implementation. I did not check the representation theorem feeding the system.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The separation uses characteristic $p$ and a nilpotent quotient.
