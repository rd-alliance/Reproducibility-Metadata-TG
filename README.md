# Reproducibility Metadata Task Group Report

*Report of the 2025/26 Reproducibility Metadata Task Group*

## Introduction

This repository hosts the report of the 2025/26 Reproducibility Metadata Task
Group, a collaboration between the Metadata Interest Group and Reproducibility
Interest Group within the Research Data Alliance.

Renderings of the report to PDF may be found on the [Releases] page (in the
Assets section of a given release).

[Releases]: https://github.com/rd-alliance/Reproducibility-Metadata-TG/releases

## Sources

The content of the report may be found in the [`report`](report/) directory:

- [`Reproducibility-Task-Group-Report.md`](report/Reproducibility-Task-Group-Report.md)
  contains the text of the report in [Pandoc]-flavored Markdown, with the
  extended syntax supported by [Pandoc-crossref].

- [`references.yaml`](report/references.yaml) contains a database of
  references in YAML format, following the item schema of [CSL-JSON].

- The [`figures`](report/figures/) directory contains the figures from the
  report, both in rendered form and as LaTeX source code
  ([`metadata_models.tex`](report/figures/metadata_models.tex)).

Two other files contain auxiliary content:

- [`analysis-of-org-md-practices.md`](report/analysis-of-org-md-practices.md)
  contains the original form of the table that appears in Appendix C of the
  report. The version in the report has been split into three and uses
  zero-width spaces to assist with line breaking; this version is a single table
  and does not include the zero-width spaces.

- [`additional-evaluations.md`](report/additional-evaluations.md) contains
  evaluations from the survey of schemas and standards for the *Verification of
  computational reproducibility* that were not included in the report as they
  fell somewhat out of scope.

The file in the [`csl`](csl/) directory is from the [CSL Citation Styles]
repository and is redistributed under the Creative Commons
Attribution-ShareAlike 3.0 License.

The files in the [`templates`](templates/) directory are modifications of
standard [Pandoc] templates (as of v3.14).

[Pandoc]: https://pandoc.org/
[Pandoc-crossref]: https://github.com/lierdakil/pandoc-crossref
[CSL-JSON]: https://citeproc-js.readthedocs.io/en/latest/csl-json/markup.html
[CSL Citation Styles]: https://github.com/citation-style-language/styles
