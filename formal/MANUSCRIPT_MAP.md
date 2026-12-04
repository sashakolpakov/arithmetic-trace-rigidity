# Focused-manuscript-to-Lean correspondence

This file maps the Lean project to `manuscripts/compact-trace-rigidity.tex`, the
focused manuscript.  It does **not** claim to formalize
`manuscripts/trace-gap-companion.tex` or Bogachev's
`manuscripts/positive-trace-gap.tex`.

The Lean project has two parts:

1. kernel-checked proofs of several algebraic, combinatorial, and limiting
   calculations; and
2. a kernel-checked implication from explicit mathematical assumptions to the
   torsion-free compact-surface parts of the Schmutz and Sarnak conclusions.

Each mathematical assumption is a field of a Lean structure, supplied when a
theorem is invoked rather than declared as a Lean axiom.  Some fields state a
single elementary fact from the manuscript.  Others state conclusions that the
manuscript derives from several external theorems.  These are labelled
**proved in the manuscript and assumed by Lean** below.  They are not presented
as verbatim statements from the literature.

## Two moduli and one algebraic specialization

The two proofs apply to the same fixed surface and use different ideals.
The November draft writes the recurrence as C, the revised paper uses q,
and Lean writes its evaluation at x as `q x n`. In
the product argument the divisor comes from `C_{N−1} C_N`, and a bound on the
number of paths through a middle vertex controls the trace graph. In Section
`sec:determinant` the congruence is taken modulo a divisor of `C_{2N−1}`.
A scalar matrix relates the two endpoint traces. The following declarations
give the correspondence for the determinant argument.

| Manuscript step | Lean declaration | Hypotheses and conclusion |
|---|---|---|
| Determinant of the two trace projections | `q_add_succ`, `determinant_recurrence` | With `n = N−1`, the recurrence addition law yields `C_{2N−1} = C_N² − C_{N−1}²` over every commutative ring. |
| Scalar power modulo the divisor | `unimodular_power`, `scalar_power_of_recurrence_zero`, `determinant_trace_residue` | From `det A = 1`, prove the matrix recurrence by Cayley–Hamilton. If the odd recurrence value vanishes in the quotient, the scalar power has coefficient `−C_{2N−2}`. Cassini gives its square one. Taking the trace after multiplication by any matrix gives the scalar congruence. Substitute the reduction of `a^{−(N−1)}γ` for that matrix. |
| Mass available at each residue in Proposition `prop:det-count` | `determinant_trace_fiber_lower` | In a finite commutative ring, sending `(a,u)` to the matrix with top-left entry `a`, lower-left entry the unit `u`, and prescribed trace and determinant is injective. The lower bound is exactly `card R * card Rˣ`. Uniform distribution of the lattice points among matrices remains an analytic input. |
| Equation `eq:det-cauchy` | `determinant_residue_cauchy` | Given nonnegative populations and a permutation σ, a uniform lower bound `w² ≤ Aᵢ B_{σi}` yields `(qw)² ≤ (ΣA)(ΣB)`. In the revision the bins count signed specialized values. On paper, squared-trace persistence at x bounds the union of bins at y, allowing two signs, and the uniform multiplicity estimate bounds the elements per pair. |
| Cancellation of the counting radius | `determinant_radius_cancellation` | With `q=card R`, assume `cT²α ≤ qM Aᵢ B_{σi}` and `(ΣA)(ΣB) ≤ k T² U`. The conclusion is `qcα ≤ kMU`. The finite set is nonempty and `T,c,α,M` are positive. |
| Critical growth at an exponential radius | `critical_support_loss`, `critical_log_support` | For logarithmic radius `Sₘ ≤ slope·(m+1)` and logarithmic count `aₘ ≤ (1+η)Sₘ+Kη` eventually for every positive η, the positive excess `max(0,(aₘ−Sₘ)/(m+1))` tends to zero. The slope is fixed before η, while `Kη` and the eventual threshold may depend on η. Apply this separately to the two supports. |
| Proposition `prop:det-divisor` and the upper count, followed by the four limits | `DeterminantHeightEstimates`, `determinant_height_of_estimates` | The combined normalized eventual lower/upper inequality is an explicit premise. The written estimates give coefficients uniform in `N, ε` inside the two parentheses. Lean proves the limit even for coefficients depending on `N, ε`, as permitted in the November version. The analytic construction of that premise from the selected ideals, counting radii, and fiber estimates remains on paper. |

The shared endpoint in Section `sec:arithmeticity` has two formal entry
points. `arithmetic_from_product_estimates` applies the ordered product
argument to the chosen eligible point. `arithmetic_from_determinant_estimates`
applies the determinant estimates there, including the separate central case.
Both call `arithmetic_of_single_specialization`. The selected `y` and its
eligibility enter as arguments. The existence of this point is the
specialization argument in the manuscript.

