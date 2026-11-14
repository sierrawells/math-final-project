#
# Authors:     SW
# Maintainers: SW
# Copyright:   2026, Sierra Wells, MIT License
# ===============================================
# Task: clean
# Targets are listed from the last step to the first.
# Each target depends on its script (first, so $< runs it), the hand/ files
# it reads, and the input/ files it reads.

.PHONY: all \
	clean

all: output/1_clean_homicides.csv \
	output/2_clean_population.csv

clean:
	rm -rf output/*

output/2_clean_population.csv: src/2_clean_population.R \
	input/ITER_NALCSV20.csv
	Rscript --vanilla $<

output/1_clean_homicides.csv: src/1_clean_homicides.R \
	hand/years.yaml \
	hand/homicides_codes.yaml \
	hand/new_municipalities.yaml \
	input/defun20.dbf \
	input/defun21.dbf \
	input/DEFUN22.dbf \
	input/DEFUN23.dbf \
	input/DEFUN24.dbf
	Rscript --vanilla $<

# done.
