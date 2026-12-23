---
name: Adaptive disk centers from dual arc bounds
does: Turn point samples of a derivative constraint into rigorous inscribed disks uniform over coefficient boxes.
use_when: Different parameter regimes favor different centers, while each boundary arc can use its own supporting direction.
kind: computation-to-proof
field: Geometric function theory
status: proved
checked: Codex checked conjugation, curvature loss and the center quantifier. No replay of the full covering certificate.
source: https://hexagonmath.org/2612.05771v1 §§2–4, circle test, supporting inequalities and whole-arc lemma
found: 2026-12-22
---

## Statement

PROVED. Suppose $F$ is holomorphic on the unit disk, $F(0)=0$, $F'(z)=\sum c_kz^k$, $c_0=1,c_1=0$ and $(1-|z|^2)|F'(z)|\le1$. Set $r=1/\sqrt3$, $\langle h,z\rangle=\Re(\bar h z)$. Choose finitely many $\lambda_j\ge0, |z_j|<1,|\xi_j|\le1$ and $|d|\le1$. Define
$$H_k=\overline{\sum_j\lambda_j(1-|z_j|^2)\xi_j z_j^k}+\frac{d r^{k+1}}{k+1},\qquad
e=\Re H_0-\sum_j\lambda_j-\sum_{k\ge4}\sqrt{(k+2)^{k+2}/(4k^k)}|H_k|.$$
For $w=e^{i\theta}$, minimize
$$e+\langle H_2,w^2c_2\rangle+\langle H_3,w^3c_3\rangle-\langle wd,c\rangle$$
over a compact coefficient box containing the true pair, obtaining $h(\theta)$. On any arc $[\alpha,\beta]$ of length $\Delta<\pi/2$,
$$|F(rw)-c|\ge\min(h(\alpha),h(\beta))-\tfrac12 M\tan^2(\Delta/2),$$
where $M=|c|+4|H_2|\max|c_2|+9|H_3|\max|c_3|$ on the box. If the boundary has $|F|\ge\rho>|c|$ and the bounds cover the circle at height $R>0$ for one center, the open disk of radius $R$ about $c$ is covered injectively inside $|z|<r$.

## Why it works

Add a nonpositive weighted sum of derivative constraints to the desired projection, then bound only the tail by Cauchy. Rotate by $\bar w F(wz)$. For fixed coefficients the projection has second derivative bounded by $M$, so the chord loss is at most $M\Delta^2/8$. CHECKED this is bounded by the displayed loss. Minimize after taking the chord estimate. The source proves univalence on the chosen circle's interior via Bonk's argument. The origin and center lie in the same image component by the first bound.

## Limits

The minimum can have corners. Differentiating that minimum is unjustified. Each arc can use new dual samples, but all arcs for the given box must admit the same center. The source reports a finite cover yielding $283/625$ for Bloch's constant. I did not check the records, transfers or full formal development.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, possible certificate technique for a group angle after a uniform character-tail bound. First test the second angular derivative in the chosen normalization. A cutoff-dependent curvature bound destroys a fixed mesh. No Wilson certificate so far.
- Bloch's constant — ARGUED, vary the coefficient split and radius jointly. Landau's constant is a related target with a different covering condition.