| Field of `SingleSpecializationInputs` | Interpretation and use |
|---|---|
| `square`, `squareAtOriginal`, `squareAtSpecialization` | From a marked word of the full surface group form its square in the subgroup. The two length equalities let Lean pass a length bound from squares to every word. |
| `decomposition`, `support`, `nonnegative`, `offSupport` | At the given algebraic point, height equals half its distinguished length plus a finite sum of weighted terms from other places. Lean derives the lower bound and, after identifying lengths, proves every other contribution zero, including those outside the support. |
| `markedRigidity`, `identifiedLengths`, `transferAlgebraicity` | Marked length domination implies equality of the marked surfaces by Corollary `cor:specialization-rigidity`. Equality gives equal lengths, conjugacy of the projective holonomies, and algebraicity of the original lift. These geometric and representation-theoretic facts enter explicitly. |
| `vanishingConsequences` | The manuscript uses integrality at finite places and the bounds at other archimedean places of the trace field generated by the square-subgroup traces. Agreement there after identification transfers the three trace conditions to the original subgroup. Lean assumes this arithmetic translation. |
| `finiteCovolume`, `takeuchi`, `finiteIndex`, `ascent` | Takeuchi's implication applies to the square subgroup. Arithmeticity then passes to the full surface group. The passage from a surface to a compact orbifold lies outside the model. |

The paper also concludes that the square subgroup is derived from a quaternion
algebra. The predicate `SquareSubgroupArithmetic` records the arithmeticity
consequence needed for ascent to the full group. Containment in the norm-one
group of an order is a stronger assertion established in the paper.

The October entry points in `Arithmeticity.lean` retain a different order
of deductions for compatibility. They deduce algebraicity at the original
point and invoke persistent local expansion there a second time. The shared
endpoint above uses a single witness and a single instance of the height
theorem. All fields named `ArithmeticInputs.*` below belong to the October
interface.

## Kernel-checked calculations

| Manuscript calculation | Lean declaration | What is checked |
|---|---|---|
| Chebyshev recurrence and Cassini identity | `q_cassini`, `q_consecutive_bezout` | Polynomial identities over every commutative ring |
| Positive and negative scalar recurrence projections | `traceRec_succ_eq`, `negativeTraceRec_succ_succ`, `two_trace_projections` | Scalar recurrence identities. The determinant module also proves the matrix-power and scalar trace identities used after reduction. |
| Quadratic elimination for the fibers of $(\operatorname{tr}g,\operatorname{tr}(a_mg))$ | `moving_fiber_quadratic_identity` | Direct elimination from two determinant-one equations and the trace equation |
| Fricke identity and factorization by the commutator trace | `fricke_trace_identity`, `moving_fiber_fricke_factorization`, `moving_fiber_rhs_eq_commutator` | Polynomial identities over every commutative ring |
| Chinese-remainder restriction for the length-two-path map | `wedge_middle_congruent`, `wedge_triple_eq_of_same_middle` | A Bezout relation for `P,Q` confines equal-image middle coordinates modulo `PQ`; over a domain, the image and middle coordinate determine the whole path |
| Counting length-two paths by residue classes | `principalResidueClass`, `wedge_fiber_card_le_principal_residue_class`, `congruence_wedge_bound_from_residue_classes` | Defines the finite class modulo `PQ`, derives the fiber bound from its maximum population, and proves `∣E∣² ≤ ∣V∣ M ∣X₋∣ ∣X₊∣` |
| Abstract finite-fiber counting | `card_le_fiberBound_mul_product`, `square_sum_degrees_le`, `abstract_congruence_wedge_bound` | Reusable factorization of the same finite-fiber and Cauchy--Schwarz argument |
| Limit as the parameter `m` tends to infinity | `MovingLimitWitness`, `moving_parameter_limit` | Removal of the normalized `O(1)` and `o(m)` terms from the assumed eventual estimate |
| Fixed-index bound and conversion to the shorter formulation | `coefficientBound_from_manuscript_order`, `coefficientBound_from_full_manuscript_estimate`, `OrderedLocalExpansionInputs.toLocalExpansionInputs` | Removes the first three limits and supplies an auxiliary mass without assuming convergence of divisor norms |
| Order of the four successive limits | `half_bound_from_manuscript_order`, `half_bound_from_full_manuscript_estimate` | Fix `N`, choose `0 < ε < 2N-4`, choose `θ` and the auxiliary data, take `m → ∞`, then `θ → 0`, `ε → 0`, and `N → ∞`; the resulting coefficient is exactly `1/2` |

The limiting lemmas are used directly by the final conditional theorem.
The recurrence, fiber, Fricke, and length-two-path calculations are separate:
Lean does not yet derive the analytic assumptions from those declarations.

[The worked coefficient audit](COEFFICIENT_AUDIT.md) compares the English
pre-limit estimate and limiting argument with their exact Lean signatures.
It supplies satisfying families, counterexamples to individual alterations,
and a complete classification of the numerical inputs. The external results
are accepted inputs; the audit concerns fidelity of their representation and
the deductions from them.

