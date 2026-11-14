#
# Authors:     SW
# Maintainers: SW
# Copyright:   2026, Sierra Wells, MIT License
# ===============================================
# Task: write
# Targets are listed from the last step to the first.
# Each target depends on its script (first, so $< runs it) and the input/
# files it reads.

.PHONY: all \
	clean

all: output/1_final_report.pdf

clean:
	rm -rf output/*

# The report is knit in a temporary folder and only the PDF lands in output/
output/1_final_report.pdf: src/1_final_report.Rmd \
	input/1_clean_homicides.csv \
	input/2_clean_population.csv \
	input/00mun.shp
	Rscript --vanilla -e "rmarkdown::render('$<', output_dir = 'output', intermediates_dir = tempdir())"

# done.
