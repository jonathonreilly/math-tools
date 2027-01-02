---
name: A Gram extension that creates a midpoint factor
does: Enlarge a weighted operator so its paired kernel vanishes for opposite velocities without dividing by their sum.
use_when: A resolvent difference brings a midpoint into a TT* argument where endpoint products persist.
kind: bound
field: Spectral analysis
status: proved
checked: CHECKED by Codex · integrated the Gram kernel, checked the vanishing order and verified the absorption loss
source: https://hexagonmath.org/2612.09612v1 · Final section, Averaging two resolvents, midpoint identity and the two averages, proof of the weighted estimates
found: 2026-12-29
---

## Statement

PROVED. On \(\mathbb C\oplus L^2(0,\infty)\) use the row represented by \(p(s)=s^5(1,\sqrt2 s e^{-\omega s^2})\) for real \(s\), with \(p(0)=0\). Its scalar restriction is \(s^5\), and
\[
 p(s)p(t)^*=\tfrac{s+t}{2}Q(s,t),\qquad
 Q=2(st)^5(s+t)/(s^2+t^2),\quad Q(0,0)=0,\quad Q\in C^{8,1}_{loc}.
\]
For a family \(U_z\) on a common \(L^2\) input with real multiplier \(s_z\), assume the extended map \(TF(z)=U_z p(s_z)F\) is bounded into a direct integral. Any bound on \(\|TT^*\|\) then bounds the squared norm of \(f\mapsto U_zs_z^5 f\).

## Why it works

CHECKED. The auxiliary inner product adds \(2st/(s^2+t^2)\) to 1, producing \((s+t)^2/(s^2+t^2)\). Degree nine leaves derivatives of order eight of size \(O(r)\) with bounded gradient. For affine \(s_z\) the extracted factor is the midpoint velocity. For two shifted vectors in a plane, their determinant is also affine under common translation. The paper uses this to cancel a component of the displacement and apply one Hilbert transform at a time.

If a scalar correction to the kernel has the form \(1+\sum f_j(z)g_j(z')M_j\) with common input multipliers and sum of products of sup norms \(b\), each error is a bounded multiple of \(TM_jT^*\). Two corrections cost at most \((2b+b^2)\|T\|^2\), absorbable for \(b<\sqrt2-1\).

## Limits

The fifth powers remain. A separate estimate must remove velocities near rank loss. No verification here of the full double resolvent bound.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Untested. A two-parameter twist average would first need non-collinear gauge-invariant velocities on the relevant modes. Neutral states insensitive to both twists would defeat it.
- Pólya’s conjecture in low dimensions (2026-12-29) · ARGUED. Test whether the angular weight can be removed without high-dimensional averaging. Open here.
