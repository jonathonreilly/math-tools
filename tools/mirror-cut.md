---
name: Spreading a bond rotation across a physical collar
does: Turns a strong lattice bond into a one-sided boundary energy plus a small relative form error.
use_when: A nearest-neighbor kinetic energy diverges at a cut while the free part controls the squared norm.
kind: multiscale
field: Mathematical physics
status: proved
checked: Codex · Recomputed the error bound and its physical scaling. Did not check the complete Lie–Schwinger induction.
source: https://arxiv.org/abs/2612.39955 §§2.3–2.5, Lemma 2.5 and Appendix A
found: 2026-12-26
---

## Statement

**PROVED.** Take a finite chain with form $\sum|u_i|^2+\sum|u_{i+1}-u_i|^2/(2\epsilon^2)$, $\epsilon>0$, optionally adding nonnegative endpoint terms on fixed sites. Around the cut after $r$ take pairs $V_p=(v_{r-p},v_{r+1+p})$ for $0\le p\le m$ in the chain, $m\ge1$. Set $(u_{r-p},u_{r+1+p})=R_{\theta_p}V_p$ by ordinary planar rotation through $\theta_p=\pi(1-p/m)/4$ and leave the rest fixed. Let $H$ be the form on $v$ with the cut bond deleted and $|v_{r+1}|^2/\epsilon^2$ added. The transformed form is $H+z$ with
\[
 |z|\le\left(\frac{\pi}{4\sqrt2 m\epsilon}+\frac{\pi^2}{32(m\epsilon)^2}\right)H .
\]
It suffices on the right to retain the two adjacent cell forms if the collar lies inside them. Repeat at cuts with disjoint collars and unchanged endpoints.

## Why it works

**CHECKED.** The central difference becomes $\sqrt2 v_{r+1}$. After an overall rotation, every other pair difference changes by a vector of norm at most $\delta\|V_p\|$, $\delta=\pi/(4m)$. Write $M=\sum\|V_p\|^2$ and $K=\sum\|V_{p+1}-V_p\|^2/(2\epsilon^2)$. The cross term costs $\sqrt2\delta\sqrt{MK}/\epsilon$ and the square costs $\delta^2M/(2\epsilon^2)$. Apply $2\sqrt{MK}\le M+K$. The paper uses this before local block diagonalization, balancing inverse cell length with the interaction accumulated over a cell.

## Limits

A fixed number of sites gives a divergent bound. A fixed large physical collar works because $H$ controls $M$. Without the mass term a common constant pair away from the penalized side can cost zero in the reference form.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open for high modes only.** Try after projecting out the covariantly constant and soft modes, with a proved physical Poincaré inequality on the rest. Check a flat connection with nontrivial torus holonomy first. If a retained mode has vanishing reference energy and changes under the rotation, the estimate fails. A local rotation of unconstrained coordinates also needs to preserve Gauss constraints.
