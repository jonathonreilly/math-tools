---
name: Compact primitive correction in a weighted heat equation
does: Gain two powers of localization length in the likelihood derivative for a perturbation of inverse diffusivity.
use_when: A parabolic sensitivity is measured relative to a tiny density that evolves by the same killed semigroup.
kind: bound
field: Parabolic inverse problems
status: proved
checked: Codex verified the commutator signs, time weight inequality and support scaling.
source: https://arxiv.org/pdf/2612.37289 §§5.1–5.3, Lemmas 5.1–5.2 and (5.5)–(5.8), printed pp. 7–11
found: 2026-12-29
---

## Statement

PROVED. For a diffusion on $[0,1]$ killed at the ends, generator $r_\theta^{-1}\partial_{xx}$, take $r_\theta=1+\theta v$, $v=ch^s\psi'''((x-a)/h)$, $s\ge2$ integral, $\psi\in C_c^\infty(0,1)$, $[a,a+h]\subset[1/4,3/4]$, $0\le\theta\le1$ and fixed $c$ small enough for $1/2\le r_\theta\le2$. Let $f=f_\theta(t,x)>0$ denote the density of exit at time $t>0$ through one specified end from $0<x<1$, including its probability mass. With $w=1+t+t^{-1}$, uniformly in $\theta$,
\[
 \int_0^\infty\!\!\int_0^1 w\,|\partial_\theta f|^2/f\,dx\,dt=O(h^{2s+5}).
\]
The full one-observation KL divergence from $\theta=1$ to $\theta=0$, observing the uniform start, side and time, is of the same upper order.

## Why it works

CHECKED. Write $r=r_\theta$, $\mathcal L=r\partial_t-\partial_{xx}$, $W=ch^{s+3}\psi((x-a)/h)$ and $V=W'$. Then $V''=v$. From $\mathcal L\dot f=-vf_t$ and $\mathcal L f_{tx}=-r'f_{tt}$,
\[
 e=\dot f-Vf_t+2Wf_{tx},\qquad
 \mathcal L e=-(4rV+2r'W)f_{tt}.
\]
The $v f_t$ and $V'f_{tx}$ terms both cancel. The correctors vanish at the initial and spatial boundaries.

For a zero-data solution $\mathcal L e=S$ use $\mu=r\,dx$ and the symmetric killed semigroup $P$. Since $P_{t-u}f(u)=f(t)$, Cauchy gives $|P_{t-u}(S(u)/r)|^2/f(t)\le P_{t-u}(|S(u)|^2/(r^2 f(u)))$. Integrate, use $P_v1\le Ce^{-cv}$ and $w(u+v)\le(1+v)w(u)$. Duhamel and convolution by the integrable square-root majorant give $\int w e^2/f\,d\mu\,dt\lesssim\int w S^2/(r^2 f)\,d\mu\,dt$. The paper's interior estimate bounds the time integral of $w(f_t^2+f_{tx}^2+f_{tt}^2)/f$. Squared amplitude $h^{2s+4}$ times support $h$ gives the rate. The log ratio bound $|\log(f_1/f_0)|\lesssim w$ converts weighted squared Hellinger distance to KL.

## Limits

The derivative equation and the density and log-ratio estimates are essential paper inputs. I did not recheck their boundary asymptotics or the full minimax lower bound. The semigroup estimate alone gives no gain without the two compact primitives.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open for a localized insertion in a normalized slab. Test first whether it is a double derivative with zero boundary terms in a link chart, then whether the source divided by the evolving density has a uniform integral. Using exponential decay of the vacuum-subtracted Wilson transfer as the semigroup input would assume the desired result.
