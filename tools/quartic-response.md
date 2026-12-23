---
name: Fourth cumulant from a relaxed quartic energy
does: Turns a negative fourth-order trial energy into a positive cumulant by two integrations by parts with controlled errors.
use_when: A secondary field responds at second order and a direct fourth derivative misses its gain.
kind: bound
field: Constructive field theory
status: proved
checked: Codex kernel-checked the polynomial after differentiation in work/Checks.lean and checked the Taylor optimization by hand. The tail and model estimates were not replayed.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §§12.2–12.5 pp. 50–53, especially (12.1)–(12.3). https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/lean/Paper/PaperNGCore.lean#L481.
found: 2026-12-22
---

## Statement

**PROVED** (algebraic core, written with explicit error allowances). Let $U(x)=x^THx/2+V(x)$ in finite real dimension, $H=H^T>0$, $V\in C^4$, $v,y$ constant, $f=x^THv$, $\alpha=v^THv$, $S=\partial_y U$, $V_j=\partial_v^jV$. For any real $q,s$ put
\[
 G=f^3+(3\alpha-6q)f-(f^2+5\alpha-6q)V_1-fV_2-V_3
       +3V_1V_2+fV_1^2-V_1^3,\quad
 J=-12(V_2+q-\alpha+S-s).
\]
Write $D_b^*g=g\partial_bU-\partial_b g$.
Let $\mathbb E$ be any probability average making all terms integrable, with $\mathbb E(D_v^*G+D_y^*J)\ge-\epsilon_0$. For a smooth reference energy $E$ with $E''(0)=H$, set
\[
 Q(y)=\tfrac12 y^THy+\tfrac12 E'''(0)[v,v,y]+\tfrac1{24} E''''(0)[v,v,v,v].
\]
Assume $|V_j|\le b_j$ for $1\le j\le3$ and
\[
 |V_4-E''''(0)[v^4]|+
 12|\partial_y V_2-E'''(0)[v,v,y]|+12|\partial_y^2 V|\le\epsilon_1
\]
almost surely. Choosing $s=b_1^2$ for $q\ge\alpha$ and $s=0$ otherwise gives
\[
 \mathbb E(f^4-6q f^2+3q^2)\ge -24Q(y)-\epsilon_0-\epsilon_1
 -12 b_1^2 b_2-3 b_1^4-4 b_1 b_3 .
\]
For centered $f$ with $q=\mathbb E f^2$ the left side is its fourth cumulant.

## Why it works

**CHECKED** Subtract the two divergences from the polynomial on the left. The result is
\[
 3(V_2+q-\alpha+2S-s)^2+V_1^4-12\partial_y V_2-12\partial_y^2 U-V_4
 +6(q-\alpha)(s-V_1^2)+6sV_2-3s^2+4V_1V_3-6V_1^2 V_2 .
\]
The first two terms and the term with $q-\alpha$ are nonnegative. This equality is the ring calculation in [Checks.fourth](../work/qed3/b00/Checks.lean). Minimize $Q$ with $y=-H^{-1}E'''(0)[v,v,\cdot]/2$. For a stationary energy with $E'''(0)[v,v,v]=0$ and $v^THy=0$, $Q$ is the coefficient at order four along $tv+t^2y$. A trial proving $16\min Q\le4\min Q-g$ gives $-24\min Q\ge2g$.

**PROVED** The paper doubles bond phases and reduces the radius locally by order $t^2$. A term linear in this reduction times the squared angle pays for the quadratic radial cost. It chooses $b_1,b_2,b_3=e_N^{0.7},e_N^{0.9},e_N^{1.9}$ respectively. A gain of order $e_N^2$ survives the errors.

## Limits

**CHECKED** The divergence expectation vanishes for a density proportional to $e^{-U}$ with justified integration by parts and zero boundary flux. A box, a tilted law or a local approximation requires a bound on the flux and the change of density. No Gaussianity or scattering conclusion follows from the inequality alone. The sign of $\min Q$ is model dependent.

## Tried on

- **ARGUED · Pure SU(2) Yang–Mills (2026-12-22), untested for non-Gaussianity.** Check the relaxed sign in a physical gauge-invariant direction after removing the gauge null space. A flat commuting trial with zero gain defeats uniform strictness. The sign of a cumulant would still leave the spectral gap open.
- **ARGUED · Four-dimensional scalar triviality questions (2026-12-22), untested.** Use the identity to test proposed surviving non-Gaussian corrections. A positive bare quartic with no secondary variable gives the wrong sign for this lower bound.
