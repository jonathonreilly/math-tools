---
name: Extracting reflection from a single strip jump
does: Recover a scattering coefficient from its monodromy change and the imaginary period.
use_when: A reflected wave is beyond all algebraic orders and a normalized incoming mode continues along one side of a strip.
kind: comparison
field: Complex scattering theory
status: proved
checked: Codex checked both exponential signs and the zero-jump implication. No global WKB error bounds verified.
source: https://arxiv.org/pdf/2612.35647v1 §§2, 3.2–3.3, especially (3.10)–(3.16), (3.27)
found: 2026-12-26
---

## Statement

PROVED conditional on continuation. Let $f''+(\omega^2-V)f=0$ with real $\omega>0$. Suppose $V$ has imaginary period $iL$, $L>0$, on corresponding edges of a strip reached from the left, with a unique left ingoing solution normalized to $e^{-i\omega z}$ there. Assume continuation preserves this left asymptotic uniformly up to the shift and the right ends admit the same normalized plane-wave asymptotics in the complex coordinate, also for derivatives. Write the top coefficients $A_{\rm in}\ne0,A_{\rm out}$ in order $e^{-i\omega z},e^{i\omega z}$. Let $D$ be the top minus bottom outgoing coefficient after transport through the left side. Then
$$R=A_{\rm out}/A_{\rm in}=D/[A_{\rm in}(1-e^{-2\omega L})].$$
With a single cut going right, deforming the comparison paths to its banks identifies $D$ with one jump at infinity.

## Why it works

CHECKED. Uniqueness fixes $f(z)=e^{-\omega L}f(z+iL)$ on the bottom edge. The incoming coefficient is unchanged, the outgoing coefficient collects the factor twice. Determine both by plane-wave Wronskians at infinity. If the right transports agree with no monodromy, $D=0$ forces reflectionlessness. In Schwarzschild $L=\beta_H/2$. The local inverse-square equation gives a Hankel connection factor $-2i\cos(\pi\nu)$ which can vanish.

## Limits

ARGUED. Different sheets can have different potentials along the cut. Subtracting solutions there as though both solved one equation is unsafe. A jump formula for the outgoing numerator does not fix the singularities of the ratio. Kerr requires a different turning-point analysis (§4).

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Imaginary-time periodicity alone supplies neither a normalized spatial scattering mode nor a controlled jump. The same periodicity occurs for gapless thermal systems.
