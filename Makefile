site/:
	mkdir site

site/index.html: report/Reproducibility-Task-Group-Report.md report/references.yaml site/
	cd report; pandoc --data-dir=.. -N -F pandoc-crossref -C --csl=apa.csl --bibliography=references.yaml -t html5 -s Reproducibility-Task-Group-Report.md -o ../$@

site/Reproducibility-Task-Group-Report.pdf: report/Reproducibility-Task-Group-Report.md report/references.yaml site/ report/figures/
	cd report; pandoc --data-dir=.. -N -F pandoc-crossref -C --csl=apa.csl --bibliography=references.yaml --pdf-engine=lualatex -V pdfstandard=ua-2 -V papersize=a4 -V links-as-notes -M cref=True Reproducibility-Task-Group-Report.md -o ../$@
