## ----------------------------------------
MAKE2PNG = make2graph | grep -v Makefile | grep -v config.mk | grep -v commands.mk | dot -Tpng -o
FIGS = 02-makefile 02-makefile-challenge 04-dependencies 07-functions 09-conclusion-challenge-1
PNGS = $(patsubst %,episodes/fig/%.png,$(FIGS))

.PHONY: diagrams make-lesson.zip episodes/files/make-lesson.zip clean $(PNGS)

## diagrams        : rebuild diagrams of Makefiles.
diagrams: $(PNGS)

episodes/fig/02-makefile.png: build
	rm -f $</Makefile $</config.mk $</*.dat $</results.txt $</*.png
	cp episodes/files/code/02-makefile/* $<
	cd build && make -Bnd dats | $(MAKE2PNG) "$(CURDIR)/$@"

episodes/fig/02-makefile-challenge.png: build
	rm -f $</Makefile $</config.mk $</*.dat $</results.txt $</*.png
	cp episodes/files/code/02-makefile-challenge/* $<
	cd build && make dats && make -Bnd results.txt | $(MAKE2PNG) "$(CURDIR)/$@"

episodes/fig/04-dependencies.png: build
	rm -f $</Makefile $</config.mk $</*.dat $</results.txt $</*.png
	cp episodes/files/code/04-dependencies/* $<
	cd build && make dats && make -Bnd results.txt | $(MAKE2PNG) "$(CURDIR)/$@"

episodes/fig/07-functions.png: build
	rm -f $</Makefile $</config.mk $</*.dat $</results.txt $</*.png
	cp episodes/files/code/07-functions/* $<
	cd build && make dats && make -Bnd results.txt | $(MAKE2PNG) "$(CURDIR)/$@"

episodes/fig/09-conclusion-challenge-1.png: build
	rm -f $</Makefile $</config.mk $</*.dat $</results.txt $</*.png
	cp episodes/files/code/09-conclusion-challenge-1/* $<
	cd build && make -Bnd | $(MAKE2PNG) "$(CURDIR)/$@"

build:
	mkdir -p $@
	cp episodes/files/code/*.py $@
	cp -r episodes/data/books $@

## make-lesson.zip : rebuild episodes/files/make-lesson.zip archive for learners.
make-lesson.zip: episodes/files/make-lesson.zip

episodes/files/make-lesson.zip: episodes/files/code/countwords.py episodes/files/code/plotcounts.py episodes/files/code/testzipf.py $(wildcard episodes/data/books/*)
	rm -rf build-zip $@
	mkdir -p build-zip/make-lesson
	cp episodes/files/code/*.py build-zip/make-lesson/
	cp -r episodes/data/books build-zip/make-lesson/
	cd build-zip && python -m zipfile -c "$(CURDIR)/$@" make-lesson
	rm -rf build-zip

## clean           : remove temporary build directories.
clean:
	rm -rf build build-zip