## Meaning of the Lean assumptions

The table uses the labels in `compact-trace-rigidity.tex`.  The Lean types and
predicates are abstract: the table gives their mathematical meaning, but the
project does not define character varieties or surface groups in Lean.

| Lean field or declaration | Manuscript counterpart | How Lean uses it and relevant hypotheses |
|---|---|---|
| `CompactTraceDatum.Character` | Faithful cocompact Fuchsian characters in the selected real neighborhood considered in Theorem `thm:local-expansion` | Its elements represent those characters.  The separate predicates below record algebraicity and persistence in the rational closure. |
| `CompactTraceDatum.Element` | Elements `b ∈ Π^(2)` (with a lift to `SL₂` when traces are evaluated) | Its elements represent members of the subgroup generated by squares. |
| `CompactTraceDatum.distinguished` | The original marked Fuchsian character `x` | Exact distinguished point used in Theorem `thm:main-arithmeticity`. |
| `CompactTraceDatum.length` | `b ↦ ℓ_x(b)` | Translation length in the original Fuchsian metric. |
| `CompactTraceDatum.localHeight` | `(y,b) ↦ J_{k_y}(Tr_y b)` | The nonnegative local-expansion functional of Section `sec:local-expansion`.  Its number-field interpretation is used only when `y` is algebraic and eligible. |
| `CompactTraceDatum.IsAlgebraic` | The character coordinates of `y` are algebraic | This records algebraicity only; persistence records the relevant rational-closure condition. |
| `CompactTraceDatum.IsPersistent` | `y` lies in the selected rational-closure locus, used in the proof through persistence of every squared-trace collision holding at `x` | This records collision persistence and is combined with algebraicity in `Eligible`. |
| `CompactTraceDatum.IsCentral` | The separately handled central lift/identity case for `b` | This is used only to deduce zero local height and zero length.  Every nonidentity surface-group element is noncentral in the faithful projective representation. |
| `CompactTraceDatum.IsNonidentity` | `b ≠ 1` in `Π^(2)` | The distinguished hyperbolic contribution equals `ℓ_x(b)/2` under this assumption. |
| `CompactTraceDatum.CriticalTraceGrowth` | Weaker critical trace-counting hypothesis used in the strengthened main theorem | This assumption states that the upper polynomial trace-counting exponent is at most one.  It is the growth assumption used in the local-expansion deductions. |
| `CompactTraceDatum.LinearTraceGrowth` | Original equation `eq:linear-growth` | Literal `O(X)` trace growth, retained as the compact Schmutz hypothesis and kept distinct from the critical-growth hypothesis of the stronger theorem. |
| `CompactTraceDatum.BoundedClustering` | Equation `eq:bounded-clustering` | This stronger assumption is used only through the covering implication to linear growth. |
| `CompactTraceDatum.IntegralTraces` | Every trace of the lifted square subgroup is an algebraic integer | This is the first arithmetic consequence of equality in the local-height decomposition. |
| `CompactTraceDatum.TotallyRealTraceField` | The ordinary trace field of the lifted square subgroup is totally real | This follows from the nondistinguished archimedean bounds in the algebraic-character paragraph. |
| `CompactTraceDatum.BoundedNondistinguishedConjugates` | Every nondistinguished embedding sends every square-subgroup trace into `[-2,2]` | This is the conjugate-trace assumption used in the finite-covolume corollary of Takeuchi's criterion. |
| `CompactTraceDatum.SquareSubgroupArithmetic` | Arithmeticity of `Γ^(2)` | This is the conclusion of Theorem `input:takeuchi`, before arithmeticity is passed to the commensurable group. |
| `CompactTraceDatum.SquareSubgroupFiniteCovolume` | `Γ^(2)` is a cocompact lattice | This geometric assumption follows from finite index in the original cocompact lattice. |
| `CompactTraceDatum.SquareSubgroupFiniteIndex` | `[Γ:Γ^(2)] < ∞` | This group-theoretic assumption follows from `Π/Π^(2) ≅ H₁(S,F₂)`. |
| `CompactTraceDatum.Arithmetic` | Arithmeticity of the original lattice `Γ` | Final conclusion of Theorem `thm:main-arithmeticity`. |
| `CompactTraceDatum.Eligible y` | An algebraic faithful cocompact Fuchsian character `y` in the selected rational-closure locus, hence with every squared-trace collision at `x` persisting at `y` | Lean defines this as `IsAlgebraic y ∧ IsPersistent y`.  The character type is intended to contain only faithful cocompact characters; the second conjunct records persistence in the rational closure. |
| `OrderedLocalExpansionInputs.leftThetaCoefficient`, `rightThetaCoefficient` | Uniform coefficients of the `O(θm)` terms in equations `eq:moving-J` and `eq:moving-displacement` | **Proved in the manuscript and assumed by Lean.**  Lemma `lem:moving-bounded-exponents` gives uniformity for `0 < θ ≤ θ₀`.  The coefficients may depend on `y,b`, but not on `N,ε,θ,m`. |
| `OrderedLocalExpansionInputs.movingEstimate` | The displayed combined inequality in the proof of Theorem `thm:local-expansion` | **Proved in the manuscript and assumed by Lean.**  The inequality follows from Corollary `cor:roth-recurrence-pair`, Lemma `lem:moving-bounded-exponents`, and Theorem `thm:recurrence-divisor-upper`.  Lean uses the same order of quantifiers, the coefficients `2N-4-ε` and `(2N-1)/2`, and exactly the conditions `N ≥ 3` and `0 < ε < 2N-4`.  `MovingLimitWitness` records the normalized `O(1)` and `o(m)` terms before `m → ∞`. |
| `MovingLimitWitness.leftConstant`, `rightConstant` | The two constants hidden in the `O(1)` terms of the combined pre-limit inequality | **Values appearing in the manuscript estimate and supplied to Lean.**  The parameter is reindexed by `n = m+1`; after division by `n`, the terms are `leftConstant/(m+1)` and `rightConstant/(m+1)`.  Once the preceding parameters and auxiliary data have been chosen, these constants are fixed and therefore uniform in `m`; they may depend on those earlier choices. |
| `MovingLimitWitness.remainder` | The normalized remainder denoted `o(n)/n` after that reindexing | **A quantity appearing in the manuscript estimate and supplied to Lean.**  Lean represents it as a real sequence indexed by the zero-based parameter `m`. |
| `MovingLimitWitness.remainder_tendsto_zero` | The defining limit for the preceding normalized `o(n)` term | Exact formal translation of `o(n)/n → 0` as `n → ∞`, written after `n = m+1`. |
| `MovingLimitWitness.normalized_estimate` | The combined pre-limit inequality, after the reindexing `n = m+1` and division by `n`, for all sufficiently large `m` | This is exactly the eventual inequality used in the manuscript limit.  It contains the same two coefficients, local height, length, `θ`-errors, constants, and remainder as `movingEstimate`. |
| `OrderedLocalExpansionInputs.centralLocalHeight` | Identity case at the start of the proof of `thm:local-expansion` | Elementary manuscript fact, restricted in Lean to an eligible algebraic specialization so that the local-height expression has its intended meaning. |
| `OrderedLocalExpansionInputs.centralLength` | The identity has translation length zero | Elementary manuscript fact. |
| `persistent_local_expansion_ordered` | Theorem `thm:local-expansion` | Lean proves this deduction from the preceding assumptions, with all pre-limit parameters explicit. |
| `ArithmeticInputs.distinguishedPersistent` | The original point `x` belongs to its rational Zariski closure and its own collision identities persist | Elementary consequence of the definitions. |
| `ArithmeticInputs.specializationRigidity` | Corollary `cor:specialization-rigidity` and the marked identification in Section `sec:arithmeticity` | **Proved in the manuscript and assumed by Lean.**  Algebraic Fuchsian specialization plus the local bound for `b=γ²` gives `ℓ_y(γ)≤ℓ_x(γ)` for every `γ`; Thurston's asymmetric length-spectrum rigidity forces `y=x`, ruling out transcendental `x`. |
| `ArithmeticInputs.distinguishedLower` | The distinguished-place contribution `eq:distinguished-contribution` | Exact manuscript inequality, explicitly conditional in Lean on algebraicity of the distinguished character and on a nonidentity element. |
| `ArithmeticInputs.equalityConsequences` | Height-equality argument in the proof of `thm:main-arithmeticity` | **Proved in the manuscript and assumed by Lean.**  Equality between local expansion and the distinguished contribution makes all other nonnegative local terms vanish, yielding integral traces, total reality, and bounded nondistinguished conjugates. |
| `ArithmeticInputs.squareSubgroupFiniteCovolume` | `Π/Π^(2) ≅ H₁(S,F₂)` is finite, so `Γ^(2)` is a cocompact lattice | Exact elementary group/geometric premise.  It is explicit because finite covolume is essential to the Takeuchi corollary. |
| `ArithmeticInputs.takeuchi` | Theorem `input:takeuchi` | Exact direction used: a **finite-covolume** Fuchsian group with the listed trace-field, integrality, and conjugate-trace properties is arithmetic. |
| `ArithmeticInputs.squareSubgroupFiniteIndex` | The same finite elementary-abelian quotient | Exact elementary premise, separated from finite covolume because it is used by the next implication. |
| `ArithmeticInputs.finiteIndexAscent` | “Arithmeticity is invariant under commensurability” in the proof of `thm:main-arithmeticity` | Exact implication used, with finite index explicit. |
| `ArithmeticInputs.linearToCritical` | Elementary comparison of the original linear hypothesis with the weaker critical trace-growth hypothesis used in the strengthened theorem | Exact implication `O(X) ⇒` upper trace-counting exponent at most one. |
| `ArithmeticInputs.clusteringToLinear` | Covering argument after `eq:bounded-clustering` and in Corollary `cor:schmutz-sarnak` | Exact elementary implication from bounded clustering to linear signed-trace growth. |
| `compact_critical_growth_from_ordered_inputs` | Main theorem strengthened by replacing linear growth with the weaker critical-growth hypothesis | Lean proves this conditional implication from the assumptions above. |
| `compact_schmutz_from_ordered_inputs` | Torsion-free surface part of the linear-growth assertion in Corollary `cor:schmutz-sarnak` | Lean proves this conditional implication using `linearToCritical`; the separate Selberg passage to orbifolds is not formalized. |
| `compact_sarnak_from_ordered_inputs` | Torsion-free surface part of the bounded-clustering assertion in Corollary `cor:schmutz-sarnak` | Lean proves this conditional implication using `clusteringToLinear` and `linearToCritical`; the separate Selberg passage to orbifolds is not formalized. |

