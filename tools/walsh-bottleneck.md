---
name: A rank-one Walsh minor and a sharp margin bound
does: Turns averaging through a rank-one intermediate layer into an exact ceiling on majority classification margin.
use_when: An ordered product on binary inputs has orthogonal input channels and a low-rank mean.
kind: bound
field: Quantum information
status: proved
checked: CHECKED by Codex by hand including the determinant, three averages and attaining rotations. No device data replay.
source: https://doi.org/10.5281/zenodo.25643858 §III.A Theorem 1 pp. 2–4
found: 2026-12-28
---

## Statement

**PROVED.** Let $A,B,C$ be independent uniform signs, $y=(A+B+C-ABC)/2$, $z=(0,0,1)^\top$, $P=zz^\top$, $Q=I-P$, $D(t)=P+tQ$. For rotations $S,T\in SO(3)$, $\|r\|,\|m\|\le1$ and $|\alpha|,|\beta|,|\gamma|\le1$ set
$$f=m^\top D(\beta B)T D(\alpha A) S D(\gamma C)r.$$
Then $\min yf\le1/3$ and $(1+\mathbb E[yf])/2\le3/4$. Both bounds are attained simultaneously with correct sign on every input. When $S=T=I$ at most six of eight signs can be right.

## Why it works

**PROVED.** Write $c_J=\mathbb E[f\prod_{i\in J}i]$ for Walsh coefficients indexed by subsets of the three signs. Expand immediately before $T$ as $w_0+Cw_C+Aw_A+ACw_{AC}$. The first two vectors lie in $P$'s range and the last two in $Q$'s. Their squared lengths sum to at most one by orthogonal splitting. Thus
$$H=c_A+c_B+c_C-c_{ABC}=(Pm)^\top T(w_A+w_C)+\beta(Qm)^\top T(w_0-w_{AC})\le1$$
by the two orthogonal pairs and Cauchy–Schwarz. Since $\mathbb E[yf]=H/2$ this proves the probability bound.

Averaging the middle input replaces its factor by $P$, so the resulting two-variable function factors. Its Walsh determinant gives $c_\emptyset c_{BC}=c_B c_C$. For positive margin $\mu$ the two cases $B=C$ imply
$$c_B+c_C\ge\mu+|c_\emptyset+c_{BC}|.$$
Squaring and using $(c_\emptyset+c_{BC})^2\ge4c_Bc_C$ gives $|c_C-c_B|\ge\mu$. For $c_C\ge c_B$, average $yf$ conditional on $A=B$ and on $A=-C$ to obtain $c_A+c_B\ge\mu$ and $c_B-c_{ABC}\ge\mu$. Add to $c_C-c_B\ge\mu$ to get $3\mu\le H$. Exchange the end variables in the inequalities for the other ordering.

**CHECKED.** With right-handed rotations take $\theta=\arccos(1/\sqrt3)$, $r=R_y(\theta)z$, $S=R_x(\pi/4)R_y(-\pi/2)$, $T=R_y(\pi/4)$ and $m^\top=z^\top R_x(\pi/2-\theta)$. Set the three attenuations to one. The vector before $T$ is $(-A,-AC,C)/\sqrt3$ giving $f=(A+C-ABC)/3=(2y-B)/3$.

## Limits

**CHECKED.** With no mixing $f=d_0+d_1ABC$, and each parity class splits three to one in majority sign. An offset in the middle input can destroy the rank-one identity. A second pass, correlated signs or extra state dimensions require a new bound. A correct sign of an expectation gives no guarantee of a correct individual draw.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** A Haar average on a single channel might give a low-rank minor for boundary responses. Count invariant tensors first. Four fundamental SU(2) factors already contain two singlets by pairing into spin zero or one, so the rank-one shortcut fails there.
