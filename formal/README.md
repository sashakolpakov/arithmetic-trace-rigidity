# Lean verification for the focused manuscript

This project checks selected algebraic calculations and the internal logical
structure of the focused manuscript.  The final Lean deductions assume
explicit statements that the manuscript proves using external analytic,
geometric, and arithmetic theorems.  Those external theories and the
manuscript's proofs from them are not formalized in Lean.
It does not formalize `manuscripts/trace-gap-companion.tex` or
`manuscripts/positive-trace-gap.tex`.
It formalizes two conditional implications for the torsion-free compact-surface
case. With estimates from either the product modulus or the determinant
modulus, Lean derives the height bound and applies it at one chosen algebraic
specialization. It derives length domination on the full marked group from
the identity for squares, then proves that every other local summand vanishes
at that same specialization. The manuscript's final Selberg finite-index passage from surfaces to
compact orbifolds is not separately formalized.

See `MANUSCRIPT_MAP.md` for the mathematical meaning of each declaration, the
direction in which each cited result is used, and the precise scope of the
formalization. [COEFFICIENT_AUDIT.md](COEFFICIENT_AUDIT.md) gives a worked
English-to-Lean audit with satisfying families and proved counterexamples
to changes in individual hypotheses, quantifiers, and conclusions.

The verification has four parts:

1. `ContractAudit.lean` gives a finite example in which all abstract types and
   hypotheses can be supplied simultaneously, with positive noncentral
   length and local height. It also gives a second example
   in which critical growth holds but arithmeticity does not.
   `CoefficientAudit.lean` adds 25 declarations auditing the numerical
   local-expansion estimate, including infinite families of positive and
   negative tests and direct applications of the production limit theorems.
2. `MANUSCRIPT_MAP.md` identifies the mathematical object represented by each
   abstract type and proposition.
3. The same file distinguishes restatements equivalent up to normalization
   from consequences that use a stronger theorem from the literature.
4. The remaining Lean files prove the calculations and deductions described
   below.

The files have the following roles:

- `Chebyshev.lean` proves the scalar recurrence, Cassini identity, positive
  and negative scalar projections, and invariant quadratic form. The
  matrix power and scalar trace identities used for the determinant modulus
  are proved in `DeterminantModulus.lean`.
- `Asymptotics.lean` proves that the manuscript's fixed-`N` inequalities,
  with `N ≥ 3` and `0 < ε < 2N - 4`, imply the coefficient `1/2`. It
  also formalizes the exact order: fix `N`, then `ε`, then `θ`, choose
  auxiliary data, let `m` tend to infinity (including the normalized
  `O(1)` and `o(m)` errors), and only then send
  `θ`, `ε`, and `N` to their limits. It also proves the fixed-index
  bound needed to derive the shorter formulation from the ordered estimates.
- `MovingFiberIdentity.lean` proves the quadratic elimination, the full
  determinant-one Fricke commutator identity, and factorization used in the
  uniform two-trace fiber theorem.
- `CongruenceWedge.lean` proves the concrete Bezout/Chinese-remainder
  restriction for `(u,v,u') ↦ (Qu-Pv,Qv-Pu')`, proves that the image of a
  length-two path and its middle coordinate determine the path, derives the
  fiber bound from
  the maximum population of one residue class modulo `PQ`, and combines it
  with Cauchy--Schwarz in the exact denominator-free form
  `|E|² ≤ |V| M |X₋| |X₊|`.  The surrounding construction of the
  trace graph and its arithmetic residue-class estimates is not formalized.
- `DeterminantModulus.lean` identifies the determinant with the odd
  recurrence value, proves the scalar matrix power and its trace relation over
  any commutative ring, and embeds `R × Rˣ` in each trace fiber over a finite
  ring. It proves the permuted-residue Cauchy–Schwarz inequality, cancels the
  ball radius from the two support bounds, and shows that critical growth
  contributes an excess of order `o(m)` on logarithmic supports of order
  `O(m)`. The spectral mass and moving-fiber estimates enter as hypotheses.
- `SingleSpecialization.lean` derives the height bound with error
  coefficients that may depend on the recurrence index and Roth loss. Its
  endpoint uses the same algebraic witness throughout. The decomposition
  into weighted local contributions, Thurston's rigidity statement, lift
  comparison, the arithmetic consequences of local vanishing, and Takeuchi's
  criterion enter as hypotheses. Both `arithmetic_from_product_estimates`
  and `arithmetic_from_determinant_estimates` feed this endpoint.
- `ExternalInputs.lean` declares structures whose fields state the assumptions
  used later: existence of the moving configurations; either the ordered
  pre-limit estimate or separate post-limit lower and upper mass estimates;
  and the specialization and arithmeticity statements that use Thurston
  rigidity, the local-height decomposition, and Takeuchi's criterion.  These
  fields are hypotheses supplied to Lean theorems, not global axioms.
  `OrderedLocalExpansionInputs.toLocalExpansionInputs` derives the shorter
  structures from the ordered ones. Its auxiliary mass is the lower
  coefficient bound, so no convergence of normalized divisor norms is assumed.  Lean
  does not check their proofs in the manuscript.  The
  weaker critical trace-growth condition used in the strengthened theorem is
  distinct from literal linear growth, and the implication from linear growth
  to critical growth is a separate assumption.  The distinguished lower bound
  requires algebraicity; the central local-height identity applies only to
  eligible algebraic specializations; and the uses of Takeuchi's criterion and
  finite-index ascent include the finite-covolume and finite-index hypotheses.
- `LocalExpansion.lean` proves the persistent local-expansion theorem from the
  stated assumptions.
- `Arithmeticity.lean` retains the October deduction that applies the height
  theorem again at the original character after proving algebraicity. It proves the following conditional
  implications: `compact_critical_growth_from_inputs`,
  `compact_schmutz_from_inputs`, and `compact_sarnak_from_inputs`, together
  with `*_from_ordered_inputs` versions that retain all pre-limit parameters
  and their order.  The older short names are aliases retained for existing
  Lean code.  None is a theorem about a constructed hyperbolic surface.
- `ContractAudit.lean` shows that all assumptions in the ordered formulation
  can hold simultaneously and proves the counterexample described above.
  Its finite example is not a geometric realization.
- `CoefficientAudit.lean` classifies the real inputs satisfying all fixed-index
  estimates and supplies satisfying examples and counterexamples to incorrect
  changes in quantifiers, error assumptions, and the sharp conclusion.
  [The worked report](COEFFICIENT_AUDIT.md) compares the English and Lean
  statements field by field.
- `Main.lean` prints the axiom dependencies of the public results and every
  declaration in the worked coefficient audit.

Build with:

```sh
lake build
```

The expected `#print axioms` output contains only Lean's standard logical
principles used by Mathlib (notably quotient and choice); it must contain no
project-specific axiom and the source tree must contain no `sorry`.

The determinant count, recurrence, quadratic-fiber, and length-two-path files give independent
formal proofs of delicate calculations.  The final conditional implications
do not invoke these declarations; instead, their analytic and arithmetic
statements are supplied as hypotheses through the assumption structures.  In
particular, the formal CRT calculation has not been connected to a Lean
construction of the manuscript's trace graph.  `MANUSCRIPT_MAP.md` indexes each declaration in the axiom audit by
source module, manuscript label, and mathematical role. Run
`make check-manuscript-map` from the repository root to check the correspondence.