`LocalExpansionInputs` and the final declarations named `*_from_inputs` use a
shorter formulation that begins after the first three limits.  The
declarations named `*_from_ordered_inputs` are closer to the manuscript because
they retain the full order of parameters and limits.  The names without a
suffix are aliases retained for existing Lean code; they do not assert an
end-to-end formal proof.

### Shorter formulation after the first three limits

This formulation uses a single auxiliary real number between the two
fixed-index coefficient bounds, after the `m`, `θ`, and `ε` limits.
It does not assert that the normalized divisor norms converge.
`OrderedLocalExpansionInputs.toLocalExpansionInputs` now derives these
structures from the ordered assumptions: it first proves the fixed-index
bound and then chooses its lower endpoint as the auxiliary mass.
Direct callers may still supply the shorter structures independently.
Lean does not prove the underlying analytic estimates.

| Lean field | Manuscript counterpart | How Lean uses it |
|---|---|---|
| `MovingSelection.Configuration` | A certificate of the coefficient bound after the first three limits | An indexing type; the conversion uses `PLift (CoefficientBound N J L)`, with no geometric data stored. |
| `MovingSelection.select` | Existence of the fixed-index certificate under eligibility, noncentrality, `N ≥ 3`, and critical trace growth | The conversion derives `Nonempty` from `movingEstimate` by the first three limits; the moving elements themselves are not constructed in Lean. |
| `LowerMassEstimate.mass` | An auxiliary real number between the lower and upper coefficient bounds | The same scalar occurs in both inequalities. The conversion chooses `(2N-4)J`; it does not identify this scalar with a limit of divisor norms. |
| `LowerMassEstimate.lower` | Corollary `cor:roth-recurrence-pair`, after normalization and removal of the pre-limit errors | The coefficient is exactly `2N-4`. In the conversion this is the chosen mass, so the inequality holds for every positive additive error `η`. |
| `UpperMassEstimate.upper` | Theorem `thm:recurrence-divisor-upper`, after normalization and removal of the moving-parameter and `θ` errors | The coefficient is exactly `(2N-1)/2`. The conversion proves the inequality from the ordered fixed-index bound, then allows any positive additive error `η`. |
| `LocalExpansionInputs.selection` | The preceding `MovingSelection` assumptions | Records the selected configuration. |
| `LocalExpansionInputs.lowerEstimate` | The preceding `LowerMassEstimate` assumptions | Records the lower estimate for that configuration. |
| `LocalExpansionInputs.upperEstimate` | The preceding `UpperMassEstimate` assumptions for the same selection and mass | Records the upper estimate.  Its dependent type ensures that both inequalities concern the same configuration and the same value of `mass`. |
| `LocalExpansionInputs.centralLocalHeight` | Identity case at the start of the proof of `thm:local-expansion` | Exact elementary fact, restricted to eligible algebraic specializations. |
| `LocalExpansionInputs.centralLength` | The identity has translation length zero | Exact elementary fact. |
| `persistent_local_expansion` | Post-limit deduction of Theorem `thm:local-expansion` | Lean proves it from the shorter list of assumptions.  The ordered version corresponds more closely to the manuscript because it displays the successive limits. |

