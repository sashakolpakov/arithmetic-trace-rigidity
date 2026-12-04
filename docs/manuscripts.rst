Manuscripts and further reading
===============================

Focused proof
-------------

Nikolay Bogachev and Alexander Kolpakov, **Trace growth and arithmeticity of compact hyperbolic surfaces**

* `Reading PDF <compact-trace-rigidity.pdf>`__
* :download:`TeX source <../manuscripts/compact-trace-rigidity.tex>`
* :doc:`MANUSCRIPT_MAP`
* :download:`Shared BibTeX database <../manuscripts/biblio.bib>`

This is the recommended starting point.  It contains the critical-growth
theorem, all proof-specific lemmas, exact statements of the principal
external inputs, the compact Schmutz and Sarnak deductions, and the orbifold
extension. The two counts in :doc:`recurrence_graph` use different ideals
from the same recurrence. Each leads to the same inequality for local
expansion. The paper records the authors' account of the earlier ideas and
the quantitative steps developed with Codex.

Algebraic-group companion
-------------------------

**Kummer Division, Polynomial Secants, and Trace Rigidity**

* `Reading PDF <trace-gap-companion.pdf>`__
* :download:`TeX source <../manuscripts/trace-gap-companion.tex>`

The companion develops the projective square-root map through Hilbert 90,
Kummer division, inner and outer forms, higher-rank phenomena, auxiliary
results, countermodels, and alternative approaches that are not used in the
focused proof. It is not a prerequisite
for the focused compact proof.

Positive trace gap
------------------

Nikolay Bogachev, **Proof of the Positive Trace Gap Conjecture**

* `Reading PDF <positive-trace-gap.pdf>`__
* :download:`TeX source <../manuscripts/positive-trace-gap.tex>`

This manuscript proves the positive trace-gap characterization using the
projective square-root construction and commensurator rigidity.

Repository records
------------------

The repository also contains:

* the `theorem-status ledger
  <https://github.com/sashakolpakov/arithmetic-trace-rigidity/blob/main/research/STATUS.md>`_;
* the `proof and source audit log
  <https://github.com/sashakolpakov/arithmetic-trace-rigidity/blob/main/audit/AUDIT_LOG.md>`_;
* the `provenance and influence ledger
  <https://github.com/sashakolpakov/arithmetic-trace-rigidity/blob/main/audit/PROVENANCE_INFLUENCE_LEDGER.md>`_;
* the :doc:`MANUSCRIPT_MAP`; and
* the `ranked future directions
  <https://github.com/sashakolpakov/arithmetic-trace-rigidity/blob/main/research/FUTURE_GOALS.md>`_.

Building this site
------------------

Install TeX Live and Latexmk to build the three reading PDFs. With Python
3.12 or later, the following commands build the manuscripts and the site
with Sphinx warnings treated as errors.

.. code-block:: console

   python3 -m pip install -r docs/requirements.txt
   make docs

The generated site is written to ``docs/_build/html``.  GitHub Actions
deploys the same strict build to GitHub Pages after every push to ``main``.
