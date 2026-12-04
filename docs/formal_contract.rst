What the Lean development proves
================================

The Lean development verifies selected calculations and the deduction of the
main theorem from a list of mathematical hypotheses.  The focused manuscript
proves those hypotheses using geometry, analysis, and arithmetic.  Lean does
not reconstruct those subjects from foundational definitions.

How the formal proof relates to the manuscript
----------------------------------------------

Four separate checks connect the Lean theorem with the mathematical proof.

1. **Consistency of the hypotheses.**  A finite example realizes the ordered
   product-modulus and original arithmetic inputs together, with positive length and
   local height at its noncentral element. A second example satisfies
   the formal critical-growth predicate but is declared nonarithmetic.  Thus
   arithmeticity does not follow from that predicate alone.  Neither example
   is meant to represent a hyperbolic surface.
2. **Agreement with the manuscript.**  A declaration-by-declaration table
   identifies the mathematical assertion represented by every Lean field.
   The version closest to the manuscript retains the order of the
   quantifiers and all four limits.
3. **Agreement with the cited sources.**  The source table records whether a
   theorem is used exactly after a change of notation or whether the
   manuscript derives the needed special case.  In the latter situation only
   the implication from the cited theorem to the statement used is claimed.
4. **The Lean deduction.**  Lean proves the selected identities and derives
   arithmeticity from the stated assumptions.  No project axiom or proof
   placeholder is used in place of a mathematical hypothesis.

What the kernel checks directly
-------------------------------

Lean proves the following calculations rather than accepting them as input:

* the Chebyshev recurrence, Cassini identity, and the positive and negative
  trace projections;
* the quadratic identity for the pair of traces
  :math:`(\operatorname{tr}g,\operatorname{tr}(a_mg))` and its Fricke
  factorization;
* the concrete Chinese-remainder restriction and the resulting count of
  length-two paths in the trace graph;
* removal of the normalized :math:`O(1)` and :math:`o(m)` terms;
* derivation of the shorter assumptions from the ordered estimates, using an
  auxiliary mass between the coefficient bounds without assuming that the
  normalized divisor norms converge;
* the order of :math:`m`, :math:`\theta`, :math:`\varepsilon`, and :math:`N`
  limits and the resulting coefficient :math:`1/2`;
* the deduction from local equality through Takeuchi's criterion and passage
  to a finite-index overgroup, once the corresponding mathematical
  hypotheses are supplied.

Mathematical hypotheses represented in Lean
--------------------------------------------

The October conditional deduction uses ``OrderedLocalExpansionInputs`` and
``ArithmeticInputs``. Its principal fields are listed below. The joint
revision also supplies a shared one-specialization deduction for both counts.

.. list-table::
   :header-rows: 1
   :widths: 34 66

   * - Lean field
     - Mathematical statement represented by the field
   * - ``movingEstimate``
     - Combined pre-limit Roth/trace-graph inequality, with the same
       coefficients, quantifiers, and error terms
   * - ``specializationRigidity``
     - Algebraic specialization plus the deduction
       :math:`\ell_y\le\ell_x`, followed by Thurston separation
   * - ``distinguishedLower``
     - The distinguished real place contributes at least
       :math:`\ell_x(b)/2`
   * - ``equalityConsequences``
     - Equality of the nonnegative local sum yields integrality, total
       reality, and bounded nondistinguished conjugates
   * - ``takeuchi``
     - The finite-covolume direction of Takeuchi's arithmeticity criterion
   * - ``finiteIndexAscent``
     - Arithmeticity ascends from the square subgroup by commensurability
   * - ``linearToCritical`` and ``clusteringToLinear``
     - The two elementary reductions among the three trace hypotheses

For the determinant route, ``determinant_recurrence`` identifies the
determinant of the two shifted forms, and ``scalar_power_of_recurrence_zero``
records the scalar consequence of a vanishing recurrence coefficient.
``determinant_trace_residue`` gives the resulting trace congruence and
``determinant_trace_fiber_lower`` counts trace fibers from below by
choosing one diagonal entry and one invertible off-diagonal entry.
``determinant_residue_cauchy`` sums the finite residue-class bounds,
``determinant_radius_cancellation`` cancels the common radius factor, and
``critical_log_support`` applies ``critical_support_loss`` to the logarithmic
support budget under critical growth. Deriving the uniform fiber, sieve and
coset estimates for a Fuchsian representation remains a manuscript argument.

The two counts share a final deduction, ``arithmetic_of_single_specialization``.
The product route feeds its persistent height bound into this deduction via
``arithmetic_from_product_estimates``. On the determinant route,
``arithmetic_from_determinant_estimates`` takes a
moving estimate with error coefficients fixed for each recurrence index
and Roth tolerance. It also uses a single algebraic specialization. Marked
length domination applied to squares identifies the marked lengths.
Given a decomposition at that point into the real half-length and a finite
sum of other nonnegative contributions, Lean deduces that each of the
other terms is zero. Translating this vanishing into the arithmetic trace
conditions and applying Takeuchi are explicit input hypotheses. The
manuscript supplies the link from the finite counting results to a moving
estimate for each lattice.

The :doc:`MANUSCRIPT_MAP` gives the full interpretation table, including
the cited results behind assumptions that summarize several steps in the
manuscript. The :doc:`COEFFICIENT_AUDIT` tests how changing a quantifier or
a coefficient affects the conclusion.

Checks performed by the build
-----------------------------

The verification command compiles all project declarations, rejects
``axiom``, ``sorry``, ``admit``, and related proof placeholders in project
source, and
checks the dependencies printed by ``#print axioms``.  The accepted
dependencies are the standard Mathlib principles ``propext``,
``Quot.sound``, and ``Classical.choice``.  These mechanical checks supplement
the mathematical comparison with the manuscript; they do not replace it.

Scope
-----

The finite example proves that the signatures are consistent and that
the theorem is not a consequence of ``CriticalTraceGrowth`` in isolation.
It does not realize the signatures using an actual Fuchsian group.  That
interpretation is supplied by the focused manuscript: its lemmas and cited
theorems establish the assumptions for the surface under study.  Formalizing
all of those background theories was not the objective of this Lean project.
