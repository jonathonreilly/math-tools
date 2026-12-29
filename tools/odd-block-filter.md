---
name: Ternary coefficient filters for dicyclic representations
does: Isolates one family of odd representations by pulling a signed subset sum back through a quotient.
use_when: A rational projector is too dense and the allowed witness is a difference of two transversals.
kind: algebraic
field: Finite group representations and CM types
status: proved
checked: CHECKED by Codex by hand for the quotient, order filters and pullback. Arithmetic classification and geometric descent not verified.
source: https://doi.org/10.5281/zenodo.25644029 §§2–3 pp. 3–5, Lemma 2.1 and proof of the local isolation construction on p. 5
found: 2026-12-28
---

## Statement

**PROVED.** Let $G=\mathrm{Dic}_m\times(C_2)^r$, $m\ge2$, with $a$ of order $2m$, $b^2=c=a^m$, $bab^{-1}=a^{-1}$. Fix a sign character $\eta$ of the second factor and $d\mid m$ with $m/d$ odd. For the odd complex irreducibles ($c$ acts by $-1$), there is an integral group algebra element with coefficients $0,\pm1$, coefficient one at identity, acting invertibly precisely on those with sign $\eta$ and $a$ of image order $2d$, and by zero on the others. It kills even representations as well.

## Why it works

**CHECKED.** Send $(h,v)$ to the class of $hc^{(1-\eta(v))/2}$ modulo $\langle a^{2d}\rangle$. On this quotient form
$$y=(1-\bar c)\prod_{q\mid d,\ q\ \mathrm{odd\ prime}}(1-\bar a^{2d/q}).$$
Pull back its coefficient function, using zero off its support. The factors use commuting elements of pairwise coprime prime orders, so distinct subsets cannot collide. Multiplication by $c$ negates the coefficients, giving a difference of transversals by choosing opposite representatives on the nonzero pairs and identical ones elsewhere.

Summing over the quotient kernel kills any irreducible not factoring through it and otherwise multiplies by its size. Factoring forces the specified sign and order dividing $2d$. In an odd irrep the order is $2d'$ with $m/d'$ odd. Proper $d'\mid d$ loses some odd prime power and the corresponding factor vanishes. At full order all eigencharacters of $a$ have that order since conjugation sends each to itself or its inverse. Thus every factor is invertible. For $d=1$ only the central difference is needed.

## Limits

**ARGUED.** The filter is not an idempotent and need not separate individual complex conjugates. The paper's geometric application assumes H1–H3. No claim about de Rham–Betti groups follows from this calculation alone.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, failed as a global sector bound.** Restricting SU(2) representations to a finite subgroup aliases arbitrarily high spins. Check repeated characters before using such probes to count states.
