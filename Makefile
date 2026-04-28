RSCRIPT = Rscript --vanilla -e

NOTEBOOKS_DIR = notebooks
HTML_DIR = html
FIGURES_DIR = figures
RDS_DIR = RDS

SOURCES = $(NOTEBOOKS_DIR)/00_data_overview.Rmd \
	$(NOTEBOOKS_DIR)/01_AMF.Rmd \
	$(NOTEBOOKS_DIR)/02_AMF_wild_vs_dom.Rmd \
	$(NOTEBOOKS_DIR)/03_Figure_1.Rmd \
	$(NOTEBOOKS_DIR)/04_Figure_2.Rmd

OUTPUTS = $(SOURCES:.Rmd=.html)

all: $(OUTPUTS)

.SUFFIXES: .Rmd .html
.Rmd.html:
	$(RSCRIPT) "rmarkdown::render('$<', output_dir='$(HTML_DIR)', quiet=TRUE)"

clean:
	rm -rf $(HTML_DIR)/*
	rm -f $(FIGURES_DIR)/*
	rm -f $(RDS_DIR)/*