The declarations `compact_critical_growth_from_inputs`,
`compact_schmutz_from_inputs`, and `compact_sarnak_from_inputs` use this
shorter formulation.  Their `*_from_ordered_inputs` counterparts retain the
pre-limit assumptions; both versions use exactly the same `ArithmeticInputs`
listed above.  The older short names are aliases retained for existing Lean
code.

## External results behind the statements assumed by Lean

The external mathematics is proved in the cited literature, not in Lean.
The focused manuscript states the specialized form it uses and derives the
statement subsequently assumed by Lean.  The last column records the logical
direction.  “Normalized equivalence” permits only the displayed changes of
notation, absolute-value normalization, or affine/projective coordinates.
“Implies” means that the cited theorem is stronger or is combined with
additional deductions in the manuscript; no converse is claimed.

| External result | Focused-manuscript location | Statement used by Lean | Relation |
|---|---|---|---|
| Bombieri--Gubler, Theorem 6.4.1 (simultaneous-place Roth) | `input:roth`; Section `sec:roth-sieve` | Reduced-divisor lower bound entering `movingEstimate` | The restated Roth inequality is equivalent after the manuscript passes from the source's affine-target formulation to the displayed projective form by a Möbius transformation and matches the local normalizations; the reduced-divisor estimate is a proved consequence. |
| Bombieri--Gubler, Theorem 1.6.8 (Northcott) and Kronecker's theorem | Uniform quadratic-divisor and unit count inside the moving two-trace-fiber argument | Subexponential fiber count inside `movingEstimate` | The two finiteness theorems imply the separation and counting consequences after the manuscript verifies bounded degree and height. |
| Rational Noether normalization and the real inverse-function theorem | Proposition `prop:bounded-degree-specialization` | Algebraic faithful Fuchsian specializations in the rational closure | The standard theorems imply the proposition after the manuscript chooses the projection over `Q`, removes branch/nonflat loci, and restricts to the open Fuchsian component. |
| Thurston, marked asymmetric length-spectrum rigidity | Corollary `cor:specialization-rigidity` and the marked identification in Section `sec:arithmeticity` | Rigidity part of `specializationRigidity` | The minimal-stretch formula is used in its normalized marked form; the manuscript derives `ℓ_y≤ℓ_x`, so the source theorem implies `y=x`. |
| Matthews--Vaserstein--Weisfeiler, Weisfeiler Theorem 9.1.1, and Nori | `input:strong-approximation` and its following derivation | Uniform bounded congruence index and quotient size used in `movingEstimate` | The source theorems imply this statement after the manuscript verifies connectedness, simple connectivity, semisimplicity, trace-ring compatibility, and excludes finitely many primes. |
| Salehi Golsefidy, Theorem 1 (bounded-power superapproximation) | `input:prime-square-mixing` and `input:bounded-exponent-counting` | Spectral gap at each fixed bound on prime exponents | The source theorem implies this statement after changing the finite generators and passing to the lazy walk.  No uniformity as the exponent bound tends to infinity is asserted. |
| Brooks--Burger transfer, Burger Théorème B | Derivation following `input:bounded-exponent-counting` | Uniform spectral gap on the corresponding normal surface covers | The transfer theorem implies this statement once quotient expansion and normality, both checked in the manuscript, are supplied. |
| Gorodnik--Nevo, Theorem 4.5, Theorem 1.9, and Corollaries 1.11, 1.13 | Same derivation | Translated-coset lattice count uniform in coset and congruence index in the stated radius range | These results imply this statement after the manuscript derives the required uniform integrability exponent and verifies the inequality between radius and quotient size. |
| Lang--Weil | `input:lang-weil` | Codimension-one avoidance at one fixed good prime | The source estimate implies the displayed bounded-index consequence by the cardinality comparison proved immediately after the statement. |
| Takeuchi, Theorem 2 and Proposition 2; Maclachlan--Reid, Theorem 3.3.4 and Lemma 3.5.6 | `input:takeuchi` | Finite-covolume arithmeticity implication represented by `ArithmeticInputs.takeuchi` | The cited results imply the manuscript's corollary after passing to the full inverse image, identifying the ordinary/invariant trace fields in the stated application, and using finite covolume to promote containment to commensurability. |

