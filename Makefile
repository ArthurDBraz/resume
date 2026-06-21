TYP=resume.typ
PDF=resume.pdf

all: $(PDF)

$(PDF): $(TYP)
	typst compile $(TYP)

clean:
	rm -f $(PDF)
