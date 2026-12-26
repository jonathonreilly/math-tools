---
name: Twelve quaternion frames for a marked form
does: Construct the fibre above a proper binary form class using generators of a principal right ideal.
use_when: A ternary representation count has automorphism weights and a prescribed residue modulo three.
kind: algebraic
field: Arithmetic of quadratic forms
status: proved
checked: CHECKED the norm division, ideal index and frame inversion by hand. Seed existence uses external input.
source: https://hexagonmath.org/2612.08245v1 §§2–5, especially From a form to twelve frames
found: 2026-12-26
---

## Statement

PROVED. Fix $D>0$ congruent to 0 or 3 modulo 4, $9\nmid D$, $D\not\equiv2\bmod3$, and $\lambda^2=D\bmod3$. Take triples with $3t^2+4(a^2+ab+b^2)=D$, $a-b=\lambda\bmod3$. Fix one with coprime coordinates as reference. Put $e=(1+\sqrt{-3})/2$, $E=\mathbb Z[e]$, $\mathcal O=E+Ei$ with $i^2=-1$, $iz=\bar z i$, $(z+wi)^*=\bar z-wi$, $N(x)=xx^*$. Encode a triple by $U=(\epsilon+t\sqrt{-3})/2+(a+be)i$, $\epsilon=D\bmod2$, and the reference by $T$.

The norm on $\{q\in\mathcal O:Uq=qT\}$ gives a proper form class of discriminant $-D$, orienting $(q,r)$ by positive coefficient of $T$ in $q^*r$. Every positive definite integral $F=[A,B,C]$ of this discriminant, arbitrary content, has $12/|\mathrm{Aut}^+(F)|$ triples above its class. Choose a properly equivalent representative with $3\nmid A$, set $s=(\epsilon-B)/2,z=T-s$, and for each generator $g$ of $A\mathcal O+z\mathcal O$ use
$$q=g^*,\quad r=g^{-1}z,\quad U=s+rq^*.$$

## Why it works

CHECKED. Round the two Eisenstein coordinates independently. The norm remainder is at most $2/3$ of the divisor norm, giving principality. Left multiplication has index $N(g)^2$. Away from three the order modulo each prime power $p^j\Vert A$ is a matrix ring (act on $E/p^j E$ by multiplication and conjugation twisted by a norm $-1$ unit). Primitivity gives a unit entry of $z$ and $N(z)=AC$ gives zero determinant there. Its image on matrices has size $p^{2j}$, hence the ideal has index $A^2$. Thus $N(q)=A,q^*r=z,N(r)=C$ and $Uq=qT$. Reduction modulo $\sqrt{-3}$ is commutative and $q$ invertible there, preserving the marking.

For any intertwiner $h$, $q^*h$ centralizes $T$, hence is $m+nz$ with integral coefficients by primitivity. Then $h=(m/A)q+nr$, so $A\mid m$ since $q$ has coprime coordinates. A common prime divisor of its coordinates would divide all coordinates of $q^*r=z$, including the primitive triple. Conversely a positive basis giving $F$ recovers $q^*r=z$ and $q^*$ generates the ideal by equal index. Twelve units give twelve frames and basis automorphisms act freely.

## Limits

The reference must be primitive. The source starts with CITED Dickson representation and restores square factors using non-invariant lines. I did not check all seed and ramified cases. Divisibility by three of every possible leading value would invalidate the split-ring step, excluded here by $9\nmid D$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use seen. Norm-one units in this order form a finite set and do not model the SU(2) Haar integral.
