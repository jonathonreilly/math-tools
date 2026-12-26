---
name: Ascending chain condition for one current
does: Bounded discrepancy forces increasing divisorial Lelong numbers of a fixed positive current to stabilize.
use_when: A numerical gap tends to zero and needs to vanish on a particular model.
kind: rigidity
field: Complex geometry
status: proved
checked: CHECKED by Codex for the discrepancy descent and necessity of fixing the current
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-characteristic-zero-September-24-2026/build/sections/exclusions.tex#L294-L373 (valuation ACC and multiplier approximation)
found: 2026-12-26
---

## Statement

**PROVED.** Fix a smooth projective complex variety \(V\), a positive closed \((1,1)\)-current \(T\) and a real bound \(M\). For normalized divisorial valuations \(E\) over \(V\) with log discrepancy \(A_V(E)\le M\), the generic Lelong numbers \(\nu_E(T)\) of the pullback along \(E\) admit no infinite strictly increasing sequence. A smooth reduced divisor has generic number one. Thus if values from this set are \(\le b\) and approach \(b\), then \(b\) occurs.

## Why it works

**PROVED.** Induct on \(\lfloor M\rfloor\). In a putative increasing tail above \(c>0\), Skoda integrability and change of variables give \(\nu_E(T)\le A_V(E)\nu_x(T)\) generically on the centre. All centres lie in one fixed proper analytic level set \(\{\nu_x\ge c/M\}\), algebraic by Siu and projectivity (CITED). Select a component. In codimension at least two principalize its ideal. The order of the relative canonical divisor on every lifted valuation is at least one, so replace \(M\) by \(M-1\) and pull back the same current.

If the component is a prime \(D\), write \(T=c_D[D]+T'\) by Siu decomposition. The integers \(\operatorname{ord}_E D\le M/\operatorname{lct}(D)\) have a constant subsequence. Subtracting its fixed contribution leaves strictly increasing residual values. A positive tail now forces centres into a level set of \(T'\) meeting \(D\) properly. Return to the codimension-two step.

## Limits

**CHECKED.** On a smooth model \(p:W\to V\), \(A_W(E)=A_V(E)-\operatorname{ord}_E K_{W/V}\), with the required sign. On \(\mathbb P^1\), currents \((1-1/j)[0]+j^{-1}[\infty]\) have fixed cohomology class and increasing values at the same discrepancy-one point. Keeping only the class fails. No uniform stabilization time follows. I did not reprove the integrability or decomposition theorems.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Failed as a direct compactness argument. Refining a cutoff changes the object, and the fixed-class example already loses discreteness. A common object and bounded-complexity witnesses would have to be exhibited first.
- **PROVED · Projective nonvanishing (2026-12-26).** The paper uses the condition to attain a limiting equality in excluding bounded curves. The external subadditivity input to the larger proof is separate.