The fields `movingEstimate`, `specializationRigidity`, and
`equalityConsequences` record conclusions proved in the manuscript and
assumed by Lean.  Lean checks the deductions from those conclusions, not the
derivations from the cited theorems.
Northcott remains part of the bounded-degree unit-counting argument, but is no
longer part of the final specialization statement represented in Lean.

## Consistency example and counterexample

`TraceSparsity/ContractAudit.lean` supplies a finite example with nonempty
types of characters and elements, distinct central and noncentral elements,
positive length and local height at the noncentral element, and simultaneous
values of `OrderedLocalExpansionInputs` and `ArithmeticInputs`.
It applies both the ordered implication and the shorter implication obtained
through the proved conversion. The noncentral element has length two and
local height one, attaining the limiting coefficient `1/2`.  This shows that all
dependent assumptions can be satisfied simultaneously; it does not realize
them by a hyperbolic surface.

The same file constructs a second example satisfying `CriticalTraceGrowth`
but not `Arithmetic`.  The growth predicate therefore does not imply
arithmeticity without the local and arithmetic assumptions, especially
`movingEstimate`, `takeuchi`, and `finiteIndexAscent`.

## Verification boundary

The project checks the internal deductions in the focused proof.  It does not
formalize hyperbolic surfaces, character varieties, number fields, Roth's
theorem, superapproximation, spectral transfer, lattice counting, Thurston's
theorem, Northcott's theorem, or Takeuchi's criterion.  The finite example
shows only that the abstract assumptions are logically consistent; the project
does not supply those assumptions for a concrete surface in Lean.
The final Selberg finite-index passage from the torsion-free theorem to the
orbifold corollary is likewise outside the formal model.

