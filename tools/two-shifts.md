---
name: Integral cancellation by opposite cyclic shifts
does: Remove integer multipliers from cyclic difference relations without dividing in a torsion group.
use_when: Two quotient operations shift a family in opposite directions and the transfer is only additive.
kind: algebraic
field: Grothendieck rings of varieties
status: proved
checked: Codex verified the ideal identity and the obstruction modulo three
source: https://hexagonmath.org/2612.05881v1 §8, cyclic group ring and opposite shifts
found: 2026-12-22
---

## Statement

PROVED for $p=2,3,29$ and CHECKED in this generality. In $B=\mathbb Z[s]/(s^3-1)$ put $B_{p,\pm}=(1-s^{\pm1})(1-p s^{\pm1})$. Then
\[
 (B_{p,+},B_{p,-})=(1-s)\quad\Longleftrightarrow\quad p\not\equiv1\pmod3.
\]
For two such good integers $p,q$ and any additive map $\lambda:B\to A$ to an abelian group, vanishing on every $s^j B_{p,\epsilon}B_{q,\delta}$ for $j=0,1,2$ and both signs independently implies vanishing on $(1-s)^2 B$. A fixed additive endomorphism can be composed with $\lambda$ first.

## Why it works

CHECKED. Work modulo $N=1+s+s^2$. The remaining two factors $1-ps^{\pm1}$ have sum $p+2$ and product $1+p+p^2$. The gcd is $\gcd(p+2,3)$. A Bézout identity lifts after multiplication by $1-s$, since $N(1-s)=0$ and $1-s^{-1}=-s^{-1}(1-s)$. Conversely $\mathrm{ann}_B(1-s)=(N)$ by comparing coefficients. If $p\equiv1$, both remaining factors vanish at $s=1$ modulo three in $B/(N)$, so they cannot generate one there. Multiply the two ideal identities before applying the additive map.

## Limits

One direction alone can leave torsion. The argument requires every translate even if a shift has no meaning on $A$. I did not verify the global Hodge detectors or the stack localization.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Untested for three centre sectors of SU(3). Seek forward and reverse exact sector identities first. Charge conjugation alone need not furnish both signed operations at every translate. For SU(2) the two shifts coincide.
