ifeq ($(OS),Windows_NT)
    SHELL=CMD.EXE
    SET=set
    NUL=nul
    CP=copy
    MV=move
else
    SET=export
    NUL=/dev/null
    CP=cp
    MV=mv
endif

DATDIR=$(CURDIR)/orig/index.d
MDDIR=$(CURDIR)/doc
HTMLDIR=$(CURDIR)/docs

doc:
	wifky2fs -menubar "[FrontPage](README.md) [Index](_IndexPage.md) [Recent](_RecentPage.md)" -utc -frontpage-to-readme $(DATDIR) $(MDDIR)
	joinarticles $(MDDIR)/(2*.md > $(MDDIR)/README.md
	indexpage -utc $(MDDIR) > $(MDDIR)/_IndexPage.md
	indexpage -utc -r $(MDDIR) > $(MDDIR)/_RecentPage.md

docs:
	for %%I in ($(MDDIR)\*.md) do minipage -css "./default.css" -readme-to-index -sidebar $(MDDIR)\Sidebar.md $(MDDIR)/Header.md "%%~I" > "$(HTMLDIR)\%%~nI.html"
	cd "$(HTMLDIR)" && move "README.html" "index.html"

files:
	for /D %%I in ($(MDDIR)\*.files) do xcopy "%%~I" "$(HTMLDIR)\%%~nI.files" /E /Y /Q

.PHONY: dist doc docs
.SUFFIXES: .md .html
