site/:
	mkdir site

site/index.html: report/Reproducibility-Task-Group-Report.md site/
	cd report; pandoc --data-dir=.. --filter=pandoc-crossref -t html5 -s Reproducibility-Task-Group-Report.md -o ../$@

site/Reproducibility-Task-Group-Report.pdf: report/Reproducibility-Task-Group-Report.md site/ report/figures/
	cd report; pandoc --data-dir=.. --filter=pandoc-crossref --pdf-engine=lualatex -V pdfstandard=ua-2 -V papersize=a4 -M cref=True Reproducibility-Task-Group-Report.md -o ../$@

site/Reproducibility-Task-Group-Report.tex: report/Reproducibility-Task-Group-Report.md site/ report/figures/
	cd report; pandoc --data-dir=.. --filter=pandoc-crossref -t latex -s -V pdfstandard=ua-2 -V papersize=a4 Reproducibility-Task-Group-Report.md -o ../$@