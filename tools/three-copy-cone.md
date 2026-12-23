---
name: Three-copy contraction and skew certificates
does: Reduce an antisymmetric-state purity bound to nonnegative polynomials in a finite array.
use_when: Swapping two indices of a contraction preserves its value but each row has a different positive spectral expansion.
kind: algebraic
field: Fermionic reduced density matrices
status: proved
checked: CHECKED by Codex — checked the double sign cancellation, endpoint projection and skew dual implication.
source: https://hexagonmath.org/2612.05730v1 — §8, contraction array, subset spectrum and the dual inequalities for cuts up to nine
found: 2026-12-22
---

## Statement

PROVED. For a unit vector $\psi\in\bigwedge^n\mathbb C^D$, $1\le k\le n/2$, let $C=\binom nk$, $P=C^2\operatorname{Tr}\rho_k^2$, $a=n-k$, and for $0\le c,i,b\le k$ define
$$V_{ci}(b)=[z^b](1+z)^{k-i}\sum_{r=0}^i\binom ir\binom{a-c+i}r(-z)^r.$$
There exist $u_{ci}\ge0$ such that $M_{cb}=\sum_i u_{ci}V_{ci}(b)$ is symmetric, $M_{00}=P$ and $u_{kk}\ge P^2/C$. Thus it suffices to find a real skew matrix $L$ and $d>0$ with
$$d(1_{c=0}-1_{c=i=k})+\sum_b L_{cb}V_{ci}(b)\ge0\quad\text{for all }c,i$$
to conclude $\operatorname{Tr}\rho_k^2\le1/C$.

## Why it works

Use ordered words and form $F_c(I,J,H)=\sum_{A,B}\psi_{AI}\psi_{BJ}\overline{\psi_{ABH}}$ with lengths $(k,n-c,k-c,a,c)$ for $(I,J,H,A,B)$. Take $M_{cb}$ to be its inner product with the result of swapping $b$ slots of $I,J$, times $C^2\binom kc\binom nc\binom kb\binom{n-c}b$. CHECKED. The nine lengths have rows $(k-b,b,a),(b,n-b-c,c),(a,c,k-c)$. Simultaneously reversing rows and columns exchanges $b,c$ and incurs the same sign twice. Signed permutations moving the $k$ slots through the combined groups give a Gram matrix on subsets. Its nonnegative spectral traces in the Johnson scheme give the $u$'s by distance. At $c=k$ projection onto constants gives $C^3\|\operatorname{Alt}_n F_k\|^2$, bounded below by testing against $\psi$, since the overlap has modulus $\operatorname{Tr}\rho_k^2$. Pairing the displayed inequality with $u$ kills $L$ against symmetric $M$ and yields $P\ge u_{kk}$.

## Limits

No general dual solution is implied. I did not replay the auxiliary polynomial tables for $k=4,\ldots,9$ or check the entire Johnson scheme derivation. The unresolved general fermionic purity bound is the direct target.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open. Look for incompatible pairings of three glued slabs giving a symmetric contraction table with positive character rows. Test low SU(2) recouplings for sign changes before attempting a dual. Antisymmetry and the subset scheme have no established Wilson counterpart.
