# Proof-to-Lean map

The tables below follow the two congruence arguments to the shared height
bound and the deduction of arithmeticity. For each formal statement they
identify the corresponding step on paper and the mathematical inputs a
caller of the Lean theorem must supply.

Read the [manuscript PDF](https://sashakolpakov.github.io/arithmetic-trace-rigidity/compact-trace-rigidity.pdf)
or search its [TeX source](../manuscripts/compact-trace-rigidity.tex)
for the labels in the first column. The main Lean sources for the two counts
are [CongruenceWedge.lean](../formal/TraceSparsity/CongruenceWedge.lean)
and [DeterminantModulus.lean](../formal/TraceSparsity/DeterminantModulus.lean).
The common endpoint is in [SingleSpecialization.lean](../formal/TraceSparsity/SingleSpecialization.lean).
The [public entry point](../formal/TraceSparsity/Main.lean) lists the declarations
audited for their axiom dependencies.

```{include} ../formal/MANUSCRIPT_MAP.md
:start-line: 1
:relative-docs: TraceSparsity/
```
