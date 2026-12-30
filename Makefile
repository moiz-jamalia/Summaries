FILES := $(filter-out template/%,$(wildcard */*.typ))
PDFS  := $(FILES:.typ=.pdf)

.PHONY: all
all: $(PDFS)

%.pdf: %.typ $(wildcard template/*.typ)
	typst compile --root . $< $@
