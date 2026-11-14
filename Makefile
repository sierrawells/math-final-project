#
# Authors:     SW
# Maintainers: SW
# Copyright:   2026, Sierra Wells, MIT License
# ===============================================
# Runs every task in order. Each task target depends on the tasks upstream
# of it, then runs that task's own Makefile.

.PHONY: all \
	clean_output \
	clean \
	write

all: write

# Delete every generated file so the whole pipeline rebuilds from scratch
clean_output:
	-rm -rf clean/output/* write/output/*

write: clean
	cd $@ && make

clean:
	cd $@ && make

# done.
