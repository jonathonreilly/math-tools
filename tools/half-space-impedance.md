---
name: Reflection coefficient from a decaying half-line solution
does: Computes the reflected Green function on the free side of a one-sided inverse-square potential.
use_when: A boundary layer can reflect long waves even with no gap in the ambient medium.
kind: decay-and-gaps
field: Elliptic equations and Gaussian fields
status: proved
checked: Codex checked the ODE, matching and a free-side trial state by hand. No proof replay.
source: https://hexagonmath.org/2612.08341v1 §5, limiting half-space kernel
found: 2026-12-26
---

## Statement

**PROVED.** For $p,a>0$ on the real line consider $-\partial_z^2+p^2+2a^2\mathbf1_{z>0}/(1+az)^2$ with continuous function and derivative at zero and decay at infinity. For $z,z'<0$ its inverse kernel equals
$$
 \frac{e^{-p|z-z'|}+R(p)e^{p(z+z')}}{2p},
 \qquad R(p)=-\frac{a^2}{2p^2+2ap+a^2}.
$$

## Why it works

**CHECKED.** On the right $v=e^{-pz}(1+a/[p(1+az)])$ solves the homogeneous equation. Its negative logarithmic derivative at zero is $m=p+a^2/(p+a)$. Matching the free fundamental solution plus an image to this Robin condition yields $(p-m)/(p+m)$.

## Limits

**CHECKED.** As $p\downarrow0$ reflection tends to $-1$, but the unshifted form has bottom zero. Test it on a unit packet of width $L$ translated into the free region. Its energy scales as $L^{-2}$. The explicit impedance depends on the profile.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · failed as a bulk criterion.** Screen a proposed flux-boundary estimate on a free transverse polarization supported far from the surface. If such packets survive, complete reflection is insufficient.
