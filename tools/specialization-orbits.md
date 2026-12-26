---
name: Joining two specializations on an affine quadric
does: Patch complementary sets of integral places by polynomial motions on a quadric.
use_when: Two values of a rational curve cover all finite primes but neither value is integral globally.
kind: local-to-global
field: Arithmetic geometry
status: proved
checked: CHECKED by hand the orbit generator, norm transfer and simultaneous approximation step.
source: https://hexagonmath.org/2612.08127v1 §2, Joining the two values on a quadric, both lemmas and end of part (i)
found: 2026-12-26
---

## Statement

PROVED. Let \(K\) be a number field and \(xy+Q(z)=c\ne0\) with \(Q\) nondegenerate of rank at least one. Measure integrality after any fixed invertible affine change over \(K\). Suppose two \(K\)-points with nonzero \(x\) cover all finite places (at least one integral at each). In rank one, \(Q=az^2\), require \(x_1/x_0\) to be a norm from \(K(\sqrt{a/c})\), vacuous for split type. In higher rank no extra condition is needed. There is an integral point.

A sufficient rank-one test is that the points come from \(0,\xi\) on a solution in \(K[S,1/\prod f_i]\), with \([K(\xi):K]\) odd, outputs in \(K\), and the irreducible denominator factors taking nonzero square values in \(K\) at both arguments.

## Why it works

CHECKED. Use \(z\mapsto z+xv,\ y\mapsto y-B_Q(z,v)-xQ(v)\) with \(x\) fixed, where \(B_Q\) is polarization without a half. Reset \(z\) to zero, then use the swapped move to put it at \(v\). This multiplies \(x\) by \(1-Q(v)/c\). For \(b=a/c\) these factors generate all norms. They include squares by taking norms in \((1-t\sqrt b)(1+u\sqrt b)=s+(u-t)\sqrt b\) with \(1-btu=s\ne0\), avoiding zero norms and dividing by the normalized last norm. Pure radical elements can first be multiplied to have nonzero scalar part. In higher rank use a binary subform locally. CITED local reciprocity gives two distinct index-two norm groups from two represented square classes, or one split group.

Outside the denominator set, every irreducible zero of \(x\) has \(bz^2=1\) in its residue field, hence splits into conjugate factors over the quadratic extension in the nonsplit case. The constant cancels in the ratio. Take norms down from \(K(\xi)\) and discard the even power since squares are norms. Finally concatenate local motion words at the finitely many bad primes, inserting zero parameters for unused words. Approximate their parameters by elements integral elsewhere using fractional-ideal CRT. Polynomial output stays integral by openness.

## Limits

The ratio test is for the chosen two points. It need not be necessary for existence of some integral point. Odd degree removes a two-torsion obstruction. Coprime denominator sets alone do not give the orbit condition. I did not rebuild local class field theory.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Fractional-ideal approximation controls no probability mass on compact real gauge orbits.
