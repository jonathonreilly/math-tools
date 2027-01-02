---
name: Forcing a first relation by rigid shorter products
does: Certify that equal factorizations cannot be connected by any sequence of shorter local replacements.
use_when: A conjugacy class admits a representation with a central power and unique shorter products at an extremal value.
kind: counterexample
field: Quasipositive braid monoids
status: proved
checked: Codex checked the conjugation identity, quaternion defect and Euclidean height calculation.
source: [Relations in every degree for the quasipositive braid monoid](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.9/quasipositive-relations.pdf) · §2 Proposition 2.1, Lemmas 2.2–2.3, §3 Lemma 3.1 pp. 2–5
found: 2026-12-29
---

## Statement

PROVED. In $B_3=\langle a,b\mid aba=bab\rangle$ take the alphabet of all conjugates of $a$. For each integer $p\ge2$ the paper constructs a homomorphism with images $A\ne B$, $A^p=B^p=Z$ central in the image, and this property for $1\le k<p$ — a product of $k$ conjugates of $A$ equal to $A^k$ has every factor $A$. For any letter $y$ mapping to $B$, put $t=p-1$, $D=y^{-t}a$, $h=DyD^{-1}$ and $j=D(Dy^t)D^{-1}$. Then $ah^t=y^tj$ and the two length-$p$ words cannot be connected by replacing shorter consecutive blocks with equal products of letters.

## Why it works

CHECKED. $Dy^t$ is a conjugate of $a$, $Dh^t=j$ and $y^tD=a$. The image of $D$ is $Z^{-1}BA$. The braid relation gives $\rho(h)=A$, then $\rho(j)=B$. Every short move preserves the all-$A$ condition since exponent sum fixes block length.

PROVED witnesses. For $p=2,\ldots,5$ use unit quaternions of angle $\theta=\pi/p$ with axes of dot product $(\cos^2\theta-1/2)/\sin^2\theta$. Equal trace and product trace one give the braid relation. Equality of path length below $\pi$ forces one minimizing arc. For $p\ge7$ take canonical positive lifts of hyperbolic rotations by $2\pi/p$ about centres at distance with hyperbolic cosine equal to that ratio. Every proper prefix lies strictly between identity and the final lift pointwise. The product half-trace at centre distance $d$ is $\cos\alpha\cos\beta-\cosh d\sin\alpha\sin\beta$ for half-angles $\alpha,\beta$. Translation number on this branch increases strictly over its additive value unless centres agree.

At $p=6$ lift plane motions $(v,u)$ by central height with multiplication correction $\frac12\operatorname{Im}(\bar v u w)$ for second translation $w$. The lift of angle $\alpha$ about $d$ has translation $(1-e^{i\alpha})d$ and height $-|d|^2\sin\alpha/2$. Use centres zero and one. CHECKED by translating the first centre to zero. The new centre has modulus $|d|\sin(\beta/2)/\sin((\alpha+\beta)/2)$, so the height defect is
$$-\frac{\sin(\alpha/2)\sin(\beta/2)}{\sin((\alpha+\beta)/2)}|d|^2.$$
It has one sign while the total angle is below $2\pi$.

## Limits

At $p$ the central endpoint removes uniqueness. Ordinary Euclidean rotations lose the defect. I did not verify the higher-strand extensions or the Burau counts.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, failed as an unscaled local bound. For two SU(2) factors with angles $\alpha,\beta$ and unit axes $u,v$, half the trace minus $\cos(\alpha+\beta)$ equals $\sin\alpha\sin\beta(1-u\cdot v)$. Orthogonal axes at equal small angle give arbitrarily small defect. Opposite commuting axes can give twice as much, so the defect alone does not select noncommutativity.
