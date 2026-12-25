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
NEWDIR=$(CURDIR)/newdoc

doc:
	wifky2fs -replace-url replace.txt -nglist nglist.txt -menubar "[FrontPage](README.md) [Index](IndexPage.md) [Recent](RecentPage.md)" -utc -frontpage-to-readme $(DATDIR) $(MDDIR)
	joinarticles $(MDDIR)/(2*.md > $(MDDIR)/README.md
	indexpage -utc $(MDDIR) > $(MDDIR)/IndexPage.md
	indexpage -utc -r $(MDDIR) > $(MDDIR)/RecentPage.md

docs:
	for %%I in ($(MDDIR)\*.md) do minipage -title "MHI 5.0 - %%~nI" -css "./default.css" -readme-to-index -sidebar $(NEWDIR)\Sidebar.md $(MDDIR)/Header.md "%%~I" > "$(HTMLDIR)\%%~nI.html"
	cd "$(HTMLDIR)" && move "README.html" "index.html"

files:
	for /D %%I in ($(MDDIR)\*.files) do xcopy "%%~I" "$(HTMLDIR)\%%~nI.files" /E /Y /Q

monjoe:
	robocopy "$(CURDIR)\orig\monjoe" "$(HTMLDIR)\monjoe\." /E
	nkf32 -w --in-place "$(HTMLDIR)\monjoe\*.html"

.PHONY: dist doc docs
.SUFFIXES: .md .html
