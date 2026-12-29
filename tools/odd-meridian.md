---
name: A sign test for extension of fixed SU(2) characters
does: Forces an index-two intertwiner to have trace zero and gives both lifts.
use_when: A deck-fixed irreducible character has a prescribed negative holonomy on a commutator.
kind: algebraic
field: Instanton topology
status: proved
checked: CHECKED here for the group presentation and both sign witnesses
source: https://arxiv.org/pdf/2612.41442v1 §3.2, Proposition 3.1, pp. 15–16
found: 2026-12-26
---

## Statement

PROVED group step. Let \(H\triangleleft G\) have index two, \(\mu\notin H\), and \(\rho:H\to SU(2)\) have centralizer \(\{\pm I\}\) and conjugacy class fixed by conjugation by \(\mu\). Assume \(\rho(\mu^2)=-I\). Require either some \(h\in H\) with \(\rho([\mu,h])=-I\), or some \(\nu\in H\) with \(\rho(\nu)^2=\rho((\mu\nu)^2)=-I\). Then exactly two conjugacy classes of extensions exist. They differ by the sign character of \(G/H\), and \(\mu\) has trace zero in both.

## Why it works

CHECKED. An implementer \(u\) for conjugation squares to a centralizer element since \(\rho(\mu^2)\) is central. If \(u^2=I\), diagonalization and determinant one give \(u=\pm I\). This kills the first witness, or forces \(\rho((\mu\nu)^2)=\rho(\nu)\rho(\mu^2)\rho(\nu)=I\). Thus \(u^2=-I\), exactly the relation needed to extend using the two cosets. All choices differ by the centralizer and no conjugation fixing \(\rho\) switches the sign.

## Limits

For reducible characters the centralizer argument changes. Topologically the witnesses arise from an odd puncture count or a trivalent vertex. I did not check the instanton comparison and nonvanishing theorems.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a trace suppression argument. It distinguishes noncommuting exact representations but does not bound the measure of lattice configurations. Test the commutator witness after averaging over unconstrained plaquettes. Flat representation multiplicity by itself gives no decay.
