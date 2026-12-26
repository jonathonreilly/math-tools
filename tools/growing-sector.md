---
name: Summing a growing sector at a soliton boundary
does: Recover a finite boundary layer from an exponentially small coefficient and fix the mass by a local stress identity.
use_when: A small growing solution reaches order one where an outer expansion violates a node condition.
kind: construction
field: Asymptotic analysis
status: conditional
checked: CHECKED by scan author by differentiating the stress and solving the formal leading equation by hand.
source: https://arxiv.org/pdf/2612.40466v1 §II B (7), §III A (8)–(13), §VI A (47)–(49), pp. 9–12 and 29–30
found: 2026-12-26
---

## Statement

PROVED exact identity. For positive $m,\hbar,F,g,\mu$, a real decaying even or odd solution of $-\hbar^2\psi''/(2m)+(F|x|+g\psi^2)\psi=\mu\psi$ on the line with $\psi',x\psi^2\to0$ at positive infinity and mass $N=\int\psi^2$ obeys
\[
 FN=\hbar^2\psi'(0)^2/m+2\mu\psi(0)^2-g\psi(0)^4 .
\]
ARGUED formal layer. For $0\le x<\mu/F$, set $s=4\sqrt m(\mu-Fx)^{3/2}/(3F\hbar)$, $S=s(0)$, $f=\psi\sqrt{g/(\mu-Fx)}$. In a large-$S$ expansion with growing variable $\tau=\sigma e^s/\sqrt s$ held fixed, decaying sectors negligible, and twice differentiable termwise expansion normalized by $\Phi_0=1+\tau+\cdots$, the leading profile is $(1+\tau/2)/(1-\tau/2)$. A central node imposes $\tau(S)=-2$ at this order, giving $\tanh((S-s)/2)$ for bounded $S-s$.

## Why it works

CHECKED. Replace $\mu$ by $\mu-Fx$ in the stress on the right of the identity. Its derivative on the positive half-line is $-2F\psi^2$. For the inner layer the equation becomes $2(f''+f'/s)-2f/(9s^2)=f^3-f$. At leading order $\partial_s$ acts as $\tau\partial_\tau$. Integrating once with the specified normalization gives $\tau\Phi'_0=(\Phi_0^2-1)/2$. The rational continuation reaches the negative endpoint even though individual powers there no longer decay.

## Limits

The exact mass formula uses constant slope on each half. No uniform asymptotic remainder is asserted here. Connection coefficients, Borel prescriptions and numerical fits were not verified.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No current use. A running perturbative coupling alone gives neither an exact scalar ODE nor a node selecting the exponentially small parameter.
