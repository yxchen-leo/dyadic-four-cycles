# Reproducing version 1.3.0

Use a clean checkout, Git and Python 3.10 or later with assertions enabled. The Python programs need only the standard library. Choose a short path on Windows and allow disk space for the Mathlib cache, the project build and two separate proof exports.

## Lean proofs

Install [elan](https://github.com/leanprover/elan) and the pinned Lean 4.35.0 toolchain. Keep the [manifest](../lean/lake-manifest.json) and its dependencies unchanged. Starting at the repository root, run

~~~sh
cd lean
lake exe cache get
lake build Challenge Solution Audit
cd ..
python -B scripts/check_lean.py
~~~

The last command rebuilds the 156 modules in temporary storage including the 119 under [upstream](../lean/upstream). It checks all 161 axiom reports against the allowed set of propext, Classical.choice and Quot.sound. It exports the question and proof separately, compares 49 declarations using Lake.Check and replays the exported solution using leanchecker. [CheckTypes.lean](../scripts/CheckTypes.lean) runs outside the proof project. See [the theorem map](theorem-map.md) for the scope.

Use `--mathlib PATH` to select an existing cached checkout at the pinned revision with its own dependency builds, and `--temp-dir PATH` to select the parent of the fresh build. Linux users with bubblewrap and working unprivileged namespaces can add `--lake-comparator` for the additional Lake comparison. The [workflow](../.github/workflows/verify.yml) checks namespace availability before selecting this option.

## Finite computations and paper

~~~sh
python -B scripts/verify_all.py --quick
python -B scripts/check_computations.py
python -B scripts/verify_all.py --paper-only --engine tectonic
~~~

The quick option checks the recorded files and [finite tests](../computations/README.md) and compares the regenerated supplementary archive with its SHA-256 in the manifest. The second command reruns just the finite tests. The third requires Tectonic and its bundle. It builds from source and from a clean extraction. Use `--engine xelatex` for XeLaTeX with amsart, TikZ and the [other packages](../paper/macros.tex). Different TeX installations can generate different PDF bytes. The [recorded file checksums](../verification/SHA256SUMS) apply to the accompanying files. Tectonic uses the default source timestamp 1798070400 for the 24 December revision.

With Poppler's pdftoppm and pdfinfo on the path, run `python -B scripts/check_pdf.py` for the page size and margin check. See [the recorded environment](../verification/manifest.json) and [reproduction logs](../verification/README.md).
