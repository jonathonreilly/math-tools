import Std

namespace Relays
-- The four vertices are o=00, a=10, b=01, t=11.
-- Opening X permits changes of the first coordinate anywhere, and Y of the second.
abbrev Vertex := Bool × Bool
abbrev Gates := Bool × Bool
def joined (g : Gates) (u v : Vertex) : Bool :=
  (g.1 || u.1 == v.1) && (g.2 || u.2 == v.2)
def states : List Gates := [(false,false),(true,false),(false,true),(true,true)]
def o : Vertex := (false,false)
def a : Vertex := (true,false)
def b : Vertex := (false,true)
def t : Vertex := (true,true)
def count (P : Gates → Bool) := (states.filter P).length
def hit (g : Gates) := joined g o a || joined g o b
def both (g : Gates) := hit g && joined g o t
theorem fails :
    count both * states.length <
    count hit * min (count (fun g => joined g a t)) (count (fun g => joined g b t)) := by
  decide +kernel

-- For independent identically distributed gates of probability p,
-- hit=2p-p², both=p², and each relay has continuation probability p.
open Lean.Grind in
theorem loss {R : Type} [CommRing R] (p : R) :
    (2*p-p^2)*p-p^2 = p^2*(1-p) := by grind only
#print axioms fails
#print axioms loss
end Relays
