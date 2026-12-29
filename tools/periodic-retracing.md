---
name: Conservative periodic extension by retracing a finite orbit
does: Embeds arbitrarily long finite segments in norm-preserving periodic motion using two extra variables.
use_when: A complete flow has a monotone circular coordinate and a matching divergence defect.
kind: construction
field: Polynomial dynamics
status: proved
checked: CHECKED by Codex — first integrals, divergence, simple turns and exceptional locus by hand
source: https://hexagonmath.org/2612.09707v1 §5 Retracing proposition, §§6–8 application
found: 2026-12-28
---

## Statement

PROVED. On an invariant open Euclidean region let a smooth vector field $f$ on $z=(y,u,v)$ be complete both ways, preserve $\|z\|$, and satisfy
$$u'=Qv^2,\quad v'=-Quv,\quad \operatorname{div} f=-Qu$$
for smooth $Q$ bounded below by a strictly positive constant along each orbit separately. Put $C=\eta v$. For any integer $k\ge1$ the field
$$C^{2k}\big(\xi f(z),-\eta^2 Qu,\xi\eta Qu\big)$$
on $(z,\xi,\eta)$ is divergence free, preserves norm, and has only stationary or periodic solutions. Every finite forward base segment with $v(0)\ne0$ occurs in projection up to increasing reparametrization with arbitrarily small added coordinates. Polynomial data give polynomial output.

## Why it works

CHECKED. Before multiplication, $\xi^2+\eta^2=J^2$, $C$ and $u^2+v^2=R^2$ are conserved. The last divergence term cancels the base term. Multiplication by a first integral preserves divergence and freezes $C=0$. Otherwise in base time $s$, $(\operatorname{arctanh}(u/R)/R)'=Q$. Thus $|v|$ rises from zero to $R$ and falls back to zero. Before the constant time rescaling $(ds/dt)^2=J^2-C^2/v(s)^2$. Equality $|C|=JR$ gives rest. Otherwise there are two simple turns at $|v|=|C|/J$, reached in finite time by inverse square-root integrability. The signs of $\dot\xi$ enforce reversal. Returning restores $\eta=C/v$ as well. Take $|C|/J$ below the segment minimum of $|v|$ and $\xi(0)>0$.

## Limits

No uniform period bound. At $\eta=0$ omitting the multiplier could leave a base orbit running forever. The universal encoding and quadratic realization were not checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Failed as evidence for a uniform scale. Periodicity of each trajectory still allows arbitrarily long excursions. Use this as a countertest for a recurrence argument that does not quantify the cost of returns.
