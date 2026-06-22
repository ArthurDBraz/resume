TYP=resume.typ
PDF=resume.pdf

all: $(PDF)

$(PDF): $(TYP)
	typst compile $(TYP) .build/$(PDF)

clean:
	rm -f ./build/$(PDF)
