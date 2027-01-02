/- A single classifier object suffices for the right argument. -/
namespace PredicateTests

structure Action where
  obj : Type → Type
  map : {X Y : Type} → (X → Y) → obj X → obj Y
  identity : ∀ {X} (a : obj X), map id a = a

def Supported (F : Action) : Prop :=
  ∀ {X} (a : F.obj X), ∃ (n : Nat) (f : Fin n → X) (u : F.obj (Fin n)), F.map f u = a

structure Transport (F G : Action) where
  rel : {X Y : Type} → (X → Y → Prop) → F.obj X → G.obj Y → Prop
  enlarge : ∀ {X Y} {r s : X → Y → Prop} {a b},
    (∀ x y, r x y → s x y) → rel r a b → rel s a b
  pull : ∀ {X Y U V} (f : X → U) (g : Y → V) (r : U → V → Prop) (a b),
    rel (fun x y => r (f x) (g y)) a b ↔ rel r (F.map f a) (G.map g b)

structure Test (F : Action) (n : Nat) where
  holds : {X : Type} → (Fin n → X → Prop) → F.obj X → Prop
  mono : ∀ {X} {A B : Fin n → X → Prop} (a : F.obj X),
    (∀ i x, A i x → B i x) → holds A a → holds B a
  natural : ∀ {X Y} (f : X → Y) (B : Fin n → Y → Prop) (a : F.obj X),
    holds (fun i x => B i (f x)) a ↔ holds B (F.map f a)

variable {F G : Action} (L : Transport F G) {n : Nat} (u : F.obj (Fin n))

def antecedent {X : Type} (A : Fin n → X → Prop) (x : X) (c : Fin n → Prop) :=
  ∀ i, A i x → c i

def memberOf (i : Fin n) (c : Fin n → Prop) := c i

def left : Test F n where
  holds A a := ∀ d : G.obj (Fin n → Prop), L.rel (antecedent A) a d → L.rel memberOf u d
  mono a h hA d hd := hA d (L.enlarge (fun x _ hx i hi => hx i (h i x hi)) hd)
  natural f B a := by
    have equiv (d : G.obj (Fin n → Prop)) := L.pull f id (antecedent B) a d
    constructor
    · intro h d hd
      have H := equiv d
      rw [G.identity] at H
      exact h d (H.mpr hd)
    · intro h d hd
      have H := equiv d
      rw [G.identity] at H
      exact h d (H.mp hd)

def right : Test G n where
  holds B b := L.rel B u b
  mono _ h := L.enlarge h
  natural g B b := by
    have H := L.pull id g B u b
    rw [F.identity] at H
    exact H

def image {X Y : Type} (r : X → Y → Prop) (A : Fin n → X → Prop) (i : Fin n) (y : Y) :=
  ∃ x, A i x ∧ r x y

theorem presentation (hF : Supported F) {X Y : Type} (r : X → Y → Prop)
    (a : F.obj X) (b : G.obj Y) :
    L.rel r a b ↔
    ∀ (k : Nat) (v : F.obj (Fin k)) (A : Fin k → X → Prop),
      (left L v).holds A a → (right L v).holds (image r A) b := by
  constructor
  · intro hr k v A ha
    let g : Y → Fin k → Prop := fun y i => image r A i y
    have p := L.pull id g (antecedent A) a b
    have q := L.pull id g memberOf v b
    rw [F.identity] at p q
    exact q.mpr (ha (G.map g b) (p.mp (L.enlarge
      (fun x _ hxy i hi => ⟨x, hi, hxy⟩) hr)))
  · intro tests
    obtain ⟨k, f, v, hv⟩ := hF a
    subst a
    let A : Fin k → X → Prop := fun i x => f i = x
    have ha : (left L v).holds A (F.map f v) := by
      intro d hd
      have p := L.pull f id (antecedent A) v d
      rw [G.identity] at p
      exact L.enlarge (fun i _ h => h i rfl) (p.mpr hd)
    have p := L.pull f id r v b
    rw [G.identity] at p
    apply p.mp
    have h : L.rel (image r A) v b := tests k v A ha
    exact L.enlarge (fun i y ⟨x, eqx, hx⟩ => by
      change f i = x at eqx
      subst x
      exact hx) h

#print axioms presentation
end PredicateTests