Assuming the statements and hypotheses listed above, Lean's kernel checks the
internal algebra, quantifier order, limiting coefficient, equality argument,
use of Takeuchi's criterion, finite-index ascent, and final implications.  The
table separately records the correspondence between the TeX and Lean
statements and whether each cited result is used through a normalized
equivalence or a one-way implication.
The release scan must contain no project-specific `axiom`, `sorry`, or
`admit`; `#print axioms` may report only the documented standard logical
principles inherited from Mathlib.

## Audited declaration index

The names below use the common namespace `TraceSparsity`. The manuscript column gives the LaTeX label of the result or argument to which each row belongs. The two audit modules contain examples and counterexamples that test those arguments. The mathematical assumptions for the conditional results are recorded above.

### Chebyshev.lean

[Lean source](TraceSparsity/Chebyshev.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `q_cassini` | `eq:q-recurrence` | Derive the identity for consecutive terms used to exclude common primes. |
| `traceRec_succ_eq`, `two_trace_projections` | `lem:matrix-recurrence` | Compute the two scalar trace projections from their initial values. |

### MovingFiberIdentity.lean

[Lean source](TraceSparsity/MovingFiberIdentity.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `moving_fiber_quadratic_identity` | `eq:quadratic-elimination` | Eliminate the entries using determinant one and the two prescribed traces. |
| `fricke_trace_identity`, `moving_fiber_rhs_eq_commutator` | `eq:fricke-commutator` | Compute the commutator trace and factor the right side of the norm equation. |

### CongruenceWedge.lean

[Lean source](TraceSparsity/CongruenceWedge.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `wedge_middle_congruent`, `wedge_triple_eq_of_same_middle` | `lem:congruence-wedge` | Equal wedge images determine the middle residue. Over a domain the middle entry and the image recover the triple under the stated nonvanishing assumptions. |
| `wedge_fiber_card_le_congruence_class`, `wedge_fiber_card_le_principal_residue_class` | `lem:congruence-wedge` | Bound the number of triples in a fiber by the population of one middle-coordinate residue class. |
| `card_le_fiberBound_mul_product`, `abstract_congruence_wedge_bound`, `congruence_wedge_bound_from_residue_classes` | `eq:congruence-wedge` | Bound a finite map by its multiplicity and the cardinalities of its coordinate supports, then combine that bound with the path count. |

### DeterminantModulus.lean

[Lean source](TraceSparsity/DeterminantModulus.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `q_add_succ`, `determinant_recurrence` | `sec:determinant` | The addition law identifies the determinant with the odd recurrence value. |
| `unimodular_power`, `scalar_power_of_recurrence_zero`, `determinant_trace_residue` | `prop:det-count` | After reduction a vanishing recurrence coefficient gives a scalar power with unit scalar, hence the trace congruence after right multiplication. |
| `determinant_trace_fiber_lower` | `prop:det-count` | Count distinct matrices of each prescribed trace over a finite commutative ring. |
| `determinant_residue_cauchy`, `determinant_radius_cancellation` | `eq:det-cauchy` | Apply Cauchy–Schwarz to the permuted bins and cancel the common squared radius under the two counting bounds. |
| `critical_support_loss`, `critical_log_support` | `prop:det-count` | The excess logarithmic support at a fixed radius slope is sublinear under critical growth. |

### Asymptotics.lean

[Lean source](TraceSparsity/Asymptotics.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `moving_parameter_limit` | `sec:proof-local` | Remove the two normalized constant errors and the vanishing remainder using the eventual inequality. |
| `coefficientBound_with_varying_error_constants`, `coefficientBound_from_manuscript_order`, `coefficientBound_from_full_manuscript_estimate` | `sec:proof-local` | Pass to the fixed-index inequality. The first declaration allows the error coefficients of θ to depend on ε. The last starts before the moving-parameter limit. |
| `half_bound_from_manuscript_order`, `half_bound_from_full_manuscript_estimate` | `sec:proof-local` | Remove the auxiliary errors in order and pass to the half-length coefficient. |
| `half_bound_of_all_coefficients`, `half_bound_of_arbitrary_errors` | `thm:local-expansion` | Derive the limiting inequality from exact fixed-index bounds or from bounds with every positive additive error. |

### ExternalInputs.lean

[Lean source](TraceSparsity/ExternalInputs.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `OrderedLocalExpansionInputs.toLocalExpansionInputs` | `sec:proof-local` | Construct the shorter hypothesis package from the ordered one by using the fixed-index lower bound as the auxiliary mass. |

### LocalExpansion.lean

[Lean source](TraceSparsity/LocalExpansion.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `persistent_local_expansion`, `persistent_local_expansion_ordered` | `thm:local-expansion` | Deduce the persistent local height estimate from the post-limit or ordered product-modulus assumptions, treating the central case separately. |

### SingleSpecialization.lean

[Lean source](TraceSparsity/SingleSpecialization.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `determinant_height_of_estimates` | `sec:proof-local` | Pass from the combined determinant estimates to the local height inequality. |
| `arithmetic_of_single_specialization` | `sec:arithmeticity` | Prove domination on all marked words using their squares. After applying rigidity, individual place contributions vanish and the supplied arithmetic implications apply. |
| `arithmetic_from_determinant_estimates`, `arithmetic_from_product_estimates` | `thm:main-arithmeticity` | Deduce the conditional surface theorem by supplying the single-specialization argument with the chosen route's height bound. |

### Arithmeticity.lean

[Lean source](TraceSparsity/Arithmeticity.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `compact_critical_growth_from_inputs`, `compact_critical_growth_from_ordered_inputs` | `thm:main-arithmeticity` | October interface. Critical growth gives arithmeticity from post-limit or ordered local estimates and the original arithmetic inputs. |
| `compact_schmutz_from_inputs`, `compact_schmutz_from_ordered_inputs` | `cor:schmutz-sarnak` | October interface. Use the supplied linear-to-critical implication. |
| `compact_sarnak_from_inputs`, `compact_sarnak_from_ordered_inputs` | `cor:schmutz-sarnak` | October interface. Apply the additional bounded-clustering-to-linear implication. |

### ContractAudit.lean

[Lean source](TraceSparsity/ContractAudit.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `ContractAudit.ordered_contract_inhabited`, `ContractAudit.toy_ordered_certificate_applies`, `ContractAudit.toy_post_limit_certificate_applies` | `thm:main-arithmeticity` | Consistency audit of the October interface. The finite model realizes its hypotheses and both formulations accept the certificate. |
| `ContractAudit.toy_noncentral_sharp` | `thm:local-expansion` | The noncentral element of the model attains positive height equal to half its length. |
| `ContractAudit.critical_growth_alone_not_sufficient` | `thm:main-arithmeticity` | A second abstract datum satisfies the growth predicate and fails the arithmeticity predicate. The geometric theorem requires the other inputs. |

### CoefficientAudit.lean

[Lean source](TraceSparsity/CoefficientAudit.lean)

| Audited declarations | Manuscript | Role in the proof or audit |
|---|---|---|
| `CoefficientAudit.all_coefficients_iff`, `CoefficientAudit.all_coefficients_iff_half` | `sec:proof-local` | Classify the real data satisfying every fixed-index inequality, including the simpler characterization for nonnegative length. |
| `CoefficientAudit.sharp_positive_family`, `CoefficientAudit.strict_positive_family`, `CoefficientAudit.zero_boundary`, `CoefficientAudit.negative_length_example`, `CoefficientAudit.negative_length_converse_fails` | `sec:proof-local` | Exhibit sharp, strict, boundary, and signed examples for the numerical implication and its converse. |
| `CoefficientAudit.single_index_is_insufficient`, `CoefficientAudit.finite_prefix_is_insufficient`, `CoefficientAudit.unbounded_indices_suffice`, `CoefficientAudit.every_violation_has_a_failing_index` | `sec:proof-local` | Audit the range of indices and detect every violation of the limiting bound. |
| `CoefficientAudit.strict_conclusion_is_false`, `CoefficientAudit.smaller_constant_is_false` | `thm:local-expansion` | The non-strict conclusion and its half-length coefficient are sharp in the numerical model. |
| `CoefficientAudit.existential_error_is_insufficient`, `CoefficientAudit.one_epsilon_is_insufficient`, `CoefficientAudit.theta_dependent_constant_is_insufficient`, `CoefficientAudit.one_theta_is_insufficient` | `sec:proof-local` | Counterexamples isolate the required quantifiers on the auxiliary errors and the uniformity needed when θ varies. |
| `CoefficientAudit.positive_moving_witness`, `CoefficientAudit.positive_moving_witness_applies`, `CoefficientAudit.sharp_ordered_estimate`, `CoefficientAudit.sharp_ordered_family_applies` | `sec:proof-local` | Construct moving witnesses and sharp ordered families and apply the production limit arguments. |
| `CoefficientAudit.varying_data_is_insufficient`, `CoefficientAudit.nonvanishing_remainder_is_insufficient`, `CoefficientAudit.one_moving_index_is_insufficient`, `CoefficientAudit.moving_dependent_constant_is_insufficient` | `sec:proof-local` | Counterexamples test fixed data, decay of the normalized remainder, eventual validity, and independence of the constant from the moving index. |
