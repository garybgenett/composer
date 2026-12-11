#!/usr/bin/make --makefile
################################################################################
# Composer CMS :: Primary Makefile
################################################################################
override VIM_OPTIONS := vim: filetype=make nowrap noexpandtab tabstop=8 list listchars=tab\:,.,trail\:=,extends\:>,precedes\:< foldenable foldmethod=marker foldlevel=0 foldtext=printf('%1s\ [%4s\ %5s-%5s]\ %-0.1s\ %s\ ',v\:foldlevel,(v\:foldend\ \-\ v\:foldstart\ \+\ 1),v\:foldstart,v\:foldend,v\:folddashes,substitute(getline(v\:foldstart),'\ \{\{\{\\d\\\+\ \\\|\\s\\\+','\ ','g'))
override VIM_FOLDING = $(subst -,$(if $(2),},{),---$(if $(1),$(1),1))
################################################################################
# {{{1 IMPORTANT NOTES
################################################################################
#
# This Makefile is the very heart of Composer CMS.  All the other files in the
# repository are sourced from it.  It is the only file needed to re-create the
# entire directory.  This one file *IS* Composer CMS.
#
# The author of Composer CMS uses the Vim editor, because it is the bestest text
# editor in the whole wide world.  You should consider using it, too.  ;^}
#
# If you are not, this file will likely appear as one big long stream of text,
# which is perfectly fine... I guess.  It has been structured and formatted in
# such a way as to to support this.
#
# However... if you are an awesome Vim user like me, it is highly recommended
# that you enable "modeline", which will use the optimized settings above.  The
# "folding" feature has been used extensively, which makes this monstrosity much
# easier to work with, and the folding headers have also been prettified in the
# "modeline" above.  Other touches, such as "nowrap" and "tabstop" will also
# preserve your sanity when wading into this behemoth.  The quickest way to
# purchase these options, and a whole lot more, is to run the following Vim
# commands (or, better yet, put them in your ".vimrc"):
#
#	:set nomodelinestrict
#	:set modeline
#	:set modelineexpr
#	:set modelines=5
#	:syntax on
#	:highlight comment guibg=black ctermbg=none guifg=darkgreen ctermfg=darkgreen
#	:highlight folded guibg=darkblue ctermbg=darkblue guifg=darkcyan ctermfg=darkcyan
#
# Whatever editor you are using... if you are not using a "tabstop" of "8", this
# file will absolutely make your eyes bleed.  You have been warned.  I'm
# honestly amazed you are reading it in the first place.  <^D
#
# With all sincerity, though, thank you for your interest in Composer CMS.  It
# has been a labor of love, and I believe it is an extraordinarily powerful
# toolkit for text-based command-line warriors like us.  I hope it serves you as
# well as it serves me.
#
# Happy Hacking!
#
################################################################################
# {{{1 RELEASE PROCESS
################################################################################
#
## {{{2 UPDATE
#
#	* Tooling Versions
#	* Pandoc Options
#		* `TYPE_TARGETS`
#		* `PANDOC_OPTIONS`
#		* `PANDOC_OPTIONS_ERROR`
#
## {{{2 VERIFY
#
### {{{3 CORE
#
#	* `env - USER="${USER}" HOME="${HOME}" PATH="${PATH}" make +setup-all`
#		* `rm ~/.vimrc; vi Makefile`
#	* `make MAKEJOBS="0" COMPOSER_DEBUGIT="1" +release-all`
#		* `make MAKEJOBS="0" COMPOSER_DEBUGIT="1" +release-+test`
#		* `make +update-list`
#	* `make COMPOSER_DEBUGIT="1" +test-dir`
#		* `make +test-dir`
#		* `make +test-list`
#		* `make +test-file`
#	* `make +test-COMPOSER_INCLUDE`
#		* title-prefix:	.variables	.options	|| .defaults
#		* css:		.variables	[css]		.defaults	.options
#	* `make +test-targets`
#		* README.html.0.0.html
#		* README.html.1.1.html
#		* README.html.x.x.html
#		* README.pdf.0.0.pdf
#		* README.pdf.2.2.pdf
#		* README.pdf.x.1.pdf
#		* README.pdf.x.x.pdf
#		* README.epub.0.0.epub
#		* README.epub.x.1.epub
#		* README.epub.x.2.epub
#		* README.epub.x.3.epub
#		* README.epub.x.x.epub
#		* README.revealjs.html.0.0.revealjs.html
#		* README.revealjs.html.1.1.revealjs.html
#		* README.revealjs.html.x.x.revealjs.html
#		* README.docx.0.0.docx
#		* README.docx.1.1.docx
#		* README.docx.x.x.docx
#	* `make headers-template`
#		* `make COMPOSER_DEBUGIT="1" headers-template`
#		* `make COMPOSER_DEBUGIT="1" c_type="[X]" headers-template-all`
#		* `make MAKEJOBS="[X]" headers-template-all`
#		* `make headers-template-all`
#		* `make template.md-file`
#	* `make COMPOSER_DEBUGIT="check config targets" +debug | less -rX`
#		* `rm Composer-*.+debug-*.txt`
#			* `make COMPOSER_DEBUGIT="help" +debug-file`
#			* `mv Composer-*.+debug-*.txt artifacts/`
#		* `make COMPOSER_DEBUGIT="1" targets`
#			* `make COMPOSER_DEBUGIT="1" c_site="1" c_base="README.site" targets`
#> update: $(HOME)
#	* `make +test-HOME`
#
### {{{3 SITE
#
#	* Browsers
#		* Desktop
#		* Mobile
#		* Text-based
#	* Pages
#		* README.site.html
#			* `make +setup-all`
#				* `make COMPOSER_DEBUGIT="1" +setup-all`
#		* _site/index.html
#			* `make MAKEJOBS="0" site-template`
#				* `make COMPOSER_DEBUGIT="1" site-template`
#			* `make site-template-+test`
#				* `make COMPOSER_DEBUGIT="1" site-template-+test`
#			* `make site-template-config`
#				* `make site-all`
#				* `make site-force`
#				* `make site-library`
#			* `while :; do \
#				make -C _site proc; \
#				make -C _site proc-site-all; \
#				make -C _site proc-site-all c_list=".targets"; \
#				make -C _site proc-site-all c_list="all all-all all-force"; \
#				sleep 2; \
#			done`
#	* Paths
#		* `override COMPOSER_EXPORT_DEFAULT := $(COMPOSER_ROOT)/../+$(COMPOSER_BASENAME)`
#		* `override PUBLISH_ROOT := $(CURDIR)/+$(PUBLISH)`
#		* `override PUBLISH_DIRS := [...] +$(CONFIGS)`
#
### {{{3 PERFORMANCE
#
#	* `time make COMPOSER_DEBUGIT="0" FAIL`
#		* `time make COMPOSER_DEBUGIT="0" FAIL 2>&1 | grep -E "^[+]"`
#		* Make sure '--trace' debug output is identical
#		* Minimize '$(shell)' and '/: override .* $(shell' calls
#		* With and without 'c_site' enabled
#	* `time make README.site.html`
#		* `time make README.html`
#		* `time make -C _site config`
#		* `time make -C _site/config config`
#		* `time make -C _site/config/_library-config config`
#	* `make +test-stress`
#		* `make MAKEJOBS="[X]" +test-stress`
#		* `make MAKEJOBS="[X]" COMPOSER_DEBUGIT="1" +test-stress`
#		* `while :; do make COMPOSER_DEBUGIT="1" +test-stress-done; sleep 10; done`
#		* Update results comments
#		* Review "Optimizing Performance" section
#	* `make +test-COMPOSER_MAXLIST`
#		* `make MAKEJOBS="[X]" +test-COMPOSER_MAXLIST`
#		* `make MAKEJOBS="[X]" COMPOSER_DEBUGIT="1" +test-COMPOSER_MAXLIST`
#		* `while :; do make COMPOSER_DEBUGIT="1" +test-COMPOSER_MAXLIST-done; sleep 10; done`
#		* Update numbers to maximum successful
#		* Review "Optimizing Performance" section
#
## {{{2 PREPARE
#
### {{{3 MAKEFILE
#
#	* Formatting
#		* `make +test-heredoc`
#	* Markers
#		* '#>[ ]'
#		* '#>[^ ]'
#
### {{{3 README
#
#	* `make COMPOSER_DEBUGIT="1" help-help | less -rX`
#		* `make COMPOSER_DEBUGIT="1" c_site= help-help | less -rX`
#			* `make COMPOSER_DEBUGIT="1" COMPOSER_DOCOLOR= help-help | less -rX`
#		* `override TMPL_INPUT := commonmark`
#			* $(PANDOC_EXTENSIONS_*)
#		* Spell check
#			* `make +test-heredoc`
#		* Output
#			* Fits in $(COLUMNS) characters
#			* Mouse select color handling
#			* Test all "Reference" links in browser
#	* `make README.html`
#		* Minimize: `<col style="width: *%" />`
#	* `make +setup-all`
#		* Review each, including CSS
#		* Create screenshot
#			* `make help-template`
#
## {{{2 PUBLISH
#
#	* Check: `git diff main Makefile`
#	* Update: COMPOSER_VERSION + COMPOSER_RELDATE + DATENOW
#	* Release: `rm-all; git checkout Makefile; make +release-all`
#	* Verify: `git diff main`
#	* Commit: `git commit`, `git tag`
#	* Branch: `git branch -D main`, `git checkout -B main`, `git checkout devel`
#
################################################################################
# {{{1 TODO
################################################################################
#
## {{{2 CODE
#
#	--resource-path = integrate with COMPOSER_ART, COMPOSER_INCLUDES_DIRS, etc...?
#	add aria information back in, because we are good people...
#		https://getbootstrap.com/docs/5.2/components/dropdowns/#accessibility
#		https://getbootstrap.com/docs/4.5/utilities/screen-readers
#	remove once fixed in upstream
#		$(strip $(if $(filter ...
#			$(strip $(if $(filter $(2),$(SPECIAL_VAL)),\
#			$(strip $(if $(filter $(RECURSIVE),$(PUBLISH)),\
#		FIREBASE_BIN
#		MDVIEWER_SASS_VER
#		PUBLISH_BOOTSTRAP_IGNORES
#		override $(notdir $(PUBLISH_PAGEDIR)).$(EXTN_LPDF) := \\
#		$(MKDIR) $(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR))/vendor
#		$(notdir $(FIREBASE_DIR))@$(FIREBASE_VER))
#	*_HACK
#
## {{{2 HTML
#
#	metadata / keywords
#
## {{{2 PDF / EPUB / DOCX
#
#	man pandoc = REPRODUCIBLE BUILDS = https://pandoc.org/MANUAL.html#reproducible-builds
#		Some of the document formats pandoc targets (such as EPUB, docx, and ODT) include build timestamps in the generated document.  That means that the files generated on successive builds will differ, even if the source does not.  To avoid this, set the SOURCE_DATE_EPOCH environment variable, and the timestamp will be taken from it instead of the current time.  SOURCE_DATE_EPOCH should contain an integer unix timestamp (specifying the number of second since midnight UTC January 1, 1970).
#		Some document formats also include a unique identifier.  For EPUB, this can be set explicitly by setting the identifier metadata field (see EPUB Metadata, above).
#
## {{{2 PDF
#
#	two different templates, with an option, for left/right versus left-only headers/footers
#		maybe also a customizable version, akin to the resume and agreement formats i use
#		these can live in an "artifacts/templates" directory, and can be "ln" as ".composer-pdf.header" or "file.pdf.header", as desired
#	https://github.com/alexeygumirov/pandoc-for-pdf-how-to
#		https://github.com/Wandmalfarbe/pandoc-latex-template
#		https://learnbyexample.github.io/customizing-pandoc
#			https://dev.to/learnbyexample/customizing-pandoc-to-generate-beautiful-pdfs-from-markdown-3lbj
#	http://distrib-coffee.ipsl.jussieu.fr/pub/mirrors/ctan/macros/latex/contrib/fancyhdr/fancyhdr.pdf
#		https://en.wikibooks.org/wiki/LaTeX/Page_Layout
#		\\usepackage{showframe}
#		--variable="documentclass=book" \
#		--variable="classoption=twosides" \
#		--variable="classoption=draft"
#
## {{{2 EPUB
#
#	--epub-metadata="[...]" --epub-cover-image="[...]" --epub-embed-font="[...]"
#
## {{{2 DOCX
#
#	pandoc --from docx --to markdown --extract-media=README.markdown.files --track-changes=all --output=README.markdown README.docx; vdiff README.md.txt README.markdown
#	--from "docx+styles"
#	--from "docx" --track-changes="all"
#	--from "docx|epub" --extract-media="[...]"
#
################################################################################
# }}}1
################################################################################
# {{{1 Composer Globals
################################################################################

########################################
## {{{2 Heart & Soul
########################################

override COMPOSER_BASENAME		:= Composer
override COMPOSER_TINYNAME		:= composer
override COMPOSER_VERSION		:= v4.beta
override COMPOSER_RELDATE		:= 2026-11-09

override COMPOSER_COMPOSER		:= Gary B. Genett
override COMPOSER_DOMAIN		:= garybgenett.net

override COMPOSER_HOMEPAGE		:= http://www.$(COMPOSER_DOMAIN)/projects/composer
override COMPOSER_REPOPAGE		:= https://github.com/garybgenett/composer
override COMPOSER_CONTACT		:= $(COMPOSER_TINYNAME)@$(COMPOSER_DOMAIN)

override COMPOSER_TECHNAME		:= $(COMPOSER_BASENAME) CMS
override COMPOSER_FULLNAME		:= $(COMPOSER_TECHNAME) $(COMPOSER_VERSION)
override COMPOSER_FILENAME		:= $(COMPOSER_BASENAME)-$(COMPOSER_VERSION)

override COMPOSER_HEADLINE		:= $(COMPOSER_TECHNAME): Content Make System
override COMPOSER_LICENSE_HEADLINE	:= $(COMPOSER_TECHNAME): License
override COMPOSER_LICENSE		:= License: GPL

#> update: COMPOSER_METADESC
override COMPOSER_METADESC		:= A powerful and feature-rich Markdown publisher and static website generator
#>override COMPOSER_CLOSING		:= Go Do A Thing
override COMPOSER_CLOSING		:= Go Make A Thing
override COMPOSER_TAGLINE		:= *Happy Making!*

override COPYRIGHT_FULL			:= Copyright (c) 2014, 2015, 2022, 2026, $(COMPOSER_COMPOSER)
override COPYRIGHT_SHORT		:= Copyright (c) 2026, $(COMPOSER_COMPOSER)
override CREATED_TAGLINE		:= Composed with $(COMPOSER_TECHNAME)

override COMPOSER_CMS			:= .$(COMPOSER_BASENAME)
override COMPOSER_TIMESTAMP		= [$(COMPOSER_FULLNAME) $(DIVIDE) $(call DATESTAMP,$(DATENOW))]

override COMPOSER_SETTINGS		:= .$(COMPOSER_TINYNAME).mk
override COMPOSER_YML			:= .$(COMPOSER_TINYNAME).yml
override COMPOSER_LOGFILE_DEFAULT	:= .$(COMPOSER_TINYNAME).log
override COMPOSER_FILEEXT_DEFAULT	:= .md
override COMPOSER_FILEEXT_SPECIAL	:= $(COMPOSER_FILEEXT_DEFAULT).cms

########################################
## {{{2 Locations
########################################

override MAKEFILE_LIST			:= $(abspath $(MAKEFILE_LIST))
override COMPOSER			:= $(lastword $(MAKEFILE_LIST))
override COMPOSER_SELF			:= $(firstword $(MAKEFILE_LIST))

override COMPOSER_DIR			:= $(abspath $(dir $(COMPOSER)))
override COMPOSER_ROOT			:= $(abspath $(dir $(lastword $(filter-out $(COMPOSER),$(MAKEFILE_LIST)))))
ifeq ($(COMPOSER_ROOT),)
override COMPOSER_ROOT			:= $(CURDIR)
endif
override COMPOSER_CURDIR		:=

override COMPOSER_TMP			:= $(CURDIR)/.$(COMPOSER_TINYNAME).tmp
override COMPOSER_TMP_FILE		= $(if $(1),$(notdir $(COMPOSER_TMP)),$(COMPOSER_TMP))/$(notdir $(if $(2),$(2),$(c_base).$(EXTN_OUTPUT))).$(call DATESTRING,$(DATENOW_REAL))

#> update: includes duplicates
override _				:= +

override COMPOSER_EXPORT_DEFAULT	:= $(COMPOSER_ROOT)/$(_)$(COMPOSER_BASENAME)
override COMPOSER_EXPORT		:= $(COMPOSER_EXPORT_DEFAULT)

override COMPOSER_LIBRARY_ROOT		:=
override COMPOSER_LIBRARY		:=

override COMPOSER_SRC			:= $(COMPOSER_DIR)/.sources
override COMPOSER_ART			:= $(COMPOSER_DIR)/_artifacts
override COMPOSER_BIN			:= $(COMPOSER_DIR)/_bin

#> update: includes duplicates
override TYPE_HTML			:= html
override PUBLISH			:= site

override COMPOSER_CUSTOM		:= $(COMPOSER_ART)/$(COMPOSER_TINYNAME)/$(COMPOSER_TINYNAME)
override CUSTOM_PUBLISH_SH		:= $(COMPOSER_CUSTOM).$(PUBLISH).sh
override CUSTOM_PUBLISH_CSS		:= $(COMPOSER_CUSTOM).$(PUBLISH).css
override CUSTOM_PUBLISH_CSS_OVERLAY	= $(COMPOSER_CUSTOM).$(PUBLISH).overlay.$(1).css
override CUSTOM_HTML_CSS		:= $(COMPOSER_CUSTOM).html.css
override CUSTOM_LPDF_LATEX		:= $(COMPOSER_CUSTOM).pdf.latex
override CUSTOM_PRES_CSS		:= $(COMPOSER_CUSTOM).revealjs.css

#> update: includes duplicates
override .				:= .

override COMPOSER_CSS_PUBLISH		:= $(.)$(notdir $(COMPOSER_CUSTOM))-$(PUBLISH).css
override COMPOSER_CSS			:= $(.)$(notdir $(COMPOSER_CUSTOM))-$(TYPE_HTML).css

override COMPOSER_IMAGES		:= $(COMPOSER_ART)/images
override COMPOSER_LOGO			:= $(COMPOSER_IMAGES)/logo.img
override COMPOSER_ICON			:= $(COMPOSER_IMAGES)/icon.img

override COMPOSER_DAT			:= $(COMPOSER_ART)/pandoc

override BOOTSTRAP_DEF_JS		:= $(COMPOSER_ART)/bootstrap/bootstrap-default.js
override BOOTSTRAP_DEF_CSS		:= $(COMPOSER_ART)/bootstrap/bootstrap-default.css
override BOOTSTRAP_ART_JS		:= $(COMPOSER_ART)/bootstrap/bootstrap.js
override BOOTSTRAP_ART_CSS		:= $(COMPOSER_ART)/bootstrap/bootstrap.css

#> update: OUTPUT_FILENAME
#> update: $(TESTING_DIR).*$(COMPOSER_ROOT)
override OUTPUT_FILENAME		= $(COMPOSER_FILENAME).$(1)-$(call DATESTRING,$(DATENOW_REAL)).$(EXTN_TEXT)
override TESTING_DIR			:= $(COMPOSER_DIR)/.$(COMPOSER_FILENAME)

########################################
## {{{2 Values
########################################

override COMPOSER_RELEASE		:=
ifeq ($(COMPOSER_DIR),$(CURDIR))
override COMPOSER_RELEASE		:= 1
endif

#> update: includes duplicates
override HELPOUT			:= help
override EXAMPLE			:= template
override PUBLISH			:= site

export COMPOSER_RELEASE_EXAMPLE		?=
ifneq ($(or \
	$(filter \
		$(HELPOUT)% \
		$(PUBLISH)-$(EXAMPLE)% \
		,\
		$(MAKECMDGOALS) \
	) ,\
	$(COMPOSER_RELEASE_EXAMPLE) ,\
),)
export COMPOSER_RELEASE_EXAMPLE		:= 1
endif

#> update: TYPE_TARGETS
override TYPE_DEFAULT			:= html
override EXTN_DEFAULT			:= $(TYPE_DEFAULT)

override OUT_README			:= README
override OUT_LICENSE			:= LICENSE
override OUT_MANUAL			:= $(COMPOSER_FILENAME).Manual

override SPECIAL_VAL			:= 0
override CSS_ALT			:= css_alt

override COLUMNS			:= 80
override EOL				:= lf

override HEAD_MAIN			:= 1
override DEPTH_DEFAULT			:= 2
override DEPTH_MAX			:= 6

########################################
## {{{2 Tokens
########################################

override MENU_SELF			:= _

#> update: includes duplicates
override .				:= .
override _				:= +
override >				:= /
override !				:= =
override /				= $(patsubst $(.)%,$(if $(2),[$(.)])%,$(patsubst $(_)%,$(if $(2),[$(_)])%,$(1)))

override MARKER				:= >>
override DIVIDE				:= ::
override EXPAND				:= ...
override TOKEN				:= ~---~
override COMMA				:= ,
override NULL				:=

override define NEWLINE =
$(NULL)
$(NULL)
endef

#> update: del(.*)
override KEY_UPDATED			:= $(.)updated
override KEY_META			:= $(.)metadata
override KEY_FILE			:= $(.)file
override KEY_FILE_BASE			:= $(.)base
override KEY_FILE_EXT			:= $(.)extension
override KEY_FILE_LIST			:= $(.)list
override KEY_DATE			:= $(.)date
override KEY_DATE_PARSE			:= $(.)input
override KEY_DATE_LIBRARY		:= $(.)index
override KEY_NULL			:= null
override KEY_FALSE			:= false
override KEY_TRUE			:= true

override HTML_SPACE			:= &nbsp;
override HTML_BREAK			:= <p></p>
#>override HTML_HIDE			:= &\#x0000;
#>override HTML_HIDE			:= &\#xfeff;
#>override HTML_HIDE			:= <wbr>
#>override HTML_HIDE			:= <br hidden />
override HTML_HIDE			:= <span hidden>$(EXPAND)</span>

########################################
## {{{2 Macros
########################################

override COMPOSER_REGEX_OVERRIDE	= override[[:space:]]+($(if $(1),$(1),[^[:space:]]+))[[:space:]]+[$(if $(2),?,:)][=]
override COMPOSER_REGEX_DEFINE		= override[[:space:]]+(define[[:space:]]+)?($(if $(1),$(1),[^[:space:]]+))[[:space:]]+[=]

override COMPOSER_FIND			= $(firstword $(wildcard $(abspath $(addsuffix /$(2),$(1)))))

override READ_ALIASES = \
	$(if $(COMPOSER_DEBUGIT_ALL),\
		$(info #> ALIAS			[$(1)|$($(1))|$(origin $(1))]) \
		$(info #> ALIAS			[$(2)|$($(2))|$(origin $(2))]) \
	) \
	$(if $(filter undefined,$(origin $(2))),\
		$(if $(filter-out undefined,$(origin $(1))),$(eval override $(2) := $($(1)))) \
	) \
	$(eval override undefine $(1))

################################################################################
# {{{1 Include Files
################################################################################

########################################
## {{{2 Duplicates
########################################

#> update: includes duplicates
#> update: READ_ALIASES

$(call READ_ALIASES,V,COMPOSER_DEBUGIT)
override COMPOSER_DEBUGIT_ALL		:=
ifeq ($(COMPOSER_DEBUGIT),$(SPECIAL_VAL))
override COMPOSER_DEBUGIT_ALL		:= $(COMPOSER_DEBUGIT)
endif

override PATH_LIST			:= $(subst :, ,$(PATH))
export override SHELL			:= $(call COMPOSER_FIND,$(PATH_LIST),bash) $(if $(COMPOSER_DEBUGIT_ALL),-x)

override SED				:= $(call COMPOSER_FIND,$(PATH_LIST),sed) -r --follow-symlinks

########################################
## {{{2 Source Files
########################################

#> update: COMPOSER_INCLUDE[^S]

override SOURCE_INCLUDES = \
	$(if $(wildcard $(1)/$(COMPOSER_SETTINGS)),\
	$(if $(COMPOSER_DEBUGIT_ALL),$(info #> SOURCE			[$(1)/$(COMPOSER_SETTINGS)])) \
	$(foreach FILE,\
		$(shell \
			$(SED) -n "/^$(call COMPOSER_REGEX_OVERRIDE,COMPOSER_INCLUDE).*$$/p" $(1)/$(COMPOSER_SETTINGS) \
			| $(SED) -e "s|[[:space:]]+|$(TOKEN)|g" -e "s|$$| |g" \
		),\
		$(if $(COMPOSER_DEBUGIT_ALL),$(info #> OVERRIDE			[$(subst $(TOKEN), ,$(FILE))])) \
		$(eval $(subst $(TOKEN), ,$(FILE))) \
	))

#> update: $(HOME)
$(call SOURCE_INCLUDES,$(HOME))
$(call SOURCE_INCLUDES,$(COMPOSER_DIR))
ifeq ($(COMPOSER_RELEASE),)
$(call SOURCE_INCLUDES,$(CURDIR))
endif

$(if $(COMPOSER_DEBUGIT_ALL),$(info #> COMPOSER_INCLUDE		[$(COMPOSER_INCLUDE)]))

########################################
## {{{2 Directory Tree
########################################

#> update: COMPOSER_INCLUDE[^S]

override COMPOSER_INCLUDES_DIRS		:=
$(foreach FILE,$(abspath $(dir $(MAKEFILE_LIST))),\
	$(eval override COMPOSER_INCLUDES_DIRS := $(FILE) $(COMPOSER_INCLUDES_DIRS)) \
)
ifneq ($(lastword $(COMPOSER_INCLUDES_DIRS)),$(CURDIR))
override COMPOSER_INCLUDES_DIRS		:= $(COMPOSER_INCLUDES_DIRS) $(CURDIR)
endif

ifneq ($(origin COMPOSER_INCLUDE),undefined)
ifneq ($(wildcard $(COMPOSER_INCLUDE)),)
override COMPOSER_INCLUDES_DIRS		:= $(abspath $(wildcard $(COMPOSER_INCLUDE)))
else ifeq ($(COMPOSER_INCLUDE),)
ifneq ($(firstword $(COMPOSER_INCLUDES_DIRS)),$(lastword $(COMPOSER_INCLUDES_DIRS)))
override COMPOSER_INCLUDES_DIRS		:= $(firstword $(COMPOSER_INCLUDES_DIRS)) $(lastword $(COMPOSER_INCLUDES_DIRS))
endif
endif
endif

#> update: $(HOME)
ifneq ($(and \
	$(if $(COMPOSER_RELEASE),,1) ,\
	$(filter-out \
		$(abspath $(dir $(realpath $(MAKEFILE_LIST)))) \
		$(realpath $(COMPOSER_ROOT)) \
		,\
		$(realpath $(HOME)) \
	) ,\
	$(wildcard $(HOME)/$(COMPOSER_SETTINGS)) \
),)
override COMPOSER_INCLUDES_DIRS		:= $(HOME) $(COMPOSER_INCLUDES_DIRS)
endif

override COMPOSER_INCLUDES_DIRS		:= $(strip $(COMPOSER_INCLUDES_DIRS))

$(if $(COMPOSER_DEBUGIT_ALL),$(info #> MAKEFILE_LIST		[$(MAKEFILE_LIST)]))
$(if $(COMPOSER_DEBUGIT_ALL),$(info #> COMPOSER_INCLUDES_DIRS	[$(COMPOSER_INCLUDES_DIRS)]))

########################################
## {{{2 Configuration Files
########################################

override COMPOSER_INCLUDES		:=
$(foreach FILE,$(addsuffix /$(COMPOSER_SETTINGS),$(COMPOSER_INCLUDES_DIRS)),\
	$(if $(COMPOSER_DEBUGIT_ALL),$(info #> WILDCARD			[$(FILE)])) \
	$(if $(wildcard $(FILE)),\
		$(if $(COMPOSER_DEBUGIT_ALL),$(info #> INCLUDE			[$(FILE)])) \
		$(eval override MAKEFILE_LIST := $(filter-out $(FILE),$(MAKEFILE_LIST))) \
		$(eval override COMPOSER_INCLUDES := $(COMPOSER_INCLUDES) $(FILE)) \
		$(eval override COMPOSER_CURDIR := $(filter $(CURDIR),$(abspath $(dir $(FILE))))) \
		$(eval include $(FILE)) \
	) \
)
$(if $(COMPOSER_DEBUGIT_ALL),$(info #> COMPOSER_INCLUDES		[$(COMPOSER_INCLUDES)]))

#> update: WILDCARD_YML
override COMPOSER_YML_LIST		:=
$(foreach FILE,$(addsuffix /$(COMPOSER_YML),$(COMPOSER_INCLUDES_DIRS)),\
	$(if $(COMPOSER_DEBUGIT_ALL),$(info #> WILDCARD_YML			[$(FILE)])) \
	$(if $(wildcard $(FILE)),\
		$(if $(COMPOSER_DEBUGIT_ALL),$(info #> INCLUDE_YML			[$(FILE)])) \
		$(eval override COMPOSER_YML_LIST := $(COMPOSER_YML_LIST) $(FILE)) \
	) \
)
$(if $(COMPOSER_DEBUGIT_ALL),$(info #> COMPOSER_YML_LIST		[$(COMPOSER_YML_LIST)]))

################################################################################
# {{{1 Make Settings
################################################################################

.POSIX:
.SUFFIXES:

########################################
## {{{2 Flags
########################################

#>override MAKEFILE			:= $(notdir $(firstword $(MAKEFILE_LIST)))
override MAKEFILE			:= Makefile
override MAKEFLAGS_ENV			= --no-builtin-rules --no-builtin-variables $(if $(1),--print-directory,--no-print-directory)

override MAKEFLAGS_NOFAIL		:= --keep-going
override MAKEFLAGS_DOFAIL		:= --stop
override MAKEFLAGS_END			:= $(if $(filter k%,$(MAKEFLAGS)),$(MAKEFLAGS_NOFAIL),$(MAKEFLAGS_DOFAIL))

#> update: includes duplicates
override TARGETS			:= targets
override PHANTOM			:= $(.)$(TARGETS)

ifneq ($(or \
	$(filter $(COMPOSER_DEBUGIT),$(PHANTOM)) ,\
	$(COMPOSER_DEBUGIT_ALL) ,\
),)
#>override MAKEFLAGS			:= $(call MAKEFLAGS_ENV,1) --debug=verbose --trace
override MAKEFLAGS			:= $(call MAKEFLAGS_ENV,1) --debug=verbose
else
#>override MAKEFLAGS			:= $(call MAKEFLAGS_ENV) --debug=none --silent
override MAKEFLAGS			:= $(call MAKEFLAGS_ENV) --debug=none
endif

export override MAKEFLAGS		:= $(MAKEFLAGS) $(MAKEFLAGS_END)

########################################
## {{{2 Jobs
########################################

override MAKEJOBS_DEFAULT		:= 4
override MAKEJOBS_SINGLE		:= 1

#> update: READ_ALIASES
$(call READ_ALIASES,J,MAKEJOBS)
override MAKEJOBS			?= $(MAKEJOBS_DEFAULT)
ifeq ($(MAKEJOBS),)
override MAKEJOBS			:= $(MAKEJOBS_SINGLE)
endif

ifeq ($(MAKEJOBS),1)
.NOTPARALLEL:
endif

override MAKEJOBS_OPTS			:=
ifeq ($(MAKEJOBS),1)
override MAKEJOBS_OPTS			:= --jobs=$(MAKEJOBS) --output-sync=none
else
#>override MAKEJOBS_OPTS		:= --jobs=$(MAKEJOBS) --output-sync=line
override MAKEJOBS_OPTS			:= --jobs=$(MAKEJOBS) --output-sync=none
endif
ifeq ($(MAKEJOBS),$(SPECIAL_VAL))
override MAKEJOBS_OPTS			:= $(subst --jobs=$(MAKEJOBS),--jobs,$(MAKEJOBS_OPTS))
endif

export override MAKEFLAGS		:= $(MAKEFLAGS) $(MAKEJOBS_OPTS)

########################################
## {{{2 System
########################################

#> update: includes duplicates
override UNAME				:= $(call COMPOSER_FIND,$(PATH_LIST),uname) --all

override OS_UNAME			:= $(shell $(UNAME))
override OS_TYPE			:=
ifneq ($(filter Linux,$(OS_UNAME)),)
override OS_TYPE			:= Linux
else ifneq ($(filter Windows,$(OS_UNAME)),)
override OS_TYPE			:= Windows
else ifneq ($(filter Darwin,$(OS_UNAME)),)
override OS_TYPE			:= Darwin
endif

################################################################################
# {{{1 Composer Options
################################################################################

#> update: includes duplicates
#> update: COMPOSER_OPTIONS

########################################
## {{{2 Export
########################################

ifneq ($(origin C_EXPORT_DESTDIR),override)
override C_EXPORT_DESTDIR		:=
else
override COMPOSER_EXPORT		:= $(C_EXPORT_DESTDIR)
endif

ifneq ($(origin C_EXPORT_GITREPO),override)
override C_EXPORT_GITREPO		:=
endif
ifneq ($(origin C_EXPORT_GITBNCH),override)
override C_EXPORT_GITBNCH		:=
endif

ifneq ($(origin C_EXPORT_FIRACCT),override)
override C_EXPORT_FIRACCT		:=
endif
ifneq ($(origin C_EXPORT_FIRPROJ),override)
override C_EXPORT_FIRPROJ		:=
endif

########################################
## {{{2 Control
########################################

#> update: READ_ALIASES
$(call READ_ALIASES,V,COMPOSER_DEBUGIT)
$(call READ_ALIASES,C,COMPOSER_DOCOLOR)
$(call READ_ALIASES,F,COMPOSER_FAILIFW)
$(call READ_ALIASES,K,COMPOSER_KEEPING)

#> update: COMPOSER_INCLUDE[^S]
override COMPOSER_DEBUGIT		?=
override COMPOSER_DOCOLOR		?= 1
override COMPOSER_FAILIFW		?= 1
override COMPOSER_INCLUDE		?= 1
override COMPOSER_DEPENDS		?=
override COMPOSER_MAXLIST		?= 100
override COMPOSER_KEEPING		?= 100
override COMPOSER_LOGFILE		?= $(COMPOSER_LOGFILE_DEFAULT)
override COMPOSER_FILEEXT		?= $(COMPOSER_FILEEXT_DEFAULT)

override COMPOSER_DEBUGIT_ALL		:=
ifeq ($(COMPOSER_DEBUGIT),$(SPECIAL_VAL))
override COMPOSER_DEBUGIT_ALL		:= $(COMPOSER_DEBUGIT)
endif

#>ifeq ($(COMPOSER_FILEEXT),)
#>override COMPOSER_FILEEXT		:= $(COMPOSER_FILEEXT_DEFAULT)
#>else
override COMPOSER_FILEEXT		:= $(notdir $(COMPOSER_FILEEXT))
#>endif

#> update: COMPOSER_MAXLIST
#> update: COMPOSER_TARGETS.*=
#> update: COMPOSER_SUBDIRS.*=

override COMPOSER_TARGETS_ORIGIN	:= $(origin COMPOSER_TARGETS)
override COMPOSER_SUBDIRS_ORIGIN	:= $(origin COMPOSER_SUBDIRS)
override COMPOSER_EXPORTS_ORIGIN	:= $(origin COMPOSER_EXPORTS)
override COMPOSER_IGNORES_ORIGIN	:= $(origin COMPOSER_IGNORES)
override COMPOSER_TARGETS		?=
override COMPOSER_SUBDIRS		?=
override COMPOSER_EXPORTS		?=
override COMPOSER_IGNORES		?=

########################################
## {{{2 Formatting
########################################

#> update: READ_ALIASES
$(call READ_ALIASES,s,c_site)
$(call READ_ALIASES,t,c_type)
$(call READ_ALIASES,b,c_base)
$(call READ_ALIASES,l,c_list)

#>override c_base			?= $(OUT_README)
#>override c_list			?= $(c_base)$(COMPOSER_FILEEXT)

override c_site				?=
override c_lang				?= en-US
override c_logo				?= $(COMPOSER_LOGO)
override c_icon				?= $(COMPOSER_ICON)
override c_css				?=
override c_type				?= $(TYPE_DEFAULT)
override c_base				?=
override c_list				?=
override c_toc				?=
override c_level			?= $(DEPTH_DEFAULT)
override c_margin			?= 0.8in
override c_margin_top			?=
override c_margin_bottom		?=
override c_margin_left			?=
override c_margin_right			?=
override c_options			?=

########################################
## {{{2 Publish
########################################

#> update: $(PUBLISH).*$(MAKECMDGOALS)

#> update: includes duplicates
override TYPE_HTML			:= html
override PUBLISH			:= site
override DOITALL			:= all
override DOFORCE			:= force

override PUBLISH_MAKECMDGOALS := \
	$(PUBLISH) \
	$(PUBLISH)-$(DOITALL) \
	$(PUBLISH)-$(DOFORCE) \

override PUBLISH_MAKECMDGOAL		:=
ifneq ($(filter $(PUBLISH_MAKECMDGOALS),$(MAKECMDGOALS)),)
override PUBLISH_MAKECMDGOAL		:= 1
endif

#> magic token!
ifneq ($(filter $(PUBLISH)%,$(MAKECMDGOALS)),)
export override c_site			:= 1
export override c_type			:= $(TYPE_HTML)
endif

#> magic token!
ifneq ($(c_site),)
ifeq ($(COMPOSER_FILEEXT),)
override COMPOSER_FILEEXT		:= $(COMPOSER_FILEEXT_DEFAULT)
endif
endif

########################################
### {{{3 Values
########################################

override PUBLISH_KEEPING		:= 256

override PUBLISH_TAGSMAIN		:= Main

override PUBLISH_FILE_HEADER		:= _header$(COMPOSER_FILEEXT_SPECIAL)
override PUBLISH_FILE_FOOTER		:= _footer$(COMPOSER_FILEEXT_SPECIAL)
override PUBLISH_FILE_APPEND		:= _append$(COMPOSER_FILEEXT_SPECIAL)

#> update: PUBLISH_DATES_FORMAT_INTERNAL = DATESTAMP
override PUBLISH_DATES_FORMAT_INTERNAL	:= 2006-01-02T15:04:05-07:00
#>override PUBLISH_DATES_FORMAT_DEFAULT	:= 2006-01-02 03:04 PM MST
override PUBLISH_DATES_FORMAT_DEFAULT	:= 2006-01-02 15:04 -07:00
override PUBLISH_DATES_FORMAT_PANDOC	:= 2006-01-02
override PUBLISH_DATES_TIMEZONE_FORMAT	:= [-]07[:]00
override PUBLISH_DATES_TIMEZONE_DEFAULT	:= [+]00[:]00

########################################
### {{{3 Configuration
########################################

override PUBLISH_COMPOSER		:= 1
override PUBLISH_COMPOSER_ALT		:= $(PUBLISH_COMPOSER)
override PUBLISH_COMPOSER_MOD		:= $(KEY_NULL)

override PUBLISH_CSS_OVERLAY		:= dark
override PUBLISH_CSS_OVERLAY_ALT	:= $(KEY_NULL)
override PUBLISH_CSS_OVERLAY_MOD	:= $(PUBLISH_CSS_OVERLAY_ALT)
override PUBLISH_COPY_PROTECT		:= $(KEY_NULL)
override PUBLISH_COPY_PROTECT_ALT	:= 1
override PUBLISH_COPY_PROTECT_MOD	:= $(PUBLISH_COPY_PROTECT_ALT)
override PUBLISH_HEADER			= $(KEY_NULL)
override PUBLISH_HEADER_ALT		= $(PUBLISH_CMD_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_HEADER)
override PUBLISH_HEADER_MOD		= $(PUBLISH_HEADER_ALT) $(PUBLISH_HEADER_ALT)
override PUBLISH_FOOTER			= $(KEY_NULL)
override PUBLISH_FOOTER_ALT		= $(PUBLISH_CMD_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_FOOTER)
override PUBLISH_FOOTER_MOD		= $(PUBLISH_FOOTER_ALT) $(PUBLISH_FOOTER_ALT)

override PUBLISH_COLS_BREAK		:= lg
override PUBLISH_COLS_BREAK_ALT		:= md
override PUBLISH_COLS_BREAK_MOD		:= $(PUBLISH_COLS_BREAK_ALT)
override PUBLISH_COLS_SCROLL		:= 1
override PUBLISH_COLS_SCROLL_ALT	:= $(KEY_NULL)
override PUBLISH_COLS_SCROLL_MOD	:= $(SPECIAL_VAL)
override PUBLISH_COLS_ORDER		:= 1 2 3
override PUBLISH_COLS_ORDER_ALT		:= 1 3 2
override PUBLISH_COLS_ORDER_MOD		:= $(PUBLISH_COLS_ORDER_ALT)
override PUBLISH_COLS_REORDER		:= 1 3 2
override PUBLISH_COLS_REORDER_ALT	:= 2 3 1
override PUBLISH_COLS_REORDER_MOD	:= $(SPECIAL_VAL) 3 1
override PUBLISH_COLS_SIZE		:= 3 7 2
override PUBLISH_COLS_SIZE_ALT		:= 12 9 3
override PUBLISH_COLS_SIZE_MOD		:= $(PUBLISH_COLS_SIZE_ALT)
override PUBLISH_COLS_RESIZE		:= 6 12 6
override PUBLISH_COLS_RESIZE_ALT	:= 12 12 $(SPECIAL_VAL)
override PUBLISH_COLS_RESIZE_MOD	:= 12 12 12

#> update: PUBLISH_DATES_PARSE [4] = PUBLISH_PAGES_DATE_FORMAT
override PUBLISH_DATES_PARSE := \
	$(subst $(NULL) ,$(TOKEN),$(PUBLISH_DATES_FORMAT_INTERNAL)) \
	$(subst $(NULL) ,$(TOKEN),$(PUBLISH_DATES_FORMAT_DEFAULT)) \
	$(subst $(NULL) ,$(TOKEN),$(PUBLISH_DATES_FORMAT_PANDOC)) \
	$(subst $(NULL) ,$(TOKEN),January 2, 2006) \
	$(subst $(NULL) ,$(TOKEN),January 2, 2006 3:04 PM MST -07:00) \

override PUBLISH_DATES_PARSE_ALT	:= $(PUBLISH_DATES_PARSE)
override PUBLISH_DATES_PARSE_MOD	:= $(PUBLISH_DATES_PARSE)
override PUBLISH_DATES_DISPLAY		:= 2006-01-02
override PUBLISH_DATES_DISPLAY_ALT	:= $(PUBLISH_DATES_FORMAT_DEFAULT)
override PUBLISH_DATES_DISPLAY_MOD	:= $(PUBLISH_DATES_DISPLAY_ALT)
override PUBLISH_DATES_LIBRARY		:= 2006
override PUBLISH_DATES_LIBRARY_ALT	:= 2006-01
override PUBLISH_DATES_LIBRARY_MOD	:= $(PUBLISH_DATES_LIBRARY_ALT)
override PUBLISH_DATES_TIMEZONE		:= -08:00
override PUBLISH_DATES_TIMEZONE_ALT	:= -07:00
override PUBLISH_DATES_TIMEZONE_MOD	:= $(KEY_NULL)

########################################
### {{{3 Helpers
########################################

#> update: title / date / metalist:*

override PUBLISH_METATITL		:= title
override PUBLISH_METADESC		:= description
override PUBLISH_METADATE		:= date
override PUBLISH_METAAUTH		:= author
override PUBLISH_METATAGS		:= tags

override PUBLISH_METAINFO_DISPLAY	:= <$(PUBLISH_METADATE)> $(DIVIDE) <$(PUBLISH_METATITL)><|> -- <$(PUBLISH_METAAUTH)|; >
override PUBLISH_METAINFO_DISPLAY_ALT	:= <$(PUBLISH_METATITL)>$(HTML_SPACE)$(HTML_SPACE)*(<$(PUBLISH_METADATE)>)*<|><br />*-- <$(PUBLISH_METAAUTH)| -- >*<br />*. <$(PUBLISH_METATAGS)| . >*
override PUBLISH_METAINFO_DISPLAY_MOD	:= <$(PUBLISH_METATITL)>$(HTML_SPACE)$(HTML_SPACE)*(<$(PUBLISH_METADATE)>)*<|><br />*-- <$(PUBLISH_METAAUTH)>*<br />*. <$(PUBLISH_METATAGS)><br /><$(PUBLISH_METADESC)>*
override PUBLISH_METAINFO_EMPTY		:= *(no metadata)*
override PUBLISH_METAINFO_EMPTY_ALT	:= *(none)*
override PUBLISH_METAINFO_EMPTY_MOD	:= $(KEY_NULL)

override PUBLISH_METATITL_TITLE		:= Title: <name>
override PUBLISH_METATITL_TITLE_ALT	:= Article: <name>
override PUBLISH_METATITL_TITLE_MOD	:= $(KEY_NULL)
override PUBLISH_METATITL_DISPLAY	:= Title: <|><|>
override PUBLISH_METATITL_DISPLAY_ALT	:= <ul><li><|></li><li><|></li></ul>
override PUBLISH_METATITL_DISPLAY_MOD	:= $(KEY_NULL)
override PUBLISH_METATITL_EMPTY		:= *(no $(PUBLISH_METATITL))*
override PUBLISH_METATITL_EMPTY_ALT	:= *(none)*
override PUBLISH_METATITL_EMPTY_MOD	:= $(KEY_NULL)
override PUBLISH_METADESC_TITLE		:= Description: <name>
override PUBLISH_METADESC_TITLE_ALT	:= Summary: <name>
override PUBLISH_METADESC_TITLE_MOD	:= $(KEY_NULL)
override PUBLISH_METADESC_DISPLAY	:= Description: <|><|>
override PUBLISH_METADESC_DISPLAY_ALT	:= <ul><li><|></li><li><|></li></ul>
override PUBLISH_METADESC_DISPLAY_MOD	:= $(KEY_NULL)
override PUBLISH_METADESC_EMPTY		:= *(no $(PUBLISH_METADESC))*
override PUBLISH_METADESC_EMPTY_ALT	:= *(none)*
override PUBLISH_METADESC_EMPTY_MOD	:= $(KEY_NULL)
override PUBLISH_METADATE_TITLE		:= Year: <name>
override PUBLISH_METADATE_TITLE_ALT	:= Date: <name>
override PUBLISH_METADATE_TITLE_MOD	:= $(KEY_NULL)
override PUBLISH_METADATE_DISPLAY	:= Date: <|>, <|>
override PUBLISH_METADATE_DISPLAY_ALT	:= <ul><li><|></li><li><|></li></ul>
override PUBLISH_METADATE_DISPLAY_MOD	:= $(KEY_NULL)
override PUBLISH_METADATE_EMPTY		:= *(no $(PUBLISH_METADATE))*
override PUBLISH_METADATE_EMPTY_ALT	:= *(none)*
override PUBLISH_METADATE_EMPTY_MOD	:= $(KEY_NULL)
override PUBLISH_METAAUTH_TITLE		:= Author: <name>
override PUBLISH_METAAUTH_TITLE_ALT	:= Creator: <name>
override PUBLISH_METAAUTH_TITLE_MOD	:= $(KEY_NULL)
override PUBLISH_METAAUTH_DISPLAY	:= Authors: <|>, <|>
override PUBLISH_METAAUTH_DISPLAY_ALT	:= <ul><li><|></li><li><|></li></ul>
override PUBLISH_METAAUTH_DISPLAY_MOD	:= $(KEY_NULL)
override PUBLISH_METAAUTH_EMPTY		:= *(no $(PUBLISH_METAAUTH))*
override PUBLISH_METAAUTH_EMPTY_ALT	:= *(none)*
override PUBLISH_METAAUTH_EMPTY_MOD	:= $(KEY_NULL)
override PUBLISH_METATAGS_TITLE		:= Tag: <name>
override PUBLISH_METATAGS_TITLE_ALT	:= Mark: <name>
override PUBLISH_METATAGS_TITLE_MOD	:= $(KEY_NULL)
override PUBLISH_METATAGS_DISPLAY	:= Tags: <|>, <|>
override PUBLISH_METATAGS_DISPLAY_ALT	:= <ul><li><|></li><li><|></li></ul>
override PUBLISH_METATAGS_DISPLAY_MOD	:= $(KEY_NULL)
override PUBLISH_METATAGS_EMPTY		:= *(no $(PUBLISH_METATAGS))*
override PUBLISH_METATAGS_EMPTY_ALT	:= *(none)*
override PUBLISH_METATAGS_EMPTY_MOD	:= $(KEY_NULL)

#>override PUBLISH_CONTENTS		:=

#> talk: 183 / read: 234
override PUBLISH_READTIME_DISPLAY	:= *Reading time: <word> words, <time> minutes*
override PUBLISH_READTIME_DISPLAY_ALT	:= *Words: <word> / Minutes: <time>*
override PUBLISH_READTIME_DISPLAY_MOD	:= $(PUBLISH_READTIME_DISPLAY_ALT)
override PUBLISH_READTIME_WPM		:= 220
override PUBLISH_READTIME_WPM_ALT	:= 200
override PUBLISH_READTIME_WPM_MOD	:= $(PUBLISH_READTIME_WPM_ALT)

override PUBLISH_REDIRECT_TITLE		:= Moved To: <link>
override PUBLISH_REDIRECT_TITLE_ALT	:= Redirecting: <link>
override PUBLISH_REDIRECT_TITLE_MOD	:= $(KEY_NULL)
override PUBLISH_REDIRECT_DISPLAY	:= **This link has been permanently moved to: <link>**
override PUBLISH_REDIRECT_DISPLAY_ALT	:= **Redirecting: <link>**
override PUBLISH_REDIRECT_DISPLAY_MOD	:= $(KEY_NULL)
override PUBLISH_REDIRECT_EXCLUDE	= $(KEY_NULL)
override PUBLISH_REDIRECT_EXCLUDE_ALT	= $(PUBLISH_REDIRECT_FILE).*
override PUBLISH_REDIRECT_EXCLUDE_MOD	= $(PUBLISH_REDIRECT_EXCLUDE_ALT) $(PUBLISH_REDIRECT_FILE)$(_)$(call /,$(TESTING)).*
override PUBLISH_REDIRECT_TIME		:= 5
override PUBLISH_REDIRECT_TIME_ALT	:= $(SPECIAL_VAL)
override PUBLISH_REDIRECT_TIME_MOD	:= $(KEY_NULL)

########################################
### {{{3 Library
########################################

override LIBRARY_FOLDER			:= $(KEY_NULL)
override LIBRARY_FOLDER_ALT		:= _library
override LIBRARY_FOLDER_MOD		:= $(LIBRARY_FOLDER_ALT)
override LIBRARY_AUTO_UPDATE		:= $(KEY_NULL)
override LIBRARY_AUTO_UPDATE_ALT	:= 1
override LIBRARY_AUTO_UPDATE_MOD	:= $(LIBRARY_AUTO_UPDATE_ALT)

override LIBRARY_APPEND			= $(KEY_NULL)
override LIBRARY_APPEND_ALT		= $(PUBLISH_CMD_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)
#>override LIBRARY_APPEND_MOD		= $(LIBRARY_APPEND_ALT) $(LIBRARY_APPEND_ALT)
override LIBRARY_APPEND_MOD		= $(PUBLISH_HEADER_ALT) $(LIBRARY_APPEND_ALT)

override LIBRARY_DIGEST_TITLE		:= Latest Updates
override LIBRARY_DIGEST_TITLE_ALT	:= Digest
override LIBRARY_DIGEST_TITLE_MOD	:= $(KEY_NULL)
override LIBRARY_DIGEST_CONTINUE	:= *[$(EXPAND)]*
override LIBRARY_DIGEST_CONTINUE_ALT	:= *(continued)*<br />
override LIBRARY_DIGEST_CONTINUE_MOD	:= $(LIBRARY_DIGEST_CONTINUE_ALT)
override LIBRARY_DIGEST_PERMALINK	:= *(link to full page)*
#>override LIBRARY_DIGEST_PERMALINK_ALT	:= *(permalink)*
override LIBRARY_DIGEST_PERMALINK_ALT	:= $(KEY_NULL)
override LIBRARY_DIGEST_PERMALINK_MOD	:= $(KEY_NULL)
override LIBRARY_DIGEST_CHARS		:= 1024
override LIBRARY_DIGEST_CHARS_ALT	:= 2048
override LIBRARY_DIGEST_CHARS_MOD	:= 54321
override LIBRARY_DIGEST_COUNT		:= 10
override LIBRARY_DIGEST_COUNT_ALT	:= 20
override LIBRARY_DIGEST_COUNT_MOD	:= $(LIBRARY_DIGEST_COUNT_ALT)
override LIBRARY_DIGEST_EXPANDED	:= $(SPECIAL_VAL)
override LIBRARY_DIGEST_EXPANDED_ALT	:= $(KEY_NULL)
override LIBRARY_DIGEST_EXPANDED_MOD	:= 2
override LIBRARY_DIGEST_SPACER		:= 1
override LIBRARY_DIGEST_SPACER_ALT	:= $(KEY_NULL)
override LIBRARY_DIGEST_SPACER_MOD	:= $(LIBRARY_DIGEST_SPACER_ALT)

override LIBRARY_LISTS_EXPANDED		:= $(SPECIAL_VAL)
override LIBRARY_LISTS_EXPANDED_ALT	:= $(KEY_NULL)
override LIBRARY_LISTS_EXPANDED_MOD	:= 2
override LIBRARY_LISTS_SPACER		:= 1
override LIBRARY_LISTS_SPACER_ALT	:= $(KEY_NULL)
override LIBRARY_LISTS_SPACER_MOD	:= $(LIBRARY_LISTS_SPACER_ALT)

override LIBRARY_SITEMAP_TITLE		:= Site Map
override LIBRARY_SITEMAP_TITLE_ALT	:= Directory
override LIBRARY_SITEMAP_TITLE_MOD	:= $(KEY_NULL)
override LIBRARY_SITEMAP_EXCLUDE	= $(KEY_NULL)
override LIBRARY_SITEMAP_EXCLUDE_ALT	= $(PUBLISH_SITEMAP_FILE).*
override LIBRARY_SITEMAP_EXCLUDE_MOD	= $(LIBRARY_SITEMAP_EXCLUDE_ALT) $(PUBLISH_SITEMAP_FILE)$(_)$(call /,$(TESTING)).*
override LIBRARY_SITEMAP_EXPANDED	:= $(SPECIAL_VAL)
override LIBRARY_SITEMAP_EXPANDED_ALT	:= $(KEY_NULL)
override LIBRARY_SITEMAP_EXPANDED_MOD	:= 2
override LIBRARY_SITEMAP_SPACER		:= 1
override LIBRARY_SITEMAP_SPACER_ALT	:= $(KEY_NULL)
override LIBRARY_SITEMAP_SPACER_MOD	:= $(LIBRARY_SITEMAP_SPACER_ALT)

########################################
### {{{3 Display
########################################

override DISPLAY_SHOW_DEFAULT		:= 3

override DISPLAY_BANNER_AUTO		:= $(KEY_NULL)
override DISPLAY_BANNER_AUTO_MOD	:= 1
override DISPLAY_BANNER_TIME		:= $(KEY_NULL)
override DISPLAY_BANNER_TIME_MOD	:= 3

override DISPLAY_SHELF_AUTO		:= $(KEY_NULL)
override DISPLAY_SHELF_AUTO_MOD		:= 1
override DISPLAY_SHELF_TIME		:= $(KEY_NULL)
override DISPLAY_SHELF_TIME_MOD		:= 3
override DISPLAY_SHELF_SHOW		:= $(KEY_NULL)
override DISPLAY_SHELF_SHOW_MOD		:= 5
override DISPLAY_SHELF_SIZE		:= $(KEY_NULL)
override DISPLAY_SHELF_SIZE_MOD		:= 1024px

################################################################################
# }}}1
################################################################################
# {{{1 Tooling Versions
################################################################################

override REPOSITORIES_LIST		:=

override OS_VAR_LIST			:= LNX WIN MAC
override OS_VAR_LNX			:= linux
override OS_VAR_WIN			:= windows
override OS_VAR_MAC			:= macos

########################################
## {{{2 Pandoc
########################################

override REPOSITORIES_LIST		+= PANDOC
override PANDOC_NAME			:= Pandoc
override PANDOC_HOME			:= https://pandoc.org

override PANDOC_VER_COMPOSER		:= 3.8.3
ifneq ($(origin PANDOC_VER),override)
override PANDOC_VER			:= $(PANDOC_VER_COMPOSER)
endif
ifneq ($(origin PANDOC_CMT),override)
override PANDOC_CMT			:= $(PANDOC_VER)
endif
override PANDOC_LIC			:= GPL
override PANDOC_SRC			:= https://github.com/jgm/pandoc.git
override PANDOC_DIR			:= $(COMPOSER_DIR)/pandoc

override PANDOC_BIN_NAME		:= pandoc
override PANDOC_URL			:= https://github.com/jgm/pandoc/releases/download/$(PANDOC_VER)
override PANDOC_LNX_SRC			:= $(PANDOC_BIN_NAME)-$(PANDOC_VER)-linux-amd64.tar.gz
override PANDOC_WIN_SRC			:= $(PANDOC_BIN_NAME)-$(PANDOC_VER)-windows-x86_64.zip
override PANDOC_MAC_SRC			:= $(PANDOC_BIN_NAME)-$(PANDOC_VER)-arm64-macOS.zip
override PANDOC_LNX_DST			:= $(patsubst %.tar.gz,%,$(PANDOC_LNX_SRC))-$(PANDOC_VER)/$(PANDOC_BIN_NAME)-$(PANDOC_VER)/bin/$(PANDOC_BIN_NAME)
override PANDOC_WIN_DST			:= $(patsubst %.zip,%,$(PANDOC_WIN_SRC))-$(PANDOC_VER)/$(PANDOC_BIN_NAME)-$(PANDOC_VER)/$(PANDOC_BIN_NAME).exe
override PANDOC_MAC_DST			:= $(patsubst %.zip,%,$(PANDOC_MAC_SRC))-$(PANDOC_VER)/$(PANDOC_BIN_NAME)-$(PANDOC_VER)-arm64/bin/$(PANDOC_BIN_NAME)
override PANDOC_LNX_BIN			:= $(notdir $(PANDOC_DIR))-$(PANDOC_VER)-$(OS_VAR_LNX)
override PANDOC_WIN_BIN			:= $(notdir $(PANDOC_DIR))-$(PANDOC_VER)-$(OS_VAR_WIN).exe
override PANDOC_MAC_BIN			:= $(notdir $(PANDOC_DIR))-$(PANDOC_VER)-$(OS_VAR_MAC).bin
override PANDOC_LNX_ZIP			:=
override PANDOC_WIN_ZIP			:= 1
override PANDOC_MAC_ZIP			:= 1
ifeq ($(OS_TYPE),Linux)
override PANDOC_BIN			:= $(PANDOC_DIR)/$(PANDOC_LNX_BIN)
else ifeq ($(OS_TYPE),Windows)
override PANDOC_BIN			:= $(PANDOC_DIR)/$(PANDOC_WIN_BIN)
else ifeq ($(OS_TYPE),Darwin)
override PANDOC_BIN			:= $(PANDOC_DIR)/$(PANDOC_MAC_BIN)
endif

override PANDOC_DIR_TESTING		:= test
override PANDOC_EXTENSIONS		:= --list-extensions
override PANDOC_OUTPUT_FORMATS		:= --list-output-formats

override PDF_LATEX_NAME			:= TeX Live
override PDF_LATEX_HOME			:= https://tug.org/texlive
override PDF_LATEX_VER_COMPOSER		:= 2024 3.141592653-2.6-1.40.26
override PDF_LATEX_BIN_NAME		:= pdflatex

########################################
## {{{2 YQ
########################################

override REPOSITORIES_LIST		+= YQ
override YQ_NAME			:= YQ
override YQ_HOME			:= https://mikefarah.gitbook.io/yq

override YQ_VER_COMPOSER		:= 4.52.2
ifneq ($(origin YQ_VER),override)
override YQ_VER				:= $(YQ_VER_COMPOSER)
endif
ifneq ($(origin YQ_CMT),override)
override YQ_CMT				:= v$(YQ_VER)
endif
override YQ_LIC				:= MIT
override YQ_SRC				:= https://github.com/mikefarah/yq.git
override YQ_DIR				:= $(COMPOSER_DIR)/yq

override YQ_BIN_NAME			:= yq
override YQ_URL				:= https://github.com/mikefarah/yq/releases/download/v$(YQ_VER)
override YQ_LNX_SRC			:= $(YQ_BIN_NAME)_linux_amd64.tar.gz
override YQ_WIN_SRC			:= $(YQ_BIN_NAME)_windows_amd64.zip
override YQ_MAC_SRC			:= $(YQ_BIN_NAME)_darwin_amd64.tar.gz
override YQ_LNX_DST			:= $(patsubst %.tar.gz,%,$(YQ_LNX_SRC))-$(YQ_VER)/$(patsubst %.tar.gz,%,$(YQ_LNX_SRC))
override YQ_WIN_DST			:= $(patsubst %.zip,%,$(YQ_WIN_SRC))-$(YQ_VER)/$(patsubst %.zip,%,$(YQ_WIN_SRC)).exe
override YQ_MAC_DST			:= $(patsubst %.tar.gz,%,$(YQ_MAC_SRC))-$(YQ_VER)/$(patsubst %.tar.gz,%,$(YQ_MAC_SRC))
override YQ_LNX_BIN			:= $(notdir $(YQ_DIR))-$(YQ_VER)-$(OS_VAR_LNX)
override YQ_WIN_BIN			:= $(notdir $(YQ_DIR))-$(YQ_VER)-$(OS_VAR_WIN).exe
override YQ_MAC_BIN			:= $(notdir $(YQ_DIR))-$(YQ_VER)-$(OS_VAR_MAC).bin
override YQ_LNX_ZIP			:=
override YQ_WIN_ZIP			:= 1
override YQ_MAC_ZIP			:=
override YQ_BIN				:=
ifeq ($(OS_TYPE),Linux)
override YQ_BIN				:= $(YQ_DIR)/$(YQ_LNX_BIN)
else ifeq ($(OS_TYPE),Windows)
override YQ_BIN				:= $(YQ_DIR)/$(YQ_WIN_BIN)
else ifeq ($(OS_TYPE),Darwin)
override YQ_BIN				:= $(YQ_DIR)/$(YQ_MAC_BIN)
endif

########################################
## {{{2 Bootstrap
########################################

override REPOSITORIES_LIST		+= BOOTSTRAP
override BOOTSTRAP_NAME			:= Bootstrap
override BOOTSTRAP_HOME			:= https://getbootstrap.com

ifneq ($(origin BOOTSTRAP_CMT),override)
override BOOTSTRAP_CMT			:= v5.3.8
endif
override BOOTSTRAP_LIC			:= MIT
override BOOTSTRAP_SRC			:= https://github.com/twbs/bootstrap.git
override BOOTSTRAP_DIR			:= $(COMPOSER_DIR)/bootstrap

#> update: BOOTSTRAP_MODULES
override BOOTSTRAP_DIR_JS		:= $(BOOTSTRAP_DIR)/dist/js/bootstrap.bundle.js
override BOOTSTRAP_DIR_CSS		:= $(BOOTSTRAP_DIR)/dist/css/bootstrap.css
override BOOTSTRAP_MODULES		= $(call FIND_TIME,$(BOOTSTRAP_DIR),2,*/node_modules) | $(SED) "s|^$(BOOTSTRAP_DIR)[/](.+)[/]node_modules$$|\1|g"

########################################
## {{{2 Bootlint
########################################

override REPOSITORIES_LIST		+= BOOTLINT
override BOOTLINT_NAME			:= Bootlint
override BOOTLINT_HOME			:= https://github.com/twbs/bootlint

ifneq ($(origin BOOTLINT_CMT),override)
override BOOTLINT_CMT			:= v1.1.0
endif
override BOOTLINT_LIC			:= MIT
override BOOTLINT_SRC			:= https://github.com/twbs/bootlint.git
override BOOTLINT_DIR			:= $(COMPOSER_DIR)/bootlint

########################################
## {{{2 Bootswatch
########################################

override REPOSITORIES_LIST		+= BOOTSWATCH
override BOOTSWATCH_NAME		:= Bootswatch
override BOOTSWATCH_HOME		:= https://bootswatch.com

ifneq ($(origin BOOTSWATCH_CMT),override)
override BOOTSWATCH_CMT			:= v5.3.8
endif
override BOOTSWATCH_LIC			:= MIT
override BOOTSWATCH_SRC			:= https://github.com/thomaspark/bootswatch.git
override BOOTSWATCH_DIR			:= $(COMPOSER_DIR)/bootswatch

########################################
## {{{2 Font Awesome
########################################

override REPOSITORIES_LIST		+= FONTAWES
override FONTAWES_NAME			:= Font Awesome
override FONTAWES_HOME			:= https://fontawesome.com

ifneq ($(origin FONTAWES_CMT),override)
override FONTAWES_CMT			:= 7.1.0
endif
override FONTAWES_LIC			:= MIT / CC-BY
override FONTAWES_SRC			:= https://github.com/FortAwesome/Font-Awesome.git
override FONTAWES_DIR			:= $(COMPOSER_DIR)/font-awesome

########################################
## {{{2 Water.css
########################################

override REPOSITORIES_LIST		+= WATERCSS
override WATERCSS_NAME			:= Water.css
override WATERCSS_HOME			:= https://watercss.kognise.dev

ifneq ($(origin WATERCSS_CMT),override)
#>override WATERCSS_CMT			:= 2.1.1
#>override WATERCSS_CMT			:= d950cbc9f8607521587fae1aa523f85e25f8396f
override WATERCSS_CMT			:= d950cbc9f8607521587f
endif
override WATERCSS_LIC			:= MIT
override WATERCSS_SRC			:= https://github.com/kognise/water.css.git
override WATERCSS_DIR			:= $(COMPOSER_DIR)/water.css

########################################
## {{{2 Markdown Viewer
########################################

override REPOSITORIES_LIST		+= MDVIEWER
override MDVIEWER_NAME			:= Markdown Viewer
override MDVIEWER_HOME			:= https://github.com/simov/markdown-viewer

ifneq ($(origin MDVIEWER_CMT),override)
override MDVIEWER_CMT			:= 5.3
endif
override MDVIEWER_LIC			:= MIT
override MDVIEWER_SRC			:= https://github.com/simov/markdown-viewer.git
override MDVIEWER_DIR			:= $(COMPOSER_DIR)/markdown-viewer

#> update: MDVIEWER_MODULES
override MDVIEWER_MODULES		= $(call FIND_TIME,$(MDVIEWER_DIR),3,build/*/node_modules) | $(SED) "s|^$(MDVIEWER_DIR)[/]build[/](.+)[/]node_modules$$|\1|g"
override MDVIEWER_MODULES_BLD		= $(SED) -n "s|^[[:space:]]*sh[ ]([^/]+)[/]build.sh$$|\1|gp" $(MDVIEWER_DIR)/build/package.sh
override MDVIEWER_MANIFEST		:= manifest.firefox.json

override MDVIEWER_SASS_VER		:= ^1.97.3
override MDVIEWER_SASS_VER_HACK = \
	$(SED) -i \
		"s|^(.+[\"])(node-)?(sass[\"].+[\"]).+([\"].*)$$|\1\3$(MDVIEWER_SASS_VER)\4|g"

########################################
## {{{2 Markdown Viewer (Themes)
########################################

override REPOSITORIES_LIST		+= MDTHEMES
override MDTHEMES_NAME			:= Markdown Themes
override MDTHEMES_HOME			:= https://github.com/simov/markdown-themes

ifneq ($(origin MDTHEMES_CMT),override)
#>override MDTHEMES_CMT			:= 6b3643d0f703727d847207c1ddfdde700216cc11
override MDTHEMES_CMT			:= 6b3643d0f703727d8472
endif
override MDTHEMES_LIC			:= None
override MDTHEMES_SRC			:= https://github.com/simov/markdown-themes.git
override MDTHEMES_DIR			:= $(COMPOSER_DIR)/markdown-themes

########################################
## {{{2 Reveal.js
########################################

override REPOSITORIES_LIST		+= REVEALJS
override REVEALJS_NAME			:= Reveal.js
override REVEALJS_HOME			:= https://revealjs.com

ifneq ($(origin REVEALJS_CMT),override)
override REVEALJS_CMT			:= 5.2.1
endif
override REVEALJS_LIC			:= MIT
override REVEALJS_SRC			:= https://github.com/hakimel/reveal.js.git
override REVEALJS_DIR			:= $(COMPOSER_DIR)/reveal.js

########################################
## {{{2 Google Firebase
########################################

override REPOSITORIES_LIST		+= FIREBASE
override FIREBASE_NAME			:= Google Firebase
override FIREBASE_HOME			:= https://firebase.google.com

override FIREBASE_VER_COMPOSER		:= 15.5.1
ifneq ($(origin FIREBASE_VER),override)
override FIREBASE_VER			:= $(FIREBASE_VER_COMPOSER)
endif
ifneq ($(origin FIREBASE_CMT),override)
override FIREBASE_CMT			:= v$(FIREBASE_VER)
endif
override FIREBASE_LIC			:= MIT
override FIREBASE_SRC			:= https://github.com/firebase/firebase-tools.git
override FIREBASE_DIR			:= $(COMPOSER_DIR)/firebase-tools

override FIREBASE_BIN_NAME		:= firebase
override FIREBASE_URL			:= https://github.com/firebase/firebase-tools/releases/download/v$(FIREBASE_VER)
override FIREBASE_LNX_SRC		:= $(FIREBASE_BIN_NAME)-tools-linux
override FIREBASE_WIN_SRC		:= $(FIREBASE_BIN_NAME)-tools-win.exe
override FIREBASE_MAC_SRC		:= $(FIREBASE_BIN_NAME)-tools-macos
override FIREBASE_LNX_DST		:= $(patsubst %,%,$(FIREBASE_LNX_SRC))-$(FIREBASE_VER)/$(FIREBASE_LNX_SRC)
override FIREBASE_WIN_DST		:= $(patsubst %.exe,%,$(FIREBASE_WIN_SRC))-$(FIREBASE_VER)/$(FIREBASE_WIN_SRC)
override FIREBASE_MAC_DST		:= $(patsubst %,%,$(FIREBASE_MAC_SRC))-$(FIREBASE_VER)/$(FIREBASE_MAC_SRC)
override FIREBASE_LNX_BIN		:= $(notdir $(FIREBASE_DIR))-$(FIREBASE_VER)-$(OS_VAR_LNX)
override FIREBASE_WIN_BIN		:= $(notdir $(FIREBASE_DIR))-$(FIREBASE_VER)-$(OS_VAR_WIN).exe
override FIREBASE_MAC_BIN		:= $(notdir $(FIREBASE_DIR))-$(FIREBASE_VER)-$(OS_VAR_MAC).bin
override FIREBASE_LNX_ZIP		:= $(SPECIAL_VAL)
override FIREBASE_WIN_ZIP		:= $(SPECIAL_VAL)
override FIREBASE_MAC_ZIP		:= $(SPECIAL_VAL)
ifeq ($(OS_TYPE),Linux)
override FIREBASE_BIN			:= $(FIREBASE_DIR)/$(FIREBASE_LNX_BIN)
else ifeq ($(OS_TYPE),Windows)
override FIREBASE_BIN			:= $(FIREBASE_DIR)/$(FIREBASE_WIN_BIN)
else ifeq ($(OS_TYPE),Darwin)
override FIREBASE_BIN			:= $(FIREBASE_DIR)/$(FIREBASE_MAC_BIN)
endif
override FIREBASE_BIN_BLD		:= $(FIREBASE_DIR)/node_modules/.bin/$(FIREBASE_BIN_NAME)

########################################
## {{{2 External Tools
########################################

override BASH_VER			:= 5.3.15
override COREUTILS_VER			:= 9.11
override FINDUTILS_VER			:= 4.11.0
override SED_VER			:= 4.10
override UTIL_LINUX_VER			:= 2.42.2

override MAKE_VER			:= 4.4.1
#>override PANDOC_VER			:= $(PANDOC_VER_COMPOSER)
#>override YQ_VER			:= $(YQ_VER_COMPOSER)
#>override PDF_LATEX_VER		:= $(PDF_LATEX_VER_COMPOSER)

override DIFFUTILS_VER			:= 3.12
override GIT_VER			:= 2.55.0
override PROCPS_VER			:= 4.0.6
override RSYNC_VER			:= 3.4.4

override WGET_VER			:= 1.25.0
override TAR_VER			:= 1.35
override GZIP_VER			:= 1.14
override 7Z_VER				:= 26.02
override NPM_VER			:= 11.16.0
override CURL_VER			:= 8.21.0

#>override FIREBASE_VER			:= $(FIREBASE_VER_COMPOSER)

################################################################################
# {{{1 Tooling Options
################################################################################

#> update: includes duplicates

override PATH_LIST			:= $(subst :, ,$(PATH))

export override SHELL			:= $(call COMPOSER_FIND,$(PATH_LIST),bash) $(if $(COMPOSER_DEBUGIT_ALL),-x)
export override LC_ALL			:=
export override LC_COLLATE		:= C

########################################
## {{{2 Paths & Arguments
########################################

#> validate: sed -nr "s|^override[[:space:]]+([^[:space:]]+).+[(]PATH_LIST[)].+$|\1|gp" Makefile | while read -r FILE; do echo "--- ${FILE} ---"; grep -E "[(]${FILE}[)]" Makefile; done

override BASH				:= $(call COMPOSER_FIND,$(PATH_LIST),bash)
override FIND				:= $(call COMPOSER_FIND,$(PATH_LIST),find)
override FIND_TIME			= $(FIND) $(1) -mindepth $(if $(2),$(2),1) -maxdepth $(if $(2),$(2),1) $(if $(3),-path "$(1)/$(3)") -printf "%T@$(TOKEN)%p\n" | $(SORT_NUM) --reverse | $(SED) "s|^(.+)$(TOKEN)(.+)$$|\2|g"
override SED				:= $(call COMPOSER_FIND,$(PATH_LIST),sed) -r --follow-symlinks

override BASE64				:= $(call COMPOSER_FIND,$(PATH_LIST),base64) --wrap=0 --decode
override CAT				:= $(call COMPOSER_FIND,$(PATH_LIST),cat)
override CHMOD				:= $(call COMPOSER_FIND,$(PATH_LIST),chmod) -v 755
override CP				:= $(call COMPOSER_FIND,$(PATH_LIST),cp) -afv --dereference
override DATE				:= $(call COMPOSER_FIND,$(PATH_LIST),date)
override ECHO				:= $(call COMPOSER_FIND,$(PATH_LIST),echo) -en
override ENV				:= $(call COMPOSER_FIND,$(PATH_LIST),env) - USER="$(USER)" HOME="$(COMPOSER_ROOT)" PATH="$(PATH)"
override EXPR				:= $(call COMPOSER_FIND,$(PATH_LIST),expr)
override HEAD				:= $(call COMPOSER_FIND,$(PATH_LIST),head)
override LN				:= $(call COMPOSER_FIND,$(PATH_LIST),ln) -fsv --relative
override LS				:= $(call COMPOSER_FIND,$(PATH_LIST),ls) $(if $(COMPOSER_DOCOLOR),--color="always",--color="none") --time-style="long-iso" -asF -l
override MKDIR				:= $(call COMPOSER_FIND,$(PATH_LIST),install) -dv
override MV				:= $(call COMPOSER_FIND,$(PATH_LIST),mv) -fv
override PRINTF				:= $(call COMPOSER_FIND,$(PATH_LIST),printf)
override REALPATH			:= $(call COMPOSER_FIND,$(PATH_LIST),realpath) --canonicalize-missing --no-symlinks --relative-to
override RM				:= $(call COMPOSER_FIND,$(PATH_LIST),rm) -fv
override SORT				:= $(call COMPOSER_FIND,$(PATH_LIST),sort) -u
override SORT_NUM			:= $(call COMPOSER_FIND,$(PATH_LIST),sort) -uV
override SPLIT				:= $(call COMPOSER_FIND,$(PATH_LIST),split) --verbose --bytes="1000000" --numeric-suffixes="0" --suffix-length="3" --additional-suffix="-split"
override TAIL				:= $(call COMPOSER_FIND,$(PATH_LIST),tail)
override TEE				:= $(call COMPOSER_FIND,$(PATH_LIST),tee)
override TOUCH				:= $(call COMPOSER_FIND,$(PATH_LIST),touch) --date="@0"
override TR				:= $(call COMPOSER_FIND,$(PATH_LIST),tr)
override TRUE				:= $(call COMPOSER_FIND,$(PATH_LIST),true)
override UNAME				:= $(call COMPOSER_FIND,$(PATH_LIST),uname) --all
override WC				:= $(call COMPOSER_FIND,$(PATH_LIST),wc) --lines
override WC_CHAR			:= $(call COMPOSER_FIND,$(PATH_LIST),wc) --bytes
override WC_WORD			:= $(call COMPOSER_FIND,$(PATH_LIST),wc) --words

override COLUMN				:= $(call COMPOSER_FIND,$(PATH_LIST),column) --output-separator ' ' --table --table-noheadings
override COLUMN_LS			:= | $(COLUMN) \
	--table-column width=4$(COMMA)right \
	--table-column width=10 \
	--table-column width=2$(COMMA)right \
	--table-column width=8$(COMMA)trunc \
	--table-column width=8$(COMMA)trunc \
	--table-column width=8$(COMMA)right \
	--table-column width=10 \
	--table-column width=5 \

#>override MAKE				:= $(call COMPOSER_FIND,$(PATH_LIST),make)
override DOMAKE				:= $(notdir $(MAKE))
override REALMAKE			:= $(call COMPOSER_FIND,$(PATH_LIST),$(DOMAKE))

override PANDOC				:= $(call COMPOSER_FIND,$(PATH_LIST),$(PANDOC_BIN_NAME))
override YQ				:= $(call COMPOSER_FIND,$(PATH_LIST),$(YQ_BIN_NAME))
override PDF_LATEX			:= $(call COMPOSER_FIND,$(PATH_LIST),$(PDF_LATEX_BIN_NAME))

#> update: $(NOTHING)-%

override DIFF				:= $(call COMPOSER_FIND,$(PATH_LIST),diff) -u -U10
override GIT				:= $(call COMPOSER_FIND,$(PATH_LIST),git) --no-pager
override PS				:= $(call COMPOSER_FIND,$(PATH_LIST),ps) u -ww --no-headers --sort=pid
override RSYNC				:= $(call COMPOSER_FIND,$(PATH_LIST),rsync) -v --verbose --itemize-changes --archive --delete

override WGET				:= $(call COMPOSER_FIND,$(PATH_LIST),wget) --verbose --progress=dot --timestamping
override TAR				:= $(call COMPOSER_FIND,$(PATH_LIST),tar) -vvx
override GZIP_BIN			:= $(call COMPOSER_FIND,$(PATH_LIST),gzip)
override 7Z				:= $(call COMPOSER_FIND,$(PATH_LIST),7z) x -aoa
override NPM				:= $(call COMPOSER_FIND,$(PATH_LIST),npm) --verbose --local
override CURL				:= $(call COMPOSER_FIND,$(PATH_LIST),curl)
export override GZIP			:=

override FIREBASE			:= $(call COMPOSER_FIND,$(PATH_LIST),$(FIREBASE_BIN_NAME))

override ASPELL				:= $(call COMPOSER_FIND,$(PATH_LIST),aspell)
override ASPELL_OPTS			:= --dont-suggest --ignore-case
override ASPELL_DIR			:= /usr/lib*/aspell*

########################################
## {{{2 Binaries & Builds
########################################

#> update: includes duplicates
override NOTHING			:= $(.)null

$(foreach FILE,$(REPOSITORIES_LIST),\
$(if $(filter-out $(NOTHING)%,$($(FILE)_VER)),\
	$(if $($(FILE)_BIN),\
		$(if $(and \
			$(if $(wildcard $($(FILE)_BIN)),,1) ,\
			$(wildcard $(COMPOSER_BIN)/$(notdir $($(FILE)_BIN)).*) \
		),\
			$(shell \
				$(MKDIR) $($(FILE)_DIR) >/dev/null; \
				$(CAT) $(COMPOSER_BIN)/$(notdir $($(FILE)_BIN)).* >$($(FILE)_BIN); \
				$(CHMOD) $($(FILE)_BIN) >/dev/null; \
			) \
		) \
		$(if $(wildcard $($(FILE)_BIN)),\
			$(eval override $(FILE) := $($(FILE)_BIN)) \
		) \
	) \
	$(if $($(FILE)_BIN_BLD),\
		$(foreach VAR,$(OS_VAR_LIST),\
			$(eval override $(FILE)_$(VAR)_BIN :=) \
		) \
		$(eval override $(FILE)_BIN := $($(FILE)_BIN_BLD)) \
		$(if $(wildcard $($(FILE)_BIN_BLD)),\
			$(eval override $(FILE) := $($(FILE)_BIN_BLD)) \
		) \
	) \
))

########################################
## {{{2 Wrappers
########################################

override GITIGNORE_LIST			:=

########################################
### {{{3 Date
########################################

override DATENOW_REAL			:= @$(shell $(DATE) +%s)
override DATENOW			:= $(DATENOW_REAL)
ifneq ($(COMPOSER_RELEASE_EXAMPLE),)
#>override DATENOW			:= @1725260400
#>override DATENOW			:= @1733284800
#>override DATENOW			:= @1778050800
override DATENOW			:= @1794211200
endif

override DATEFORMAT			= $(DATE) --date="$(1)" "$(2)"

#> update: PUBLISH_DATES_FORMAT_INTERNAL = DATESTAMP
override DATESTAMP			= $(shell $(call DATEFORMAT,$(1),--iso=seconds))
override DATEMARK			= $(shell $(call DATEFORMAT,$(1),+%Y-%m-%d))
override DATESTRING			= $(shell $(call DATEFORMAT,$(1),+%Y%m%d-%H%M%S%z))

########################################
### {{{3 YQ
########################################

override YQ_READ			:= $(YQ) --no-colors --no-doc --header-preprocess --front-matter "extract" --input-format "yaml" --output-format "json"
override YQ_WRITE			:= $(subst --front-matter "extract" ,,$(subst --output-format "json",--output-format "yaml",$(YQ_READ)))
override YQ_WRITE_JSON			:= $(subst --front-matter "extract" ,,$(YQ_READ))
override YQ_WRITE_FILE			:= $(YQ_WRITE) --prettyPrint
override YQ_WRITE_OUT			:= $(YQ_WRITE_FILE) $(if $(COMPOSER_DOCOLOR),--colors)

override YQ_EVAL			:= *
override YQ_EVAL_MERGE			:= *+
override YQ_EVAL_FILES			:= $(YQ_READ) eval-all '. as $$file ireduce ({}; . $(YQ_EVAL) $$file)'

override YQ_EVAL_DATA_FORMAT		= $(subst ','"'"',$(subst \n,\\n,$(1)))
override YQ_EVAL_DATA = \
	$(ECHO) '$(call YQ_EVAL_DATA_FORMAT,$(1))' \
	$(foreach FILE,$(wildcard $(2)),\
		| if [ -s "$(FILE)" ]; then \
			if [ -n "$(3)" ]; then \
				$(YQ_WRITE_JSON) '. $(YQ_EVAL) { "variables": { "$(PUBLISH)-$(3)": $(call YQ_EVAL_DATA_FORMAT,$(shell \
					$(YQ_READ) ".variables.$(PUBLISH)-$(3)" $(FILE) \
				)) }}' \
				; \
			else \
				$(YQ_WRITE_JSON) '. $(YQ_EVAL) load("$(FILE)")'; \
			fi; \
		else \
			$(CAT); \
		fi \
		| $(YQ_WRITE) \
	)

########################################
### {{{3 Git SCM
########################################

override GIT_LOG_FORMAT			:= %ai %H %s %d
override GIT_LOG_COUNT			:= 10

override GIT_RUN			= cd $(1) && $(GIT) --no-pager --git-dir="$(2)" --work-tree="$(1)" $(3)
override GIT_RUN_COMPOSER = \
	$(call $(HEADERS)-action,$(1),,,,1); \
	$(call GIT_RUN,$(COMPOSER_ROOT),$(strip $(if \
		$(wildcard $(COMPOSER_ROOT).git),\
		$(COMPOSER_ROOT).git ,\
		$(COMPOSER_ROOT)/.git \
	)),$(1))
override GIT_RUN_REPO = \
	$(if $(3),,\
		$(call $(HEADERS)-action,$(2),$(notdir $(1)),,,1); \
	) \
	$(call GIT_RUN,$(1),$(strip \
		$(COMPOSER_SRC)/$(notdir $(1)).git \
	),$(2))
override GIT_RUN_REPO_TAGS = \
	$(call GIT_RUN_REPO,$(1),tag,1) \
	| $(SED) -n "s|^([v]?)([0-9.]+)$$|\2$(TOKEN)\1|gp" \
	| $(SORT_NUM) \
	| $(SED) "s|^([0-9.]+)$(TOKEN)([v]?)$$|\2\1|g" \
	| $(TAIL) -n$(2)

override GIT_REPO			= $(call GIT_REPO_DO,$(1),$(2),$(strip $(3)),$(4),$(COMPOSER_SRC)/$(notdir $(1)).git)
override GIT_REPO_DO = \
	$(call $(HEADERS)-action,$(1),$(3)); \
	$(MKDIR) $(abspath $(dir $(5))) $(1); \
	if [ ! -d "$(5)" ] && [ -d "$(1).git"  ]; then $(MV) $(1).git  $(5); fi; \
	if [ ! -d "$(5)" ] && [ -d "$(1)/.git" ]; then $(MV) $(1)/.git $(5); fi; \
	if [ ! -d "$(5)" ]; then \
		$(call GIT_RUN,$(1),$(5),init); \
		$(call GIT_RUN,$(1),$(5),remote add origin $(2)); \
	fi; \
	$(ECHO) "gitdir: `$(REALPATH) $(1) $(5)`" >$(1)/.git; \
	$(call GIT_RUN,$(1),$(5),config --local --replace-all core.worktree $(1)); \
	$(call GIT_RUN,$(1),$(5),fetch --all); \
	if [ -n "$(3)" ] && [ -n "$(4)" ]; then $(call GIT_RUN,$(1),$(5),checkout --force -B $(4) $(3)); fi; \
	if [ -n "$(3)" ] && [ -z "$(4)" ]; then $(call GIT_RUN,$(1),$(5),checkout --force -B $(COMPOSER_BASENAME) $(3)); fi; \
	if [ -z "$(3)" ] && [ -z "$(4)" ]; then $(call GIT_RUN,$(1),$(5),checkout --force master); fi; \
	$(call GIT_RUN,$(1),$(5),reset --hard); \
	if [ -f "$(1)/.gitmodules" ]; then \
		$(call GIT_RUN,$(1),$(5),submodule update --init --recursive --force); \
	fi

override GITIGNORE_LIST			+= GIT
override define GITIGNORE_GIT =
#$(MARKER)**/.git/
**/.git
endef

########################################
### {{{3 Procps
########################################

#> update: $(NOTHING)-%
ifeq ($(wildcard $(firstword $(PS))),)
override PROCPS = \
	$(if $(wildcard $(firstword $(PS))),,$(call $(NOTHING)-$(NOTHING),,procps))
else
#>	$(call $(HEADERS)-action,$(PROCPS_LDIR),$(PROCPS_LIST),,$(PROCPS_MAIN),1);
override PROCPS = \
	$(eval override PROCPS_MAIN := $(strip $(1))) \
	$(eval override PROCPS_LDIR := $(strip $(2))) \
	$(eval override PROCPS_LDIR += $(filter-out $(PROCPS_LDIR),$(realpath $(PROCPS_LDIR)))) \
	$(eval override PROCPS_LIST := $(if $(3),$(sort $(patsubst $(PHANTOM),$(PROCPS_TARGETS),$(3))),$(SPECIAL_VAL))) \
	$(call $(HEADERS)-action,$(filter-out $(SPECIAL_VAL),$(PROCPS_LIST)),,,$(PROCPS_MAIN),1); \
	$(TABLE_M2) "$(_C)[GNU Bash]"		"$(_M)$$($(PS) -C $(notdir $(BASH))	| $(WC))"; \
	$(TABLE_M2) "$(_C)[GNU Make]"		"$(_M)$$($(PS) -C $(notdir $(MAKE))	| $(WC))"; \
	$(TABLE_M2) "$(_C)[$(PANDOC_NAME)]"	"$(_M)$$($(PS) -C $(notdir $(PANDOC))	| $(WC))"; \
	$(TABLE_M2) "$(_C)[$(YQ_NAME)]"		"$(_M)$$($(PS) -C $(notdir $(YQ))	| $(WC))"; \
	$(call NEWLINE) \
	$(call PROCPS_LISTING,$(PROCPS_MAIN))	$(call NEWLINE) \
	$(foreach DIR,				$(PROCPS_LDIR),\
	$(foreach TGT,				$(PROCPS_LIST),\
	$(call PROCPS_LISTING,$(DIR),$(TGT))	$(call NEWLINE) \
	)) \
	$(LINERULE)
endif

override PROCPS_LISTING = \
	$(ECHO) "$(if $(2),$(_N),$(_E))"; \
	$(PS) | $(SED) -n "/[0-9:]+[[:space:]]+$(strip			$(subst /,[/],[^[:space:]]*$(DOMAKE)) \
		)[[:space:]](.+[[:space:]])?$(strip			$(subst /,[/],$(subst $(.),[$(.)],$(subst $(_),[$(_)],$(1)))) \
		)$(if $(2),([/].+)?[[:space:]]$(if \
			$(filter $(SPECIAL_VAL),$(2)),.+,$(strip	$(subst /,[/],$(subst $(.),[$(.)],$(subst $(_),[$(_)],$(2)))) \
		)))$$/p" \
		$(if $(2),,\
			| $(SED) "/$(DOMAKE)[[:space:]]+--directory/d" \
			| $(SED) "s|^|$(MARKER) |g" \
		); \
	$(ECHO) "$(_D)"

override PROCPS_TESTING = \
	$(call PROCPS,\
		$(call $(TESTING)-name) ,\
		$(call $(TESTING)-pwd) ,\
		$(PHANTOM) \
	)

override PROCPS_TARGETS = \
	$(foreach FILE,\
		$(CONFIGS) \
		$(TARGETS) \
		$(COMPOSER_RECURSIVE) \
		,\
		$(FILE) \
		$(FILE)-$(DOITALL) \
		$(FILE)-$(DOFORCE) \
	)

#>override GITIGNORE_LIST		+= PS
#>override define GITIGNORE_PS =
#>endef

########################################
### {{{3 Wget
########################################

override WGET_PACKAGE			= $(call WGET_PACKAGE_DO,$(1),$(2),$(3),$(4),$(5),$(6),$(firstword $(subst /, ,$(4))),$(COMPOSER_SRC))
override WGET_PACKAGE_DO = \
	$(call $(HEADERS)-action,$(5)); \
	$(MKDIR) $(8); \
	$(WGET) --directory-prefix $(8) $(2)/$(3); \
	$(RM) --recursive $(8)/$(7); \
	$(MKDIR) $(8)/$(7); \
	if [ "$(6)" = "$(SPECIAL_VAL)" ]; then \
		$(CP) $(8)/$(3) $(8)/$(4); \
	elif [ -n "$(6)" ]; then \
		$(7Z) -o$(8)/$(7) $(8)/$(3); \
	else \
		$(TAR) -C $(8)/$(7) -f $(8)/$(3); \
	fi; \
	$(MKDIR) $(1); \
	$(CP) $(8)/$(4) $(1)/$(5); \
	$(CHMOD) $(1)/$(5); \
	$(MKDIR) $(COMPOSER_BIN); \
	$(RM) $(COMPOSER_BIN)/$(notdir $(5)).*; \
	$(SPLIT) $(1)/$(5) $(COMPOSER_BIN)/$(notdir $(5)).

override GITIGNORE_LIST			+= WGET
override define GITIGNORE_WGET =
/.wget*
endef

########################################
### {{{3 Node.js (npm)
########################################

override NPM_NAME			= $(subst /,-,$(patsubst $(CURDIR)/%,%,$(call COMPOSER_CONV,,$(1))))

override NPM_RUN = \
	cd $(1) && $(ENV) \
		PATH="$(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm/node_modules/.bin:$(PATH)" \
		$(if $(3),\
			$(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm/node_modules/.bin/$(3) \
		,\
			$(NPM) \
				--cache $(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm \
				$(if $(2),$(2),--prefix $(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm) \
		)

override NPM_SETUP = \
	$(MKDIR) $(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm; \
	if [ ! -L $(1)/node_modules ] && [ -d $(1)/node_modules ]; then \
		$(RSYNC) $(1)/node_modules/ $(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm/node_modules; \
	fi; \
	if [ ! -L $(1)/package.json ] && [ -f $(1)/package.json ]; then \
		$(RSYNC) $(1)/package.json $(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm/package.json; \
	fi; \
	$(RM) --recursive $(1)/node_modules; \
	$(LN) $(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm/node_modules $(1)/; \
	$(RM) $(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm/package.json; \
	$(LN) $(1)/package.json $(COMPOSER_SRC)/$(call NPM_NAME,$(1)).npm/ \
	$(if $(filter $(notdir $(MDVIEWER_DIR))%,$(call NPM_NAME,$(1))),\
		; $(call MDVIEWER_SASS_VER_HACK) $(1)/package.json \
	)

override NPM_INSTALL = \
	$(call $(HEADERS)-action,$(1),npm,$(2)); \
	if [ -f "$(1)/package.json" ]; then \
		$(call NPM_SETUP,$(1)); \
		$(call NPM_RUN,$(1)) install \
			$(if $(filter $(notdir $(WATERCSS_DIR))%,$(call NPM_NAME,$(1))),\
				--legacy-peer-deps \
			) \
			$(2); \
	fi

#> update: MDVIEWER_MODULES
override NPM_BUILD = \
	$(call $(HEADERS)-action,$(1),npm,build); \
	$(RM) --recursive \
		$(1)/cleanrmd \
		$(1)/tmp \
		; \
	$(SED) -i \
		-e "s|^[^[:space:]]*(npm install)|\#$(MARKER)\1|g" \
		-e "s|^[^[:space:]]*(rm -rf)|\#$(MARKER)\1|g" \
		$(1)/build.sh; \
	if [ -f "$(1)/package.json" ]; then \
		$(YQ_WRITE_JSON) --inplace ". $(YQ_EVAL) { \"scripts\": { \"build\": \"./build.sh\" } }" $(1)/package.json; \
		$(call NPM_SETUP,$(1)); \
		$(call NPM_RUN,$(1),run-script build); \
	else \
		cd $(1) && $(BASH) -e $(if $(COMPOSER_DEBUGIT_ALL),-x) $(1)/build.sh; \
	fi

override GITIGNORE_LIST			+= NPM
override define GITIGNORE_NPM =
#$(MARKER)**/node_modules/
**/node_modules
/.npm/
/.cache/
endef

########################################
### {{{3 Google Firebase
########################################

override FIREBASE_RUN = \
	$(if $(filter $(FIREBASE),$(FIREBASE_BIN_BLD)),\
		$(subst cd $(FIREBASE_DIR),cd $(COMPOSER_ROOT),\
			$(call NPM_RUN,$(FIREBASE_DIR),,firebase) \
		) \
	,\
		cd $(COMPOSER_ROOT) && $(ENV) \
			$(if $(filter $(FIREBASE),$(FIREBASE_BIN)),\
				npm_config_cache="$(COMPOSER_SRC)/$(call NPM_NAME,$(FIREBASE_DIR)).npm" \
				npm_config_prefix="$(COMPOSER_SRC)/$(call NPM_NAME,$(FIREBASE_DIR)).npm" \
			) \
			$(FIREBASE) \
	)

override GITIGNORE_LIST			+= FIREBASE
override define GITIGNORE_FIREBASE =
**/*firebase*.json
/.firebase*
/.config/
endef

################################################################################
# {{{1 Pandoc Options
################################################################################

#>override TMPL_INPUT			:= commonmark
override TMPL_INPUT			:= markdown
override TMPL_OUTPUT			:= $(c_type)
override EXTN_OUTPUT			:= $(c_type)

########################################
## {{{2 Types
########################################

#> update: TYPE_TARGETS

override DESC_HTML			:= HyperText Markup Language
override DESC_LPDF			:= Portable Document Format
override DESC_EPUB			:= Electronic Publication
override DESC_PRES			:= $(REVEALJS_NAME) Presentation
override DESC_DOCX			:= Microsoft Word
override DESC_PPTX			:= Microsoft PowerPoint
override DESC_TEXT			:= Plain Text (well-formatted)
override DESC_LINT			:= Markdown (for testing)

#> update: includes duplicates
override TYPE_HTML			:= html
override TYPE_LPDF			:= pdf
override TYPE_EPUB			:= epub
override TYPE_PRES			:= revealjs
override TYPE_DOCX			:= docx
override TYPE_PPTX			:= pptx
override TYPE_TEXT			:= text
override TYPE_LINT			:= $(TMPL_INPUT)

override TMPL_HTML			:= html5
override TMPL_HTML_EXTRACT		:= html
override TMPL_LPDF			:= latex
override TMPL_EPUB			:= epub3
override TMPL_PRES			:= $(TYPE_PRES)
override TMPL_DOCX			:= $(TYPE_DOCX)
override TMPL_DOCX_EXTRACT		:= $(TMPL_DOCX)
override TMPL_PPTX			:= $(TYPE_PPTX)
override TMPL_TEXT			:= plain
override TMPL_LINT			:= $(TYPE_LINT)

override EXTN_HTML			:= $(TYPE_HTML)
override EXTN_LPDF			:= $(TYPE_LPDF)
override EXTN_EPUB			:= $(TYPE_EPUB)
override EXTN_PRES			:= $(TYPE_PRES).$(TYPE_HTML)
override EXTN_DOCX			:= $(TYPE_DOCX)
override EXTN_PPTX			:= $(TYPE_PPTX)
override EXTN_TEXT			:= txt
override EXTN_LINT			:= $(patsubst .%,%,$(COMPOSER_FILEEXT_DEFAULT)).$(EXTN_TEXT)

override TYPE_TARGETS_LIST := \
	HTML \
	LPDF \
	EPUB \
	PRES \
	DOCX \
	PPTX \
	TEXT \
	LINT \

override TYPE_TARGET :=
$(foreach TYPE,$(TYPE_TARGETS_LIST),\
	$(if $(filter $(c_type),$(TYPE_$(TYPE))),\
		$(eval override TYPE_TARGET := $(c_type)) \
		$(eval override TMPL_OUTPUT := $(TMPL_$(TYPE))) \
		$(eval override EXTN_OUTPUT := $(EXTN_$(TYPE))) \
	) \
)
$(if $(TYPE_TARGET),,\
	$(eval override TYPE_TARGETS_LIST += $(c_type)) \
	$(foreach FILE,TYPE TMPL EXTN,\
		$(eval override $(FILE)_$(c_type) := $(c_type)) \
	) \
)

########################################
## {{{2 CSS
########################################

########################################
### {{{3 Icons
########################################

override CSS_ICON_MENU			:= $(FONTAWES_DIR)/svgs/solid/list-ul.svg
override CSS_ICON_ARROW_U		:= $(FONTAWES_DIR)/svgs/solid/chevron-up.svg
override CSS_ICON_ARROW_D		:= $(FONTAWES_DIR)/svgs/solid/chevron-down.svg
override CSS_ICON_ARROW_L		:= $(FONTAWES_DIR)/svgs/solid/chevron-left.svg
override CSS_ICON_ARROW_R		:= $(FONTAWES_DIR)/svgs/solid/chevron-right.svg
override CSS_ICON_SEARCH		:= $(FONTAWES_DIR)/svgs/solid/magnifying-glass.svg
override CSS_ICON_RSS			:= $(FONTAWES_DIR)/svgs/solid/rss.svg
override CSS_ICON_ATOM			:= $(FONTAWES_DIR)/svgs/solid/atom.svg
override CSS_ICON_GITHUB		:= $(FONTAWES_DIR)/svgs/brands/github.svg
override CSS_ICON_COPYRIGHT		:= $(FONTAWES_DIR)/svgs/regular/copyright.svg

#>	|github		;svg	;$(CSS_ICON_GITHUB)	;author		;GitHub					;https://github.com
override CSS_ICONS = $(subst |, ,$(subst $(NULL) ,,$(strip \
	|menu		;svg	;$(CSS_ICON_MENU)	;$(TOKEN)	;Menu \
	|arrow-up	;svg	;$(CSS_ICON_ARROW_U)	;$(TOKEN)	;Arrow$(TOKEN)Up \
	|arrow-down	;svg	;$(CSS_ICON_ARROW_D)	;$(TOKEN)	;Arrow$(TOKEN)Down \
	|arrow-left	;svg	;$(CSS_ICON_ARROW_L)	;$(TOKEN)	;Arrow$(TOKEN)Left \
	|arrow-right	;svg	;$(CSS_ICON_ARROW_R)	;$(TOKEN)	;Arrow$(TOKEN)Right \
	|search		;svg	;$(CSS_ICON_SEARCH)	;search		;Search \
	|rss		;svg	;$(CSS_ICON_RSS)	;$(TOKEN)	;RSS \
	|atom		;svg	;$(CSS_ICON_ATOM)	;$(TOKEN)	;Atom \
	|github		;svg	;$(CSS_ICON_GITHUB)	;author		;GitHub \
	|gpl		;png	;$(EXT_ICON_GPL)	;license	;GPL$(TOKEN)License			;https://www.gnu.org/licenses/gpl-3.0.html \
	|cc-by-nc-nd	;png	;$(EXT_ICON_CC)		;license	;CC$(TOKEN)License			;https://creativecommons.org/licenses/by-nc-nd/4.0 \
	|copyright	;svg	;$(CSS_ICON_COPYRIGHT)	;license	;All$(TOKEN)Rights$(TOKEN)Reserved	;https://wikipedia.org/wiki/All_rights_reserved \
)))

########################################
### {{{3 Themes
########################################

override BOOTSWATCH_CSS_LIGHT		:= $(BOOTSWATCH_DIR)/dist/flatly/bootstrap.css
override BOOTSWATCH_CSS_DARK		:= $(BOOTSWATCH_DIR)/dist/slate/bootstrap.css
#>override BOOTSWATCH_CSS_SOLAR_LIGHT	:= $(BOOTSWATCH_DIR)/dist/solar/bootstrap.css
override BOOTSWATCH_CSS_SOLAR_DARK	:= $(BOOTSWATCH_DIR)/dist/solar/bootstrap.css
override BOOTSWATCH_CSS_SOLAR_LIGHT	:= $(BOOTSWATCH_CSS_SOLAR_DARK)
override BOOTSWATCH_CSS_ALT		:= $(BOOTSWATCH_DIR)/dist/quartz/bootstrap.css

override WATERCSS_CSS_LIGHT		:= $(WATERCSS_DIR)/out/light.css
override WATERCSS_CSS_DARK		:= $(WATERCSS_DIR)/out/dark.css
#>override WATERCSS_CSS_ALT		:= $(WATERCSS_DIR)/out/water.css
override WATERCSS_CSS_ALT		:= $(WATERCSS_DIR)/out/water-all.css
override WATERCSS_CSS_SOLAR_LIGHT	:= $(WATERCSS_DIR)/out/solarized-light.css
override WATERCSS_CSS_SOLAR_DARK	:= $(WATERCSS_DIR)/out/solarized-dark.css
override WATERCSS_CSS_SOLAR_ALT		:= $(WATERCSS_DIR)/out/solarized-all.css

#>override MDVIEWER_CSS_DIR		:= $(MDVIEWER_DIR)/themes
override MDVIEWER_CSS_DIR		:= $(MDTHEMES_DIR)
override MDVIEWER_CSS_LIGHT		:= $(MDVIEWER_CSS_DIR)/markdown7.css
override MDVIEWER_CSS_DARK		:= $(MDVIEWER_CSS_DIR)/markdown9.css
override MDVIEWER_CSS_SOLAR_LIGHT	:= $(MDVIEWER_CSS_DIR)/solarized-light.css
override MDVIEWER_CSS_SOLAR_DARK	:= $(MDVIEWER_CSS_DIR)/solarized-dark.css
override MDVIEWER_CSS_ALT		:= $(MDVIEWER_CSS_DIR)/screen.css

override REVEALJS_CSS_LIGHT		:= $(REVEALJS_DIR)/dist/theme/white.css
override REVEALJS_CSS_DARK		:= $(REVEALJS_DIR)/dist/theme/black.css
override REVEALJS_CSS_SOLAR_LIGHT	:= $(REVEALJS_DIR)/dist/theme/solarized.css
override REVEALJS_CSS_SOLAR_DARK	:= $(REVEALJS_DIR)/dist/theme/moon.css
override REVEALJS_CSS_ALT		:= $(REVEALJS_DIR)/dist/theme/league.css

#> update: FILE.*CSS_THEMES
override CSS_THEME			= $(COMPOSER_ART)/themes/theme.$(1)$(if $(filter-out $(SPECIAL_VAL),$(2)),.$(2),-default).css
override CSS_THEMES := $(subst |, ,$(subst $(NULL) ,,$(strip \
	$(foreach FILE,\
		custom \
		custom-solar \
		,\
		|$(PUBLISH)	;$(FILE)	;$(call CUSTOM_PUBLISH_CSS_OVERLAY,$(FILE))		;$(KEY_NULL)	$(if $(filter custom,$(FILE)),;[$(COMPOSER_BASENAME)]) \
		|$(TYPE_HTML)	;$(FILE)	;$(call CUSTOM_PUBLISH_CSS_OVERLAY,$(FILE)) \
		|$(TYPE_PRES)	;$(FILE)	;$(call CUSTOM_PUBLISH_CSS_OVERLAY,$(FILE)) \
	) \
	|$(PUBLISH)	;$(SPECIAL_VAL)		;$(call CSS_THEME,$(TYPE_HTML),solar-$(CSS_ALT))	;$(TOKEN)	;[$(subst $(NULL) ,$(TOKEN),$(BOOTSWATCH_NAME))] \
	|$(PUBLISH)	;light			;$(BOOTSWATCH_CSS_LIGHT)				;light \
	|$(PUBLISH)	;dark			;$(BOOTSWATCH_CSS_DARK)					;light \
	|$(PUBLISH)	;solar-light		;$(BOOTSWATCH_CSS_SOLAR_LIGHT)				;light \
	|$(PUBLISH)	;solar-dark		;$(BOOTSWATCH_CSS_SOLAR_DARK)				;light \
	|$(PUBLISH)	;$(CSS_ALT)		;$(BOOTSWATCH_CSS_ALT)					;light \
	|$(PUBLISH)	;$(CSS_ALT)		;$(BOOTSWATCH_CSS_ALT)					;$(KEY_NULL) \
	\
	|$(TYPE_HTML)	;$(SPECIAL_VAL)		;$(call CSS_THEME,$(TYPE_HTML),$(CSS_ALT))		;$(TOKEN)	;[$(subst $(NULL) ,$(TOKEN),$(WATERCSS_NAME))] \
	|$(TYPE_HTML)	;light			;$(WATERCSS_CSS_LIGHT)					;light \
	|$(TYPE_HTML)	;dark			;$(WATERCSS_CSS_DARK)					;dark \
	|$(TYPE_HTML)	;$(CSS_ALT)		;$(WATERCSS_CSS_ALT)					;dark \
	|$(TYPE_HTML)	;$(CSS_ALT)		;$(WATERCSS_CSS_ALT)					;$(KEY_NULL)	;$(TOKEN)	;$(TYPE_HTML) \
	|$(TYPE_HTML)	;solar-light		;$(WATERCSS_CSS_SOLAR_LIGHT)				;dark \
	|$(TYPE_HTML)	;solar-dark		;$(WATERCSS_CSS_SOLAR_DARK)				;dark \
	|$(TYPE_HTML)	;solar-$(CSS_ALT)	;$(WATERCSS_CSS_SOLAR_ALT)				;dark		;$(TOKEN)	;$(PUBLISH) \
	|$(TYPE_HTML)	;solar-$(CSS_ALT)	;$(WATERCSS_CSS_SOLAR_ALT)				;$(KEY_NULL) \
	\
	|$(TOKEN)	;$(TOKEN)		;$(TOKEN)						;$(TOKEN)	;[$(subst $(NULL) ,$(TOKEN),$(MDVIEWER_NAME))] \
	|$(TYPE_HTML)	;alt-light		;$(MDVIEWER_CSS_LIGHT)					;light \
	|$(TYPE_HTML)	;alt-dark		;$(MDVIEWER_CSS_DARK)					;dark \
	|$(TYPE_HTML)	;alt-solar-light	;$(MDVIEWER_CSS_SOLAR_LIGHT)				;dark \
	|$(TYPE_HTML)	;alt-solar-dark		;$(MDVIEWER_CSS_SOLAR_DARK)				;dark \
	|$(TYPE_HTML)	;alt-$(CSS_ALT)		;$(MDVIEWER_CSS_ALT)					;dark \
	\
	|$(TYPE_PRES)	;$(SPECIAL_VAL)		;$(call CSS_THEME,$(TYPE_PRES),solar-dark)		;$(TOKEN)	;[$(subst $(NULL) ,$(TOKEN),$(REVEALJS_NAME))] \
	|$(TYPE_PRES)	;light			;$(REVEALJS_CSS_LIGHT)					;$(KEY_NULL) \
	|$(TYPE_PRES)	;dark			;$(REVEALJS_CSS_DARK)					;$(KEY_NULL) \
	|$(TYPE_PRES)	;solar-light		;$(REVEALJS_CSS_SOLAR_LIGHT)				;$(KEY_NULL) \
	|$(TYPE_PRES)	;solar-dark		;$(REVEALJS_CSS_SOLAR_DARK)				;$(KEY_NULL)	;$(TOKEN)	;$(TYPE_PRES) \
	|$(TYPE_PRES)	;$(CSS_ALT)		;$(REVEALJS_CSS_ALT)					;$(KEY_NULL) \
)))

########################################
### {{{3 Selector
########################################

override c_css_select_theme = $(strip $(subst $(NULL) ,,\
	$(call CSS_THEME,\
		$(if $(and $(3),$(filter $(1),$(TYPE_HTML))),$(PUBLISH) ,\
		$(if $(filter $(1),$(TYPE_EPUB)),$(TYPE_HTML) ,\
		$(1) \
		)) \
	,\
		$(2) \
	) \
))

override c_css_select = $(strip $(subst $(NULL) ,,\
	$(if $(or \
		$(filter $(1),$(TYPE_HTML)) ,\
		$(filter $(1),$(TYPE_EPUB)) ,\
		$(filter $(1),$(TYPE_PRES)) ,\
	),\
		$(eval override c_opt_site	:= $(call c_variable,$(2),$(3),c_site,$(c_site))) \
		$(eval override c_opt_css	:= $(call c_variable,$(2),$(3),c_css,$(c_css))) \
		$(if $(filter $(c_opt_css),$(SPECIAL_VAL)),,\
		$(if $(wildcard	$(call CSS_THEME,$(word 1,$(subst ., ,$(c_opt_css))),$(word 2,$(subst ., ,$(c_opt_css))))) ,\
				$(call CSS_THEME,$(word 1,$(subst ., ,$(c_opt_css))),$(word 2,$(subst ., ,$(c_opt_css)))) ,\
		$(if $(wildcard	$(call c_css_select_theme,$(1),$(c_opt_css),$(c_opt_site))) ,\
				$(call c_css_select_theme,$(1),$(c_opt_css),$(c_opt_site)) ,\
				$(abspath $(c_opt_css)) \
		))) \
	,\
		$(call c_css_select_theme,$(1)) \
	) \
))

########################################
## {{{2 Extensions
########################################

#> validate: ./pandoc/pandoc-*-linux --list-extensions=commonmark
#> validate: ./pandoc/pandoc-*-linux --list-extensions=markdown

override PANDOC_EXTENSIONS_COMMONMARK := \
	+ascii_identifiers \
	+emoji \
	+fancy_lists \
	+fenced_divs \
	+footnotes \
	+gfm_auto_identifiers \
	+implicit_figures \
	+implicit_header_references \
	+link_attributes \
	+pipe_tables \
	+raw_attribute \
	+raw_html \
	+smart \
	+strikeout \
	+superscript \
	+task_lists \
	+yaml_metadata_block \

override PANDOC_EXTENSIONS_MARKDOWN := \
	+auto_identifiers \
	+header_attributes \
	+inline_notes \
	+intraword_underscores \
	+line_blocks \
	+lists_without_preceding_blankline \
	+markdown_in_html_blocks \
	+pandoc_title_block \
	+raw_tex \
	+shortcut_reference_links \

#> update: EXTRACT.*MAKECMDGOALS

override PANDOC_EXTENSIONS_HTML := \
	-empty_paragraphs \

override PANDOC_EXTENSIONS_DOCX := \
	-empty_paragraphs \
	-styles \

#> update: EXTRACT.*MAKECMDGOALS

#> update: includes duplicates
override EXTRACT			:= extract

override PANDOC_EXTENSIONS_FROM		:= $(sort $(strip \
	$(if $(filter $(EXTRACT)%,$(MAKECMDGOALS)),\
		$(if $(filter $(c_type),$(TYPE_HTML)),$(PANDOC_EXTENSIONS_HTML)) \
		$(if $(filter $(c_type),$(TYPE_DOCX)),$(PANDOC_EXTENSIONS_DOCX)) \
	,\
		$(PANDOC_EXTENSIONS_COMMONMARK) \
		$(if $(filter markdown,$(TMPL_INPUT)),$(PANDOC_EXTENSIONS_MARKDOWN)) \
	) \
))

override PANDOC_EXTENSIONS_TO		:= $(sort $(strip \
	$(if $(filter $(EXTRACT)%,$(MAKECMDGOALS)),\
		$(PANDOC_EXTENSIONS_COMMONMARK) \
		$(if $(filter markdown,$(TMPL_INPUT)),$(PANDOC_EXTENSIONS_MARKDOWN)) \
	,\
	) \
))

########################################
## {{{2 Command
########################################

########################################
### {{{3 Macros
########################################

#> update: TYPE_TARGETS
#> update: PANDOC_FILES

override PANDOC_FILES_TYPE = $(strip \
	$(foreach TYPE,$(TYPE_TARGETS_LIST),\
		$(if $(filter $($(1)_$(TYPE)),$(2)),\
			$(TYPE) \
		) \
	) \
)

override PANDOC_FILES_LIST = $(strip \
	$(filter-out \
		$(if $(filter $(1),$(TYPE_HTML)),%.$(EXTN_PRES)) \
		$(if $(filter $(1),$(TYPE_TEXT)),%.$(EXTN_LINT)) \
		,\
		$(filter %.$(EXTN_$(call PANDOC_FILES_TYPE,TYPE,$(1))),$(2)) \
	) \
)

override PANDOC_FILES_SPLIT = $(strip \
	$(foreach TYPE,$(TYPE_TARGETS_LIST),\
		$(foreach SPLIT,$(call PANDOC_FILES_LIST,$(TYPE_$(TYPE)),$(1)),\
			$(patsubst %.$(EXTN_$(TYPE)),%,$(SPLIT))$(TOKEN)$(EXTN_$(TYPE)) \
		) \
	) \
)

override PANDOC_FILES_MAIN = $(strip \
	$(wildcard $(COMPOSER_DAT)/template.$(4)) \
	$(wildcard $(COMPOSER_DAT)/reference.$(4)) \
	$(if $(or \
		$(filter $(1),$(TYPE_HTML)) ,\
		$(filter $(1),$(TYPE_PRES)) ,\
	),\
		$(wildcard $(call c_variable,$(2),$(3),c_logo,$(c_logo))) \
		$(wildcard $(call c_variable,$(2),$(3),c_icon,$(c_icon))) \
	) \
)

override PANDOC_FILES_OVERRIDE = $(strip \
	$(eval override c_opt_base	:= $(word 1,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(2))))) \
	$(eval override c_opt_extn	:= $(word 2,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(2))))) \
	$(eval override c_opt_site	:= $(call c_variable,$(c_opt_base),$(c_opt_extn),c_site,$(c_site))) \
	$(if $(1),\
		$(wildcard				$(COMPOSER_CUSTOM)-$(if $(and $(c_opt_site),$(filter $(1),$(TYPE_HTML))),$(PUBLISH),$(strip $(1))).$(3)) \
		$(wildcard $(addsuffix /$(.)$(notdir	$(COMPOSER_CUSTOM))-$(if $(and $(c_opt_site),$(filter $(1),$(TYPE_HTML))),$(PUBLISH),$(strip $(1))).$(3),$(COMPOSER_INCLUDES_DIRS))) \
	) \
	$(if $(2),\
		$(if $(4),,$(wildcard $(abspath $(2).$(3)))) \
	) \
)

override PANDOC_FILES_HEADER = $(strip \
	$(eval override c_opt_site	:= $(call c_variable,$(2),$(3),c_site,$(c_site))) \
	$(eval override c_opt_css	:= $(call c_css_select,$(1),$(2),$(3))) \
	$(if $(and $(c_opt_site),$(filter $(1),$(TYPE_HTML))),\
					$(patsubst %.js,%-pre.js,$(BOOTSTRAP_ART_JS)) \
		$(if $(c_opt_css),	$(BOOTSTRAP_ART_JS) ,\
					$(BOOTSTRAP_DEF_JS) \
		)			$(patsubst %.js,%-post.js,$(BOOTSTRAP_ART_JS)) \
	) \
	$(call PANDOC_FILES_OVERRIDE,$(1),$(2).$(3),header,$(4)) \
)

override PANDOC_FILES_CSS = $(strip \
	$(eval override c_opt_site	:= $(call c_variable,$(2),$(3),c_site,$(c_site))) \
	$(eval override c_opt_css	:= $(call c_css_select,$(1),$(2),$(3))) \
	$(if $(and $(c_opt_site),$(filter $(1),$(TYPE_HTML))),\
					$(patsubst %.css,%-pre.css,$(BOOTSTRAP_ART_CSS)) \
		$(if $(c_opt_css),	$(BOOTSTRAP_ART_CSS) ,\
					$(BOOTSTRAP_DEF_CSS) \
		)			$(patsubst %.css,%-post.css,$(BOOTSTRAP_ART_CSS)) \
	) \
	$(if $(c_opt_css),\
		$(if $(or \
			$(filter $(1),$(TYPE_HTML)) ,\
			$(filter $(1),$(TYPE_EPUB)) ,\
			$(filter $(1),$(TYPE_PRES)) ,\
		),\
			$(if \
				$(and $(3),$(wildcard $(c_opt_css))) ,\
				$(abspath $(c_opt_css)) ,\
				$(c_opt_css) \
			) \
		) \
	) \
	$(if $(and $(c_opt_site),$(filter $(1),$(TYPE_HTML))),\
		$(if $(call COMPOSER_YML_DATA_VAL,config.pages.css_overlay),\
			$(call CUSTOM_PUBLISH_CSS_OVERLAY,$(call COMPOSER_YML_DATA_VAL,config.pages.css_overlay)) \
		) \
	) \
	$(if $(and $(5),$(filter $(1),$(TYPE_PRES))),\
		$(patsubst \
			$(COMPOSER_CUSTOM)-$(TYPE_PRES).css ,\
			$(call COMPOSER_TMP_FILE,,$(2).$(3)).css \
			,\
			$(call PANDOC_FILES_OVERRIDE,$(1),$(2).$(3),css,$(4)) \
		) \
	,\
		$(call PANDOC_FILES_OVERRIDE,$(1),$(2).$(3),css,$(4)) \
	) \
)

########################################
### {{{3 Extract
########################################

#> update: EXTRACT.*MAKECMDGOALS

#> update: includes duplicates
override EXTRACT			:= extract

ifneq ($(filter $(EXTRACT)%,$(MAKECMDGOALS)),)
override TMPL_INPUT			:= $(strip $(if	$(TMPL_$(call PANDOC_FILES_TYPE,TYPE,$(c_type))_EXTRACT) ,\
							$(TMPL_$(call PANDOC_FILES_TYPE,TYPE,$(c_type))_EXTRACT) ,\
							$(TMPL_$(call PANDOC_FILES_TYPE,TYPE,$(c_type))) \
						))
override TMPL_OUTPUT			:= $(TMPL_LINT)
override EXTN_OUTPUT			:= $(EXTN_LINT)
endif

########################################
### {{{3 Converters
########################################

override PANDOC_FROM			:= $(PANDOC) --strip-comments --wrap="none"

override PANDOC_MD_TO_HTML		:= $(PANDOC_FROM) --from="$(TMPL_INPUT)$(subst $(NULL) ,,$(PANDOC_EXTENSIONS_FROM))" --to="$(TMPL_HTML)"
override PANDOC_MD_TO_TEXT		:= $(PANDOC_FROM) --from="$(TMPL_INPUT)$(subst $(NULL) ,,$(PANDOC_EXTENSIONS_FROM))" --to="$(TMPL_TEXT)"
override PANDOC_MD_TO_JSON		:= $(PANDOC_FROM) --from="$(TMPL_INPUT)$(subst $(NULL) ,,$(PANDOC_EXTENSIONS_FROM))" --to="json"
override PANDOC_JSON_TO_LINT		:= $(PANDOC_FROM) --from="json" --to="$(TMPL_LINT)"

########################################
### {{{3 Options
########################################

#> update: TYPE_TARGETS
#> update: PANDOC_FILES
#> update: EXTRACT.*MAKECMDGOALS

#>		$(call COMPOSER_YML_DATA_VAL,config.navbars.$(COMPOSER_TINYNAME))
#>		--variable=generator="$(COMPOSER_FULLNAME)"
#>		--variable=generator="$(PANDOC_NAME) $(PANDOC_VER)"
#>		$(foreach FILE,$(call PANDOC_FILES_HEADER	,$(c_type),$(c_base),$(EXTN_OUTPUT),,1),--include-in-header="$(FILE)")
#>		$(foreach FILE,$(call PANDOC_FILES_CSS		,$(c_type),$(c_base),$(EXTN_OUTPUT),,1),--css="$(FILE)")
override PANDOC_OPTIONS = $(strip \
	$(if $(COMPOSER_DEBUGIT_ALL),--verbose) \
	\
	--standalone \
	--embed-resources \
	--fail-if-warnings="$(if $(COMPOSER_FAILIFW),true,false)" \
	--columns="$(COLUMNS)" \
	--eol="$(EOL)" \
	$(if $(or \
		$(filter $(EXTRACT)%,$(MAKECMDGOALS)) ,\
		$(filter $(c_type),$(TYPE_HTML)) ,\
		$(filter $(c_type),$(TYPE_PRES)) ,\
		),--wrap="none",--wrap="auto" \
	) \
	\
	--data-dir="$(COMPOSER_DAT)" \
	$(if $(wildcard $(COMPOSER_DAT)/template.$(TMPL_OUTPUT)),	--template="$(COMPOSER_DAT)/template.$(TMPL_OUTPUT)") \
	$(if $(wildcard $(COMPOSER_DAT)/reference.$(TMPL_OUTPUT)),	--reference-doc="$(COMPOSER_DAT)/reference.$(TMPL_OUTPUT)") \
	$(if $(and \
		$(c_site) ,\
		$(filter $(c_type),$(TYPE_HTML)) \
	),\
		--variable=generator="$(COMPOSER_TECHNAME)" \
	) \
	$(if $(c_lang),\
		--variable=lang="$(c_lang)" \
	) \
	$(if $(wildcard $(c_icon)),\
		$(if $(or \
			$(filter $(c_type),$(TYPE_HTML)) ,\
			$(filter $(c_type),$(TYPE_PRES)) ,\
		),\
			--variable=header-includes="<link rel=\"icon\" type=\"image/x-icon\" href=\"$(abspath $(c_icon))\">" \
		) \
	) \
	$(if $(c_type),\
		$(foreach FILE,$(call PANDOC_FILES_HEADER	,$(c_type),$(c_base),$(EXTN_OUTPUT),,1),--include-in-header="$(realpath $(FILE))") \
		$(foreach FILE,$(call PANDOC_FILES_CSS		,$(c_type),$(c_base),$(EXTN_OUTPUT),,1),--css="$(strip $(if \
									$(filter $(call COMPOSER_TMP_FILE).css,$(FILE)),\
									$(call COMPOSER_TMP_FILE).css ,\
									$(realpath $(FILE)) \
									))") \
		$(if $(filter $(c_type),$(TYPE_LPDF)),\
			--pdf-engine="$(PDF_LATEX)" \
			--pdf-engine-opt="-output-directory=$(call COMPOSER_TMP_FILE)" \
			--syntax-highlighting="idiomatic" \
		) \
		$(if $(filter $(c_type),$(TYPE_PRES)),\
			--variable=revealjs-url="$(REVEALJS_DIR)" \
		) \
	) \
	$(if $(c_toc),\
		--table-of-contents \
		$(if $(filter $(c_toc),$(SPECIAL_VAL)),	--toc-depth="$(DEPTH_MAX)" --number-sections ,\
							--toc-depth="$(c_toc)" \
		) \
	) \
	$(if $(c_level),\
		$(if $(filter $(c_type),$(TYPE_HTML)),			--section-divs) \
		$(if $(filter $(c_type),$(TYPE_LPDF)),\
			$(if $(filter $(c_level),$(SPECIAL_VAL)),	--top-level-division="part" ,\
			$(if $(filter $(c_level),$(DEPTH_DEFAULT)),	--top-level-division="chapter" ,\
									--top-level-division="section" \
		))) \
		$(if $(filter $(c_type),$(TYPE_EPUB)),\
			$(if $(filter $(c_level),$(SPECIAL_VAL)),	--split-level="$(DEPTH_DEFAULT)" ,\
									--split-level="$(c_level)" \
		)) \
		$(if $(filter $(c_type),$(TYPE_PRES)),\
			$(if $(filter $(c_level),$(SPECIAL_VAL)),	--section-divs --slide-level="1" ,\
									--section-divs --slide-level="$(DEPTH_DEFAULT)" \
		)) \
	) \
	$(if $(filter $(c_type),$(TYPE_LPDF)),\
		$(if $(c_margin),			--variable=geometry="margin=$(c_margin)" ,\
			$(if $(c_margin_top),		--variable=geometry="top=$(c_margin_top)") \
			$(if $(c_margin_bottom),	--variable=geometry="bottom=$(c_margin_bottom)") \
			$(if $(c_margin_left),		--variable=geometry="left=$(c_margin_left)") \
			$(if $(c_margin_right),		--variable=geometry="right=$(c_margin_right)") \
		) \
	) \
	\
	$(foreach FILE,$(COMPOSER_YML_LIST),--defaults="$(FILE)") \
	$(if $(c_options),$(c_options)) \
	\
	--from="$(TMPL_INPUT)$(subst $(NULL) ,,$(PANDOC_EXTENSIONS_FROM))" \
	--to="$(TMPL_OUTPUT)$(subst $(NULL) ,,$(call PANDOC_EXTENSIONS_TO))" \
	--output="$(abspath $(c_base).$(EXTN_OUTPUT))" \
)

########################################
### {{{3 Error
########################################

override PANDOC_OPTIONS_ERROR		:=

################################################################################
# {{{1 Composer Operation
################################################################################

########################################
## {{{2 Values
########################################

override COMPOSER_MY_PATH		:= \$$(abspath \$$(dir \$$(lastword \$$(MAKEFILE_LIST))))
override COMPOSER_TEACHER		:= \$$(abspath \$$(dir \$$(COMPOSER_MY_PATH)))/$(MAKEFILE)

#>override COMPOSER_REGEX		:= [[:alnum:]+-./@_~]+
#>override COMPOSER_REGEX		:= [[:alnum:]+-.@_~]+
override COMPOSER_REGEX			:= [[:alnum:]+.@_~-]+
override COMPOSER_REGEX_PREFIX		:= [$(.)$(_)]
override SED_ESCAPE_LIST		:= [^[:alnum:]]

#> update: includes duplicates
override DEBUGIT			:= $(_)debug
override PUBLISH			:= site

#> $($(PUBLISH)-$(DEBUGIT)-date) = PUBLISH_SH_RUN && metainfo-block
#> $($(PUBLISH)-$(DEBUGIT)-keys) = COMPOSER_YML_DATA_VAL keys
override $(DEBUGIT)-output		:= $(if $(COMPOSER_DEBUGIT),,>/dev/null)
override $(PUBLISH)-$(DEBUGIT)-output	:= $(if $(COMPOSER_DEBUGIT),$(if $(COMPOSER_DEBUGIT_ALL),,| $(SED) -n "/^<!--[[:space:]]/p"),>/dev/null)
override $(PUBLISH)-$(DEBUGIT)-date	:= $(if $(COMPOSER_DEBUGIT),,2> >($(SED) "/not parse datetime/d" >&2))
override $(PUBLISH)-$(DEBUGIT)-keys	:= $(if $(COMPOSER_DEBUGIT),,2> >($(SED) "/keys only works/d" >&2))

########################################
## {{{2 Macros
########################################

override ENV_MAKE = \
	$(ENV) $(REALMAKE) $(call MAKEFLAGS_ENV) \
	$(if $(filter $(NOTHING)%,$(1)),,MAKEJOBS="$(1)") \
	$(if $(filter $(NOTHING)%,$(2)),,COMPOSER_DEBUGIT="$(2)") \
	$(if $(filter $(NOTHING)%,$(3)),,COMPOSER_DOCOLOR="$(3)") \
	$(foreach FILE,$(4),$(FILE)="$($(FILE))")

override COMPOSER_CONV = $(strip \
	$(if $(5),\
		$(subst		$(if $(3),$(COMPOSER_ROOT),$(COMPOSER_DIR))$(if $(4),,/),$(1),$(2)) ,\
		$(patsubst	$(if $(3),$(COMPOSER_ROOT),$(COMPOSER_DIR))$(if $(4),,/)%,$(1)%,$(2)) \
	) \
)

########################################
## {{{2 Options
########################################

#> update: COMPOSER_OPTIONS

########################################
### {{{3 Global / Local
########################################

override COMPOSER_OPTIONS_GLOBAL := \
	MAKEJOBS \
	COMPOSER_DEBUGIT \
	COMPOSER_DOCOLOR \
	COMPOSER_FAILIFW \
	COMPOSER_INCLUDE \
	COMPOSER_DEPENDS \
	COMPOSER_MAXLIST \
	COMPOSER_KEEPING \
	COMPOSER_LOGFILE \
	COMPOSER_FILEEXT \
	c_site \
	c_lang \
	c_logo \
	c_icon \
	c_css \
	c_type \

override COMPOSER_OPTIONS_LOCAL := \
	COMPOSER_TARGETS \
	COMPOSER_SUBDIRS \
	COMPOSER_EXPORTS \
	COMPOSER_IGNORES \
	c_base \
	c_list \
	c_toc \
	c_level \
	c_margin \
	c_margin_top \
	c_margin_bottom \
	c_margin_left \
	c_margin_right \
	c_options \

########################################
### {{{3 Make / Pandoc
########################################

override COMPOSER_OPTIONS_MAKE := \
	MAKEJOBS \
	COMPOSER_DEBUGIT \
	COMPOSER_DOCOLOR \
	COMPOSER_FAILIFW \
	COMPOSER_INCLUDE \
	COMPOSER_DEPENDS \
	COMPOSER_MAXLIST \
	COMPOSER_KEEPING \
	COMPOSER_LOGFILE \
	COMPOSER_FILEEXT \
	COMPOSER_TARGETS \
	COMPOSER_SUBDIRS \
	COMPOSER_EXPORTS \
	COMPOSER_IGNORES \

override COMPOSER_OPTIONS_PANDOC := \
	c_site \
	c_lang \
	c_logo \
	c_icon \
	c_css \
	c_type \
	c_base \
	c_list \
	c_toc \
	c_level \
	c_margin \
	$(if $(and \
		$(if $(c_margin),,1) ,\
		$(or \
			$(c_margin_top) ,\
			$(c_margin_bottom) ,\
			$(c_margin_left) ,\
			$(c_margin_right) ,\
		) \
	),\
		c_margin_top \
		c_margin_bottom \
		c_margin_left \
		c_margin_right \
	) \
	c_options \

########################################
### {{{3 Maxlist
########################################

#> update: COMPOSER_MAXLIST

override COMPOSER_OPTIONS_MAXLIST := \
	COMPOSER_TARGETS \
	COMPOSER_SUBDIRS \
	COMPOSER_EXPORTS \
	COMPOSER_IGNORES \

########################################
### {{{3 Publish
########################################

override define COMPOSER_OPTIONS_PUBLISH =
override COMPOSER_INCLUDE := $(call COMPOSER_CONV,$$(COMPOSER_ROOT),$(call COMPOSER_CONV,$$(COMPOSER_DIR),$(shell $(call ENV_MAKE) --directory $(COMPOSER_LIBRARY_ROOT) $(CONFIGS)$(.)COMPOSER_INCLUDES_DIRS),,1,1),1,1,1) $$(CURDIR)
override COMPOSER_FILEEXT := $(COMPOSER_FILEEXT_DEFAULT)
override COMPOSER_TARGETS := $(PHANTOM)
override COMPOSER_SUBDIRS := $(NOTHING)
override c_site := 1
override c_type := $(EXTN_HTML)
endef

########################################
### {{{3 List
########################################

#>		| $(SED) "/^c_margin$$/d"
override COMPOSER_OPTIONS := \
	$(shell $(SED) -n "s|^$(call COMPOSER_REGEX_OVERRIDE,,1).*$$|\1|gp" $(COMPOSER) \
	$(if $(and \
		$(if $(c_margin),,1) ,\
		$(or \
			$(c_margin_top) ,\
			$(c_margin_bottom) ,\
			$(c_margin_left) ,\
			$(c_margin_right) ,\
		) \
	),,\
		| $(SED) "/^c_margin_.+$$/d" \
	) \
)

########################################
### {{{3 Verify
########################################

$(if $(COMPOSER_DEBUGIT_ALL),\
	$(info #> COMPOSER_OPTIONS_GLOBAL	[$(strip $(COMPOSER_OPTIONS_GLOBAL))]) \
	$(info #> COMPOSER_OPTIONS_LOCAL	[$(strip $(COMPOSER_OPTIONS_LOCAL))]) \
)

$(foreach FILE,$(COMPOSER_OPTIONS),\
	$(if $(or \
		$(filter $(FILE),$(COMPOSER_OPTIONS_GLOBAL)) ,\
		$(filter $(FILE),$(COMPOSER_OPTIONS_LOCAL)) ,\
		),,$(error #> $(COMPOSER_FULLNAME): COMPOSER_OPTIONS (scope): $(FILE)) \
	) \
)

$(foreach FILE,$(COMPOSER_OPTIONS),\
	$(if $(or \
		$(filter $(FILE),$(COMPOSER_OPTIONS_MAKE)) ,\
		$(filter $(FILE),$(COMPOSER_OPTIONS_PANDOC)) ,\
		),,$(error #> $(COMPOSER_FULLNAME): COMPOSER_OPTIONS (headers): $(FILE)) \
	) \
)

########################################
### {{{3 Export / Variables
########################################

#> update: COMPOSER_MAXLIST

override COMPOSER_VARIABLES_LIST := \
	$(filter-out \
		c_type \
		c_base \
	,\
		$(COMPOSER_OPTIONS_PANDOC) \
	)

$(foreach FILE,$(COMPOSER_OPTIONS_GLOBAL),	$(eval export $(FILE)))
$(foreach FILE,$(COMPOSER_OPTIONS_LOCAL),	$(eval unexport $(FILE)))
$(foreach FILE,$(COMPOSER_VARIABLES_LIST),	$(eval override $(>)$(FILE) := $($(FILE))))

override COMPOSER_OPTIONS_EXPORT = \
	$(foreach FILE,$(COMPOSER_OPTIONS),\
		$(if $(filter $(FILE),$(COMPOSER_OPTIONS_MAXLIST)),\
			$(if $(filter override,$($(FILE)_ORIGIN)),\
				$(NULL) \
			,$(if $(wordlist $(COMPOSER_MAXLIST),$(words $($(FILE)_CONFIGS)),$($(FILE)_CONFIGS)),\
				$(warning #> $(COMPOSER_FULLNAME): COMPOSER_MAXLIST ($(COMPOSER_MAXLIST)): $(FILE)) \
			,\
				$(FILE)="$(subst ",\",$($(FILE)_CONFIGS))" \
			)) \
		,\
			$(FILE)="$(subst ",\",$($(FILE)))" \
		) \
	)

override COMPOSER_VARIABLES = \
	$(if $(2),\
		$(eval override c_opt_base			:= $(1)) \
		$(eval override c_opt_extn			:= $(2)) \
	,\
		$(eval override c_opt_base			:= $(word 1,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(1))))) \
		$(eval override c_opt_extn			:= $(word 2,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(1))))) \
		$(if $(and $(c_opt_base),$(c_opt_extn)),\
			$(eval $(3): override c_type		:= $(TYPE_$(call PANDOC_FILES_TYPE,EXTN,$(c_opt_extn)))) \
			$(eval $(3): override c_base		:= $(c_opt_base)) \
			$(eval $(3): override TMPL_OUTPUT	:= $(TMPL_$(call PANDOC_FILES_TYPE,EXTN,$(c_opt_extn)))) \
			$(eval $(3): override EXTN_OUTPUT	:= $(EXTN_$(call PANDOC_FILES_TYPE,EXTN,$(c_opt_extn)))) \
		,\
			$(eval $(3): override c_opt_base	:= $(c_base)) \
			$(eval $(3): override c_opt_extn	:= $(c_type)) \
			$(eval $(3): override TMPL_OUTPUT	:= $(c_type)) \
			$(eval $(3): override EXTN_OUTPUT	:= $(c_type)) \
		) \
	) \
	$(foreach FILE,$(COMPOSER_VARIABLES_LIST),\
		$(if $(2),\
			$(if $(call c_variable,$(c_opt_base),$(c_opt_extn),$(FILE),,1),\
				$(FILE)$(TOKEN)$(subst $(NULL) ,$(TOKEN),$(strip $(if \
					$(call c_variable,$(c_opt_base),$(c_opt_extn),$(FILE)) ,\
					$(call c_variable,$(c_opt_base),$(c_opt_extn),$(FILE)) ,\
					$(NOTHING) \
				)))$(TOKEN)$(call c_variable,$(c_opt_base),$(c_opt_extn),$(FILE),,1) \
			) \
		,\
			$(eval $(3): override $(FILE) := $(strip $(if $(filter c_list,$(FILE)),\
				$(call c_list_match,$(c_opt_base),$(c_opt_extn)) ,\
				$(call c_variable,$(c_opt_base),$(c_opt_extn),$(FILE),$($(>)$(FILE))) \
			))) \
		) \
	) \
	$(if $(2),,\
		$(if $(and \
			$(call c_variable,$(c_opt_base),$(c_opt_extn),c_site,$(c_site)) ,\
			$(filter $(TYPE_$(call PANDOC_FILES_TYPE,EXTN,$(c_opt_extn))),$(TYPE_HTML)) \
		),\
			$(eval $(3): override c_list_file := $(call COMPOSER_TMP_FILE,,$(1))$(COMPOSER_FILEEXT_DEFAULT)) \
		) \
	)

override c_variable = $(strip \
	$(eval override c_var_base := $(notdir $(if $(1),$(1),$(c_base)))) \
	$(eval override c_var_extn := $(notdir $(if $(2),$(2),$(EXTN_OUTPUT)))) \
	$(eval override c_var_mtch := $(if $(3),$(>)$(3))) \
	$(if $(c_var_base),\
		$(eval override c_src_extn := $(if $(c_var_extn),$(c_var_base).$(c_var_extn)$(c_var_mtch))) \
		$(eval override c_src_wild := $(c_var_base).*$(c_var_mtch)) \
		$(if $(filter override,$(origin $(c_src_extn))),$(if $(5),$(c_src_extn),$($(c_src_extn))) ,\
		$(if $(filter override,$(origin $(c_src_wild))),$(if $(5),$(c_src_wild),$($(c_src_wild))) ,\
			$(4) \
		)) \
	,\
		$(4) \
	) \
)

override c_list_file			:=
override c_list_var			= $(call c_variable,$(1),$(2),c_list,$(call c_variable,$(1),$(2),,$(c_list)))
override c_list_var_source		= $(call c_variable,$(1),$(2),c_list,$(call c_variable,$(1),$(2),,,1),1)
override c_list_match = $(strip \
	$(if	$(call c_list_var,$(1),$(2)),\
		$(call c_list_var,$(1),$(2)) \
	,$(if	$(wildcard $(1)$(COMPOSER_FILEEXT)),\
		$(wildcard $(1)$(COMPOSER_FILEEXT)) \
	,$(if	$(wildcard $(1)),\
		$(wildcard $(1)) \
	))) \
)

########################################
## {{{2 Targets
########################################

########################################
### {{{3 Names
########################################

#> update: includes duplicates

#> update: $(DEBUGIT): targets list
#> update: $(TESTING): targets list

override COMPOSER_PANDOC		:= compose

override HELPOUT			:= help
override EXAMPLE			:= template

override HEADERS			:= $(.)headers

override MAKE_DB			:= $(.)make
override LISTING			:= $(.)targets
override NOTHING			:= $(.)null

override DISTRIB			:= $(_)release
override UPGRADE			:= $(_)update
override CREATOR			:= $(_)setup

override DEBUGIT			:= $(_)debug
override TESTING			:= $(_)test

override CHECKIT			:= check
override CONFIGS			:= config
override TARGETS			:= targets
override PROCESS			:= proc

override DOSETUP			:= init
override CONVICT			:= commit
override EXPORTS			:= export

override PUBLISH			:= site
override INSTALL			:= install
override CLEANER			:= clean
override DOITALL			:= all
override SUBDIRS			:= subdirs
override EXTRACT			:= extract
override PRINTER			:= list

override PHANTOM			:= $(.)$(TARGETS)
override DONOTDO			:= $(call /,$(NOTHING))
override DOFORCE			:= force
override TOAFILE			:= file

########################################
### {{{3 Reserved
########################################

#> validate: grep -E -e "[{][{][{][0-9]+" -e "^([#][>])?[.]PHONY[:]" Makefile
#> validate: grep -E "[)]-[a-z]+" Makefile
#> validate: make .targets | sed -r "s|[:].*$||g" | sort -u
override COMPOSER_RESERVED := \
	$(COMPOSER_PANDOC) \
	\
	$(HELPOUT) \
	$(EXAMPLE) \
	\
	$(HEADERS) \
	\
	$(MAKE_DB) \
	$(LISTING) \
	$(NOTHING) \
	\
	$(DISTRIB) \
	$(UPGRADE) \
	$(CREATOR) \
	\
	$(DEBUGIT) \
	$(TESTING) \
	\
	$(CHECKIT) \
	$(CONFIGS) \
	$(TARGETS) \
	$(PROCESS) \
	\
	$(DOSETUP) \
	$(CONVICT) \
	$(EXPORTS) \
	\
	$(PUBLISH) \
	$(INSTALL) \
	$(CLEANER) \
	$(DOITALL) \
	$(SUBDIRS) \
	$(EXTRACT) \
	$(PRINTER) \

override COMPOSER_RESERVED_SKIP := \
	$(COMPOSER_PANDOC) \
	\
	$(HELPOUT) \
	$(EXAMPLE) \
	\
	$(HEADERS) \
	\
	$(MAKE_DB) \
	$(LISTING) \
	$(NOTHING) \
	\
	$(DEBUGIT) \
	$(TESTING) \
	\
	$(SUBDIRS) \

########################################
### {{{3 Recursive
########################################

#> update: COMPOSER_RECURSIVE

override COMPOSER_RECURSIVE := \
	$(EXPORTS) \
	$(PUBLISH) \
	$(INSTALL) \
	$(CLEANER) \
	$(DOITALL) \

########################################
### {{{3 Modifiers
########################################

#>$(if $(filter $(1)-$(2)%,$(MAKECMDGOALS)),
override define COMPOSER_RESERVED_DOITALL =
$(if $(filter $(1)-$(2),$(MAKECMDGOALS)),\
	$(eval export override COMPOSER_DOITALL_$(1) := $(2)) \
)
.PHONY: $(1)-$(2)
$(1)-$(2): $(1)
$(1)-$(2):
	@$$(ECHO) ""
endef

$(foreach FILE,\
	$(filter-out $(COMPOSER_RESERVED_SKIP),$(COMPOSER_RESERVED)),\
	$(foreach MOD,\
		$(DOITALL) \
		$(DOFORCE) \
		,\
		$(eval $(call COMPOSER_RESERVED_DOITALL,$(FILE),$(MOD))) \
	) \
)
$(eval $(call COMPOSER_RESERVED_DOITALL,$(EXAMPLE)$(.)yml,$(DOITALL)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(HEADERS)-$(EXAMPLE),$(DOITALL)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(DISTRIB),$(TESTING)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(UPGRADE),$(PRINTER)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(CHECKIT),$(HELPOUT)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(PUBLISH)-$(PRINTER),$(DOITALL)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(PUBLISH)-$(PRINTER),$(PRINTER)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(PUBLISH)-$(PRINTER),$(DONOTDO)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(PUBLISH)-$(EXAMPLE),$(TESTING)))
$(eval $(call COMPOSER_RESERVED_DOITALL,$(PUBLISH)-$(EXAMPLE),$(CONFIGS)))

override COMPOSER_RESERVED_DOITALL_ENV = \
	$(if $(and \
		$(filter	$(origin COMPOSER_DOITALL_$(1)),undefined) ,\
		$(filter-out	$(origin COMPOSER_DOITALL_$(call /,$(1))),undefined) \
	),\
		$(eval export override COMPOSER_DOITALL_$(1) := $(COMPOSER_DOITALL_$(call /,$(1)))) \
	)

$(eval $(call COMPOSER_RESERVED_DOITALL_ENV,$(DEBUGIT)))
$(eval $(call COMPOSER_RESERVED_DOITALL_ENV,$(TESTING)))

########################################
## {{{2 YAML / Publish
########################################

#> COMPOSER_YML_DATA > $(PUBLISH)-cache > $(PUBLISH)-library > COMPOSER_LIBRARY_AUTO_UPDATE

########################################
### {{{3 YAML Configuration
########################################

#WORKING:FIX:FORMAT
#	remove "_" underscores from the few keys that have them
#		auto_update needs some thought for a new name...
#		might be worth keeping the variables/values the same...?

#> update: title / date / metalist:*

override COMPOSER_YML_DATA_SKEL_COMMENT	:= 3

#>$(PUBLISH_METATAGS): {
#>  title:				"$(PUBLISH_METATAGS_TITLE)",
#>  display:				"$(PUBLISH_METATAGS_DISPLAY)",
#>  empty:				"$(PUBLISH_METATAGS_EMPTY)",
#>},
override define COMPOSER_YML_DATA_SKEL =
{ variables: {
  title-prefix:				$(KEY_NULL),

  $(PUBLISH)-config: {
    metadata: {
      homepage:				$(KEY_NULL),
      description:			$(KEY_NULL),
    },

    navbars: {
      brand:				$(KEY_NULL),
      search: {
        name:				$(KEY_NULL),
        site:				$(KEY_NULL),
        call:				$(KEY_NULL),
        form:				$(KEY_NULL),
      },
      copyright:			$(KEY_NULL),
      $(COMPOSER_TINYNAME):				$(PUBLISH_COMPOSER),
    },
    pages: {
      css_overlay:			$(PUBLISH_CSS_OVERLAY),
      copy_protect:			$(PUBLISH_COPY_PROTECT),
      header:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_HEADER),1) ],
      footer:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_FOOTER),1) ],
    },
    cols: {
      break:				$(PUBLISH_COLS_BREAK),
      scroll:				$(PUBLISH_COLS_SCROLL),
      order:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_ORDER),1) ],
      reorder:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_REORDER),1) ],
      size:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_SIZE),1) ],
      resize:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_RESIZE),1) ],
    },
    dates: {
      parse:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_DATES_PARSE),1,1) ],
      display:				"$(PUBLISH_DATES_DISPLAY)",
      library:				"$(PUBLISH_DATES_LIBRARY)",
      timezone:				"$(PUBLISH_DATES_TIMEZONE)",
    },
  },

  $(PUBLISH)-helpers: {
    metainfo: {
      display:				"$(PUBLISH_METAINFO_DISPLAY)",
      empty:				"$(PUBLISH_METAINFO_EMPTY)",
    },
    metalist: {
      $(PUBLISH_METATITL): {
        title:				"$(PUBLISH_METATITL_TITLE)",
        display:			"$(PUBLISH_METATITL_DISPLAY)",
        empty:				"$(PUBLISH_METATITL_EMPTY)",
      },
      $(PUBLISH_METADESC): {
        title:				"$(PUBLISH_METADESC_TITLE)",
        display:			"$(PUBLISH_METADESC_DISPLAY)",
        empty:				"$(PUBLISH_METADESC_EMPTY)",
      },
      $(PUBLISH_METADATE): {
        title:				"$(PUBLISH_METADATE_TITLE)",
        display:			"$(PUBLISH_METADATE_DISPLAY)",
        empty:				"$(PUBLISH_METADATE_EMPTY)",
      },
      $(PUBLISH_METAAUTH): {
        title:				"$(PUBLISH_METAAUTH_TITLE)",
        display:			"$(PUBLISH_METAAUTH_DISPLAY)",
        empty:				"$(PUBLISH_METAAUTH_EMPTY)",
      },
    },
    readtime: {
      display:				"$(PUBLISH_READTIME_DISPLAY)",
      wpm:				$(PUBLISH_READTIME_WPM),
    },
    redirect: {
      title:				"$(PUBLISH_REDIRECT_TITLE)",
      display:				"$(PUBLISH_REDIRECT_DISPLAY)",
      exclude:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_REDIRECT_EXCLUDE),1,1) ],
      time:				$(PUBLISH_REDIRECT_TIME),
    },
  },

  $(PUBLISH)-library: {
    folder: {
      name:				"$(LIBRARY_FOLDER)",
      auto_update:			$(LIBRARY_AUTO_UPDATE),
    },
    pages: {
      append:				[ $(call COMPOSER_YML_ARRAY,$(LIBRARY_APPEND),1) ],
    },
    digest: {
      title:				"$(LIBRARY_DIGEST_TITLE)",
      continue:				"$(LIBRARY_DIGEST_CONTINUE)",
      permalink:			"$(LIBRARY_DIGEST_PERMALINK)",
      chars:				$(LIBRARY_DIGEST_CHARS),
      count:				$(LIBRARY_DIGEST_COUNT),
      expanded:				$(LIBRARY_DIGEST_EXPANDED),
      spacer:				$(LIBRARY_DIGEST_SPACER),
    },
    lists: {
      expanded:				$(LIBRARY_LISTS_EXPANDED),
      spacer:				$(LIBRARY_LISTS_SPACER),
    },
    sitemap: {
      title:				"$(LIBRARY_SITEMAP_TITLE)",
      exclude:				[ $(call COMPOSER_YML_ARRAY,$(LIBRARY_SITEMAP_EXCLUDE),1,1) ],
      expanded:				$(LIBRARY_SITEMAP_EXPANDED),
      spacer:				$(LIBRARY_SITEMAP_SPACER),
    },
  },

  $(PUBLISH)-nav-top:				$(KEY_NULL),
  $(PUBLISH)-nav-bottom:			$(KEY_NULL),
  $(PUBLISH)-nav-left:			$(KEY_NULL),
  $(PUBLISH)-nav-right:			$(KEY_NULL),

  $(PUBLISH)-info-top:			$(KEY_NULL),
  $(PUBLISH)-info-bottom:			$(KEY_NULL),
}}
endef

override define COMPOSER_YML_DATA_SKEL_METALIST =
$(foreach FILE,$(COMPOSER_YML_DATA_METALIST),$(call NEWLINE)  $(FILE):$(if $(filter $(FILE),description),,	)			{ $(KEY_NULL): [], $(KEY_FALSE): [], $(KEY_TRUE): [] },)
endef

########################################
### {{{3 YAML Macros
########################################

#> update: COMPOSER_YML_DATA_VAL
override COMPOSER_YML_DATA_VAL = $(shell \
	$(ECHO) '$(call YQ_EVAL_DATA_FORMAT,$(COMPOSER_YML_DATA))' \
	| $(YQ_WRITE) ".variables.$(PUBLISH)-$(1)" \
	| $(call COMPOSER_YML_DATA_PARSE,$(2),$(3)) \
)

#> update: COMPOSER_YML_DATA_PARSE
#> update: join(.*)
override COMPOSER_YML_DATA_PARSE = \
	$(SED) \
		-e "/^$$/d" \
		-e "/^[{[][]}]$$/d" \
		-e "/^.*[\"\'][\"\'].*[:].*[{[][]}].*$$/d" \
		-e "/^$(KEY_NULL)$$/d" \
		$(foreach FILE,$(3),\
			-e "/^$(FILE)$$/d" \
		) \
	$(if $(2),\
		| $(YQ_WRITE) "[] + . | join(\"$(2)\")" \
	) \
	| $(SED) \
		-e "/^$(KEY_NULL)$$/d" \
		$(foreach FILE,$(3),\
			-e "/^$(FILE)$$/d" \
		) \
		$(if $(filter $(1),$(SPECIAL_VAL)),\
			-e "s|$(PUBLISH_CMD_ROOT)|$(COMPOSER_ROOT)|g" \
		,$(if $(1),\
			-e "s|$(PUBLISH_CMD_ROOT)|$(COMPOSER_ROOT_PATH)|g" \
			-e "s|$(COMPOSER_ROOT_REGEX)|$(COMPOSER_ROOT_PATH)|g" \
		))

#> update: COMPOSER_DOCOLOR.*COMPOSER_NOCOLOR
override COMPOSER_YML_ARRAY = \
	$(subst $(TOKEN), ,$(strip \
		$(if $(and $(2),$(COMPOSER_DOCOLOR)),$(eval $(call COMPOSER_NOCOLOR))) \
		$(subst $(HTML_SPACE),$(_N)$(COMMA)$(_D) $(NULL),$(patsubst %$(HTML_SPACE),%,$(subst $(NULL) ,,$(foreach FILE,$(1),$(if $(3),$(_N)")$(_M)$(FILE)$(if $(3),$(_N)")$(_D)$(HTML_SPACE))))) \
		$(if $(and $(2),$(COMPOSER_DOCOLOR)),$(eval $(call COMPOSER_COLOR))) \
	))

########################################
### {{{3 Caches
########################################

override $(PUBLISH)-cache-root		:= $(COMPOSER_TMP)/$(PUBLISH)-cache
override $(PUBLISH)-cache		:= $($(PUBLISH)-cache-root)

#> update: WILDCARD_YML
#> update: $(COMPOSER_LIBRARY): $($(PUBLISH)-cache): $(COMPOSER_YML_DATA): $(COMPOSER_YML_LIST_FILE)
ifneq ($(c_base),)
override COMPOSER_YML_LIST_FILE		:= $(call PANDOC_FILES_OVERRIDE,,$(c_base).$(EXTN_OUTPUT),yml)
ifneq ($(COMPOSER_YML_LIST_FILE),)
override $(PUBLISH)-cache		:= $($(PUBLISH)-cache-root)$(_)$(notdir $(c_base)).$(EXTN_OUTPUT)
endif
endif

override $(PUBLISH)-caches-begin := \
	nav-top \
	row-begin \
	nav-left \
	column-begin \

override $(PUBLISH)-caches-end := \
	column-end \
	nav-right \
	row-end \
	nav-bottom \

override $(PUBLISH)-caches := \
	$(foreach FILE,\
		$($(PUBLISH)-caches-begin) \
		$($(PUBLISH)-caches-end) \
		,\
		$($(PUBLISH)-cache).$(FILE).$(EXTN_HTML) \
	)

########################################
### {{{3 Library
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)
#> update: library.folder
ifneq ($(COMPOSER_YML_LIST),)
override COMPOSER_LIBRARY_DIR		:=
$(foreach FILE,$(COMPOSER_YML_LIST),\
$(if $(wildcard $(FILE)),\
	$(eval override COMPOSER_LIBRARY_DIR := $(shell \
		$(YQ_WRITE) ".variables.$(PUBLISH)-library.folder.name" $(FILE) \
		| $(call COMPOSER_YML_DATA_PARSE) \
	)) \
	$(if $(COMPOSER_LIBRARY_DIR),\
		$(if $(filter $(COMPOSER_LIBRARY_DIR),$(NOTHING)),\
			$(eval override COMPOSER_LIBRARY_ROOT	:=) \
			$(eval override COMPOSER_LIBRARY	:=) \
		,\
			$(eval override COMPOSER_LIBRARY_ROOT	:= $(abspath $(dir $(FILE)))) \
			$(eval override COMPOSER_LIBRARY	:= $(COMPOSER_LIBRARY_ROOT)/$(notdir $(COMPOSER_LIBRARY_DIR))) \
		) \
	) \
))
endif

ifeq ($(COMPOSER_LIBRARY_ROOT),$(COMPOSER_DIR))
override COMPOSER_LIBRARY_ROOT		:= $(COMPOSER_ROOT)
override COMPOSER_LIBRARY		:= $(COMPOSER_LIBRARY_ROOT)/$(notdir $(COMPOSER_LIBRARY))
endif

override $(PUBLISH)-library		:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/$(PUBLISH)-library
override $(PUBLISH)-library-metadata	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/_metadata.yml
override $(PUBLISH)-library-index	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/_index.yml
override $(PUBLISH)-library-feed	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/_feed.yml
override $(PUBLISH)-library-feed-rss	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/rss.xml
override $(PUBLISH)-library-feed-atom	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/atom.xml
override $(PUBLISH)-library-digest	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/digest$(COMPOSER_FILEEXT_DEFAULT)
override $(PUBLISH)-library-digest-src	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/digest-include$(COMPOSER_FILEEXT_SPECIAL)
override $(PUBLISH)-library-digest-dir	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/digest
override $(PUBLISH)-library-sitemap	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/sitemap$(COMPOSER_FILEEXT_DEFAULT)
override $(PUBLISH)-library-sitemap-src	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/sitemap-include$(COMPOSER_FILEEXT_SPECIAL)
override $(PUBLISH)-library-sitemap-dir	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/sitemap
override $(PUBLISH)-library-append	:= $(if $(COMPOSER_LIBRARY),$(COMPOSER_LIBRARY),$(COMPOSER_ROOT)/$(notdir $(COMPOSER_TMP)))/$(PUBLISH)-append$(COMPOSER_FILEEXT_SPECIAL)

override define $(PUBLISH)-library-append-src =
$(PUBLISH_CMD_BEG) break $(PUBLISH_CMD_END)
endef

########################################
### {{{3 YAML Data
########################################

override COMPOSER_YML_DATA		:= $(strip $(call COMPOSER_YML_DATA_SKEL))
ifneq ($(COMPOSER_YML_LIST),)
override COMPOSER_YML_DATA		:= $(shell $(call YQ_EVAL_DATA,$(COMPOSER_YML_DATA),$(COMPOSER_YML_LIST)))
endif

#> update: WILDCARD_YML
ifneq ($(c_base),)
override COMPOSER_YML_LIST_FILE		:= $(call PANDOC_FILES_OVERRIDE,,$(c_base).$(EXTN_OUTPUT),yml)
$(if $(COMPOSER_DEBUGIT_ALL),$(info #> WILDCARD_YML			[$(COMPOSER_YML_LIST_FILE)]))
ifneq ($(COMPOSER_YML_LIST_FILE),)
$(if $(COMPOSER_DEBUGIT_ALL),$(info #> INCLUDE_YML			[$(COMPOSER_YML_LIST_FILE)]))
override COMPOSER_YML_LIST		:= $(strip $(COMPOSER_YML_LIST) $(COMPOSER_YML_LIST_FILE))
$(if $(COMPOSER_DEBUGIT_ALL),$(info #> COMPOSER_YML_LIST		[$(COMPOSER_YML_LIST)]))
override COMPOSER_YML_DATA		:= $(shell $(call YQ_EVAL_DATA,$(COMPOSER_YML_DATA),$(COMPOSER_YML_LIST_FILE)))
endif
endif

#WORKING:FIX:TESTING:CLIST
#> update: $(CONFIGS)$(.)COMPOSER_.*
ifneq ($(COMPOSER_LIBRARY),)
ifneq ($(COMPOSER_LIBRARY),$(CURDIR))
ifneq ($(COMPOSER_LIBRARY_ROOT),$(CURDIR))
override COMPOSER_YML_DATA		:= $(shell $(call YQ_EVAL_DATA,$(COMPOSER_YML_DATA),$(shell $(call ENV_MAKE) --directory $(COMPOSER_LIBRARY_ROOT) $(CONFIGS)$(.)COMPOSER_YML_LIST),library))
endif
endif
endif

#>override COMPOSER_YML_DATA		:= $(call YQ_EVAL_DATA_FORMAT,$(COMPOSER_YML_DATA))

#> update: title / date / metalist:*
override COMPOSER_YML_DATA_METALIST = $(shell \
	$(ECHO) '$(call COMPOSER_YML_DATA_VAL,helpers.metalist)' \
	| $(YQ_WRITE) "keys | .[]" \
	| $(call COMPOSER_YML_DATA_PARSE) \
)

#######################################
### {{{3 Build Script
########################################

override PUBLISH_CMD_ROOT		:= <$(COMPOSER_TINYNAME)_root>
override PUBLISH_CMD_BEG		:= <!-- $(COMPOSER_TINYNAME) $(MARKER)
#>override PUBLISH_CMD_END		:= $(MARKER) -->
override PUBLISH_CMD_END		:= -->

override COMPOSER_ROOT_PATH		:=
override COMPOSER_LIBRARY_PATH		:=
ifneq ($(c_site),)
override COMPOSER_ROOT_PATH		:= $(shell $(REALPATH) $(CURDIR) $(COMPOSER_ROOT))
ifneq ($(COMPOSER_LIBRARY),)
override COMPOSER_LIBRARY_PATH		:= $(shell $(REALPATH) $(CURDIR) $(COMPOSER_LIBRARY))
endif
endif

override PUBLISH_SH_GLOBAL := \
	COMPOSER_TINYNAME \
	COMPOSER_HOMEPAGE \
	CREATED_TAGLINE \
	COMPOSER_CMS \
	$(TOKEN) \
	\
	SPECIAL_VAL \
	DEPTH_MAX \
	$(TOKEN) \
	\
	MARKER \
	DIVIDE \
	EXPAND \
	TOKEN \
	$(TOKEN) \
	\
	MENU_SELF \
	$(TOKEN) \
	\
	KEY_META \
	KEY_DATE \
	KEY_DATE_PARSE \
	KEY_DATE_LIBRARY \
	KEY_NULL \
	KEY_FALSE \
	KEY_TRUE \
	$(TOKEN) \
	\
	HTML_SPACE \
	HTML_BREAK \
	HTML_HIDE \
	$(TOKEN) \
	\
	PUBLISH_DATES_FORMAT_INTERNAL \
	PUBLISH_DATES_FORMAT_PANDOC \
	PUBLISH_DATES_TIMEZONE_FORMAT \
	PUBLISH_DATES_TIMEZONE_DEFAULT \
	$(TOKEN) \
	\
	DISPLAY_SHOW_DEFAULT \
	$(TOKEN) \
	\
	EXTN_HTML \
	$(TOKEN) \
	\
	SED_ESCAPE_LIST \
	$(TOKEN) \
	\
	PUBLISH_CMD_ROOT \
	PUBLISH_CMD_BEG \
	PUBLISH_CMD_END \

override PUBLISH_SH_LOCAL := \
	COMPOSER_FILEEXT \
	$(TOKEN) \
	\
	SED \
	$(TOKEN) \
	\
	CAT \
	ECHO \
	EXPR \
	HEAD \
	PRINTF \
	SORT_NUM \
	TR \
	$(TOKEN) \
	\
	YQ_WRITE \
	YQ_WRITE_FILE \
	COMPOSER_YML_DATA \
	COMPOSER_YML_DATA_METALIST \
	$(TOKEN) \
	\
	COMPOSER_DIR \
	COMPOSER_ROOT \
	COMPOSER_ROOT_REGEX \
	COMPOSER_ROOT_PATH \
	COMPOSER_LIBRARY_PATH \
	COMPOSER_LIBRARY_METADATA \
	COMPOSER_LIBRARY_INDEX \

#>		$(filter-out $(TOKEN),$(PUBLISH_SH_GLOBAL))
override PUBLISH_SH_RUN = \
	$(foreach FILE,\
		$(filter-out $(TOKEN),$(PUBLISH_SH_LOCAL)) \
		,\
		$(if $(filter $(FILE),YQ_WRITE),			$(FILE)="$(subst ",,$($(FILE)))" ,\
		$(if $(filter $(FILE),YQ_WRITE_FILE),			$(FILE)="$(subst ",,$($(FILE)))" ,\
		$(if $(filter $(FILE),COMPOSER_YML_DATA),		$(FILE)='$(call YQ_EVAL_DATA_FORMAT,$($(FILE)))' ,\
		$(if $(filter $(FILE),COMPOSER_LIBRARY_METADATA),	$(FILE)="$($(PUBLISH)-library-metadata)" ,\
		$(if $(filter $(FILE),COMPOSER_LIBRARY_INDEX),		$(FILE)="$($(PUBLISH)-library-index)" ,\
		$(FILE)="$($(FILE))" \
		))))) \
	) \
	COMPOSER_FILE="$(1)" \
	$(BASH) -e $(if $(COMPOSER_DEBUGIT_ALL),-x) $(CUSTOM_PUBLISH_SH)

override PUBLISH_SH_HELPERS := \
	metainfo \
	$(addprefix metalist-,$(COMPOSER_YML_DATA_METALIST)) \
	contents \
	readtime \

########################################
### {{{3 Example Site
########################################

override PUBLISH_ROOT			:= $(CURDIR)/_$(PUBLISH)
#>override PUBLISH_ROOT_TESTING		:= $(PUBLISH_ROOT)/_$(call /,$(TESTING))
override PUBLISH_ROOT_TESTING		:= $(PUBLISH_ROOT).$(call /,$(TESTING))
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
override PUBLISH_ROOT			:= $(PUBLISH_ROOT_TESTING)
endif

override PUBLISH_INDEX			:= index
#>override PUBLISH_OUT_README		:= $(PUBLISH_CMD_ROOT)/../$(OUT_README).$(PUBLISH).$(EXTN_HTML)
override PUBLISH_OUT_README		:= $(PUBLISH_CMD_ROOT)/../$(PUBLISH_INDEX).$(EXTN_HTML)

override PUBLISH_REDIRECT_FILE		:= redirect
override PUBLISH_SITEMAP_FILE		:= sitemap

#> update: $(PUBLISH)-library-sort-yq
#> update: PUBLISH_DATES_PARSE [4] = PUBLISH_PAGES_DATE_FORMAT
override PUBLISH_PAGES_YEARS		:= 2024 2025 2026
override PUBLISH_PAGES_DATE		:= -01-01
override PUBLISH_PAGES_DATE_FORMAT	:= +%B %e, %Y %l:%M %p %Z %:z
override PUBLISH_PAGES_NUMS		:= 0 1 2 3 4 5 6 7 8 9
override PUBLISH_PAGES_JOIN		:= +$(EXAMPLE)_

override PUBLISH_BOOTSTRAP_SRC		:= site/src/content/docs
override PUBLISH_BOOTSTRAP_DST		:= getting-started about
override PUBLISH_BOOTSTRAP_FILEEXT	:= .mdx
override PUBLISH_BOOTSTRAP_IGNORES	:= contents
override PUBLISH_DIRS := \
	. \
	$(DONOTDO) \
	$(CONFIGS) \
	$(notdir $(PANDOC_DIR)) \
	$(notdir $(BOOTSTRAP_DIR))/$(word 1,$(PUBLISH_BOOTSTRAP_DST)) \

override PUBLISH_FILES := \
	$(PUBLISH_INDEX).$(EXTN_HTML) \
	$(word 2,$(PUBLISH_DIRS))/$(PUBLISH_INDEX).$(EXTN_HTML) \
	$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_INDEX).$(EXTN_HTML) \
	$(word 4,$(PUBLISH_DIRS))/MANUAL.$(EXTN_HTML) \
	$(word 5,$(PUBLISH_DIRS))/introduction.$(EXTN_HTML) \

override PUBLISH_EXAMPLE		:= $(patsubst ./%,%,$(word 1,$(PUBLISH_DIRS))/examples)
override PUBLISH_PAGEDIR		:= $(patsubst ./%,%,$(word 3,$(PUBLISH_DIRS))/pages)
override PUBLISH_PAGEONE		:= $(patsubst ./%,%,$(PUBLISH_PAGEDIR)/$(word 1,$(PUBLISH_PAGES_YEARS))$(PUBLISH_PAGES_DATE)$(PUBLISH_PAGES_JOIN)$(word 1,$(PUBLISH_PAGES_NUMS)))
override PUBLISH_SHOWDIR		:= $(patsubst ./%,%,$(word 1,$(PUBLISH_DIRS))/themes)

override PUBLISH_LIBRARY		:= $(patsubst ./%,%,$(word 1,$(PUBLISH_DIRS))/$(LIBRARY_FOLDER_ALT))
override PUBLISH_LIBRARY_ALT		:= $(patsubst ./%,%,$(word 3,$(PUBLISH_DIRS))/$(LIBRARY_FOLDER_ALT)-$(CONFIGS))
override PUBLISH_INCLUDE		:= $(patsubst ./%,%,$(word 1,$(PUBLISH_DIRS))/$(PUBLISH_INDEX)-digest)
override PUBLISH_INCLUDE_ALT		:= $(patsubst ./%,%,$(word 3,$(PUBLISH_DIRS))/$(notdir $(PUBLISH_INCLUDE)))
override PUBLISH_SITEMAP		:= $(patsubst ./%,%,$(word 1,$(PUBLISH_DIRS))/$(PUBLISH_SITEMAP_FILE))
override PUBLISH_SITEMAP_ALT		:= $(patsubst ./%,%,$(word 3,$(PUBLISH_DIRS))/$(notdir $(PUBLISH_SITEMAP)))
override PUBLISH_LIBRARY_ITEM		= $(patsubst %$(COMPOSER_FILEEXT_DEFAULT),%.$(EXTN_HTML),$(notdir $($(PUBLISH)-library-$(1))))

override PUBLISH_DIRS_CONFIGS := \
	$(COMPOSER_CMS) \
	$(PUBLISH_DIRS) \
	$(notdir $(BOOTSTRAP_DIR)) \
	$(PUBLISH_PAGEDIR) \
	$(PUBLISH_SHOWDIR) \

#> $(PUBLISH_SHOWDIR) > $(PUBLISH_INCLUDE)
override PUBLISH_DIRS_DEBUGIT := \
	$(word 1,$(PUBLISH_FILES)) \
	$(PUBLISH_EXAMPLE).$(EXTN_HTML) \

#WORKING:DOCS
#	$(word 1,$(PUBLISH_FILES)) \
#	$(word 2,$(PUBLISH_FILES)) \
#	$(word 3,$(PUBLISH_FILES)) \
#	$(word 4,$(PUBLISH_FILES)) \
#	$(word 5,$(PUBLISH_FILES)) \
#	$(PUBLISH_EXAMPLE).$(EXTN_HTML) \
#	$(PUBLISH_PAGEDIR).$(EXTN_HTML) \
#	$(PUBLISH_PAGEONE).$(EXTN_HTML) \
#	$(PUBLISH_INCLUDE).$(EXTN_HTML) \
#	$(PUBLISH_INCLUDE_ALT).$(EXTN_HTML) \
#	$(PUBLISH_SITEMAP).$(EXTN_HTML) \
#	$(PUBLISH_SITEMAP_ALT).$(EXTN_HTML) \
#	$(PUBLISH_SHOWDIR)/$(PUBLISH) \

#> $(PUBLISH)-$(PRINTER)-$(DOITALL) > $(PUBLISH)-$(PRINTER)-$(PRINTER)
override PUBLISH_DIRS_PRINTER := \
	$(PUBLISH)-$(PRINTER)$(.)metadata \
	$(PUBLISH)-$(PRINTER)$(.)index \
	$(PUBLISH)-$(PRINTER) \
	$(PUBLISH)-$(PRINTER)-$(PRINTER) \
	$(PUBLISH)-$(PRINTER)-$(DOITALL) \
	$(PUBLISH)-$(PRINTER)-$(DONOTDO) \

override PUBLISH_DIRS_PRINTER_LIST := \
	$(TOKEN) \
	$(subst $(NULL) ,$(TOKEN),$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_DEFAULT)) \
	$(subst $(NULL) ,$(TOKEN),$(notdir $(PUBLISH_INCLUDE))$(COMPOSER_FILEEXT_DEFAULT)) \
	$(subst $(NULL) ,$(TOKEN),$(COMPOSER_COMPOSER)) \
	$(subst $(NULL) ,$(TOKEN),Tag 0) \
	$(subst $(NULL) ,$(TOKEN),MANUAL.md) \
	$(subst $(NULL) ,$(TOKEN),John MacFarlane) \
	$(subst $(NULL) ,$(TOKEN),$(KEY_NULL)) \
	$(subst $(NULL) ,$(TOKEN),$(KEY_FALSE)) \
	$(subst $(NULL) ,$(TOKEN),$(KEY_TRUE)) \

########################################
## {{{2 Filesystem
########################################

########################################
### {{{3 Setup
########################################

override COMPOSER_HIDDEN_LIST		:= $(.)* $(_)*
override COMPOSER_HIDDEN_EXCLUDE	:=
ifeq ($(abspath $(dir $(COMPOSER_DIR))),$(CURDIR))
override COMPOSER_HIDDEN_EXCLUDE	+= $(notdir $(COMPOSER_DIR))
endif
ifeq ($(abspath $(dir $(COMPOSER_EXPORT))),$(CURDIR))
override COMPOSER_HIDDEN_EXCLUDE	+= $(notdir $(COMPOSER_EXPORT))
endif
override COMPOSER_HIDDEN_FILES		:= $(COMPOSER_HIDDEN_EXCLUDE) $(COMPOSER_HIDDEN_LIST)

override COMPOSER_ROOT_REGEX		:= $(shell $(ECHO) "$(COMPOSER_ROOT)"		| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g")
override COMPOSER_EXPORT_REGEX		:= $(shell $(ECHO) "$(COMPOSER_EXPORT)"		| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g")
override COMPOSER_LIBRARY_ROOT_REGEX	:= $(shell $(ECHO) "$(COMPOSER_LIBRARY_ROOT)"	| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g")

override COMPOSER_CONTENTS		:= $(sort $(filter-out . ..,$(wildcard .* *)))
override COMPOSER_CONTENTS_DIRS		:= $(patsubst %/.,%,$(wildcard $(addsuffix /.,$(COMPOSER_CONTENTS))))
override COMPOSER_CONTENTS_FILES	:= $(filter-out $(COMPOSER_CONTENTS_DIRS),$(COMPOSER_CONTENTS))
override COMPOSER_CONTENTS_FILEEXT	:= $(filter %$(COMPOSER_FILEEXT),$(filter-out %.$(EXTN_OUTPUT),$(COMPOSER_CONTENTS_FILES)))

override COMPOSER_TARGETS_DEFAULT	:= $(filter-out $(subst *,%,$(COMPOSER_HIDDEN_FILES)),$(patsubst %$(COMPOSER_FILEEXT),%.$(EXTN_OUTPUT),$(COMPOSER_CONTENTS_FILEEXT)))
override COMPOSER_SUBDIRS_DEFAULT	:= $(filter-out $(subst *,%,$(COMPOSER_HIDDEN_FILES)),$(COMPOSER_CONTENTS_DIRS))
override COMPOSER_EXPORTS_DEFAULT	:= $(foreach TYPE,$(TYPE_TARGETS_LIST),*.$(EXTN_$(TYPE)))
override COMPOSER_IGNORES_DEFAULT	:= $(COMPOSER_HIDDEN_FILES)

########################################
### {{{3 Macros
########################################

########################################
#### {{{4 $(COMPOSER_PHANTOM)
########################################

override COMPOSER_PHANTOM = $(strip \
	$(if $(filter		$(PHANTOM)%,$($(1))),\
		$(patsubst	$(PHANTOM)%,$($(1)_DEFAULT),$(filter-out $($(1)_DEFAULT),$($(1)))) \
	,\
		$($(1)) \
	) \
)

########################################
#### {{{4 $(COMPOSER_FILTERS)
########################################

#> update: COMPOSER_TARGETS.*=
#> update: COMPOSER_SUBDIRS.*=

override COMPOSER_FILTERS = $(strip \
	$(filter \
		$(if $(filter \
			COMPOSER_IGNORES% \
			,\
			$(1) \
		),,\
			$(subst *,%,$(COMPOSER_HIDDEN_EXCLUDE)) \
		) \
		$(if $(filter \
			COMPOSER_TARGETS% \
			COMPOSER_SUBDIRS% \
			,\
			$(1) \
		),\
			$(subst *,%,$(COMPOSER_IGNORES)) \
		) \
		$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
			%-$(RECURSIVE) \
		) \
		$(NOTHING)% \
		$(PHANTOM)% \
	,\
		$($(1)) \
	) \
)

########################################
#### {{{4 $(COMPOSER_LISTING)
########################################

override COMPOSER_LISTING = $(strip \
	$(filter-out \
		$(filter-out	$(subst *,%,$($(1)_CONFIGS)),\
		$(filter	$(subst *,%,$(COMPOSER_HIDDEN_LIST)),\
				$(COMPOSER_IGNORES_$(2)) \
		)) \
		$(filter-out	$(subst *,%,$(COMPOSER_HIDDEN_LIST)),\
				$(COMPOSER_IGNORES_$(2)) \
		) \
	,\
		$($(1)_$(2)) \
	) \
)

########################################
### {{{3 Configuration
########################################

#> update: COMPOSER_TARGETS.*=
#> update: COMPOSER_SUBDIRS.*=

override COMPOSER_TARGETS_CONFIGS	:= $(COMPOSER_TARGETS)
override COMPOSER_SUBDIRS_CONFIGS	:= $(COMPOSER_SUBDIRS)
override COMPOSER_EXPORTS_CONFIGS	:= $(COMPOSER_EXPORTS)
override COMPOSER_IGNORES_CONFIGS	:= $(COMPOSER_IGNORES)

ifeq ($(COMPOSER_TARGETS),)
override COMPOSER_TARGETS		:= $(COMPOSER_TARGETS_DEFAULT)
endif
ifeq ($(COMPOSER_SUBDIRS),)
override COMPOSER_SUBDIRS		:= $(COMPOSER_SUBDIRS_DEFAULT)
endif
ifeq ($(COMPOSER_EXPORTS),)
override COMPOSER_EXPORTS		:= $(COMPOSER_EXPORTS_DEFAULT)
endif
#>ifeq ($(COMPOSER_IGNORES),)
override COMPOSER_IGNORES		:= $(COMPOSER_IGNORES_DEFAULT)
override COMPOSER_IGNORES		+= $(filter-out $(COMPOSER_IGNORES_DEFAULT),$(COMPOSER_IGNORES_CONFIGS))
#>endif

override COMPOSER_TARGETS		:= $(call COMPOSER_PHANTOM,COMPOSER_TARGETS)
override COMPOSER_SUBDIRS		:= $(call COMPOSER_PHANTOM,COMPOSER_SUBDIRS)
override COMPOSER_EXPORTS		:= $(call COMPOSER_PHANTOM,COMPOSER_EXPORTS)
override COMPOSER_IGNORES		:= $(call COMPOSER_PHANTOM,COMPOSER_IGNORES)

override COMPOSER_TARGETS		:= $(filter-out $(call COMPOSER_FILTERS,COMPOSER_TARGETS),$(COMPOSER_TARGETS))
override COMPOSER_SUBDIRS		:= $(filter-out $(call COMPOSER_FILTERS,COMPOSER_SUBDIRS),$(COMPOSER_SUBDIRS))
override COMPOSER_EXPORTS		:= $(filter-out $(call COMPOSER_FILTERS,COMPOSER_EXPORTS),$(COMPOSER_EXPORTS))
override COMPOSER_IGNORES		:= $(filter-out $(call COMPOSER_FILTERS,COMPOSER_IGNORES),$(COMPOSER_IGNORES))

#> update: $(CONFIGS)-$(TARGETS)

override COMPOSER_TARGETS_LISTING	:= $(filter $(COMPOSER_TARGETS),$(COMPOSER_CONTENTS_FILES))
override COMPOSER_SUBDIRS_LISTING	:= $(filter $(COMPOSER_SUBDIRS),$(COMPOSER_CONTENTS_DIRS))
override COMPOSER_EXPORTS_LISTING	:= $(filter $(subst *,%,$(COMPOSER_EXPORTS)),$(COMPOSER_CONTENTS_FILES))
override COMPOSER_EXPORTS_FILEEXT	:= $(filter           %                     ,$(COMPOSER_CONTENTS_FILEEXT))
override COMPOSER_IGNORES_LISTING	:= $(filter $(subst *,%,$(COMPOSER_IGNORES)),$(COMPOSER_CONTENTS))
override COMPOSER_IGNORES_FILEEXT	:= $(filter $(subst *,%,$(COMPOSER_IGNORES)),$(COMPOSER_CONTENTS_FILEEXT))

override COMPOSER_EXPORTS_LISTING	:= $(call COMPOSER_LISTING,COMPOSER_EXPORTS,LISTING)
override COMPOSER_EXPORTS_FILEEXT	:= $(call COMPOSER_LISTING,COMPOSER_EXPORTS,FILEEXT)

########################################
## {{{2 Testing
########################################

#> update: $(TESTING_DIR).*$(COMPOSER_ROOT)
ifeq ($(notdir $(COMPOSER_ROOT)),$(notdir $(TESTING_DIR)))
override TESTING_DIR			:= $(COMPOSER_ROOT)
endif
ifeq ($(notdir $(abspath $(dir $(COMPOSER_ROOT)))),$(notdir $(TESTING_DIR)))
override TESTING_DIR			:= $(abspath $(dir $(COMPOSER_ROOT)))
endif

override TESTING_MAKEFILE		:= $(TESTING_DIR)/$(COMPOSER_CMS)/$(MAKEFILE)
override TESTING_LOGFILE		= $(notdir $(COMPOSER_EXPORT_DEFAULT))-$(TESTING)$(if $(1),-$(1)).log

override TESTING_MAKEJOBS		:= 16
override TESTING_MAKEJOBS		:= $(if $(filter-out $(MAKEJOBS_DEFAULT),$(MAKEJOBS)),$(MAKEJOBS),$(TESTING_MAKEJOBS))

#> update: COMPOSER_TARGETS.*=
#> update: COMPOSER_SUBDIRS.*=
#> update: $(TESTING)-$(_)Think
ifeq ($(notdir $(TESTING_DIR)),$(notdir $(CURDIR)))
ifneq ($(COMPOSER_TARGETS),$(NOTHING))
override COMPOSER_TARGETS		:=
endif
ifneq ($(COMPOSER_SUBDIRS),$(NOTHING))
override COMPOSER_SUBDIRS		:=
endif
endif

########################################
## {{{2 Functions
########################################

#> update: $(HEADERS)-note.*$(_H)

########################################
### {{{3 Note
########################################

override $(COMPOSER_TINYNAME)-note = \
	$(call $(HEADERS)-note,$(CURDIR),$(strip $(1)),$(_H)note,$(@))

########################################
### {{{3 Makefile
########################################

override $(COMPOSER_TINYNAME)-makefile = \
	$(call $(HEADERS)-note,$(CURDIR),$(strip $(1)),$(_H)makefile,$(@)); \
	$(call $(INSTALL)-$(MAKEFILE),$(strip $(1)),-$(INSTALL),,$(strip $(2)))

########################################
### {{{3 Make
########################################

override $(COMPOSER_TINYNAME)-make = \
	$(call $(HEADERS)-note,$(CURDIR),$(strip $(1)),$(_H)$(notdir $(MAKE)),$(@)); \
	$(MAKE) $(call COMPOSER_OPTIONS_EXPORT) $(strip $(1))

########################################
### {{{3 Directory
########################################

override $(COMPOSER_TINYNAME)-mkdir = \
	$(call $(HEADERS)-note,$(CURDIR),$(strip $(1)),$(_H)mkdir,$(@)); \
	$(ECHO) "$(_S)"; \
	$(MKDIR) $(strip $(1)) $($(DEBUGIT)-output); \
	$(ECHO) "$(_D)"

########################################
### {{{3 Copy
########################################

override $(COMPOSER_TINYNAME)-cp = \
	$(call $(HEADERS)-note,$(CURDIR),$(_E)$(strip $(1))$(_D) $(_S)$(MARKER)$(_D) $(_M)$(strip $(2)),$(_H)cp,$(@)); \
	$(ECHO) "$(_S)"; \
	$(CP) $(strip $(1)) $(strip $(2)) $($(DEBUGIT)-output); \
	$(ECHO) "$(_D)"

########################################
### {{{3 Link
########################################

override $(COMPOSER_TINYNAME)-ln = \
	$(call $(HEADERS)-note,$(CURDIR),$(_E)$(strip $(1))$(_D) $(_S)$(MARKER)$(_D) $(_E)$(strip $(2)),$(_H)ln,$(@)); \
	$(ECHO) "$(_S)"; \
	$(LN) $(strip $(1)) $(strip $(2)) $($(DEBUGIT)-output); \
	$(ECHO) "$(_D)"

########################################
### {{{3 Move
########################################

override $(COMPOSER_TINYNAME)-mv = \
	$(call $(HEADERS)-note,$(CURDIR),$(_N)$(strip $(1))$(_D) $(_S)$(MARKER)$(_D) $(_M)$(strip $(2)),$(_H)mv,$(@)); \
	$(ECHO) "$(_S)"; \
	$(MV) $(strip $(1)) $(strip $(2)) $($(DEBUGIT)-output); \
	$(ECHO) "$(_D)"

########################################
### {{{3 Remove
########################################

override $(COMPOSER_TINYNAME)-rm = \
	$(call $(HEADERS)-note,$(CURDIR),$(_N)$(strip $(1)),$(_H)rm,$(@)); \
	$(ECHO) "$(_S)"; \
	$(RM) $(if $(strip $(2)),--recursive) $(strip $(1)) $($(DEBUGIT)-output); \
	$(ECHO) "$(_D)"

########################################
## {{{2 $(COMPOSER_PANDOC)
########################################

########################################
### {{{3 Includes
########################################

#> update: join(.*)
override INCLUDE_FILE_HEADER		:=
override INCLUDE_FILE_FOOTER		:=
override INCLUDE_FILE_APPEND		:=
ifneq ($(c_site),)
ifneq ($(COMPOSER_YML_LIST),)
override INCLUDE_FILE_HEADER		:= $(call COMPOSER_YML_DATA_VAL,config.pages.header,$(SPECIAL_VAL), $(NULL))
override INCLUDE_FILE_FOOTER		:= $(call COMPOSER_YML_DATA_VAL,config.pages.footer,$(SPECIAL_VAL), $(NULL))
override INCLUDE_FILE_APPEND		:= $(call COMPOSER_YML_DATA_VAL,library.pages.append,$(SPECIAL_VAL), $(NULL))
endif
endif

########################################
### {{{3 Macros
########################################

#> update: WILDCARD_YML

override $(COMPOSER_PANDOC)-dependencies = $(strip $(filter-out $(3),\
	$(COMPOSER) \
	$(CUSTOM_PUBLISH_SH) \
	$(COMPOSER_INCLUDES) \
	$(COMPOSER_YML_LIST) \
	$(call PANDOC_FILES_OVERRIDE,,$(2),yml,$(4)) \
	$(if $(and \
		$(filter $(1),$(COMPOSER_LIBRARY)) ,\
		$(COMPOSER_LIBRARY) \
	),\
		$(COMPOSER_LIBRARY)/$(MAKEFILE) \
		$($(PUBLISH)-library-metadata) \
		$($(PUBLISH)-library-index) \
		$(INCLUDE_FILE_APPEND) \
	) \
	$(if $(and \
		$(filter $(1),$(TYPE_HTML)) ,\
		$(call c_variable,$(strip \
			$(word 1,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(2))))),$(strip \
			$(word 2,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(2))))),$(strip \
			c_site),$(strip \
			$(c_site))) \
	),\
		$(if $(call PANDOC_FILES_OVERRIDE,,$(2),yml),\
			$($(PUBLISH)-cache-root)$(_)$(notdir $(2)) \
			$(if $(4),,$(eval $($(PUBLISH)-cache-root)$(_)$(notdir $(2)): $($(PUBLISH)-cache-root))) \
			,\
			$($(PUBLISH)-cache) \
			$($(PUBLISH)-caches) \
		) \
		$(INCLUDE_FILE_HEADER) \
		$(INCLUDE_FILE_FOOTER) \
	) \
	$(if $(filter-out $(1),$(COMPOSER_LIBRARY)),\
		$(call $(COMPOSER_PANDOC)-c_list_match,$(1),$(2),,$(4)) \
	) \
))

override $(COMPOSER_PANDOC)-c_list_match = $(strip \
	$(eval override NAME := $(call PANDOC_FILES_TYPE,TYPE,$(1))) \
	$(eval override BASE := $(word 1,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(2))))) \
	$(eval override EXTN := $(word 2,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(2))))) \
	$(if $(3),\
		$(if $(EXTN),\
		$(if $(BASE),\
			$(BASE) ,\
			$(c_base) \
		)) \
	,\
		$(call PANDOC_FILES_MAIN	,$(TYPE_$(NAME)),$(BASE),$(EXTN),$(TMPL_$(NAME))) \
		$(call PANDOC_FILES_HEADER	,$(TYPE_$(NAME)),$(BASE),$(EXTN),$(4)) \
		$(call PANDOC_FILES_CSS		,$(TYPE_$(NAME)),$(BASE),$(EXTN),$(4)) \
		$(if $(4),,$(if $(and $(BASE),$(EXTN)),\
			$(call c_list_match	,$(BASE),$(EXTN)) ,\
			$(call c_list_match	,$(c_base),$(c_type)) \
		)) \
	) \
)

########################################
### {{{3 Targets
########################################

#> $(LISTING) > $(TESTING) > $(CHECKIT) > $(TARGETS)

#> update: $(PUBLISH).*$(MAKECMDGOALS)

override $(COMPOSER_PANDOC)-$(TESTING) = $(strip \
	$(if $(filter-out $(SPECIAL_VAL),$(2)),\
		$(and \
			$(filter $(MAKELEVEL),0) ,\
			$(filter 1,$(words $(MAKECMDGOALS))) ,\
			$(filter \
				$(COMPOSER_PANDOC)% \
				$(EXTRACT)% \
				$(1) \
				,\
				$(MAKECMDGOALS) \
			) \
		) \
	,\
		$(or \
			$(and \
				$(strip $(if $(filter $(2),$(SPECIAL_VAL)),\
					$(filter $(1),$(DOITALL)) ,\
					1 \
				)),\
				$(filter $(MAKELEVEL),0) ,\
				$(if $(MAKECMDGOALS),,1) \
			) \
		,\
			$(if $(filter $(2),$(SPECIAL_VAL)),,\
				$(filter \
					$(COMPOSER_PANDOC)% \
					$(PUBLISH_MAKECMDGOALS) \
					$(DOITALL)% \
					$(EXTRACT)% \
					$(1) \
					,\
					$(MAKECMDGOALS) \
				) \
			) \
		) \
	) \
)

override $(COMPOSER_PANDOC)-$(CHECKIT) = $(strip \
	$(if	$(filter $(NOTHING)-%,$(COMPOSER_$(1)_CONFIGS)) ,\
		$(addsuffix $(if $(3),$(TOKEN)$(3)),$(filter $(NOTHING)-%,$(COMPOSER_$(1)_CONFIGS))) ,\
	$(if	$(filter $(NOTHING)%,$(COMPOSER_$(1)_CONFIGS)) ,\
		,\
	$(if	$(COMPOSER_$(1)) ,\
		$(2) ,\
	$(if	$(COMPOSER_$(1)_DEFAULT) ,\
		$(NOTHING)-$($(1))$(if $(3),$(TOKEN)$(3)) ,\
	)))) \
)

override $(COMPOSER_PANDOC)-$(LISTING) := $(strip \
	$(if $(and $(c_base),$(EXTN_OUTPUT)),\
		$(c_base).$(EXTN_OUTPUT) \
	,$(if $(and \
		$(filter 1,$(words $(MAKECMDGOALS))) ,\
		$(call $(COMPOSER_PANDOC)-c_list_match,$(c_type),$(MAKECMDGOALS),1) \
	),\
		$(MAKECMDGOALS) \
	)) \
)

override $(COMPOSER_PANDOC)-$(TARGETS) := \
	$(filter-out \
		$(NOTHING)% \
		$($(COMPOSER_PANDOC)-$(LISTING)) \
	,\
		$(call $(COMPOSER_PANDOC)-$(CHECKIT),TARGETS,$(COMPOSER_TARGETS)) \
	)
override $(COMPOSER_PANDOC)-$(TARGETS) += \
	$(foreach TYPE,$(TYPE_TARGETS_LIST),\
		$(filter %.$(EXTN_$(TYPE)),$(filter-out \
			$($(COMPOSER_PANDOC)-$(LISTING)) \
			$($(COMPOSER_PANDOC)-$(TARGETS)) \
			,\
			$(MAKECMDGOALS)) \
		) \
	)

########################################
### {{{3 Dependencies
########################################

#> update: EXTRACT.*MAKECMDGOALS

ifneq ($(and \
	$(c_base) ,\
	$(filter $(EXTRACT)%,$(MAKECMDGOALS)) \
),)
$(c_base).$(EXTN_OUTPUT): $(call $(COMPOSER_PANDOC)-dependencies,$(TMPL_OUTPUT),$(c_base).$(EXTN_$(call PANDOC_FILES_TYPE,TYPE,$(c_type))))
else
$(foreach FILE,\
	$($(COMPOSER_PANDOC)-$(LISTING)) \
	$($(COMPOSER_PANDOC)-$(TARGETS)) \
,\
	$(eval override MATCH :=) \
	$(foreach TYPE,$(TYPE_TARGETS_LIST),\
		$(if $(call PANDOC_FILES_LIST,$(TYPE_$(TYPE)),$(FILE)),\
			$(eval override MATCH := $(TYPE)) \
			$(eval $(FILE): $(call $(COMPOSER_PANDOC)-dependencies,$(TYPE_$(TYPE)),$(FILE))) \
		) \
	) \
	$(if $(MATCH),,\
		$(eval $(FILE): \
			$(call $(COMPOSER_PANDOC)-dependencies) \
			$(call c_list_var) \
		) \
	) \
)
endif

########################################
### {{{3 Library Auto Update
########################################

#> update: $(PUBLISH)-library-$(@)
#> update: library.folder

override COMPOSER_LIBRARY_AUTO_UPDATE	:=
#>		$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
#>			$(RECURSIVE) \
#>			$(RECURSIVE)-% \
#>		)
#>		$($(COMPOSER_PANDOC)-$(LISTING))
#>		$($(COMPOSER_PANDOC)-$(TARGETS))
#>	$(if $($(>)$($(COMPOSER_PANDOC)-$(LISTING))),,1)
ifneq ($(and \
	$(and \
		$(c_site) ,\
		$(COMPOSER_LIBRARY) ,\
		$(filter-out $(CURDIR),$(COMPOSER_LIBRARY)) \
	) ,\
	$(or \
		$(filter $(MAKELEVEL),0) ,\
		$(filter $(CURDIR),$(COMPOSER_LIBRARY_ROOT)) ,\
	) ,\
	$(or \
		$(call COMPOSER_YML_DATA_VAL,library.folder.auto_update) ,\
		$(filter $(DOFORCE),$(COMPOSER_DOITALL_$(PUBLISH))) ,\
	) ,\
	$(filter \
		$(PUBLISH)-library \
		$(PUBLISH)-library-% \
		$(foreach RECURSIVE,$(PUBLISH) $(DOITALL),\
			$(RECURSIVE) \
			$(RECURSIVE)-$(DOITALL) \
			$(RECURSIVE)-$(DOFORCE) \
		) \
		,\
		$(MAKECMDGOALS) \
	) \
),)
override COMPOSER_LIBRARY_AUTO_UPDATE	:= 1
endif

#>	$($(PUBLISH)-library)
ifneq ($(COMPOSER_LIBRARY_AUTO_UPDATE),)
$($(COMPOSER_PANDOC)-$(LISTING)) \
$($(COMPOSER_PANDOC)-$(TARGETS)) \
$(addprefix $(PUBLISH)-$(SUBDIRS)-,$(COMPOSER_SUBDIRS_LISTING)) \
$(addprefix $(DOITALL)-$(SUBDIRS)-,$(COMPOSER_SUBDIRS_LISTING)) \
$($(PUBLISH)-cache) \
$($(PUBLISH)-caches) \
	: \
	$(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
endif

################################################################################
# }}}1
################################################################################
# {{{1 Documentation
################################################################################

########################################
## {{{2 $(HELPOUT)
########################################

########################################
### {{{3 $(HELPOUT)
########################################

.PHONY: $(HELPOUT)
ifneq ($(filter $(HELPOUT),$(MAKECMDGOALS)),)
.NOTPARALLEL:
endif
$(HELPOUT): $(HELPOUT)-title_Help
$(HELPOUT): $(HELPOUT)-usage
$(HELPOUT): $(HELPOUT)-variables_title_1
$(HELPOUT): $(HELPOUT)-variables_format_2
$(HELPOUT): $(HELPOUT)-variables_control_2
$(HELPOUT): $(HELPOUT)-variables_helper_2
$(HELPOUT): $(HELPOUT)-variables_export_2
$(HELPOUT): $(HELPOUT)-website_title_1
$(HELPOUT): $(HELPOUT)-website_config_2
$(HELPOUT): $(HELPOUT)-website_helpers_2
$(HELPOUT): $(HELPOUT)-website_library_2
$(HELPOUT): $(HELPOUT)-targets_title_1
$(HELPOUT): $(HELPOUT)-targets_primary_2
$(HELPOUT): $(HELPOUT)-targets_additional_2
#>$(HELPOUT): $(HELPOUT)-targets_internal_2
ifeq ($(COMPOSER_DOITALL_$(HELPOUT)),$(TYPE_PRES))
$(HELPOUT): $(HELPOUT)-closing_title_1
$(HELPOUT): $(HELPOUT)-examples_2
else
$(HELPOUT): $(HELPOUT)-examples_1
endif
$(HELPOUT): $(HELPOUT)-footer
$(HELPOUT):
	@$(ECHO) ""

########################################
### {{{3 $(HELPOUT)-$(@)
########################################

.PHONY: $(HELPOUT)-title_%
$(HELPOUT)-title_%:
#>	@$(call TITLE_LN,0,$(COMPOSER_FULLNAME) $(DIVIDE) $(*))
	@$(call TITLE_LN,-1,$(COMPOSER_FULLNAME) $(DIVIDE) $(*))

.PHONY: $(HELPOUT)-closing_title_%
$(HELPOUT)-closing_title_%:
	@$(call TITLE_LN,$(*),Final Notes,1)

.PHONY: $(HELPOUT)-usage
$(HELPOUT)-usage:
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_N)[-f $(EXPAND)/$(MAKEFILE)]$(_D) $(_E)[variables]$(_D) $(_M)<filename>.<extension>"
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_N)[-f $(EXPAND)/$(MAKEFILE)]$(_D) $(_E)[variables]$(_D) $(_M)<target>"

.PHONY: $(HELPOUT)-footer
$(HELPOUT)-footer:
ifeq ($(COMPOSER_DOITALL_$(HELPOUT)),$(TYPE_PRES))
	@$(call TITLE_LN,2,$(COMPOSER_CLOSING))
else
	@$(ENDOLINE)
	@$(LINERULE)
	@$(ENDOLINE)
endif
	@$(PRINT) "$(_H)$(COMPOSER_TAGLINE)$(_D)"

########################################
### {{{3 $(HELPOUT)-variables
########################################

########################################
#### {{{4 $(HELPOUT)-variables-title
########################################

.PHONY: $(HELPOUT)-variables_title_%
$(HELPOUT)-variables_title_%:
	@$(call TITLE_LN,$(*),$(COMPOSER_BASENAME) Variables,1)

########################################
#### {{{4 $(HELPOUT)-variables-format
########################################

#> update: TYPE_TARGETS
#> update: READ_ALIASES

.PHONY: $(HELPOUT)-variables_format_%
$(HELPOUT)-variables_format_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Formatting Variables); fi
	@$(TABLE_M3) "$(_H)Variable"			"$(_H)Purpose"					"$(_H)Value"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_C)[c_site]"			"Enable $(_C)[Static Websites]$(_D)"		"$(_M)$(c_site)"
	@$(TABLE_M3) "$(_C)[c_lang]"			"Language for document headers"			"$(_M)$(c_lang)"
	@$(TABLE_M3) "$(_C)[c_logo]"			"Logo image ($(_C)[HTML]$(_D) formats)"		"$(_M)$(notdir $(c_logo))"
	@$(TABLE_M3) "$(_C)[c_icon]"			"Icon image ($(_C)[HTML]$(_D) formats)"		"$(_M)$(notdir $(c_icon))"
	@$(TABLE_M3) "$(_C)[c_css]"			"Location of CSS file"				"$(_M)$(notdir $(call c_css_select,$(c_type)))"
	@$(TABLE_M3) "$(_C)[c_type]"			"Desired output format"				"$(_M)$(c_type)"
	@$(TABLE_M3) "$(_C)[c_base]"			"Base of output file"				"$(_M)$(c_base)"
	@$(TABLE_M3) "$(_C)[c_list]"			"List of input files(s)"			"$(_M)$(notdir $(call c_list_var))"
	@$(TABLE_M3) "$(_C)[c_toc]"			"Table of contents depth"			"$(_M)$(c_toc)"
	@$(TABLE_M3) "$(_C)[c_level]"			"Chapter/slide header level"			"$(_M)$(c_level)"
	@$(TABLE_M3) "$(_C)[c_margin]"			"Size of margins ($(_C)[PDF]$(_D))"		"$(_M)$(c_margin)"
	@$(TABLE_M3) "$(_C)[c_options]"			"Custom $(_C)[$(PANDOC_NAME)]$(_D) options"	"$(_M)$(c_options)"
	@$(ENDOLINE)
	@$(TABLE_M3) "$(_H)Values: [c_type]$(_D)"	"$(_H)Format"					"$(_H)Extension"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_S)\`$(_M)$(TYPE_HTML)$(_S)\`"	"$(_C)[$(DESC_HTML)]$(_D)"			"$(_N)*$(_D).$(_E)$(EXTN_HTML)"
	@$(TABLE_M3) "$(_S)\`$(_M)$(TYPE_LPDF)$(_S)\`"	"$(_C)[$(DESC_LPDF)]$(_D)"			"$(_N)*$(_D).$(_E)$(EXTN_LPDF)"
	@$(TABLE_M3) "$(_S)\`$(_M)$(TYPE_EPUB)$(_S)\`"	"$(_C)[$(DESC_EPUB)]$(_D)"			"$(_N)*$(_D).$(_E)$(EXTN_EPUB)"
	@$(TABLE_M3) "$(_S)\`$(_M)$(TYPE_PRES)$(_S)\`"	"$(_C)[$(DESC_PRES)]$(_D)"			"$(_N)*$(_D).$(_E)$(EXTN_PRES)"
	@$(TABLE_M3) "$(_S)\`$(_M)$(TYPE_DOCX)$(_S)\`"	"$(_C)[$(DESC_DOCX)]$(_D)"			"$(_N)*$(_D).$(_E)$(EXTN_DOCX)"
	@$(TABLE_M3) "$(_S)\`$(_M)$(TYPE_PPTX)$(_S)\`"	"$(_C)[$(DESC_PPTX)]$(_D)"			"$(_N)*$(_D).$(_E)$(EXTN_PPTX)"
	@$(TABLE_M3) "$(_S)\`$(_M)$(TYPE_TEXT)$(_S)\`"	"$(_C)[$(DESC_TEXT)]$(_D)"			"$(_N)*$(_D).$(_E)$(EXTN_TEXT)"
	@$(TABLE_M3) "$(_S)\`$(_M)$(TYPE_LINT)$(_S)\`"	"$(_C)[$(DESC_LINT)]$(_D)"			"$(_N)*$(_D).$(_E)$(EXTN_LINT)"
	@$(TABLE_M3) "$(_S)\`$(_N)*$(_S)\`"		"Passed directly to $(_C)[$(PANDOC_NAME)]$(_D)"	"$(_N)*$(_D).$(_E)[c_type]"
	@$(ENDOLINE)
	@$(PRINT) "  * $(_S)*$(_D)Aliases:$(_S)*"
	@$(PRINT) "    * $(_S)*$(_C)[c_site]$(_D) ~ $(_S)\`$(_E)s$(_S)\`*"
	@$(PRINT) "    * $(_S)*$(_C)[c_type]$(_D) ~ $(_S)\`$(_E)t$(_S)\`*"
	@$(PRINT) "    * $(_S)*$(_C)[c_base]$(_D) ~ $(_S)\`$(_E)b$(_S)\`*"
	@$(PRINT) "    * $(_S)*$(_C)[c_list]$(_D) ~ $(_S)\`$(_E)l$(_S)\`*"
	@$(PRINT) "  * $(_S)*$(_D)Special $(_C)[c_css]$(_D) values:$(_S)*"
	@$(PRINT) "    * $(_S)*\`$(_N)$(CSS_ALT)$(_S)\`$(_D) -- Use the alternate default stylesheet$(_S)*"
	@$(PRINT) "    * $(_S)*\`$(_N)$(SPECIAL_VAL)$(_S)\`$(_D)       -- Revert to the $(_C)[$(PANDOC_NAME)]$(_D) default$(_S)*"
	@$(PRINT) "  * $(_S)*$(_D)Special $(_C)[c_toc]$(_D) value:$(_S)*"
	@$(PRINT) "    * $(_S)*\`$(_N)$(SPECIAL_VAL)$(_S)\`$(_D)       -- List all headers, and number sections$(_S)*"
	@$(PRINT) "  * $(_S)*$(_D)Special $(_C)[c_level]$(_D) value:$(_S)*"
	@$(PRINT) "    * $(_S)*\`$(_N)$(SPECIAL_VAL)$(_S)\`$(_D)       -- Varies by $(_C)[c_type]$(_D) $(_E)(see [c_level])$(_D)$(_S)*"
	@$(PRINT) "  * $(_S)*$(_D)An empty $(_C)[c_margin]$(_D) value enables individual margins:$(_S)*"
	@$(PRINT) "    * $(_S)*\`$(_C)c_margin_top$(_S)\`$(_S)*"
	@$(PRINT) "    * $(_S)*\`$(_C)c_margin_bottom$(_S)\`$(_S)*"
	@$(PRINT) "    * $(_S)*\`$(_C)c_margin_left$(_S)\`$(_S)*"
	@$(PRINT) "    * $(_S)*\`$(_C)c_margin_right$(_S)\`$(_S)*"

########################################
#### {{{4 $(HELPOUT)-variables-control
########################################

#> update: READ_ALIASES

.PHONY: $(HELPOUT)-variables_control_%
$(HELPOUT)-variables_control_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Control Variables); fi
	@$(TABLE_M3) "$(_H)Variable"		"$(_H)Purpose"						"$(_H)Value"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_C)[MAKEJOBS]"		"Parallel processing threads"				"$(if $(MAKEJOBS),$(_M)$(MAKEJOBS)$(_D) )$(_S)\`$(_N)(makejobs)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_DEBUGIT]"	"Use verbose output"					"$(if $(COMPOSER_DEBUGIT),$(_M)$(COMPOSER_DEBUGIT)$(_D) )$(_S)\`$(_N)(debugit)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_DOCOLOR]"	"Enable title/color sequences"				"$(if $(COMPOSER_DOCOLOR),$(_M)$(COMPOSER_DOCOLOR)$(_D) )$(_S)\`$(_N)(boolean)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_FAILIFW]"	"Treat warnings as failures"				"$(if $(COMPOSER_FAILIFW),$(_M)$(COMPOSER_FAILIFW)$(_D) )$(_S)\`$(_N)(boolean)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_INCLUDE]"	"Include all: $(_S)\`$(_M)$(COMPOSER_SETTINGS)$(_S)\`"	"$(if $(COMPOSER_INCLUDE),$(_M)$(COMPOSER_INCLUDE)$(_D) )$(_S)\`$(_N)(boolean)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_DEPENDS]"	"Sub-directories first: $(_C)[$(DOITALL)]"		"$(if $(COMPOSER_DEPENDS),$(_M)$(COMPOSER_DEPENDS)$(_D) )$(_S)\`$(_N)(boolean)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_MAXLIST]"	"Limit output of file lists"				"$(if $(COMPOSER_MAXLIST),$(_M)$(COMPOSER_MAXLIST)$(_D) )$(_S)\`$(_N)(maxlist)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_KEEPING]"	"Log entries / cache files"				"$(if $(COMPOSER_KEEPING),$(_M)$(COMPOSER_KEEPING)$(_D) )$(_S)\`$(_N)(keeping)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_LOGFILE]"	"Timestamped command log"				"$(if $(COMPOSER_LOGFILE),$(_M)$(COMPOSER_LOGFILE))"
	@$(TABLE_M3) "$(_C)[COMPOSER_FILEEXT]"	"Markdown file extension"				"$(if $(COMPOSER_FILEEXT),$(_M)$(COMPOSER_FILEEXT))"
	@$(TABLE_M3) "$(_C)[COMPOSER_TARGETS]"	"Files to build or remove"				"$(_E)$(MARKER)$(_D) $(_S)\`$(_N)(files)$(_S)\`"	#> "$(if $(COMPOSER_TARGETS),$(call $(HEADERS)-options-val,COMPOSER_TARGETS)$(_D) )$(_S)\`$(_N)(files)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_SUBDIRS]"	"Recursion sub-directories"				"$(_E)$(MARKER)$(_D) $(_S)\`$(_N)(files)$(_S)\`"	#> "$(if $(COMPOSER_SUBDIRS),$(call $(HEADERS)-options-val,COMPOSER_SUBDIRS)$(_D) )$(_S)\`$(_N)(files)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_EXPORTS]"	"Directories/files to export"				"$(_E)$(MARKER)$(_D) $(_S)\`$(_N)(files)$(_S)\`"	#> "$(if $(COMPOSER_EXPORTS),$(call $(HEADERS)-options-val,COMPOSER_EXPORTS)$(_D) )$(_S)\`$(_N)(files)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_IGNORES]"	"Exempt directories/files"				"$(_E)$(MARKER)$(_D) $(_S)\`$(_N)(files)$(_S)\`"	#> "$(if $(COMPOSER_IGNORES),$(call $(HEADERS)-options-val,COMPOSER_IGNORES)$(_D) )$(_S)\`$(_N)(files)$(_S)\`"
	@$(ENDOLINE)
	@$(PRINT) "  * $(_F)#WORKING:FIX:INSTALL #######################################################"
	@$(ENDOLINE)
#> update: COMPOSER_RECURSIVE
#>	@$(TABLE_M5) "$(_H)Variable$(_D) $(_E)/$(_D) $(_H)Target"	"$(_C)[$(EXPORTS)]"	"$(_C)[$(INSTALL)]"	"$(_C)[$(CLEANER)]"	"$(_C)[$(DOITALL)]"
	@$(TABLE_M5) "$(_S)\`$(_N)(files)$(_S)\`"			"$(_C)[$(EXPORTS)]"	"$(_C)[$(INSTALL)]"	"$(_C)[$(CLEANER)]"	"$(_C)[$(DOITALL)]"
	@$(TABLE_M5_HEADER_L)
	@$(TABLE_M5) "$(_C)[COMPOSER_TARGETS]"				"$(_S)~~$(_N)no$(_S)~~"	"$(_S)~~$(_N)no$(_S)~~"	"$(_M)yes"		"$(_M)yes"
	@$(TABLE_M5) "$(_C)[COMPOSER_SUBDIRS]"				"$(_M)yes"		"$(_M)yes"		"$(_M)yes"		"$(_M)yes"
	@$(TABLE_M5) "$(_C)[COMPOSER_EXPORTS]"				"$(_M)yes"		"$(_S)~~$(_N)no$(_S)~~"	"$(_S)~~$(_N)no$(_S)~~"	"$(_S)~~$(_N)no$(_S)~~"
	@$(TABLE_M5) "$(_C)[COMPOSER_IGNORES]"				"$(_M)yes"		"$(_M)yes"		"$(_M)yes"		"$(_M)yes"
	@$(ENDOLINE)
	@$(PRINT) "  * $(_F)#WORKING:FIX:INSTALL #######################################################"
	@$(PRINT) "  * $(_S)*$(_D)Aliases:$(_S)*"
	@$(PRINT) "    * $(_S)*$(_C)[MAKEJOBS]$(_D)         ~ $(_S)\`$(_E)J$(_S)\`*"
	@$(PRINT) "    * $(_S)*$(_C)[COMPOSER_DEBUGIT]$(_D) ~ $(_S)\`$(_E)V$(_S)\`*"
	@$(PRINT) "    * $(_S)*$(_C)[COMPOSER_DOCOLOR]$(_D) ~ $(_S)\`$(_E)C$(_S)\`*"
	@$(PRINT) "    * $(_S)*$(_C)[COMPOSER_FAILIFW]$(_D) ~ $(_S)\`$(_E)F$(_S)\`*"
	@$(PRINT) "    * $(_S)*$(_C)[COMPOSER_KEEPING]$(_D) ~ $(_S)\`$(_E)K$(_S)\`*"
	@$(PRINT) "  * $(_S)*\`$(_N)(makejobs)$(_S)\`$(_D) -- empty is disabled / number of threads / $(_S)\`$(_N)$(SPECIAL_VAL)$(_S)\`$(_D) is no limit$(_S)*"
	@$(PRINT) "  * $(_S)*\`$(_N)(debugit)$(_S)\`$(_D)  -- empty is disabled / any value enables / $(_S)\`$(_N)$(SPECIAL_VAL)$(_S)\`$(_D) is full trace$(_S)*"
	@$(PRINT) "  * $(_S)*\`$(_N)(maxlist)$(_S)\`$(_D)  -- empty is none     / number to display / $(_S)\`$(_N)$(SPECIAL_VAL)$(_S)\`$(_D) is no limit$(_S)*"
	@$(PRINT) "  * $(_S)*\`$(_N)(keeping)$(_S)\`$(_D)  -- empty is none     / number to keep    / $(_S)\`$(_N)$(SPECIAL_VAL)$(_S)\`$(_D) is no limit$(_S)*"
	@$(PRINT) "  * $(_S)*\`$(_N)(boolean)$(_S)\`$(_D)  -- empty is disabled / any value enables$(_S)*"
	@$(PRINT) "  * $(_S)*\`$(_N)(files)$(_S)\`$(_D)    -- complete list of variable and target interactions:$(_S)*"
	@$(PRINT) "  * $(_F)#WORKING:FIX:INSTALL #######################################################"
	@$(PRINT) "    * $(_S)*$(_C)[COMPOSER_MAXLIST]$(_S)*"
	@$(PRINT) "    * $(_S)*$(_C)[$(CONFIGS)]$(_S)*"
	@$(PRINT) "    * $(_S)*$(_C)[$(TARGETS)]$(_S)*"

########################################
#### {{{4 $(HELPOUT)-variables-helper
########################################

.PHONY: $(HELPOUT)-variables_helper_%
$(HELPOUT)-variables_helper_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Helper Variables); fi
	@$(TABLE_M3) "$(_H)Variable"		"$(_H)Purpose"							"$(_H)Value"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_C)[CURDIR]"		"$(_C)[GNU Make]$(_D) current directory"			"$(_S)\`$(_C)\$$PWD$(_S)\`$(_D) $(_E)$(DIVIDE)$(_D) $(_S)\`$(_M)$(DOMAKE)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_CURDIR]"	"Detects $(_C)[COMPOSER_INCLUDE]$(_D)"				"$(_H)[CURDIR]$(_D) $(_E)$(DIVIDE)$(_D) $(_S)\`$(_M)$(COMPOSER_SETTINGS)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_DIR]"	"Location of $(_C)[$(COMPOSER_BASENAME)]$(_D)"			"$(_M)$(call COMPOSER_CONV,$(EXPAND)/$(notdir $(COMPOSER_DIR)),$(COMPOSER_DIR),,1)"
	@$(TABLE_M3) "$(_C)[COMPOSER_ROOT]"	"Topmost level of current tree"					"$(_M)$(call COMPOSER_CONV,$(EXPAND)/$(notdir $(COMPOSER_ROOT)),$(COMPOSER_ROOT),1,1)"
	@$(TABLE_M3) "$(_C)[COMPOSER_EXPORT]"	"Target: $(_C)[$(EXPORTS)]$(_D)"				"$(if $(COMPOSER_EXPORT),$(_M)$(call COMPOSER_CONV,$(_H)[COMPOSER_ROOT]$(_D)/$(_M),$(COMPOSER_EXPORT),1)$(_D) )$(_S)\`$(_N)(mk)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_LIBRARY]"	"Target: $(_C)[$(PUBLISH)]$(_E)/$(_C)[$(PUBLISH)-library]$(_D)"	"$(if $(COMPOSER_LIBRARY),$(_M)$(call COMPOSER_CONV,$(_H)[COMPOSER_ROOT]$(_D)/$(_M),$(COMPOSER_LIBRARY),1)$(_D) )$(_S)\`$(_N)(yml)$(_S)\`"
	@$(TABLE_M3) "$(_C)[COMPOSER_SRC]"	"Repositories and downloads"					"$(_H)[COMPOSER_DIR]$(_D)/$(_M)$(call COMPOSER_CONV,,$(COMPOSER_SRC))"
	@$(TABLE_M3) "$(_C)[COMPOSER_ART]"	"$(_C)[$(COMPOSER_BASENAME)]$(_D) supporting files"		"$(_H)[COMPOSER_DIR]$(_D)/$(_M)$(call COMPOSER_CONV,,$(COMPOSER_ART))"
#>	@$(TABLE_M3) "$(_C)[COMPOSER_DAT]"	"$(_C)[$(PANDOC_NAME)]$(_D) supporting files"			"$(_H)[COMPOSER_DIR]$(_D)/$(_M)$(call COMPOSER_CONV,,$(COMPOSER_DAT))"
	@$(TABLE_M3) "$(_C)[COMPOSER_DAT]"	"$(_C)[$(PANDOC_NAME)]$(_D) supporting files"			"$(_H)[COMPOSER_ART]$(_D)/$(_M)$(patsubst $(COMPOSER_ART)/%,%,$(COMPOSER_DAT))"
	@$(TABLE_M3) "$(_C)[COMPOSER_TMP]"	"Cache and working directory"					"$(_H)[CURDIR]$(_D)/$(_M)$(notdir $(COMPOSER_TMP))"
	@$(ENDOLINE)
	@$(PRINT) "  * $(_S)*\`$(_N)(mk)$(_S)\`$(_D)  -- configurable in $(_S)\`$(_M)$(COMPOSER_SETTINGS)$(_S)\`$(_D) $(_E)(see [Export Variables])$(_S)*"
	@$(PRINT) "  * $(_S)*\`$(_N)(yml)$(_S)\`$(_D) -- configurable in $(_S)\`$(_M)$(COMPOSER_YML)$(_S)\`$(_D) $(_E)(see [Website Library])$(_S)*"

########################################
#### {{{4 $(HELPOUT)-variables-export
########################################

.PHONY: $(HELPOUT)-variables_export_%
$(HELPOUT)-variables_export_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Export Variables); fi
	@$(TABLE_M3) "$(_H)Variable"		"$(_H)Purpose"				"$(_H)Value"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_C)[C_EXPORT_DESTDIR]"	"Export directory: $(_C)[$(EXPORTS)]"	"$(if $(C_EXPORT_DESTDIR),$(call COMPOSER_CONV,$(_H)[COMPOSER_ROOT]$(_D)/$(_M),$(call $(HEADERS)-options-val,C_EXPORT_DESTDIR),1,,1),$(_H)[COMPOSER_EXPORT])"
	@$(TABLE_M3) "$(_C)[C_EXPORT_GITREPO]"	"$(_C)[Git]$(_D) repository location"	"$(_M)$(C_EXPORT_GITREPO)"
	@$(TABLE_M3) "$(_C)[C_EXPORT_GITBNCH]"	"Branch name for commits"		"$(_M)$(C_EXPORT_GITBNCH)"
	@$(TABLE_M3) "$(_C)[C_EXPORT_FIRACCT]"	"$(_C)[$(FIREBASE_NAME)]$(_D) account"	"$(_M)$(C_EXPORT_FIRACCT)"
	@$(TABLE_M3) "$(_C)[C_EXPORT_FIRPROJ]"	"Project name for upload"		"$(_M)$(C_EXPORT_FIRPROJ)"

########################################
#### {{{4 $(HELPOUT)-website_title
########################################

.PHONY: $(HELPOUT)-website_title_%
$(HELPOUT)-website_title_%:
	@$(call TITLE_LN,$(*),$(COMPOSER_BASENAME) Websites,1)

########################################
#### {{{4 $(HELPOUT)-website_config
########################################

#WORKING:YML

.PHONY: $(HELPOUT)-website_config_%
$(HELPOUT)-website_config_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Website Configuration); fi
	@$(TABLE_M3) "$(_H)[YAML].$(PUBLISH)-config"		"$(_H)Purpose"				"$(_H)Default"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[metadata.homepage]"			"Link to website homepage"		"$(_M)$(KEY_NULL)"
	@$(TABLE_M3) "$(_C)[metadata.description]"		"#WORK"					"$(_M)$(KEY_NULL)"
	@$(TABLE_M3) "$(_C)[navbars.brand]"			"Navigation bar branding text"		"$(_M)$(KEY_NULL)"
	@$(TABLE_M3) "$(_C)[navbars.search.name]"		"#WORK"					"$(_M)$(KEY_NULL)"
	@$(TABLE_M3) "$(_C)[navbars.search.site]"		"#WORK"					"$(_M)$(KEY_NULL)"
	@$(TABLE_M3) "$(_C)[navbars.search.call]"		"#WORK"					"$(_M)$(KEY_NULL)"
	@$(TABLE_M3) "$(_C)[navbars.search.form]"		"#WORK"					"$(_M)$(KEY_NULL)"
	@$(TABLE_M3) "$(_C)[navbars.copyright]"			"#WORK"					"$(_M)$(KEY_NULL)"
	@$(TABLE_M3) "$(_C)[navbars.$(COMPOSER_TINYNAME)]"	"#WORK"					"$(_M)$(PUBLISH_COMPOSER)"
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[pages.css_overlay]"			"#WORK"					"$(_M)$(PUBLISH_CSS_OVERLAY)"
	@$(TABLE_M3) "$(_C)[pages.copy_protect]"		"#WORK"					"$(_M)$(PUBLISH_COPY_PROTECT)"
	@$(TABLE_M3) "$(_C)[pages.header]"			"#WORK"					"$(_N)[$(_D) $(subst ",\",$(call COMPOSER_YML_ARRAY,$(PUBLISH_HEADER),,1)) $(_N)]"
	@$(TABLE_M3) "$(_C)[pages.footer]"			"#WORK"					"$(_N)[$(_D) $(subst ",\",$(call COMPOSER_YML_ARRAY,$(PUBLISH_FOOTER),,1)) $(_N)]"
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[cols.break]"			"#WORK"					"$(_M)$(PUBLISH_COLS_BREAK)"
	@$(TABLE_M3) "$(_C)[cols.scroll]"			"#WORK"					"$(_M)$(PUBLISH_COLS_SCROLL)"
	@$(TABLE_M3) "$(_C)[cols.order]"			"#WORK"					"$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_ORDER)) $(_N)]"
	@$(TABLE_M3) "$(_C)[cols.reorder]"			"#WORK"					"$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_REORDER)) $(_N)]"
	@$(TABLE_M3) "$(_C)[cols.size]"				"#WORK"					"$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_SIZE)) $(_N)]"
	@$(TABLE_M3) "$(_C)[cols.resize]"			"#WORK"					"$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_RESIZE)) $(_N)]"
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
#WORK	@$(TABLE_M3) "$(_C)[dates.parse]"			"#WORK"					"See: $(_C)[dates.parse]"
	@$(TABLE_M3) "$(_C)[dates.parse]"			"#WORK"					"$(_N)[$(_D) $(subst ",\",$(call COMPOSER_YML_ARRAY,$(PUBLISH_DATES_PARSE),,1)) $(_N)]"
	@$(TABLE_M3) "$(_C)[dates.display]"			"#WORK"					"$(_M)$(PUBLISH_DATES_DISPLAY)"
	@$(TABLE_M3) "$(_C)[dates.library]"			"#WORK"					"$(_M)$(PUBLISH_DATES_LIBRARY)"
	@$(TABLE_M3) "$(_C)[dates.timezone]"			"#WORK"					"$(_M)$(PUBLISH_DATES_TIMEZONE)"

########################################
#### {{{4 $(HELPOUT)-website_helpers
########################################

#WORKING:YML

.PHONY: $(HELPOUT)-website_helpers_%
$(HELPOUT)-website_helpers_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Website Helpers); fi
	@$(TABLE_M3) "$(_H)[YAML].$(PUBLISH)-helpers"		"$(_H)Purpose"				"$(_H)Default"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[metainfo.display]"			"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METAINFO_DISPLAY))$(_N)\""
	@$(TABLE_M3) "$(_C)[metainfo.empty]"			"#WORK"					"$(_N)\"$(_M)$(PUBLISH_METAINFO_EMPTY)$(_N)\""
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METATITL).title]"	"#WORK"					"$(_N)\"$(_M)$(PUBLISH_METATITL_TITLE)$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METATITL).display]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METATITL_DISPLAY))$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METATITL).empty]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METATITL_EMPTY))$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METADESC).title]"	"#WORK"					"$(_N)\"$(_M)$(PUBLISH_METADESC_TITLE)$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METADESC).display]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METADESC_DISPLAY))$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METADESC).empty]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METADESC_EMPTY))$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METADATE).title]"	"#WORK"					"$(_N)\"$(_M)$(PUBLISH_METADATE_TITLE)$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METADATE).display]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METADATE_DISPLAY))$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METADATE).empty]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METADATE_EMPTY))$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METAAUTH).title]"	"#WORK"					"$(_N)\"$(_M)$(PUBLISH_METAAUTH_TITLE)$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METAAUTH).display]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METAAUTH_DISPLAY))$(_N)\""
	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METAAUTH).empty]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METAAUTH_EMPTY))$(_N)\""
#>	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METATAGS).title]"	"#WORK"					"$(_N)\"$(_M)$(PUBLISH_METATAGS_TITLE)$(_N)\""
#>	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METATAGS).display]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METATAGS_DISPLAY))$(_N)\""
#>	@$(TABLE_M3) "$(_C)[metalist.$(PUBLISH_METATAGS).empty]"	"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METATAGS_EMPTY))$(_N)\""
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[readtime.display]"			"#WORK"					"$(_N)\"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_READTIME_DISPLAY))$(_N)\""
	@$(TABLE_M3) "$(_C)[readtime.wpm]"			"#WORK"					"$(_M)$(PUBLISH_READTIME_WPM)"
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[redirect.title]"			"#WORK"					"$(_N)\"$(_M)$(PUBLISH_REDIRECT_TITLE)$(_N)\""
	@$(TABLE_M3) "$(_C)[redirect.display]"			"#WORK"					"$(_N)\"$(_M)$(PUBLISH_REDIRECT_DISPLAY)$(_N)\""
	@$(TABLE_M3) "$(_C)[redirect.exclude]"			"#WORK"					"$(_N)[$(_D) $(subst ",\",$(call COMPOSER_YML_ARRAY,$(PUBLISH_REDIRECT_EXCLUDE),,1)) $(_N)]"
	@$(TABLE_M3) "$(_C)[redirect.time]"			"#WORK"					"$(_M)$(PUBLISH_REDIRECT_TIME)"

########################################
#### {{{4 $(HELPOUT)-website_library
########################################

#WORKING:YML

.PHONY: $(HELPOUT)-website_library_%
$(HELPOUT)-website_library_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Website Library); fi
	@$(TABLE_M3) "$(_H)[YAML].$(PUBLISH)-library"		"$(_H)Purpose"				"$(_H)Default"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[folder.name]"			"#WORK"					"$(_N)\"$(_M)$(LIBRARY_FOLDER)$(_N)\""
	@$(TABLE_M3) "$(_C)[folder.auto_update]"		"#WORK"					"$(_M)$(LIBRARY_AUTO_UPDATE)"
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[pages.append]"			"#WORK"					"$(_N)[$(_D) $(subst ",\",$(call COMPOSER_YML_ARRAY,$(LIBRARY_APPEND),,1)) $(_N)]"
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[digest.title]"			"#WORK"					"$(_N)\"$(_M)$(LIBRARY_DIGEST_TITLE)$(_N)\""
	@$(TABLE_M3) "$(_C)[digest.continue]"			"#WORK"					"$(_N)\"$(_M)$(LIBRARY_DIGEST_CONTINUE)$(_N)\""
	@$(TABLE_M3) "$(_C)[digest.permalink]"			"#WORK"					"$(_N)\"$(_M)$(LIBRARY_DIGEST_PERMALINK)$(_N)\""
	@$(TABLE_M3) "$(_C)[digest.chars]"			"#WORK"					"$(_M)$(LIBRARY_DIGEST_CHARS)"
	@$(TABLE_M3) "$(_C)[digest.count]"			"#WORK"					"$(_M)$(LIBRARY_DIGEST_COUNT)"
	@$(TABLE_M3) "$(_C)[digest.expanded]"			"#WORK"					"$(_M)$(LIBRARY_DIGEST_EXPANDED)"
	@$(TABLE_M3) "$(_C)[digest.spacer]"			"#WORK"					"$(_M)$(LIBRARY_DIGEST_SPACER)"
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[lists.expanded]"			"#WORK"					"$(_M)$(LIBRARY_LISTS_EXPANDED)"
	@$(TABLE_M3) "$(_C)[lists.spacer]"			"#WORK"					"$(_M)$(LIBRARY_LISTS_SPACER)"
	@$(TABLE_M3) "$(_F)#WORKING:YML#####123"		"$(_F)#WORKING:YML###############123"	"$(_F)#WORKING:YML#########123"
	@$(TABLE_M3) "$(_C)[sitemap.title]"			"#WORK"					"$(_N)\"$(_M)$(LIBRARY_SITEMAP_TITLE)$(_N)\""
	@$(TABLE_M3) "$(_C)[sitemap.exclude]"			"#WORK"					"$(_N)[$(_D) $(subst ",\",$(call COMPOSER_YML_ARRAY,$(LIBRARY_SITEMAP_EXCLUDE),,1)) $(_N)]"
	@$(TABLE_M3) "$(_C)[sitemap.expanded]"			"#WORK"					"$(_M)$(LIBRARY_SITEMAP_EXPANDED)"
	@$(TABLE_M3) "$(_C)[sitemap.spacer]"			"#WORK"					"$(_M)$(LIBRARY_SITEMAP_SPACER)"

########################################
### {{{3 $(HELPOUT)-targets
########################################

########################################
#### {{{4 $(HELPOUT)-targets-title
########################################

.PHONY: $(HELPOUT)-targets_title_%
$(HELPOUT)-targets_title_%:
	@$(call TITLE_LN,$(*),$(COMPOSER_BASENAME) Targets,1)

########################################
#### {{{4 $(HELPOUT)-targets-primary
########################################

#WORK
#	move $(DOSETUP) to here...
#	move $(EXPORTS) to here, also...?
#	move $(PRINTER) to "Additional Targets"...?

.PHONY: $(HELPOUT)-targets_primary_%
$(HELPOUT)-targets_primary_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Primary Targets); fi
	@$(TABLE_M2) "$(_H)Target"				"$(_H)Purpose"
	@$(TABLE_M2_HEADER_L)
	@$(TABLE_M2) "$(_C)[$(HELPOUT)]"			"Basic $(HELPOUT) overview $(_E)(default)$(_D)"
	@$(TABLE_M2) "$(_C)[$(HELPOUT)-$(DOITALL)]"		"Console version of \`$(_M)$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)$(_D)\` $(_E)(no reference sections)$(_D)"
	@$(TABLE_M2) "$(_C)[$(EXAMPLE)]"			"Print settings template: \`$(_M)$(COMPOSER_SETTINGS)$(_D)\`"
	@$(TABLE_M2) "$(_C)[$(EXAMPLE)$(.)yml]"			"Print settings template: \`$(_M)$(COMPOSER_YML)$(_D)\`"
	@$(TABLE_M2) "$(_C)[$(EXAMPLE)$(.)md]"			"Print \`$(_M)$(TMPL_INPUT)$(_D)\` file template"
	@$(TABLE_M2) "$(_C)[$(COMPOSER_PANDOC)]"		"Document creation engine $(_E)(see [c_type])$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)]"			"Build $(_C)[HTML]$(_D) files as $(_C)[Static Websites]$(_D) $(_E)(see [c_site])$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(DOITALL)]"		"Do $(_C)[$(PUBLISH)]$(_D) recursively: $(_C)[COMPOSER_SUBDIRS]$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(DOFORCE)]"		"Do $(_C)[$(PUBLISH)]$(_D) recursively: including $(_H)[COMPOSER_LIBRARY]$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(CLEANER)]"		"Remove $(_C)[c_site]$(_D) only: $(_H)[COMPOSER_LIBRARY]$(_E)/$(_H)[COMPOSER_TMP]$(_D)"
	@$(TABLE_M2) "$(_C)[$(INSTALL)]"			"Current directory initialization: \`$(_M)$(MAKEFILE)$(_D)\`"
	@$(TABLE_M2) "$(_C)[$(INSTALL)-$(DOITALL)]"		"Do $(_C)[$(INSTALL)]$(_D) recursively $(_E)(no overwrite)$(_D)"
	@$(TABLE_M2) "$(_C)[$(INSTALL)-$(DOFORCE)]"		"Recursively force overwrite of \`$(_M)$(MAKEFILE)$(_D)\` files"
	@$(TABLE_M2) "$(_C)[$(_N)*$(_C)-$(INSTALL)]"		"Targets named this way will also be run by $(_C)[$(INSTALL)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(CLEANER)]"			"Remove output files: $(_C)[COMPOSER_TARGETS]$(_D) $(_E)$(DIVIDE)$(_D) $(_C)[$(_N)*$(_C)-$(CLEANER)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(CLEANER)-$(DOITALL)]"		"Do $(_C)[$(CLEANER)]$(_D) recursively: $(_C)[COMPOSER_SUBDIRS]$(_D)"
	@$(TABLE_M2) "$(_C)[$(_N)*$(_C)-$(CLEANER)]"		"Targets named this way will also be run by $(_C)[$(CLEANER)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(DOITALL)]"			"Create output files: $(_C)[COMPOSER_TARGETS]$(_D) $(_E)$(DIVIDE)$(_D) $(_C)[$(_N)*$(_C)-$(DOITALL)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(DOITALL)-$(DOITALL)]"		"Do $(_C)[$(DOITALL)]$(_D) recursively: $(_C)[COMPOSER_SUBDIRS]$(_D)"
	@$(TABLE_M2) "$(_C)[$(_N)*$(_C)-$(DOITALL)]"		"Targets named this way will also be run by $(_C)[$(DOITALL)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(PRINTER)]"			"Timestamps: \`$(_N)*$(_D)\`$(_C)[COMPOSER_FILEEXT]$(_D) $(_E)$(MARKER)$(_D) $(_C)[COMPOSER_LOGFILE]$(_D)"

########################################
#### {{{4 $(HELPOUT)-targets-additional
########################################

.PHONY: $(HELPOUT)-targets_additional_%
$(HELPOUT)-targets_additional_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Additional Targets); fi
	@$(TABLE_M2) "$(_H)Target"				"$(_H)Purpose"
	@$(TABLE_M2_HEADER_L)
	@$(TABLE_M2) "$(_C)[$(DISTRIB)]"			"Upgrade all tools and supporting files to next versions"
	@$(TABLE_M2) "$(_C)[$(DISTRIB)-$(DOITALL)]"		"Also make \`$(_M)$(OUT_README).$(_N)*$(_D)\` files and $(_C)[Static Websites]$(_D)"
	@$(TABLE_M2) "$(_C)[$(UPGRADE)]"			"Update all included components $(_E)(see [Requirements])$(_D)"
	@$(TABLE_M2) "$(_C)[$(UPGRADE)-$(DOITALL)]"		"Additionally perform all source code builds"
	@$(TABLE_M2) "$(_C)[$(UPGRADE)-$(PRINTER)]"		"Show changes made to each $(_E)(see [Repository Versions])$(_D)"
	@$(TABLE_M2) "$(_C)[$(UPGRADE)-$(_N)*$(_C)]"		"Complete fetch and build for a specific component"
	@$(TABLE_M2) "$(_C)[$(DEBUGIT)]"			"Diagnostics, tests targets list in $(_C)[COMPOSER_DEBUGIT]$(_D)"
	@$(TABLE_M2) "$(_C)[$(DEBUGIT)-$(TOAFILE)]"		"Export $(_C)[$(DEBUGIT)]$(_D) results to a plain text file"
	@$(TABLE_M2) "$(_C)[$(CHECKIT)]"			"List system packages and versions $(_E)(see [Requirements])$(_D)"
	@$(TABLE_M2) "$(_C)[$(CHECKIT)-$(DOITALL)]"		"Complete $(_C)[$(CHECKIT)]$(_D) package list, and system information"
	@$(TABLE_M2) "$(_C)[$(CONFIGS)]"			"Show values of all $(_C)[$(COMPOSER_BASENAME) Variables]$(_D)"
	@$(TABLE_M2) "$(_C)[$(CONFIGS)-$(DOITALL)]"		"Complete $(_C)[$(CONFIGS)]$(_D), including environment variables"
	@$(TABLE_M2) "$(_C)[$(CONFIGS)$(.)$(_N)*$(_C)]"		"Export individual $(_C)[Composer Variables]$(_D) values"
	@$(TABLE_M2) "$(_C)[$(CONFIGS)$(.)yml]"			"JSON export of \`$(_M)$(COMPOSER_YML)$(_D)\` configuration"
	@$(TABLE_M2) "$(_C)[$(TARGETS)]"			"List all available targets for the current directory"
	@$(TABLE_M2) "$(_C)[$(PROCESS)]"			"All process counts and details under $(_H)[COMPOSER_ROOT]$(_D)"
	@$(TABLE_M2) "$(_C)[$(PROCESS)-$(_N)*$(_C)]"		"Additionally select matching top-level processes"
	@$(TABLE_M2) "$(_C)[$(DOSETUP)]"			"Create and link a \`$(_M)$(COMPOSER_CMS)$(_D)\` in current directory"
	@$(TABLE_M2) "$(_C)[$(CONVICT)]"			"$(_C)[Git]$(_D) commit of current directory tree or $(_C)[c_list]$(_D)"
	@$(TABLE_M2) "$(_C)[$(CONVICT)-$(DOITALL)]"		"Automatic $(_C)[$(CONVICT)]$(_D), without \`$(_C)\$$EDITOR$(_D)\` step"
	@$(TABLE_M2) "$(_C)[$(EXPORTS)]"			"Synchronize \`$(_M)$(notdir $(COMPOSER_EXPORT_DEFAULT))$(_D)\` export of $(_H)[COMPOSER_ROOT]$(_D)"
	@$(TABLE_M2) "$(_C)[$(EXPORTS)-$(DOITALL)]"		"Recursively, and publish to upstream hosting providers"
	@$(TABLE_M2) "$(_C)[$(EXPORTS)-$(PUBLISH)]"		"Publish only, without synchronizing first"
	@$(TABLE_M2) "$(_C)[$(_N)*$(_C)-$(EXPORTS)]"		"Targets named this way will also be run by $(_C)[$(EXPORTS)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-library]"		"Build or update the $(_H)[COMPOSER_LIBRARY]$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(PRINTER)]"		"$(_H)[COMPOSER_LIBRARY]$(_D) for current directory or $(_C)[c_list]$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(PRINTER)-$(DOITALL)]"	"Do $(_C)[$(PUBLISH)-$(PRINTER)]$(_D) for current directory tree"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(PRINTER)-$(PRINTER)]"	"All metadata fields and values, sorted by most used"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(PRINTER)-$(DONOTDO)]"	"List files which are missing metadata fields"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(PRINTER).$(_N)*$(_C)]"	"Direct export of metadata or index, $(_C)[c_list]$(_D) searchable"
	@$(TABLE_M2) "$(_C)[$(EXTRACT)]"			"Reverses $(_C)[$(PANDOC_NAME)]$(_D) to export documents to \`$(_M)$(TMPL_INPUT)$(_D)\`"

########################################
#### {{{4 $(HELPOUT)-targets-internal
########################################

.PHONY: $(HELPOUT)-targets_internal_%
$(HELPOUT)-targets_internal_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Internal Targets); fi
	@$(TABLE_M2) "$(_H)Target"				"$(_H)Purpose"
	@$(TABLE_M2_HEADER_L)
	@$(TABLE_M2) "$(_C)[$(HELPOUT)-$(HELPOUT)]"		"Complete \`$(_M)$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)$(_D)\` content $(_E)(similar to [$(HELPOUT)-$(DOITALL)])$(_D)"
	@$(TABLE_M2) "$(_C)[$(HELPOUT)-$(EXAMPLE)]"		"Animated demonstration, for screenshots and for fun!$(_D)"
	@$(TABLE_M2) "$(_C)[$(HEADERS)]"			"Series of targets that handle all informational output"
	@$(TABLE_M2) "$(_C)[$(HEADERS)-$(EXAMPLE)]"		"For testing default $(_C)[$(HEADERS)]$(_D) output"
	@$(TABLE_M2) "$(_C)[$(HEADERS)-$(EXAMPLE)-$(DOITALL)]"	"For testing complete $(_C)[$(HEADERS)]$(_D) output"
	@$(TABLE_M2) "$(_C)[$(MAKE_DB)]"			"Complete contents of $(_C)[GNU Make]$(_D) internal state"
	@$(TABLE_M2) "$(_C)[$(LISTING)]"			"Extracted list of all targets from $(_C)[$(MAKE_DB)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(NOTHING)]"			"Placeholder to specify or detect empty values"
	@$(TABLE_M2) "$(_C)[$(DISTRIB)-$(TESTING)]"		"Full validation pass, with $(_C)[$(DEBUGIT)]$(_D), skips $(_C)[$(UPGRADE)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(CREATOR)]"			"Extracts embedded files from \`$(_M)$(MAKEFILE)$(_D)\`"
	@$(TABLE_M2) "$(_C)[$(CREATOR)-$(DOITALL)]"		"Also builds all \`$(_M)$(OUT_README).$(_N)*$(_D)\` output files"
	@$(TABLE_M2) "$(_C)[$(TESTING)]"			"Test suite, validates all supported features"
	@$(TABLE_M2) "$(_C)[$(TESTING)-$(TOAFILE)]"		"Export $(_C)[$(TESTING)]$(_D) results to a plain text file"
#>	@$(TABLE_M2) "$(_C)[$(TESTING)-dir]"			"Only create directory structure, and do $(_C)[$(DISTRIB)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(TESTING)-dir]"			"Only create directory structure, and do $(_C)[$(DOSETUP)]$(_D)"
	@$(TABLE_M2) "$(_C)[$(TESTING)-$(PRINTER)]"		"Output available test cases, for running directly"
	@$(TABLE_M2) "$(_C)[$(CHECKIT)-$(HELPOUT)]"		"Minimized $(_C)[$(CHECKIT)]$(_D) output $(_E)(used for [Requirements])$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(EXAMPLE)]"		"$(_C)[Static Websites]$(_D) example \`$(_M)$(notdir $(PUBLISH_ROOT))$(_D)\` in $(_H)[COMPOSER_DIR]$(_D)"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(EXAMPLE)-$(TESTING)]"	"Version configured to test specific variations"
	@$(TABLE_M2) "$(_C)[$(PUBLISH)-$(EXAMPLE)-$(CONFIGS)]"	"Only create directory structure and source files"
	@$(TABLE_M2) "$(_C)[$(SUBDIRS)]"			"Expands $(_C)[COMPOSER_SUBDIRS]$(_D) into \`$(_N)*$(_C)-$(_C)$(SUBDIRS)-$(_N)*$(_D)\` targets"
	@$(TABLE_M2) "$(_C)[$(PRINTER)-$(PRINTER)]"		"Same as $(_C)[$(PRINTER)]$(_D), but only lists the files $(_E)(no headers)"

########################################
### {{{3 $(HELPOUT)-examples
########################################

.PHONY: $(HELPOUT)-examples_%
$(HELPOUT)-examples_%:
	@if [ "$(*)" != "0" ]; then $(call TITLE_LN,$(*),Command Examples); fi
	@$(PRINT) "Create documents from source $(_C)[Markdown]$(_D) files"
	@$(PRINT) "$(_E)(see [Formatting Variables])$(_D):"
	@$(ENDOLINE)
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(OUT_README).$(EXTN_DEFAULT)"
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(OUT_MANUAL).$(EXTN_DEFAULT)$(_D) $(_E)c_list=\"$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT) $(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT)\"$(_D)"
	@$(ENDOLINE)
	@$(PRINT) "Save a persistent configuration"
	@$(PRINT) "$(_E)(see [Recommended Workflow] and [Configuration Settings])$(_D):"
	@$(ENDOLINE)
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(EXAMPLE)$(_D) >$(_M)$(COMPOSER_SETTINGS)"
	@$(PRINT) "$(CODEBLOCK)$(_C)\$$EDITOR$(_D) $(_M)$(COMPOSER_SETTINGS)"
	@$(PRINT) "$(CODEBLOCK)$(CODEBLOCK)$(_N)override$(_D) $(_C)COMPOSER_TARGETS$(_D) := $(_N)$(PHANTOM)$(_D) $(_E)$(OUT_MANUAL).$(EXTN_DEFAULT)$(_D)"
	@$(PRINT) "$(CODEBLOCK)$(CODEBLOCK)$(_N)override$(_D) $(_M)$(OUT_MANUAL).$(EXTN_DEFAULT)$(_D) := $(_E)$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT) $(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT)$(_D)"
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(CLEANER)"
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(DOITALL)"
	@$(ENDOLINE)
	@$(PRINT) "Recursively install and build an entire directory tree"
	@$(PRINT) "$(_E)(see [Recommended Workflow])$(_D):"
	@$(ENDOLINE)
	@$(PRINT) "$(CODEBLOCK)$(_C)cd$(_D) $(_M)$(EXPAND)/documents"
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_N)-f $(EXPAND)/$(COMPOSER_CMS)/$(MAKEFILE)$(_D) $(_M)$(DOSETUP)"
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_N)-f $(EXPAND)/$(COMPOSER_CMS)/$(MAKEFILE)$(_D) $(_M)$(INSTALL)-$(DOITALL)"
	@$(PRINT) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(DOITALL)-$(DOITALL)"
	@$(ENDOLINE)
	@$(PRINT) "See $(_C)[$(HELPOUT)-$(DOITALL)]$(_D) for full details and additional targets."

########################################
## {{{2 $(HELPOUT)-$(HELPOUT)
########################################

########################################
### {{{3 $(HELPOUT)-$(PUBLISH)
########################################

.PHONY: $(HELPOUT)-$(PUBLISH)
$(HELPOUT)-$(PUBLISH):
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) \
		c_site="1" \
		$(HELPOUT)-$(HELPOUT)

########################################
### {{{3 $(HELPOUT)-$(TYPE_PRES)
########################################

.PHONY: $(HELPOUT)-$(TYPE_PRES)
$(HELPOUT)-$(TYPE_PRES):
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) \
		$(HELPOUT)-$(HEADERS)-$(TYPE_PRES) \
		| $(SED) "/^[-][-][-][-]/,+1 d"
#>	@$(ENDOLINE)
#>	@$(LINERULE)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) \
		COMPOSER_DOITALL_$(HELPOUT)="$(TYPE_PRES)" \
		$(HELPOUT) \
		| $(SED) "/^[-][-][-][-]/,+1 d"

########################################
## {{{2 $(HELPOUT)-$(EXAMPLE)
########################################

override $(HELPOUT)-$(EXAMPLE)-$(DOSETUP) := \
	$(subst $(NULL) ,$(TOKEN),$(MAKE) J=$(TESTING_MAKEJOBS) $(CREATOR)-$(DOITALL)) \
	$(subst $(NULL) ,$(TOKEN),mkdir $(call /,$(TESTING))) \
	$(subst $(NULL) ,$(TOKEN),cd $(call /,$(TESTING))) \

override $(HELPOUT)-$(EXAMPLE)-$(LISTING) := \
	$(subst $(NULL) ,$(TOKEN),ls) \
	$(subst $(NULL) ,$(TOKEN),$(MAKE) -f ../$(MAKEFILE) $(DOSETUP)) \
	$(subst $(NULL) ,$(TOKEN),$(MAKE) $(EXAMPLE)$(.)md >$(COMPOSER_TINYNAME).md) \
	$(subst $(NULL) ,$(TOKEN),cat $(COMPOSER_TINYNAME).md) \
	$(subst $(NULL) ,$(TOKEN),$(MAKE) V=1 $(DOITALL)) \
	$(subst $(NULL) ,$(TOKEN),$(MAKE) $(COMPOSER_TINYNAME).$(EXTN_TEXT)) \
	$(subst $(NULL) ,$(TOKEN),ls) \
	$(subst $(NULL) ,$(TOKEN),head -n9 $(COMPOSER_TINYNAME).$(EXTN_HTML)) \
	$(subst $(NULL) ,$(TOKEN),sed -n '/<body>/,/<\/body>/p' $(COMPOSER_TINYNAME).$(EXTN_HTML)) \
	$(subst $(NULL) ,$(TOKEN),cat $(COMPOSER_TINYNAME).$(EXTN_TEXT)) \

.PHONY: $(HELPOUT)-$(EXAMPLE)
$(HELPOUT)-$(EXAMPLE):
	@$(RM) --recursive	$(COMPOSER_DIR)/$(call /,$(TESTING)) $($(DEBUGIT)-output)
	@$(foreach FILE,$($(HELPOUT)-$(EXAMPLE)-$(DOSETUP)),\
		$(call $(HELPOUT)-$(EXAMPLE)-$(PRINTER),$(FILE)); \
		$(call $(HELPOUT)-$(EXAMPLE)-$(DOITALL),$(FILE)); \
		$(call NEWLINE) \
	)
	@$(foreach FILE,$($(HELPOUT)-$(EXAMPLE)-$(LISTING)),\
		$(call $(HELPOUT)-$(EXAMPLE)-$(PRINTER),$(FILE)); \
		$(call $(HELPOUT)-$(EXAMPLE)-$(DOITALL),$(FILE),1); \
		$(call NEWLINE) \
	)
	@$(RM) --recursive	$(COMPOSER_DIR)/$(call /,$(TESTING)) $($(DEBUGIT)-output)

#> update: COMPOSER_CONV.*COMPOSER_TINYNAME
override $(HELPOUT)-$(EXAMPLE)-$(DOITALL) = \
	cd $(COMPOSER_DIR)$(if $(2),/$(call /,$(TESTING))) && \
		$(patsubst $(MAKE),$(call ENV_MAKE,,,$(COMPOSER_DOCOLOR)),\
		$(patsubst J=%,MAKEJOBS=%,\
		$(patsubst V=%,COMPOSER_DEBUGIT=%,\
		$(patsubst ls,$(LS),\
		$(patsubst mkdir,$(MKDIR),\
			$(subst $(TOKEN), ,$(1)) \
		))))) \
		2>&1 \
		| $(SED) \
			-e "s|$(COMPOSER_ROOT)|[$(COMPOSER_TINYNAME)]|g" \
			-e "/Could not find data file/d"

override $(HELPOUT)-$(EXAMPLE)-$(PRINTER) = \
	FILE="$(subst $(TOKEN), ,$(1))"; \
	$(ENDOLINE); \
	$(ECHO) "$(_F)\# "; \
	sleep 0.5; \
	NUM="0"; while [ "$${NUM}" -lt "$${\#FILE}" ]; do \
		$(ECHO) "$${FILE:$${NUM}:1}"; \
		NUM="$$($(EXPR) $${NUM} + 1)"; \
		sleep 0.1; \
	done; \
	sleep 0.5; \
	$(ENDOLINE)

########################################
## {{{2 $(HELPOUT)-$(DOITALL)
########################################

########################################
### {{{3 $(HELPOUT)-$(HEADERS)
########################################

.PHONY: $(HELPOUT)-$(HEADERS)-%
$(HELPOUT)-$(HEADERS)-%:
	@$(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-title)
	@$(call TITLE_LN,-1,$(COMPOSER_TECHNAME))
		@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-$(DOITALL)-header
		@$(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-files)
#> update: HELPOUT.*-links
		@if [ "$(*)" = "$(HELPOUT)" ] || [ "$(*)" = "$(TYPE_PRES)" ]; then \
			$(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-links); \
		fi
#>		@if [ "$(*)" = "$(HELPOUT)" ]; then \
#>			$(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-links_ext); \
#>		fi
	@$(call TITLE_LN,2,Overview)		; $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-overview)
		@$(call TITLE_END)
	@$(call TITLE_LN,2,Quick Start)		; $(PRINT) "Use \`$(_C)$(DOMAKE) $(HELPOUT)$(_D)\` to get started:"
		@$(ENDOLINE); $(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-usage
		@$(ENDOLINE); $(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-examples_0
		@$(call TITLE_END)
	@$(call TITLE_LN,2,Principles)		; $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-goals)
		@$(call TITLE_END)
	@$(call TITLE_LN,2,Requirements)	; $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-require)
		@$(ENDOLINE); $(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(CHECKIT)-$(HELPOUT)
		@$(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-require_post)
		@$(call TITLE_END)
#>	@$(call TITLE_END)

########################################
### {{{3 $(HELPOUT)-$(@)
########################################

.PHONY: $(HELPOUT)-%
$(HELPOUT)-%:
	@$(if $(and $(c_site),$(filter $(HELPOUT),$(*))),\
		$(eval export override COMPOSER_DOITALL_$(HELPOUT) := $(PUBLISH)) \
	)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-$(HEADERS)-$(*)
	@$(call TITLE_LN,1,$(COMPOSER_BASENAME) Operation,1)
	@$(call TITLE_LN,2,Recommended Workflow)	; $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-workflow)	; $(call TITLE_END)
	@$(call TITLE_LN,2,Document Formatting)		; $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-formatting)	; $(call TITLE_END)
	@$(call TITLE_LN,2,Configuration Settings)	; $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-settings)	; $(call TITLE_END)
	@$(call TITLE_LN,2,Precedence Rules)		; $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-rules)	; $(call TITLE_END)
	@$(call TITLE_LN,2,Advanced Usage)		; $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-advanced)	; $(call TITLE_END)
#>	@$(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-variables_title_1
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-variables_format_2		; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-variables_format)	; $(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-variables_control_2		; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-variables_control)	; $(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-variables_helper_2		; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-variables_helper)	; $(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-variables_export_2		; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-variables_export)	; $(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-website_title_1
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-website_config_2		\
		$(if $(filter $(COMPOSER_DOCOLOR)$(HELPOUT),$(*)),| $(SED) -e "s|([<*])|\\\\\1|g" -e "s|^[\\\\]||g" -e "s%([^[:space:]])[|]([^[:space:]])%\1\\\\|\2%g") \
																	; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-website_config)		; $(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-website_helpers_2		\
		$(if $(filter $(COMPOSER_DOCOLOR)$(HELPOUT),$(*)),| $(SED) -e "s|([<*])|\\\\\1|g" -e "s|^[\\\\]||g" -e "s%([^[:space:]])[|]([^[:space:]])%\1\\\\|\2%g") \
																	; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-website_helpers)		; $(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-website_library_2		\
		$(if $(filter $(COMPOSER_DOCOLOR)$(HELPOUT),$(*)),| $(SED) -e "s|([<*])|\\\\\1|g" -e "s|^[\\\\]||g" -e "s%([^[:space:]])[|]([^[:space:]])%\1\\\\|\2%g") \
																	; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-website_library)		; $(call TITLE_END)
#>	@$(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-targets_title_1
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-targets_primary_2		; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-targets_primary)		; $(call TITLE_END)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-targets_additional_2		; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-targets_additional)	; $(call TITLE_END)
	@if [ "$(*)" = "$(HELPOUT)" ]; then \
		$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-targets_internal_2	; $(ENDOLINE); $(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-targets_internal)	; $(call TITLE_END); \
	fi
#>	@$(call TITLE_END)
	@if [ "$(*)" = "$(HELPOUT)" ]; then \
		$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-$(PRINTER); \
	fi
	@if [ "$(COMPOSER_DOITALL_$(HELPOUT))" != "$(PUBLISH)" ]; then \
		$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-footer; \
	fi

########################################
### {{{3 $(HELPOUT)-$(PRINTER)
########################################

#> $(HELPOUT)-$(TARGETS) > $(HELPOUT)-$(PRINTER)

.PHONY: $(HELPOUT)-$(PRINTER)
$(HELPOUT)-$(PRINTER):
	@$(call TITLE_LN,1,Reference)
#> update: HELPOUT.*-links
	@$(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-links_ext); \
		$(ENDOLINE)
	@$(call ENV_MAKE,,$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(HELPOUT)) $(HELPOUT)-$(TARGETS)
	@$(call TITLE_LN,2,Configuration,1)
	@$(ENDOLINE); $(PRINT) "$(call $(HELPOUT)-$(DOITALL)-section,$(PANDOC_NAME) Extensions)"
	@$(ENDOLINE); $(PRINT) "$(_C)[$(COMPOSER_BASENAME)]$(_D) uses the \`$(_M)$(TMPL_INPUT)$(_D)\` input format, with these extensions:"
	@$(ENDOLINE); $(foreach FILE,$(PANDOC_EXTENSIONS_FROM),\
		$(PRINT) "$(CODEBLOCK)$(_E)$(FILE)"; \
	)
	@$(ENDOLINE); $(PRINT) "Complete list of all $(_C)[$(PANDOC_NAME)]$(_D) input extensions $(_E)(\`$(DIVIDE)\` default -- \`$(MARKER)\` modified)$(_D):"
	@$(ENDOLINE); $(call $(HELPOUT)-$(PRINTER)-extensions,$(TMPL_INPUT),$(PANDOC_EXTENSIONS_FROM))
#> update: EXTRACT.*MAKECMDGOALS
	@$(ENDOLINE); $(PRINT) "When reading \`$(_M)$(TYPE_HTML)$(_D)\` files with $(_C)[$(EXTRACT)]$(_D), these import extensions are used:"
	@$(ENDOLINE); $(call $(HELPOUT)-$(PRINTER)-extensions,$(TMPL_HTML),$(PANDOC_EXTENSIONS_HTML))
	@$(ENDOLINE); $(PRINT) "When reading \`$(_M)$(TYPE_DOCX)$(_D)\` files with $(_C)[$(EXTRACT)]$(_D), these import extensions are used:"
	@$(ENDOLINE); $(call $(HELPOUT)-$(PRINTER)-extensions,$(TMPL_DOCX),$(PANDOC_EXTENSIONS_DOCX))
	@$(ENDOLINE); $(PRINT) "$(call $(HELPOUT)-$(DOITALL)-section,$(PANDOC_NAME) Formats)"
	@$(ENDOLINE); $(PRINT) "All $(_C)[c_type]$(_D) values supported directly by $(_C)[$(PANDOC_NAME)]$(_D) $(_E)(with \`$(MARKER) c_type\` markers)$(_D):"
	@$(ENDOLINE); $(call $(HELPOUT)-$(PRINTER)-formats)
	@$(ENDOLINE); $(PRINT) "$(call $(HELPOUT)-$(DOITALL)-section,Templates)"
	@$(ENDOLINE); $(PRINT) "The $(_C)[$(INSTALL)]$(_D) target \`$(_M)$(MAKEFILE)$(_D)\` template $(_E)(for reference only)$(_D):"
	@$(ENDOLINE); $(call $(.)$(EXAMPLE)-$(INSTALL))			$(call $(HELPOUT)-$(PRINTER)-$(EXAMPLE))
	@$(ENDOLINE); $(PRINT) "Use the $(_C)[$(EXAMPLE)]$(_D) target to create \`$(_M)$(COMPOSER_SETTINGS)$(_D)\` files:"
	@$(ENDOLINE); $(call $(.)$(EXAMPLE))				$(call $(HELPOUT)-$(PRINTER)-$(EXAMPLE))
	@$(ENDOLINE); $(PRINT) "Use the $(_C)[$(EXAMPLE)$(.)yml]$(_D) target to create \`$(_M)$(COMPOSER_YML)$(_D)\` files:"
	@$(ENDOLINE); $(call $(.)$(EXAMPLE)$(.)yml)			$(call $(HELPOUT)-$(PRINTER)-$(EXAMPLE))
	@$(ENDOLINE); $(PRINT) "Use the $(_C)[$(EXAMPLE)$(.)md]$(_D) target to create new \`$(_M)$(TMPL_INPUT)$(_D)\` files:"
	@$(ENDOLINE); $(call $(.)$(EXAMPLE)$(.)md)			$(call $(HELPOUT)-$(PRINTER)-$(EXAMPLE))
	@$(ENDOLINE); $(PRINT) "$(call $(HELPOUT)-$(DOITALL)-section,Defaults)"
	@$(ENDOLINE); $(PRINT) "Default \`$(_M)$(COMPOSER_SETTINGS)$(_D)\` in the $(_C)[$(COMPOSER_BASENAME)]$(_D) directory:"
	@$(ENDOLINE); $(call DO_HEREDOC,HEREDOC_COMPOSER_MK)		$(call $(HELPOUT)-$(PRINTER)-$(EXAMPLE))
#> update: $(HOME)
	@$(ENDOLINE); $(PRINT) "Example user \`$(_M)$(COMPOSER_SETTINGS)$(_D)\` in the \`$(_M)$(call COMPOSER_CONV,,$(COMPOSER_ART))$(_D)\` directory:"
	@$(ENDOLINE); $(call DO_HEREDOC,HEREDOC_COMPOSER_MK_HOME)	$(call $(HELPOUT)-$(PRINTER)-$(EXAMPLE))
	@$(ENDOLINE); $(PRINT) "Template \`$(_M)$(COMPOSER_YML)$(_D)\` in the \`$(_M)$(call COMPOSER_CONV,,$(COMPOSER_ART))$(_D)\` directory:"
	@$(ENDOLINE); $(call DO_HEREDOC,HEREDOC_COMPOSER_YML)		$(call $(HELPOUT)-$(PRINTER)-$(EXAMPLE))
	@$(call TITLE_END)
	@$(call TITLE_LN,2,Reserved,1)
	@$(ENDOLINE); $(PRINT) "$(call $(HELPOUT)-$(DOITALL)-section,Target Names)"
	@$(ENDOLINE); $(PRINT) "Do not create targets which match these, or use them as prefixes:"
	@$(ENDOLINE); $(eval override LIST := $(COMPOSER_RESERVED)) \
		$(foreach FILE,$(sort $(LIST)),\
			$(PRINT) "$(CODEBLOCK)$(_E)$(FILE)"; \
			$(call NEWLINE) \
		)
	@$(ENDOLINE); $(PRINT) "$(call $(HELPOUT)-$(DOITALL)-section,Variable Names)"
	@$(ENDOLINE); $(PRINT) "Do not create variables which match these, and avoid similar names:"
#> update: $(1).$(2)+$(3).$(4)
	@$(ENDOLINE); $(eval override LIST := $(shell \
			$(SED) -n \
				-e "s|^$(call COMPOSER_REGEX_OVERRIDE).*$$|\1|gp" \
				-e "s|^$(call COMPOSER_REGEX_OVERRIDE,,1).*$$|\1|gp" \
				-e "s|^$(call COMPOSER_REGEX_DEFINE).*$$|\2|gp" \
				$(COMPOSER) \
			| $(SED) "/[$$][(]1[)][.][$$][(]2[)][+][$$][(]3[)][.][$$][(]4[)]/d" \
		)) \
		$(foreach FILE,$(sort $(LIST)),\
			$(PRINT) "$(CODEBLOCK)$(_E)$(FILE)"; \
			$(call NEWLINE) \
		)
	@$(call TITLE_END)
#>	@$(call TITLE_END)

########################################
### {{{3 $(HELPOUT)-$(PRINTER)-%
########################################

########################################
#### {{{4 $(HELPOUT)-$(PRINTER)-$(EXAMPLE)
########################################

override $(HELPOUT)-$(PRINTER)-$(EXAMPLE) = \
	| $(SED) \
		-e "s|^[\t]+|$(CODEBLOCK)|g" \
		-e "s|[\t]+| |g" \
		-e "s|^|$(CODEBLOCK)|g" \
		-e "s|[[:space:]]+$$||g"

########################################
#### {{{4 $(HELPOUT)-$(PRINTER)-extensions
########################################

override $(HELPOUT)-$(PRINTER)-extensions = \
	$(PRINT) "$(CODEBLOCK)$(_E)$(EXPAND)/$(PANDOC_BIN_NAME) $(PANDOC_EXTENSIONS)=\"$(1)\""; \
	$(foreach FILE,$(shell $(PANDOC) $(PANDOC_EXTENSIONS)="$(1)"),\
		$(PRINT) "$(CODEBLOCK)$(_E)$(FILE)$(if $(filter \
			$(2) ,\
			$(FILE) \
		), $(DIVIDE),$(if $(filter \
			$(patsubst +%,%,$(patsubst -%,%,$(2))) ,\
			$(patsubst +%,%,$(patsubst -%,%,$(FILE))) \
		), $(MARKER)))"; \
	)

########################################
#### {{{4 $(HELPOUT)-$(PRINTER)-formats
########################################

override $(HELPOUT)-$(PRINTER)-formats = \
	$(PRINT) "$(CODEBLOCK)$(_E)$(EXPAND)/$(PANDOC_BIN_NAME) $(PANDOC_OUTPUT_FORMATS)"; \
	$(foreach FILE,$(shell $(PANDOC) $(PANDOC_OUTPUT_FORMATS)),\
		$(PRINT) "$(CODEBLOCK)$(_E)$(FILE) $(strip \
			$(foreach TYPE,$(TYPE_TARGETS_LIST),$(if \
				$(filter $(FILE),$(TMPL_$(TYPE))),$(MARKER) $(TYPE_$(TYPE))) \
			) \
		)"; \
	)

########################################
### {{{3 $(HELPOUT)-$(TARGETS)
########################################

#> $(HELPOUT)-$(TARGETS) > $(HELPOUT)-$(PRINTER)

.PHONY: $(HELPOUT)-$(TARGETS)
$(HELPOUT)-$(TARGETS):
	@$(eval override LIST := $(shell $(call $(HELPOUT)-$(TARGETS)-titles) \
		))$(foreach FILE,$(subst |, ,$(subst $(NULL) ,$(TOKEN),$(LIST))),\
			$(PRINT) "$(_S)[$(strip $(subst $(TOKEN), ,$(FILE)))]: #$(shell \
				$(call $(HELPOUT)-$(TARGETS)-format,$(FILE)) \
			)"; \
			$(call NEWLINE) \
		)
	@$(ENDOLINE)
	@$(eval override LIST := $(shell $(call $(HELPOUT)-$(TARGETS)-sections) \
			| $(SED) "/[/]/d" \
		))$(foreach FILE,$(subst |, ,$(subst $(NULL) ,$(TOKEN),$(LIST))),\
			$(PRINT) "$(_S)[$(strip $(subst $(TOKEN), ,$(FILE)))]: #$(shell \
				$(call $(HELPOUT)-$(TARGETS)-format,$(FILE)) \
			)"; \
			$(call NEWLINE) \
		)
	@$(ENDOLINE)
	@$(eval override LIST := $(shell $(call $(HELPOUT)-$(TARGETS)-sections) \
			| $(SED) -n "/[/]/p" \
		))$(foreach FILE,$(subst |, ,$(subst $(NULL) ,$(TOKEN),$(LIST))),\
			$(PRINT) "$(_S)[$(strip $(subst $(TOKEN), ,$(FILE)))]: #$(shell \
				$(call $(HELPOUT)-$(TARGETS)-format,$(FILE)) \
			)"; \
			$(call NEWLINE) \
		)
	@$(ENDOLINE)
	@$(eval override LIST := $(shell $(call $(HELPOUT)-$(TARGETS)-sections) \
			| $(SED) -n "/[/]/p" \
		))$(foreach FILE,$(subst |, ,$(subst $(NULL) ,$(TOKEN),$(LIST))),\
			$(foreach ITEM,$(subst /, ,$(FILE)),\
				$(PRINT) "$(_S)[$(strip $(subst $(TOKEN), ,$(ITEM)))]: #$(shell \
					$(call $(HELPOUT)-$(TARGETS)-format,$(FILE)) \
				)"; \
				$(call NEWLINE) \
			) \
		)
ifneq ($(COMPOSER_DEBUGIT),)
	@$(ENDOLINE)
	@$(eval override LIST := $(shell $(call $(HELPOUT)-$(TARGETS)-titles) \
		))$(foreach FILE,$(subst |, ,$(subst $(NULL) ,$(TOKEN),$(LIST))),\
			$(PRINT) "$(_N)[$(strip $(subst $(TOKEN), ,$(FILE)))]"; \
			$(call NEWLINE) \
		)
	@$(ENDOLINE)
	@$(eval override LIST := $(shell $(call $(HELPOUT)-$(TARGETS)-sections) \
			| $(TR) '/' '|' \
		))$(foreach FILE,$(subst |, ,$(subst $(NULL) ,$(TOKEN),$(LIST))),\
			$(PRINT) "$(_N)[$(strip $(subst $(TOKEN), ,$(FILE)))]"; \
			$(call NEWLINE) \
		)
endif

########################################
### {{{3 $(HELPOUT)-$(TARGETS)-%
########################################

########################################
#### {{{4 $(HELPOUT)-$(TARGETS)-titles
########################################

override $(HELPOUT)-$(TARGETS)-titles = \
	$(SED) -n -e "s|^.+TITLE_LN[,][^,]+[,]([^,]+).*.$$|\1|gp" $(COMPOSER) \
	| $(SED) \
		-e "s|.;[[:space:]]+f$$||g" \
		-e "s|.[[:space:]]+$$||g" \
		-e "s|.[[:space:]]+;.+$$||g" \
		-e "/DIVIDE/d" \
		-e "s|$$|\||g"

########################################
#### {{{4 $(HELPOUT)-$(TARGETS)-sections
########################################

override $(HELPOUT)-$(TARGETS)-sections = \
	$(SED) -n "s|^.+[-]section[,](.+)[)][\"]?$$|\1|gp" $(COMPOSER) \
	| $(SED) \
		-e "s|^[[:space:]]+||g" \
		-e "s|[[:space:]]+$$||g" \
		-e "s|\\\\||g" \
		-e "s|$$|\||g"

########################################
#### {{{4 $(HELPOUT)-$(TARGETS)-format
########################################

#> update: $(HELPOUT)-$(TARGETS)-format

override $(HELPOUT)-$(TARGETS)-format = \
	$(ECHO) "$(strip $(subst $(TOKEN), ,$(1)))" \
	| $(TR) 'A-Z' 'a-z' \
	| $(SED) \
		-e "s|-|DASH|g" \
		-e "s|_|UNDER|g" \
	| $(SED) \
		-e "s|[[:punct:]]||g" \
		-e "s|[[:space:]]|-|g" \
	| $(SED) \
		-e "s|DASH|-|g" \
		-e "s|UNDER|_|g"

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-%
########################################

#> $(HELPOUT)-$(DOITALL)-* > $(HELPOUT)-$(DOITALL)-%

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-title
########################################

override define $(HELPOUT)-$(DOITALL)-title =
$(_M)---$(_D)
$(_M)$(PUBLISH_METATITL): "$(COMPOSER_HEADLINE)"$(_D)
$(_M)$(PUBLISH_METADESC): "$(COMPOSER_METADESC)"$(_D)
$(_M)$(PUBLISH_METADATE): "$(COMPOSER_VERSION) ($(COMPOSER_RELDATE))"$(_D)
$(_M)$(PUBLISH_METAAUTH): "$(COMPOSER_COMPOSER)"$(_D)
$(_M)---$(_D)
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-header
########################################

.PHONY: $(HELPOUT)-$(DOITALL)-header
$(HELPOUT)-$(DOITALL)-header:
	@$(TABLE_M2) "$(_H)![$(COMPOSER_BASENAME) Icon]"	"$(_H)\"Creating Made Simple.\""
	@$(TABLE_M2_HEADER_L)
	@$(TABLE_M2) "$(_C)[$(COMPOSER_FULLNAME)]"		"$(_C)[$(COMPOSER_LICENSE)]"
	@$(TABLE_M2) "$(_C)[$(COMPOSER_COMPOSER)]"		"$(_C)[$(COMPOSER_CONTACT)]"

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-files
########################################

#> update: COMPOSER_TARGETS.*=

override define $(HELPOUT)-$(DOITALL)-files =
$(_S)--$(_D) $(_N)Formats:$(_D)   $(_S)[$(_N)webpage$(_S)]($(_N)$(OUT_README).$(PUBLISH).$(EXTN_HTML)$(_S))$(_D)
$(_S)/$(_D)                $(_S)[$(_N)$(EXTN_HTML)$(_S)]($(_N)$(OUT_README).$(EXTN_HTML)$(_S))$(_D)
$(_S)/$(_D)                 $(_S)[$(_N)$(EXTN_LPDF)$(_S)]($(_N)$(OUT_README).$(EXTN_LPDF)$(_S))$(_D)
$(_S)/$(_D)                $(_S)[$(_N)$(EXTN_EPUB)$(_S)]($(_N)$(OUT_README).$(EXTN_EPUB)$(_S))$(_D)
$(_S)/$(_D)       $(_S)[$(_N)$(EXTN_PRES)$(_S)]($(_N)$(OUT_README).$(EXTN_PRES)$(_S))$(_D)
$(_S)/$(_D)                $(_S)[$(_N)$(EXTN_DOCX)$(_S)]($(_N)$(OUT_README).$(EXTN_DOCX)$(_S))$(_D)
endef
#>$(_S)/$(_D)                $(_S)[$(_N)$(EXTN_PPTX)$(_S)]($(_N)$(OUT_README).$(EXTN_PPTX)$(_S))$(_D)
#>$(_S)/$(_D)                 $(_S)[$(_N)$(EXTN_TEXT)$(_S)]($(_N)$(OUT_README).$(EXTN_TEXT)$(_S))$(_D)
#>$(_S)/$(_D)              $(_S)[$(_N)$(EXTN_LINT)$(_S)]($(_N)$(OUT_README).$(EXTN_LINT)$(_S))$(_D)

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-links
########################################

#> update: COMPOSER_TARGETS.*=
#> update: HELPOUT.*-links

override define $(HELPOUT)-$(DOITALL)-links =
$(_E)[$(COMPOSER_BASENAME)]: $(COMPOSER_HOMEPAGE)$(_D)
$(_E)[$(COMPOSER_FULLNAME)]: $(COMPOSER_REPOPAGE)/tree/$(COMPOSER_VERSION)$(_D)
$(_E)[$(COMPOSER_LICENSE)]: $(OUT_LICENSE).$(EXTN_DEFAULT)$(_D)
$(_E)[$(COMPOSER_COMPOSER)]: $(COMPOSER_HOMEPAGE)$(_D)
$(_E)[$(COMPOSER_CONTACT)]: mailto:$(COMPOSER_CONTACT)?subject=$(subst $(NULL) ,%20,$(COMPOSER_TECHNAME))%20Submission&body=Thank%20you%20for%20sending%20a%20message%21$(_D)

$(_S)<!-- #$(MARKER)$(_D) $(_S)[$(COMPOSER_LICENSE)]: $(COMPOSER_REPOPAGE)/blob/main/$(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT)$(_D) $(_S)-->$(_D)
$(_S)[$(COMPOSER_BASENAME) Icon]: $(call COMPOSER_CONV,,$(COMPOSER_IMAGES))/icon-$(lastword $(DIST_ICON_VER)).png$(_D)
$(_S)[$(COMPOSER_BASENAME) Screenshot]: $(call COMPOSER_CONV,,$(COMPOSER_IMAGES))/screenshot-$(lastword $(DIST_SHOT_VER)).png$(_D)

$(_S)[$(DESC_HTML)]: #html$(_D)
$(_S)[$(DESC_LPDF)]: #pdf$(_D)
$(_S)[$(DESC_EPUB)]: #epub$(_D)
$(_S)[$(DESC_PRES)]: #revealjs-presentations$(_D)
$(_S)[$(DESC_DOCX)]: #microsoft-word--powerpoint$(_D)
$(_S)[$(DESC_PPTX)]: #microsoft-word--powerpoint$(_D)
$(_S)[$(DESC_TEXT)]: #plain-text$(_D)
$(_S)[$(DESC_LINT)]: #pandoc-markdown$(_D)
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-links_ext
########################################

#> update: HELPOUT.*-links

override define $(HELPOUT)-$(DOITALL)-links_ext =
$(_S)<!-- #$(MARKER)$(_D) $(_S)[Markdown]: http://daringfireball.net/projects/markdown$(_D) $(_S)-->$(_D)
$(_S)<!-- #$(MARKER)$(_D) $(_S)[Markdown]: https://commonmark.org$(_D) $(_S)-->$(_D)
$(_E)[Markdown]: https://pandoc.org/MANUAL.html#pandocs-markdown$(_D)

$(_E)[GNU Bash]: http://www.gnu.org/software/bash$(_D)
$(_E)[GNU Coreutils]: http://www.gnu.org/software/coreutils$(_D)
$(_E)[GNU Findutils]: http://www.gnu.org/software/findutils$(_D)
$(_E)[GNU Sed]: http://www.gnu.org/software/sed$(_D)
$(_E)[Util-Linux]: https://github.com/util-linux/util-linux$(_D)
$(_E)[GNU Make]: http://www.gnu.org/software/make$(_D)
$(foreach FILE,$(REPOSITORIES_LIST),\
$(call NEWLINE)$(_E)[$($(FILE)_NAME)]: $($(FILE)_HOME)$(_D) \
)

$(_E)[$(PDF_LATEX_NAME)]: $(PDF_LATEX_HOME)$(_D)

$(_S)[GNU Diffutils]: http://www.gnu.org/software/diffutils$(_D)
$(_S)[Git SCM]: https://git-scm.com$(_D)
$(_S)[Git]: https://git-scm.com$(_D)
$(_S)[Procps]: https://gitlab.com/procps-ng/procps$(_D)
$(_S)[Rsync]: https://rsync.samba.org$(_D)
$(_S)[npm]: https://www.npmjs.com$(_D)

$(_S)[GNU]: http://www.gnu.org$(_D)
$(_S)[GNU/Linux]: https://gnu.org/gnu/linux-and-gnu.html$(_D)
$(_S)[Windows Subsystem for Linux]: https://docs.microsoft.com/en-us/windows/wsl$(_D)
$(_S)[MacPorts]: https://www.macports.org$(_D)
$(_S)[htop]: https://htop.dev$(_D)

$(_S)[GitHub]: https://github.com$(_D)
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-section
########################################

override define $(HELPOUT)-$(DOITALL)-section =
$(_S)###$(_D) $(_H)$(1)$(_D) $(_S)###$(_D)
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-overview
########################################

#> update: COMPOSER_METADESC

override define $(HELPOUT)-$(DOITALL)-overview =
**$(_C)[$(COMPOSER_BASENAME)]$(_D) is a powerful and feature-rich $(_C)[Markdown]$(_D) publisher and static
website generator** based on $(_C)[$(PANDOC_NAME)]$(_D), $(_C)[$(BOOTSTRAP_NAME)]$(_D) and $(_C)[GNU Make]$(_D).  It is a
document and website build system that processes directories or individual files
in an extended $(_C)[Markdown]$(_D) format.  It has years of development, with a complete
testing suite, and is highly performant.  It's unique and comprehensive library
feature does not exist in any other known static website generator, making it an
ideal choice for publishing repositories of written content.  It also supplants
all known $(_C)[$(PANDOC_NAME)]$(_D) wrapping tools.

$(_F)**COMPOSER IS CURRENTLY IN ACTIVE DEVELOPMENT TOWARDS v4.0 AND v5.0 RELEASE
MILESTONES COMING IN EARLY 2027, WHICH WILL BE STABLE, FEATURE-COMPLETE, AND
READY FOR PRODUCTION.  THE v3.1 RELEASE IS STABLE, BUT ANTIQUATED.  ONLY USE
LATEST COMMITS FOR EXPLORATION OF PENDING FINALIZATION FOR EXPANSIVE LIST OF NEW
FEATURES.  EACH COMMIT SHOULD GENERALLY BE RUN-STABLE, BUT BEHAVIOR AND
CONFIGURATION OPTIONS MAY CHANGE AS DEVELOPMENT CONTINUES.**$(_D)

Traditionally, CMS stands for $(_M)Content Management System$(_D).  $(_C)[$(COMPOSER_BASENAME)]$(_D) is designed
to be a $(_M)Content **Make** System$(_D).  Written content is vastly easier to manage as
plain text, which can be crafted with simple editors and tracked with revision
control.  However, professional documentation, publications, and websites
require formatting that is polished and dynamic.

$(_C)[$(PANDOC_NAME)]$(_D) is an extremely powerful document conversion tool, and is a widely used
standard for processing $(_C)[Markdown]$(_D) into other formats.  While it has reasonable
defaults, there are a large number of options, and additional tools are required
for some formats and features.

$(_C)[$(COMPOSER_BASENAME)]$(_D) consolidates all the necessary components, simplifies the options,
and prettifies the output formats, all in one place.  It also serves as a build
system, so that large repositories can be managed as documentation archives or
published as $(_C)[Static Websites]$(_D).

$(_N)![$(COMPOSER_BASENAME) Screenshot]($(call COMPOSER_CONV,,$(COMPOSER_IMAGES))/screenshot-$(lastword $(DIST_SHOT_VER)).png)$(_S)\\$(_D)
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-goals
########################################

override define $(HELPOUT)-$(DOITALL)-goals =
The guiding principles of $(_C)[$(COMPOSER_BASENAME)]$(_D):

  * All source files in readable plain text
  * Professional output, suitable for publication
  * Minimal dependencies, and entirely command-line driven
  * Separate content and formatting; writing and publishing are independent
  * Inheritance and dependencies; global, tree, directory and file overrides
  * Fast; both to initiate commands and for processing to complete

Direct support for key document types $(_E)(see [Document Formatting])$(_D):

  * $(_C)[Static Websites]$(_D)
  * $(_C)[HTML]$(_D)
  * $(_C)[PDF]$(_D)
  * $(_C)[EPUB]$(_D)
  * $(_C)[$(REVEALJS_NAME) Presentations]$(_D)
  * $(_C)[Microsoft Word & PowerPoint]$(_D)
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-require
########################################

override define $(HELPOUT)-$(DOITALL)-require =
$(_C)[$(COMPOSER_BASENAME)]$(_D) has almost no external dependencies.  All needed components are
integrated directly into the repository, including $(_C)[$(PANDOC_NAME)]$(_D) and $(_C)[$(YQ_NAME)]$(_D).
$(_C)[$(COMPOSER_BASENAME)]$(_D) does require a minimal command-line environment based on $(_N)[GNU]$(_D) tools,
particularly $(_C)[GNU Make]$(_D), which is standard for all $(_N)[GNU/Linux]$(_D) systems.  The
$(_N)[Windows Subsystem for Linux]$(_D) for Windows and $(_N)[MacPorts]$(_D) for macOS both provide
suitable environments.

The one large external requirement is $(_C)[$(PDF_LATEX_NAME)]$(_D), and it can be installed using
the package managers of each of the above systems.  It is only necessary for
creating $(_C)[PDF]$(_D) files.

Below are the versions of the components in the repository, and the tested
versions of external tools for this iteration of $(_C)[$(COMPOSER_BASENAME)]$(_D).  Use $(_C)[$(CHECKIT)]$(_D) to
validate your system.

The versions of the integrated repositories can be changed, if desired $(_E)(see
[Repository Versions])$(_D).
endef

override define $(HELPOUT)-$(DOITALL)-require_post =
$(_C)[$(MDVIEWER_NAME)]$(_D) is included both for its $(_M)CSS$(_D) stylesheets, and for real-time
rendering of $(_C)[Markdown]$(_D) files as they are being written.  To install, follow the
instructions in the `$(_M)README.md$(_D)`.

$(_C)[$(FIREBASE_NAME)]$(_D) is only necessary when configured for uploading via the
$(_C)[$(EXPORTS)-$(DOITALL)]$(_D) and $(_C)[$(EXPORTS)-$(PUBLISH)]$(_D) targets.  Use the $(_C)[$(UPGRADE)]$(_D)-`$(_M)$(notdir $(FIREBASE_DIR))$(_D)`
target to build the $(_C)[$(COMPOSER_BASENAME)]$(_D) version with $(_C)[npm]$(_D).
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-workflow
########################################

override define $(HELPOUT)-$(DOITALL)-workflow =
#WORK

$(call $(HELPOUT)-$(DOITALL)-section,Directory Tree)

The ideal workflow is to put $(_C)[$(COMPOSER_BASENAME)]$(_D) in a top-level `$(_M)$(COMPOSER_CMS)$(_D)` for each
directory tree you want to manage, creating a structure similar to this:

$(CODEBLOCK)$(EXPAND)/$(_M)$(COMPOSER_CMS)$(_D)
$(CODEBLOCK)$(EXPAND)/
$(CODEBLOCK)$(EXPAND)/tld/
$(CODEBLOCK)$(EXPAND)/tld/sub/

To save on disk space using a central $(_C)[$(COMPOSER_BASENAME)]$(_D) install for multiple directory
trees, the $(_C)[$(DOSETUP)]$(_D) target can be used to create a linked `$(_M)$(COMPOSER_CMS)$(_D)` directory,
and then the entire directory tree can be converted to a $(_C)[$(COMPOSER_BASENAME)]$(_D)
documentation archive $(_E)([Quick Start] example)$(_D):

$(CODEBLOCK)$(_C)cd$(_D) $(_M)$(EXPAND)/documents$(_D)
$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_N)-f $(EXPAND)/$(COMPOSER_CMS)/$(MAKEFILE)$(_D) $(_M)$(DOSETUP)$(_D)
$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_N)-f $(EXPAND)/$(COMPOSER_CMS)/$(MAKEFILE)$(_D) $(_M)$(INSTALL)-$(DOITALL)$(_D)
$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(DOITALL)-$(DOITALL)$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,Customization)

If specific settings need to be used, either globally or per-directory,
`$(_M)$(COMPOSER_SETTINGS)$(_D)` and `$(_M)$(COMPOSER_YML)$(_D)` files can be created $(_E)(see [Configuration
Settings], [Quick Start] example)$(_D):

$(shell $(COLUMN_2) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(EXAMPLE)$(_D) >$(_M)$(COMPOSER_SETTINGS)$(_D)"	"$(_E)&&$(_D) $(_C)\$$EDITOR$(_D) $(_M)$(COMPOSER_SETTINGS)$(_D)")
$(shell $(COLUMN_2) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(EXAMPLE)$(.)yml$(_D) >$(_M)$(COMPOSER_YML)$(_D)"	"$(_E)&&$(_D) $(_C)\$$EDITOR$(_D) $(_M)$(COMPOSER_YML)$(_D)")

Custom targets can also be defined, using standard $(_C)[GNU Make]$(_D) syntax $(_E)(see
[Custom Targets])$(_D).

$(call $(HELPOUT)-$(DOITALL)-section,Important Notes)

$(_C)[GNU Make]$(_D) does not support file and directory names with spaces in them, and
neither does $(_C)[$(COMPOSER_BASENAME)]$(_D).  Documentation archives which have such files or
directories will produce unexpected results.  In addition, all file names must
match the regular expression `$(_N)$(COMPOSER_REGEX)$(_D)`, and files starting with the
regular expression `$(_N)$(COMPOSER_REGEX_PREFIX)$(_D)` are skipped by auto-detection $(_E)(see [Custom Targets])$(_D).

It is fully supported for input files to be symbolic links to files that reside
outside the documentation archive:

$(CODEBLOCK)$(_C)cd$(_D) $(_M)$(EXPAND)/tld$(_D)
$(CODEBLOCK)$(_C)ln$(_D) $(_N)-rs $(EXPAND)/$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)$(_D) $(_M)./$(_D)
$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(OUT_README).$(EXTN_DEFAULT)$(_D)

Similarly to source code, $(_C)[GNU Make]$(_D) is meant to only run one instance within
the directory at a time, and $(_C)[$(COMPOSER_BASENAME)]$(_D) shares this requirement.  It should be
run as a single user, to avoid duplication and conflicts.  Concurrent runs will
produce unexpected results.  It is highly recommended to set $(_C)[MAKEJOBS]$(_D) to a
value greater than the default, to speed up processing.

It is best practice to $(_C)[$(INSTALL)-$(DOFORCE)]$(_D) after every $(_C)[$(COMPOSER_BASENAME)]$(_D) upgrade, in case
there are any changes to the `$(_M)$(MAKEFILE)$(_D)` template $(_E)(see [Templates])$(_D).  Everything
in $(_C)[$(COMPOSER_BASENAME)]$(_D) sources from the main `$(_M)$(MAKEFILE)$(_D)`, so that is the only file which
requires review to see what changes have been made between versions.

$(call $(HELPOUT)-$(DOITALL)-section,Next Steps)

The archive is ready, and each directory is both a part of the collective and
its own individual instance.  Targets can be run per-file, per-directory, or
recursively through an entire directory tree.  The most commonly used targets
are in $(_C)[Primary Targets]$(_D).

$(_H)**Welcome to [$(COMPOSER_BASENAME)].  $(COMPOSER_TAGLINE)**$(_D)
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-formatting
########################################

#> update: COMPOSER_TARGETS.*=

########################################
#### {{{4 #WORKING:NOW
########################################

#WORK
#	almost everything should work in "make -f" format...
#		double-check all recursion, especially "env_make" for $(HELPOUT) and other documentation...
#	strip as much $(strip ...) as possible
#	add a test for extract ...?
#		yes, use readme.docx...
#	standardize
#		on $( over ` subshells
#		use [[:space:]] instead of [ ]
#		convert () notes to *()* style
#	create a global/local section
#		add global/local markers to variable sections
#	try to remove "manual review of output throughout $(TESTING)...
#	need to document "header 0" for fold-begin and box-begin
#		need to document "contents 0"
#			first instance of "contents.*" wins...
#			same with readtime, although it doesn't matter...
#		also, "header x" at any old time...
#	document readtime = <word> / <time>
#	document $(PHANTOM) special value
#		all four of: TARGETS, SUBDIRS, EXPORTS, IGNORES
#		wildcards work, as "*", but only once is allowed
#		also, the COMPOSER_DEBUGIT=$(PHANTOM) MAKEFLAGS hack...
#	document template.*/reference.* and $(COMPOSER_CUSTOM)-header.*/$(COMPOSER_CUSTOM)-css.* files
#	maybe a note that all files also "depend" on Makefile, so they will all update along with it?
#	includes tree is based off of makefile list, so need to $(INSTALL) in order to get $(COMPOSER_SETTINGS/YML)
#		that said, -f now works for single files with no configuration file reading...
#	document composer_dir/composer_root ... in composer.mk section?
#	COMPOSER_IGNORES now works for the "library", also...
#		in terms of the library, however, it does not pay attention to COMPOSER_INCLUDES, and only local COMPOSER_SETTINGS files trigger it...
#			is this difference in behavior acceptable...?
#			it would be extremely expensive to make it otherwise...
#		and then there is COMPOSER_EXPORTS...
#	infinite "include" loops are not detected...
#	index.html: $(CURDIR)/history/index-include.md.cms
#		add to to documentation
#		must use the full path name for the library include...
#	CURDIR and files must match, or settings and includes will break...
#	the library can be used purely as a documentation archive manager, if desired... (i.e. metadata, sitemap, etc.)
#		test this... it may require c_site more than we think...
#	every output file needs to have a *.md with the metadata in it in order for the library to work...
#	library does great with additions and updates, but removals require site-clean or hand-editing of metadata/index...
#	site-include files will not be parsed into digests, to avoid mangled output...
#	document "config.navbars.composer" option
#	document "$(c_base).$(extension)" and "$(c_base).*" variables...
#	document "$(c_base).$(EXTN_OUTPUT).header" and "$(c_base).$(EXTN_OUTPUT).css" special files, and add to testing
#	never run in the "/" directory
#	document test case of proper PUBLISH_PAGE_PAGEONE sorting in $(CONFIGS) library
#	document $(EXAMPLE)$(.)md-$(TOAFILE)
#	document all the possible quoting options for c_options...?  see: $(TESTING)-$(COMPOSER_BASENAME)
#	header/footer/append can all be a single value, a list, or an array
#		identical to metalist, except metalist can't be a list...
#	symlinks become essentially 301/302 redirects
#		denoted as such in sitemap
#		they will break when used to reach outside of "composer_root"...
#		they also assume a default/global c_site/c_css/etc. configuration...
#	"helpers.metalist.title.empty" does not work for "metainfo-block = pagetitle"... it is "*[.md]" instead...
#	"config.dates"
#		https://mikefarah.gitbook.io/yq/operators/datetime
#			https://pkg.go.dev/time#pkg-constants
#		need to put "publish_date_timezone_format" into "config.dates.parse" and markdown files in order to get full timezone support...
#			otherwise, all dates/times are considered local...
#	note in the code about "$(realpath ...)" and using sparingly for specific cases
#	document extract = make extract c_type="(html|docx)" c_base="text_output_base" c_list="(html|docx)_import_file" = output will always be "$*_LINT" ... admittedly wonky...
#		need to verify syntax that was decided on...
#	defaults.yml + c_options = override all else, in order, except --from & --to & --output
#		need to set c_options="" in composer.mk to close the escape and force all options from files
#			document in "c_options" readme section
#		defaults.yml + variables = skips to the head of the line, but/and overridden by all else
#			probably don't want to use this...
#		likely need to also update/clarify the css/headers section...
#		see $(TESTING)-COMPOSER_INCLUDE for all details
#	document $(COMPOSER_PANDOC)-$(CHECKIT) = $(NOTHING)-% ?
#	document the stealth COMPOSER_INCLUDE := <file list> feature (used for the library)?
#		is it already documented?
#	goal: stay in memory and off the filesystem as much as possible
#		maxlist
#		c_site
#	make a note of all "singular" targets...
#		extract
#		file.json = when c_type != json and makecmdgoals > 1
#	oxford commas, everywhere
#	standardize on 2-space indents for all lists, instead of 4-spaces
#	create a "clean" target that only removes ".composer.*" directories/files...?
#	note about the potential perils of running multiple targets at onces, such as extract/all, clean/all, etc.
#	note that composer_debugit is the one variable that precedes/overrides .composer.mk files
#		this is due to a chicken-and-egg situation
#		and also was decided as acceptable behavior, for ability to set a default =1 and to do =$(PHANTOM) or =$(SPECIAL_VAL) troubleshooting on-demand, such as $(HOME) example
#	do something about mouse-over highlighting color for folding boxes... the gray is alright for the defaults, but looks awful in custom, and probably others, also...
#	there is a 1:1 html:md when using c_site library - no good way to work around this... see pages.md for implementation...
#	may be a foolish consistency, but keep an an eye on $(filter statements during final code review...
#	track down all the metainfo/metalist "skips", and somehow denote them in the default configuration file...

#> update: $(HOME)
#	composer_include - home directory .composer.mk, then composer, then curdur
#		home directory .composer.mk and composer will both always be included
#		composer .composer.mk should hard-set *all* variables that need to be absolute
#			is this desired?  what about *-all and other such targets that a user has...?
#			only parse a few "user" variables, such as makejobs, debugit, docolor, keeping, etc.?
#			or, trust that if anyone actually uses this in a multi-user environment, that they have a central build repository, or commit validation, or some other mechanism...?
#			goodness, since this is hooked in at composer_includes_dirs, it extends to .composer.yml and .composer-* resource files, also...
#			current thought, at addition time, is that this may be desired behavior in a single-user environment (the likely widespread case), such as my own...
#				...as a user, i can have my own personal defaults, so that it works as i want it to ad-hoc, and then follows repositories like my own case...
#				...a central composer for universal use, and then specific configurations per-site/repository

#WORK:ADD:CACHING
#	finally add a no-standalone/caching/assets/resources option
#		features
#			uses pandoc-internal option for per-resource non-inclusion, like carousel images
#			for sure, all bootstrap/css/icons should become external resources
#				easiest might be to use user-provided name of the folder, library-style
#				translate artifacts paths directly into that folder
#				duplicate library_auto_update/digest process to ensure it is kept up to date, using rsync
#				make a dependency of all composer_pandoc-listing/targets whenever is is enabled
#			user-provided content is potentially trickier
#				simplest might be to simply rely on the non-inclusion, and require composer_root/...
#				do we provide an error if outside composer_root, or simply document and let it fail?
#		resourcs
#			https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Attributes/rel/preload

#WORK:ADD:SPANNER
#	add a page-spanner feature, to automatically chain several pages together in a series
#		this will likely be best done with a dedicated carousel-eqsue yml file
#			use an identical navbars-menu-style heirarchal structure
#			use some form of "menu:" or "tree:" attribute, so there is room for future growth/settings/etc.
#		available composer-objects
#			re-use "helper-contents" for automated contents tree with links to the resources, both in-menu and in-page
#				something like "contents <name>", which simply uses <name>.yml as the source
#			small table with previous/next resized buttons and title text for the related pages... detect first/last page and leave cell blank
#				decide format, or make it an option in the yml file
#					force 50/50 split in all cases
#					< title :---|:--- > title
#					< title :---|---: title >
#					< title ---:|:--- title >
#				resources
#					https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Attributes/rel/prefetch
#					https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Attributes/rel#prev
#					https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Attributes/rel#next

#WORK
#	features
#		100% configurable using simple plain-text files
#		extremely flexible, complete control over page layout and elements
#		supports dependencies
#		fast; multi-threaded
#	random note/thought
#		composer makes it very easy to create rich interfaces for delivering content efficiently
#		the trade-off is that the computational horsepower is spent as capital rather than operational cost
#		best practice is to have an overnight $(PUBLISH)-$(DOFORCE) process...

#WORK
#	add a list of the formats here...
#	make sure all the level2 sections have links to the sub-sections...

#WORK
#	styles.html = https://github.com/jgm/pandoc/blob/main/data/templates/styles.html = $(COMPOSER_DAT)
#	epub.css = https://github.com/jgm/pandoc/blob/master/data/epub.css = $(COMPOSER_DAT)
#	header-includes

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting
########################################

override define $(HELPOUT)-$(DOITALL)-formatting =
$(_F)
#WORKING:DOCS###################################################################
$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_DAT))/template.$(_N)*$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_DAT))/reference.$(_N)*$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_CUSTOM))-$(PUBLISH).css$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_CUSTOM))-$(TYPE_HTML).css$(_D)

As outlined in $(_C)[Overview]$(_D) and $(_C)[Principles]$(_D), a primary goal of $(_C)[$(COMPOSER_BASENAME)]$(_D) is to
produce beautiful and professional output.  $(_C)[$(PANDOC_NAME)]$(_D) does reasonably well at
this, and yet its primary focus is document conversion, not document formatting.
$(_C)[$(COMPOSER_BASENAME)]$(_D) fills this gap by specifically tuning a select list of the most
commonly used document formats.

The input $(_C)[Markdown]$(_D) format used by $(_C)[$(COMPOSER_BASENAME)]$(_D) is the $(_C)[$(PANDOC_NAME)]$(_D) default.
However, the $(_C)[$(PANDOC_NAME) Extensions]$(_D) list has been modified slightly.  See that
section and the $(_C)[$(PANDOC_NAME)]$(_D) $(_C)[Markdown]$(_D) documentation for the exact list and details
for each.

Further options for each document type are in $(_C)[Formatting Variables]$(_D).  All
improvements not exposed as variables will apply to all documents created with a
given instance of $(_C)[$(COMPOSER_BASENAME)]$(_D).

Note that all the files referenced below are embedded in the '$(_E)Embedded Files$(_D)'
section of the `$(_M)$(MAKEFILE)$(_D)`.  They are exported by the $(_C)[$(DISTRIB)]$(_D) target $(_E)(using
[$(CREATOR)])$(_D), and will be overwritten whenever it is run.$(foreach FILE,\
websites \
html \
pdf \
epub \
revealjs \
office \
text \
pandoc \
,\
$(call NEWLINE)$(call NEWLINE)$(call $(HELPOUT)-$(DOITALL)-formatting-$(FILE)))
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting-websites
########################################

override define $(HELPOUT)-$(DOITALL)-formatting-websites =
$(call $(HELPOUT)-$(DOITALL)-section,Static Websites)

$(_C)[$(BOOTSTRAP_NAME)]$(_D) is a leading web development framework, capable of building static
webpages that behave dynamically.  Static sites are very easy and inexpensive to
host, and are extremely responsive compared to truly dynamic webpages.

$(_C)[$(COMPOSER_BASENAME)]$(_D) uses this framework to transform an archive of simple text files into
a modern website, with the appearance and behavior of dynamically indexed pages.

#WORK

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(BOOTSTRAP_ART_JS))$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(BOOTSTRAP_ART_CSS))$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(CUSTOM_PUBLISH_CSS))$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(call CUSTOM_PUBLISH_CSS_OVERLAY,light))$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(call CUSTOM_PUBLISH_CSS_OVERLAY,dark))$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_LOGO))$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_ICON))$(_D)

$(_C)[$(BOOTLINT_NAME)]$(_D)
$(_C)[$(BOOTSWATCH_NAME)]$(_D)

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(BOOTSWATCH_DIR))/docs/index.html$(_D)

$(_S)--$(_D) $(_N)Examples:$(_D)
  $(_S)[$(_N)Example Website$(_S)]($(_E)$(call COMPOSER_CONV,,$(PUBLISH_ROOT))/$(word 1,$(PUBLISH_FILES))$(_S))$(_D)
$(_S)/$(_D) $(_S)[$(_N)$(OUT_README).$(PUBLISH).$(EXTN_HTML)$(_S)]($(_S)$(OUT_README).$(PUBLISH).$(EXTN_HTML)$(_S))$(_D)
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting-html
########################################

override define $(HELPOUT)-$(DOITALL)-formatting-html =
$(call $(HELPOUT)-$(DOITALL)-section,HTML)

In addition to being a helpful real-time rendering tool, $(_C)[$(MDVIEWER_NAME)]$(_D)
includes several $(_M)CSS$(_D) stylesheets that are much more visually appealing than the
$(_C)[$(PANDOC_NAME)]$(_D) default, and which behave like normal webpages, so $(_C)[$(COMPOSER_BASENAME)]$(_D) uses them
for all $(_C)[HTML]$(_D)-based document types, including $(_C)[EPUB]$(_D).

Information on installing $(_C)[$(MDVIEWER_NAME)]$(_D) for use as a $(_C)[Markdown]$(_D) rendering
tool is in $(_C)[Requirements]$(_D).

$(_S)--$(_D) $(_N)Example:$(_D) $(_S)[$(_N)$(OUT_README).$(EXTN_HTML)$(_S)]($(_S)$(OUT_README).$(EXTN_HTML)$(_S))$(_D)
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting-pdf
########################################

override define $(HELPOUT)-$(DOITALL)-formatting-pdf =
$(call $(HELPOUT)-$(DOITALL)-section,PDF)

The default formatting for $(_C)[PDF]$(_D) is geared towards academic papers and the
typesetting of printed books, instead of documents that are intended to be
purely digital.

Internally, $(_C)[$(PANDOC_NAME)]$(_D) first converts to $(_M)LaTeX$(_D), and then uses $(_C)[$(PDF_LATEX_NAME)]$(_D) to
convert into the final $(_C)[PDF]$(_D).  $(_C)[$(COMPOSER_BASENAME)]$(_D) inserts customized $(_M)LaTeX$(_D) to modify the
final output:

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_CUSTOM))-$(TYPE_LPDF).header$(_D)
#WORK
#	$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(CUSTOM_LPDF_LATEX))$(_D)

$(_S)--$(_D) $(_N)Example:$(_D) $(_S)[$(_N)$(OUT_README).$(EXTN_LPDF)$(_S)]($(_S)$(OUT_README).$(EXTN_LPDF)$(_S))$(_D)
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting-epub
########################################

override define $(HELPOUT)-$(DOITALL)-formatting-epub =
$(call $(HELPOUT)-$(DOITALL)-section,EPUB)

The $(_C)[EPUB]$(_D) format is essentially packaged $(_C)[HTML]$(_D), so $(_C)[$(COMPOSER_BASENAME)]$(_D) uses the same
$(_C)[$(MDVIEWER_NAME)]$(_D) $(_M)CSS$(_D) stylesheets for it.

$(_S)--$(_D) $(_N)Example:$(_D) $(_S)[$(_N)$(OUT_README).$(EXTN_EPUB)$(_S)]($(_S)$(OUT_README).$(EXTN_EPUB)$(_S))$(_D)
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting-revealjs
########################################

override define $(HELPOUT)-$(DOITALL)-formatting-revealjs =
$(call $(HELPOUT)-$(DOITALL)-section,$(REVEALJS_NAME) Presentations)

The $(_M)CSS$(_D) for $(_C)[$(REVEALJS_NAME)]$(_D) presentations has been modified to create a more
traditional and readable end result.  The customized version is at:

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_CUSTOM))-$(TYPE_PRES).css$(_D)
#WORK
#	$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(CUSTOM_PRES_CSS))$(_D)

#WORK
#	rework this

It links in a default theme from the `$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(REVEALJS_DIR))/dist/theme$(_D)` directory.  Edit
the location in the file, or use $(_C)[c_css]$(_D) to select a different theme.

It is set up so that a logo can be placed in the upper right hand corner on each
slide, for presentations that need to be branded.  Simply copy an image file to
the logo location:

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_LOGO))$(_D)

To have different logos for different directories $(_E)(using [Recommended Workflow],
[Configuration Settings] and [Precedence Rules])$(_D):

#WORK
#	no longer the best way to do this...
$(CODEBLOCK)$(_C)cd$(_D) $(_M)$(EXPAND)/presentations$(_D)
$(CODEBLOCK)$(_C)cp$(_D) $(_N)$(EXPAND)/$(notdir $(COMPOSER_LOGO))$(_D) $(_M)./$(_D)
$(CODEBLOCK)$(_C)ln$(_D) $(_N)-rs $(EXPAND)/$(call COMPOSER_CONV,$(COMPOSER_CMS)/,$(CUSTOM_PRES_CSS))$(_D) $(_M)./$(.)$(notdir $(COMPOSER_CUSTOM))-$(TYPE_PRES).css$(_D)
$(CODEBLOCK)$(_C)echo$(_D) $(_N)'$(_E)override c_type := $(TYPE_PRES)'$(_D) >>$(_M)./$(COMPOSER_SETTINGS)$(_D)
$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(DOITALL)$(_D)

$(_S)--$(_D) $(_N)Example:$(_D) $(_S)[$(_N)$(OUT_README).$(EXTN_PRES)$(_S)]($(_S)$(OUT_README).$(EXTN_PRES)$(_S))$(_D)
endef

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting-office
########################################

override define $(HELPOUT)-$(DOITALL)-formatting-office =
$(call $(HELPOUT)-$(DOITALL)-section,Microsoft Word & PowerPoint)

The internal $(_C)[$(PANDOC_NAME)]$(_D) templates for these are exported by $(_C)[$(COMPOSER_BASENAME)]$(_D), so they
are available for customization:

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_DAT))/reference.$(EXTN_DOCX)$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_DAT))/reference.$(EXTN_PPTX)$(_D)

They are not currently modified by $(_C)[$(COMPOSER_BASENAME)]$(_D).

$(_S)--$(_D) $(_N)Example:$(_D) $(_S)[$(_N)$(OUT_README).$(EXTN_DOCX)$(_S)]($(_S)$(OUT_README).$(EXTN_DOCX)$(_S))$(_D)
endef
#>$(_S)--$(_D) $(_N)Example:$(_D) $(_S)[$(_N)$(OUT_README).$(EXTN_PPTX)$(_S)]($(_S)$(OUT_README).$(EXTN_PPTX)$(_S))$(_D)

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting-text
########################################

override define $(HELPOUT)-$(DOITALL)-formatting-text =
$(call $(HELPOUT)-$(DOITALL)-section,Plain Text)

This output format is still parsable by $(_C)[$(PANDOC_NAME)]$(_D) as valid $(_C)[Markdown]$(_D), but is
formatted to read as pure plain text that is only `$(_M)$(COLUMNS)$(_D)` columns wide.  There are
cases where this conversion is desirable, such as technical documentation, where
it is easier to write and format as $(_C)[$(PANDOC_NAME)]$(_D) $(_C)[Markdown]$(_D) but the output needs to
be in a universally accepted text layout and presentation.

$(_C)[$(COMPOSER_BASENAME)]$(_D) currently does not modify this format, other than using the
`$(_M)--columns=$(COLUMNS)$(_D)` and `$(_M)--wrap=auto$(_D)` options to $(_C)[$(PANDOC_NAME)]$(_D).
endef
#>$(_S)--$(_D) $(_N)Example:$(_D) $(_S)[$(_N)$(OUT_README).$(EXTN_TEXT)$(_S)]($(_S)$(OUT_README).$(EXTN_TEXT)$(_S))$(_D)

########################################
#### {{{4 $(HELPOUT)-$(DOITALL)-formatting-pandoc
########################################

override define $(HELPOUT)-$(DOITALL)-formatting-pandoc =
$(call $(HELPOUT)-$(DOITALL)-section,$(PANDOC_NAME) Markdown)

Output $(_C)[Markdown]$(_D) that is specific to $(_C)[$(PANDOC_NAME)]$(_D).  This is for linting or creating
standardized versions of source files for shared archives.

Due to the expressed purposes of this format, $(_C)[$(COMPOSER_BASENAME)]$(_D) will never modify it.
endef
#>$(_S)--$(_D) $(_N)Example:$(_D) $(_S)[$(_N)$(OUT_README).$(EXTN_LINT)$(_S)]($(_S)$(OUT_README).$(EXTN_LINT)$(_S))$(_D)

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-settings
########################################

#WORK
#	change in behavior... particularly yml files...
#		$(c_base).$(EXTN_OUTPUT): $(COMPOSER) $(COMPOSER_YML_LIST) $($(PUBLISH)-cache) $($(PUBLISH)-library)
#		$(COMPOSER) upgrade = use $(PRINTER) to check files to update...
#	create "upgrades/updates" section...
#		duplicate or reference this

#WORK
#	break this up into \{\{\{4 sections, like *-formatting

override define $(HELPOUT)-$(DOITALL)-settings =
#WORK

$(call $(HELPOUT)-$(DOITALL)-section,GNU Make ($(COMPOSER_SETTINGS)))

$(call $(HELPOUT)-$(DOITALL)-section,$(PANDOC_NAME) & $(BOOTSTRAP_NAME) ($(COMPOSER_YML)))

$(_S)[YAML]: #pandoc--bootstrap-composeryml$(_D)

$(_C)[$(COMPOSER_BASENAME)]$(_D) uses `$(_M)$(COMPOSER_SETTINGS)$(_D)` files for persistent settings and definition of
$(_C)[Custom Targets]$(_D).  By default, they are chained together across their `$(_M)$(MAKEFILE)$(_D)`
tree $(_E)(see [COMPOSER_INCLUDE] in [Control Variables])$(_D).  A `$(_M)$(COMPOSER_SETTINGS)$(_D)` in the
main $(_C)[$(COMPOSER_BASENAME)]$(_D) directory will be global to all directories.  The targets and
settings in the most local file override all others $(_E)(see [Precedence Rules])$(_D).

The easiest way to create new `$(_M)$(COMPOSER_SETTINGS)$(_D)` and `$(_M)$(COMPOSER_YML)$(_D)` files is with
the $(_C)[$(EXAMPLE)]$(_D) and $(_C)[$(EXAMPLE)$(.)yml]$(_D) targets $(_E)([Quick Start] example)$(_D):

$(shell $(COLUMN_2) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(EXAMPLE)$(_D) >$(_M)$(COMPOSER_SETTINGS)$(_D)"	"$(_E)&&$(_D) $(_C)\$$EDITOR$(_D) $(_M)$(COMPOSER_SETTINGS)$(_D)")
$(shell $(COLUMN_2) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(EXAMPLE)$(.)yml$(_D) >$(_M)$(COMPOSER_YML)$(_D)"	"$(_E)&&$(_D) $(_C)\$$EDITOR$(_D) $(_M)$(COMPOSER_YML)$(_D)")

All variable definitions must be in the `$(_N)override [variable] := [value]$(_D)` format
from the $(_C)[$(EXAMPLE)]$(_D) target.  Doing otherwise will result in unexpected behavior,
and is not supported.  The regular expression that is used to detect them:

$(CODEBLOCK)$(_N)$(call COMPOSER_REGEX_OVERRIDE)$(_D)

#WORK
#	this is different now...  switch to c_variable / c_list_var
#		$(COMPOSER_VARIABLES_LIST) are exposed
#		c_list / c_list_var is special

Variables can also be specified per-target, using $(_C)[GNU Make]$(_D) syntax:

$(CODEBLOCK)$(_M)$(OUT_README).$(_N)%$(_D): $(_E)override c_toc := $(SPECIAL_VAL)$(_D)
$(CODEBLOCK)$(_M)$(OUT_README).$(EXTN_PRES)$(_D): $(_E)override c_toc :=$(_D)

In this case, there are multiple definitions that could apply to
`$(_M)$(OUT_README).$(EXTN_PRES)$(_D)`, due to the `$(_N)%$(_D)` wildcard.  Since the most specific target
match is used, the final value for $(_C)[c_toc]$(_D) would be empty.

Example configuration files:

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_DIR)/$(COMPOSER_SETTINGS))$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_ART)/$(COMPOSER_YML))$(_D)
#WORK
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_ART)/$(OUT_README).$(PUBLISH).yml)$(_D)
$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_DIR)/$(OUT_README).$(PUBLISH).$(EXTN_HTML).yml)$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,Specifying Dependencies)

If there are files or directories that have dependencies on other files or
directories being processed first, this can be done simply using $(_C)[GNU Make]$(_D)
syntax in `$(_M)$(COMPOSER_SETTINGS)$(_D)`:

$(CODEBLOCK)$(_M)$(OUT_LICENSE).$(EXTN_DEFAULT)$(_D): $(_E)$(OUT_README).$(EXTN_DEFAULT)$(_D)
$(CODEBLOCK)$(_M)$(DOITALL)-$(SUBDIRS)-$(notdir $(COMPOSER_ART))$(_D): $(_E)$(DOITALL)-$(SUBDIRS)-$(notdir $(PANDOC_DIR))$(_D)

This would require `$(_E)$(OUT_README).$(EXTN_DEFAULT)$(_D)` to be completed before `$(_M)$(OUT_LICENSE).$(EXTN_DEFAULT)$(_D)`, and for
`$(_E)$(notdir $(PANDOC_DIR))$(_D)` to be processed before `$(_M)$(notdir $(COMPOSER_ART))$(_D)`.  Directories need to be specified
with the `$(_C)$(DOITALL)-$(SUBDIRS)-$(_N)*$(_C)$(_D)` syntax in order to avoid conflicts with target names
$(_E)(see [Custom Targets])$(_D).

Chaining of dependencies can be as complex and layered as $(_C)[GNU Make]$(_D) will
support.  Note that if a file or directory is set to depend on a target, that
target will be run whenever the file or directory is called.

$(call $(HELPOUT)-$(DOITALL)-section,Custom Targets)

#WORK
# $(COMPOSER_TINYNAME)-note
# $(COMPOSER_TINYNAME)-makefile
# $(COMPOSER_TINYNAME)-make
# $(COMPOSER_TINYNAME)-mkdir
# $(COMPOSER_TINYNAME)-cp
# $(COMPOSER_TINYNAME)-ln
# $(COMPOSER_TINYNAME)-mv
# $(COMPOSER_TINYNAME)-rm

#WORK
# = Tooling Options
# command variables?  $(SED), $(PRINT), etc., etc.
# colors?  $(_F), etc.
# DO_HEREDOC?
# $$($$(DEBUGIT)-output)?

#WORK
# it's just basic shell scripting...
#	@command1
#	@command2
#	@if ; then ...
#	exits on fail = $(TRUE)
#	helper targets and variables
# migrate to *-target-[pre|post]
#	update "targets:" filter
#	sorted? use numbers, like udev, etc... 00-*, 10-*, etc.

If needed, custom targets can be defined inside a `$(_M)$(COMPOSER_SETTINGS)$(_D)` file $(_E)(see
[Configuration Settings])$(_D), using standard $(_C)[GNU Make]$(_D) syntax.  Names matching the
below list will include them in runs of the respective targets.  Targets with
any other names will need to be included in $(_C)[COMPOSER_TARGETS]$(_D), defined as a
dependency of another target $(_E)(see [Specifying Dependencies])$(_D), or otherwise run
manually.
$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\n  * $(_C)[$(_N)*$(_C)-$(RECURSIVE)]$(_D))

Note that targets matching this list are internally removed from
$(_C)[COMPOSER_TARGETS]$(_D) and other $(_C)[Control Variables]$(_D).  The output of $(_C)[$(CONFIGS)]$(_D) will
reveal cases where this has occurred.

There are a few limitations when naming custom targets.  Targets starting with
the regular expression `$(_N)$(COMPOSER_REGEX_PREFIX)$(_D)` are hidden, and are skipped by auto-detection.
Additionally, there is a list of reserved targets in $(_C)[Reserved]$(_D), along with a
list of reserved variables.  $(_C)[GNU Make]$(_D) allows a very permissive list of
characters in target names, but because $(_C)[$(COMPOSER_BASENAME)]$(_D) is doing file-based
operations via $(_C)[GNU Bash]$(_D), any characters that require shell-escaping have the
potential to be problematic.  The most robust solution was to limit file names
to a limited list of safe characters, so all targets and files must also match
the regular expression `$(_N)$(COMPOSER_REGEX)$(_D)` $(_E)(see [Important Notes])$(_D).

Any included `$(_M)$(COMPOSER_SETTINGS)$(_D)` files are sourced early in the main $(_C)[$(COMPOSER_BASENAME)]$(_D)
`$(_M)$(MAKEFILE)$(_D)`, so matching targets and most variables will be overridden.  In the
case of conflicting targets, $(_C)[GNU Make]$(_D) will produce warning messages.
Variables will have their values changed silently.  Changing the values of
internal $(_C)[$(COMPOSER_BASENAME)]$(_D) variables is not recommended or supported.
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-rules
########################################

#WORK
#	the file beats the directory, which beats the tree
#	the file beats the command line, which beats the environment

#WORK
#	note about global/local variables, and config/$(MARKER)
#		add a link to this section at the top of both variable sections
#		denote each variable
#	$(COMPOSER_YML) and note that it is now an override for everything
#		except, a $(COMPOSER_SETTINGS) c_options --defaults...
#		hashes will overlap, and arrays will append
#		actually... this has been reversed, with --defaults being at the beginning of PANDOC_OPTIONS, now... composer options *will* win over --defaults files...
#	since $(COMPOSER_SETTINGS) is neither c_type or c_base specific, there is only a per-directory version
#		since $(COMPOSER_YML) is not c_type specific, there is only per-directory and c_base versions
#		all others (header, css, etc.) are directory, c_type and c_base applicable, so all three...
#	* `make +test-COMPOSER_INCLUDE`
#		* title:	.variables	.options	.defaults
#		* css:		.variables	.defaults	.options

override define $(HELPOUT)-$(DOITALL)-rules =
All processing in $(_C)[$(COMPOSER_BASENAME)]$(_D) is done in global-to-local order, so that the most
local file or value always takes precedence.

$(call $(HELPOUT)-$(DOITALL)-section,Configuration Files)

Both `$(_M)$(COMPOSER_SETTINGS)$(_D)` and `$(_M)$(COMPOSER_YML)$(_D)` files follow the model illustrated in
$(_C)[COMPOSER_INCLUDE]$(_D) under $(_C)[Control Variables]$(_D).  This means that the values in the
most local file override all others.

#WORK

All values in `$(_M)$(COMPOSER_SETTINGS)$(_D)` take precedence over everything else, including
environment variables.

$(call $(HELPOUT)-$(DOITALL)-section,Header & CSS Files)

#WORK
#	the same for all...

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_CUSTOM))-$(TYPE_LPDF).header$(_D)
$(CODEBLOCK)$(EXPAND)/$(_M)$(.)$(notdir $(COMPOSER_CUSTOM))-$(TYPE_LPDF).header$(_D)
$(CODEBLOCK)./$(_M)$(OUT_README).$(EXTN_LPDF).header$(_D)

#WORK
#	the same for all...

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_CUSTOM))-$(TYPE_HTML).css$(_D)
$(CODEBLOCK)$(EXPAND)/$(_M)$(.)$(notdir $(COMPOSER_CUSTOM))-$(TYPE_HTML).css$(_D)
$(CODEBLOCK)./$(_M)$(OUT_README).$(EXTN_HTML).css$(_D)

#WORK
#	the $(_C)[c_css]$(_D) layering...

  1. $(_C)[c_site]$(_D) $(_E)$(MARKER)$(_D) $(_C)[$(BOOTSTRAP_NAME)]$(_D)
  1. $(_C)[c_css]$(_D)
  1. $(_C)[c_site]$(_D) $(_E)$(MARKER)$(_D) `$(_M)$(COMPOSER_YML)$(_D)` $(_E)$(DIVIDE)$(_D) $(_M)$(PUBLISH)-config$(_D).$(_C)[pages.css_overlay]$(_D)
#WORK
#	comment 1. $(call COMPOSER_CONV,$(_H)[COMPOSER_DIR]$(_D)/$(_M),$(COMPOSER_CUSTOM))$(_D)-$(_C)[c_type]$(_D).css
  1. $(patsubst $(COMPOSER_ART)/%,$(_H)[COMPOSER_ART]$(_D)/$(_M)%,$(COMPOSER_CUSTOM))$(_D)-$(_C)[c_type]$(_D).css
  1. $(_C)[COMPOSER_INCLUDE]$(_D) $(_E)$(MARKER)$(_D) $(_D)$(EXPAND)/$(_M)$(.)$(notdir $(COMPOSER_CUSTOM))$(_D)-$(_C)[c_type]$(_D).css
  1. $(_H)[CURDIR]$(_D)/$(_C)[c_base]$(_D).`$(_M)<extension>$(_D)`.css

The first four are core to $(_C)[$(COMPOSER_BASENAME)]$(_D), and are always included.
$(_C)[COMPOSER_INCLUDE]$(_D) and $(_H)[CURDIR]$(_D) files are optional, and only used if they exist.

$(call $(HELPOUT)-$(DOITALL)-section,Variables & Aliases)

Variable aliases, such as `$(_C)COMPOSER_DEBUGIT$(_D)`/`$(_E)c_debug$(_D)`/`$(_E)V$(_D)` are prioritized in
the order shown, with `$(_C)COMPOSER_*$(_D)` taking precedence over `$(_E)c_*$(_D)`, over the short
alias.

Full `$(_C)COMPOSER_*$(_D)` variable names should always be used in `$(_M)$(COMPOSER_SETTINGS)$(_D)` files,
to avoid being overwritten by recursive environment persistence.

$(call $(HELPOUT)-$(DOITALL)-section,$(PANDOC_NAME) Options)

#WORK
#	does not seem to be documented anywhere... test it, with examples here, regardless...
#	seems to be: yaml_metadata_block, --defaults, --metadata*, etc.
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-advanced
########################################

override define $(HELPOUT)-$(DOITALL)-advanced =
#WORK

$(call $(HELPOUT)-$(DOITALL)-section,Optimizing Performance)

#WORK
#	cpu will max out first, but memory exhaustion and disk thrashing are the real concerns

$(_N)*Side note that [htop] is a powerful tool for monitoring large process trees,
their run times, and their resource consumption.  It is a highly recommended
counterpart to [Static Websites] and other [Advanced Usage].*$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,Repository Versions)

There are a few internal variables used by $(_C)[$(UPGRADE)]$(_D) to select the repository
and binary versions of integrated components $(_E)(see [Requirements])$(_D).  These are
exposed for configuration, but only within `$(_M)$(COMPOSER_SETTINGS)$(_D)`:
$(foreach FILE,$(REPOSITORIES_LIST),\
$(if $($(FILE)_VER),\
$(call NEWLINE)  * `$(_C)$(FILE)_VER$(_D)` $(_E)*(must be a binary version number)*$(_D) \
)$(call NEWLINE)  * `$(_C)$(FILE)_CMT$(_D)`$(if \
	$($(FILE)_VER), $(_E)*(defaults to `$(FILE)_VER`)*$(_D))$(if \
	$($(FILE)_BIN_BLD), $(_S)$(DIVIDE)$(_D) $(_C)[$(UPGRADE)]$(_D)-`$(_M)$(notdir $($(FILE)_DIR))$(_D)`) \
)

Binaries for $(_C)[$(PANDOC_NAME)]$(_D) and $(_C)[$(YQ_NAME)]$(_D) are installed in their respective directories.
By moving or removing them, or changing the version numbers and foregoing all
relevant variations of $(_C)[$(UPGRADE)]$(_D), the system versions will be used instead.
This will work as long as the commit versions match, so that supporting files
are in alignment, particularly for $(_C)[$(PANDOC_NAME)]$(_D).

It is possible that changing the versions will introduce incompatibilities with
$(_C)[$(COMPOSER_BASENAME)]$(_D), which are usually impacts to the prettification of output files $(_E)(see
[Document Formatting])$(_D).  There may also be upstream changes to the command-line
options for these tools.
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-variables_format
########################################

override define $(HELPOUT)-$(DOITALL)-variables_format =
$(call $(HELPOUT)-$(DOITALL)-section,c_site)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,c_lang)

  * Primarily for $(_C)[PDF]$(_D), this specifies the language that the table of contents
    ($(_C)[c_toc]$(_D)) and chapter headings ($(_C)[c_level]$(_D)) will use.

$(call $(HELPOUT)-$(DOITALL)-section,c_logo)

#WORK
# $(c_site)
# $(TYPE_PRES)

#WORK
#	document $(COMPOSER_ART)/images

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(COMPOSER_IMAGES))$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,c_icon)

#WORK
# $(TYPE_HTML)
# $(TYPE_PRES)

$(call $(HELPOUT)-$(DOITALL)-section,c_css)

#WORK
#	document $(COMPOSER_ART)/theme

$(CODEBLOCK)$(call COMPOSER_CONV,$(EXPAND)/$(_M),$(abspath $(dir $(call CSS_THEME,$(HELPOUT)))))$(_D)

  * By default, a $(_M)CSS$(_D) stylesheet from $(_C)[$(MDVIEWER_NAME)]$(_D) is used for $(_C)[HTML]$(_D) and
    $(_C)[EPUB]$(_D), and one of the $(_C)[$(REVEALJS_NAME)]$(_D) themes is used for $(_C)[$(REVEALJS_NAME)
    Presentations]$(_D).  This variable allows for selection of a different file in
    all cases.
  * The special value `$(_N)$(CSS_ALT)$(_D)` selects the alternate default stylesheet.  Using
    `$(_N)$(SPECIAL_VAL)$(_D)` reverts to the $(_C)[$(PANDOC_NAME)]$(_D) default.
  * $(_C)[$(COMPOSER_BASENAME)]$(_D) includes several different $(_M)CSS$(_D) files, depending on the $(_C)[c_type]$(_D)
    of the file being built.  See $(_C)[Header & CSS Files]$(_D) under $(_C)[Precedence Rules]$(_D)
    for details on how they are layered together.

$(call $(HELPOUT)-$(DOITALL)-section,c_type / c_base / c_list)

The $(_C)[$(COMPOSER_PANDOC)]$(_D) target uses these variables to decide what to build and how.  The
output file is `$(_C)[c_base]$(_D).$(_M)<extension>$(_D)`, and is constructed from the $(_C)[c_list]$(_D) input
files, in order.  The `$(_M)<extension>$(_D)` is selected based on the $(_C)[c_type]$(_D) table
above.  Generally, it is not required to use the $(_C)[$(COMPOSER_PANDOC)]$(_D) target directly for
supported $(_C)[c_type]$(_D) files, since it is run automatically based on what output
file `$(_M)<extension>$(_D)` is specified.

The automatic input file detection works by matching one of the following
$(_E)([Quick Start] example)$(_D):

$(shell $(COLUMN_2) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(OUT_README).$(EXTN_DEFAULT)$(_D)"					"~ $(_E)$(OUT_README)$(_D) $(_N)(empty [COMPOSER_FILEEXT])$(_D)")
$(shell $(COLUMN_2) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(OUT_README).$(EXTN_DEFAULT)$(_D)"					"~ $(_E)$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)$(_D)")
$(shell $(COLUMN_2) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT).$(EXTN_DEFAULT)$(_D)"	"~ $(_E)$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)$(_D)")
$(shell $(COLUMN_2) "$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(OUT_MANUAL).$(EXTN_DEFAULT)$(_D)"					"$(_E)c_list=\"$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT) $(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT)\"$(_D)")

Any other values for $(_C)[c_type]$(_D) supported by $(_C)[$(PANDOC_NAME)]$(_D), such as `$(_M)json$(_D)` or `$(_M)man$(_D)`,
can be passed through directly:

$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(COMPOSER_PANDOC)$(_D) $(_E)c_type="json" c_base="$(OUT_README)" c_list="$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)"$(_D)
$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(COMPOSER_PANDOC)$(_D) $(_E)c_type="man" c_base="$(OUT_MANUAL)" c_list="$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)"$(_D)

All the file types supported by $(_C)[$(PANDOC_NAME)]$(_D) can be created this way $(_E)(see [$(PANDOC_NAME)
Formats])$(_D).  The only limitation is that the input files must be in $(_C)[Markdown]$(_D)
format.  The output file extension will always be `$(_N)*$(_D).$(_C)[c_type]$(_D)` in these cases.

Finally, note that $(_C)[c_list]$(_D) has alternate meanings for these targets:

  * $(_C)[$(CONVICT)]$(_D)
  * $(_C)[$(PUBLISH)-$(PRINTER)]$(_D)
  * #WORK $(_C)[$(EXTRACT)]$(_D) ?

$(call $(HELPOUT)-$(DOITALL)-section,c_toc)

  * Setting this to a value of `$(_N)[1-$(DEPTH_MAX)]$(_D)` creates a table of contents at the
    beginning of the document.  The numerical value is how many header levels
    deep the table should go.  A value of `$(_N)$(DEPTH_MAX)$(_D)` lists all header levels.
  * Using a value of `$(_N)$(SPECIAL_VAL)$(_D)` lists all header levels, and additionally numbers all
    the sections, for reference.

$(call $(HELPOUT)-$(DOITALL)-section,c_level)

  * This value has different effects, depending on the $(_C)[c_type]$(_D) of the output
    document.
  * For $(_C)[HTML]$(_D), any value enables `$(_E)section-divs$(_D)`, which wraps headings and their
    section content in `$(_E)<section>$(_D)` tags and attaches identifiers to them instead
    of the headings themselves.  This is for $(_M)CSS$(_D) styling, and is generally
    desired.
  * For $(_C)[PDF]$(_D), there are 3 top-level division types: `$(_M)part$(_D)`, `$(_M)chapter$(_D)`, and
    `$(_M)section$(_D)`.  This sets the top-level header to the specified type, which
    changes the way the document is presented.  Using `$(_M)part$(_D)` divides the
    document into "$(_N)Parts$(_D)", each starting with a stand-alone title page.  With
    this division type, each second-level heading starts a new "$(_N)Chapter$(_D)".  A
    `$(_M)chapter$(_D)` simply starts a new section on a new page, and lower-level
    headings continue as running portions within it.  Finally, `$(_M)section$(_D)` creates
    one long running document with no blank pages or section breaks $(_E)(like a
    [HTML] page)$(_D).  To set the desired value:
      * `$(_M)part$(_D)` ~ `$(_N)$(SPECIAL_VAL)$(_D)`
      * `$(_M)chapter$(_D)` ~ `$(_N)$(DEPTH_DEFAULT)$(_D)`
      * `$(_M)section$(_D)` ~ Any other value
  * For $(_C)[EPUB]$(_D), this creates chapter breaks at the specified level, starting the
    section on a new page.  The special `$(_N)$(SPECIAL_VAL)$(_D)` simply sets it to the default value
    of `$(_N)$(DEPTH_DEFAULT)$(_D)`.
  * For $(_C)[$(REVEALJS_NAME) Presentations]$(_D), the top-level headings can persist on the
    screen when moving through slides in their sections, or they can rotate out
    as their own individual slides.  Setting to `$(_N)$(SPECIAL_VAL)$(_D)` enables persistent headings,
    and all other values use the default.
  * An empty value defers to the $(_C)[$(PANDOC_NAME)]$(_D) defaults in all cases.

$(call $(HELPOUT)-$(DOITALL)-section,c_margin)

  * The default margins for $(_C)[PDF]$(_D) are formatted for typesetting of printed
    books, where there is a large amount of open space around the edges and the
    text on each page is shifted away from where the binding would be.  This is
    generally not what is desired in a purely digital $(_C)[PDF]$(_D) document.
  * This is one value for all the margins.  Setting it to an empty value exposes
    variables for each of the individual margins:
      * `$(_C)c_margin_top$(_D)`
      * `$(_C)c_margin_bottom$(_D)`
      * `$(_C)c_margin_left$(_D)`
      * `$(_C)c_margin_right$(_D)`

$(call $(HELPOUT)-$(DOITALL)-section,c_options)

  * In some cases, it may be desirable to add additional $(_C)[$(PANDOC_NAME)]$(_D) options.
    Anything put in this variable will be passed directly to $(_C)[$(PANDOC_NAME)]$(_D) as
    additional command-line arguments.
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-variables_control
########################################

override define $(HELPOUT)-$(DOITALL)-variables_control =
$(call $(HELPOUT)-$(DOITALL)-section,MAKEJOBS)

#WORK
#	a small number of large directories will process faster than a large number of small ones, especially with $(PUBLISH)
#	windows subsystem for linux (increase memory...): /mnt/c/Users/*/.wslconfig
#		[wsl2]
#		processors=2
#		memory=2GB
#		swap=0
#	a first troubleshooting step is to do MAKEJOBS="1"
#		this came up with site-library when two different sub-directories triggered a rebuild simultaneously

  * $(_C)[$(COMPOSER_BASENAME)]$(_D) is highly parallelized using the built-in $(_C)[GNU Make]$(_D) jobserver
    mechanism, supporting an arbitrary number of threads for multiple concurrent
    tasks.  To strike a balance between speed and modest resource consumption,
    the default is `$(_N)$(MAKEJOBS_DEFAULT)$(_D)`.
  * Increasing this number can drastically speed up execution, processing
    thousands of files and directories in minutes $(_E)(see [Optimizing
    Performance])$(_D).  However, values that are too high can exhaust system
    resources, particularly when utilizing the suite of $(_C)[Static Websites]$(_D)
    features.  With great power comes great responsibility.
  * Experiment with lower values first.  While the jobserver manages the number
    of active `$(_C)$(DOMAKE)$(_D)` processes, each sub-directory recursion results in another
    fork.  Additionally, $(_C)[$(COMPOSER_BASENAME)]$(_D) makes full use of $(_C)[GNU Bash]$(_D) piping and
    subshells, along with a necessary number of internal $(_C)[GNU Make]$(_D), $(_C)[$(PANDOC_NAME)]$(_D),
    and $(_C)[$(YQ_NAME)]$(_D) calls.  All this can compound quickly and cause the total number of
    running processes to proliferate rapidly.
  * An empty value or `$(_N)$(MAKEJOBS_SINGLE)$(_D)` will disable the $(_C)[GNU Make]$(_D) jobserver, and tasks will
    be processed sequentially and linearly.
  * A value of `$(_N)$(SPECIAL_VAL)$(_D)` does parallel execution with no thread limit, at maximum
    possible speed.  Use with caution.  Full speed ahead.

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_DEBUGIT)

  * Provides more explicit details about what is happening at each step.  It
    generates a lot more output, and can be slower.  It will also be hard to
    read unless $(_C)[MAKEJOBS]$(_D) is set to `$(_N)$(MAKEJOBS_SINGLE)$(_D)`.
  * Full tracing using `$(_N)$(SPECIAL_VAL)$(_D)` outputs complete $(_C)[GNU Make]$(_D) and $(_C)[GNU Bash]$(_D) debugging
    information.  This is extraordinarily verbose, and it is recommended to pipe
    it to a file for review.
  * This variable is repurposed in $(_C)[$(DEBUGIT)]$(_D) to pass a list of targets to test.

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_DOCOLOR)

  * $(_C)[$(COMPOSER_BASENAME)]$(_D) uses colors to make all output and $(_C)[$(HELPOUT)]$(_D) text easier to read.
    The escape sequences used to accomplish this can create mixed results when
    reading in an output file or a `$(_C)$$PAGER$(_D)`, or just make it harder to read for
    some.
  * This is also used internally for targets like $(_C)[$(DEBUGIT)-$(TOAFILE)]$(_D), $(_C)[$(TESTING)-$(TOAFILE)]$(_D)
    and $(_C)[$(EXAMPLE)]$(_D), where plain text is required.

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_FAILIFW)

  * $(_C)[$(PANDOC_NAME)]$(_D) produces warnings for invalid syntax, missing resources or images,
    and other issues that do not preclude successfully creating an output file.
  * $(_C)[$(COMPOSER_BASENAME)]$(_D) treats all such warnings as failures, for two reasons:
    * Assist in ensuring input files produce the desired output, by making it
      clear when there are issues.
    * In cases of automation or when a large number of files are being
      processed, output may not be actively monitored for these warnings.
  * Disable this if the default $(_C)[$(PANDOC_NAME)]$(_D) behavior is desired instead.

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_INCLUDE)

  * On every run, $(_C)[$(COMPOSER_BASENAME)]$(_D) walks through the `$(_M)MAKEFILE_LIST$(_D)`, all the way back
    to the main `$(_M)$(MAKEFILE)$(_D)`, looking for `$(_M)$(COMPOSER_SETTINGS)$(_D)` files in each directory.
    By default, it reads all of them in order starting from the main $(_C)[$(COMPOSER_BASENAME)]$(_D)
    directory.  When this option is disabled, only $(_C)[$(COMPOSER_BASENAME)]$(_D) and the current
    directory will be used.
  * In the example directory tree below, it will read all of them in order from
    top to bottom: `$(_M)$(COMPOSER_CMS)/$(COMPOSER_SETTINGS)$(_D)`, `$(_M)$(COMPOSER_SETTINGS)$(_D)`, `$(_M)tld/$(COMPOSER_SETTINGS)$(_D)`,
    and finally `$(_M)tld/sub/$(COMPOSER_SETTINGS)$(_D)`.  With this disabled, only
    `$(_M)$(COMPOSER_CMS)/$(COMPOSER_SETTINGS)$(_D)` and `$(_M)tld/sub/$(COMPOSER_SETTINGS)$(_D)` are read.
  * This is why it is best practice to have a `$(_M)$(COMPOSER_CMS)$(_D)` directory at the top
    level for each documentation archive $(_E)(see [Recommended Workflow])$(_D).  Not only
    does it allow for strict version control of $(_C)[$(COMPOSER_BASENAME)]$(_D) per-archive, it also
    provides a mechanism for setting $(_C)[$(COMPOSER_BASENAME) Variables]$(_D) globally.
  * This option is enabled by default, so care should be taken with variables
    that are generally specific to a particular directory or file, and are not
    meant to be applicable globally.  They will be propagated down the tree,
    which is generally not desired except in very specific cases.  Using
    $(_H)[COMPOSER_CURDIR]$(_D) to limit their scope is highly recommended, similar to
    $(_C)[$(EXAMPLE)]$(_D) $(_E)(see [Templates])$(_D).
  * This setting also causes `$(_M)$(COMPOSER_YML)$(_D)` and `$(_M)$(.)$(notdir $(COMPOSER_CUSTOM))$(_D)-$(_N)*$(_D)` files to be
    processed in an identical manner $(_E)(see [Configuration Files] and [Header &
    CSS Files] under [Precedence Rules])$(_D).

Example directory tree $(_E)(see [Recommended Workflow])$(_D):

$(CODEBLOCK)$(EXPAND)/$(_M)$(COMPOSER_CMS)$(_D)/$(_M)$(MAKEFILE)$(_D)
$(CODEBLOCK)$(EXPAND)/$(_M)$(COMPOSER_CMS)$(_D)/$(_M)$(COMPOSER_SETTINGS)$(_D)
$(CODEBLOCK)$(EXPAND)/$(_M)$(MAKEFILE)$(_D)
$(CODEBLOCK)$(EXPAND)/$(_M)$(COMPOSER_SETTINGS)$(_D)
$(CODEBLOCK)$(EXPAND)/tld/$(_M)$(MAKEFILE)$(_D)
$(CODEBLOCK)$(EXPAND)/tld/$(_M)$(COMPOSER_SETTINGS)$(_D)
$(CODEBLOCK)$(EXPAND)/tld/sub/$(_M)$(MAKEFILE)$(_D)
$(CODEBLOCK)$(EXPAND)/tld/sub/$(_M)$(COMPOSER_SETTINGS)$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_DEPENDS)

  * When running recursive targets, $(_C)[$(COMPOSER_BASENAME)]$(_D) will process the current
    directory before recursing into sub-directories.  This reverses the order,
    and sub-directories will be processed first.
  * In the example directory tree in $(_C)[COMPOSER_INCLUDE]$(_D) above, the default would
    be: `$(_M)$(EXPAND)/$(_D)`, `$(_M)$(EXPAND)/tld$(_D)`, and then `$(_M)$(EXPAND)/tld/sub$(_D)`.  If the higher-level
    directories have dependencies on the sub-directories being run first, this
    will support that by doing them in reverse order, processing them from
    bottom to top.
  * While $(INSTALL) necessarily creates all needed `$(_M)$(MAKEFILE)$(_D)` files before doing
    anything else, this otherwise applies to all the core targets:
    $(wordlist 2,$(COMPOSER_MAXLIST),$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),/ $(_C)[$(RECURSIVE)]$(_D)))
  * All custom targets in the `$(_N)*$(_M)-<target>$(_D)` format, such as $(_C)[$(_N)*$(_C)-$(DOITALL)]$(_D), will also be
    run after sub-directory and local directory processing.

#WORK
#	the library will always be completed before anything else
#	arrangements need to be made for any constructed markdown files
#	sitemap always runs last, so output files are covered

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_MAXLIST)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_KEEPING)

#WORK
#	$(SPECIAL_VAL) deletes all...
#	COMPOSER_KEEPING test & document
#	$(CLEANER)-$(CLEANER) test & document
#	$(CLEANER)-$(CLEANER) only runs on $(DOITALL), so single files could go forever...?
#		actually, cleaner-cleaner now after all build/export targets
#		every $(COMPOSER_RECURSIVE)
#		also $(COMPOSER_PANDOC)-$(TESTING)

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_LOGFILE)

  * $(_C)[$(COMPOSER_BASENAME)]$(_D) appends to a `$(_M)$(COMPOSER_LOGFILE_DEFAULT)$(_D)` log file in the current directory
    whenever it executes $(_C)[$(PANDOC_NAME)]$(_D).  This provides some accounting, and is used
    by $(_C)[$(PRINTER)]$(_D) to determine which `$(_N)*$(_M)$(COMPOSER_FILEEXT_DEFAULT)$(_D)` files have been updated since the last
    time $(_C)[$(COMPOSER_BASENAME)]$(_D) was run.
  * This setting can change the name of the log file, or disable it completely
    $(_E)(empty value)$(_D).
  * It is removed each time $(_C)[$(CLEANER)]$(_D) is run.

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_FILEEXT)

  * The $(_C)[Markdown]$(_D) file extension $(_C)[$(COMPOSER_BASENAME)]$(_D) uses: `$(_N)*$(_M)$(COMPOSER_FILEEXT_DEFAULT)$(_D)`.  This is for
    auto-detection of files to add to $(_C)[COMPOSER_TARGETS]$(_D), files to output for
    $(_C)[$(PRINTER)]$(_D), and other tasks.  This is a widely used standard, including
    $(_C)[GitHub]$(_D).  Another commonly used extension is: `$(_N)*$(_M).markdown$(_D)`.
  * In some cases, they do not have any extension, such as `$(_M)$(OUT_README)$(_D)` and
    `$(_M)$(OUT_LICENSE)$(_D)` in source code directories.  Setting this to an empty value causes
    them to be detected and output.  It also causes all other files to be
    processed, because it becomes the wildcard `$(_N)*$(_D)`, so use with care.  It is
    likely best to use $(_C)[COMPOSER_TARGETS]$(_D) to explicitly set the targets list in
    these situations.

#WORK
#	add a note that a per-target "override README.html :=" is probably best...
#	come to think of it, probably should just go back to not allowing an empty value...

#WORK
#	document!
#	$(PHANTOM)
#	COMPOSER_TARGETS
#	COMPOSER_SUBDIRS
#	COMPOSER_EXPORTS
#	COMPOSER_IGNORES

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_TARGETS)

#WORK
#	does not pick up .* files/directories
#		these are actually excluded in COMPOSER_IGNORES now...
#	wildcard '*' is taken literally

  * The list of output files to create or delete with $(_C)[$(CLEANER)]$(_D) and $(_C)[$(DOITALL)]$(_D).
    $(_C)[$(COMPOSER_BASENAME)]$(_D) does auto-detection using $(_C)[c_type]$(_D) and $(_C)[COMPOSER_FILEEXT]$(_D), so
    this does not usually need to be set.  Hidden files that start with `$(_M).$(_D)` are
    skipped.
  * Setting this manually disables auto-detection.  It can also include non-file
    targets added into a `$(_M)$(COMPOSER_SETTINGS)$(_D)` file $(_E)(see [Custom Targets])$(_D).
  * The `$(_M)$(NOTHING)$(_D)` target is special, and when used as a value for
    $(_C)[COMPOSER_TARGETS]$(_D) or $(_C)[COMPOSER_SUBDIRS]$(_D) it will display a message and
    do nothing.  A side-effect of this target is that an actual file or
    directory named `$(_M)$(NOTHING)$(_D)` will never be created or removed by $(_C)[$(COMPOSER_BASENAME)]$(_D).
  * An empty value triggers auto-detection.
  * Use $(_C)[$(CONFIGS)]$(_D) or $(_C)[$(TARGETS)]$(_D) to check the current value.

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_SUBDIRS)

#WORK
#	wildcard '*' is taken literally

  * The list of sub-directories to recurse into for the core targets:
    $(wordlist 2,$(COMPOSER_MAXLIST),$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),/ $(_C)[$(RECURSIVE)]$(_D)))
  * The behavior and configuration is identical to $(_C)[COMPOSER_TARGETS]$(_D) above,
    including auto-detection and the `$(_M)$(NOTHING)$(_D)` target.  Hidden directories that
    start with `$(_M).$(_D)` are skipped.
  * An empty value triggers auto-detection.
  * Use $(_C)[$(CONFIGS)]$(_D) or $(_C)[$(TARGETS)]$(_D) to check the current value.

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_EXPORTS)

#WORK
#	this one will be complicated... maybe?
#	has, effectively, the same `$(_M)$(NOTHING)$(_D)` behavior as above...
#	also overridden by $(_C)[COMPOSER_IGNORES]$(_D)
#	document $(PHANTOM) token...
#	$(NOTHING) has no special meaning and is removed if present
#	wildcard '*' globs
#	will not $(EXPORTS)-$(PUBLISH) if not $(filter $(COMPOSER_ROOT)/%,$(COMPOSER_EXPORT))
#	$(EXPORTS) (and all) takes precedence over $(COMPOSER_IGNORES) and will override $(COMPOSER_HIDDEN_LIST), but not $(COMPOSER_HIDDEN_EXCLUDE)

#WORK
#	export variables...
$(_C)[COMPOSER_EXPORTS]$(_D)
$(_C)[COMPOSER_EXPORT]$(_D)
$(_C)[Export Variables]$(_D)
$(_C)[C_EXPORT_DESTDIR]$(_D)
$(_C)[$(EXPORTS)]$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_IGNORES)

#WORK
#	either remove $(PUBLISH) here, or add it to the ones above...
#	also, there are also implications for $(PUBLISH)-library...
#	$(PHANTOM) has no special meaning and is removed if present
#	$(NOTHING) has no special meaning and is removed if present
#	hard-coded $(COMPOSER_IGNORES_DEFAULT) = $(COMPOSER_HIDDEN_EXCLUDE) / $(COMPOSER_HIDDEN_LIST)
#		$(COMPOSER_HIDDEN_FILES) should also be documented in the "Operation" section somewhere...
#	wildcard '*' globs
#	$(EXPORTS) (and all) takes precedence over $(COMPOSER_IGNORES) and will override $(COMPOSER_HIDDEN_LIST), but not $(COMPOSER_HIDDEN_EXCLUDE)

  * The list of $(_C)[COMPOSER_TARGETS]$(_D), $(_C)[COMPOSER_SUBDIRS]$(_D), and $(_C)[COMPOSER_EXPORTS]$(_D)
    to skip with the core targets:
    $(wordlist 2,$(COMPOSER_MAXLIST),$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),/ $(_C)[$(RECURSIVE)]$(_D)))
  * This allows for selective auto-detection, when the list of items to process
    is larger than those to leave alone.
  * Use $(_C)[$(CONFIGS)]$(_D) to check the current value.
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-variables_helper
########################################

#WORK
#	other?  DATEMARK, etc.
#		$(COMPOSER_SETTINGS) == Composer Globals
#		everything == .PHONY
#			supported == Tooling Options
#		create an automated list in this section

override define $(HELPOUT)-$(DOITALL)-variables_helper =
$(_N)*These are internal variables only exposed within `$(COMPOSER_SETTINGS)` files.*$(_D)
$(_N)*See [Configuration Settings] and [Custom Targets] for more details.*$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,CURDIR)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_CURDIR)

#WORK
#	can also be used to detect first pass, using "ifeq", to prevent "warning: overriding recipe for target" warnings...

  * This is set to $(_H)[CURDIR]$(_D) when reading in a `$(_M)$(COMPOSER_SETTINGS)$(_D)` file in the
    $(_C)[GNU Make]$(_D) running directory, and is empty otherwise.  This provides a way
    to limit particular portions of the file to the local directory, regardless
    of whether $(_C)[COMPOSER_INCLUDE]$(_D) is set or not.
  * Uses for this are to limit the availability of targets to the local
    directory, or to prevent variable values from recursing down to
    sub-directories.
  * Generally speaking, it is best practice to completely encapsulate all
    `$(_M)$(COMPOSER_SETTINGS)$(_D)` files with this, except for the specific portions that need
    to be passed down, similar to $(_C)[$(EXAMPLE)]$(_D) $(_E)(see [Templates])$(_D).

Example usage in a `$(_M)$(COMPOSER_SETTINGS)$(_D)` file:

$(CODEBLOCK)$(_N)ifneq$(_D) ($(_E)$$(COMPOSER_CURDIR)$(_D),)
$(CODEBLOCK)$(CODEBLOCK)$(EXPAND)
$(CODEBLOCK)$(_N)endif$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_DIR)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_ROOT)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_EXPORT)

#WORK
#	will not $(EXPORTS)-$(PUBLISH) if not $(filter $(COMPOSER_ROOT)/%,$(COMPOSER_EXPORT))
#	export variables...
$(_C)[COMPOSER_EXPORTS]$(_D)
$(_C)[COMPOSER_EXPORT]$(_D)
$(_C)[Export Variables]$(_D)
$(_C)[C_EXPORT_DESTDIR]$(_D)
$(_C)[$(EXPORTS)]$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_LIBRARY)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_SRC)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_ART)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_DAT)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,COMPOSER_TMP)

#WORK
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-variables_export
########################################

override define $(HELPOUT)-$(DOITALL)-variables_export =
$(call $(HELPOUT)-$(DOITALL)-section,C_EXPORT_DESTDIR)

#WORK
These are exposed for configuration, but only within `$(_M)$(COMPOSER_SETTINGS)$(_D)`:
$(_C)[COMPOSER_EXPORTS]$(_D)
$(_C)[COMPOSER_EXPORT]$(_D)
$(_C)[Export Variables]$(_D)
$(_C)[C_EXPORT_DESTDIR]$(_D)
$(_C)[$(EXPORTS)]$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,C_EXPORT_GITREPO)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,C_EXPORT_GITBNCH)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,C_EXPORT_FIRACCT)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,C_EXPORT_FIRPROJ)

#WORK
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-website_config
########################################

#WORKING:YML

#WORK
#	$(PUBLISH) requires $(EXTN_HTML) to work... hard-change it if required...
#		COMPOSER_FILEEXT="" and c_site="1" do not mix very well!
#			COMPOSER_FILEEXT needs to be global when library is enabled
#		all it takes is c_site to make a site page... the site targets are helpful wrappers
#			COMPOSER_INCLUDE + c_site = for the win!
#		c_site = metainfo = title-prefix/pagetitle behavior
#			regardless of include, main file, etc...
#		booleans are true with any value, and disabled with "null"
#			other fields use the default with "null", on a case-by-case basis
#	$(PUBLISH_CMD_BEG) fold-begin . $(SPECIAL_VAL) $(SPECIAL_VAL) $(COMPOSER_TECHNAME) $(PUBLISH_CMD_END)
#		(the . as a blank placeholder)
#	breakpoints = https://getbootstrap.com/docs/5.2/layout/grid/#grid-options
#	any simple css should do...
#		https://getbootstrap.com/docs/5.2/utilities/colors
#	the *-info-* fields will accept any markdown, html, or bootstrap
#		it is a simple span within the navbar, so flex and others will work
#		https://getbootstrap.com/docs/5.2/components/navbar
#		https://getbootstrap.com/docs/5.2/utilities/flex
#	$(PUBLISH)-library-* targets can reach up the tree, back to the closest COMPOSER_YML_LIST directory...
#		always test new composer.yml files with make config before running make site commands
#			yq errors can bleed through as values, which will cause unexpected behavior
#		library folder name can not be "null", and will be shortened to basename
#			note about how yml processing for this one is special
#			$(nothing) = disable... other than testing, what would/could this be for...?
#		removed yml fields will not update in the index = make site-clean && make site-force
#		pretty much everything is linked to COMPOSER_YML_LIST, so when those get updated...
#		the library indexes as a merge for new files
#			removed files and fields will remain
#			rm _library/site-library.yml or do "make site" to rebuild
#	how to do an include of the digest/sitemap files
#		files must have a yml block "1{/^---$$/p}" to be included in the digest
#		sitemap is based on COMPOSER_EXPORTS

override define $(HELPOUT)-$(DOITALL)-website_config =
$(call $(HELPOUT)-$(DOITALL)-section,metadata.homepage)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metadata.description)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,navbars.brand)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,navbars.search.name)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,navbars.search.site)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,navbars.search.call)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,navbars.search.form)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,navbars.copyright)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,navbars.$(COMPOSER_TINYNAME))

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,pages.css_overlay)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,pages.copy_protect)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,pages.header)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,pages.footer)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,cols.break)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,cols.scroll)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,cols.order)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,cols.reorder)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,cols.size)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,cols.resize)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,dates.parse)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,dates.display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,dates.library)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,dates.timezone)

#WORK
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-website_helpers
########################################

#WORKING:YML

override define $(HELPOUT)-$(DOITALL)-website_helpers =
$(call $(HELPOUT)-$(DOITALL)-section,metainfo.display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metainfo.empty)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METATITL).title)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METATITL).display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METATITL).empty)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METADESC).title)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METADESC).display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METADESC).empty)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METADATE).title)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METADATE).display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METADATE).empty)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METAAUTH).title)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METAAUTH).display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METAAUTH).empty)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METATAGS).title)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METATAGS).display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,metalist.$(PUBLISH_METATAGS).empty)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,readtime.display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,readtime.wpm)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,redirect.title)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,redirect.display)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,redirect.exclude)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,redirect.time)

#WORK
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-website_library
########################################

#WORKING:YML

override define $(HELPOUT)-$(DOITALL)-website_library =
$(call $(HELPOUT)-$(DOITALL)-section,folder.name)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,folder.auto_update)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,pages.append)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,digest.title)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,digest.continue)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,digest.permalink)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,digest.chars)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,digest.count)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,digest.expanded)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,digest.spacer)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,lists.expanded)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,lists.spacer)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,sitemap.title)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,sitemap.exclude)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,sitemap.expanded)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,sitemap.spacer)

#WORK
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-targets_primary
########################################

override define $(HELPOUT)-$(DOITALL)-targets_primary =
$(call $(HELPOUT)-$(DOITALL)-section,$(HELPOUT) / $(HELPOUT)-$(DOITALL))

  * Outputs all of the documentation for $(_C)[Composer]$(_D).  The `$(_M)$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)$(_D)` has a few
    extra sections covering internal targets, along with reserved target and
    variable names, but is otherwise identical to the $(_C)[$(HELPOUT)-$(DOITALL)]$(_D) output.

$(call $(HELPOUT)-$(DOITALL)-section,$(EXAMPLE) / $(EXAMPLE)$(.)yml / $(EXAMPLE)$(.)md)

  * Prints useful templates for creating new files $(_E)(see [Templates])$(_D):
      * $(_C)[$(COMPOSER_BASENAME)]$(_D) `$(_M)$(COMPOSER_SETTINGS)$(_D)` $(_E)(see [Configuration Settings])$(_D)
      * $(_C)[$(COMPOSER_BASENAME)]$(_D) $(_C)[c_site]$(_D) and $(_C)[$(PANDOC_NAME)]$(_D) `$(_M)$(COMPOSER_YML)$(_D)` $(_E)(see [Static Websites]
        and [Configuration Settings])$(_D)
      * $(_C)[$(PANDOC_NAME)]$(_D) `$(_M)$(TMPL_INPUT)$(_D)`

$(call $(HELPOUT)-$(DOITALL)-section,$(COMPOSER_PANDOC))

  * This is the very core of $(_C)[$(COMPOSER_BASENAME)]$(_D), and does the actual work of the
    $(_C)[$(PANDOC_NAME)]$(_D) conversion.  Details are in the $(_C)[c_type / c_base / c_list]$(_D) section
    of $(_C)[Formatting Variables]$(_D).

$(call $(HELPOUT)-$(DOITALL)-section,$(PUBLISH) / $(PUBLISH)-$(DOITALL) / $(PUBLISH)-$(DOFORCE) / \*-$(PUBLISH))

  * Essentially identical to $(_C)[$(DOITALL)]$(_D), except with $(_C)[c_site]$(_D) enabled along with all
    the features that come with it $(_E)(see [Static Websites])$(_D).  Additionally,
    $(_C)[c_type]$(_D) is set to `$(_M)$(TYPE_HTML)$(_D)`, for obvious reasons.
  * Creates all $(_C)[COMPOSER_TARGETS]$(_D) output files in the current directory, then
    runs all $(_C)[$(_N)*$(_C)-$(PUBLISH)]$(_D) targets.
  * Doing $(_C)[$(PUBLISH)-$(DOITALL)]$(_D) does the same thing recursively, through all the
    $(_C)[COMPOSER_SUBDIRS]$(_D).

#WORK
#	does not allow an empty COMPOSER_FILEEXT, and sets to default otherwise...
#	$(PUBLISH) rebuilds indexes, force recursively

$(call $(HELPOUT)-$(DOITALL)-section,$(PUBLISH)-$(CLEANER))

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,$(INSTALL) / $(INSTALL)-$(DOITALL) / $(INSTALL)-$(DOFORCE) / \*-$(INSTALL))

  * Creates the necessary `$(_M)$(MAKEFILE)$(_D)` files to set up a directory or a directory
    tree as a $(_C)[$(COMPOSER_BASENAME)]$(_D) archive.  By default, it will not overwrite any
    existing files.  Then runs all $(_C)[$(_N)*$(_C)-$(INSTALL)]$(_D) targets.
  * Doing a simple $(_C)[$(INSTALL)]$(_D) will only create a file in the current directory,
    whereas $(_C)[$(INSTALL)-$(DOITALL)]$(_D) will recurse through the entire directory tree.  A
    full $(_C)[$(INSTALL)-$(DOFORCE)]$(_D) is the same as $(_C)[$(INSTALL)-$(DOITALL)]$(_D), with the exception that
    it will overwrite all `$(_M)$(MAKEFILE)$(_D)` files.
  * The topmost directory will have the `$(_M)$(MAKEFILE)$(_D)` created for it modified to
    point to $(_C)[$(COMPOSER_BASENAME)]$(_D).

$(call $(HELPOUT)-$(DOITALL)-section,$(CLEANER) / $(CLEANER)-$(DOITALL) / \*-$(CLEANER))

  * Deletes $(_H)[COMPOSER_TMP]$(_D), $(_C)[COMPOSER_LOGFILE]$(_D), and any $(_C)[COMPOSER_TARGETS]$(_D)
    output files in the current directory, then runs all $(_C)[$(_N)*$(_C)-$(CLEANER)]$(_D) targets.
  * Doing $(_C)[$(CLEANER)-$(DOITALL)]$(_D) does the same thing recursively, through all the
    $(_C)[COMPOSER_SUBDIRS]$(_D).

$(call $(HELPOUT)-$(DOITALL)-section,$(DOITALL) / $(DOITALL)-$(DOITALL) / \*-$(DOITALL))

  * Creates all $(_C)[COMPOSER_TARGETS]$(_D) output files in the current directory, then
    runs all $(_C)[$(_N)*$(_C)-$(DOITALL)]$(_D) targets.
  * Doing $(_C)[$(DOITALL)-$(DOITALL)]$(_D) does the same thing recursively, through all the
    $(_C)[COMPOSER_SUBDIRS]$(_D).

$(call $(HELPOUT)-$(DOITALL)-section,$(PRINTER))

  * Outputs all the $(_C)[COMPOSER_FILEEXT]$(_D) files that have been modified since
    $(_C)[COMPOSER_LOGFILE]$(_D) was last updated.  Acts as a quick reference to see if
    anything has changed.
  * Since the $(_C)[COMPOSER_LOGFILE]$(_D) file is updated whenever $(_C)[$(PANDOC_NAME)]$(_D) is executed,
    this target will primarily be useful when $(_C)[$(DOITALL)]$(_D) is the only target used to
    create files in the directory.
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-targets_additional
########################################

#> update: $(DEBUGIT): targets list

override define $(HELPOUT)-$(DOITALL)-targets_additional =
$(call $(HELPOUT)-$(DOITALL)-section,$(DISTRIB) / $(DISTRIB)-$(DOITALL) / $(UPGRADE) / $(UPGRADE)-$(DOITALL) / $(UPGRADE)-$(PRINTER) / $(UPGRADE)-\*)

#WORK
#	break this up into two sections...

  * Using the repository configuration $(_E)(see [Repository Versions])$(_D), these fetch
    and build all external components.
  * Simply doing $(_C)[$(UPGRADE)]$(_D) will fetch all source repositories and pre-built
    binaries.
  * The $(_C)[$(UPGRADE)-$(DOITALL)]$(_D) target additionally performs all relevant source code
    builds.  For some repositories, this is necessary to create the final output
    files used by $(_C)[$(COMPOSER_BASENAME)]$(_D), and in other cases this builds local binaries
    which replace the included ones.  Additional external tools may be required
    to perform these steps $(_E)(see [$(CHECKIT)-$(DOITALL)])$(_D).
  * To review the resulting differences between upstream sources and the local
    directories, use $(_C)[$(UPGRADE)-$(PRINTER)]$(_D).
  * Each component directory has a corresponding $(_C)[$(UPGRADE)-$(_N)*$(_C)]$(_D) target which
    performs the equivalent of $(_C)[$(UPGRADE)-$(DOITALL)]$(_D) for only that component.
  * Finally, $(_C)[$(DISTRIB)]$(_D) runs $(_C)[$(UPGRADE)-$(DOITALL)]$(_D) and $(_C)[$(CREATOR)]$(_D), which together turn the
    current directory into a functional clone of $(_C)[$(COMPOSER_BASENAME)]$(_D), including
    overwriting all supporting files.
  * Beyond this, $(_C)[$(DISTRIB)-$(DOITALL)]$(_D) also uses $(_C)[$(CREATOR)-$(DOITALL)]$(_D) and $(_C)[$(PUBLISH)-$(EXAMPLE)]$(_D) to
    build the `$(_M)$(OUT_README).$(_N)*$(_D)` files and create an example $(_C)[Static Websites]$(_D) in the
    `$(_M)$(notdir $(PUBLISH_ROOT))$(_D)` directory.
  * One of the unique features of $(_C)[$(COMPOSER_BASENAME)]$(_D) is that everything needed to
    compose itself is embedded in the `$(_M)$(MAKEFILE)$(_D)`, so it is fully self-contained.

Creating a development clone:

#WORK
#	should create a "development/contributing/support" section, and reference this...
#	also: https://github.com/garybgenett/gary-os/blob/main/.vimrc

$(CODEBLOCK)$(_C)mkdir$(_D) $(_M)$(EXPAND)/$(COMPOSER_TINYNAME)$(_D)
$(CODEBLOCK)$(_C)cd$(_D) $(_M)$(EXPAND)/$(COMPOSER_TINYNAME)$(_D)
$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_N)-f $(EXPAND)/$(COMPOSER_CMS)/$(MAKEFILE)$(_D) $(_M)$(DISTRIB)$(_D)

Note that some additional external tools may be required to perform the builds,
such as $(_C)[npm]$(_D) $(_E)(see [$(CHECKIT)-$(DOITALL)])$(_D).

$(call $(HELPOUT)-$(DOITALL)-section,$(DEBUGIT) / $(DEBUGIT)-$(TOAFILE))

  * This is the tool to use for any support issues.  Submit the output file to:
    $(_E)[$(COMPOSER_CONTACT)]$(_D)
  * Internally, it also runs:
      * $(_C)[$(TESTING)]$(_D)
      * $(_C)[$(CHECKIT)-$(DOITALL)]$(_D)
      * $(_C)[$(CONFIGS)-$(DOITALL)]$(_D)
      * $(_C)[$(TARGETS)]$(_D)
  * If issues are occurring when running a particular set of targets, list them
    in $(_C)[COMPOSER_DEBUGIT]$(_D).
  * For general issues, run in the top-level directory $(_E)(see [Recommended
    Workflow])$(_D).  For specific issues, run in the directory where the issue is
    occurring.

For example:

$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_E)COMPOSER_DEBUGIT="$(OUT_README).$(EXTN_DEFAULT) $(OUT_MANUAL).$(EXTN_DEFAULT)"$(_D) $(_M)$(DEBUGIT)-$(TOAFILE)$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,$(CHECKIT) / $(CHECKIT)-$(DOITALL))

  * Use $(_C)[$(CHECKIT)]$(_D) to see the minimum list of required external components and
    their versions, in relation to the system installed versions.
  * Doing $(_C)[$(CHECKIT)-$(DOITALL)]$(_D) will show the complete list of tools that are used by
    $(_C)[$(COMPOSER_BASENAME)]$(_D), along with which targets they are needed by.

$(call $(HELPOUT)-$(DOITALL)-section,$(CONFIGS) / $(CONFIGS)-$(DOITALL) / $(CONFIGS)$(.)\* / $(CONFIGS)$(.)yml)

  * The current values of all $(_C)[Composer Variables]$(_D) is output by $(_C)[$(CONFIGS)]$(_D), and
    $(_C)[$(CONFIGS)-$(DOITALL)]$(_D) will additionally output all environment variables.
  * Individual $(_C)[Composer Variables]$(_D) can be exported with $(_C)[$(CONFIGS)$(.)$(_N)*$(_C)]$(_D).  This is
    useful for scripting in `$(_M)$(COMPOSER_SETTINGS)$(_D)` $(_E)(see [Custom Targets])$(_D).
  * A JSON version of the `$(_M)$(COMPOSER_YML)$(_D)` configuration is exported with
    $(_C)[$(CONFIGS)$(.)yml]$(_D).  This is available for any external scripting, such as in
    `$(_M)$(COMPOSER_SETTINGS)$(_D)` $(_E)(see [Custom Targets])$(_D), and is parsable with $(_C)[$(YQ_NAME)]$(_D).
  * Together, $(_C)[$(CONFIGS)]$(_D) and $(_C)[$(TARGETS)]$(_D) reveal the entire internal state of
    $(_C)[$(COMPOSER_BASENAME)]$(_D).

$(call $(HELPOUT)-$(DOITALL)-section,$(TARGETS))

#WORK
#	$(COMPOSER_VARIABLES_LIST)

#WORKING:FIX:INSTALL
#WORKING:DOCS###################################################################
  * Prints a structured list of all detected targets and their dependencies.
  *
    * $(_C)[COMPOSER_TARGETS]$(_D)
    * $(_C)[COMPOSER_SUBDIRS]$(_D)
    * $(_C)[COMPOSER_EXPORTS]$(_D)
    * $(_C)[COMPOSER_IGNORES]$(_D)
  *
  * ... including custom core targets:
    $(wordlist 2,$(COMPOSER_MAXLIST),$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),/ $(_C)[$(_N)*$(_C)-$(RECURSIVE)]$(_D)))
  *
  * Setting $(_C)[COMPOSER_DEBUGIT]$(_D) will list the entire dependencies list for each target
  *
  * Together, $(_C)[$(CONFIGS)]$(_D) and $(_C)[$(TARGETS)]$(_D) reveal the entire internal state of
    $(_C)[$(COMPOSER_BASENAME)]$(_D).

$(call $(HELPOUT)-$(DOITALL)-section,$(PROCESS) / $(PROCESS)-\*)

  * Outputs counts for key processes, along with `$(_C)$(notdir $(word 1,$(PS)))$(_D)` information, for all
    recursive processes in $(_H)[COMPOSER_ROOT]$(_D).
  * Using $(_C)[$(PROCESS)-$(_N)*$(_C)]$(_D) will also highlight all matching top-level `$(_C)$(DOMAKE)$(_D)` targets for
    the entire system.  This is not limited to the current $(_H)[COMPOSER_ROOT]$(_D), and
    will capture all process that are not a recursion fork.
  * For these targets, the $(_C)[c_list]$(_D) variable is repurposed to filter the
    recursive processes.  For `$(_C)$(_N)*$(_C)-$(DOITALL)$(_D)` or `$(_C)$(_N)*$(_C)-$(DOFORCE)$(_D)` runs in large directory trees
    with a large number of files $(_E)(see [Directory Tree], [Optimizing
    Performance], and [MAKEJOBS])$(_D), this can potentially be a large number of
    processes, and it may be desired to limit the output to a specific list of
    targets.
    * The value `$(_M)$(PHANTOM)$(_D)` expands to a comprehensive list of commonly
      used $(_C)[Primary Targets]$(_D) and core targets that are most likely to incur the
      burden of long run times:
      $(wordlist 2,$(COMPOSER_MAXLIST),$(foreach RECURSIVE,$(filter-out %-$(DOITALL) %-$(DOFORCE),$(PROCPS_TARGETS)),/ $(_C)[$(RECURSIVE)]$(_N)*$(_D)))

Examples using $(_C)[c_list]$(_D):

$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(PROCESS)$(_D) $(_E)c_list="$(PHANTOM)"$(_D)
$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(PROCESS)-$(PUBLISH)-$(DOITALL)$(_D) $(_E)c_list="$(PUBLISH) $(PUBLISH)-$(DOITALL) $(PUBLISH)-$(DOFORCE)"$(_D)

To emulate a running monitor instead of a single snapshot, similar to something
like $(_C)[htop]$(_D), use a simple `$(_N)while$(_D)` loop:

$(CODEBLOCK)$(_N)while :$(_S);$(_N) do clear$(_S);$(_D) $(_C)$(DOMAKE)$(_D) $(_M)$(PROCESS)-$(PUBLISH)-$(DOITALL)$(_D) $(_E)c_list="$(PHANTOM)"$(_S);$(_N) sleep 2$(_S);$(_N) done$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,$(DOSETUP))

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,$(CONVICT) / $(CONVICT)-$(DOITALL))

  * Using the directory structure in $(_C)[Recommended Workflow]$(_D), `$(_M)$(EXPAND)/$(_D)` is
    considered the top-level directory.  Meaning, it is the last directory
    before linking to $(_C)[$(COMPOSER_BASENAME)]$(_D).
  * If the top-level directory is a $(_C)[Git]$(_D) repository $(_E)(it has `<directory>.git`
    or `<directory>/.git`)$(_D), this target creates a commit of the current
    directory tree with the title format below.
  * For example, if it is run in the `$(_M)$(EXPAND)/tld$(_D)` directory, that entire tree would
    be in the commit, including `$(_M)$(EXPAND)/tld/sub$(_D)`.  The purpose of this is to create
    quick and easy checkpoints when working on documentation that does not
    necessarily fit in a process where there are specific atomic steps being
    accomplished.
  * When this target is run in a $(_C)[$(COMPOSER_BASENAME)]$(_D) directory, it uses itself as the
    top-level directory.  When calling $(_C)[$(COMPOSER_BASENAME)]$(_D) directly using `$(_N)-f$(_D)`, the
    current directory is used.
  * Using $(_C)[$(CONVICT)-$(DOITALL)]$(_D) automatically does the commit instead of opening the
    text editor in the `$(_C)$$EDITOR$(_D)` variable.
  * In the context of $(_C)[$(CONVICT)]$(_D), the $(_C)[c_list]$(_D) variable is repurposed to select
    the limited list of directories and/or files that should be committed.  All
    selected directories and files must exist in the current directory tree.

Commit title format:

$(CODEBLOCK)$(_E)$(call COMPOSER_TIMESTAMP)$(_D)

Example using $(_C)[c_list]$(_D):

$(CODEBLOCK)$(_C)$(DOMAKE)$(_D) $(_M)$(CONVICT)$(_D) $(_E)c_list="$(MAKEFILE) $(call COMPOSER_CONV,,$(COMPOSER_ART))"$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,$(EXPORTS) / $(EXPORTS)-$(DOITALL) / $(EXPORTS)-$(PUBLISH) / \*-$(EXPORTS))

#WORK
#	... then runs all $(_C)[$(_N)*$(_C)-$(EXPORTS)]$(_D) targets.
#	will not $(EXPORTS)-$(PUBLISH) if not $(filter $(COMPOSER_ROOT)/%,$(COMPOSER_EXPORT))
#	export variables...
$(_C)[COMPOSER_EXPORTS]$(_D)
$(_C)[COMPOSER_EXPORT]$(_D)
$(_C)[Export Variables]$(_D)
$(_C)[C_EXPORT_DESTDIR]$(_D)
$(_C)[$(EXPORTS)]$(_D)

$(call $(HELPOUT)-$(DOITALL)-section,$(PUBLISH)-library)

#WORK

$(call $(HELPOUT)-$(DOITALL)-section,$(PUBLISH)-$(PRINTER) / $(PUBLISH)-$(PRINTER)-$(DOITALL) / $(PUBLISH)-$(PRINTER)-$(PRINTER) / $(PUBLISH)-$(PRINTER)-$(DONOTDO) / $(PUBLISH)-$(PRINTER)$(.)\*)

#WORK
#	use site-list-list first, to track down, then site-list-all for details, because it can be expensive to run...
#	*.metadata and *.index

  * In the context of $(_C)[$(PUBLISH)-$(PRINTER)]$(_D), the $(_C)[c_list]$(_D) variable is repurposed to #WORK

$(call $(HELPOUT)-$(DOITALL)-section,$(EXTRACT))

#WORK

  * `$(_M)$(TYPE_HTML)$(_D)`
  * `$(_M)$(TYPE_DOCX)$(_D)`
  * $(_C)[$(PANDOC_NAME) Formats]$(_D)
endef

########################################
### {{{3 $(HELPOUT)-$(DOITALL)-targets_internal
########################################

override define $(HELPOUT)-$(DOITALL)-targets_internal =
$(_N)*None of these are intended to be run directly during normal use.*$(_D)
$(_N)*They are only listed here for completeness.*$(_D)

$(_S)[$(HELPOUT)-$(HELPOUT)]: #internal-targets$(_D)
$(_S)[$(HELPOUT)-$(EXAMPLE)]: #internal-targets$(_D)
$(_S)[$(HEADERS)]: #internal-targets$(_D)
$(_S)[$(HEADERS)-$(EXAMPLE)]: #internal-targets$(_D)
$(_S)[$(HEADERS)-$(EXAMPLE)-$(DOITALL)]: #internal-targets$(_D)
$(_S)[$(MAKE_DB)]: #internal-targets$(_D)
$(_S)[$(LISTING)]: #internal-targets$(_D)
$(_S)[$(NOTHING)]: #internal-targets$(_D)
$(_S)[$(DISTRIB)-$(TESTING)]: #internal-targets$(_D)
$(_S)[$(CREATOR)]: #internal-targets$(_D)
$(_S)[$(CREATOR)-$(DOITALL)]: #internal-targets$(_D)
$(_S)[$(TESTING)]: #internal-targets$(_D)
$(_S)[$(TESTING)-$(TOAFILE)]: #internal-targets$(_D)
$(_S)[$(TESTING)-dir]: #internal-targets$(_D)
$(_S)[$(TESTING)-$(PRINTER)]: #internal-targets$(_D)
$(_S)[$(CHECKIT)-$(HELPOUT)]: #internal-targets$(_D)
$(_S)[$(PUBLISH)-$(EXAMPLE)]: #internal-targets$(_D)
$(_S)[$(PUBLISH)-$(EXAMPLE)-$(TESTING)]: #internal-targets$(_D)
$(_S)[$(PUBLISH)-$(EXAMPLE)-$(CONFIGS)]: #internal-targets$(_D)
$(_S)[$(SUBDIRS)]: #internal-targets$(_D)
$(_S)[$(PRINTER)-$(PRINTER)]: #internal-targets$(_D)
endef

########################################
## {{{2 $(PUBLISH) Pages
########################################

#WORK
#	add a header/box to each which describes what to test for that page...

########################################
### {{{3 $(PUBLISH) Page: Main
########################################

override PUBLISH_PAGE_1_NAME		:= Introduction
override PUBLISH_PAGE_1_DESC		:= Main page, with information about this test site and how to use it

########################################
#### {{{4 $(PUBLISH) Page: Main
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define PUBLISH_PAGE_1 =
---
$(if $(1),,$(PUBLISH_METATITL): "$(PUBLISH_PAGE_1_NAME)")
$(if $(1),,$(PUBLISH_METADESC): "$(PUBLISH_PAGE_1_DESC)")
$(if $(1),,$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))")
$(if $(1),,$(PUBLISH_METAAUTH): "$(COMPOSER_COMPOSER)")
$(if $(1),,$(PUBLISH_METATAGS): "$(PUBLISH_TAGSMAIN)")
---
$(PUBLISH_CMD_BEG) box-begin 1 Introduction $(PUBLISH_CMD_END)

#WORK
#	introduction

$(call PUBLISH_PAGE_EXAMPLE_LAYOUT)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) box-begin 1 Example Pages $(PUBLISH_CMD_END)

The entire list of pages in this test site can be found in the [main sitemap].  To understand how the site is configured, and to see demonstrations of all the features, visit the following pages.  This list can be found in the `PAGES` menu on the top bar throughout the site.

[main sitemap]: $(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY)/$(call PUBLISH_LIBRARY_ITEM,sitemap)

$(PUBLISH_CMD_BEG) $(PUBLISH_CMD_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_SPECIAL),$(word 1,$(PUBLISH_FILES))) $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) box-begin 1 Default Configuration $(PUBLISH_CMD_END)

$(call PUBLISH_PAGE_1_CONFIGS)
$(call PUBLISH_PAGE_1_CONFIGS_LINKS)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Page: Main (Include)
########################################

#> update: $(PUBLISH) Pages

#WORK
#	README: `$(call COMPOSER_CONV,$(EXPAND)/,$(COMPOSER_ART))/$(OUT_README).$(PUBLISH).yml`
#	PAGE_3: `$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_YML)`
#	PAGE_5: `$(notdir $(BOOTSTRAP_DIR))` / `$(word 5,$(PUBLISH_DIRS))`
#	PAGEDIR: `$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)`

override define PUBLISH_PAGE_1_INCLUDE =
[$(COMPOSER_BASENAME) $(OUT_README)]($(PUBLISH_OUT_README))
: Created with [c_site]($(PUBLISH_OUT_README)#c_site), and configured to produce a navigable reference document.

----

[$(PUBLISH_PAGE_1_NAME)]($(PUBLISH_CMD_ROOT)/$(word 1,$(PUBLISH_FILES)))
: $(PUBLISH_PAGE_1_DESC)

[$(PUBLISH_PAGE_2_NAME)]($(PUBLISH_CMD_ROOT)/$(word 2,$(PUBLISH_FILES)))
: $(PUBLISH_PAGE_2_DESC)

[$(PUBLISH_PAGE_3_NAME)]($(PUBLISH_CMD_ROOT)/$(word 3,$(PUBLISH_FILES)))
: $(PUBLISH_PAGE_3_DESC)

[$(PUBLISH_PAGE_4_NAME)]($(PUBLISH_CMD_ROOT)/$(word 4,$(PUBLISH_FILES)))
: $(PUBLISH_PAGE_4_DESC)

[$(PUBLISH_PAGE_5_NAME)]($(PUBLISH_CMD_ROOT)/$(word 5,$(PUBLISH_FILES)))
: $(PUBLISH_PAGE_5_DESC)

----

[$(PUBLISH_PAGE_EXAMPLE_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_EXAMPLE).$(EXTN_HTML))
: $(PUBLISH_PAGE_EXAMPLE_DESC)

[$(PUBLISH_PAGE_PAGEDIR_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_PAGEDIR).$(EXTN_HTML))
: $(PUBLISH_PAGE_PAGEDIR_DESC)

[$(PUBLISH_PAGE_PAGEONE_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_PAGEONE).$(EXTN_HTML))
: $(PUBLISH_PAGE_PAGEONE_DESC)

[$(PUBLISH_PAGE_SHOWDIR_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX).$(EXTN_HTML))
: $(PUBLISH_PAGE_SHOWDIR_DESC)

----

[$(PUBLISH_PAGE_LIBRARY_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY)/$(call PUBLISH_LIBRARY_ITEM,digest))
: $(PUBLISH_PAGE_LIBRARY_DESC)

[$(PUBLISH_PAGE_LIBRARY_NAME_ALT)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY_ALT)/$(call PUBLISH_LIBRARY_ITEM,digest))
: $(PUBLISH_PAGE_LIBRARY_DESC_ALT)

[$(PUBLISH_PAGE_SITEMAP_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_SITEMAP).$(EXTN_HTML))
: $(PUBLISH_PAGE_SITEMAP_DESC)

<!-- #$(MARKER)
[$(PUBLISH_PAGE_INCLUDE_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_INCLUDE).$(EXTN_HTML))
: $(PUBLISH_PAGE_INCLUDE_DESC)

[$(PUBLISH_PAGE_INCLUDE_NAME_ALT)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_INCLUDE_ALT).$(EXTN_HTML))
: $(PUBLISH_PAGE_INCLUDE_DESC_ALT)

[$(PUBLISH_PAGE_SITEMAP_NAME_ALT)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_SITEMAP_ALT).$(EXTN_HTML))
: $(PUBLISH_PAGE_SITEMAP_DESC_ALT)
#$(MARKER) -->
endef

########################################
#### {{{4 $(PUBLISH) Page: Main (Config)
########################################

#WORK
#	integrate this in $(HELPOUT)
#	default css (see "themes" page)
#	note on example page about logo/icon

#>| [dates.parse]			| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_DATES_PARSE),1,1) ]`	$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_DATES_PARSE_ALT),1,1) ]`)
override define PUBLISH_PAGE_1_CONFIGS =
| $(PUBLISH)-config			| defaults						$(if $(1),| values)
|:---				|:------						$(if $(1),|:------)
| [metadata.homepage]		| `$(KEY_NULL)`						$(if $(1),| `$(KEY_NULL)`)
| [metadata.description]	| `$(KEY_NULL)`						$(if $(1),| `$(KEY_NULL)`)
| [navbars.brand]		| `$(KEY_NULL)`						$(if $(1),| `$(KEY_NULL)`)
| [navbars.search.name]		| `$(KEY_NULL)`						$(if $(1),| `$(KEY_NULL)`)
| [navbars.search.site]		| `$(KEY_NULL)`						$(if $(1),| `$(KEY_NULL)`)
| [navbars.search.call]		| `$(KEY_NULL)`						$(if $(1),| `$(KEY_NULL)`)
| [navbars.search.form]		| `$(KEY_NULL)`						$(if $(1),| `$(KEY_NULL)`)
| [navbars.copyright]		| `$(KEY_NULL)`						$(if $(1),| `$(KEY_NULL)`)
| [navbars.$(COMPOSER_TINYNAME)]		| `$(PUBLISH_COMPOSER)`							$(if $(1),| `$(PUBLISH_COMPOSER_ALT)`)
| [pages.css_overlay]		| `$(PUBLISH_CSS_OVERLAY)`						$(if $(1),| `$(PUBLISH_CSS_OVERLAY_ALT)`)
| [pages.copy_protect]		| `$(PUBLISH_COPY_PROTECT)`						$(if $(1),| `$(PUBLISH_COPY_PROTECT_ALT)`)
| [pages.header]		| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_HEADER),1,1) ]`						$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_HEADER_ALT),1,1) ]`)
| [pages.footer]		| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_FOOTER),1,1) ]`						$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_FOOTER_ALT),1,1) ]`)
| [cols.break]			| `$(PUBLISH_COLS_BREAK)`							$(if $(1),| `$(PUBLISH_COLS_BREAK_ALT)`)
| [cols.scroll]			| `$(PUBLISH_COLS_SCROLL)`							$(if $(1),| `$(PUBLISH_COLS_SCROLL_ALT)`)
| [cols.order]			| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_ORDER),1) ]`						$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_ORDER_ALT),1) ]`)
| [cols.reorder]		| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_REORDER),1) ]`						$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_REORDER_ALT),1) ]`)
| [cols.size]			| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_SIZE),1) ]`						$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_SIZE_ALT),1) ]`)
| [cols.resize]			| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_RESIZE),1) ]`					$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_RESIZE_ALT),1) ]`)
| [dates.parse]			| *(see [dates.parse] and `$(COMPOSER_YML)`)*		$(if $(1),| *(see [dates.parse] and `$(COMPOSER_YML)`)*)
| [dates.display]		| `$(PUBLISH_DATES_DISPLAY)`						$(if $(1),| `$(PUBLISH_DATES_DISPLAY_ALT)`)
| [dates.library]		| `$(PUBLISH_DATES_LIBRARY)`						$(if $(1),| `$(PUBLISH_DATES_LIBRARY_ALT)`)
| [dates.timezone]		| `$(PUBLISH_DATES_TIMEZONE)`						$(if $(1),| `$(PUBLISH_DATES_TIMEZONE_ALT)`)

*(For this test site, the [metadata.homepage], [metadata.description], [navbars.brand], [navbars.search.name], and [navbars.copyright] options have all been configured.)*

| $(PUBLISH)-helpers			| defaults						$(if $(1),| values)
|:---				|:------						$(if $(1),|:------)
| [metainfo.display]		| `$(PUBLISH_METAINFO_DISPLAY)`			$(if $(1),| `$(PUBLISH_METAINFO_DISPLAY_ALT)`)
| [metainfo.empty]		| `$(PUBLISH_METAINFO_EMPTY)`					$(if $(1),| `$(PUBLISH_METAINFO_EMPTY_ALT)`)
| [metalist.$(PUBLISH_METATITL).title]	| `$(PUBLISH_METATITL_TITLE)`					$(if $(1),| `$(PUBLISH_METATITL_TITLE_ALT)`)
| [metalist.$(PUBLISH_METATITL).display]	| `$(PUBLISH_METATITL_DISPLAY)`					$(if $(1),| `$(PUBLISH_METATITL_DISPLAY_ALT)`)
| [metalist.$(PUBLISH_METATITL).empty]	| `$(PUBLISH_METATITL_EMPTY)`					$(if $(1),| `$(PUBLISH_METATITL_EMPTY_ALT)`)
| [metalist.$(PUBLISH_METADESC).title]	| `$(PUBLISH_METADESC_TITLE)`					$(if $(1),| `$(PUBLISH_METADESC_TITLE_ALT)`)
| [metalist.$(PUBLISH_METADESC).display]	| `$(PUBLISH_METADESC_DISPLAY)`					$(if $(1),| `$(PUBLISH_METADESC_DISPLAY_ALT)`)
| [metalist.$(PUBLISH_METADESC).empty]	| `$(PUBLISH_METADESC_EMPTY)`					$(if $(1),| `$(PUBLISH_METADESC_EMPTY_ALT)`)
| [metalist.$(PUBLISH_METADATE).title]		| `$(PUBLISH_METADATE_TITLE)`					$(if $(1),| `$(PUBLISH_METADATE_TITLE_ALT)`)
| [metalist.$(PUBLISH_METADATE).display]	| `$(PUBLISH_METADATE_DISPLAY)`					$(if $(1),| `$(PUBLISH_METADATE_DISPLAY_ALT)`)
| [metalist.$(PUBLISH_METADATE).empty]		| `$(PUBLISH_METADATE_EMPTY)`						$(if $(1),| `$(PUBLISH_METADATE_EMPTY_ALT)`)
| [metalist.$(PUBLISH_METAAUTH).title]	| `$(PUBLISH_METAAUTH_TITLE)`					$(if $(1),| `$(PUBLISH_METAAUTH_TITLE_ALT)`)
| [metalist.$(PUBLISH_METAAUTH).display]	| `$(PUBLISH_METAAUTH_DISPLAY)`					$(if $(1),| `$(PUBLISH_METAAUTH_DISPLAY_ALT)`)
| [metalist.$(PUBLISH_METAAUTH).empty]	| `$(PUBLISH_METAAUTH_EMPTY)`					$(if $(1),| `$(PUBLISH_METAAUTH_EMPTY_ALT)`)
| [metalist.$(PUBLISH_METATAGS).title]		| `$(PUBLISH_METATAGS_TITLE)`						$(if $(1),| `$(PUBLISH_METATAGS_TITLE_ALT)`)
| [metalist.$(PUBLISH_METATAGS).display]	| `$(PUBLISH_METATAGS_DISPLAY)`					$(if $(1),| `$(PUBLISH_METATAGS_DISPLAY_ALT)`)
| [metalist.$(PUBLISH_METATAGS).empty]		| `$(PUBLISH_METATAGS_EMPTY)`						$(if $(1),| `$(PUBLISH_METATAGS_EMPTY_ALT)`)
| [readtime.display]		| `$(PUBLISH_READTIME_DISPLAY)`	$(if $(1),| `$(PUBLISH_READTIME_DISPLAY_ALT)`)
| [readtime.wpm]		| `$(PUBLISH_READTIME_WPM)`							$(if $(1),| `$(PUBLISH_READTIME_WPM_ALT)`)
| [redirect.title]		| `$(PUBLISH_REDIRECT_TITLE)`					$(if $(1),| `$(PUBLISH_REDIRECT_TITLE_ALT)`)
| [redirect.display]		| `$(PUBLISH_REDIRECT_DISPLAY)`	$(if $(1),| `$(PUBLISH_REDIRECT_DISPLAY_ALT)`)
| [redirect.exclude]		| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_REDIRECT_EXCLUDE),1,1) ]`						$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_REDIRECT_EXCLUDE_ALT),1,1) ]`)
| [redirect.time]		| `$(PUBLISH_REDIRECT_TIME)`							$(if $(1),| `$(PUBLISH_REDIRECT_TIME_ALT)`)

*(For this test site, [metalist.$(PUBLISH_METATAGS).title] has been added.$(if $(1),  In this `$(word 3,$(PUBLISH_DIRS))` sub-directory$(COMMA) the [redirect.exclude] option is not changed from default$(COMMA) in order to demonstrate the effects of the other `redirect.*` options.))*

| $(PUBLISH)-library			| defaults						$(if $(1),| values)
|:---				|:------						$(if $(1),|:------)
| [folder.name]			| `$(LIBRARY_FOLDER)`						$(if $(1),| `$(notdir $(PUBLISH_LIBRARY_ALT))`)
| [folder.auto_update]		| `$(LIBRARY_AUTO_UPDATE)`						$(if $(1),| `$(LIBRARY_AUTO_UPDATE_ALT)`)
| [pages.append]		| `[ $(call COMPOSER_YML_ARRAY,$(LIBRARY_APPEND),1,1) ]`						$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(LIBRARY_APPEND_ALT),1,1) ]`)
| [digest.title]		| `$(LIBRARY_DIGEST_TITLE)`					$(if $(1),| `$(LIBRARY_DIGEST_TITLE_ALT)`)
| [digest.continue]		| `$(LIBRARY_DIGEST_CONTINUE)`						$(if $(1),| `$(LIBRARY_DIGEST_CONTINUE_ALT)`)
| [digest.permalink]		| `$(LIBRARY_DIGEST_PERMALINK)`				$(if $(1),| `$(LIBRARY_DIGEST_PERMALINK_ALT)`)
| [digest.chars]		| `$(LIBRARY_DIGEST_CHARS)`						$(if $(1),| `$(LIBRARY_DIGEST_CHARS_ALT)`)
| [digest.count]		| `$(LIBRARY_DIGEST_COUNT)`							$(if $(1),| `$(LIBRARY_DIGEST_COUNT_ALT)`)
| [digest.expanded]		| `$(LIBRARY_DIGEST_EXPANDED)`							$(if $(1),| `$(LIBRARY_DIGEST_EXPANDED_ALT)`)
| [digest.spacer]		| `$(LIBRARY_DIGEST_SPACER)`							$(if $(1),| `$(LIBRARY_DIGEST_SPACER_ALT)`)
| [lists.expanded]		| `$(LIBRARY_LISTS_EXPANDED)`							$(if $(1),| `$(LIBRARY_LISTS_EXPANDED_ALT)`)
| [lists.spacer]		| `$(LIBRARY_LISTS_SPACER)`							$(if $(1),| `$(LIBRARY_LISTS_SPACER_ALT)`)
| [sitemap.title]		| `$(LIBRARY_SITEMAP_TITLE)`						$(if $(1),| `$(LIBRARY_SITEMAP_TITLE_ALT)`)
| [sitemap.exclude]		| `[ $(call COMPOSER_YML_ARRAY,$(LIBRARY_SITEMAP_EXCLUDE),1,1) ]`						$(if $(1),| `[ $(call COMPOSER_YML_ARRAY,$(LIBRARY_SITEMAP_EXCLUDE_ALT),1,1) ]`)
| [sitemap.expanded]		| `$(LIBRARY_SITEMAP_EXPANDED)`							$(if $(1),| `$(LIBRARY_SITEMAP_EXPANDED_ALT)`)
| [sitemap.spacer]		| `$(LIBRARY_SITEMAP_SPACER)`							$(if $(1),| `$(LIBRARY_SITEMAP_SPACER_ALT)`)

*(For this test site, the $(if $(1),default )library [folder.name] has been enabled as `$(notdir $(PUBLISH_LIBRARY))`.)*
endef

########################################
#### {{{4 $(PUBLISH) Page: Main (Links)
########################################

#WORK
#	test all of these...

override define PUBLISH_PAGE_1_CONFIGS_LINKS =
$(foreach FILE,\
	metadata.homepage \
	metadata.description \
	navbars.brand \
	navbars.search.name \
	navbars.search.site \
	navbars.search.call \
	navbars.search.form \
	navbars.copyright \
	navbars.$(COMPOSER_TINYNAME) \
	pages.css_overlay \
	pages.copy_protect \
	pages.header \
	pages.footer \
	cols.break \
	cols.scroll \
	cols.order \
	cols.reorder \
	cols.size \
	cols.resize \
	dates.parse \
	dates.display \
	dates.library \
	dates.timezone \
	\
	metainfo.display \
	metainfo.empty \
	metalist.$(PUBLISH_METATITL).title \
	metalist.$(PUBLISH_METATITL).display \
	metalist.$(PUBLISH_METATITL).empty \
	metalist.$(PUBLISH_METADESC).title \
	metalist.$(PUBLISH_METADESC).display \
	metalist.$(PUBLISH_METADESC).empty \
	metalist.$(PUBLISH_METADATE).title \
	metalist.$(PUBLISH_METADATE).display \
	metalist.$(PUBLISH_METADATE).empty \
	metalist.$(PUBLISH_METAAUTH).title \
	metalist.$(PUBLISH_METAAUTH).display \
	metalist.$(PUBLISH_METAAUTH).empty \
	metalist.$(PUBLISH_METATAGS).title \
	metalist.$(PUBLISH_METATAGS).display \
	metalist.$(PUBLISH_METATAGS).empty \
	readtime.display \
	readtime.wpm \
	redirect.title \
	redirect.display \
	redirect.exclude \
	redirect.time \
	\
	folder.name \
	folder.auto_update \
	pages.append \
	digest.title \
	digest.continue \
	digest.permalink \
	digest.chars \
	digest.count \
	digest.expanded \
	digest.spacer \
	lists.expanded \
	lists.spacer \
	sitemap.title \
	sitemap.exclude \
	sitemap.expanded \
	sitemap.spacer \
,$(call NEWLINE)[$(FILE)]: $(PUBLISH_OUT_README)#$(shell $(call $(HELPOUT)-$(TARGETS)-format,$(FILE))))
endef

########################################
### {{{3 $(PUBLISH) Page: Nothing
########################################

override PUBLISH_PAGE_2_NAME		:= Default Site
override PUBLISH_PAGE_2_DESC		:= An empty configuration, to demonstrate a simple page with no layout or elements

########################################
#### {{{4 $(PUBLISH) Page: Nothing
########################################

#>$(PUBLISH_CMD_BEG) metainfo $(MENU_SELF) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)
override define PUBLISH_PAGE_2 =
---
$(PUBLISH_METATITL): "$(PUBLISH_PAGE_2_NAME)"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_2_DESC)"
$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
$(PUBLISH_METAAUTH): "$(COMPOSER_COMPOSER)"
$(PUBLISH_METATAGS): "$(PUBLISH_TAGSMAIN)"
---
$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)

This is a default page, where all menus and settings are empty.  All aspects of `c_site` pages are configurable using `$(COMPOSER_YML)` files.

$(call PUBLISH_PAGE_EXAMPLE_LAYOUT)

In the layout, the main page contents are in `c_list`.  Since `nav-left` and `nav-right` are both empty, this column is positioned at the left edge.

Due to the absence of the `PAGES` menu, use the list below to navigate to the other example pages.

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) $(PUBLISH_CMD_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_SPECIAL),$(word 1,$(PUBLISH_FILES))) $(PUBLISH_CMD_END)
endef

########################################
### {{{3 $(PUBLISH) Page: Config
########################################

override PUBLISH_PAGE_3_NAME		:= Configured Site
override PUBLISH_PAGE_3_DESC		:= All settings changed, showcasing the full flexibility of layout and behavior

########################################
#### {{{4 $(PUBLISH) Page: Config (Header)
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define PUBLISH_PAGE_3_HEADER =
$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) Header $(PUBLISH_CMD_END)

This is a header include from the `$(COMPOSER_YML)` file.

$(if $(1),[$(PUBLISH)-library.pages.append = LIBRARY_APPEND_MOD]: #$(call NEWLINE)$(call NEWLINE))$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Page: Config (Footer)
########################################

override define PUBLISH_PAGE_3_FOOTER =
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) Footer $(PUBLISH_CMD_END)

This is a footer include from the `$(COMPOSER_YML)` file.

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Page: Config (Append)
########################################

override define PUBLISH_PAGE_3_APPEND =
$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) Append $(PUBLISH_CMD_END)

This is an append include from the `$(COMPOSER_YML)` file.

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Page: Config
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

#>$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
override define PUBLISH_PAGE_3 =
---
$(PUBLISH_METATITL): "$(PUBLISH_PAGE_3_NAME)"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_3_DESC)"
$(PUBLISH_METADATE): "$(shell $(call DATEFORMAT,$(DATENOW),$(PUBLISH_PAGES_DATE_FORMAT)))"
$(PUBLISH_METAAUTH): "$(COMPOSER_COMPOSER)"
$(PUBLISH_METATAGS): "$(PUBLISH_TAGSMAIN)"
---
$(PUBLISH_CMD_BEG) box-begin 1 #WORK $(PUBLISH_CMD_END)

#WORK

`$(PUBLISH_CMD_BEG) metainfo $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) metainfo $(PUBLISH_CMD_END)

$(if $(1),[$(PUBLISH)-library.pages.append = LIBRARY_APPEND_MOD]$(call NEWLINE)$(call NEWLINE))$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) box-begin 1 Configuration Settings $(PUBLISH_CMD_END)

$(call PUBLISH_PAGE_1_CONFIGS,1)
$(call PUBLISH_PAGE_1_CONFIGS_LINKS,1)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
endef

########################################
### {{{3 $(PUBLISH) Page: Pandoc
########################################

override PUBLISH_PAGE_4_NAME		:= $(PANDOC_NAME) Markdown
override PUBLISH_PAGE_4_DESC		:= A [$(PANDOC_NAME)]($(PUBLISH_OUT_README)\#document-formatting) [markdown]($(PUBLISH_OUT_README)\#pandoc-extensions) file, without any [$(COMPOSER_BASENAME)]($(PUBLISH_OUT_README)\#overview) embedded elements

########################################
#### {{{4 $(PUBLISH) Page: Pandoc (Header)
########################################

override define PUBLISH_PAGE_4_HEADER =
$(PUBLISH_CMD_BEG) metainfo box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) metainfo box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)`

#WORK

  * metainfo box
  * unformatted markdown file
  * markdown file footer

`$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)
endef

########################################
### {{{3 $(PUBLISH) Page: Bootstrap
########################################

override PUBLISH_PAGE_5_NAME		:= $(BOOTSTRAP_NAME) Default
override PUBLISH_PAGE_5_DESC		:= A [markdown]($(PUBLISH_OUT_README)\#pandoc-extensions) file with default [$(BOOTSTRAP_NAME)]($(PUBLISH_OUT_README)\#static-websites) colors instead of [themes and overlays]($(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX).$(EXTN_HTML))

########################################
#### {{{4 $(PUBLISH) Page: Bootstrap (Header)
########################################

override define PUBLISH_PAGE_5_HEADER =
$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)`

#WORK

  * what notes go here?

`$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)
endef

########################################
### {{{3 $(PUBLISH) Example: Elements
########################################

override PUBLISH_PAGE_EXAMPLE_NAME	:= Layout & Elements
override PUBLISH_PAGE_EXAMPLE_DESC	:= All documentation for [c_site]($(PUBLISH_OUT_README)\#c_site) layout and embeddable page elements, with examples

########################################
#### {{{4 $(PUBLISH) Example: Elements
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define PUBLISH_PAGE_EXAMPLE =
---
$(PUBLISH_METATITL): "$(PUBLISH_PAGE_EXAMPLE_NAME)"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_EXAMPLE_DESC)"
$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
$(PUBLISH_METAAUTH): [ "$(COMPOSER_COMPOSER)"$(if	$(1),$(COMMA) "$(DONOTDO)-$(PUBLISH_METAAUTH)") ]
$(PUBLISH_METATAGS): [ "$(PUBLISH_TAGSMAIN)"$(if	$(1),$(COMMA) "$(DONOTDO)-$(PUBLISH_METATAGS)") ]
---
$(PUBLISH_CMD_BEG) $(PUBLISH_CMD_ROOT)/$(PUBLISH_EXAMPLE)$(COMPOSER_FILEEXT_SPECIAL) $(PUBLISH_CMD_END)
endef

#WORK
#	include in documentation as HEREDOC_*

########################################
#### {{{4 $(PUBLISH) Example: Elements (Layout)
########################################

override define PUBLISH_PAGE_EXAMPLE_LAYOUT =
|||||
|:---|:---|:---|---:|
| Top Bar | `brand` (`homepage`) | `nav-top` | `info-top` / `search.*`
| Main Page | `nav-left` | **`c_list`** | `nav-right`
| Bottom Bar | `copyright` | `nav-bottom` | `info-bottom` / *(`$(COMPOSER_TINYNAME)`)*
endef

########################################
#### {{{4 $(PUBLISH) Example: Elements (Include)
########################################

#WORK

override define PUBLISH_PAGE_EXAMPLE_INCLUDE =
---
$(PUBLISH_METATITL): "$(PUBLISH_PAGE_EXAMPLE_NAME) [Include File]"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_EXAMPLE_DESC)"
$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
$(PUBLISH_METAAUTH): [ "$(COMPOSER_COMPOSER)"$(if	$(1),$(COMMA) "$(DONOTDO)-$(PUBLISH_METAAUTH)") ]
$(PUBLISH_METATAGS): [ "$(PUBLISH_TAGSMAIN)"$(if	$(1),$(COMMA) "$(DONOTDO)-$(PUBLISH_METATAGS)") ]
---

# Page Layout

$(call PUBLISH_PAGE_EXAMPLE_LAYOUT)

# Elements

## Folds

#WORK
#	also need fold-begin group ...

`$(PUBLISH_CMD_BEG) fold-begin 3 . $(SPECIAL_VAL) Open Fold $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) fold-begin 3 . $(SPECIAL_VAL) Open Fold $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) fold-begin 3 $(SPECIAL_VAL) $(SPECIAL_VAL) Closed Fold $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) fold-begin 3 $(SPECIAL_VAL) $(SPECIAL_VAL) Closed Fold $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) header 3 Non-Header Fold $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) fold-begin $(SPECIAL_VAL) . $(SPECIAL_VAL) Generic Fold $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) fold-begin $(SPECIAL_VAL) . $(SPECIAL_VAL) Generic Fold $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)

## Boxes

`$(PUBLISH_CMD_BEG) box-begin 3 Box $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-begin 3 Box $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) box-begin 3 Nested Box $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-begin 3 Nested Box $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) header 3 Non-Header Box $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) Generic Box $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) Generic Box $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

## Grids

`$(PUBLISH_CMD_BEG) row-begin $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) row-begin $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) column-begin col-6 $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) column-begin col-6 $(PUBLISH_CMD_END)`

#WORK
#	some clever content goes here

`$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) column-begin col-6 $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) column-begin col-6 $(PUBLISH_CMD_END)`

#WORK
#	some clever content goes here

`$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) row-end $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) row-end $(PUBLISH_CMD_END)`

#WORK
#	see another example in [Library] below...

## Displays

`$(PUBLISH_CMD_BEG) display $(patsubst <%>,{%},$(PUBLISH_CMD_ROOT))/$(PUBLISH_EXAMPLE).yml Example Banner $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) display $(PUBLISH_CMD_ROOT)/$(PUBLISH_EXAMPLE).yml Example Banner $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) display $(patsubst <%>,{%},$(PUBLISH_CMD_ROOT))/$(PUBLISH_EXAMPLE).yml Example Shelf $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) display $(PUBLISH_CMD_ROOT)/$(PUBLISH_EXAMPLE).yml Example Shelf $(PUBLISH_CMD_END)

# Tokens

## Header

$(PUBLISH_CMD_BEG) header 3 Non-Header $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) header 3 Non-Header $(PUBLISH_CMD_END)`

**This Is An Embedded Link Only -- There Is No HTML Header Here**

## Spacer

$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

## Break

#WORK
#	need to demonstrate this, somehow...

## Icon

#WORK
#	icon list: $(foreach CSS_ICON,$(call CSS_ICONS),$(word 1,$(subst ;, ,$(CSS_ICON))))
#	note about PUBLISH_CMD_ROOT {} escaping

`$(PUBLISH_CMD_BEG) icon cc-by-nc-nd $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) icon cc-by-nc-nd $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) icon gpl $(patsubst <%>,{%},$(PUBLISH_CMD_ROOT))/../$(OUT_LICENSE).$(EXTN_DEFAULT) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) icon gpl $(PUBLISH_CMD_ROOT)/../$(OUT_LICENSE).$(EXTN_DEFAULT) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) icon github $(COMPOSER_REPOPAGE) $(COMPOSER_TECHNAME) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) icon github $(COMPOSER_REPOPAGE) $(COMPOSER_TECHNAME) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) icon icon-$(lastword $(DIST_ICON_VER)).png $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) icon icon-$(lastword $(DIST_ICON_VER)).png $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) icon icon-$(lastword $(DIST_ICON_VER)).png author $(subst <,{,$(subst >,},$(PUBLISH_OUT_README))) Gary B. Genett $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) icon icon-$(lastword $(DIST_ICON_VER)).png author $(PUBLISH_OUT_README) Gary B. Genett $(PUBLISH_CMD_END)

## Form

`$(PUBLISH_CMD_BEG) form sites $(COMPOSER_DOMAIN) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) form sites $(COMPOSER_DOMAIN) $(PUBLISH_CMD_END)

#WORK
#	this results in:

	<input type="hidden" name="sites" value="$(COMPOSER_DOMAIN)">

## Frame

#WORK
#	the "../*" methodology breaks in COMPOSER_EXPORT... need a different option... ln -s ?
#		also fix wherever else this shows up...
#	these produce frames which potentially have their own scrollbars and/or player controls that can go fullscreen...
#		fullscreen not working, now...?
#	the example is the first youtube video ever posted...
#	note about PUBLISH_CMD_ROOT {} escaping

`$(PUBLISH_CMD_BEG) frame $(patsubst <%>,{%},$(PUBLISH_CMD_ROOT))/../$(OUT_README).$(EXTN_HTML) $(COMPOSER_TECHNAME) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) frame $(PUBLISH_CMD_ROOT)/../$(OUT_README).$(EXTN_HTML) $(COMPOSER_TECHNAME) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) frame youtube jNQXAC9IVRw $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) frame youtube jNQXAC9IVRw $(PUBLISH_CMD_END)

## Include

#WORK
#	note about PUBLISH_CMD_ROOT {} escaping

`$(PUBLISH_CMD_BEG) $(patsubst <%>,{%},$(PUBLISH_CMD_ROOT))/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_SPECIAL),$(word 1,$(PUBLISH_FILES))) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) $(PUBLISH_CMD_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_SPECIAL),$(word 1,$(PUBLISH_FILES))) $(PUBLISH_CMD_END)

# Helpers

## Metainfo

$(PUBLISH_CMD_BEG) metainfo header 3 $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) metainfo header 3 $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) metainfo box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) metainfo box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)`

`$(PUBLISH_CMD_BEG) metainfo $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) metainfo $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) metainfo $(MENU_SELF) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) metainfo $(MENU_SELF) box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)`

`$(PUBLISH_CMD_BEG) metainfo $(MENU_SELF) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) metainfo $(MENU_SELF) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

#WORK
#	other demonstrations...

  * `$(PUBLISH)-nav-left: { metainfo }` + `$(PUBLISH_CMD_BEG) metainfo $(PUBLISH_CMD_END)`
    * [$(PUBLISH_PAGE_1_NAME)]($(PUBLISH_CMD_ROOT)/$(word 1,$(PUBLISH_FILES)))
    * [$(PUBLISH_PAGE_3_NAME)]($(PUBLISH_CMD_ROOT)/$(word 3,$(PUBLISH_FILES)))
  * `$(PUBLISH_CMD_BEG) metainfo $(MENU_SELF) box-begin 1 $(PUBLISH_CMD_END)`
    * [$(PUBLISH_PAGE_PAGEDIR_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_PAGEDIR).$(EXTN_HTML))
    * [$(PUBLISH_PAGE_PAGEONE_NAME)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_PAGEONE).$(EXTN_HTML))
  * `$(PUBLISH_CMD_BEG) metainfo box-begin $(SPECIAL_VAL) $(PUBLISH_CMD_END)`
    * [$(PUBLISH_PAGE_4_NAME)]($(PUBLISH_CMD_ROOT)/$(word 4,$(PUBLISH_FILES)))

## Metalist

#WORK
#	also, refer to [Library] below...

`$(PUBLISH_CMD_BEG) metalist $(PUBLISH_METAAUTH) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) metalist $(PUBLISH_METAAUTH) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) metalist $(PUBLISH_METATAGS) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) metalist $(PUBLISH_METATAGS) $(PUBLISH_CMD_END)

## Contents

#WORK
#	this section is broken:

  * the "CONTENTS" helper on the left is setting the argument for all the rest *(they will also stomp on each other)*
  * probably can fix this with `contents-\*` files in an `examples` sub-directory:
    * only use right pane in `$(COMPOSER_YML)` file
    * duplicates of this page, and use `#contents` to link to them

#WORK
#	notes:

  * no argument does `$(DEPTH_MAX)`
  * `$(SPECIAL_VAL)`
    * does `$(DEPTH_MAX)`
    * only does `header` links
    * trims from `<|>` to end of title *(primarily used internally for digest pages)*
  * placed at the "root" level creates a full bar using "h1"s as dropdowns

`$(PUBLISH_CMD_BEG) contents $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) contents $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) contents $(SPECIAL_VAL) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) contents $(SPECIAL_VAL) $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) contents 1 $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) contents 1 $(PUBLISH_CMD_END)

## Read Time

`$(PUBLISH_CMD_BEG) readtime $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) readtime $(PUBLISH_CMD_END)

# Library

#WORK
#	another example of [Grids] elements...
#	also, refer to [Metalist] above...

`$(PUBLISH_CMD_BEG) row-begin $(PUBLISH_CMD_END)`

`$(PUBLISH_CMD_BEG) column-begin col-3/col-4/col-3 $(PUBLISH_CMD_END)`

`$(PUBLISH_CMD_BEG) library $(PUBLISH_METADATE)/$(PUBLISH_METAAUTH)/$(PUBLISH_METATAGS) $(PUBLISH_CMD_END)`

`$(PUBLISH_CMD_BEG) library $(PUBLISH_METADATE)/$(PUBLISH_METAAUTH)/$(PUBLISH_METATAGS) $(SPECIAL_VAL) $(PUBLISH_CMD_END)`

$(PUBLISH_CMD_BEG) row-begin $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) column-begin col-3 $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) header 2 Dates $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) library $(PUBLISH_METADATE) $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) column-begin col-4 $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) header 2 Authors $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) library $(PUBLISH_METAAUTH) $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) column-begin col-3 $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) header 2 Metalist $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) library $(PUBLISH_METATAGS) $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) row-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) row-begin $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) column-begin col-3 $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) library $(PUBLISH_METADATE) $(SPECIAL_VAL) $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) column-begin col-4 $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) library $(PUBLISH_METAAUTH) $(SPECIAL_VAL) $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) column-begin col-3 $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) library $(PUBLISH_METATAGS) $(SPECIAL_VAL) $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) row-end $(PUBLISH_CMD_END)

`$(PUBLISH_CMD_BEG) column-end $(PUBLISH_CMD_END)`

`$(PUBLISH_CMD_BEG) row-end $(PUBLISH_CMD_END)`
endef

########################################
#### {{{4 $(PUBLISH) Example: Elements (Display)
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define PUBLISH_PAGE_EXAMPLE_DISPLAY =
"Example Banner":
  type:					banner
  auto:					$(DISPLAY_BANNER_AUTO$(if $(1),_MOD))
  time:					$(DISPLAY_BANNER_TIME$(if $(1),_MOD))
  list:
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/screenshot-$(lastword $(DIST_SHOT_VER)).png
      link:				"#displays"
      name:				"Banner #1"
#$(MARKER)   $(MENU_SELF): |
#$(MARKER)       <p style="background-color: gray; color: black;">Lorem Ipsum</p>
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/screenshot-$(word 2,$(DIST_SHOT_VER)).png
      link:				"#displays"
      name:				"Banner #2"
      $(MENU_SELF): |
          <p style="background-color: gray; color: black;">Lorem Ipsum</p>
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/screenshot-$(word 1,$(DIST_SHOT_VER)).png
      link:				"#displays"
      name:				"Banner #3"
      $(MENU_SELF): |
          <p style="background-color: gray; color: black;">Lorem Ipsum</p>

"Example Shelf":
  type:					shelf
  auto:					$(DISPLAY_SHELF_AUTO$(if $(1),_MOD))
  time:					$(DISPLAY_SHELF_TIME$(if $(1),_MOD))
  show:					$(DISPLAY_SHELF_SHOW$(if $(1),_MOD))
  list:
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/icon-v1.0.png
      link:				"#displays"
      name:				"Shelf #1"
      size:				$(DISPLAY_SHELF_SIZE$(if $(1),_MOD))
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/icon.gpl.png
      link:				"#displays"
      name:				"Shelf #2"
      size:				$(DISPLAY_SHELF_SIZE$(if $(1),_MOD))
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/icon.cc-by-nc-nd.png
      link:				"#displays"
      name:				"Shelf #3"
      size:				$(DISPLAY_SHELF_SIZE$(if $(1),_MOD))
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/icon.copyright.svg
      link:				"#displays"
      name:				"Shelf #4"
      size:				$(DISPLAY_SHELF_SIZE$(if $(1),_MOD))
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/icon.github.svg
      link:				"#displays"
      name:				"Shelf #5"
      size:				$(DISPLAY_SHELF_SIZE$(if $(1),_MOD))
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/icon.menu.svg
      link:				"#displays"
      name:				"Shelf #6"
      size:				$(DISPLAY_SHELF_SIZE$(if $(1),_MOD))
    - file:				$(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_IMAGES))/icon.search.svg
      link:				"#displays"
      name:				"Shelf #7"
      size:				$(DISPLAY_SHELF_SIZE$(if $(1),_MOD))
endef

########################################
### {{{3 $(PUBLISH) Example: Pages Directory
########################################

#WORK
#	also needs a different name...?
override PUBLISH_PAGE_PAGEDIR_NAME	:= Metainfo Page
override PUBLISH_PAGE_PAGEDIR_DESC	:= A longer page assembled from a collection of files and their metadata, with instructions

########################################
#### {{{4 $(PUBLISH) Example: Pages Directory (Header)
########################################

override define PUBLISH_PAGE_PAGEDIR_HEADER =
---
$(PUBLISH_METATITL): "$(PUBLISH_PAGE_PAGEDIR_NAME)"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_PAGEDIR_DESC)"
$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
$(PUBLISH_METAAUTH): "$(COMPOSER_COMPOSER)"
$(PUBLISH_METATAGS): "$(PUBLISH_TAGSMAIN)"
---
#WORK
#	metainfo page description text

$(PUBLISH_CMD_BEG) break $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Example: Pages Directory (Footer)
########################################

override define PUBLISH_PAGE_PAGEDIR_FOOTER =
endef

########################################
### {{{3 $(PUBLISH) Example: Page One
########################################

override PUBLISH_PAGE_PAGEONE_NAME	:= Metainfo File
override PUBLISH_PAGE_PAGEONE_DESC	:= A single file from the collection above, showing how to span metadata across contexts

########################################
#### {{{4 $(PUBLISH) Example: Page One (Template)
########################################

#> update: $(PUBLISH)-library-sort-yq

override define PUBLISH_PAGE_PAGEONE =
---
$(PUBLISH_METATITL): "Page #$(word 2,$(1)) in $(word 1,$(1))"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_PAGEONE_DESC)"
$(PUBLISH_METADATE): "$(word 1,$(1))$(PUBLISH_PAGES_DATE)"
$(PUBLISH_METAAUTH): [ "$(COMPOSER_COMPOSER)", "Author 1", "Author 2", "Author 3" ]
$(PUBLISH_METATAGS): [ "Tag $(word 2,$(1))", "Tag 1", "Tag 2", "Tag 3" ]
---
$(if $(and \
	$(filter $(word 1,$(1)),$(word 1,$(PUBLISH_PAGES_YEARS))) ,\
	$(filter $(word 2,$(1)),$(word 1,$(PUBLISH_PAGES_NUMS))) \
),#WORK metainfo file description text$(call NEWLINE)$(call NEWLINE))$(PUBLISH_CMD_BEG) metainfo $(MENU_SELF) box-begin 1 $(PUBLISH_CMD_END)

## Lorem Ipsum #$(word 2,$(1)) in $(word 1,$(1))

$(call $(HELPOUT)-$(DOITALL)-workflow)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
endef

########################################
### {{{3 $(PUBLISH) Example: Themes
########################################

override PUBLISH_PAGE_SHOWDIR_NAME	:= Themes & Overlays
override PUBLISH_PAGE_SHOWDIR_DESC	:= Gallery of included themes and overlays, for all [HTML]($(PUBLISH_OUT_README)\#html)-based formats

########################################
#### {{{4 $(PUBLISH) Example: Themes
########################################

override define PUBLISH_PAGE_SHOWDIR =
---
$(PUBLISH_METATITL): "$(PUBLISH_PAGE_SHOWDIR_NAME)"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_SHOWDIR_DESC)"
$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
$(PUBLISH_METAAUTH): "$(COMPOSER_COMPOSER)"
$(PUBLISH_METATAGS): "$(PUBLISH_TAGSMAIN)"
---
$(PUBLISH_CMD_BEG) box-begin 1 $(PUBLISH_PAGE_SHOWDIR_NAME) $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) $(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL) $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)

$(PUBLISH_CMD_BEG) $(PUBLISH_CMD_ROOT)/$(PUBLISH_EXAMPLE)$(COMPOSER_FILEEXT_SPECIAL) $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Example: Themes (Include)
########################################

#> update: FILE.*CSS_THEMES
#> update: Theme:.*Overlay:
override PUBLISH_PAGE_SHOWDIR_INCLUDE = $(strip \
	$(foreach FILE,$(call CSS_THEMES),\
		$(eval override FTYPE := $(word 1,$(subst ;, ,$(FILE)))) \
		$(eval override THEME := $(word 2,$(subst ;, ,$(FILE)))) \
		$(eval override SFILE := $(word 3,$(subst ;, ,$(FILE)))) \
		$(eval override OVRLY := $(word 4,$(subst ;, ,$(FILE)))) \
		$(eval override TITLE := $(word 5,$(subst ;, ,$(FILE)))) \
		$(eval override DEFLT := $(word 6,$(subst ;, ,$(FILE)))) \
		$(eval override FEXTN := $(if $(filter $(FTYPE),$(TYPE_PRES)),$(EXTN_PRES),$(EXTN_HTML))) \
		$(if $(filter-out $(TOKEN),$(TITLE)),\
			<N>**$(subst $(TOKEN), ,$(TITLE))** \
			$(if $(filter [$(COMPOSER_BASENAME)],$(TITLE)),\
				*(Templates)* \
			) \
			<N><N> \
		) \
		$(if $(filter-out $(TOKEN),$(OVRLY)),\
			\t* [Theme: $(FTYPE).$(THEME)$(COMMA) Overlay: $(OVRLY)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/$(FTYPE).$(THEME)+$(OVRLY).$(FEXTN)) \
			$(if $(filter-out $(TOKEN),$(DEFLT)),\
				**(default: `$(DEFLT)`)** \
			) \
			$(if $(filter $(FTYPE).$(THEME),$(PUBLISH).solar-light),\
				<N>\t\t\t\t* *(same as `$(PUBLISH).solar-dark`)* \
			) \
			$(if $(or \
				$(filter $(FTYPE).$(THEME),$(TYPE_HTML).$(CSS_ALT)) ,\
				$(filter $(FTYPE).$(THEME),$(TYPE_HTML).solar-$(CSS_ALT)) ,\
			),\
				<N>\t\t\t\t* *(automatic `prefers-color-scheme` color selection)* \
			) \
			<N> \
		) \
	) \
)

########################################
### {{{3 $(PUBLISH) Include: Library
########################################

override PUBLISH_PAGE_LIBRARY_NAME	:= Default Library Page
override PUBLISH_PAGE_INCLUDE_NAME	:= Default Digest Page
override PUBLISH_PAGE_SITEMAP_NAME	:= Default Sitemap Page
override PUBLISH_PAGE_LIBRARY_NAME_ALT	:= Configured Library Page
override PUBLISH_PAGE_INCLUDE_NAME_ALT	:= Configured Digest Page
override PUBLISH_PAGE_SITEMAP_NAME_ALT	:= Configured Sitemap Page

override PUBLISH_PAGE_LIBRARY_DESC	:= Starting page for the library, which is a digest of the most recently dated files
override PUBLISH_PAGE_INCLUDE_DESC	:= Demonstration of using the library digest include file
override PUBLISH_PAGE_SITEMAP_DESC	:= Complete site listing for all [COMPOSER_EXPORTS]($(PUBLISH_OUT_README)\#composer_exports) exported files
override PUBLISH_PAGE_LIBRARY_DESC_ALT	:= Same as above, for the version of the library specific to the `$(word 3,$(PUBLISH_DIRS))` directory
override PUBLISH_PAGE_INCLUDE_DESC_ALT	:= Same as above, for the version of the library specific to the `$(word 3,$(PUBLISH_DIRS))` directory
override PUBLISH_PAGE_SITEMAP_DESC_ALT	:= Same as above, for the version of the library specific to the `$(word 3,$(PUBLISH_DIRS))` directory

########################################
#### {{{4 $(PUBLISH) Include: Library (Template: Example)
########################################

override define PUBLISH_PAGE_LIBRARY_EXAMPLE =
$(PUBLISH_CMD_BEG) box-begin $(SPECIAL_VAL) #WORK $(PUBLISH_CMD_END)

#WORK

: `$(PUBLISH_LIBRARY$(1))/$(notdir $($(PUBLISH)-library-digest-src))`
: `$(PUBLISH_LIBRARY$(1))/$(notdir $($(PUBLISH)-library-sitemap-src))`

  * $(PUBLISH_PAGE_LIBRARY_NAME): [$(PUBLISH_LIBRARY$(1))/$(call PUBLISH_LIBRARY_ITEM,digest)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY$(1))/$(call PUBLISH_LIBRARY_ITEM,digest))
  * $(PUBLISH_PAGE_INCLUDE_NAME): [$(PUBLISH_INCLUDE$(1)).$(EXTN_HTML)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_INCLUDE$(1)).$(EXTN_HTML))
  * $(PUBLISH_PAGE_SITEMAP_NAME): [$(PUBLISH_SITEMAP$(1)).$(EXTN_HTML)]($(PUBLISH_CMD_ROOT)/$(PUBLISH_SITEMAP$(1)).$(EXTN_HTML))

$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)
$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Include: Library (Template: Include)
########################################

override define PUBLISH_PAGE_INCLUDE_EXAMPLE =
---
$(PUBLISH_METATITL): "$(PUBLISH_PAGE_INCLUDE_NAME$(1))"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_INCLUDE_DESC$(1))"
$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
$(PUBLISH_METAAUTH): "$(COMPOSER_COMPOSER)"
$(PUBLISH_METATAGS): "$(PUBLISH_TAGSMAIN)"
---
$(PUBLISH_CMD_BEG) $(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY$(1))/$(notdir $($(PUBLISH)-library-digest-src)) $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Include: Library (Template: Sitemap)
########################################

override define PUBLISH_PAGE_SITEMAP_EXAMPLE =
---
$(PUBLISH_METATITL): "$(PUBLISH_PAGE_SITEMAP_NAME$(1))"
$(PUBLISH_METADESC): "$(PUBLISH_PAGE_SITEMAP_DESC$(1))"
$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
$(PUBLISH_METAAUTH): "$(COMPOSER_COMPOSER)"
$(PUBLISH_METATAGS): "$(PUBLISH_TAGSMAIN)"
---
$(PUBLISH_CMD_BEG) $(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY$(1))/$(notdir $($(PUBLISH)-library-sitemap-src)) $(PUBLISH_CMD_END)
endef

########################################
#### {{{4 $(PUBLISH) Include: Library (Example)
########################################

override define PUBLISH_PAGE_LIBRARY =
$(call PUBLISH_PAGE_LIBRARY_EXAMPLE)
endef

########################################
#### {{{4 $(PUBLISH) Include: Library (Example Alternate)
########################################

override define PUBLISH_PAGE_LIBRARY_ALT =
$(call PUBLISH_PAGE_LIBRARY_EXAMPLE,_ALT)
endef

########################################
#### {{{4 $(PUBLISH) Include: Library (Include)
########################################

override define PUBLISH_PAGE_INCLUDE =
$(call PUBLISH_PAGE_INCLUDE_EXAMPLE)
endef

########################################
#### {{{4 $(PUBLISH) Include: Library (Include Alternate)
########################################

override define PUBLISH_PAGE_INCLUDE_ALT =
$(call PUBLISH_PAGE_INCLUDE_EXAMPLE,_ALT)
endef

########################################
#### {{{4 $(PUBLISH) Include: Library (Sitemap)
########################################

override define PUBLISH_PAGE_SITEMAP =
$(call PUBLISH_PAGE_SITEMAP_EXAMPLE)
endef

########################################
#### {{{4 $(PUBLISH) Include: Library (Sitemap Alternate)
########################################

override define PUBLISH_PAGE_SITEMAP_ALT =
$(call PUBLISH_PAGE_SITEMAP_EXAMPLE,_ALT)
endef

########################################
## {{{2 $(EXAMPLE)
########################################

#> $(EXAMPLE) > $(EXAMPLE)-$(@) > $(EXAMPLE)-*

########################################
### {{{3 $(EXAMPLE)-$(@)
########################################

#> update: .PHONY: $(EXAMPLE)
#> update: COMPOSER_DOCOLOR.*COMPOSER_NOCOLOR
#> update: TITLE_LN := ENDOLINE LINERULE

.PHONY: $(EXAMPLE)-$(INSTALL)
.PHONY: $(EXAMPLE)
.PHONY: $(EXAMPLE)$(.)yml
.PHONY: $(EXAMPLE)$(.)md
$(EXAMPLE)-$(INSTALL) \
$(EXAMPLE) \
$(EXAMPLE)$(.)yml \
$(EXAMPLE)$(.)md \
:
	@$(call $(EXAMPLE),$(patsubst $(EXAMPLE)%,%,$(@)))

override $(EXAMPLE) = { \
	$(if $(COMPOSER_DOCOLOR),$(eval $(call COMPOSER_NOCOLOR))) \
	$(if $(filter $(EXAMPLE)$(1),$(EXAMPLE)$(.)md),,\
		$(call TITLE_LN ,$(DEPTH_MAX),$(_H)$(call COMPOSER_TIMESTAMP)); \
	) \
	$(call $(.)$(EXAMPLE)$(1)) | $(SED) "s|$(SED_ESCAPE_COLOR)||g"; \
	$(if $(COMPOSER_DOCOLOR),$(eval $(call COMPOSER_COLOR))) \
}

########################################
### {{{3 $(EXAMPLE)-$(INSTALL)
########################################

override $(.)$(EXAMPLE)-$(INSTALL) = { \
	$(call $(EXAMPLE)-var-static,,COMPOSER_MY_PATH); \
	$(call $(EXAMPLE)-var-static,,COMPOSER_TEACHER); \
	$(call $(EXAMPLE)-var-static,,COMPOSER_TEACHER,1); \
}

########################################
### {{{3 $(EXAMPLE)
########################################

#> update: COMPOSER_OPTIONS

override $(.)$(EXAMPLE) = { \
	$(call $(EXAMPLE)-print,,$(_S)########################################); \
	$(call $(EXAMPLE)-print,1,$(_H)$(MARKER) Global); \
	$(foreach FILE,$(COMPOSER_OPTIONS_GLOBAL),\
		$(call $(EXAMPLE)-var,1,$(FILE)); \
	) \
	$(ENDOLINE); \
	$(call $(EXAMPLE)-print,,$(_S)########################################); \
	$(call $(EXAMPLE)-print,1,$(_H)$(MARKER) Local); \
	$(call $(EXAMPLE)-print,,$(_N)ifneq$(_D) ($(_E)\$$(COMPOSER_CURDIR)$(_D),)); \
	$(foreach FILE,$(COMPOSER_OPTIONS_LOCAL),\
		$(call $(EXAMPLE)-var,1,$(FILE)); \
	) \
	$(call $(EXAMPLE)-print,,$(_N)endif$(_D)); \
}

########################################
### {{{3 $(EXAMPLE)$(.)yml
########################################

#> update: TITLE_LN := ENDOLINE LINERULE

#>	@$(ECHO) '$(strip $(call COMPOSER_YML_DATA_SKEL))'
override $(.)$(EXAMPLE)$(.)yml = { \
	$(ECHO) '$(call YQ_EVAL_DATA_FORMAT,$(COMPOSER_YML_DATA))' \
		| $(YQ_WRITE_OUT) $(YQ_WRITE_OUT_COLOR) \
		| $(SED) "$(COMPOSER_YML_DATA_SKEL_COMMENT),$$ s|^|$(shell $(ECHO) "$(COMMENTED)")|g"; \
}

########################################
### {{{3 $(EXAMPLE)$(.)md
########################################

########################################
#### {{{4 $(EXAMPLE)$(.)md
########################################

override $(.)$(EXAMPLE)$(.)md = { \
	$(call $(EXAMPLE)-print,,$(_S)---); \
	$(foreach FILE,$(COMPOSER_YML_DATA_METALIST),\
		$(if $(filter $(FILE),$(PUBLISH_METATITL)),\
			$(call $(EXAMPLE)-print,,$(_C)$(FILE)$(_D): $(_N)\"$(_M)$(strip $(if $(1),\
					$(subst ",\\\",$(1)) ,\
					$(COMPOSER_HEADLINE) \
				))$(_N)\"); \
		,$(if $(filter $(FILE),$(PUBLISH_METADESC)),\
			$(call $(EXAMPLE)-print,,$(_C)$(FILE)$(_D): $(_N)\"$(_M)$(strip $(if $(1),\
					$(subst ",\\\",$(1)) ,\
					$(COMPOSER_METADESC) \
				))$(_N)\"); \
		,$(if $(filter $(FILE),$(PUBLISH_METADATE)),\
			$(call $(EXAMPLE)-print,,$(_C)$(FILE)$(_D): $(_M)$$( \
					$(ECHO) "format: $(call DATESTAMP,$(DATENOW))" \
					| $(YQ_WRITE) ".format |= format_datetime(\"$(PUBLISH_DATES_FORMAT_DEFAULT)\") | .format" \
				)); \
		,\
			$(call $(EXAMPLE)-print,,$(_C)$(FILE)$(_D):); \
			if [ "$(FILE)" = "$(PUBLISH_METAAUTH)" ]; then \
				FILE="$$($(GIT) config --get user.name || $(TRUE))"; \
				if [ -n "$${FILE}" ]; then	$(call $(EXAMPLE)-print,,  - $(_M)$${FILE}); \
					else			$(call $(EXAMPLE)-print,,  - $(_M)$${USER}); \
				fi; \
			else					$(call $(EXAMPLE)-print,,  - $(_M)$(COMPOSER_BASENAME)); \
			fi; \
		))) \
	) \
	$(call $(EXAMPLE)-print,,$(_S)---); \
	$(call $(EXAMPLE)-print,,$(COMPOSER_TAGLINE)); \
}

########################################
#### {{{4 $(EXAMPLE)$(.)md-$(TOAFILE)
########################################

.PHONY: $(EXAMPLE)$(.)md-$(TOAFILE)
$(EXAMPLE)$(.)md-$(TOAFILE): $(.)set_title-$(EXAMPLE)$(.)md
$(EXAMPLE)$(.)md-$(TOAFILE):
	@$(call $(HEADERS))
	@$(ECHO) "$(_H)$(MARKER)$(_D) $(_C)$(EXAMPLE)$(.)md$(_D) $(DIVIDE) $(_C)$(PUBLISH_METATITL)$(_D) $(_H)$(MARKER)$(_D) "
	@\
		read MD_TITL; \
		MD_FILE="$(CURDIR)/$(call DATEMARK,$(DATENOW))-$$($(call $(HELPOUT)-$(TARGETS)-format,$${MD_TITL}))$(COMPOSER_FILEEXT)"; \
		$(call $(.)$(EXAMPLE)$(.)md,$${MD_TITL}) \
			| $(SED) "s|$(SED_ESCAPE_COLOR)||g" \
			>$${MD_FILE}; \
		$(EDITOR) $${MD_FILE}; \
		$(LS) $${MD_FILE}

########################################
### {{{3 $(EXAMPLE)-%
########################################

override $(EXAMPLE)-print = \
	$(PRINT) "$(if $(1),$(COMMENTED))$(2)"

override $(EXAMPLE)-var-static = \
	$(if $(3),\
		$(call $(EXAMPLE)-print,$(1),$(_N)include$(_D) $(_E)\$$($(2))$(_D)) ,\
		$(call $(EXAMPLE)-print,$(1),$(_N)override$(_D) $(_C)$(2)$(_D) :=$(if $($(2)), $(_M)$($(2)))) \
	)

#> update: COMPOSER_CONV.*COMPOSER_TINYNAME
override $(EXAMPLE)-var = \
	$(call $(EXAMPLE)-print,$(1),$(_N)override$(_D) $(_C)$(2)$(_D) :=$(if \
		$(call $(HEADERS)-options-val,$(2)), $(_M)$(call COMPOSER_CONV,\$$(COMPOSER_ROOT),$(call COMPOSER_CONV,\$$(COMPOSER_DIR),$(call $(HEADERS)-options-val,$(2)),,1,1),1,1,1)))

################################################################################
# {{{1 Embedded Files
################################################################################

########################################
## {{{2 Images
########################################

override DIST_LOGO_VER			:= v1.0
override DIST_ICON_VER			:= v1.0
override DIST_SHOT_VER			:= v1.0 v3.0 v4.0

override DIST_LOGO_v1.0			:= iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAAsTAAALEwEAmpwYAAAAc0lEQVQ4y8VTQQ7AIAgrZA/z6fwMD8vcQCDspBcN0GIrAqcXNes0w1OQpBAsLjrujVdSwm4WPF7gE+MvW0gitqM/87pyRWLl0S4hJ6nMJwDEm3l9EgDAVRrWeFb+CVZfywU4lyRWt6bgxiB1JrEc5eOfEROp5CKUZInHTAAAAABJRU5ErkJggg==
override DIST_ICON_v1.0			:= $(DIST_LOGO_v1.0)
override DIST_SHOT_v1.0			:= iVBORw0KGgoAAAANSUhEUgAAAeQAAADjCAIAAADbvvCiAAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAA7EAAAOxAGVKw4bAAAAB3RJTUUH3gUQBTsYVQy6lQAAAB1pVFh0Q29tbWVudAAAAAAAQ3JlYXRlZCB3aXRoIEdJTVBkLmUHAAAVJ0lEQVR42u2d3basqA5G6Rr1RrVett9pnXc6F7Xb4eYnhBAQdM6L3dUuxYAQY5SPfz4hhBD+FwAAYEW+XvpFQwAArM/bvcTf39/vj5+fn559YBq/v79cCIANAuxPoxc27KbfKBR7Zn33t52/3r0W27U5QJOXfm00in5OuJ9r3FB3KXm0JyKyBlic4c5a/4h9bWQ0zltt6gfJjQAsxfvsKH9+fs5DtJRZ1uzT6qq+5TQ5iO/Oh+XnQs7njSxMj8oeUton6HLx0ZbWklObDfWKLpOv51XafO5R58bR1115BXk4gKdkQ87uoORx0r9mf5tz1nJknSaso9/VMg/7sztHv6N9SnvK57KVrGlVTb00NtuecjQ2l/5trbv+CgLc20u/m0ZsGqA5jpZqZJTuoAmmUguPo4TDJ2RF0six0wxNvdwTIL4NdQ6ZhfbxqinAfmkQecSen0Ojkbz+aMHCvcLPNIeDRwYImheM0VA/Yh93j+DrU0rJnJ6Ib/RXgxqb9QYcNjc5u9L+muSPpnDZpCgs2PquAzAwso5C5vM7otQLfB9Uq6/dovSivJvsWbJvqITn6Mj4asny2atZC8G/CCWnFmZtttXLKyaNaqG0OTUg/d9qOcqaAtwf/aSY1uipdZ+V46ael3X3sHm1JyeAp3npfxByavU1G8V3S9nMh9sAZmcdcNYAAFs4a1T3AAA2AGcNALCVs3afZsYWtly4BYDIGgAAZvPnBeO/tZkvbGHLRlsY2HAnPsd/PjxEs4U0CMDCzvpDZM0WImsAImu2sIXIGsAnsuYFIwDABjCDEQBggzQIkTUAwAbgrAEAcNYAAODBe2vr7yFLj7g+ADg768itROs0Rl+8HvtEW7LlpPsoEZae2cX3pY0AABAjfGdd8tSh5dPX7A/lb/3No+lPi8fXAACplzbmrOcErWb/xaIkAHAz3mlcvIinG2dMmiPOpmWOdYGDLpmjLDla+hYAoCHADo1pkFL64vdEupuQ+rAtoZvdobpWb2pzdkv6r+ao6pZsa5AGAQBVGqTkmMwZEtt7wugoQ+zZFIn7xrbfkDmKmtOb0PEnImsA0PNKfWW/E0mF0MYdtRQ/Pz/pJzEH9DYA6HXWhgB2gr9uLaEUVpfKaf3y5IvwsaBQd7IcANDDW5++OPugY+fqhI5zaiV67SanLLxeMEbl6Gsh52Q05WjaBwBAxfGCcUE0LxjT15KdEfSgEvprAQCP9tIrO+uNbhsAAEOdNXrWAACrO+uAkNP8kgEADDQ46+xCpU1CTiN837lA89vIdEoh4koAsFyArZzBmLrsy9cw1UwCVBrQcywAwGgv3bX4wBFKG0Ja/CAAgB7/6eZ6Tz3oRKn+RrRlWjUBAJwD7GBKg6RbUkkms0iTITzPyiRlzyuobxP+A8CCXtpfIjU9NlvaoK8s+HgDAG7JECEnAAAY4qznMz/DQE4DAPalQcjJxUuev1+esyRNdmWW6LxLLZEDAJBy2XRzF8/IDEYAuD2fa501AADonfWLhgAAWB+EnHY9OwDgrCu+KYjySZELmyzkFG0vnT2SoEqPEgSqwt8vY/nIBABm0DSDsTQ/MDtd8FohJ+HswvRFgxwVzhoAJnjprpx1dmFDZRB9lY+TbZ55pwEA0HNDIScXIrVuAIBreUe+qeqh0gkmqY+LIut0yzhXqDm7V8kAALOdtV7IKXoFJ2Q/zgmHUjkTIuL0RMqIPjoQHw0AF9Ir5PTzH6tlMPayGQBA5azdsxCOe47w1wAAe9Eg5HROldhy1uEKIafS5+FN9dKUAwAwDoScdj07ADwEhJwAALZx1gg5AQBsAEJO2AwA93LW2SxzdRLKjYWcWn008k8AYEcv5FT6U1YRSfg9IkotnXGCkFO/qQAAVS89MGeNkBMAgBcIORXvNK0fF/7+/mYD82M7AICZZiEnjY+rRtZ3FXKKmrGUGQcAMDprvZCTxl9HCQd5t9ERMUJOAHADeoWcls1gyDsg5AQAWzpr9yyE454j/PX8+gIA9NAg5BQUkkzKnPU9hJyytYh+480BwAWEnGbXghmMANAEQk4AANs4a4ScAAA2ACEneAr0Ftg+wP60dPdoPp5my4Th1/Sn9b2J+7G856QpYHsvbRNy0ggeTZu2jrNexFlv0eY4a9jUWRtz1umDpLxl8giZ81EgNlf7AAB44T/dvBTLrOOMlBrc55nr2Y+1NTokacnHx9el1kjP3lSOLEiSLed8oNLCVFQgPaR6Llv72Foe4C7ZEKuetTJnPUfPujUhICdzSkqEnVsi7WzZqpK3TcuR01A9Fv7+TWhXMO9vH9sVzJZDGgQ29dK9kXUaK2WFnKZFNzbjvZIAR0goxLZpm2hs9ipH02heClalW6mcH2vqM9G82aPls9cC4A5pEC+J1IeTPu+7NKZSanXa5VP2Fr23Hdfy9Ge4DS+z+whiSrQpNTE6rHax6sgDyLnmUJAEEWzQe5OqwWuqkWhMsn3NEvXDo/rytQDYOLIOCiGnVKRJsyVc/YKxKjVVEp+SswHm1jCkaM4P9Up//X38T9f5zVpoCMnTQ5TtfD7QJvs1uuUBFqVpUszQ2MpWrGYCjvtyt7BgbO7VWwAW9dJznDXOAgCgx1mjugcAsLqzDvcTciJTCQC3pMFZe83i8yX7GpCsBQDcMMBWzmA8/7VnFt+IyFq5HQBgUy/ttvjA4tJOAABb80qj4GnSpvhrAIA2Z32eEdOTWf5ORjh/zZpucTkRAMCj8JdIXU3aCQCAyBoAACY6637WlHYCALgHDTMYHb+z9vryWpDZ4/kAAO7Bp9VZ++LiT5nBCAA4awAAWMVZv2gIAID1QcgJAGCTAFupZ21e0zpaG3uEs1ZuBwDY1Eu/Ut/a5ByPhZqEo35O0O4AAAa6ctbZZfGUuh8EvwAAzc5aKeTUtGBr1VPjrwEA2pz10OnmCDkBAHTSLOQUBdfZ6Di7eou8DwAADIyseXMIADDPWTfh4ppJWAMA6HlHLnhEjJxmq12EswEAngNCTgAAS4OQEwDANs4aIScAgA1AyAkA4HbOOnKFpTeHpY0jHGj2m24+NQGAu3Go7lWngGcV9YS/yr99I2vldgCATb301Jz1OQrGnwIA6GkTcvKNiPHXAABtzto83fwQaSod9dUSQcgJAKCHZiGn1Bfr9zmXjKcGAJgXWQMAwDxnPQ4+2AAA6KdByOmsZN2UJylNXUHICQBACUJOAABLg5ATAMA2zhohJwCADcBZAwDgrAEAwNdZl7SZ2MKWHbcAEFkDAMBs/nwN8m+iQ/3LFrZsu4WBDXfic/znw0M0W0iDACzsrD9E1mwhsgYgsmYLW4isAXwia14wAgBsANPNAQA2SIMQWQMAbADOGgAAZw0AADhrAACcdRs7fjUl2Bwtx76m8amF65s9p//s2wh8fUj73DOyHnfl1p9YkVr4XXwnnSQyrZ1vMJCurUK211VNyu5wS6dma5/b9DHSIOEhffrG5+VqPvlaPKem79TZl9Yz/AZu343pPul9w31dxNSe4193mzVnF0r2renMktN6ado5u4OmfbzComz7VPtG1Of7e5S744hO1DQKzNeipxaac5X62Hdjkz3y0I4u9Aj/I9usHE1avhMZ05m7qZXnhFHPnOBSKuqgtCUtR046K20uPaHIv1tL7qmp0qpzIeaS03pp2rlkz1V9I1sLzdmjnWded3OfrKZBJl8Lzbmy+5Q0A/TtIzfOiFEp29w6mkr2fL30uym30nlrKh2ebs9uOW5Hmvi3yWZbfJfNGrceoqyppuRowXi54sJfvVrM0D62Fsv+1eXsco/6/tD0zNZayFe5OgoM19SxFhrDhMvUn9uNBsK4UWnoLT0X662p8CIp/POThaPNjjX1egpOa7pUYs7cYhfWYqjN1Z45cxQsWPLM65XaP25UTvaZrzT2jkxxPGtPUedkUPVRyCuGWr+mky10aeeht/+mbydKfV7/uF29XoNq19k3vodnH9In1GJcV5HvNONGpe1Erfa8S/efc9hfKlQWF44eEjtvcdlyouR9p83nPx0pJ30txtU0W3JkoWPJ8jOyssVaz94Z8uivjrxzqaYTrnu2DTX9sPRCT+4b6dvIQa9J9SVHSTxNHyttOQoZ6n80NldHUwPpC0aAJ/DkPq957QbrUH/BCAC3ZFwcDeNAzxoAYPXIOjCDEQBgC9qcdZOQSutrXJfcmaacdCbCUpQ+8jcYPHNlwplNOq4frtwHVrhei691OXnsTO6Hbc56nJCK77eQcpP9/MdVfc5lbshqCB+fTjsXrHm97jp2JgtLvRg564wTKjsiqtquta+1efHm2jdq6Uc13VwvpBKsMknVs0efUpolWryaUmOPIGojSPMEk7CUUNkmQR9lOytbvlXwKD171mbhobWnjwWFWI9G8iyYBLNKrbHU9Yp61HPGjpc/zNZd0z4hnL6z1ggnhXahmZKMiyxh0yMR1T99yCwsla2p3sIm2SbDY9cIKa6qJUIL9EgyaebvVROOyrqXJHs6t1Trtdr10vexW46daf4w3eev76zNwiUGt6gsTdOOXlIv1ejbbPM4wZpO8akmEQOXWe9pj1K2qlIgJZVJmP+8JYwdTd8QdC1WuF62lrzH2HH0h+a+966W0p9Bc1FPPz8Rd8obueQEU3smy0gNeiWraedOm3fMI9tadYQU1w2u16Zjx7c1DDeMlyats5R4UGfJEzzFZBmpmVenR8hphBSO8PjZ9Kbe8JmprL4m1FSwwZZwX+F63X7seLXGIaFlECKWZjAaXpuE8gIcoTHlX1r7o/P1gi0no3T90fsoWc4tq6QTdQXfdT2U9ujbOfvmLQpAzGt/GNpQDn/MrwHPbTKi5NLV2eJ6PWTsOPpDze05qtfXS/9JXQMMCpGWCsr6jbmr7NH86/XwcdHU1F8vjTYIjO2XN0tP3zjhfsvrtbK/1jf1p5oGAQCAy0HICQBgG15yuP5YuRyvuq8mfCPY8zTBI/2UmYc/sF8ooTPz1C6n08xUGuKsn5y9mizRAk/2hs+sZvWzwpn+59B3W3kNnZdXuz9BLufGdy8Ej9aJCZ4cDy1l1WoWvs/9/plyOWGkRIuL8E2wfuNZ6out9qwveBSdvakceSKc8strjSRT9LsqS2QWPPLqP16yTaEgEZWue9s5TrOTPKpiWJrxrhFgyraYlwcI4W8hp7TCD5HLqf7W7DlT+Mbr7He6gqXkYKkcjfSPzUKbLJpv+9iu4Ijea06DaNrHIAQml1O10D03omnDeMHcx8rljJNosbWJpv2zoki2WtxD8EhzB7KVo2m0kvrSiByjTfBoUP8xyza5tI9ZCCwtR9MTlLuN8wB7r27uJZdzuUSLY933yuQOEjxSSvwMGn7CiVrlHsfdL3fsP9PWk1qTrheM95DLuUSixSUDeLbZVovbCx5VDb5wdbfO+73t00Pf/jO/XtV9qr2upz9f21veGr+QvgfQv4Q8V6+0RfMsqSmnVLJ+uAo1Feo1+o49ru73uIJZS85vHZVhb7pzyUJDSJ4eomzn84HK9jFcQcf+I+e7SuOruo/SQmU2o7UNIzOuic1bhZyQy1E+c2ydX0LwaHee2f53rXX8gtEx3fPMr0eHxibz64K/4wrCUiDkBACwemQdEHICANiCVZx19Eo6+129Zk104Wt8eW311BhbLcZ9SD9I18bFwqGiSJfLCQUPbf6035a6q+2Tm0tGSk+vgFbera1vyIXZjipN3U5Lzr6orU4JHVGLcV/2aOoFI/rhuL7h/tXwIiMFbh5Z94wQ2UWuJlLqNTIBGCkPddaax6KQzLU3HCX4oBGeyPxdZEnzIfrrJfXKtmr2cbjVwpLMgtwa8rN2Tx8L3nJCsoXKK+jSNwbVdOZI0fQWcE6DaDSlstfSdpR+dIXuNYk1JVfTDqW62+ZHlLxb6WG5pFsW6YplH4cNFmbnYpSyMaWeI8+lkqc1tiZ8NG2YnZNiEwnx6hteqa1rR0pUU+VEf7A76zWf92W5HH1vMOjsTItuNDIu8m1ygqkXiiJ5teFqmShHC68dKXBBGmRZfy3vcIlU3qM44seqHCCRFCMFrnTWss5sSTbFa5W/aS7g3qtNzmmiXfz1tUJFg2xYcKTAkDSIIOwS/SnKnJbEeuSj+nuJoBWnX28i/L3QSVW+Mi05e4u65Os6pbiS4SF9QVGkziZyly4y9I2h4gSTR0q2t4A/rUJOd73H0sMAGCkre2mmm3dFoACMFJgDQk4AAKtH1oHIGgBgCzLO2mvWaes66DMxzLCqzsdTblm2TbyuMgCMCrA/Lc665+OkRXyWQUGtNDG6dcv9/B3OGmCOl36lY68690E5htd/EbGIhXztBABV6gvmhkRzIJph3PS1ZrbkkvZFv0tttbBHK7Jn0rNNQyd7daJWjcQwU9s0yhLCFgC4IA0iSJWXfgsKavJvOSOhSSCk4uilLVFqokd2XZOPNifrR6Rl0n/7kzl3WhoYYBcv/e5MXJRkzvu9kmaynCaSjSZbyjGsrFGpVJhLp65pGtacOPJN5pwfRIijAfZIgwxCKaK4WspbeROa7KlHkOp2Mg8C4HJevs6iVRdYs/GSD0UW9NQuK0aWhLfS0rKvPQmxAVaMrEuvlQxK9qUH7ZLY01CZG8FCvahN9qiS8I1QeJOnFmSAlEJOJeEtoRx5CwBMokfICSbnYS4vAQCu8tJMN98GEscATwYhJwCA1SPrMOJrkKb8L9HifLaYXAoAGZ/9UQ9y8279q3ytnG/dLhfstegabQ4wzUu/njmuVliF78IWI7IG2I7hzlr/0D3Tp4/zVpv6QXIjAIvzPjvKaCp2KbOs2afVedmWmtWIGaUTwTVyVK1fXkfN2FSyQdYqLVme8u4V6c8XjSpJcXFrgYdmQ0pyP5EnDQqRJnPOWo6s5dl0ss3y/lmxp6pVXiVr2rAkNdVqs+2Z5nLRKIP+OMD9vPS7aQxnZ1RfmEDwmg89ISviLofiJdzROh/Vt3E0olFIlAAEwVmXch3R2L52/FTzM4fB6+RkR5uxV/iJaBSAklfr4C/pQlw7Gbopo6KM+AzrNLo/FugNOGxuTfqXFEv6rxGiUQCjIusoZE7llqL4WiOBFCUc5d1kX1OVUhIkos7Fas5VzVoI/kXWy9YIMNlkrbxi0qVEowDgD+5CTpqYtLoIy7XsuBKKr82IRgGs5qXRBgnVJ3RsthlDaAzg5awDzhoAYAtnjUQqAMAG4KwBAHDWAACAswYAeAj/B20celP5v/1/AAAAAElFTkSuQmCC
override DIST_SHOT_v3.0			:= iVBORw0KGgoAAAANSUhEUgAAAeMAAADICAIAAABUCR4uAAABhGlDQ1BJQ0MgcHJvZmlsZQAAKJF9kT1Iw0AcxV9ba6VUOthBxCFDdWpBVMRRq1CECqFWaNXB5NIvaGJIUlwcBdeCgx+LVQcXZ10dXAVB8APE0clJ0UVK/F9SaBHjwXE/3t173L0D/M0aU82eMUDVLCObTgn5wooQekUQYfQiioTETH1WFDPwHF/38PH1LsmzvM/9OfqVoskAn0A8w3TDIl4nntq0dM77xDFWkRTic+KEQRckfuS67PIb57LDfp4ZM3LZOeIYsVDuYrmLWcVQiSeJ44qqUb4/77LCeYuzWquz9j35CyNFbXmJ6zSHkcYCFiFCgIw6qqjBQpJWjRQTWdpPefiHHL9ILplcVTByzGMDKiTHD/4Hv7s1SxPjblIkBQRfbPtjBAjtAq2GbX8f23brBAg8A1dax7/RBKY/SW90tPgREN0GLq47mrwHXO4Ag0+6ZEiOFKDpL5WA9zP6pgIwcAuEV93e2vs4fQBy1FXmBjg4BEbLlL3m8e6+7t7+PdPu7wc213KP0n9sFQAAAAlwSFlzAAAYJQAAGMMBG9cmzQAAAAd0SU1FB+YFCgYdDrfNAIIAAAAZdEVYdENvbW1lbnQAQ3JlYXRlZCB3aXRoIEdJTVBXgQ4XAAAQfklEQVR42u2dW5LjKBBF6YreUddyWB7LqdnTfHhaI/NMXlYC50RHhytLQgiVr9MpuDJ/jPljAABAL18MAQDAQkrtbv8TIUKECBEtEXJqAADt/HoVqf95k3NjjDVEiBAhQkRFxJjbHUW+axAhQoSIxgg5NREiRIiQUxMhQoQIkb4IdxQBANTDyhcAAOWQUwMAoNQAAIBSAwCg1AAAsIpSO0EktaMTb/wIXg9d7BwbzsK9/6saWx2jAgAqyM6nHiHWTv1bv22m40DZc0oHB6UGWFOpG8Ra/9vdJXJh78UkzRN/Bvz8/BQjyDTAlnzF8rrsm1Sy+rGh2uASpQaX3ksS8QRXzuukbF9ufr22vdfpJcp3aQ4jU1W7OMzaLiDA2Tl1bWbtxNUGV1l/EEZcaw9T2lOl1G17PZ1TO8Hl0nMBAbbnd+IdZwvvY1uKfIArl7e3o7vYZt4LefvRH6tO1g4bou/v72JklExb2ZAov4AA+yn19W1/EZm+v3edjnezeAhB5wUEUEvlfOpOmW6b4mZLrdmOGYTCvea1ZqXfZNqqH64yku+F/gsIsCWXP/VMmXaxUkAqp8qkpcV28i3Le+hiVQsny/q8I0r6XCPTV8UjjJhpA6b/AgJsjlIvvb0Tqqaz+0xOzQUEQKl5o58CFxDgAKUGAIC/4NAEAIBSAwDAOKXm+ZJEiBAhojFCTg0AoJ1rPnXRdYkIESJEiDwSKTg0ESFChAiR5yPk1ESIECFCTk2ECBEiRPoi3FEEAFAPaxQBAJRDTg0AgFIDAABKDQCwN78ZAoVInhIAXAtAqSM44+zf52/IX7v3uYHRyGtj70f7/qyP6F6ZHoY73jsWPXSm5c8zVhf0PzklfFJMqs/yc7kep9u8wXUh5j0GHkBEdj61SWnl9fr1wvsx+quU5ubbL+7V03L+iBryuIE6qJzUhNLmc3Gx7Zufd4NSw7N8Vb6dfF1+ZaBhphxNb7Vhz3hE3yoJtShfaLnK8dcAK1Y/3Pv/NiVt0ZqGpAoBelJXk33CrHkvRLiY0jU/u7ZYcLDvW5r0o4Zd6THCDbUO4WONAZ5Sapt9qHRd3p0qMacqxVUZfWcufP+YOeHjJFX5zdSFwz+F4l7Cll324e/FpNiJX7uYNNtSql7VKwC9OXWobmFyfeXdmSJDm0SOEtbo/c/T6h5jT/ueLId5bnjQvCDaRJ6bOS+XSMybv3MAbJVTh2lyVKxhe8JkecjlT5U43JwCNH+yoJOvae9b61QmKG7ZtMlVRpygaCs/tMs26LIVBlef8hc7nCpluGmjDaAhpzZBTXKKOKYS7WtWSSpJr2on3Cs6TWWhrN8lEsx8xKTVzSYi0dTS1rdjB92ds+83OaMlDltzRzEzYpY7iqCV60kCK+aYGlesDCG6Ls5lJz80ZKkN9YcDYY0iqADXU6AOAKAcHJqgXH8AgGfBoYlv3MA1hb2UWuJ2lHFoyqx8KbomSW4nSvpjZG5QxbOQ+Ez1cKZD0x5EzwWnJ+iix6HpM5HU0YX9TJlJ1R4r005tD+X510Dt0K9u2+A+eGXhEBrr1MWstlmqPjmFY96xVE1EIaEG2Kb6IV1NLhEpiYvTJ+WYBZNhuqfWoWm5PodH5xMI5in1MIemTDnCZi36vG1G+TrNVL23/uhcU7O6Q5POPgd/wBVPQgBQkVOHOiWRrfC+X9TXqS07npTgZ5ynlGTxizo0Gd19pp4De+bUlDJOYJJD06J9tog1DKXxjuLYFLWqtbYEOfXcxafOoi1Broqs69DkFPdZ3hPL8k6YkFObokNTWIdtq8wK2xFOoI7KZSbvlhwr3OY+oUW+13CZPsGhqeia9Hifo+NsyaxhJjg0aeRwh6b+I87uc0P7rFGELnBogtqqC30GQKkBAOANHJo0cs43ZWoCAOOVusGPSeLQ1HbzcG8OcWjCtwhAxGyHpugL4Wty6oFKfdT5AmzGeIcm0AYTxQBWZ8pqctCs2n8/a+MRhQ5NADB+NXnb6o8Vnxe+XEK9hNsRAIR8JXLqdlL+SjP2gua6xwy3IxfIukuk5FxmgDaltsH/XWLdZs3B7cR1sYHThb39A4AhSt1Y4kCsP5kgV0X0OzQBgJDpDk0ZbyP8S2tl+gSHJgCIwGpyhfz8pSennpfLzz5TAECpQZFSA4CEL4YA8lC7AECpYWJNQN7OkGNx4QBmIa9+1Lp2XLcN7/+uX3k/Zva6/6oYMQIXkehe2pRaUpRwpYiwteIGr/HKRxBrgM8odbVDkwmMmfKeTZJtUr5OVXtF+yPU8VWU2ojvKPYr9UuaixGUGkBF9SPUwXC6nverPOG8PUk3MjMCU/2paue0Sssoh9Xv72/EGmCqUotWk78UsChwDROlhS0fi0sXN8Yfy8WLGwDwFFMcmjzBVeW+NPUJ4jO7/b9kz+60tf9LtuWjE0CTUktdT1MqnMmOhYIo3Mxb7hj9rfBAC2Xxn0xwyaYBdsupwwduzS5l5GvQ0f6sjouZPs+T6XtODQAamDWfWnhP7/N6urSCz+h66jZgg0wPvDkJANGc2oyyPM2LozW2zdepzR+q7ejasO+PYrmrdpVDk+hY9j+Nvl5cqh2m2xSyAT4Evh8KYY0iAKDUAAArge8HAIB2fjMECrkqCZkbdJJtAGATPu/QFPXiyGwjb2c/pX4fJemWALBxTt0yn/o1bzo/e7rKAKRzm11hZjPAyTzs0ARCmWYoAVBq87hDE2S/TADA0WhxaIquavE+GFZ0VgIAGKjUDzs0UacGAEjx9f4Nu3pB+Wt9tqehQtMPAACoUurB9Is1zxYAAHjxgEOTMNLWzpZ4rkx8dgGcxq/Xspd/GAlNsEYRAN7AoQkAQDk4NAEAoNQAAIBSAwCco9ThUnIiRIgQIfJ8hJwaAEA71yw9b5WKNUSIECFCREXkbZYe3zWIECFCRGOEnJoIESJEyKmJECFChEhfhDuKAADqYTU5AIByyKkBAFBqAABAqQEAUGoAAFCj1Jc5fRwniKR2dIYHK1ZRuBbdbH81nPvv33IdLnZb/tvhp985pF7fHJog5z73o6wODWLtxsmDO0hyUOpOQZmnVh/uf/RXxQ3mnfsQpQ5fQEVOXUayoCa/+3B4qmCTTK81bOHnlvyTzK72F+Jcss/Xr6ztUnM9WN6/Mn63KKP3RreVb31303cb5HipyH3NjreNrWwZYsl1fuDvF9nFPihdfSR6uVIy/fPzcz0xMoxUJXQvdXj9+JK8e8RTEG8vSeTV4NV+UY5Tr3vk794HSQ+jfQjPtCrjDscHPlX9aCiDRLf0nrbtZC0Xqx+1LR9Z/XDZ16mIE2zTEHGyi1ObU4fSENYEUv+n0tKqiCeRYQ06WqMoFqkllY3UGRV7WDV68h6mxoc69eScOvrlufbrtE2nW53CSuLcWvcYO3L3ZDlzka3s6GHu/NQT2e+paCZnvH51FSuqSgH9mbW3e6aHVR94A8eQusdkpe6XaYlOuOz7G1bABldyj/dmWC5oEJ17gWK2ZnmVjal7wSQq7yh2yrSr36ZzvofdeY6gq4zkr5WrPLTLNuiC5Lrn+1LPHcUqlbm+lWfqy15yPSoJzVczvIN6PRQeV7JZw0l5GxTHECbn1G0ybQX39MJt7PudrPAb9f0dn+/Gprm5S3z3cDXDkxl4E9w2Ntkfi+3Y1pu7DXcU7zIaTpa4K4inJuGPxXZSLdcWAaLthLocpuFR7U5VbFKyG24T3Ss8VrSHqTGEdjb30lv2juKMnHrecWfTk1P3Z7UPX2Wnveerz15HqdXoGSskF1dqPZoIjCFKDQAAEXBoAgDQztsdxcKir+aJH6wSrKd2AV71t9Str0a4Us77Vp5aHxju5W2Zasc7etu0h/yyRjgaHJrUKvVcLdv6rzq/Ui7zq+LKveb7ewMn0sGB4NB0Ikc5NGU0cTO3I0Cpx4m1iZk+mNgMDZfw8UgZfchbhsqB94w7nGCv5kuakum7NIeReTQvI0y5f3i/5TMAJlQ/GsogODQpq34c4tDkeQBFI6mih8m6OEl8lIpGzHlnKAAPHJqoe0wZuccdmsJcOMyLhbKYX8co2QXg40qNQxPUXNIHHZqKhQsciGAVcGhaO0Guihzo0PQx04kqjzqAmTk1Dk36ZBqHpjYxTc2DNoJJzanJ2sX8PWw56iKNCx1EwKHpnJx63nFn8xmHps/k1AAodfaLOiyr1AAoNQ5NAACqwaEJAEA7ODQpBYemrrN71KGp2DfviNw/hDI4NKlV6rlatvVf9bMOTcK+pZYvAoTg0HQiODQZTQ5N5NRQV/2oEGubjUh0IjozOhO5m0d429jKliGWXOcH/n6RXeyD0tVHopcrJdP986mbZTRa96iqvZA4w2erHw1lEByalFU/cGhKVUjMOIemYoFF0g5AR05tcGjas+6BQ5OwOjGkWNFspgoo9adkWqITODStDw5NAKPAoWntBLkqgkPTxGsR2E+//pE1w8dzahya9Mk0Dk1tYjrboSksmJC2Qxc4NJ2TU8877mzWcmhClAGlbtIVHJoWV+rFxocBApQaAOA0cGgCANAODk1KwaGp6+wUOzRl+sxEEUiCQ5NapZ6rZVv/VWt2aJL0GcADh6YTwaHJaHJoAiiCQxOqLRp4HJqqxPraOKy9pOoq4V4ArdWPhjIIDk3Kqh84NKUqJOazDk2SIgxAa05tcGjas+6BQ1OmqcyPRbEGeEKpcWiCmkt6pkMT5QsYCw5NayfIVREcmiZeC1eIpzybyL5hdE6NQ5M+mcahqU1Mpzo03T8eip5N9425owhJcGg6J6eed9zZrOXQVPtbgOOV2uDQtINSLz9iDBmg1AAAe4NDEwCAdnBoUgoOTV1nt6BDU9WpdR632Q1qyNGhBRya1Cr13Df81n/VKzo0tZ1dPjijBWruj4BD04ng0GS2c2giz0Wph4q1iZk+mNgMDZfw8UgZfchbhsqB94w7nGCv5kuakum7NIeRqQpYWyu4O4TcgxLXkfxemSN27hX2+XpNEr1g9aOhDIJDk7LqBw5Nea0MU+kGh6aqKorEoano35Q/r2IPw43Dc6f68SA4NFH3mDJyhzs0hUsTJcfKC3TVl4DXC4nnCWyq1Dg0Qc0lPdOhSSL312SS1Irz1LwU4bF43NdO4NC0doJcFcGhaeK1cCO3jBYiatv3zn1sD0FxTo1Dkz6ZxqGpTUynOjTlPzDuGbSXUHvbZFyc7o+JSXk/hV8ait8wwnOPOv+RrT8ADk3n5NTzjjub1R2aPnBcyUwPQKl16xmz9BZXashLMCqMUgMAwMPg0AQAoB0cmpSCQ1NnQeDiWYcmbr7BGHBoUqvUc7Vs679qPQ5NVJBhCDg0nQgOTWY7hybYm/o1ijZ4o9v69S+pmdGZyN08wtvGVrYMseQ6P/D3i+xiH5SuPhK9XCmZ7p9P3ZgJ2HjdozaVTs1xzlRaAFqrHw1lEByalFU/cGhKVUjMOIemYoFFWHIBaM2pDQ5Ne9Y9cGjKNJX5cUjanuozQKtS49AENZcUhyaAfnBoWjtBrorg0DTxWrgB+zYUxIGcepBM49A0U6ZxaGoT06kOTdFp1yn3JRPcUaQGAhFwaDonp5533Nng0AQoNQ5NoF2pAVBqHJoAAFSDQxMAAEoNAAAoNQAASg0AACg1AACk+Re1n+/TbyIf6gAAAABJRU5ErkJggg==
override DIST_SHOT_v4.0			:= $(DIST_SHOT_v3.0)

# https://www.gnu.org/graphics/license-logos.html
# https://creativecommons.org/licenses/by-nc-nd
override EXT_ICON_GPL			:= iVBORw0KGgoAAAANSUhEUgAAAFQAAAAqCAYAAAAtQ3xwAAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAA3XAAAN1wFCKJt4AAAAB3RJTUUH4ggXESE6PZEx2AAADGZJREFUaN7lm3mQVcUVxn9vZlBQHEQnIIKCEVAWWRVQBBwOoqJCNGDFJYmoWUSMGEVxiUTjhqkkqNEYozHKppZoMBgXbFBMBAUiiyC7gqJBwiI7OvDyR3+X6bnet8FgkUpXvbrz7ut7u/v02b7v9KTI0Rxg/H835y+NgWbAMUBr4CBgNTAVmAJ8ZUAqzxceDlwJpPeD9e0Cir+huaSBg4ErgHoS4M3AZP1WCrwMzDA4jwIEehEwZj9RmHHAhfvw/dv1OVTfXweeBl40WJNBPguBvgaLS/Ic5ML9yAJH74P5pIENwHigC9ASmAucYrAlj+dfBwYAdxXloZ0p4JT9RJi70t5fVWebAjwArAMuAxoBPYC2uYTpKv9sDLyR0+SneIfVGFgEHAj8E3gb2JTh2ZR8TkegXN9HANsCTUhqBwIdgDOB+TKxNPBj4Oig31yDtq56/OcSYCzQWeMCTAJ6WwHBWEJdbVDfAVlNvtw/0EALHmNwCZX3ShKEud5gk4Na2vHtBsP0TF2gdsIwFQaf6ZnPgQkGd+qZO2N9/6XrKqDhXghzKFAfGB7cu8fgZldVWEV4we7Kkv1MBZ5UP4ryGPy7uk4NBvsUWBn7rMALDeBICXxeTOFXJnxu1O/18UKdowm3SJjLGzHBFtr+AfQBfghcH9wfbD56A9R08FPJbAWwysFJ8RdJi88D2hBsRD5B6Wxdp+klvTL02yTNAWiid78V7PSxGZ67L3imGFig799J6PuurtOBcwsMOrcBS4G/x3673+AhB0docwcBB8T6bIhrpvNx5Xl8SlkRuYeiHP6htgTxFbBctwdl6L7UYKf+7q3re7o2y2DuW81re9QHg/f1/eSE/isjX1qAMHcCTYETlXKF7R2DIQ7uAj4ChiQI8wHz/jbUzC6KJyead227Wy4NbaYB5hlscV6DjsvQt8TBLyT8S6n0L5E7JosJA5wWaHQJ0DZBy6Jg9D5Qkcf85+ItaiLQKeH3UQ4+lHUktRXAdU4Boqef2234uNDCYGE8eOWaUJ/YwmvhA1JSO0Gf3Qmy+SADcEGGZ0Ife1HgXg4N/HGYcEfBYR3whcyNLJtVDmwEDkn4/Uvg91meX2MxQTufdfST1l8C3BrPBIpypANR/vlUEDhK8zS1sXrPAVn855wgawCYpmvdBCFUBGa3EVifZezH5YM3ZBAmCaYdto3RnF2QuRs8aj4lPAK4zEE78hWofmstE458SAcFjsgEFyhvDD+RA4+c/2GxXDJsH+j6I+A/wGZ975Uhx40jpqT2hHnsPQeosweZwESDOikfZHebc6+qEX4LsJiETKQoi3amJIiVwNbAJ+/eRYNWEnpk7m2AmTLN9yT11WmolfA5qKY0FOiuoBdp4ZAkHx0T6h0Jfcab15x/C70UCj/PNWUPPb+OhuLfj9dayRmUFMkivLzcvJbGMX2J86xLTeAWgykKWk2kpZ9oV/rgBZ9OYCGKnTehnnIR6de80JonTKtmKFCDtPM+OPLb8wz6O7hHrqmQ9hYw0GCZ88GrXLn0Njy42ByTTStgg8GSQoLSAF3/pp2pE/OfBwfR+/PgfU0UbCqCPLNlHouaocmenMMNhSjlFQl0u0Eb58ceViAV+CZwPjDA+Tw13sZEwTMYdyJwVRI8Lclg8sXylxG+BTgjS0IfCbSN3rnUYJfzJGzTPBf3dOCnM7XGwPxgEa8KRnbVWNML1Mx3gDK8izgw4fe/APNcVe28FVhnXwcIWYPSYWJdtgDLdK9Thr7rA5O4MZYVHJMjmu5Ovs2Tt4hYydTaxvzYBcB95qFoF5HAhbSTpeFJwnzQYGBagpQwTxPBnJF9K8kQkE4I0E/kP0/K8I5VAZt0tnZyor73yHNhjwV/N88hgLFa3LeAniaEhfedKaqnmcHkGFFSX3xEO4MdWX1SPCAFPu/l4KcWSobDD8CbWmAj7fTC4JmOeS7gpeDvNgnjVITuQC5pWmQRzo/baS8J5mgejUJham2tFWR7G8xxWV5UkoNhWhHcq2cJ5LNVTsYSMo18iOmQJwAotVhG4HzEXQU0lzCbAjXMkxMA7fdSIz8BrjaY4KpmEhFunyZrmEIOnjSVxPEFBG5aDM+KHJG3g6J7kfLPxXiz+EGe5MVLgpbZNr6fQEVd8ZijDWZp3mVkqPfkaFuAQVbp8+NyGAw8CLQxBadcpHMqwYd2VrRcA4ySkE5XLplPmyCG//oElzJCuWzxXhDEPUSbfVsQMVr8c4Fl5WpTgZEGL5CBndf7OgPtzaO4vFpRFkLkj0rQG4jaGi9/Nk7ml1aOOjsGJZ8Xfn5EKdUoLfwePBAwLWiLiOJdQmPzldzvFGx9VXB0FFVrOz8RctsURF+Ai4EXNWY6Rqqs1Vg3AGXmN+UFEuCfgxbOj7vd4KhChJlk8ikFojOkCcsVjOaIH7gcuF1R+Ssl//cqn6utaN9Sadcs4FTgdxLuAQoi/XQvLW19TCDhrxJGX7mKZZrDwxLuiGCqzxh8L0MOXVe5ZQ1tzmaVZrYmlC/izz6sNXY1mOkSBJ6rxYNSDZn2l+Ic12qRBpxgMMN55NDC4C5F9iMFCysU1efhSwhTJNxPhajGqG8bmXs34eE78EWytQbjnBdib2l7bUG/oQmBjAyweX0OJop4Ec556PuQNrGRwZrJAZ4vpBXF8s9SOf2opIpQxOXqcw2ekL3TwaOCfi9oY0oULJqLLC4HPgOeFXfYPiCHDwcGShtnirSe66CrzHmY3nGwAMZZsXk3cXuYc8Zyy1LnLe8V4BqDc6Lg1nMPHXzc5FvHSN94rlbIIgrtX0jbLC3faAUIMtDIhnI1pwJXAc8ZbK2Oc1zxoDSokIyg0AyiGltt4P6QLMmljUBdB90VvRcAKwwOMXhqm/xrdRyKi2voTvIrLe8v7UOgo2XxmcLfvxWc/lhM/hITXK7u04WpYOASfHEt/T8izDRwFL7GHgGKCByUCmjUUk7sgFeCiuo+O6aZ4n+0ua/nj81RyaMIlpQHtfRvvL2enw/a5wLKZ9w39u0cUkl/76nJ3yACN7p3k/lS7Tcl0JRSrE8Mrs3Rt4F4yahguNhgZHVovPOwe7b5XLrwKB9ow93K9zoBLSNhRto7KabJrhq0+MmqyXYaX6zbmMej5Xjioqvw9uZ4h8kZ/na53UdnCtic8GzlpEgbnU+sF1pVjW0ismE2cJbB9c7Dvf5KOa5Tv65Kt3YAPzPYHOx2Gb5fU6Gva4Xdb8fXtkcHBEUDAYBn0lAz5QmZ6cLo4wxmBHN7HLjYPEKL7vUXJ3AO8IQAyXB81WCCVZ4TGCqy/D3z/EJ0Xmug5tQdqG2ww/m5dwEWmS994ODngtUDtJYHtJ51wLWRQEfjhTVcmHuMhHk3XlNvEYIaKoh2k/rXEHlxnzKEueYFETHqqwUhPwTONkjp+HQNkS1jTeSK8+M9hy9d/wpf3liHZ8oXmQcdkfC+EKR9TLzovc4TOEVCbA2VIi0VsdJHEf9VfJlkEnC19r0x8GeRPt2ALwxaO9+3G76udKU4i+ERMSMA1E0EznxZy3FFgQmtxe/U+WKXemoyZXppdG7pIj3zmtib7Vp8PZEgkVm9hi+otZKvm637xXhhTzOYHZhjO5n+x0qFXjYPOz/VhEP/WSomrC+VVdLGIk2OlBU1FHdwqhL5MmnfQZpvxHL9Seu4ROTOAilDb6C7eev7TNC5OZUFzNGSR0vxuV8Cm4qcF0Rd8YPl5hPgNP602hPmSY9jpbkPCmfXk99qIhz8S6CZwXgJrY5IlmfFsHcBZspPtZJbe95B6+Ak6xXAo67ylMnjYo6OJuAtteE7gDMNehj0c5Ul79/oeqk0dATQX5t6un4bKfLmEGl/sfiEMm3KbOD72tyZOqfaQG6kP77C+5G0e7n+kaGjYPCaIu1kTeCDwGE3wh/YmhQgkq2KrDdK9St0vy/+pMevA/hWoUXfIl9WS+THBdKWdtLslb38jpTIf42QFiE/FRUG5wfvPlFs0tZAyGdooVFWMlpJ/zBgpPOPTpdWDpMCnCILrMCXsFdKaaYr28B5K5gPTDF4Rv55hgJoWyqPa3aKZFWiesqZwNtBpNuoHZ2hALNJO3W8fl+mkxsm4RRTec4THX1sr2A0E+//FkkrBss83jVF5xqefTpLiyqWu1mnZ3pRtfD3BzzTFVJ4j0iDtmu+43Ro4TCNNVN+r60UaCcwy2C9Ds6WivPtIFe0zXlTPlqucJYODQ8JqMHBQWnoKikA/wUHHajBXXDysQAAAABJRU5ErkJggg==
override EXT_ICON_CC			:= iVBORw0KGgoAAAANSUhEUgAAAFgAAAAfCAMAAABUFvrSAAAAIGNIUk0AAHolAACAgwAA+f8AAIDpAAB1MAAA6mAAADqYAAAXb5JfxUYAAAAEZ0FNQQAAsY58+1GTAAAAAXNSR0IB2cksfwAAAdRQTFRF////////////////8fHx7+/v4+Pj39/f1tXV09bS0tXS0tXR0dTR0dTQ0NTQ0NPPz9PPztLOztHNzdHNzdHMz8/PzdDMzNDMzNDLzM/Ly8/Ly8/Ky87Kys3Jyc3Jyc3IyMzIyMzHx8vHxsrGxsrFxcnFyMfHxcnExMnExMjDw8jDxMfDw8fCwsfCwcXAwMXAwMW/wMS/v8S+v8O+vsO+vsK9vcK9vcK8v7+/vMG8vMG7vMC8u8C7u8C6ur+6ur+5ub65ub64uL23t7y2urm5tru1tbq0tLqztLmzs7iysrixsrexsbewsLavsLWvr7Wur7SusLOvrrStrrOtr7KvrbOsrLKrr6+vq7GqrKurpqqmo6ijoqahn6OenqCdn5+fnp2dmpiZlpmWlZmUk5iTkZSRkZORkY+Pj4+PiYyJjIqLh4aHhIaEhIWEgoWChIGCf4F+gICAfX98fH98fnt8en15eXx5eHV2dnN0dXJzcHJvcHBwaGdoaGVmZmRkYGBgXV5dWldYUFFQUFBQQ0RDQEBAPj8+Pzs8NTY1MjMxMjExMDAwMS0uKioqKSopKSkpKCkoKCUmIx8gICAgHxscGxsbGRkZEBAQDg4ODQ4NDQwNAAAA6kQJngAAAAN0Uk5TAAoO5yEBUwAAA61JREFUeNq1lo132lQYxqPvKKVdli11AiUry0Q7OmRduwmyVUqx2K6t1c62TN3qx0o33dR0WnGorHx009SBYJex55/13ARIQHo62el7yLknT3J/ufd573sv3Ks4lOA4IBGPRS4GR3zykOR2Ot2eU7LPHxyPTMYTs/MfLi0vryT/fwAcEvFo6ELA5/WIAt/ncPQdFcRBry8wGooy8uLS8kpXZA7xaOi8/4wk8vcKNTaJWuEuf8Ijnw2+E40nri4sXlte2SqxB6Uts9+BCjjEQuf9sktI7ZkG7a0LTu9wMDQZn5lbWPq6DBQzmSJQvmX0unWwAg6RC37ZyecAaFklHFayGoDcude8Z0cjsenZ+c+fIW8nIrLn8UzvdeMFFHC4GDjjYlxNsZERaxpQPueUA+MTU4m5ErJEBLAHKLNOZV3Z2G5XjM6GAg5BnyTkANVOzbCpQE7w+IKh2PQm8r0NMOWxlUxu4c8viTaePk/3NBX9HSN0hYFHTospQLURtZLXT3j9YxPxJ7B80Y5SMlnC35VHv0H5FtebSvs7DOzz8HvQTlJL2DTs8YO+4LsxFNl9FsZki0gmUfzl50qlku7pNRUiquhRVxhYHrgHKNQWa8BdUQ5ciiJDuhOGFxmGyRC9lQaQ7rUo9KsedYWBh44XoNmIwvliUTGa20SkoSCc8o9NdAYT9aR3K5Xt9y1KIxpgia+xaYb1FVxc1Zssm3ztqGd49EonK4joyBfUy6b+aH8r3P3AbSIVVXu4uqZCta9W13Qv+ty+YOQvIzHGgM1UbVd2d5G+/uM/TeV3PSzJczmAMOupGIC63WHA4XwjGPkBeWpfbnminu+fPt84YlX+s9wOAE89MQskYy2Hb7bblbrDjQIxrbCdrCoqVNaYVkx92m1J15NXz1ozeRnUeGl49MrUB5+VADWbUc0t50b5QEVfbjlo1Fxuq0W9oSoKwpB/7L34zPxHP3W1bcoDKd2LTgXy9qXJ6dmFpS4OEXB4Uy9p+34lnbjaLXjktHiz0yaUEr0j4xPxmbnFaytdgXFfEh4CqmUbsuvbpvTdSx3TAB64j1k3epuiAY951328LBibzmMP244m/vWvmu8Y9QHjMhTjIkKrQqaig7HpFm5aD9OU4DK5oPrPgmnc076KAcYDSeRTjeN/nRclqw+NbdP6KWr5kEVpA+OPTzwDx/l+h6OfF8TBj3eA9hG3gtkQqdUc6ggGdu5cltwul1u6fGenNQ+dRvyCHh/Gv8JXDon7L5TqCTEIrBaKAAAAAElFTkSuQmCC

########################################
## {{{2 Templates
########################################

# https://rssvalidator.app/atom-vs-rss
# https://validator.w3.org/feed

override CUSTOM_TEMPLATES = $(subst |, ,$(subst $(NULL) ,,$(strip \
	|RSS	;rss	;xml \
	|ATOM	;atom	;xml \
)))

#WORKING:ADD:RSS
#	add rss file creation to digest
#	add icon to examples/configurations and personal sites

.PHONY: FEEDTEST
FEEDTEST:
	@$(ECHO) "" >$(COMPOSER_ROOT)/feed.yml
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_TEMPLATE_FEED_YML_BEG) \
		| $(SED) \
			-e "s|<!--.*-->[[:space:]]*||g" \
		>>$(COMPOSER_ROOT)/feed.yml
	@$(foreach FILE,1 2 3,\
		$(call DO_HEREDOC,HEREDOC_CUSTOM_TEMPLATE_FEED_YML_ENTRY,,$(FILE)) \
			| $(YQ_READ) \
			| $(YQ_WRITE_FILE) \
			| $(SED) \
				-e "s|^|    |g" \
				-e "s|  ($(PUBLISH_METATITL)[:])|- \1|g" \
			>>$(COMPOSER_ROOT)/feed.yml; \
		$(ECHO) "    content: |\n" >>$(COMPOSER_ROOT)/feed.yml; \
		$(call DO_HEREDOC,HEREDOC_CUSTOM_TEMPLATE_FEED_YML_ENTRY,,$(FILE)) \
			| $(SED) \
				-e "1,/^---$$/d" \
				-e "s|^|      |g" \
			>>$(COMPOSER_ROOT)/feed.yml; \
		$(call NEWLINE) \
	)
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_TEMPLATE_FEED_YML_END) >>$(COMPOSER_ROOT)/feed.yml
	@$(ECHO) "$(_H)"
	@$(CAT) $(COMPOSER_ROOT)/feed.yml
	@$(ECHO) "$(_F)"
	@$(PANDOC_MD_TO_HTML) --template="$(COMPOSER_DAT)/template.rss" --output="$(COMPOSER_ROOT)/rss.xml" $(COMPOSER_ROOT)/feed.yml
	@$(PANDOC_MD_TO_HTML) --template="$(COMPOSER_DAT)/template.atom" --output="$(COMPOSER_ROOT)/atom.xml" $(COMPOSER_ROOT)/feed.yml
	@$(ECHO) "$(_M)"; $(CAT) $(COMPOSER_ROOT)/rss.xml
	@$(ECHO) "$(_C)"; $(CAT) $(COMPOSER_ROOT)/atom.xml
	@$(ECHO) "$(_D)"

override define HEREDOC_CUSTOM_TEMPLATE_FEED_YML_BEG =
---
$(PUBLISH_METATITL): "test title"
$(PUBLISH_METADESC): "$(call COMPOSER_YML_DATA_VAL,config.metadata.description)"
$(PUBLISH_METADATE): "test date"
$(PUBLISH_METAAUTH): "test author"
id: "test id"
homepage: "$(call COMPOSER_YML_DATA_VAL,config.metadata.homepage)"
copyright: "$(call COMPOSER_YML_DATA_VAL,config.navbars.copyright)"
updated: "test updated"
lang: "$(c_lang)"
entries:
endef

override define HEREDOC_CUSTOM_TEMPLATE_FEED_YML_ENTRY =
---
$(PUBLISH_METATITL): "title #$(1)"
$(PUBLISH_METADESC): "description #$(1)"
$(PUBLISH_METADATE): "date #$(1)"
$(PUBLISH_METAAUTH):
  - "author #$(1)-1"
  - "author #$(1)-2"
  - "author #$(1)-3"
link: "link #$(1)"
guid: "guid #$(1)"
---
# content #$(1)

content #$(1)-1

content #$(1)-2

content #$(1)-3
endef

override define HEREDOC_CUSTOM_TEMPLATE_FEED_YML_END =
---
endef

########################################
### {{{3 RSS
########################################

#WORKING:ADD:RSS
# <docs>https://www.rssboard.org/rss-specification</docs>
# <atom:link href="https://www.rssboard.org/files/sample-rss-2.xml" rel="self" type="application/rss+xml"/>

# https://www.w3schools.com/xml/xml_rss.asp
# https://www.rssboard.org/files/sample-rss-2.xml

override define HEREDOC_CUSTOM_TEMPLATE_RSS =
<?xml version="1.0" encoding="UTF-8" ?>
<rss version="2.0">
<channel>

$${if(title)}<title>$${title}</title>$${endif}
$${if(description)}<description>$${description}</description>$${endif}
$${if(date)}<pubDate>$${date}</pubDate>$${endif}
$${if(homepage)}<link>$${homepage}</link>$${endif}
$${if(updated)}<lastBuildDate>$${updated}</lastBuildDate>$${endif}
$${if(lang)}<language>$${lang}</language>$${endif}
<generator>$(COMPOSER_TECHNAME)</generator>
$${for(entries)}

<item>
$${if(entries.title)}<title>$${entries.title}</title>$${endif}
$${if(entries.date)}<pubDate>$${entries.date}</pubDate>$${endif}
$${if(entries.link)}<link>$${entries.link}</link>$${endif}
$${if(entries.guid)}<guid>$${entries.guid}</guid>$${endif}
$${if(entries.content)}
<description>
$${entries.content}
</description>
$${endif}
</item>
$${endfor}

</channel>
</rss>
endef

########################################
### {{{3 Atom
########################################

#WORKING:ADD:RSS
# <id>urn:uuid:1225c695-cfb8-4ebb-aaaa-80da344efa6a</id>
# <id>tag:example.org,2003:3.2397</id>
# <language>$${lang}</language>
# <link rel="alternate" type="text/html" hreflang="en" href="http://example.org/"/>
# <link rel="self" type="application/atom+xml" href="http://example.org/feed.atom"/>

# https://validator.w3.org/feed/docs/atom.html
# https://validator.w3.org/feed/docs/rfc4287.html

override define HEREDOC_CUSTOM_TEMPLATE_ATOM =
<?xml version="1.0" encoding="utf-8"?>
<feed xmlns="http://www.w3.org/2005/Atom">

$${if(title)}<title>$${title}</title>$${endif}
$${if(description)}<subtitle>$${description}</subtitle>$${endif}
$${if(date)}<updated>$${date}</updated>$${endif}
$${if(author)}<author><name>$${author}</name></author>$${endif}
$${if(id)}<id>$${id}</id>$${endif}
$${if(homepage)}<link>$${homepage}</link>$${endif}
$${if(copyright)}<rights>$${copyright}</rights>$${endif}
<generator uri="$(COMPOSER_HOMEPAGE)" version="$(COMPOSER_VERSION)">$(COMPOSER_TECHNAME)</generator>
$${for(entries)}

<entry>
$${if(entries.title)}<title>$${entries.title}</title>$${endif}
$${if(entries.description)}<summary>$${entries.description}</summary>$${endif}
$${if(entries.date)}<published>$${entries.date}</published>$${endif}
$${for(entries.author)}
<author><name>$${entries.author}</name></author>
$${endfor}
$${if(entries.link)}<link href="$${entries.link}"></link>$${endif}
$${if(entries.guid)}<guid>$${entries.guid}</guid>$${endif}
<!-- #WORKING:ADD:RSS -->
<link rel="alternate" type="text/html" href="http://example.org/2005/04/02/atom"/>
<link rel="enclosure" type="audio/mpeg" length="1337" href="http://example.org/audio/ph34r_my_podcast.mp3"/>
$${if(entries.content)}
<content type="xhtml" xml:lang="en" xml:base="https://web.archive.org/web/20110926231958/http://diveintomark.org/">
<div xmlns="http://www.w3.org/1999/xhtml">
$${entries.content}
</div>
</content>
$${endif}
</entry>
$${endfor}

</feed>
endef

########################################
## {{{2 Heredoc Function
########################################

#> update: COMPOSER_DOCOLOR.*COMPOSER_NOCOLOR

override DO_HEREDOC = \
	$(if $(and $(2),$(COMPOSER_DOCOLOR)),$(eval $(call COMPOSER_NOCOLOR))) \
	$(ECHO) '$(subst ',<Q>,$(subst $(call NEWLINE),<N>,$(call $(1),$(3))))<N>' \
		| $(SED) \
			-e "s|<Q>|\'|g" \
			-e "s|<N>|\\n|g" \
	$(if $(and $(2),$(COMPOSER_DOCOLOR)),$(eval $(call COMPOSER_COLOR)))

########################################
## {{{2 Heredoc: git **
########################################

########################################
### {{{3 Heredoc: gitattributes
########################################

override define HEREDOC_GITATTRIBUTES =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) Git Attributes
################################################################################

########################################
# https://github.com/github/linguist/blob/master/docs/overrides.md

/**					linguist-vendored

/$(MAKEFILE)				!linguist-vendored
/$(call COMPOSER_CONV,,$(COMPOSER_ART))/				!linguist-vendored

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: gitconfig
########################################

override define HEREDOC_GITCONFIG =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) Git Configuration
################################################################################

[user]
name					= $(COMPOSER_COMPOSER)
email					= $(COMPOSER_CONTACT)

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: gitignore
########################################

#> $(UPGRADE) > $(DEBUGIT) > $(TESTING)

override define HEREDOC_GITIGNORE =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) Git Exclusions
################################################################################

########################################
# $(COMPOSER_BASENAME)

**/$(COMPOSER_LOGFILE_DEFAULT)
**/$(patsubst $(CURDIR)/%,%,$(COMPOSER_TMP))/

########################################
# $(DEBUGIT) / $(TESTING)

#$(MARKER)/$(COMPOSER_CMS)-*/
/$(COMPOSER_CMS)-*
/$(COMPOSER_BASENAME)-*

#$(DIVIDE) $(PUBLISH)
/$(call COMPOSER_CONV,,$(PUBLISH_ROOT))/$(notdir $(COMPOSER_EXPORT_DEFAULT))
/$(call COMPOSER_CONV,,$(PUBLISH_ROOT_TESTING))/

########################################
# $(UPGRADE)

#$(MARKER)/$(call COMPOSER_CONV,,$(COMPOSER_SRC))/
/$(call COMPOSER_CONV,,$(COMPOSER_SRC))

#$(DIVIDE) binaries$(foreach FILE,$(REPOSITORIES_LIST),\
	$(if $($(FILE)_BIN),$(call NEWLINE)/$(call COMPOSER_CONV,,$($(FILE)_DIR))/$(notdir $($(FILE)_DIR))-*) \
)$(foreach FILE,$(filter-out \
		FIREBASE \
		,\
		$(GITIGNORE_LIST) \
	),\
	$(call NEWLINE)$(call NEWLINE)#$(DIVIDE) $(notdir $(word 1,$($(FILE))))$(call NEWLINE)$(call GITIGNORE_$(FILE)) \
)

########################################
# $(EXPORTS)$(foreach FILE,$(filter \
		FIREBASE \
		,\
		$(GITIGNORE_LIST) \
	),\
	$(call NEWLINE)$(call NEWLINE)#$(DIVIDE) $(notdir $(word 1,$($(FILE))))$(call NEWLINE)$(call GITIGNORE_$(FILE)) \
)

################################################################################
# End Of File
################################################################################
endef

########################################
## {{{2 Heredoc: composer_mk **
########################################

########################################
### {{{3 Heredoc: composer_mk
########################################

#> update: COMPOSER_TARGETS.*=
#> update: COMPOSER_SUBDIRS.*=

override define HEREDOC_COMPOSER_MK =
$(_S)################################################################################$(_D)
$(_S)#$(_D) $(_H)$(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration$(_D)
$(_S)################################################################################$(_D)
$(_N)ifneq$(_D) ($(_E)$$(COMPOSER_CURDIR)$(_D),)
$(_S)################################################################################$(_D)

$(_S)########################################$(_D)
$(_S)#$(_D) $(_H)Settings$(_D)

$(_N)override$(_D) $(_C)COMPOSER_TARGETS$(_D)		:= $(_N)\\$(_D)
	$(_M)$(OUT_README).$(PUBLISH).$(EXTN_HTML)$(_D) $(_N)\\$(_D)
	$(_M)$(OUT_README).$(EXTN_HTML)$(_D) $(_N)\\$(_D)
	$(_M)$(OUT_README).$(EXTN_LPDF)$(_D) $(_N)\\$(_D)
	$(_M)$(OUT_README).$(EXTN_EPUB)$(_D) $(_N)\\$(_D)
	$(_M)$(OUT_README).$(EXTN_PRES)$(_D) $(_N)\\$(_D)
	$(_M)$(OUT_README).$(EXTN_DOCX)$(_D) $(_N)\\$(_D)
	$(_M)$(OUT_LICENSE).$(EXTN_DEFAULT)$(_D)

$(_S)#$(MARKER)$(_D)	$(_E)$(OUT_README).$(EXTN_PPTX)$(_D) $(_N)\\$(_D)
$(_S)#$(MARKER)$(_D)	$(_E)$(OUT_README).$(EXTN_TEXT)$(_D) $(_N)\\$(_D)
$(_S)#$(MARKER)$(_D)	$(_E)$(OUT_README).$(EXTN_LINT)$(_D) $(_N)\\$(_D)

$(_N)override$(_D) $(_C)COMPOSER_SUBDIRS$(_D)		:= $(_M)$(NOTHING)$(_D)

$(_S)########################################$(_D)
$(_S)#$(_D) $(_H)Defaults$(_D)

$(_E)$$(foreach$(_D) $(_C)FILE$(_D),$(_M)$(OUT_README).$(PUBLISH) $(OUT_README) $(OUT_LICENSE)$(_D),$(_N)\\$(_D)
$(_E)$$(eval$(_D) $(_N)override$(_D) $(_C)$$(FILE).*$(_E)$(>)$(_C)c_logo$(_D)	:= $(_M)$(call COMPOSER_CONV,,$(COMPOSER_IMAGES))/logo-$(lastword $(DIST_LOGO_VER)).png$(_E))$(_D) $(_N)\\$(_D)
$(_E)$$(eval$(_D) $(_N)override$(_D) $(_C)$$(FILE).*$(_E)$(>)$(_C)c_icon$(_D)	:= $(_M)$(call COMPOSER_CONV,,$(COMPOSER_IMAGES))/icon-$(lastword $(DIST_ICON_VER)).png$(_E))$(_D) $(_N)\\$(_D)
$(_E)$$(eval$(_D) $(_N)override$(_D) $(_C)$$(FILE).*$(_E)$(>)$(_C)c_toc$(_D)		:= $(_M)$(SPECIAL_VAL)$(_E))$(_D) $(_N)\\$(_D)
$(_E))$(_D)

$(_S)########################################$(_D)
$(_S)#$(_D) $(_H)Files$(_D)

$(_N)override$(_D) $(_C)$(OUT_README).$(PUBLISH).$(EXTN_HTML)$(_D)		:= $(_M)$(call COMPOSER_CONV,,$(COMPOSER_ART))/$(OUT_README).$(PUBLISH)$(COMPOSER_FILEEXT_DEFAULT)$(_D)
$(_N)override$(_D) $(_C)$(OUT_README).$(PUBLISH).$(EXTN_HTML)$(_E)$(>)$(_C)c_site$(_D)	:= $(_M)1$(_D)
$(_N)override$(_D) $(_C)$(OUT_README).$(PUBLISH).$(EXTN_HTML)$(_E)$(>)$(_C)c_toc$(_D)		:=

$(_N)override$(_D) $(_C)$(OUT_README).$(EXTN_LPDF)$(_D)			:= $(_M)$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT) $(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT)$(_D)

$(_N)override$(_D) $(_C)$(OUT_README).$(EXTN_PRES)$(_D)		:= $(_M)$(call COMPOSER_CONV,,$(COMPOSER_ART))/$(OUT_README).$(TYPE_PRES)$(COMPOSER_FILEEXT_DEFAULT)$(_D)
$(_N)override$(_D) $(_C)$(OUT_README).$(EXTN_PRES)$(_E)$(>)$(_C)c_toc$(_D)	:=

$(_N)override$(_D) $(_C)$(OUT_LICENSE).$(EXTN_HTML)$(_E)$(>)$(_C)c_site$(_D)		:= $(_M)1$(_D)
$(_N)override$(_D) $(_C)$(OUT_LICENSE).$(EXTN_HTML)$(_E)$(>)$(_C)c_toc$(_D)		:=

$(_S)################################################################################$(_D)
$(_N)endif$(_D)
$(_S)################################################################################$(_D)
$(_S)#$(_D) $(_H)End Of File$(_D)
$(_S)################################################################################$(_D)
endef

########################################
### {{{3 Heredoc: composer_mk ($(HOME))
########################################

#> update: $(HOME)
override define HEREDOC_COMPOSER_MK_HOME =
$(_S)################################################################################$(_D)
$(_S)#$(_D) $(_H)$(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration$(_D)
$(_S)################################################################################$(_D)

$(_N)override$(_D) $(_C)MAKEJOBS$(_D)			?= $(_M)$(SPECIAL_VAL)$(_D)
$(_N)override$(_D) $(_C)COMPOSER_DEBUGIT$(_D)		?= $(_M)1$(_D)
$(_N)override$(_D) $(_C)COMPOSER_KEEPING$(_D)		?=

$(_S)################################################################################$(_D)
$(_S)#$(_D) $(_H)End Of File$(_D)
$(_S)################################################################################$(_D)
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH))
########################################

override define HEREDOC_COMPOSER_MK_PUBLISH =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH))
################################################################################

override c_site				:= 1
override c_logo				:= $(call COMPOSER_CONV,$$(COMPOSER_DIR)/,$(COMPOSER_IMAGES))/logo-$(lastword $(DIST_LOGO_VER)).png
override c_icon				:= $(call COMPOSER_CONV,$$(COMPOSER_DIR)/,$(COMPOSER_IMAGES))/icon-$(lastword $(DIST_ICON_VER)).png

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH) $(PUBLISH_REDIRECT_FILE))
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define HEREDOC_COMPOSER_MK_PUBLISH_REDIRECT_FILE =
.PHONY: $(PUBLISH_REDIRECT_FILE)-$(PUBLISH)
.PHONY: $(PUBLISH_REDIRECT_FILE)-$(DOITALL)
$(PUBLISH_REDIRECT_FILE)-$(PUBLISH) \\
$(PUBLISH_REDIRECT_FILE)-$(DOITALL) \\
:
	$(if $(1),@if [ ! -f "$$(COMPOSER_ROOT)/$(PUBLISH_EXAMPLE).$(EXTN_HTML)" ]; then \\
		$(patsubst $(word 1,$(TOUCH)),$(notdir $(word 1,$(TOUCH))),$(TOUCH)) $$(COMPOSER_ROOT)/$(PUBLISH_EXAMPLE).$(EXTN_HTML); \\
	fi\n\t)@$$(call $(COMPOSER_TINYNAME)-ln,\\
		$$(COMPOSER_ROOT)/$(PUBLISH_EXAMPLE).$(EXTN_HTML) ,\\
		$(PUBLISH_REDIRECT_FILE).$(EXTN_HTML) \\
	)$(if $(1),$(call NEWLINE)	@$$(call $(COMPOSER_TINYNAME)-ln,\\
		$$(COMPOSER_ROOT)/$(PUBLISH_PAGEDIR).$(EXTN_HTML) ,\\
		$(PUBLISH_REDIRECT_FILE)$(_)$(call /,$(TESTING)).$(EXTN_HTML) \\
	))$(if $(1),$(call NEWLINE)	@$$(call $(COMPOSER_TINYNAME)-ln,\\
		$$(COMPOSER_ROOT)/$(PUBLISH_PAGEDIR).$(EXTN_LPDF) ,\\
		$(PUBLISH_REDIRECT_FILE)$(_)$(call /,$(TESTING)).$(EXTN_LPDF) \\
	))$(if $(1),$(call NEWLINE)	@$$(call $(COMPOSER_TINYNAME)-ln,\\
		$(PUBLISH_SITEMAP_FILE).$(EXTN_HTML) ,\\
		$(PUBLISH_SITEMAP_FILE)$(_)$(call /,$(TESTING)).$(EXTN_HTML) \\
	))

.PHONY: $(PUBLISH_REDIRECT_FILE)-$(CLEANER)
$(PUBLISH_REDIRECT_FILE)-$(CLEANER):
	@$$(call $(COMPOSER_TINYNAME)-rm,\\
		$(PUBLISH_REDIRECT_FILE).$(EXTN_HTML) \\
	)$(if $(1),$(call NEWLINE)	@$$(call $(COMPOSER_TINYNAME)-rm,\\
		$(PUBLISH_REDIRECT_FILE)$(_)$(call /,$(TESTING)).$(EXTN_HTML) \\
	))$(if $(1),$(call NEWLINE)	@$$(call $(COMPOSER_TINYNAME)-rm,\\
		$(PUBLISH_REDIRECT_FILE)$(_)$(call /,$(TESTING)).$(EXTN_LPDF) \\
	))$(if $(1),$(call NEWLINE)	@$$(call $(COMPOSER_TINYNAME)-rm,\\
		$(PUBLISH_SITEMAP_FILE)$(_)$(call /,$(TESTING)).$(EXTN_HTML) \\
	))
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH) $(EXAMPLE))
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define HEREDOC_COMPOSER_MK_PUBLISH_EXAMPLE =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH) $(DIVIDE) $(EXAMPLE))
################################################################################
ifneq ($$(COMPOSER_CURDIR),)
################################################################################
$(if $(1),$(call NEWLINE)override COMPOSER_FAILIFW		:=)
override COMPOSER_IGNORES		:= $(notdir $(PUBLISH_INCLUDE))$(COMPOSER_FILEEXT_DEFAULT) $(notdir $(PUBLISH_SITEMAP))$(COMPOSER_FILEEXT_DEFAULT)

########################################

$(notdir $(PUBLISH_INCLUDE)).$(EXTN_HTML):			$$(COMPOSER_ROOT)/$(PUBLISH_LIBRARY)/$(notdir $($(PUBLISH)-library-digest))
$(notdir $(PUBLISH_SITEMAP)).$(EXTN_HTML):				$$(COMPOSER_ROOT)/$(PUBLISH_LIBRARY)/$(notdir $($(PUBLISH)-library-sitemap))
$(notdir $(PUBLISH_EXAMPLE)).$(EXTN_HTML):				$(PUBLISH_EXAMPLE).yml

########################################

.PHONY: $(OUT_README)-$(PUBLISH)
.PHONY: $(OUT_README)-$(DOITALL)
$(OUT_README)-$(PUBLISH) \\
$(OUT_README)-$(DOITALL) \\
:
	@$$(call $(COMPOSER_TINYNAME)-make,\\
		c_type="$(TYPE_TEXT)" \\
		c_base="$(OUT_README)" \\
		c_list="$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_DEFAULT)" \\
		$(COMPOSER_PANDOC) \\
	)

.PHONY: $(OUT_README)-$(CLEANER)
$(OUT_README)-$(CLEANER):
	@$$(call $(COMPOSER_TINYNAME)-rm,\\
		$(OUT_README).$(EXTN_TEXT) \\
	)

########################################

$(call HEREDOC_COMPOSER_MK_PUBLISH_REDIRECT_FILE,$(1))

################################################################################
endif
################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH) $(NOTHING))
########################################

override define HEREDOC_COMPOSER_MK_PUBLISH_NOTHING =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH) $(DIVIDE) $(NOTHING))
################################################################################
ifneq ($$(COMPOSER_CURDIR),)
################################################################################

override c_logo				:=
override c_icon				:=

################################################################################
endif
################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH) $(CONFIGS))
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS_HACK =
	$(SED) -i \
		-e "s|(HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS_HACK)|$(notdir $(PUBLISH_PAGEDIR))/$(1) \\\\\n\t\1|g"
endef

override define HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS_HACK_DONE =
	$(SED) -i \
		-e "/HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS_HACK/d"
endef

#WORK
#	phantom includes pagedir.html, so what is this actually testing...?
#	probably need to review and re-document all the tests...

override define HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH) $(DIVIDE) $(CONFIGS))
################################################################################
ifneq ($$(COMPOSER_CURDIR),)
################################################################################

override COMPOSER_TARGETS		:= $(PHANTOM)$(if $(1), $(notdir $(PUBLISH_PAGEDIR)).$(EXTN_HTML)) $(notdir $(PUBLISH_PAGEDIR)).$(EXTN_LPDF)
override COMPOSER_IGNORES		:= $(notdir $(PUBLISH_INCLUDE_ALT))$(COMPOSER_FILEEXT_DEFAULT) $(notdir $(PUBLISH_SITEMAP_ALT))$(COMPOSER_FILEEXT_DEFAULT)

########################################

$(notdir $(PUBLISH_INCLUDE_ALT)).$(EXTN_HTML):			$$(COMPOSER_ROOT)/$(PUBLISH_LIBRARY_ALT)/$(notdir $($(PUBLISH)-library-digest))
$(notdir $(PUBLISH_SITEMAP_ALT)).$(EXTN_HTML):				$$(COMPOSER_ROOT)/$(PUBLISH_LIBRARY_ALT)/$(notdir $($(PUBLISH)-library-sitemap))

########################################

$(call HEREDOC_COMPOSER_MK_PUBLISH_REDIRECT_FILE,$(1))

########################################

#$(MARKER)override $(notdir $(PUBLISH_PAGEDIR)).$(EXTN_HTML) :=
override $(notdir $(PUBLISH_PAGEDIR)).* := \\
	$(notdir $(PUBLISH_PAGEDIR))-header$(COMPOSER_FILEEXT_SPECIAL) \\
	HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS_HACK \\
	$(notdir $(PUBLISH_PAGEDIR))-footer$(COMPOSER_FILEEXT_SPECIAL)

override $(notdir $(PUBLISH_PAGEDIR)).$(EXTN_LPDF) := \\
	$$($(notdir $(PUBLISH_PAGEDIR)).*) \\
	$(notdir $(PUBLISH_PAGEDIR))-header$(COMPOSER_FILEEXT_SPECIAL)

################################################################################
endif
################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH) $(PANDOC_DIR))
########################################

override define HEREDOC_COMPOSER_MK_PUBLISH_PANDOC_DIR =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(PANDOC_DIR)))
################################################################################
ifneq ($$(COMPOSER_CURDIR),)
################################################################################
################################################################################
endif
################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH) $(BOOTSTRAP_DIR))
########################################

override define HEREDOC_COMPOSER_MK_PUBLISH_BOOTSTRAP_SRC =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(BOOTSTRAP_DIR)))
################################################################################
#$(MARKER)ifneq ($$(COMPOSER_CURDIR),)
################################################################################

override COMPOSER_FILEEXT		:= $(PUBLISH_BOOTSTRAP_FILEEXT)
override COMPOSER_IGNORES		:= *$(PUBLISH_BOOTSTRAP_FILEEXT) *.$(EXTN_HTML)

override c_css				:= $(SPECIAL_VAL)

################################################################################
#$(MARKER)endif
################################################################################
# End Of File
################################################################################
endef

override define HEREDOC_COMPOSER_MK_PUBLISH_BOOTSTRAP_DST =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(BOOTSTRAP_DIR)))
################################################################################
ifneq ($$(COMPOSER_CURDIR),)
################################################################################

override COMPOSER_IGNORES		:= $(addsuffix .*,$(PUBLISH_BOOTSTRAP_IGNORES))

################################################################################
endif
################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH) $(PUBLISH_PAGEDIR))
########################################

override define HEREDOC_COMPOSER_MK_PUBLISH_PAGEDIR =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(PUBLISH_PAGEDIR)))
################################################################################
ifneq ($$(COMPOSER_CURDIR),)
################################################################################
################################################################################
endif
################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_mk ($(PUBLISH) $(PUBLISH_SHOWDIR))
########################################

#> update: FILE.*CSS_THEMES

override define HEREDOC_COMPOSER_MK_PUBLISH_SHOWDIR =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) GNU Make Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(PUBLISH_SHOWDIR)))
################################################################################
ifneq ($$(COMPOSER_CURDIR),)
################################################################################

override COMPOSER_KEEPING		:= $(PUBLISH_KEEPING)

override COMPOSER_TARGETS		:= $(PUBLISH_INDEX).$(EXTN_HTML)
override COMPOSER_IGNORES		:= $(call COMPOSER_CONV,,$(COMPOSER_ART)) $(PUBLISH_INDEX).$(TYPE_PRES)$(COMPOSER_FILEEXT_DEFAULT)

################################################################################$(foreach FILE,$(call CSS_THEMES),\
	$(eval override FTYPE := $(word 1,$(subst ;, ,$(FILE)))) \
	$(eval override THEME := $(word 2,$(subst ;, ,$(FILE)))) \
	$(eval override SFILE := $(word 3,$(subst ;, ,$(FILE)))) \
	$(eval override OVRLY := $(word 4,$(subst ;, ,$(FILE)))) \
	$(eval override TITLE := $(word 5,$(subst ;, ,$(FILE)))) \
	$(eval override DEFLT := $(word 6,$(subst ;, ,$(FILE)))) \
	$(eval override FEXTN := $(if $(filter $(FTYPE),$(TYPE_PRES)),$(EXTN_PRES),$(EXTN_HTML))) \
	$(if $(filter-out $(TOKEN),$(OVRLY)),\
		$(call NEWLINE)$(call NEWLINE)$(call HEREDOC_COMPOSER_MK_PUBLISH_SHOWDIR_TARGET,$(FTYPE),$(THEME),$(OVRLY),$(FEXTN)) \
	) \
)

################################################################################
endif
################################################################################
# End Of File
################################################################################
endef

#> update: Theme:.*Overlay:
#> update: $(1).$(2)+$(3).$(4)
override define HEREDOC_COMPOSER_MK_PUBLISH_SHOWDIR_TARGET =
override COMPOSER_TARGETS += $(1).$(2)+$(3).$(4)
override $(1).$(2)+$(3).$(4) := $(PUBLISH_INDEX)$(if $(filter $(TYPE_PRES),$(1)),.$(TYPE_PRES))$(COMPOSER_FILEEXT_DEFAULT)
override $(1).$(2)+$(3).$(4)$(>)c_css := $(1).$(2)
override $(1).$(2)+$(3).$(4)$(>)c_options := --variable="pagetitle=Theme: $(1).$(2)$(COMMA) Overlay: $(3)"
endef

########################################
## {{{2 Heredoc: composer_yml **
########################################

########################################
### {{{3 Heredoc: composer_yml
########################################

#> update: $(PUBLISH) Pages
#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

#> update: title / date / metalist:*

override define HEREDOC_COMPOSER_YML =
$(_S)################################################################################$(_D)
$(_S)#$(_D) $(_H)$(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration$(_D)
$(_S)################################################################################$(_D)

$(_H)variables$(_D):

$(_S)########################################$(_D)
$(_S)#$(_D) $(_H)$(PUBLISH)$(_D)

  $(_C)title-prefix$(_D):				$(_N)"$(_M)EXAMPLE SITE$(_N)"$(_D)

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-config$(_D):

    $(_C)metadata$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)homepage$(_D):				$(_N)"$(_M)$(COMPOSER_HOMEPAGE)$(_N)"$(_D)
      $(_C)homepage$(_D):				$(_N)"$(_M)$(PUBLISH_OUT_README)$(_N)"$(_D)
      $(_C)description$(_D):			$(_N)"$(_M)$(COMPOSER_METADESC)$(_N)"$(_D)

    $(_C)navbars$(_D):
      $(_C)brand$(_D):				$(_N)"$(_M)LOGO / BRAND$(_N)"$(_D)
      $(_C)search$(_D):
$(_S)#$(MARKER)$(_D)     $(_C)name$(_D):				$(_N)"$(_M)SEARCH$(_N)"$(_D)
        $(_C)name$(_D): $(_N)|$(_D)
          $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)icon search$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
        $(_C)site$(_D):				$(_N)"$(_M)https://duckduckgo.com$(_N)"$(_D)
        $(_C)call$(_D):				$(_N)"$(_M)q$(_N)"$(_D)
        $(_C)form$(_D): $(_N)|$(_D)
          $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)form$(_D) $(_M)sites $(COMPOSER_DOMAIN)$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
          $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)form$(_D) $(_M)ia web$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
          $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)form$(_D) $(_M)kae d$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
          $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)form$(_D) $(_M)ko 1$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
          $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)form$(_D) $(_M)kp -1$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
          $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)form$(_D) $(_M)kv 1$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
          $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)form$(_D) $(_M)kz -1$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)copyright$(_D):			$(_N)"$(_M)COPYRIGHT$(_N)"$(_D)
      $(_C)copyright$(_D): $(_N)|$(_D)
        $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)icon gpl$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
        $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)icon cc-by-nc-nd$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
        $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)icon copyright$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
        $(_M)COPYRIGHT$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)$(COMPOSER_TINYNAME)$(_D):				$(_M)$(PUBLISH_COMPOSER)$(_D)

$(_S)#$(MARKER)$(_D) $(_C)pages$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)css_overlay$(_D):			$(_M)$(PUBLISH_CSS_OVERLAY)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)copy_protect$(_D):			$(_M)$(PUBLISH_COPY_PROTECT)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)header$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_HEADER),,1) $(_N)]$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)footer$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_FOOTER),,1) $(_N)]$(_D)

$(_S)#$(MARKER)$(_D) $(_C)cols$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)break$(_D):				$(_M)$(PUBLISH_COLS_BREAK)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)scroll$(_D):				$(_M)$(PUBLISH_COLS_SCROLL)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)order$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_ORDER)) $(_N)]$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)reorder$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_REORDER)) $(_N)]$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)size$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_SIZE)) $(_N)]$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)resize$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_RESIZE)) $(_N)]$(_D)

$(_S)#$(MARKER)$(_D) $(_C)dates$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)parse$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_DATES_PARSE),,1) $(_N)]$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)display$(_D):				$(_N)"$(_M)$(PUBLISH_DATES_DISPLAY)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)library$(_D):				$(_N)"$(_M)$(PUBLISH_DATES_LIBRARY)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)timezone$(_D):				$(_N)"$(_M)$(PUBLISH_DATES_TIMEZONE)$(_N)"$(_D)

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-helpers$(_D):

$(_S)#$(MARKER)$(_D) $(_C)metainfo$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)display$(_D):				$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METAINFO_DISPLAY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)empty$(_D):				$(_N)"$(_M)$(PUBLISH_METAINFO_EMPTY)$(_N)"$(_D)

    $(_C)metalist$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)$(PUBLISH_METATITL)$(_D):
$(_S)#$(MARKER)$(_D)     $(_C)title$(_D):				$(_N)"$(_M)$(PUBLISH_METATITL_TITLE)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)     $(_C)display$(_D):			$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METATITL_DISPLAY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)     $(_C)empty$(_D):				$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METATITL_EMPTY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)$(PUBLISH_METADESC)$(_D):
$(_S)#$(MARKER)$(_D)     $(_C)title$(_D):				$(_N)"$(_M)$(PUBLISH_METADESC_TITLE)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)     $(_C)display$(_D):			$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METADESC_DISPLAY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)     $(_C)empty$(_D):				$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METADESC_EMPTY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)$(PUBLISH_METADATE)$(_D):
$(_S)#$(MARKER)$(_D)     $(_C)title$(_D):				$(_N)"$(_M)$(PUBLISH_METADATE_TITLE)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)     $(_C)display$(_D):			$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METADATE_DISPLAY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)     $(_C)empty$(_D):				$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METADATE_EMPTY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)$(PUBLISH_METAAUTH)$(_D):
$(_S)#$(MARKER)$(_D)     $(_C)title$(_D):				$(_N)"$(_M)$(PUBLISH_METAAUTH_TITLE)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)     $(_C)display$(_D):			$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METAAUTH_DISPLAY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)     $(_C)empty$(_D):				$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METAAUTH_EMPTY))$(_N)"$(_D)
      $(_M)$(PUBLISH_METATAGS)$(_D):
        $(_C)title$(_D):				$(_N)"$(_M)$(PUBLISH_METATAGS_TITLE)$(_N)"$(_D)
        $(_C)display$(_D):			$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METATAGS_DISPLAY))$(_N)"$(_D)
        $(_C)empty$(_D):				$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_METATAGS_EMPTY))$(_N)"$(_D)

$(_S)#$(MARKER)$(_D) $(_C)readtime$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)display$(_D):				$(_N)"$(_M)$(subst <|>,$(_N)<|>$(_M),$(PUBLISH_READTIME_DISPLAY))$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)wpm$(_D):				$(_M)$(PUBLISH_READTIME_WPM)$(_D)

$(_S)#$(MARKER)$(_D) $(_C)redirect$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)title$(_D):				$(_N)"$(_M)$(PUBLISH_REDIRECT_TITLE)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)display$(_D):				$(_N)"$(_M)$(PUBLISH_REDIRECT_DISPLAY)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)exclude$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(PUBLISH_REDIRECT_EXCLUDE),,1) $(_N)]$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)time$(_D):				$(_M)$(PUBLISH_REDIRECT_TIME)$(_D)

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-library$(_D):

    $(_C)folder$(_D):
      $(_C)name$(_D):				$(_N)"$(_M)$(LIBRARY_FOLDER)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)auto_update$(_D):			$(_M)$(LIBRARY_AUTO_UPDATE)$(_D)

$(_S)#$(MARKER)$(_D) $(_C)pages$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)append$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(LIBRARY_APPEND),,1) $(_N)]$(_D)

$(_S)#$(MARKER)$(_D) $(_C)digest$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)title$(_D):				$(_N)"$(_M)$(LIBRARY_DIGEST_TITLE)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)continue$(_D):				$(_N)"$(_M)$(LIBRARY_DIGEST_CONTINUE)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)permalink$(_D):			$(_N)"$(_M)$(LIBRARY_DIGEST_PERMALINK)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)chars$(_D):				$(_M)$(LIBRARY_DIGEST_CHARS)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)count$(_D):				$(_M)$(LIBRARY_DIGEST_COUNT)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)expanded$(_D):				$(_M)$(LIBRARY_DIGEST_EXPANDED)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)spacer$(_D):				$(_M)$(LIBRARY_DIGEST_SPACER)$(_D)

$(_S)#$(MARKER)$(_D) $(_C)lists$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)expanded$(_D):				$(_M)$(LIBRARY_LISTS_EXPANDED)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)spacer$(_D):				$(_M)$(LIBRARY_LISTS_SPACER)$(_D)

$(_S)#$(MARKER)$(_D) $(_C)sitemap$(_D):
$(_S)#$(MARKER)$(_D)   $(_C)title$(_D):				$(_N)"$(_M)$(LIBRARY_SITEMAP_TITLE)$(_N)"$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)exclude$(_D):				$(_N)[$(_D) $(call COMPOSER_YML_ARRAY,$(LIBRARY_SITEMAP_EXCLUDE),,1) $(_N)]$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)expanded$(_D):				$(_M)$(LIBRARY_SITEMAP_EXPANDED)$(_D)
$(_S)#$(MARKER)$(_D)   $(_C)spacer$(_D):				$(_M)$(LIBRARY_SITEMAP_SPACER)$(_D)

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-nav-top$(_D):

    $(_M)MENU$(_D):
      - $(_M)MAIN$(_D):				$(_E)$(PUBLISH_CMD_ROOT)/$(word 1,$(PUBLISH_FILES))$(_D)
      - $(_M)PAGES$(_D):
        - $(_M)$(COMPOSER_BASENAME) $(OUT_README)$(_D):		$(_E)$(PUBLISH_OUT_README)$(_D)
        - $(_C)spacer$(_D)
        - $(_M)$(PUBLISH_PAGE_1_NAME)$(_D):
          - $(_C)$(MENU_SELF)$(_D):				$(_E)$(PUBLISH_CMD_ROOT)/$(word 1,$(PUBLISH_FILES))$(_D)
          - $(_M)$(PUBLISH_PAGE_2_NAME)$(_D):		$(_E)$(PUBLISH_CMD_ROOT)/$(word 2,$(PUBLISH_FILES))$(_D)
          - $(_M)$(PUBLISH_PAGE_3_NAME)$(_D):		$(_E)$(PUBLISH_CMD_ROOT)/$(word 3,$(PUBLISH_FILES))$(_D)
          - $(_M)$(PUBLISH_PAGE_4_NAME)$(_D):		$(_E)$(PUBLISH_CMD_ROOT)/$(word 4,$(PUBLISH_FILES))$(_D)
          - $(_M)$(PUBLISH_PAGE_5_NAME)$(_D):		$(_E)$(PUBLISH_CMD_ROOT)/$(word 5,$(PUBLISH_FILES))$(_D)
        - $(_M)$(PUBLISH_PAGE_EXAMPLE_NAME)$(_D):
          - $(_C)$(MENU_SELF)$(_D):				$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_EXAMPLE).$(EXTN_HTML)$(_D)
          - $(_M)$(PUBLISH_PAGE_PAGEDIR_NAME)$(_D):		$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_PAGEDIR).$(EXTN_HTML)$(_D)
          - $(_M)$(PUBLISH_PAGE_PAGEONE_NAME)$(_D):		$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_PAGEONE).$(EXTN_HTML)$(_D)
          - $(_M)$(PUBLISH_PAGE_SHOWDIR_NAME)$(_D):		$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX).$(EXTN_HTML)$(_D)
        - $(_M)$(PUBLISH_PAGE_LIBRARY_NAME)$(_D):
          - $(_C)$(MENU_SELF)$(_D):				$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY)/$(call PUBLISH_LIBRARY_ITEM,digest)$(_D)
          - $(_M)$(PUBLISH_PAGE_LIBRARY_NAME_ALT)$(_D):	$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY_ALT)/$(call PUBLISH_LIBRARY_ITEM,digest)$(_D)
          - $(_M)$(PUBLISH_PAGE_SITEMAP_NAME)$(_D):	$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_SITEMAP).$(EXTN_HTML)$(_D)
$(_S)#$(MARKER)$(_D)       - $(_M)$(PUBLISH_PAGE_INCLUDE_NAME)$(_D):	$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_INCLUDE).$(EXTN_HTML)$(_D)
$(_S)#$(MARKER)$(_D)       - $(_M)$(PUBLISH_PAGE_INCLUDE_NAME_ALT)$(_D):	$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_INCLUDE_ALT).$(EXTN_HTML)$(_D)
$(_S)#$(MARKER)$(_D)       - $(_M)$(PUBLISH_PAGE_SITEMAP_NAME_ALT)$(_D):	$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_SITEMAP_ALT).$(EXTN_HTML)$(_D)
    $(_M)CONTENTS$(_D):
      - $(_M)CONTENTS$(_D):
        - $(_C)contents$(_D)
$(_S)#$(MARKER)$(_D)     - $(_C)contents$(_D) $(_M)$(DEPTH_MAX)$(_D)
$(_S)#$(MARKER)$(_D)     - $(_C)contents$(_D) $(_M)$(SPECIAL_VAL)$(_D)
    $(_M)SPACE$(_D):
      - $(_C)spacer$(_D)
    $(_M)LIBRARY$(_D):
      - $(_M)DATES$(_D):
        - $(_C)library$(_D) $(_M)$(PUBLISH_METADATE)$(if $(1), $(SPECIAL_VAL))$(_D)
      - $(_M)AUTHORS$(_D):
        - $(_C)library$(_D) $(_M)$(PUBLISH_METAAUTH)$(if $(1), $(SPECIAL_VAL))$(_D)
      - $(_M)TAGS$(_D):
        - $(_C)library$(_D) $(_M)$(PUBLISH_METATAGS)$(if $(1), $(SPECIAL_VAL))$(_D)

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-nav-bottom$(_D):

    $(_M)PATH$(_D):
      - $(_M)SITEMAP$(_D):			$(_E)$(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY)/$(call PUBLISH_LIBRARY_ITEM,sitemap)$(_D)
    $(_M)INFO$(_D):
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METATITL)$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METADESC)$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METADATE)$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METAAUTH)$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METATAGS)$(_D)

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-nav-left$(_D):

    $(_M)BEGIN$(_D):
    $(_M)MENU$(_D):
      - $(_C)fold-begin$(_D) $(_M)$(SPECIAL_VAL) . $(SPECIAL_VAL) LEFT FOLD$(_D)
      - $(_C)$(MENU_SELF)$(_D): $(_N)|$(_D)
          * ITEM 1
          * ITEM 2
          * ITEM 3
      - $(_C)fold-end$(_D)
    $(_M)MIDDLE$(_D):
      - $(_C)spacer$(_D)
    $(_M)TEXT$(_D):
      - $(_C)box-begin$(_D) $(_M)$(SPECIAL_VAL) LEFT BOX$(_D)
      - $(_C)$(MENU_SELF)$(_D): $(_N)|$(_D)
          LEFT TEXT
      - $(_C)box-end$(_D)
    $(_M)SPACE$(_D):
      - $(_C)spacer$(_D)
    $(_M)CONTENTS$(_D):
      - $(_C)box-begin$(_D) $(_M)$(SPECIAL_VAL) CONTENTS$(_D)
      - $(_C)metainfo$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METATITL)$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METADESC)$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METADATE)$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METAAUTH)$(_D)
      - $(_C)metalist$(_D) $(_M)$(PUBLISH_METATAGS)$(_D)
      - $(_C)contents$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)contents$(_D) $(_M)$(DEPTH_MAX)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)contents$(_D) $(_M)$(SPECIAL_VAL)$(_D)
      - $(_C)readtime$(_D)
      - $(_C)box-end$(_D)
    $(_M)END$(_D):

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-nav-right$(_D):

    $(_M)BEGIN$(_D):
    $(_M)MENU$(_D):
      - $(_C)fold-begin$(_D) $(_M)$(SPECIAL_VAL) . $(SPECIAL_VAL) RIGHT FOLD$(_D)
      - $(_C)$(MENU_SELF)$(_D): $(_N)|$(_D)
          * ITEM 1
          * ITEM 2
          * ITEM 3
      - $(_C)fold-end$(_D)
    $(_M)MIDDLE$(_D):
      - $(_C)spacer$(_D)
    $(_M)TEXT$(_D):
      - $(_C)box-begin$(_D) $(_M)$(SPECIAL_VAL) RIGHT BOX$(_D)
      - $(_C)$(MENU_SELF)$(_D): $(_N)|$(_D)
          RIGHT TEXT
      - $(_C)box-end$(_D)
    $(_M)SPACE$(_D):
      - $(_C)spacer$(_D)
    $(_M)LIBRARY$(_D):
      - $(_C)fold-begin group$(_D) $(_M)library$(_D)
      - $(_C)fold-begin$(_D) $(_M)$(SPECIAL_VAL) $(SPECIAL_VAL) library DATES$(_D)
      - $(_C)library$(_D) $(_M)$(PUBLISH_METADATE)$(if $(1), $(SPECIAL_VAL))$(_D)
      - $(_C)fold-end$(_D)
      - $(_C)fold-begin$(_D) $(_M)$(SPECIAL_VAL) $(SPECIAL_VAL) library AUTHORS$(_D)
      - $(_C)library$(_D) $(_M)$(PUBLISH_METAAUTH)$(if $(1), $(SPECIAL_VAL))$(_D)
      - $(_C)fold-end$(_D)
      - $(_C)fold-begin$(_D) $(_M)$(SPECIAL_VAL) . library TAGS$(_D)
      - $(_C)library$(_D) $(_M)$(PUBLISH_METATAGS)$(if $(1), $(SPECIAL_VAL))$(_D)
      - $(_C)fold-end$(_D)
      - $(_C)fold-end group$(_D)
    $(_M)END$(_D):

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-info-top$(_D):

    $(_M)TEXT$(_D):
      - $(_C)$(MENU_SELF)$(_D): $(_N)|$(_D)
          TOP TEXT
    $(_M)INFO$(_D):
$(_S)#$(MARKER)$(_D)   - $(_C)metainfo$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METATITL)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METADESC)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METADATE)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METAAUTH)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METATAGS)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)readtime$(_D)
    $(_M)ICON$(_D):
      - $(_C)icon github$(_D) $(_M)$(COMPOSER_REPOPAGE) $(COMPOSER_TECHNAME)$(_D)
$(if $(1),   ,$(_S)#$(MARKER)$(_D))   - $(_C)$(MENU_SELF)$(_D): $(_N)|$(_D)
$(if $(1),   ,$(_S)#$(MARKER)$(_D))       $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)icon gpl$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
$(if $(1),   ,$(_S)#$(MARKER)$(_D))       $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)icon cc-by-nc-nd$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)
$(if $(1),   ,$(_S)#$(MARKER)$(_D))       $(_N)$(PUBLISH_CMD_BEG)$(_D) $(_C)icon copyright$(_D) $(_N)$(PUBLISH_CMD_END)$(_D)

$(_S)########################################$(_D)
  $(_H)$(PUBLISH)-info-bottom$(_D):

    $(_M)TEXT$(_D):
      - $(_C)$(MENU_SELF)$(_D): $(_N)|$(_D)
          BOTTOM TEXT
    $(_M)INFO$(_D):
$(_S)#$(MARKER)$(_D)   - $(_C)metainfo$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METATITL)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METADESC)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METADATE)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METAAUTH)$(_D)
$(_S)#$(MARKER)$(_D)   - $(_C)metalist$(_D) $(_M)$(PUBLISH_METATAGS)$(_D)
      - $(_C)readtime$(_D)
    $(_M)ICON$(_D):

$(_S)################################################################################$(_D)
$(_S)#$(_D) $(_H)End Of File$(_D)
$(_S)################################################################################$(_D)
endef

########################################
### {{{3 Heredoc: composer_yml ($(OUT_README))
########################################

#> update: COMPOSER_TARGETS.*=

#> magic token!
override define HEREDOC_COMPOSER_YML_README_HACK =
	$(SED) -i \
		-e "s|([>])$(COMPOSER_BASENAME)[[:space:]]+|\1|g"
endef

override define HEREDOC_COMPOSER_YML_README =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(OUT_README))
################################################################################

variables:

########################################

  $(PUBLISH)-config:

    metadata:
      homepage:				"$(COMPOSER_HOMEPAGE)"
      description:			"$(COMPOSER_METADESC)"

    navbars:
      brand:				"$(COMPOSER_TECHNAME)"
      copyright: |
        $(PUBLISH_CMD_BEG) icon gpl $(OUT_LICENSE).$(EXTN_HTML) $(PUBLISH_CMD_END)
        $(COPYRIGHT_SHORT)

    cols:
      break:				md
      size:				[ 4, 8, $(SPECIAL_VAL) ]
      resize:				[ $(SPECIAL_VAL), 12, $(SPECIAL_VAL) ]

########################################

  $(PUBLISH)-nav-top:
    MENU:
      - $(OUT_README): $(OUT_README).$(PUBLISH).$(EXTN_HTML)
      - $(OUT_LICENSE): $(OUT_LICENSE).$(EXTN_HTML)
      - Formats:
        - Example Website: $(call COMPOSER_CONV,,$(PUBLISH_ROOT))/$(word 1,$(PUBLISH_FILES))
        - spacer
        - $(OUT_README).$(PUBLISH).$(EXTN_HTML): $(OUT_README).$(PUBLISH).$(EXTN_HTML)
        - $(OUT_README).$(EXTN_HTML): $(OUT_README).$(EXTN_HTML)
        - $(OUT_README).$(EXTN_LPDF): $(OUT_README).$(EXTN_LPDF)
        - $(OUT_README).$(EXTN_EPUB): $(OUT_README).$(EXTN_EPUB)
        - $(OUT_README).$(EXTN_PRES): $(OUT_README).$(EXTN_PRES)
        - $(OUT_README).$(EXTN_DOCX): $(OUT_README).$(EXTN_DOCX)
#$(MARKER)     - $(OUT_README).$(EXTN_PPTX): $(OUT_README).$(EXTN_PPTX)
#$(MARKER)     - $(OUT_README).$(EXTN_TEXT): $(OUT_README).$(EXTN_TEXT)
#$(MARKER)     - $(OUT_README).$(EXTN_LINT): $(OUT_README).$(EXTN_LINT)
    SPACE:
      - spacer
    CONTENTS:
      - contents

  $(PUBLISH)-nav-left:
    MENU:
      - box-begin $(SPECIAL_VAL) Formats
      - $(MENU_SELF): |
          * [Example Website]($(call COMPOSER_CONV,,$(PUBLISH_ROOT))/$(word 1,$(PUBLISH_FILES)))
      - spacer
      - $(MENU_SELF): |
          * [$(OUT_README).$(PUBLISH).$(EXTN_HTML)]($(OUT_README).$(PUBLISH).$(EXTN_HTML))
          * [$(OUT_README).$(EXTN_HTML)]($(OUT_README).$(EXTN_HTML))
          * [$(OUT_README).$(EXTN_LPDF)]($(OUT_README).$(EXTN_LPDF))
          * [$(OUT_README).$(EXTN_EPUB)]($(OUT_README).$(EXTN_EPUB))
          * [$(OUT_README).$(EXTN_PRES)]($(OUT_README).$(EXTN_PRES))
          * [$(OUT_README).$(EXTN_DOCX)]($(OUT_README).$(EXTN_DOCX))
#$(MARKER)       * [$(OUT_README).$(EXTN_PPTX)]($(OUT_README).$(EXTN_PPTX))
#$(MARKER)       * [$(OUT_README).$(EXTN_TEXT)]($(OUT_README).$(EXTN_TEXT))
#$(MARKER)       * [$(OUT_README).$(EXTN_LINT)]($(OUT_README).$(EXTN_LINT))
      - box-end
    SPACE:
      - spacer
    CONTENTS:
      - box-begin $(SPECIAL_VAL) Contents
      - contents
      - box-end
    TAGLINE:
      - $(MENU_SELF): "$(COMPOSER_TAGLINE)"

  $(PUBLISH)-info-top:
    ICON:
      - icon github $(COMPOSER_REPOPAGE) $(COMPOSER_TECHNAME)

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(LIBRARY_FOLDER))
########################################

override define HEREDOC_COMPOSER_YML_PUBLISH_LIBRARY =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(PUBLISH_LIBRARY)))
################################################################################

variables:

########################################

  $(PUBLISH)-config:
    pages:
      header:				$(1)
      footer:				$(KEY_NULL)

########################################

  $(PUBLISH)-nav-top:
    CONTENTS:
      - CONTENTS:
        - contents $(SPECIAL_VAL)

  $(PUBLISH)-nav-left:
    CONTENTS:
      - box-begin $(SPECIAL_VAL) CONTENTS
      - contents $(SPECIAL_VAL)
      - box-end

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(TESTING))
########################################

override define HEREDOC_COMPOSER_YML_PUBLISH_TESTING =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(TESTING))
################################################################################

variables:

########################################

  site-nav-top:
    CONTENTS:				$(KEY_NULL)
    LIBRARY:				$(KEY_NULL)

  site-nav-bottom:
    INFO:				$(KEY_NULL)

  site-nav-left:
    CONTENTS:				$(KEY_NULL)
    LIBRARY:				$(KEY_NULL)

  site-nav-right:
    CONTENTS:				$(KEY_NULL)
    LIBRARY:				$(KEY_NULL)

  site-info-top:
    INFO:				$(KEY_NULL)

  site-info-bottom:
    INFO:				$(KEY_NULL)

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(EXAMPLE))
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define HEREDOC_COMPOSER_YML_PUBLISH_EXAMPLE =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(EXAMPLE))
################################################################################

variables:

########################################

  $(PUBLISH)-library:
    folder:
      name:				"$(notdir $(PUBLISH_LIBRARY))"
      auto_update:			$(if $(COMPOSER_DEBUGIT),$(KEY_NULL),$(LIBRARY_AUTO_UPDATE$(if $(1),_MOD)))
$(if $(1),$(call HEREDOC_COMPOSER_YML_PUBLISH_EXAMPLE_TESTING)$(call NEWLINE))
################################################################################
# End Of File
################################################################################
endef

override define HEREDOC_COMPOSER_YML_PUBLISH_EXAMPLE_TESTING =
    digest:
      chars:				$(LIBRARY_DIGEST_CHARS_MOD)
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(NOTHING))
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define HEREDOC_COMPOSER_YML_PUBLISH_NOTHING =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(NOTHING))
################################################################################

$(if $(1),$(call HEREDOC_COMPOSER_YML_PUBLISH_NOTHING_TESTING),$(call COMPOSER_YML_DATA_SKEL))

########################################

#$(MARKER)metalist: {$(subst $(call NEWLINE),$(call NEWLINE)#$(MARKER),$(call COMPOSER_YML_DATA_SKEL_METALIST))
#$(MARKER)}

################################################################################
# End Of File
################################################################################
endef

override define HEREDOC_COMPOSER_YML_PUBLISH_NOTHING_TESTING =
variables:

########################################

  $(PUBLISH)-config:
    "$(TESTING)":				"$(TESTING)"
  $(PUBLISH)-helpers:
    "$(TESTING)":				"$(TESTING)"
  $(PUBLISH)-library:
    "$(TESTING)":				"$(TESTING)"
    folder:
      name:				"$(NOTHING)"
      auto_update:			$(KEY_NULL)
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(CONFIGS))
########################################

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

override define HEREDOC_COMPOSER_YML_PUBLISH_CONFIGS =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(CONFIGS))
################################################################################

variables:

########################################

  $(PUBLISH)-config:
#$(MARKER) metadata:
#$(MARKER)   homepage:				$(KEY_NULL)
#$(MARKER)   description:			$(KEY_NULL)
    navbars:
#$(MARKER)   brand:				$(KEY_NULL)
#$(MARKER)   search:
#$(MARKER)     name:				$(KEY_NULL)
#$(MARKER)     site:				$(KEY_NULL)
#$(MARKER)     call:				$(KEY_NULL)
#$(MARKER)     form:				$(KEY_NULL)
#$(MARKER)   copyright:			$(KEY_NULL)
      $(COMPOSER_TINYNAME):				$(PUBLISH_COMPOSER$(if $(1),_MOD,_ALT))
    pages:
      css_overlay:			$(PUBLISH_CSS_OVERLAY$(if $(1),_MOD,_ALT))
      copy_protect:			$(PUBLISH_COPY_PROTECT$(if $(1),_MOD,_ALT))
      header:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_HEADER$(if $(1),_MOD,_ALT)),1,1) ]
      footer:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_FOOTER$(if $(1),_MOD,_ALT)),1,1) ]
    cols:
      break:				$(PUBLISH_COLS_BREAK$(if $(1),_MOD,_ALT))
      scroll:				$(PUBLISH_COLS_SCROLL$(if $(1),_MOD,_ALT))
      order:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_ORDER$(if $(1),_MOD,_ALT)),1) ]
      reorder:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_REORDER$(if $(1),_MOD,_ALT)),1) ]
      size:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_SIZE$(if $(1),_MOD,_ALT)),1) ]
      resize:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_COLS_RESIZE$(if $(1),_MOD,_ALT)),1) ]
    dates:
      parse:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_DATES_PARSE$(if $(1),_MOD,_ALT)),1,1) ]
      display:				"$(PUBLISH_DATES_DISPLAY$(if $(1),_MOD,_ALT))"
      library:				"$(PUBLISH_DATES_LIBRARY$(if $(1),_MOD,_ALT))"
      timezone:				"$(PUBLISH_DATES_TIMEZONE$(if $(1),_MOD,_ALT))"

########################################

  $(PUBLISH)-helpers:
    metainfo:
      display:				"$(PUBLISH_METAINFO_DISPLAY$(if $(1),_MOD,_ALT))"
      empty:				"$(PUBLISH_METAINFO_EMPTY$(if $(1),_MOD,_ALT))"
    metalist:
      $(PUBLISH_METATITL):
        title:				"$(PUBLISH_METATITL_TITLE$(if $(1),_MOD,_ALT))"
        display:			"$(PUBLISH_METATITL_DISPLAY$(if $(1),_MOD,_ALT))"
        empty:				"$(PUBLISH_METATITL_EMPTY$(if $(1),_MOD,_ALT))"
      $(PUBLISH_METADESC):
        title:				"$(PUBLISH_METADESC_TITLE$(if $(1),_MOD,_ALT))"
        display:			"$(PUBLISH_METADESC_DISPLAY$(if $(1),_MOD,_ALT))"
        empty:				"$(PUBLISH_METADESC_EMPTY$(if $(1),_MOD,_ALT))"
      $(PUBLISH_METADATE):
        title:				"$(PUBLISH_METADATE_TITLE$(if $(1),_MOD,_ALT))"
        display:			"$(PUBLISH_METADATE_DISPLAY$(if $(1),_MOD,_ALT))"
        empty:				"$(PUBLISH_METADATE_EMPTY$(if $(1),_MOD,_ALT))"
      $(PUBLISH_METAAUTH):
        title:				"$(PUBLISH_METAAUTH_TITLE$(if $(1),_MOD,_ALT))"
        display:			"$(PUBLISH_METAAUTH_DISPLAY$(if $(1),_MOD,_ALT))"
        empty:				"$(PUBLISH_METAAUTH_EMPTY$(if $(1),_MOD,_ALT))"
      $(PUBLISH_METATAGS):
        title:				"$(PUBLISH_METATAGS_TITLE$(if $(1),_MOD,_ALT))"
        display:			"$(PUBLISH_METATAGS_DISPLAY$(if $(1),_MOD,_ALT))"
        empty:				"$(PUBLISH_METATAGS_EMPTY$(if $(1),_MOD,_ALT))"
    readtime:
      display:				"$(PUBLISH_READTIME_DISPLAY$(if $(1),_MOD,_ALT))"
      wpm:				$(PUBLISH_READTIME_WPM$(if $(1),_MOD,_ALT))
    redirect:
      title:				"$(PUBLISH_REDIRECT_TITLE$(if $(1),_MOD,_ALT))"
      display:				"$(PUBLISH_REDIRECT_DISPLAY$(if $(1),_MOD,_ALT))"
      exclude:				[ $(call COMPOSER_YML_ARRAY,$(PUBLISH_REDIRECT_EXCLUDE$(if $(1),_MOD,_ALT)),1,1) ]
      time:				$(PUBLISH_REDIRECT_TIME$(if $(1),_MOD,_ALT))

########################################

  $(PUBLISH)-library:
    folder:
      name:				"$(notdir $(PUBLISH_LIBRARY_ALT))"
      auto_update:			$(if $(COMPOSER_DEBUGIT),$(KEY_NULL),$(LIBRARY_AUTO_UPDATE$(if $(1),_MOD,_ALT)))
    pages:
      append:				[ $(call COMPOSER_YML_ARRAY,$(LIBRARY_APPEND$(if $(1),_MOD,_ALT)),1,1) ]
    digest:
      title:				"$(LIBRARY_DIGEST_TITLE$(if $(1),_MOD,_ALT))"
      continue:				"$(LIBRARY_DIGEST_CONTINUE$(if $(1),_MOD,_ALT))"
      permalink:			"$(LIBRARY_DIGEST_PERMALINK$(if $(1),_MOD,_ALT))"
      chars:				$(LIBRARY_DIGEST_CHARS$(if $(1),_MOD,_ALT))
      count:				$(LIBRARY_DIGEST_COUNT$(if $(1),_MOD,_ALT))
      expanded:				$(LIBRARY_DIGEST_EXPANDED$(if $(1),_MOD,_ALT))
      spacer:				$(LIBRARY_DIGEST_SPACER$(if $(1),_MOD,_ALT))
    lists:
      expanded:				$(LIBRARY_LISTS_EXPANDED$(if $(1),_MOD,_ALT))
      spacer:				$(LIBRARY_LISTS_SPACER$(if $(1),_MOD,_ALT))
    sitemap:
      title:				"$(LIBRARY_SITEMAP_TITLE$(if $(1),_MOD,_ALT))"
      exclude:				[ $(call COMPOSER_YML_ARRAY,$(LIBRARY_SITEMAP_EXCLUDE$(if $(1),_MOD,_ALT)),1,1) ]
      expanded:				$(LIBRARY_SITEMAP_EXPANDED$(if $(1),_MOD,_ALT))
      spacer:				$(LIBRARY_SITEMAP_SPACER$(if $(1),_MOD,_ALT))

########################################

#WORKING:FIX:TESTING:CLISTVAR
#	add a test for library metatitle entries

  $(PUBLISH)-nav-top:
    LIBRARY:				$(KEY_NULL)
    CHAINED:
      - CHAINED:			'#'

  $(PUBLISH)-nav-bottom:
    PATH:
      - SITEMAP:			$(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY_ALT)/$(call PUBLISH_LIBRARY_ITEM,sitemap)
    CHAINED:
      - CHAINED:			'#'

  $(PUBLISH)-nav-left:
    BEGIN:
      - row-begin
      - column-begin col-$(PUBLISH_COLS_BREAK$(if $(1),_MOD,_ALT))-2 col-6
    MIDDLE:
      - column-end
      - column-begin col-$(PUBLISH_COLS_BREAK$(if $(1),_MOD,_ALT))-2 col-6
    SPACE:
      - column-end
      - column-begin col-$(PUBLISH_COLS_BREAK$(if $(1),_MOD,_ALT))-6 col-10
    END:
      - column-end
      - row-end
    CHAINED:
      - $(MENU_SELF): '[CHAINED](#)'

  $(PUBLISH)-nav-right:
    BEGIN:
      - row-begin
      - column-begin col-$(PUBLISH_COLS_BREAK$(if $(1),_MOD,_ALT))-12 col-6
    MIDDLE:
      - spacer
    SPACE:
      - column-end
      - column-begin col-$(PUBLISH_COLS_BREAK$(if $(1),_MOD,_ALT))-12 col-6
    END:
      - column-end
      - row-end
    CHAINED:
      - $(MENU_SELF): '[CHAINED](#)'

  $(PUBLISH)-info-top:
    CHAINED:
      - $(MENU_SELF): '[CHAINED](#)'

  $(PUBLISH)-info-bottom:
    CHAINED:
      - $(MENU_SELF): '[CHAINED](#)'

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(PANDOC_DIR))
########################################

override define HEREDOC_COMPOSER_YML_PUBLISH_PANDOC_DIR =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(PANDOC_DIR)))
################################################################################

variables:

########################################

  $(PUBLISH)-config:
    pages:
      header:				$(PUBLISH_CMD_ROOT)/$(word 4,$(PUBLISH_DIRS))/$(PUBLISH_FILE_HEADER)

########################################

  $(PUBLISH)-nav-top:
    CONTENTS:
      - CONTENTS:
        - contents 2

  $(PUBLISH)-nav-left:
    CONTENTS:
      - box-begin $(SPECIAL_VAL) CONTENTS
      - metainfo
      - metalist $(PUBLISH_METATITL)
      - metalist $(PUBLISH_METADESC)
      - metalist $(PUBLISH_METADATE)
      - metalist $(PUBLISH_METAAUTH)
      - metalist $(PUBLISH_METATAGS)
      - contents 3
      - readtime
      - box-end

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(BOOTSTRAP_DIR))
########################################

override define HEREDOC_COMPOSER_YML_PUBLISH_BOOTSTRAP_SRC =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(BOOTSTRAP_DIR)))
################################################################################

variables: {}

################################################################################
# End Of File
################################################################################
endef

override define HEREDOC_COMPOSER_YML_PUBLISH_BOOTSTRAP_DST =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(BOOTSTRAP_DIR)))
################################################################################

variables:

########################################

  $(PUBLISH)-config:
    pages:
      css_overlay:			$(KEY_NULL)
      header:				$(PUBLISH_CMD_ROOT)/$(notdir $(BOOTSTRAP_DIR))/$(PUBLISH_FILE_HEADER)

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(PUBLISH_PAGEDIR))
########################################

override define HEREDOC_COMPOSER_YML_PUBLISH_PAGEDIR =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(PUBLISH_PAGEDIR)))
################################################################################

variables: {}

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: composer_yml ($(PUBLISH) $(PUBLISH_SHOWDIR))
########################################

override define HEREDOC_COMPOSER_YML_PUBLISH_SHOWDIR =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(PUBLISH) $(DIVIDE) $(notdir $(PUBLISH_SHOWDIR))$(if $(1), $(MARKER) $(1)))
################################################################################

variables:

########################################

  $(PUBLISH)-config:
    pages:
      css_overlay:			$(if $(1),$(1),$(PUBLISH_CSS_OVERLAY))

################################################################################
# End Of File
################################################################################
endef

########################################
## {{{2 Heredoc: custom_$(PUBLISH)_sh
########################################

override define HEREDOC_CUSTOM_PUBLISH_SH =
#!$(BASH)
# $(patsubst filetype=%,filetype=sh,$(patsubst foldlevel=%,foldlevel=2,$(subst \,\\,$(VIM_OPTIONS))))
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) $(notdir $(CUSTOM_PUBLISH_SH))
################################################################################

set -e

########################################
### {{{3 Globals
########################################
$(foreach FILE,$(PUBLISH_SH_GLOBAL),$(call NEWLINE)$(if $(filter $(TOKEN),$(FILE)),,$(FILE)="$($(FILE))"))

########################################
### {{{3 Variables
########################################
$(foreach FILE,$(PUBLISH_SH_LOCAL),$(call NEWLINE)$(if $(filter $(TOKEN),$(FILE)),,$(FILE)="$${$(FILE)}"))

########################################
### {{{3 Arguments
########################################

DIGEST_MARKDOWN=
if [ "$${1}" = "$${MENU_SELF}" ]; then
	DIGEST_MARKDOWN="$${SPECIAL_VAL}"
	shift
fi

########################################
### {{{3 Files
########################################

COMPOSER_FILE="$${COMPOSER_FILE}"

COMPOSER_FILES=()

################################################################################
### {{{3 Functions (Global)
################################################################################

########################################
#### {{{4 COMPOSER_YML_DATA_VAL
########################################

#> update: COMPOSER_YML_DATA_VAL

# 1 option

#>	if [ -n "$${DIGEST_MARKDOWN}" ]; then
function COMPOSER_YML_DATA_VAL {
	$${ECHO} "$${COMPOSER_YML_DATA}" \\
		| $${YQ_WRITE} ".variables.$(PUBLISH)-$${@}" \\
		| COMPOSER_YML_DATA_PARSE
	return 0
}

########################################
#### {{{4 COMPOSER_YML_DATA_PARSE
########################################

#> update: COMPOSER_YML_DATA_PARSE
#> update: join(.*)

# 1 root path				$${SPECIAL_VAL} = absolute || relative || null
# 2 join separator
# 3 output filters			$${@:3} = $${3}++

function COMPOSER_YML_DATA_PARSE {
	eval $${SED} \\
		-e "/^$$/d" \\
		-e "/^[{[][]}]$$/d" \\
		-e "/^.*[\"\'][\"\'].*[:].*[{[][]}].*$$/d" \\
		-e "/^$${KEY_NULL}$$/d" \\
		$$(for FILE in $${@:3}; do
			$${ECHO} " -e '/^$${FILE}$$/d'"
		done) \\
	| if [ -n "$${2}" ]; then
		$${YQ_WRITE} "[] + . | join(\"$${2}\")"
	else
		$${CAT}
	fi \\
	| eval $${SED} \\
		-e "/^$${KEY_NULL}$$/d" \\
		$$(for FILE in $${@:3}; do
			$${ECHO} " -e '/^$${FILE}$$/d'"
		done) \\
		| if [ -n "$${DIGEST_MARKDOWN}" ]; then
			$${CAT}
		elif [ "$${1}" = "$${SPECIAL_VAL}" ]; then
			$${SED} \\
				-e "s|$${PUBLISH_CMD_ROOT}|$${COMPOSER_ROOT}|g"
		elif [ -n "$${1}" ]; then
			$${SED} \\
				-e "s|$${PUBLISH_CMD_ROOT}|$${COMPOSER_ROOT_PATH}|g" \\
				-e "s|$${COMPOSER_ROOT_REGEX}|$${COMPOSER_ROOT_PATH}|g"
		else
			$${CAT}
		fi
	return 0
}

########################################
#### {{{4 $(HELPOUT)-$(TARGETS)-format
########################################

#> update: $(HELPOUT)-$(TARGETS)-format

# 1 text

#>	if [ -n "$${DIGEST_MARKDOWN}" ]; then
function $(HELPOUT)-$(TARGETS)-format {
	$${ECHO} "$${@}" \\
	| $${TR} 'A-Z' 'a-z' \\
	| $${SED} \\
		-e "s|-|DASH|g" \\
		-e "s|_|UNDER|g" \\
	| $${SED} \\
		-e "s|[[:punct:]]||g" \\
		-e "s|[[:space:]]|-|g" \\
	| $${SED} \\
		-e "s|DASH|-|g" \\
		-e "s|UNDER|_|g"
	return 0
}

########################################
#### {{{4 $(PUBLISH)-marker
########################################

# 1 name
# 2 action
# 3 text				$${@:3} = $${3}++

#>	if [ -n "$${DIGEST_MARKDOWN}" ]; then
function $(PUBLISH)-marker {
	$${ECHO} "<!-- $${1} $${DIVIDE} $${2} $${MARKER}$$(
		if [ -n "$${3}" ]; then
			$${ECHO} " $${@:3}" \\
			| $${SED} "s|$${COMPOSER_ROOT_REGEX}|$${EXPAND}|g"
		fi
	) -->\\n"
	return 0
}

########################################
#### {{{4 $(PUBLISH)-error
########################################

# 1 name
# 2 action				$${@:2} = $${2}++
# 3 text				$${@:2} = $${2}++

#>	if [ -n "$${DIGEST_MARKDOWN}" ]; then
function $(PUBLISH)-error {
	$${ECHO} "$${MARKER} ERROR [$${0/#*\/}] ($${1}):$$(
		if [ -n "$${2}" ]; then
			$${ECHO} " $${@:2}" \\
			| $${SED} "s|$${COMPOSER_ROOT_REGEX}|$${EXPAND}|g"
		fi
	)\\n" >&2
	return 0
}

########################################
#### {{{4 $(PUBLISH)-parse
########################################

# 1 icon || form

#>	if [ -n "$${DIGEST_MARKDOWN}" ]; then
function $(PUBLISH)-parse {
	while read -r FILE; do
		if [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^$${PUBLISH_CMD_BEG} $${1}/p")" ]; then
#>			FILE="$$($${ECHO} "$${FILE}" | $${SED} "s|^$${PUBLISH_CMD_BEG} (.+) $${PUBLISH_CMD_END}$$|\\1|g")"
			FILE="$${FILE/#$${PUBLISH_CMD_BEG} }"
			FILE="$${FILE/% $${PUBLISH_CMD_END}}"
			$(PUBLISH)-$${FILE} || return 1
		else
			$${ECHO} "$${FILE}\\n" \\
			| COMPOSER_YML_DATA_PARSE 1
		fi
	done
	return 0
}

################################################################################
### {{{3 Functions (Metadata)
################################################################################

########################################
#### {{{4 $(PUBLISH)-metainfo-block
########################################

#> update: metainfo-block
#> update: title / date / metalist:*
#> update: YQ_WRITE.*title
#> update: join(.*)
#> update: del(.*)

# 1 text				$${TOKEN} = metadata.yml || $${SPECIAL_VAL} = metadata || null = metainfo || title / date / metalist:*
# 2 file path(s)			$${@:2} = $${2}++

#>	if [ -n "$${DIGEST_MARKDOWN}" ]; then
function $(PUBLISH)-metainfo-block {

########################################
#### {{{5 $(PUBLISH)-metainfo-block (parse)
########################################

	META=
	META_KEY=
	if [ "$$($${SED} -n "1{/^---$$/p}" $${2})" ]; then
		META="$$(
			$${SED} -n "1,/^---$$/p" $${2} \\
			| $${SED} "/^---$$/d" \\
			| COMPOSER_YML_DATA_PARSE
		)"
		if [[ -n "$${META}" ]]; then
			META_KEY="$${KEY_TRUE}"
		else
			META_KEY="$${KEY_FALSE}"
		fi
	else
		META_KEY="$${KEY_NULL}"
	fi
	TITLE="$$(
		$${ECHO} "$${META}" \\
		| $${YQ_WRITE} ".$(PUBLISH_METATITL)" \\
		| COMPOSER_YML_DATA_PARSE
	)"
	if [ -z "$${TITLE}" ]; then
		TITLE="$$(
			$${ECHO} "$${META}" \\
			| $${YQ_WRITE} ".pagetitle" \\
			| COMPOSER_YML_DATA_PARSE
		)"
	fi
	DESC="$$(
		$${ECHO} "$${META}" \\
		| $${YQ_WRITE} ".$(PUBLISH_METADESC)" \\
		| COMPOSER_YML_DATA_PARSE
	)"
#>	if [ -z "$${DESC}" ]; then
#>		DESC="$$(COMPOSER_YML_DATA_VAL config.metadata.description)"
#>	fi
	DATE_TIMEZONE="$$(COMPOSER_YML_DATA_VAL config.dates.timezone)"
	DATE_PARSE=
	DATE_DISPLAY=
	DATE_LIBRARY=
	DATE_PARSE="$$(
		COMPOSER_YML_DATA_VAL config.dates.parse \\
		| $${YQ_WRITE} ".[]" \\
		| COMPOSER_YML_DATA_PARSE \\
		| while read -r FORMAT; do
			$${ECHO} "$${META}" \\
			| $${YQ_WRITE} ".date |= with_dtf(\"$${FORMAT}\"; format_datetime(\"$${PUBLISH_DATES_FORMAT_INTERNAL}\")) | .date" \\
			| COMPOSER_YML_DATA_PARSE \\
			| if	[ -z "$$($${ECHO} "$${FORMAT}" | $${SED} -n "/$${PUBLISH_DATES_TIMEZONE_FORMAT}/p")" ] &&
				[ -n "$${DATE_TIMEZONE}" ];
			then
				$${SED} "s|$${PUBLISH_DATES_TIMEZONE_DEFAULT}$$|$${DATE_TIMEZONE}|g"
			else
				$${CAT}
			fi
		done
	)"
	if [ -z "$${DATE_PARSE}" ]; then
		if [[ "$${META_KEY}" = "$${KEY_NULL}" ]]; then
			DATE_PARSE="$${KEY_NULL}"
		else
			DATE_PARSE="$${KEY_FALSE}"
		fi
	else
		DATE_DISPLAY="$${DATE_PARSE}"
		DATE_LIBRARY="$${DATE_PARSE}"
	fi
	if [ -n "$${DATE_DISPLAY}" ]; then
		DATE_DISPLAY="$$(
			$${ECHO} "format: $${DATE_DISPLAY}" \\
			| $${YQ_WRITE} ".format |= format_datetime(\"$$(
					if [ "$${1}" = "$${SPECIAL_VAL}" ]; then
						$${ECHO} "$${PUBLISH_DATES_FORMAT_PANDOC}"
					else
						COMPOSER_YML_DATA_VAL config.dates.display
					fi
				)\") | .format"
		)"
	fi
	if [ -z "$${DATE_DISPLAY}" ]; then
		DATE_DISPLAY="$$(
			$${ECHO} "$${META}" \\
			| $${YQ_WRITE} ".date" \\
			| COMPOSER_YML_DATA_PARSE
		)"
	fi
	if [ -n "$${DATE_LIBRARY}" ]; then
		DATE_LIBRARY="$$(
			$${ECHO} "format: $${DATE_LIBRARY}" \\
			| $${YQ_WRITE} ".format |= format_datetime(\"$$(COMPOSER_YML_DATA_VAL config.dates.library)\") | .format"
		)"
	fi
	if [ -z "$${DATE_LIBRARY}" ]; then
		if [[ "$${META_KEY}" = "$${KEY_NULL}" ]]; then
			DATE_LIBRARY="$${KEY_NULL}"
		else
			DATE_LIBRARY="$${KEY_FALSE}"
		fi
	fi

########################################
#### {{{5 $(PUBLISH)-metainfo-block (values)
########################################

	META_LIST=
	META_DESC="$$(COMPOSER_YML_DATA_VAL config.metadata.description)"
	META_EMPT="$$(COMPOSER_YML_DATA_VAL helpers.metainfo.empty)"
	INFO_LIST=()
	INFO_EMPT=()
	NUM="0"; for FILE in $${COMPOSER_YML_DATA_METALIST}; do
		if [ "$${1}" = "$${FILE}" ]; then
			META_LIST="$${FILE}"
		fi
		if [ "$${FILE}" = "$(PUBLISH_METATITL)" ]; then
			INFO_LIST[$${NUM}]="$${TITLE}"
		elif [ "$${FILE}" = "$(PUBLISH_METADESC)" ]; then
			INFO_LIST[$${NUM}]="$${DESC}"
		elif [ "$${FILE}" = "$(PUBLISH_METADATE)" ]; then
			INFO_LIST[$${NUM}]="$${DATE_DISPLAY}"
		else
#>					| if [ -n "$${@:3}" ]; then
#>					| if [ -n "$${3}" ]; then
#>						$(subst $(SORT_NUM),$${SORT_NUM},$(strip $(call $(PUBLISH)-library-sort-sh,$${FILE})))
#>					else
#>						$${CAT}
#>					fi
			INFO_LIST[$${NUM}]="$$(
				for INCL in $${@:2}; do
					if [ "$$($${SED} -n "1{/^---$$/p}" $${INCL})" ]; then
						$${SED} -n "1,/^---$$/p" $${INCL} \\
						| $${YQ_WRITE} ".\"$${FILE}\"" \\
						| COMPOSER_YML_DATA_PARSE "" $${TOKEN} \\
						| $${SED} "s|$${TOKEN}|\\n|g"
					fi
				done \\
					| $(subst $(SORT_NUM),$${SORT_NUM},$(strip $(call $(PUBLISH)-library-sort-sh,$${FILE}))) \\
					| $${SED} \
						-e "s|$$|$${TOKEN}|g" \\
						-e "$$ s|$${TOKEN}$$||g" \\
					| $${TR} -d "\\n"
			)"
		fi
		if [ -n "$${INFO_LIST[$${NUM}]}" ]; then
			META_EMPT=
		else
			INFO_EMPT[$${NUM}]="$${SPECIAL_VAL}"
#> magic token!
			if	[ "$${FILE}" = "$(PUBLISH_METATITL)" ] &&
				[ "$${1}" = "$${SPECIAL_VAL}" ];
			then
				INFO_LIST[$${NUM}]="$$(
					$${ECHO} "$${2}" \\
					| $${SED} \\
						-e "s|^.+[/]||g" \\
						-e "s|$${COMPOSER_FILEEXT}$$||g" \\
				)"
			else
				INFO_LIST[$${NUM}]="$$(COMPOSER_YML_DATA_VAL helpers.metalist.[\"$${FILE}\"].empty)"
			fi
		fi
		NUM="$$($${EXPR} $${NUM} + 1)"
	done

########################################
#### {{{5 $(PUBLISH)-metainfo-block (metadata.yml)
########################################

	if [ "$${1}" = "$${TOKEN}" ]; then
		$${ECHO} "$${COMPOSER_CMS}:\\n  $${KEY_META}: $${META_KEY}\\n  $${KEY_DATE}:\\n"
		if [ "$${DATE_PARSE}" != "$${KEY_NULL}" ] && [ "$${DATE_PARSE}" != "$${KEY_FALSE}" ]; then
			$${ECHO} "    $${KEY_DATE_PARSE}: \\"$(!)$${DATE_PARSE}\\"\\n"
		else	$${ECHO} "    $${KEY_DATE_PARSE}: $${DATE_PARSE}\\n"
		fi
		if [ "$${DATE_LIBRARY}" != "$${KEY_NULL}" ] && [ "$${DATE_LIBRARY}" != "$${KEY_FALSE}" ]; then
			$${ECHO} "    $${KEY_DATE_LIBRARY}: \\"$(!)$${DATE_LIBRARY}\\"\\n"
		else	$${ECHO} "    $${KEY_DATE_LIBRARY}: $${DATE_LIBRARY}\\n"
		fi
		NUM="0"; for FILE in $${COMPOSER_YML_DATA_METALIST}; do
			if [ -z "$${INFO_EMPT[$${NUM}]}" ]; then
				if [ "$${FILE}" = "$(PUBLISH_METATITL)" ]; then
					$${ECHO} "$${FILE}: \\"$${INFO_LIST[$${NUM}]}\\"\\n"
				elif [ "$${FILE}" = "$(PUBLISH_METADESC)" ]; then
					$${ECHO} "$${FILE}: \\"$${INFO_LIST[$${NUM}]}\\"\\n"
				elif [ "$${FILE}" = "$(PUBLISH_METADATE)" ]; then
					$${ECHO} "$${FILE}: \\"$(!)$${INFO_LIST[$${NUM}]}\\"\\n"
				else
					$${ECHO} "$${FILE}: [ \\"$${INFO_LIST[$${NUM}]}\\" ]\\n" \\
					| $${SED} "s|$${TOKEN}|\\",\\"|g"
				fi
			else
				if [[ "$${META_KEY}" = "$${KEY_NULL}" ]]; then
					$${ECHO} "$${FILE}: $${KEY_NULL}\\n"
				else
					$${ECHO} "$${FILE}: $${KEY_FALSE}\\n"
				fi
			fi
			NUM="$$($${EXPR} $${NUM} + 1)"
		done
		$${ECHO} "$${META}" \\
			| $${YQ_WRITE_FILE} " \\
				del(.pagetitle) \\
				$$(for FILE in $${COMPOSER_YML_DATA_METALIST}; do
					$${ECHO} "| del(.\"$${FILE}\")"
				done) \\
				" \\
			| COMPOSER_YML_DATA_PARSE

########################################
#### {{{5 $(PUBLISH)-metainfo-block (metadata)
########################################

	elif [ "$${1}" = "$${SPECIAL_VAL}" ]; then
		$${ECHO} "---\\n"
		NUM="0"; for FILE in $${COMPOSER_YML_DATA_METALIST}; do
			if [ "$${FILE}" = "$(PUBLISH_METATITL)" ]; then
				$${ECHO} "pagetitle:"
			else
				$${ECHO} "$${FILE}:"
			fi
			if [ -n "$${INFO_LIST[$${NUM}]}" ]; then
				if [ "$${FILE}" = "$(PUBLISH_METATITL)" ]; then
					$${ECHO} " \"$${INFO_LIST[$${NUM}]}\""
				elif [ "$${FILE}" = "$(PUBLISH_METADESC)" ]; then
#> magic token!
					if [ -z "$${INFO_EMPT[$${NUM}]}" ]; then
						$${ECHO} " \"$${INFO_LIST[$${NUM}]}\""
					else
						$${ECHO} " \"$${META_DESC}\""
					fi
				elif [ "$${FILE}" = "$(PUBLISH_METADATE)" ]; then
					$${ECHO} " \"$${INFO_LIST[$${NUM}]}\""
				else
					$${ECHO} "\\n  - \"$${INFO_LIST[$${NUM}]}\"" \\
					| $${SED} "s|$${TOKEN}|\"\\n  - \"|g"
				fi
			fi
			$${ECHO} "\\n"
			NUM="$$($${EXPR} $${NUM} + 1)"
		done
		$${ECHO} "$${META}" \\
			| $${YQ_WRITE_FILE} " \\
				del(.pagetitle) \\
				$$(for FILE in $${COMPOSER_YML_DATA_METALIST}; do
					$${ECHO} "| del(.\"$${FILE}\")"
				done) \\
				" \\
			| COMPOSER_YML_DATA_PARSE
		$${ECHO} "---\\n"

########################################
#### {{{5 $(PUBLISH)-metainfo-block (metalist)
########################################

	elif [ -n "$${META_LIST}" ]; then
		LIST_DISP="$$(COMPOSER_YML_DATA_VAL helpers.metalist.[\"$${META_LIST}\"].display)"
		LIST_BEG="$$($${ECHO} "$${LIST_DISP}" | $${SED} "s|^(.*)[<][|][>](.*)[<][|][>](.*)$$|\\1|g")"
		LIST_SEP="$$($${ECHO} "$${LIST_DISP}" | $${SED} "s|^(.*)[<][|][>](.*)[<][|][>](.*)$$|\\2|g")"
		LIST_END="$$($${ECHO} "$${LIST_DISP}" | $${SED} "s|^(.*)[<][|][>](.*)[<][|][>](.*)$$|\\3|g")"
		if [ -z "$${LIST_SEP}" ]; then
			LIST_SEP=" "
		fi
		NUM="0"; for FILE in $${COMPOSER_YML_DATA_METALIST}; do
			if [ "$${FILE}" = "$${META_LIST}" ]; then
				if	[ "$${FILE}" = "$(PUBLISH_METATITL)" ] ||
					[ "$${FILE}" = "$(PUBLISH_METADESC)" ] ||
					[ -n "$${INFO_EMPT[$${NUM}]}" ];
				then
					$${ECHO} "$${LIST_BEG}$${INFO_LIST[$${NUM}]}$${LIST_END}\\n"
				else
					TEXT="$$(
						$${ECHO} "$${INFO_LIST[$${NUM}]}\\n" \\
							| $${SED} "s|$${TOKEN}|\\n|g" \\
							| while read -r ITEM; do
								if [ -z "$${COMPOSER_LIBRARY_PATH}" ]; then
									$${ECHO} "$${ITEM}$${TOKEN}"
								elif [ "$${FILE}" = "$(PUBLISH_METADATE)" ]; then
									$${ECHO} "[$${ITEM}]($${COMPOSER_LIBRARY_PATH}/$${FILE}-$$(
											$(HELPOUT)-$(TARGETS)-format "$${DATE_LIBRARY}"
										).$${EXTN_HTML})$${TOKEN}"
								else
									$${ECHO} "[$${ITEM}]($${COMPOSER_LIBRARY_PATH}/$${FILE}-$$(
											$(HELPOUT)-$(TARGETS)-format "$${ITEM}"
										).$${EXTN_HTML})$${TOKEN}"
								fi
							done \\
							| $${SED} "s|$${TOKEN}$$||g"
					)"
					$${ECHO} "$${LIST_BEG}$${TEXT}$${LIST_END}\\n" \\
						| $${SED} "s|$${TOKEN}|$${LIST_SEP}|g"
					$${ECHO} "$${TEXT}\\n" \\
						| $${SED} "s|$${TOKEN}|\\n|g"
				fi
			fi
			NUM="$$($${EXPR} $${NUM} + 1)"
		done

########################################
#### {{{5 $(PUBLISH)-metainfo-block (metainfo)
########################################

	elif [ -n "$${META_EMPT}" ]; then
		$${ECHO} "$${META_EMPT}"
	else
		META_DISPLAY="$$(COMPOSER_YML_DATA_VAL helpers.metainfo.display)"
		$${ECHO} "$${META_DISPLAY}" \\
			| eval $${SED} \\
				-e "\"s|<[|]>|$$($${ECHO} "$${HTML_HIDE}" | $${SED} "s|($${SED_ESCAPE_LIST})|\\\\\\\\\\\\1|g")|g\"" \\
				$$(
					NUM="0"; for FILE in $${COMPOSER_YML_DATA_METALIST}; do
						SEP="$$($${ECHO} "$${META_DISPLAY}" | $${SED} -n "s|^.*<$${FILE}[|]([^>]*)>.*$$|\\1|gp")"
						if [ -z "$${SEP}" ]; then SEP=" "; fi
						$${ECHO} " -e \"s|<$${FILE}[^>]*>|$$(
							$${ECHO} "$${INFO_LIST[$${NUM}]}" \\
							| $${SED} "s|$${TOKEN}|$${SEP}|g" \\
							| $${SED} "s|($${SED_ESCAPE_LIST})|\\\\\\\\\\\\1|g"
						)|g\""
						NUM="$$($${EXPR} $${NUM} + 1)"
					done
				)
	fi
	return 0
}

########################################
#### {{{4 $(PUBLISH)-library-shelf
########################################

#> update: title / date / metalist:*
#> update: join(.*)

# 1 menu || list
# 2 title || date || metalist:*
# 3 counts				$${SPECIAL_VAL} = false

function $(PUBLISH)-menu-library	{ $(PUBLISH)-library-shelf menu $${@} || return 1; return 0; }
function $(PUBLISH)-list-library	{ $(PUBLISH)-library-shelf list $${@} || return 1; return 0; }
function $(PUBLISH)-library		{ $(PUBLISH)-library-shelf list $${@} || return 1; return 0; }

function $(PUBLISH)-library-shelf {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	if [ ! -f "$${COMPOSER_LIBRARY_INDEX}" ]; then
		$(PUBLISH)-error $${FUNCNAME} $${@} "$${MARKER} library index missing"
	else
		if [ "$${1}" = "list" ]; then
$${CAT} <<_EOF_
<table class="$${COMPOSER_TINYNAME}-table">
_EOF_
		fi
		$${YQ_WRITE} ".$${2} | keys | .[]" $${COMPOSER_LIBRARY_INDEX} \\
			| COMPOSER_YML_DATA_PARSE "" "" $${KEY_FALSE} $${KEY_TRUE} \\
			| while read -r FILE; do
				HREF="$${COMPOSER_LIBRARY_PATH}/$${2}-$$(
					$(HELPOUT)-$(TARGETS)-format "$${FILE}"
				).$(EXTN_HTML)"
				TOTL="$$(
					$${YQ_WRITE} ".$${2}.[\"$${FILE}\"] | length" $${COMPOSER_LIBRARY_INDEX} \\
					| COMPOSER_YML_DATA_PARSE
				)"
				if [ "$${1}" = "menu" ]; then
$${CAT} <<_EOF_
<li><a class="dropdown-item" href="$${HREF}">$${FILE}$$(
	if [ "$${3}" != "$${SPECIAL_VAL}" ]; then $${ECHO} " ($${TOTL})"; fi
)</a></li>
_EOF_
				else
$${CAT} <<_EOF_
<tr><td><a href="$${HREF}">$${FILE}</a></td>$$(
	if [ "$${3}" != "$${SPECIAL_VAL}" ]; then $${ECHO} "<td class=\"text-end\">$${TOTL}</td>"; fi
)</tr>
_EOF_
				fi
			done
		if [ "$${1}" = "list" ]; then
$${CAT} <<_EOF_
</table>
_EOF_
		fi
	fi
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

################################################################################
### {{{3 Functions (Config)
################################################################################

########################################
#### {{{4 $(PUBLISH)-brand
########################################

# 1 c_logo

function $(PUBLISH)-brand {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
<a class="navbar-brand" href="$$(
		COMPOSER_YML_DATA_VAL config.metadata.homepage \\
		| $${SED} "s|$${PUBLISH_CMD_ROOT}|$${COMPOSER_ROOT_PATH}|g"
	)">
_EOF_
	BRND="$$(COMPOSER_YML_DATA_VAL config.navbars.brand)"
	if [ -n "$${1}" ]; then
		$${ECHO} "<img class=\"$${COMPOSER_TINYNAME}-logo\" alt=\"$$(
			if [ -n "$${BRND}" ]; then
				$${ECHO} "$${BRND}\\n"
			else
				$${ECHO} "$${COMPOSER_TINYNAME}-logo\\n"
			fi
		)\" src=\"$${1}\" />\\n"
		if [ -n "$${BRND}" ]; then
			$${ECHO} "$${HTML_SPACE}\\n"
		fi
	else
		$(PUBLISH)-marker $${FUNCNAME} skip logo
	fi
	if [ -n "$${BRND}" ]; then
		$${ECHO} "$${BRND}\\n"
	fi
$${CAT} <<_EOF_
</a>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-copyright
########################################

# @ none

function $(PUBLISH)-copyright {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
<p class="$${COMPOSER_TINYNAME}-link navbar-text me-3">
$$(
	COMPOSER_YML_DATA_VAL config.navbars.copyright \\
	| $(PUBLISH)-parse
)
</p>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-search
########################################

# @ none

function $(PUBLISH)-search {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	NAME="$$(COMPOSER_YML_DATA_VAL config.navbars.search.name)"
	if [ -n "$${NAME}" ]; then
$${CAT} <<_EOF_
<form class="nav-item d-flex form-inline" action="$$(COMPOSER_YML_DATA_VAL config.navbars.search.site)">
<input class="$${COMPOSER_TINYNAME}-form form-control form-control-sm me-1" type="text" name="$$(COMPOSER_YML_DATA_VAL config.navbars.search.call)">
<button type="submit" class="btn btn-sm">
$$(
	$${ECHO} "$${NAME}\\n" \\
	| $(PUBLISH)-parse
)
</button>
$$(
	COMPOSER_YML_DATA_VAL config.navbars.search.form \\
	| $(PUBLISH)-parse
)
</form>
_EOF_
	else
		$(PUBLISH)-marker $${FUNCNAME} skip search
	fi
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-nav-top
########################################

# 1 $(PUBLISH)-nav-begin 2		$(PUBLISH)-brand 1 c_logo

# x $(PUBLISH)-nav-begin 1		top || bottom
# x $(PUBLISH)-nav-top-list 1		$(PUBLISH)-nav-top.[*]
# x $(PUBLISH)-nav-end 1		$(PUBLISH)-info-data 1 top || bottom

function $(PUBLISH)-nav-top {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	$(PUBLISH)-nav-begin "top" "$${1}"						|| return 1
$${CAT} <<_EOF_
<ul class="navbar-nav navbar-nav-scroll me-auto">
_EOF_
	if [ -n "$$(COMPOSER_YML_DATA_VAL nav-top)" ]; then
		COMPOSER_YML_DATA_VAL "nav-top | keys | .[]" $(subst $(SED),$${SED},$($(PUBLISH)-$(DEBUGIT)-keys)) \\
			| while read -r MENU; do
				$(PUBLISH)-nav-top-list "nav-top.[\"$${MENU}\"]"	|| return 1
			done
	else
		$(PUBLISH)-marker $${FUNCNAME} skip nav-top
	fi
$${CAT} <<_EOF_
</ul>
_EOF_
	$(PUBLISH)-nav-end "top"							|| return 1
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-nav-top-list
########################################

# 1 $(PUBLISH)-nav-top.[*]

# x $(PUBLISH)-menu-library 1		title || date || metalist:*

function $(PUBLISH)-nav-top-list {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	COLS_BREAK="$$(COMPOSER_YML_DATA_VAL config.cols.break)"
	local ROOT="$$($${ECHO} "$${1}" | $${SED} -n "/^nav-top.[[][\"][^]\"]+[\"][]]$$/p")"
	local SIZE="$$(COMPOSER_YML_DATA_VAL "$${1} | length")"
	local NUM="0"; while [ "$${NUM}" -lt "$${SIZE}" ]; do
		$(PUBLISH)-marker $${FUNCNAME} start $${1}[$${NUM}]
		FILE="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}] | keys | .[]" $(subst $(SED),$${SED},$($(PUBLISH)-$(DEBUGIT)-keys)))"
		if [ -z "$${FILE}" ]; then
			FILE="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}]")"
		else
			LINK="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}].[\"$${FILE}\"]")"
		fi
		if [ -z "$${LINK}" ]; then
			LINK="#"
		fi
		if [ "$${FILE}" = "$${MENU_SELF}" ]; then
#>			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
			$${ECHO} ""
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^header/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^spacer/p")" ]; then
			$(PUBLISH)-nav-divider top$$(if [ -n "$${ROOT}" ]; then $${ECHO} "-menu"; fi) || return 1
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^icon/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^form/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^metainfo/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^metalist/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^contents/p")" ]; then
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| if [ -n "$${ROOT}" ]; then
					$${SED} "s|^contents|contents-menu $${MENU_SELF}|g"
				else
					$${SED} "s|^contents|contents-menu|g"
				fi
			) $${PUBLISH_CMD_END}\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^readtime/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^library/p")" ]; then
			$(PUBLISH)-menu-$${FILE} || return 1
		elif [ -n "$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}].[\"$${FILE}\"][0]")" ]; then
			LINK="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}].[\"$${FILE}\"][0].[\"$${MENU_SELF}\"]")"
			if [ -z "$${LINK}" ]; then
				LINK="#"
			fi
			if [ -n "$${ROOT}" ]; then
$${CAT} <<_EOF_
<li class="nav-item dropdown">
<a class="nav-link dropdown-toggle" href="$$(
	$${ECHO} "$${LINK}" \\
	| COMPOSER_YML_DATA_PARSE 1
)" data-bs-toggle="dropdown">$${FILE}</a>
<ul class="$${COMPOSER_TINYNAME}-menu-$${COLS_BREAK} dropdown-menu">
_EOF_
			else
$${CAT} <<_EOF_
<li><a class="dropdown-item" href="$$(
	$${ECHO} "$${LINK}" \\
	| COMPOSER_YML_DATA_PARSE 1
)">$${FILE}</a>
<ul class="$${COMPOSER_TINYNAME}-menu-list">
_EOF_
			fi
			$(PUBLISH)-nav-top-list "$${1}[$${NUM}].[\"$${FILE}\"]" || return 1
$${CAT} <<_EOF_
</ul></li>
_EOF_
		else
			if [ -n "$${ROOT}" ]; then
$${CAT} <<_EOF_
<li class="nav-item"><a class="nav-link" href="$$(
	$${ECHO} "$${LINK}" \\
	| COMPOSER_YML_DATA_PARSE 1
)">$${FILE}</a></li>
_EOF_
			else
$${CAT} <<_EOF_
<li><a class="dropdown-item" href="$$(
	$${ECHO} "$${LINK}" \\
	| COMPOSER_YML_DATA_PARSE 1
)">$${FILE}</a></li>
_EOF_
			fi
		fi
		$(PUBLISH)-marker $${FUNCNAME} finish $${1}[$${NUM}]
		NUM="$$($${EXPR} $${NUM} + 1)"
	done
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-nav-bottom
########################################

# @ none

# x $(PUBLISH)-nav-begin 1		top || bottom
# x $(PUBLISH)-nav-begin 2		$(PUBLISH)-brand 1 c_logo
# x $(PUBLISH)-nav-bottom-list 1	$(PUBLISH)-nav-bottom.[*]
# x $(PUBLISH)-nav-end 1		$(PUBLISH)-info-data 1 top || bottom

function $(PUBLISH)-nav-bottom {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	$(PUBLISH)-nav-begin "bottom" ""						|| return 1
$${CAT} <<_EOF_
<ol class="$${COMPOSER_TINYNAME}-link nav-item breadcrumb me-auto">
_EOF_
	if [ -n "$$(COMPOSER_YML_DATA_VAL nav-bottom)" ]; then
$${CAT} <<_EOF_
<li class="breadcrumb-item">$${HTML_HIDE}</li>
_EOF_
		COMPOSER_YML_DATA_VAL "nav-bottom | keys | .[]" $(subst $(SED),$${SED},$($(PUBLISH)-$(DEBUGIT)-keys)) \\
			| while read -r MENU; do
				$(PUBLISH)-nav-bottom-list "nav-bottom.[\"$${MENU}\"]"	|| return 1
			done
$${CAT} <<_EOF_
<li class="breadcrumb-item">$${HTML_HIDE}</li>
_EOF_
	else
		$(PUBLISH)-marker $${FUNCNAME} skip nav-bottom
	fi
$${CAT} <<_EOF_
</ol>
_EOF_
	$(PUBLISH)-nav-end "bottom"							|| return 1
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-nav-bottom-list
########################################

# 1 $(PUBLISH)-nav-bottom.[*]

function $(PUBLISH)-nav-bottom-list {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	local SIZE="$$(COMPOSER_YML_DATA_VAL "$${1} | length")"
	local NUM="0"; while [ "$${NUM}" -lt "$${SIZE}" ]; do
		$(PUBLISH)-marker $${FUNCNAME} start $${1}[$${NUM}]
		FILE="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}] | keys | .[]" $(subst $(SED),$${SED},$($(PUBLISH)-$(DEBUGIT)-keys)))"
		if [ -z "$${FILE}" ]; then
			FILE="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}]")"
		else
			LINK="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}].[\"$${FILE}\"]")"
		fi
		if [ -z "$${LINK}" ]; then
			LINK="#"
		fi
		if [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^header/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^spacer/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^icon/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^form/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^metainfo/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^metalist/p")" ]; then
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| $${SED} "s|^metalist|metalist-menu|g"
			) $${PUBLISH_CMD_END}\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^contents/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^readtime/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^library/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		else
$${CAT} <<_EOF_
<li class="breadcrumb-item"><a href="$$(
	$${ECHO} "$${LINK}" \\
	| COMPOSER_YML_DATA_PARSE 1
)">$${FILE}</a></li>
_EOF_
		fi
		$(PUBLISH)-marker $${FUNCNAME} finish $${1}[$${NUM}]
		NUM="$$($${EXPR} $${NUM} + 1)"
	done
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-nav-side
########################################

# 1 $(PUBLISH)-column-begin 1		left || center || right
# 1 $(PUBLISH)-nav-side-list 1		$(PUBLISH)-nav-left.[*] || $(PUBLISH)-nav-right.[*]

# x $(PUBLISH)-column-end

function $(PUBLISH)-nav-left	{ $(PUBLISH)-nav-side left $${@} || return 1; return 0; }
function $(PUBLISH)-nav-right	{ $(PUBLISH)-nav-side right $${@} || return 1; return 0; }

function $(PUBLISH)-nav-side {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	if [ -n "$$(COMPOSER_YML_DATA_VAL nav-$${1})" ]; then
		$(PUBLISH)-column-begin "$${1}"						|| return 1
		COMPOSER_YML_DATA_VAL "nav-$${1} | keys | .[]" $(subst $(SED),$${SED},$($(PUBLISH)-$(DEBUGIT)-keys)) \\
			| while read -r MENU; do
				$(PUBLISH)-nav-side-list "nav-$${1}.[\"$${MENU}\"]"	|| return 1
			done
		$(PUBLISH)-column-end							|| return 1
	else
		$(PUBLISH)-marker $${FUNCNAME} skip nav-$${1}
	fi
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-nav-side-list
########################################

# 1 $(PUBLISH)-nav-left.[*] || $(PUBLISH)-nav-right.[*]

# x $(PUBLISH)-spacer
# x $(PUBLISH)-list-library 1		title || date || metalist:*
# x $(PUBLISH)-select 1+@		file path || function name + null || function arguments

function $(PUBLISH)-nav-side-list {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	local SIZE="$$(COMPOSER_YML_DATA_VAL "$${1} | length")"
	local NUM="0"; while [ "$${NUM}" -lt "$${SIZE}" ]; do
		$(PUBLISH)-marker $${FUNCNAME} start $${1}[$${NUM}]
		FILE="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}]")"
		if [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^header/p")" ]; then
			$(PUBLISH)-$${FILE} || return 1
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^spacer/p")" ]; then
			$(PUBLISH)-$${FILE} || return 1
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^icon/p")" ]; then
			$(PUBLISH)-$${FILE} || return 1
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^form/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^metainfo/p")" ]; then
			$${ECHO} "\\n"
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| $${SED} "s|^metainfo|metainfo-list|g"
			) $${PUBLISH_CMD_END}\\n"
			$${ECHO} "\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^metalist/p")" ]; then
			$${ECHO} "\\n"
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| $${SED} "s|^metalist|metalist-list|g"
			) $${PUBLISH_CMD_END}\\n"
			$${ECHO} "\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^contents/p")" ]; then
			$${ECHO} "\\n"
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| $${SED} "s|^contents|contents-list|g"
			) $${PUBLISH_CMD_END}\\n"
			$${ECHO} "\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^readtime/p")" ]; then
			$${ECHO} "\\n"
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| $${SED} "s|^readtime|readtime-list|g"
			) $${PUBLISH_CMD_END}\\n"
			$${ECHO} "\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^library/p")" ]; then
			$(PUBLISH)-list-$${FILE} || return 1
		elif [ "$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}] | keys | .[]" $(subst $(SED),$${SED},$($(PUBLISH)-$(DEBUGIT)-keys)))" = "$${MENU_SELF}" ]; then
			$${ECHO} "\\n"
			COMPOSER_YML_DATA_VAL "$${1}[$${NUM}].[\"$${MENU_SELF}\"]" \\
				| $(PUBLISH)-parse \\
				| $${SED} "s|^|  |g"
			$${ECHO} "\\n"
		else
			$(PUBLISH)-select $${FILE} || return 1
		fi
		$(PUBLISH)-marker $${FUNCNAME} finish $${1}[$${NUM}]
		NUM="$$($${EXPR} $${NUM} + 1)"
	done
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-info-data
########################################

# 1 top || bottom

# x $(PUBLISH)-info-data-list 1		$(PUBLISH)-info-$${1}.[*]

function $(PUBLISH)-info-data {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	if [ -n "$$(COMPOSER_YML_DATA_VAL info-$${1})" ]; then
		$(PUBLISH)-nav-divider $${1}-info || return 1
		COMPOSER_YML_DATA_VAL "info-$${1} | keys | .[]" $(subst $(SED),$${SED},$($(PUBLISH)-$(DEBUGIT)-keys)) \\
			| while read -r MENU; do
				$(PUBLISH)-info-data-list "info-$${1}.[\"$${MENU}\"]" || return 1
			done
	else
		$(PUBLISH)-marker $${FUNCNAME} skip info-$${1}
	fi
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-info-data-list
########################################

# 1 $(PUBLISH)-info-$${1}.[*]

function $(PUBLISH)-info-data-list {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	local SIZE="$$(COMPOSER_YML_DATA_VAL "$${1} | length")"
	local NUM="0"; while [ "$${NUM}" -lt "$${SIZE}" ]; do
		$(PUBLISH)-marker $${FUNCNAME} start $${1}[$${NUM}]
$${CAT} <<_EOF_
<p class="$${COMPOSER_TINYNAME}-link navbar-text me-3">
_EOF_
		FILE="$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}]")"
		if [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^header/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^spacer/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^icon/p")" ]; then
			$(PUBLISH)-$${FILE} || return 1
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^form/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^metainfo/p")" ]; then
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| $${SED} "s|^metainfo|metainfo-list|g"
			) $${PUBLISH_CMD_END}\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^metalist/p")" ]; then
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| $${SED} "s|^metalist|metalist-list|g"
			) $${PUBLISH_CMD_END}\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^contents/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^readtime/p")" ]; then
			$${ECHO} "$${PUBLISH_CMD_BEG} $$(
				$${ECHO} "$${FILE}" \\
				| $${SED} "s|^readtime|readtime-list|g"
			) $${PUBLISH_CMD_END}\\n"
		elif [ -n "$$($${ECHO} "$${FILE}" | $${SED} -n "/^library/p")" ]; then
			$(PUBLISH)-marker $${FUNCNAME} skip $${FILE}
		elif [ "$$(COMPOSER_YML_DATA_VAL "$${1}[$${NUM}] | keys | .[]" $(subst $(SED),$${SED},$($(PUBLISH)-$(DEBUGIT)-keys)))" = "$${MENU_SELF}" ]; then
#>			$${ECHO} "\\n"
#>				| $${SED} "s|^|  |g" \\
			COMPOSER_YML_DATA_VAL "$${1}[$${NUM}].[\"$${MENU_SELF}\"]" \\
				| $(PUBLISH)-parse \\
				| $${SED} "/^$$/d"
#>			$${ECHO} "\\n"
		else
			$(PUBLISH)-select $${FILE} || return 1
		fi
$${CAT} <<_EOF_
</p>
_EOF_
		$(PUBLISH)-marker $${FUNCNAME} finish $${1}[$${NUM}]
		NUM="$$($${EXPR} $${NUM} + 1)"
	done
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

################################################################################
### {{{3 Functions (Elements)
################################################################################

########################################
#### {{{4 $(PUBLISH)-nav-begin
########################################

# 1 top || bottom
# 2 $(PUBLISH)-brand 1			c_logo

function $(PUBLISH)-nav-begin {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
<div class="$${COMPOSER_TINYNAME}-toggler collapsed" data-bs-toggle="collapse" data-bs-target="#$${COMPOSER_TINYNAME}-nav-$${1}"></div>
<nav class="navbar navbar-expand-$$(COMPOSER_YML_DATA_VAL config.cols.break) fixed-$${1}">
<div class="container-fluid">
<button type="button" class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#$${COMPOSER_TINYNAME}-nav-$${1}">
<span class="navbar-toggler-icon"></span>
</button>
_EOF_
	if [ "$${1}" = "top" ]; then
		$(PUBLISH)-brand "$${2}" || return 1
	else
		$(PUBLISH)-copyright || return 1
	fi
$${CAT} <<_EOF_
<div class="navbar-collapse collapse" id="$${COMPOSER_TINYNAME}-nav-$${1}">
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-nav-divider
########################################

# 1 *-menu || * || *-info		* = top || bottom

function $(PUBLISH)-nav-divider {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	COLS_BREAK="$$(COMPOSER_YML_DATA_VAL config.cols.break)"
	if [ "$${1}" = "top-menu" ]; then
$${CAT} <<_EOF_
<li class="$${COMPOSER_TINYNAME}-menu-div nav-item nav-link d-$${COLS_BREAK}-block d-none">$${HTML_HIDE}</li>
<li class="nav-item d-$${COLS_BREAK}-none d-block"><hr class="dropdown-divider" /></li>
_EOF_
	elif [ "$${1}" = "top" ]; then
$${CAT} <<_EOF_
<li><hr class="dropdown-divider" /></li>
_EOF_
	elif {
		[ "$${1}" = "top-info" ] ||
		[ "$${1}" = "bottom-info" ];
	}; then
$${CAT} <<_EOF_
<p class="navbar-text d-$${COLS_BREAK}-none d-block"><hr class="dropdown-divider" /></p>
_EOF_
	else
		$(PUBLISH)-marker $${FUNCNAME} skip nav-divider-$${1}
	fi
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-nav-end
########################################

# 1 $(PUBLISH)-info-data 1		top || bottom

function $(PUBLISH)-nav-end {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	$(PUBLISH)-info-data "$${1}" || return 1
	if [ "$${1}" = "top" ]; then
		$(PUBLISH)-search || return 1
	else
		if [ -n "$$(COMPOSER_YML_DATA_VAL config.navbars.$${COMPOSER_TINYNAME})" ]; then
$${CAT} <<_EOF_
<p class="$${COMPOSER_TINYNAME}-link navbar-text me-1">
$${DIVIDE}$${HTML_SPACE}<a href="$${COMPOSER_HOMEPAGE}">$${CREATED_TAGLINE}</a>
</p>
_EOF_
		fi
	fi
$${CAT} <<_EOF_
</div>
</div>
</nav>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-row-begin
########################################

# @ none

function $(PUBLISH)-row-begin {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
<div class="container-fluid$$(
	if [ -n "$$(COMPOSER_YML_DATA_VAL config.pages.copy_protect)" ]; then
		$${ECHO} " user-select-none"
	fi
)">
<div class="d-flex flex-row flex-wrap">
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-row-end
########################################

# @ none

function $(PUBLISH)-row-end {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
</div>
</div>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-column-begin
########################################

# 1 left || center || right

# @ options				$${@}

function $(PUBLISH)-column-begin {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
<div class="d-flex flex-column$$(
	if	[ "$${1}" = "left" ] ||
		[ "$${1}" = "center" ] ||
		[ "$${1}" = "right" ];
	then
		NUM="1"
		if [ "$${1}" = "left" ]; then		NUM="0"
		elif [ "$${1}" = "right" ]; then	NUM="2"
		fi
		COLS_BREAK="$$(		COMPOSER_YML_DATA_VAL config.cols.break)"
		COLS_SCROLL="$$(	COMPOSER_YML_DATA_VAL config.cols.scroll)"
		COLS_ORDER="$$(		COMPOSER_YML_DATA_VAL config.cols.order[$${NUM}])"
		COLS_REORDER="$$(	COMPOSER_YML_DATA_VAL config.cols.reorder[$${NUM}])"
		COLS_SIZE="$$(		COMPOSER_YML_DATA_VAL config.cols.size[$${NUM}])"
		COLS_RESIZE="$$(	COMPOSER_YML_DATA_VAL config.cols.resize[$${NUM}])"
		if [ "$${COLS_SCROLL}" = "$${SPECIAL_VAL}" ]; then	$${ECHO} " $${COMPOSER_TINYNAME}-scroll"
		elif [ -n "$${COLS_SCROLL}" ]; then			$${ECHO} " $${COMPOSER_TINYNAME}-scroll-$${COLS_BREAK}"
		fi
		$${ECHO} " order-$${COLS_BREAK}-$${COLS_ORDER} order-$${COLS_REORDER}"
		$${ECHO} " col-$${COLS_BREAK}-$${COLS_SIZE} col-$${COLS_RESIZE}"
		if	[ "$${COLS_ORDER}"	!= "$${SPECIAL_VAL}" ] &&
			[ "$${COLS_SIZE}"	!= "$${SPECIAL_VAL}" ];
		then	$${ECHO} " d-$${COLS_BREAK}-block"
		else	$${ECHO} " d-$${COLS_BREAK}-none"
		fi
		if	[ "$${COLS_REORDER}"	!= "$${SPECIAL_VAL}" ] &&
			[ "$${COLS_RESIZE}"	!= "$${SPECIAL_VAL}" ];
		then	$${ECHO} " d-block"
		else	$${ECHO} " d-none"
		fi
	else
		if [ -n "$${1}" ]; then
			$${ECHO} " $${@}"
		fi
	fi
) p-2"$$(
	if	[ "$${1}" = "left" ] ||
		[ "$${1}" = "center" ] ||
		[ "$${1}" = "right" ];
	then
		$${ECHO} " id=\"$${COMPOSER_TINYNAME}-nav-$${1}\""
	fi
)>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-column-end
########################################

# @ none

function $(PUBLISH)-column-end {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
</div>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-fold-begin
########################################

# 1 "group"
# 2 id

# 1 header level			$${SPECIAL_VAL} = none
# 2 collapsed				$${SPECIAL_VAL} = true
# 3 id					$${SPECIAL_VAL} = none
# 4 title				$${@:4} = $${4}++

# x $(PUBLISH)-header 1			header level
# x $(PUBLISH)-header 2			title

function $(PUBLISH)-fold-begin {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		if [ -n "$${4}" ]; then
			$(PUBLISH)-header $${MENU_SELF} $${1} $${@:4} || return 1
		fi
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	if [ "$${1}" = "group" ]; then
$${CAT} <<_EOF_
<div class="accordion" id="$${COMPOSER_TINYNAME}-fold-group-$${2}">
_EOF_
		$(PUBLISH)-marker $${FUNCNAME} finish $${@}
		return 0
	fi
	HLVL="$${1}"
	if [ "$${HLVL}" = "$${SPECIAL_VAL}" ]; then
		HLVL="$${DEPTH_MAX}"
	fi
	if [ "$${1}" != "$${SPECIAL_VAL}" ] && [ -n "$${4}" ]; then
		$(PUBLISH)-header $${1} $${@:4} || return 1
	fi
$${CAT} <<_EOF_
<div class="accordion">
<div class="accordion-item">
<div class="accordion-header" id="$${COMPOSER_TINYNAME}-fold-$$($(HELPOUT)-$(TARGETS)-format "$${@:4}")">
<button class="accordion-button$$(
	if [ "$${2}" = "$${SPECIAL_VAL}" ]; then $${ECHO} " collapsed"; fi
)" type="button" data-bs-toggle="collapse" data-bs-target="#$${COMPOSER_TINYNAME}-fold-$$($(HELPOUT)-$(TARGETS)-format "$${@:4}")-target">
<h$${HLVL} class="$${COMPOSER_TINYNAME}-header">
$${@:4}
</h$${HLVL}>
</button>
</div>
<div class="accordion-collapse collapse$$(
	if [ "$${2}" != "$${SPECIAL_VAL}" ]; then $${ECHO} " show"; fi
)"$$(
	if [ "$${3}" != "$${SPECIAL_VAL}" ]; then $${ECHO} " data-bs-parent=\"#$${COMPOSER_TINYNAME}-fold-group-$${3}\""; fi
) id="$${COMPOSER_TINYNAME}-fold-$$($(HELPOUT)-$(TARGETS)-format "$${@:4}")-target">
<div class="accordion-body">
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-fold-end
########################################

# 1 "group"

function $(PUBLISH)-fold-end {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	if [ "$${1}" = "group" ]; then
$${CAT} <<_EOF_
</div>
_EOF_
	else
$${CAT} <<_EOF_
</div>
</div>
</div>
</div>
_EOF_
	fi
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-box-begin
########################################

# 1 header level			$${SPECIAL_VAL} = none
# 2 title				$${@:2} = $${2}++

# x $(PUBLISH)-header 1			header level
# x $(PUBLISH)-header 2			title

function $(PUBLISH)-box-begin {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		if [ -n "$${2}" ]; then
			$(PUBLISH)-header $${MENU_SELF} $${1} $${@:2} || return 1
		fi
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	HLVL="$${1}"
	if [ "$${HLVL}" = "$${SPECIAL_VAL}" ]; then
		HLVL="$${DEPTH_MAX}"
	fi
	if [ "$${1}" != "$${SPECIAL_VAL}" ] && [ -n "$${2}" ]; then
		$(PUBLISH)-header $${1} $${@:2} || return 1
	fi
$${CAT} <<_EOF_
<div class="card">
<div class="card-header" id="$${COMPOSER_TINYNAME}-box-$$($(HELPOUT)-$(TARGETS)-format "$${@:2}")">
<h$${HLVL} class="$${COMPOSER_TINYNAME}-header">
$${@:2}
</h$${HLVL}>
</div>
<div class="card-body">
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-box-end
########################################

# @ none

function $(PUBLISH)-box-end {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
</div>
</div>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-display
########################################

# 1 file path
# 2 name				$${@:2} = $${2}++

function $(PUBLISH)-display {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	FILE="$$(
		$${ECHO} "$${1}" \\
		| COMPOSER_YML_DATA_PARSE $${SPECIAL_VAL}
	)"
	if [ ! -f "$${FILE}" ]; then
		$(PUBLISH)-error $${FUNCNAME} $${@} "$${MARKER} display file missing"
	else
		DISP="$${@:2}"
		local IMGS="$$($${YQ_WRITE} ".[\"$${DISP}\"]" $${FILE})"
		TYPE="$$(
			$${ECHO} "$${IMGS}" \\
			| $${YQ_WRITE} ".[\"type\"]" \\
			| COMPOSER_YML_DATA_PARSE
		)"
		AUTO="$$(
			$${ECHO} "$${IMGS}" \\
			| $${YQ_WRITE} ".[\"auto\"]" \\
			| COMPOSER_YML_DATA_PARSE
		)"
		TIME="$$(
			$${ECHO} "$${IMGS}" \\
			| $${YQ_WRITE} ".[\"time\"]" \\
			| COMPOSER_YML_DATA_PARSE
		)"
		SHOW="$$(
			$${ECHO} "$${IMGS}" \\
			| $${YQ_WRITE} ".[\"show\"]" \\
			| COMPOSER_YML_DATA_PARSE
		)"
		if [ -z "$${SHOW}" ]; then
			SHOW="$${DISPLAY_SHOW_DEFAULT}"
		fi
		COLS="$$($${EXPR} 12 / $${SHOW})"
		local SIZE="$$($${ECHO} "$${IMGS}" | $${YQ_WRITE} ".[\"list\"] | length")"
$${CAT} <<_EOF_
<div class="$${COMPOSER_TINYNAME}-display carousel slide" data-bs-ride="$$(
	if [ -n "$${AUTO}" ]; then
		$${ECHO} "carousel"
	else
		$${ECHO} "true"
	fi
)" id="$${COMPOSER_TINYNAME}-display-$$($(HELPOUT)-$(TARGETS)-format "$${@:2}")">
<div class="carousel-indicators">
_EOF_
		local NUM="0"; local SHW="0"; local SLD="0"; while [ "$${NUM}" -lt "$${SIZE}" ]; do
			if [ "$${SHW}" -ge "$${SHOW}" ]; then
				SHW="0"
			fi
			if {
				[ "$${TYPE}" = "banner" ] ||
				{ [ "$${TYPE}" = "shelf" ] && [ "$${SHW}" = "0" ]; };
			}; then
$${CAT} <<_EOF_
<button type="button" data-bs-slide-to="$${SLD}" data-bs-target="#$${COMPOSER_TINYNAME}-display-$$($(HELPOUT)-$(TARGETS)-format "$${@:2}")"$$(
	if [ "$${NUM}" = "0" ]; then
		$${ECHO} " class=\"active\""
	fi
)></button>
_EOF_
				SLD="$$($${EXPR} $${SLD} + 1)"
			fi
			SHW="$$($${EXPR} $${SHW} + 1)"
			NUM="$$($${EXPR} $${NUM} + 1)"
		done
$${CAT} <<_EOF_
</div>
<div class="carousel-inner">
_EOF_
		local NUM="0"; local SHW="0"; local SLD="0"; while [ "$${NUM}" -lt "$${SIZE}" ]; do
			if [ "$${SHW}" -ge "$${SHOW}" ]; then
				SHW="0"
			fi
			FILE="$$(
				$${ECHO} "$${IMGS}" \\
				| $${YQ_WRITE} ".[\"list\"][$${NUM}].[\"file\"]" \\
				| COMPOSER_YML_DATA_PARSE $${SPECIAL_VAL}
			)"
			LINK="$$(
				$${ECHO} "$${IMGS}" \\
				| $${YQ_WRITE} ".[\"list\"][$${NUM}].[\"link\"]" \\
				| COMPOSER_YML_DATA_PARSE 1
			)"
			NAME="$$(
				$${ECHO} "$${IMGS}" \\
				| $${YQ_WRITE} ".[\"list\"][$${NUM}].[\"name\"]" \\
				| COMPOSER_YML_DATA_PARSE
			)"
			WIDE="$$(
				$${ECHO} "$${IMGS}" \\
				| $${YQ_WRITE} ".[\"list\"][$${NUM}].[\"size\"]" \\
				| COMPOSER_YML_DATA_PARSE
			)"
			if [ -z "$${LINK}" ]; then
				LINK="#"
			fi
			if [ -z "$${NAME}" ]; then
				NAME="$${FILE/#*\/}"
			fi
			if {
				[ "$${TYPE}" = "banner" ] ||
				{ [ "$${TYPE}" = "shelf" ] && [ "$${SHW}" = "0" ]; };
			}; then
$${CAT} <<_EOF_
<div class="carousel-item$$(
	if [ "$${NUM}" = "0" ]; then
		$${ECHO} " active"
	fi
)"$$(
	if [ -n "$${TIME}" ]; then
		$${ECHO} " data-bs-interval=\"$${TIME}000\""
	fi
)>
_EOF_
			fi
			if [ "$${TYPE}" = "banner" ]; then
$${CAT} <<_EOF_
<a href="$${LINK}">
<img class="$${COMPOSER_TINYNAME}-display-banner" alt="$${NAME}" src="$${FILE}" />
<div class="carousel-caption d-block">
_EOF_
				$${ECHO} "\\n"
				$${ECHO} "$${IMGS}" \\
					| $${YQ_WRITE} ".[\"list\"][$${NUM}].[\"$${MENU_SELF}\"]" \\
					| $(PUBLISH)-parse \\
					| $${SED} "s|^|  |g"
				$${ECHO} "\\n"
$${CAT} <<_EOF_
</div>
</a>
_EOF_
			elif [ "$${TYPE}" = "shelf" ]; then
				SLD="$$($${EXPR} $${SLD} + 1)"
				if [ "$${SHW}" = "0" ]; then
$${CAT} <<_EOF_
<div class="container-fluid">
<div class="d-flex flex-row ps-5 pe-5">
_EOF_
				fi
$${CAT} <<_EOF_
<div class="d-flex flex-column col-$${COLS} d-block p-2">
<div class="text-center">
<a href="$${LINK}">
<img class="$${COMPOSER_TINYNAME}-display-shelf"$$(
	if [ -n "$${WIDE}" ]; then
		$${ECHO} " style=\"width: $${WIDE}\""
	fi
) alt="$${NAME}" src="$${FILE}" />
</a>
</div>
</div>
_EOF_
			fi
			SHW="$$($${EXPR} $${SHW} + 1)"
			NUM="$$($${EXPR} $${NUM} + 1)"
			if [ "$${TYPE}" = "shelf" ] && {
				[ "$${SHW}" -ge "$${SHOW}" ] ||
				[ "$${SLD}" -ge "$${SIZE}" ];
			}; then
$${CAT} <<_EOF_
</div>
</div>
_EOF_
			fi
			if {
				[ "$${TYPE}" = "banner" ] ||
				{ [ "$${TYPE}" = "shelf" ] && {
					[ "$${SHW}" -ge "$${SHOW}" ] ||
					[ "$${SLD}" -ge "$${SIZE}" ];
				}; };
			}; then
$${CAT} <<_EOF_
</div>
_EOF_
			fi
		done
$${CAT} <<_EOF_
</div>
<button type="button" class="carousel-control-prev" data-bs-slide="prev" data-bs-target="#$${COMPOSER_TINYNAME}-display-$$($(HELPOUT)-$(TARGETS)-format "$${@:2}")">
<span class="carousel-control-prev-icon"></span>
</button>
<button type="button" class="carousel-control-next" data-bs-slide="next" data-bs-target="#$${COMPOSER_TINYNAME}-display-$$($(HELPOUT)-$(TARGETS)-format "$${@:2}")">
<span class="carousel-control-next-icon"></span>
</button>
</div>
_EOF_
	fi
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

################################################################################
### {{{3 Functions (Tokens)
################################################################################

########################################
#### {{{4 $(PUBLISH)-header
########################################

#> update: $(HELPOUT)-$(TARGETS)-format

# 1 header level
# 2 title				$${@:2} = $${2}++

function $(PUBLISH)-header {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		if [ "$${1}" = "$${MENU_SELF}" ]; then
			shift
			$${ECHO} "\\n"
			if [ "$${1}" = "$${SPECIAL_VAL}" ]; then
				$${ECHO} "**$${@:2}**\\n"
			else
				local NUM="0"; while [ "$${NUM}" -lt "$${1}" ]; do
					$${ECHO} "#"
					NUM="$$($${EXPR} $${NUM} + 1)"
				done
				$${ECHO} " $${@:2}\\n"
			fi
		fi
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	TITLE="$$(
		$${ECHO} "$${@:2}" | $${SED} "s|^(.*)$$(
			$${ECHO} "$${HTML_HIDE}" \\
			| $${SED} "s|($${SED_ESCAPE_LIST})|[\\1]|g"
		)(.*)$$|\\1|g"
	)"
	ID="$$($(HELPOUT)-$(TARGETS)-format $${TITLE})"
	if [ -z "$${ID}" ]; then
		ID="$${TITLE}"
	fi
$${CAT} <<_EOF_
<div id="$${ID}">
</div>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-spacer
########################################

# @ none

function $(PUBLISH)-spacer {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	$${ECHO} "$${HTML_BREAK}\\n"
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-break
########################################

# @ none

function $(PUBLISH)-break {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
#>		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		$${ECHO} "$${COMPOSER_TINYNAME}$${DIVIDE}break\\n"
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	$${ECHO} ""
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-icon
########################################

# 1 icon				[token = $${@} -1]
# 2 link rel
# 3 link href
# 4 alt text				$${@:4} = $${4}++

function $(PUBLISH)-icon {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	ICON="$${1}"
	LREL="$${2}"
	LLOC="$${3}"
	TEXT="$${@:4}"
$(foreach CSS_ICON,$(call CSS_ICONS),\
$(eval override NAME := $(word 1,$(subst ;, ,$(CSS_ICON)))) \
$(eval override ICON := icon.$(NAME).$(word 2,$(subst ;, ,$(CSS_ICON)))) \
$(eval override LREL := $(subst $(TOKEN),,$(word 4,$(subst ;, ,$(CSS_ICON))))) \
$(eval override LLOC := $(subst $(TOKEN),,$(word 6,$(subst ;, ,$(CSS_ICON))))) \
$(eval override TEXT := $(subst $(TOKEN), ,$(word 5,$(subst ;, ,$(CSS_ICON))))) \
$(TOKEN)
	if [ "$${ICON}" = "$(NAME)" ]; then
		ICON="$(ICON)"
		LREL="$(LREL)"
		if [ -n "$${2}" ]; then LLOC="$${2}";	else LLOC="$(if $(or $(LLOC),$(TEXT)),$(LLOC),$${2})"; fi
		if [ -n "$${3}" ]; then TEXT="$${@:3}";	else TEXT="$(if $(or $(LLOC),$(TEXT)),$(TEXT),$${@:3})"; fi
	fi
)	if	[ -n "$${LREL}" ] &&
		[ -n "$${LLOC}" ]
	then
$${CAT} <<_EOF_
<a rel="$${LREL}" href="$$(
	$${ECHO} "$${LLOC}" \\
	| COMPOSER_YML_DATA_PARSE 1
)">
_EOF_
	fi
$${CAT} <<_EOF_
<img class="$${COMPOSER_TINYNAME}-icon" alt="$$(
	if [ -n "$${TEXT}" ]; then
		$${ECHO} "$${TEXT}"
	else
		$${ECHO} "$${COMPOSER_TINYNAME}-icon"
	fi
)" src="$$(
	if [ -f "$${COMPOSER_DIR}/$(call COMPOSER_CONV,,$(COMPOSER_IMAGES))/$${ICON}" ]; then
		$${ECHO} "$${COMPOSER_DIR}/$(call COMPOSER_CONV,,$(COMPOSER_IMAGES))/$${ICON}"
	else
		$${ECHO} "$${ICON}"
	fi \\
	| COMPOSER_YML_DATA_PARSE $${SPECIAL_VAL}
)" />
_EOF_
	if	[ -n "$${LREL}" ] &&
		[ -n "$${LLOC}" ]
	then
$${CAT} <<_EOF_
</a>
_EOF_
	fi
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-form
########################################

# 1 name
# 2 value

function $(PUBLISH)-form {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
<input type="hidden" name="$${1}" value="$${2}">
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-frame
########################################

# 1 type				youtube || [...]
# 2 identifier				$${@:2} = $${2}++

# 1 url
# 2 name				$${@:2} = $${2}++

function $(PUBLISH)-frame {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
$${CAT} <<_EOF_
<iframe data-external="1" class="$${COMPOSER_TINYNAME}-frame$$(
	if [ "$${1}" = "youtube" ]; then
		$${ECHO} " $${COMPOSER_TINYNAME}-frame-youtube"
	fi
)" id="$${COMPOSER_TINYNAME}-frame-$$($(HELPOUT)-$(TARGETS)-format "$${@:2}")" $$(
	if [ "$${1}" = "youtube" ]; then
		$${ECHO} "title=\"YouTube: $${@:2}\""
		$${ECHO} "src=\"https://www.youtube-nocookie.com/embed/$${@:2}\""
	else
		$${ECHO} "title=\"$${@:2}\""
		$${ECHO} "src=\"$${1}\""
	fi
)>
</iframe>
_EOF_
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

################################################################################
### {{{3 Functions (Script)
################################################################################

########################################
#### {{{4 $(PUBLISH)-file
########################################

# 1 file path
# @ null

# x $(PUBLISH)-select 1+@		file path || function name + null || function arguments
# x $(PUBLISH)-*

#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	COMPOSER_FILE[[=S]
function $(PUBLISH)-file {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
#>		return 0
	fi
	$(PUBLISH)-marker $${FUNCNAME} start $${@}
	COMPOSER_FILES=("$$(
			$${ECHO} "$${1}" \\
			| $${SED} "s|$${PUBLISH_CMD_ROOT}|$${COMPOSER_ROOT_PATH}|g"
		)" "$${COMPOSER_FILES[@]}")
	$${ECHO} "\\n"
	if [ -n "$$(
		$${SED} -n "1{/^---$$/p}" $${COMPOSER_FILES[0]}
	)" ]; then
		$${SED} "1,/^---$$/d" $${COMPOSER_FILES[0]}
	else
		$${CAT} $${COMPOSER_FILES[0]}
	fi \\
		| while IFS=$$'\\n' read -r FILE; do
			BUILD_CMD="$${FILE}"
#>			BUILD_CMD="$$($${ECHO} "$${FILE}" | $${SED} "s|^$${PUBLISH_CMD_BEG} (.+) $${PUBLISH_CMD_END}$$|\\1|g")"
			BUILD_CMD="$${BUILD_CMD/#$${PUBLISH_CMD_BEG} }"
			BUILD_CMD="$${BUILD_CMD/% $${PUBLISH_CMD_END}}"
			if [ "$${FILE}" = "$${PUBLISH_CMD_BEG} $${BUILD_CMD} $${PUBLISH_CMD_END}" ]; then
				$(PUBLISH)-select $${BUILD_CMD} || return 1
			else
				$${PRINTF} "%s\\n" "$${FILE}"
			fi \\
			| if [ -n "$${DIGEST_MARKDOWN}" ]; then
				$${CAT}
			else
				$${SED} "s|$${PUBLISH_CMD_ROOT}|$${COMPOSER_ROOT_PATH}|g"
			fi
			if [ "$${PIPESTATUS[0]}" != "0" ]; then return 1; fi
		done \\
		|| return 1
	$${ECHO} "\\n"
	COMPOSER_FILES=("$${COMPOSER_FILES[@]:1}")
	$(PUBLISH)-marker $${FUNCNAME} finish $${@}
	return 0
}

########################################
#### {{{4 $(PUBLISH)-select
########################################

# 1 file path || function name
# @ null || function arguments

#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	COMPOSER_FILE[[=S]
#	this metainfo-block is not accounting for c_list_match...?
function $(PUBLISH)-select {
	if [ -n "$${DIGEST_MARKDOWN}" ]; then
		$(PUBLISH)-marker $${FUNCNAME} markdown $${@}
#>		return 0
	fi
	ACTION="$$(
		$${ECHO} "$${1}" \\
		| $${SED} "s|$${PUBLISH_CMD_ROOT}|$${COMPOSER_ROOT}|g"
	)"; shift
	if
		[ "$${ACTION}" = "metainfo" ] ||
		[ "$${ACTION}" = "metalist" ] ||
		[ "$${ACTION}" = "contents" ] ||
		[ "$${ACTION}" = "readtime" ];
	then
		if [ "$${ACTION}" = "metainfo" ] && [ -n "$${1}" ]; then
			if [ -n "$${DIGEST_MARKDOWN}" ]; then
				return 0
			fi
#>			$${ECHO} "$${PUBLISH_CMD_BEG} $${ACTION}-run $${@} $${PUBLISH_CMD_END}\\n"
			$${ECHO} "$${PUBLISH_CMD_BEG} $${ACTION}-run $${@}" \\
				| $${SED} "s|$${COMPOSER_ROOT_REGEX}|$${EXPAND}|g"
#>			META_FILE="$${COMPOSER_FILES[-1]}"
			META_FILE="$${COMPOSER_FILE}"
			if [ "$${1}" = "$${MENU_SELF}" ]; then
				META_FILE="$${COMPOSER_FILES[0]}"
				shift
			fi
#>			$${ECHO} "$${PUBLISH_CMD_BEG} $${ACTION}-run $${@} $${PUBLISH_CMD_END}\\n"
			$${ECHO} " [$${META_FILE}] $${PUBLISH_CMD_END}\\n" \\
				| $${SED} "s|$${COMPOSER_ROOT_REGEX}|$${EXPAND}|g"
			if [ -n "$${1}" ]; then
				$(PUBLISH)-$${@} $$(
						$(PUBLISH)-metainfo-block . $${META_FILE}
					) || return 1
			else
				$(PUBLISH)-metainfo-block . $${META_FILE}
				$${ECHO} "\\n"
			fi
		else
			$${ECHO} "$${PUBLISH_CMD_BEG} $${ACTION}-list$$(
				if [ -n "$${1}" ]; then
					$${ECHO} " $${@}"
				fi
			) $${PUBLISH_CMD_END}\\n"
		fi
	elif
		[ "$${ACTION}" = "metainfo-menu" ] || [ "$${ACTION}" = "metainfo-list" ] ||
		[ "$${ACTION}" = "metalist-menu" ] || [ "$${ACTION}" = "metalist-list" ] ||
		[ "$${ACTION}" = "contents-menu" ] || [ "$${ACTION}" = "contents-list" ] ||
		[ "$${ACTION}" = "readtime-menu" ] || [ "$${ACTION}" = "readtime-list" ];
	then
		$${ECHO} "$${PUBLISH_CMD_BEG} $${ACTION}$$(
			if [ -n "$${1}" ]; then
				$${ECHO} " $${@}"
			fi
		) $${PUBLISH_CMD_END}\\n"
	elif
		[ -f "$${ACTION}" ];
	then
		if ! $(PUBLISH)-file $${ACTION} $${@}; then
			$(PUBLISH)-error file $${ACTION} $${@}
			return 1
		fi
	else
		if ! $(PUBLISH)-$${ACTION} $${@}; then
			$(PUBLISH)-error function $${ACTION} $${@}
			return 1
		fi
	fi
	return 0
}

################################################################################
### {{{3 Main Script
################################################################################

# x $(PUBLISH)-select 1+@		file path(s) || function name + null || function arguments

FILE_LIST="$${SPECIAL_VAL}"
for ARGUMENT in "$${@}"; do
	if [ ! -f "$${ARGUMENT}" ]; then
		FILE_LIST=
	fi
done

if [ -n "$${FILE_LIST}" ]; then
	for ARGUMENT in "$${@}"; do
		$(PUBLISH)-select $${ARGUMENT} || exit 1
	done
else
	$(PUBLISH)-select $${@} || exit 1
fi

exit 0
################################################################################
# }}}3
################################################################################
# End Of File
################################################################################
endef

########################################
## {{{2 Heredoc: custom_$(PUBLISH)_css **
########################################

#> validate: sed -nr "s|^.*[[:space:]]class[=]||gp" Makefile | sed -r "s|[[:space:]]+|\n|g" | sort -u

########################################
### {{{3 Hacks
########################################

override define HEREDOC_CUSTOM_PUBLISH_JS_PRE =
<script>
endef
override define HEREDOC_CUSTOM_PUBLISH_JS_POST =
</script>
endef

override define HEREDOC_CUSTOM_PUBLISH_CSS_PRE =
endef
override define HEREDOC_CUSTOM_PUBLISH_CSS_POST =
::-webkit-scrollbar-track {
	background-color:		transparent;
}
::-webkit-scrollbar-thumb {
	background-color:		rgba(var(--bs-secondary-rgb));
}
:root {
	scrollbar-color:		rgba(var(--bs-secondary-rgb)) transparent;
}
endef

override define HEREDOC_CUSTOM_PUBLISH_CSS_HACK =
	$(SED) -i \
		-e "s|([^-])background-color[:][^;]+[;]|\\1|g" \
		-e "s|([^-])color[:][^;]+[;]|\\1|g"
endef

########################################
### {{{3 Heredoc: custom_$(PUBLISH)_css (Bootstrap)
########################################

override define HEREDOC_CUSTOM_PUBLISH_CSS =
/* #############################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) $(BOOTSTRAP_NAME) CSS
############################################################################# */

:root {
	--bs-scroll-height:		60vh;
	--bs-breadcrumb-divider:	"/";
}

/* ################################## */

.navbar-toggler-icon {
	background-image:		url("$(shell $(REALPATH) $(abspath $(dir $(CUSTOM_PUBLISH_CSS))) $(COMPOSER_IMAGES))/icon.menu.svg");
}

.carousel-control-prev-icon {
	background-image:		url("$(shell $(REALPATH) $(abspath $(dir $(CUSTOM_PUBLISH_CSS))) $(COMPOSER_IMAGES))/icon.arrow-left.svg");
}
.carousel-control-next-icon {
	background-image:		url("$(shell $(REALPATH) $(abspath $(dir $(CUSTOM_PUBLISH_CSS))) $(COMPOSER_IMAGES))/icon.arrow-right.svg");
}

.accordion-button::after,
.accordion-button:not(.collapsed)::after {
	background-image:		url("$(shell $(REALPATH) $(abspath $(dir $(CUSTOM_PUBLISH_CSS))) $(COMPOSER_IMAGES))/icon.arrow-down.svg");
}

.navbar-toggler:focus,
.accordion-button:focus,
.btn:focus {
	box-shadow:			0 0 0 0.0rem rgba(var(--bs-black-rgb));
}

/* ################################## */

.breadcrumb-item a:hover,
.dropdown-item:hover,
.nav-link:hover,
.navbar-brand:hover {
	text-decoration:		none;
}

.breadcrumb,
.navbar-text {
	margin:				0px;
	padding:			0px;
}

/* ########################################################################## */

body {
	min-width:			100%;
	margin:				0px;
	padding:			0px;
	padding-top:			60px;
	padding-bottom:			60px;
}

/* ################################## */

@media (min-width: 1400px) {
	.$(COMPOSER_TINYNAME)-scroll-xxl {
		max-height:		calc(100vh - 60px - 60px);
		overflow:		auto;
	}
}

@media (min-width: 1200px) {
	.$(COMPOSER_TINYNAME)-scroll-xl {
		max-height:		calc(100vh - 60px - 60px);
		overflow:		auto;
	}
}

@media (min-width: 992px) {
	.$(COMPOSER_TINYNAME)-scroll-lg {
		max-height:		calc(100vh - 60px - 60px);
		overflow:		auto;
	}
}

@media (min-width: 768px) {
	.$(COMPOSER_TINYNAME)-scroll-md {
		max-height:		calc(100vh - 60px - 60px);
		overflow:		auto;
	}
}

@media (min-width: 576px) {
	.$(COMPOSER_TINYNAME)-scroll-sm {
		max-height:		calc(100vh - 60px - 60px);
		overflow:		auto;
	}
}

.$(COMPOSER_TINYNAME)-scroll {
	max-height:			calc(100vh - 60px - 60px);
	overflow:			auto;
}

/* ################################## */

::-webkit-scrollbar {
	height:				100px;
	width:				10px;
}
::-webkit-scrollbar-button {
	height:				0px;
	width:				0px;
}
::-webkit-scrollbar-track {
	border-radius:			10px;
}
::-webkit-scrollbar-thumb {
	border-radius:			10px;
}

:root {
	scrollbar-width:		thin;
}

/* ################################## */

html {
	min-height:			100%;
	position:			relative;
}

.$(COMPOSER_TINYNAME)-toggler {
	z-index:			1;
	cursor:				pointer;
	position:			absolute;
	top:				0;
	bottom:				0;
	left:				0;
	right:				0;
}

.$(COMPOSER_TINYNAME)-toggler.collapsed {
	z-index:			-1;
}

/* ################################## */

@media (min-width: 1400px) {
	.dropdown:hover .$(COMPOSER_TINYNAME)-menu-xxl {
		display:		block;
#$(MARKER)		margin-top:		0;
	}
	.$(COMPOSER_TINYNAME)-menu-xxl {
		max-height:		var(--bs-scroll-height);
		overflow:		auto;
	}
}

@media (min-width: 1200px) {
	.dropdown:hover .$(COMPOSER_TINYNAME)-menu-xl {
		display:		block;
#$(MARKER)		margin-top:		0;
	}
	.$(COMPOSER_TINYNAME)-menu-xl {
		max-height:		var(--bs-scroll-height);
		overflow:		auto;
	}
}

@media (min-width: 992px) {
	.dropdown:hover .$(COMPOSER_TINYNAME)-menu-lg {
		display:		block;
#$(MARKER)		margin-top:		0;
	}
	.$(COMPOSER_TINYNAME)-menu-lg {
		max-height:		var(--bs-scroll-height);
		overflow:		auto;
	}
}

@media (min-width: 768px) {
	.dropdown:hover .$(COMPOSER_TINYNAME)-menu-md {
		display:		block;
#$(MARKER)		margin-top:		0;
	}
	.$(COMPOSER_TINYNAME)-menu-md {
		max-height:		var(--bs-scroll-height);
		overflow:		auto;
	}
}

@media (min-width: 576px) {
	.dropdown:hover .$(COMPOSER_TINYNAME)-menu-sm {
		display:		block;
#$(MARKER)		margin-top:		0;
	}
	.$(COMPOSER_TINYNAME)-menu-sm {
		max-height:		var(--bs-scroll-height);
		overflow:		auto;
	}
}

/* ################################## */

.$(COMPOSER_TINYNAME)-logo {
	height:				28px;
	width:				auto;
}

.$(COMPOSER_TINYNAME)-icon {
	height:				24px;
	width:				auto;
}

.$(COMPOSER_TINYNAME)-display .carousel-control-prev,
.$(COMPOSER_TINYNAME)-display .carousel-control-next {
	height:				calc(32px + (1px * 2));
	width:				calc(32px + (1px * 2));
	border-width:			1px;
	border-radius:			8px;
	margin:				0px;
	opacity:			0.8;
}
.$(COMPOSER_TINYNAME)-display .carousel-control-prev-icon,
.$(COMPOSER_TINYNAME)-display .carousel-control-next-icon {
	height:				32px;
	width:				32px;
}
.$(COMPOSER_TINYNAME)-display .carousel-indicators,
.$(COMPOSER_TINYNAME)-display .carousel-indicators [data-bs-target] {
	border-width:			1px;
	border-radius:			12px;
}
.$(COMPOSER_TINYNAME)-display .carousel-indicators {
	height:				calc(6px + (2px * 2) + ((1px * 2) * 2));
	width:				auto;
	margin-left:			20%;
	margin-right:			20%;
	opacity:			0.8;
}
.$(COMPOSER_TINYNAME)-display .carousel-indicators [data-bs-target] {
	height:				6px;
	width:				32px;
	border-color:			black;
	margin-top:			2px;
	margin-bottom:			2px;
	opacity:			1;
}
.$(COMPOSER_TINYNAME)-display .carousel-indicators .active {
	background-color:		black;
	opacity:			1;
}
.$(COMPOSER_TINYNAME)-display-banner {
	height:				auto;
	max-width:			100%;
}
.$(COMPOSER_TINYNAME)-display-shelf {
	height:				auto;
	max-width:			128px;
}

.$(COMPOSER_TINYNAME)-frame {
#${MARKER}	height:				auto;
	max-height:			70vh;
	height:				512px;
	max-width:			90%;
	width:				90%;
	frameborder:			0;
}
.$(COMPOSER_TINYNAME)-frame-youtube {
#${MARKER}	height:				315px;
#${MARKER}	width:				560px;
	height:				384px;
#${MARKER}	allow:				"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share;";
	allow:				"accelerometer; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share;";
	allowfullscreen;
}

/* ################################## */

.$(COMPOSER_TINYNAME)-menu-div::before {
	content:			var(--bs-breadcrumb-divider);
}

.$(COMPOSER_TINYNAME)-menu-list {
	list-style:			none;
	list-style-type:		none;
	list-style-position:		none;
	list-style-image:		none;
}

.$(COMPOSER_TINYNAME)-header {
	font-size:			1.1rem;
	margin-top:			0px;
	margin-bottom:			0px;
}

.$(COMPOSER_TINYNAME)-table td,
.$(COMPOSER_TINYNAME)-table tr,
.$(COMPOSER_TINYNAME)-table {
	border:				0px;
}

.$(COMPOSER_TINYNAME)-link a,
.$(COMPOSER_TINYNAME)-link a:active,
.$(COMPOSER_TINYNAME)-link a:hover,
.$(COMPOSER_TINYNAME)-link a:link,
.$(COMPOSER_TINYNAME)-link a:visited {
	text-decoration:		none;
}

$(call HEREDOC_CUSTOM_HTML_CSS)

h1					{ font-size: 2rem; }
h2					{ font-size: 1.5rem; }
h3					{ font-size: 1.3rem; }
h4					{ font-size: 1.2rem; }
h5					{ font-size: 1.1rem; }
h6					{ font-size: 1rem; }

ul {
	margin-top:			0px;
}

/* #############################################################################
# End Of File
############################################################################# */
endef

########################################
### {{{3 Heredoc: custom_$(PUBLISH)_css (Overlay)
########################################

#> update: *_OVERLAY

override define HEREDOC_CUSTOM_PUBLISH_CSS_OVERLAY =
/* #############################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) $(BOOTSTRAP_NAME) CSS ($(1))
############################################################################# */

/* HEREDOC_CUSTOM_PUBLISH_CSS_HACK */

/* ########################################################################## */

.$(COMPOSER_TINYNAME)-form {
	background-color:		rgba(var(--bs-$(1)-rgb));
	color:				rgba(var(--bs-secondary-rgb));
	border:				1px solid rgba(var(--bs-secondary-rgb));
}

.$(COMPOSER_TINYNAME)-display .carousel-control-prev,
.$(COMPOSER_TINYNAME)-display .carousel-control-next {
	background-color:		rgba(var(--bs-secondary-rgb));
	border-color:			rgba(var(--bs-$(1)-rgb));
	border-style:			solid;
}
.$(COMPOSER_TINYNAME)-display .carousel-indicators,
.$(COMPOSER_TINYNAME)-display .carousel-indicators [data-bs-target] {
	background-color:		rgba(var(--bs-secondary-rgb));
	border-color:			rgba(var(--bs-$(1)-rgb));
	border-style:			solid;
}

/* ################################## */

.navbar,
.dropdown-menu,
.accordion-button,
.card-header {
	background-color:		rgba(var(--bs-$(1)-rgb));
}

.accordion-button:not(.collapsed) {
	background-color:		rgba(var(--bs-$(1)-rgb));
	color:				rgba(var(--bs-secondary-rgb));
}

.accordion-item,
.card {
	border:				1px solid rgba(var(--bs-secondary-rgb));
}

/* #############################################################################
# End Of File
############################################################################# */
endef

########################################
### {{{3 Heredoc: custom_$(PUBLISH)_css (Theme)
########################################

override define HEREDOC_CUSTOM_PUBLISH_CSS_THEME =
/* #############################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) $(BOOTSTRAP_NAME) CSS (Theme)
############################################################################# */

/* #$(MARKER) @import url("$(shell $(REALPATH) $(abspath $(dir $(call CUSTOM_PUBLISH_CSS_OVERLAY,custom))) $(call CUSTOM_PUBLISH_CSS_OVERLAY,$(call /,$(TESTING))))"); */

/* ########################################################################## */

:root {
$(call HEREDOC_CUSTOM_HTML_CSS_SOLARIZED)

	/* colors */
	--$(COMPOSER_TINYNAME)-back:		#000000; // black;	// var(--solarized-dark3);
#$(MARKER)	--$(COMPOSER_TINYNAME)-menu:		#202020; // slategray;	// var(--solarized-dark2);
	--$(COMPOSER_TINYNAME)-menu:		#202020; // slategray;	// var(--solarized-bs-dark);
	--$(COMPOSER_TINYNAME)-line:		#404040; // darkgray;	// var(--solarized-dark1);
	--$(COMPOSER_TINYNAME)-text:		#c0c0c0; // white;	// var(--solarized-light1);
	--$(COMPOSER_TINYNAME)-link:		#c00000; // red;	// var(--solarized-red);
#$(MARKER)	--$(COMPOSER_TINYNAME)-done:		#800000; // darkred;	// var(--solarized-cyan);
	--$(COMPOSER_TINYNAME)-done:		#800000; // darkred;	// var(--solarized-orange);

	/* layout */
	--$(COMPOSER_TINYNAME)-font:		system-ui, sans-serif;
	--$(COMPOSER_TINYNAME)-body:		800px;
	--$(COMPOSER_TINYNAME)-lead:		1.0em;
	--$(COMPOSER_TINYNAME)-next:		0.5em;
	--$(COMPOSER_TINYNAME)-rule:		3px;
	--$(COMPOSER_TINYNAME)-bord:		1px;
	--$(COMPOSER_TINYNAME)-padd:		6px;
}

/* ################################## */

.$(COMPOSER_TINYNAME)-form {
#$(MARKER)	background-color:		var(--$(COMPOSER_TINYNAME)-back);
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	color:				var(--$(COMPOSER_TINYNAME)-text);
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-line);
}

.$(COMPOSER_TINYNAME)-header {
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	color:				var(--$(COMPOSER_TINYNAME)-text);
}

.$(COMPOSER_TINYNAME)-display .carousel-control-prev,
.$(COMPOSER_TINYNAME)-display .carousel-control-next {
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-line);
}
.$(COMPOSER_TINYNAME)-display .carousel-indicators,
.$(COMPOSER_TINYNAME)-display .carousel-indicators [data-bs-target] {
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-line);
}

.$(COMPOSER_TINYNAME)-link a,
.$(COMPOSER_TINYNAME)-link a:active,
.$(COMPOSER_TINYNAME)-link a:hover,
.$(COMPOSER_TINYNAME)-link a:link,
.$(COMPOSER_TINYNAME)-link a:visited {
	color:				var(--$(COMPOSER_TINYNAME)-text);
}

/* ########################################################################## */

html,
body {
	background-color:		var(--$(COMPOSER_TINYNAME)-back);
	color:				var(--$(COMPOSER_TINYNAME)-text);
	font-family:			var(--$(COMPOSER_TINYNAME)-font);
}
body {
	max-width:			var(--$(COMPOSER_TINYNAME)-body);
}
::selection {
	background-color:		var(--$(COMPOSER_TINYNAME)-done);
	color:				var(--$(COMPOSER_TINYNAME)-back);
}

::-webkit-scrollbar-track {
#$(MARKER)	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	background-color:		var(--$(COMPOSER_TINYNAME)-back);
}
::-webkit-scrollbar-thumb {
	background-color:		var(--$(COMPOSER_TINYNAME)-line);
}
:root {
#$(MARKER)	scrollbar-color:		var(--$(COMPOSER_TINYNAME)-line) var(--$(COMPOSER_TINYNAME)-menu);
	scrollbar-color:		var(--$(COMPOSER_TINYNAME)-line) var(--$(COMPOSER_TINYNAME)-back);
}

a,
a:active,
a:link {
	color:				var(--$(COMPOSER_TINYNAME)-link);
}
a:hover,
a:visited {
	color:				var(--$(COMPOSER_TINYNAME)-done);
}
a,
a:active,
a:link,
a:visited {
	text-decoration:		none;
}
a:hover {
	text-decoration:		underline;
}

/* ################################## */

h1:not(.$(COMPOSER_TINYNAME)-header),
h2:not(.$(COMPOSER_TINYNAME)-header),
h3:not(.$(COMPOSER_TINYNAME)-header),
h4:not(.$(COMPOSER_TINYNAME)-header),
h5:not(.$(COMPOSER_TINYNAME)-header),
h6:not(.$(COMPOSER_TINYNAME)-header) {
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	color:				var(--$(COMPOSER_TINYNAME)-text);
	border-bottom:			var(--$(COMPOSER_TINYNAME)-rule) solid var(--$(COMPOSER_TINYNAME)-line);
	margin-top:			var(--$(COMPOSER_TINYNAME)-lead);
	margin-bottom:			var(--$(COMPOSER_TINYNAME)-next);
}
hr,
hr:not([size]) {
	background-color:		var(--$(COMPOSER_TINYNAME)-line);
	height:				var(--$(COMPOSER_TINYNAME)-bord);
	border:				0px;
	opacity:			1;
}

table {
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-line);
	border-collapse:		collapse;
	margin-top:			var(--$(COMPOSER_TINYNAME)-lead);
	margin-bottom:			0px;
}
th {
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	color:				var(--$(COMPOSER_TINYNAME)-text);
}
td,
th {
	padding:			var(--$(COMPOSER_TINYNAME)-padd);
}
tbody tr:nth-child(even) {
#$(MARKER)	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	background-color:		var(--$(COMPOSER_TINYNAME)-back);
	color:				var(--$(COMPOSER_TINYNAME)-text);
}

code,
pre code,
pre {
	background-color:		var(--$(COMPOSER_TINYNAME)-back);
	color:				var(--$(COMPOSER_TINYNAME)-text);
	font:				monospace;
}
code,
pre {
#$(MARKER)	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-line);
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-done);
}
pre code {
	border:				0px;
	box-shadow:			0 0 0 0.0rem rgba(var(--$(COMPOSER_TINYNAME)-text));
}

/* ########################################################################## */

.accordion-body,
.card-body {
	background-color:		var(--$(COMPOSER_TINYNAME)-back);
	color:				var(--$(COMPOSER_TINYNAME)-text);
}

/* ################################## */

.accordion,
.accordion-button,
.accordion-button:not(.collapsed),
.accordion-header,
.accordion-item,
.breadcrumb,
.breadcrumb-item + .breadcrumb-item::before,
.breadcrumb-item a,
.breadcrumb-item a:active,
.breadcrumb-item a:link,
.breadcrumb-item a:visited,
.breadcrumb-item,
.breadcrumb-item::before,
.card,
.card-header,
.dropdown,
.dropdown-divider,
.dropdown-item,
.dropdown-item:active,
.dropdown-item:link,
.dropdown-item:visited,
.dropdown-menu,
.dropdown-toggle,
.nav-item,
.nav-link,
.nav-link:active,
.nav-link:link,
.nav-link:visited,
.navbar,
.navbar-brand,
.navbar-brand:active,
.navbar-brand:link,
.navbar-brand:visited,
.navbar-text,
.navbar-toggler,
.navbar-toggler-icon {
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	color:				var(--$(COMPOSER_TINYNAME)-text);
}

.navbar-brand:hover {
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	color:				var(--$(COMPOSER_TINYNAME)-text);
}

.$(COMPOSER_TINYNAME)-link a:hover,
.breadcrumb-item a:hover,
.dropdown-item:hover,
.nav-link:hover {
	background-color:		var(--$(COMPOSER_TINYNAME)-back);
	color:				var(--$(COMPOSER_TINYNAME)-link);
}

.btn,
.btn:hover,
.navbar-toggler,
.navbar-toggler-icon {
	background-color:		var(--$(COMPOSER_TINYNAME)-line);
	color:				var(--$(COMPOSER_TINYNAME)-back);
}

.accordion-button::after,
.accordion-button:not(.collapsed)::after {
	background-color:		var(--$(COMPOSER_TINYNAME)-menu);
	color:				var(--$(COMPOSER_TINYNAME)-back);
}

.breadcrumb-item + .breadcrumb-item::before {
	color:				var(--$(COMPOSER_TINYNAME)-line);
}

/* ################################## */

.$(COMPOSER_TINYNAME)-link a,
.breadcrumb-item a,
.dropdown-item,
.nav-link,
.navbar-brand {
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-menu);
}

.$(COMPOSER_TINYNAME)-link a:hover,
.breadcrumb-item a:hover,
.dropdown-item:hover,
.nav-link:hover {
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-line);
}

.btn,
.navbar-toggler {
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-back);
}

.dropdown-divider,
.dropdown-menu {
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-line);
}

.accordion-item,
.card {
	border:				var(--$(COMPOSER_TINYNAME)-bord) solid var(--$(COMPOSER_TINYNAME)-line);
}

.accordion-header,
.card-header {
	border:				0px;
}

/* #############################################################################
# End Of File
############################################################################# */
endef

########################################
### {{{3 Heredoc: custom_$(PUBLISH)_css ($(TESTING))
########################################

override define HEREDOC_CUSTOM_PUBLISH_CSS_TESTING =
/* #############################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) $(BOOTSTRAP_NAME) CSS ($(call /,$(TESTING)))
############################################################################# */

a,
a:active,
a:hover,
a:link,
a:visited,
body,
code,
hr,
html,
pre,
table {
	background-color:		black;
	color:				white;
	border:				3px solid red;
}

::-webkit-scrollbar-track {
	background-color:		red;
}
::-webkit-scrollbar-thumb {
	background-color:		white;
}
:root {
	scrollbar-color:		white red;
}

/* ################################## */

.$(COMPOSER_TINYNAME)-form,
.$(COMPOSER_TINYNAME)-link a,
.$(COMPOSER_TINYNAME)-link a:active,
.$(COMPOSER_TINYNAME)-link a:hover,
.$(COMPOSER_TINYNAME)-link a:link,
.$(COMPOSER_TINYNAME)-link a:visited {
	background-color:		white;
	color:				black;
	border:				3px solid red;
}

/* ########################################################################## */

.accordion,
.accordion-body,
.accordion-button,
.accordion-button::after,
.accordion-button:not(.collapsed),
.accordion-button:not(.collapsed)::after,
.accordion-header,
.accordion-item,
.breadcrumb,
.breadcrumb-item + .breadcrumb-item::before,
.breadcrumb-item a,
.breadcrumb-item a:active,
.breadcrumb-item a:hover,
.breadcrumb-item a:link,
.breadcrumb-item a:visited,
.breadcrumb-item,
.breadcrumb-item::before,
.btn,
.btn:hover,
.card,
.card-body,
.card-header,
.carousel,
.carousel-caption,
.carousel-control-next,
.carousel-control-next-icon,
.carousel-control-prev,
.carousel-control-prev-icon,
.carousel-dark,
.carousel-indicators .active,
.carousel-indicators [data-bs-target],
.carousel-indicators,
.carousel-inner,
.carousel-item,
.carousel-light,
.dropdown,
.dropdown-divider,
.dropdown-item,
.dropdown-item:active,
.dropdown-item:hover,
.dropdown-item:link,
.dropdown-item:visited,
.dropdown-menu,
.dropdown-toggle,
.form-control,
.form-inline,
.nav-item,
.nav-link,
.nav-link:active,
.nav-link:hover,
.nav-link:link,
.nav-link:visited,
.navbar,
.navbar-brand,
.navbar-brand:active,
.navbar-brand:hover,
.navbar-brand:link,
.navbar-brand:visited,
.navbar-text,
.navbar-toggler,
.navbar-toggler-icon {
	background-color:		gray;
	color:				cyan;
	border:				3px solid green;
}

/* ################################## */

.$(TESTING) {
	background-color:		brown;
	color:				yellow;
	border:				3px solid blue;
}

/* #############################################################################
# End Of File
############################################################################# */
endef

########################################
## {{{2 Heredoc: custom_$(TYPE_HTML)_css **
########################################

########################################
### {{{3 Hacks
########################################

# https://www.w3schools.com/tags/tag_meta.asp
# https://www.w3schools.com/tags/att_meta_name.asp
override define HEREDOC_CUSTOM_HTML_TEMPLATE_HACK =
	$(SED) -i \
		"s|^(.*<title>)|\$$for(generator)\$$\n\ \ <meta name=\"generator\" content=\"\$$generator\$$\" />\n\$$endfor\$$\n\1|g"
endef

override define HEREDOC_CUSTOM_HTML_PANDOC_HACK =
	$(SED) -i \
		"s|([>])[[:space:]]*([<][!])|\1\n\2|g"
endef

########################################
### {{{3 Solarized
########################################

override define HEREDOC_CUSTOM_HTML_CSS_SOLARIZED =
	/* dark background */
	--solarized-dark3:		#002b36;
	--solarized-dark2:		#073642;
	/* content */
	--solarized-dark1:		#586e75;
	--solarized-dark0:		#657b83;
	--solarized-light0:		#839496;
	--solarized-light1:		#93a1a1;
	/* light background */
	--solarized-light2:		#eee8d5;
	--solarized-light3:		#fdf6e3;
	/* accent */
	--solarized-yellow:		#b58900;
	--solarized-orange:		#cb4b16;
	--solarized-red:		#dc322f;
	--solarized-magenta:		#d33682;
	--solarized-violet:		#6c71c4;
	--solarized-blue:		#268bd2;
	--solarized-cyan:		#2aa198;
	--solarized-green:		#859900;
	/* normal */
	--solarized-bs-light:		rgba(var(--bs-light-rgb));
	--solarized-bs-dark:		rgba(var(--bs-dark-rgb));
endef

########################################
### {{{3 Heredoc: custom_$(TYPE_HTML)_css (Main)
########################################

override define HEREDOC_CUSTOM_HTML_CSS =
/* #############################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) HTML CSS
############################################################################# */

html {
	font-size:			14px;
}

$(if $(1),$(1),body),
table,
tr {
	text-rendering:			optimizeLegibility;
	vertical-align:			text-top;
	text-align:			left;
	word-wrap:			normal;
}

img,
video {
	height:				auto;
	max-width:			100%;
}

/* #############################################################################
# End Of File
############################################################################# */
endef

########################################
### {{{3 Heredoc: custom_$(TYPE_HTML)_css (Water.css)
########################################

########################################
#### {{{4 Hacks
########################################

override define HEREDOC_CUSTOM_HTML_CSS_WATER_CSS_HACK =
	$(SED) -i \
		-e "/^a.href.=/,/^}/d" \
		-e "/^.+table-layout[:]/d"
endef

########################################
#### {{{4 Overlay
########################################

#> update: *_OVERLAY
override define HEREDOC_CUSTOM_HTML_CSS_WATER_VAR_OVERLAY =
.$(COMPOSER_TINYNAME)-form {
	background-color:		var(--background);
	color:				var(--text-main);
	border:				1px solid var(--border);
}
.$(COMPOSER_TINYNAME)-display .carousel-control-prev,
.$(COMPOSER_TINYNAME)-display .carousel-control-next {
	background-color:		var(--background);
	border-color:			var(--border);
	border-style:			solid;
}
.$(COMPOSER_TINYNAME)-display .carousel-indicators,
.$(COMPOSER_TINYNAME)-display .carousel-indicators [data-bs-target] {
	background-color:		var(--background);
	border-color:			var(--border);
	border-style:			solid;
}
.navbar,
.dropdown-menu,
.accordion-button,
.card-header {
	background-color:		var(--background);
}
.accordion-button:not(.collapsed) {
	background-color:		var(--background);
	border:				1px solid var(--border);
}
.accordion-item,
.card {
	border:				1px solid var(--border);
}
endef

########################################
#### {{{4 Solarized
########################################

override define HEREDOC_CUSTOM_HTML_CSS_WATER_SRC_SOLAR =
$(eval override OVRLY := $(word 1,$(subst :, ,$(1))))
$(eval override PRFRS := $(word 2,$(subst :, ,$(1))))
@import '../variables-$(OVRLY).css'		$(if $(PRFRS), (prefers-color-scheme: $(OVRLY)));
@import '../variables-solarized-$(OVRLY).css'	$(if $(PRFRS), (prefers-color-scheme: $(OVRLY)));
@import '../parts/_core.css';
endef

override define HEREDOC_CUSTOM_HTML_CSS_WATER_VAR_SOLAR =
:root {
$(call HEREDOC_CUSTOM_HTML_CSS_SOLARIZED)

	/* colors */
	--background-body:		var(--solarized-$(1)3);
	--text-muted:			var(--solarized-$(1)0);
	--text-main:			var(--solarized-$(if $(filter light,$(1)),dark,light)0);
	--text-bright:			var(--solarized-$(if $(filter light,$(1)),dark,light)1);
	--links:			var(--solarized-yellow);
	/* layout */
	--background:			var(--solarized-$(1)2);
	--background-alt:		var(--solarized-$(1)2);
	--border:			var(--solarized-$(1)1);
	--focus:			var(--solarized-$(1)1);
	/* widgets */
	--scrollbar-thumb:		var(--solarized-$(1)1);
	--scrollbar-thumb-hover:	var(--solarized-$(1)1);
	--button-base:			var(--solarized-$(1)1);
	--button-hover:			var(--solarized-$(1)1);
	--form-placeholder:		var(--solarized-$(if $(filter light,$(1)),dark,light)0);
	--form-text:			var(--solarized-$(if $(filter light,$(1)),dark,light)0);
	/* accents */
	--code:				var(--solarized-orange);
	--highlight:			var(--solarized-cyan);
	--selection:			var(--solarized-violet);
	--variable:			var(--solarized-cyan);
}

$(call HEREDOC_CUSTOM_HTML_CSS_WATER_VAR_OVERLAY)

.$(COMPOSER_TINYNAME)-header {
	color:				var(--solarized-green);
}
h1:not(.$(COMPOSER_TINYNAME)-header),
h2:not(.$(COMPOSER_TINYNAME)-header),
h3:not(.$(COMPOSER_TINYNAME)-header),
h4:not(.$(COMPOSER_TINYNAME)-header),
h5:not(.$(COMPOSER_TINYNAME)-header),
h6:not(.$(COMPOSER_TINYNAME)-header) {
	color:				var(--solarized-magenta);
}
endef

########################################
## {{{2 Heredoc: custom_$(TYPE_LPDF)_latex
########################################

override define HEREDOC_CUSTOM_LPDF_LATEX =
% ##############################################################################
% $(COMPOSER_TECHNAME) $(DIVIDE) $(DESC_LPDF) ($(PDF_LATEX_NAME))
% ##############################################################################

\\usepackage{extramarks}
\\usepackage{fancyhdr}
\\pagestyle{fancy}
\\fancyhf{}

\\fancypagestyle{plain}{%
  \\pagestyle{fancy}
  \\fancyhead{}
  \\renewcommand{\\headrulewidth}{0pt}
}

% \\fancyhead[EL,OR]{\\nouppercase{\\firstleftmark}}
% \\fancyhead[OL,ER]{}
\\fancyhead[EL,OL]{\\nouppercase{\\firstleftmark}}
\\fancyhead[ER,OR]{}
\\renewcommand{\\headrulewidth}{0.1pt}

% \\fancyfoot[EL,OR]{\\nouppercase{\\thepage}}
% \\fancyfoot[OL,ER]{}
\\fancyfoot[EL,OL]{\\nouppercase{\\thepage}}
\\fancyfoot[ER,OR]{}
\\renewcommand{\\footrulewidth}{0.1pt}

% ######################################

\\usepackage{longtable}
\\setlength{\\LTleft}{1.5em}

\\usepackage{listings}
\\lstset{xleftmargin=1.5em}

\\setlength{\\leftmargini}{3.0em}

% ##############################################################################
% End Of File
% ##############################################################################
endef

########################################
## {{{2 Heredoc: custom_$(TYPE_PRES)_css
########################################

override define HEREDOC_CUSTOM_PRES_CSS_HACK =
	$(SED) -i \
		"s|^(.+background[:].+url[(][\"])[^\"]+([\"].+)$$|\1$(abspath $(c_logo))\2|g"
endef

override define HEREDOC_CUSTOM_PRES_CSS =
/* #############################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) $(DESC_PRES)
############################################################################# */

.reveal .slides {
	background:			url("$(shell $(REALPATH) $(abspath $(dir $(CUSTOM_PRES_CSS))) $(COMPOSER_LOGO))");
	background-repeat:		no-repeat;
	background-position:		100% 0%;
	background-size:		auto 20%;
}

/* ################################## */

:root {
	--r-heading-text-transform:	none;
	--r-heading1-size:		140%;
	--r-heading2-size:		120%;
	--r-heading3-size:		100%;
	--r-heading4-size:		100%;
	--r-heading5-size:		100%;
	--r-heading6-size:		100%;
}

.reveal * {
	font-size:			90%;
	text-transform:			none;
}

.reveal dl,
.reveal ol,
.reveal ul,
.reveal table {
	display:			block;
	margin-left:			2em;
}

$(call HEREDOC_CUSTOM_HTML_CSS,.reveal *)
/* #############################################################################
# End Of File
############################################################################# */
endef

########################################
## {{{2 Heredoc: $(PUBLISH_REDIRECT_FILE) **
########################################

########################################
### {{{3 Heredoc: $(PUBLISH_REDIRECT_FILE)_yml
########################################

override define HEREDOC_REDIRECT_YML =
################################################################################
# $(COMPOSER_TECHNAME) $(DIVIDE) YAML Configuration ($(EXPORTS) $(DIVIDE) $(PUBLISH_REDIRECT_FILE))
################################################################################

variables:

########################################

  $(PUBLISH)-config:
    pages:
      header:				$(KEY_NULL)
      footer:				$(KEY_NULL)

########################################

  $(PUBLISH)-library:
    folder:
      auto_update:			$(KEY_NULL)

########################################

  $(PUBLISH)-nav-top:				$(KEY_NULL)
  $(PUBLISH)-nav-bottom:			$(KEY_NULL)
  $(PUBLISH)-nav-left:			$(KEY_NULL)
  $(PUBLISH)-nav-right:			$(KEY_NULL)

  $(PUBLISH)-info-top:			$(KEY_NULL)
  $(PUBLISH)-info-bottom:			$(KEY_NULL)

################################################################################
# End Of File
################################################################################
endef

########################################
### {{{3 Heredoc: $(PUBLISH_REDIRECT_FILE)_md
########################################

#> update: REDIRECT_[A-Z]*

override define HEREDOC_REDIRECT_MD =
---
$(PUBLISH_METATITL): "$(if $(REDIRECT_TITLE),$(subst <link>,$(REDIRECT_URL),$(REDIRECT_TITLE)),$(REDIRECT_URL))"
$(PUBLISH_METADESC): "$(call COMPOSER_YML_DATA_VAL,config.metadata.description)"
header-includes: |
  <meta http-equiv="refresh" content="$(if $(REDIRECT_TIME),$(REDIRECT_TIME); )url=$(REDIRECT_URL)" />
---
$(if $(REDIRECT_DISPLAY),$(subst <link>,[$(REDIRECT_URL)]($(REDIRECT_URL)),$(REDIRECT_DISPLAY)),[$(REDIRECT_URL)]($(REDIRECT_URL)))
endef

########################################
## {{{2 Heredoc: $(OUT_LICENSE)
########################################

#WORK
#	maybe turn this into frontmatter and a base64, with a sed parser
#	want it to he smaller and more portable

#>$(PUBLISH_METATITL): "$(COMPOSER_LICENSE_HEADLINE)"
override define HEREDOC_LICENSE =
---
pagetitle: "$(COMPOSER_LICENSE_HEADLINE)"
$(PUBLISH_METADATE): "$(COMPOSER_VERSION) ($(COMPOSER_RELDATE))"
---

# $(COMPOSER_LICENSE_HEADLINE)

## Copyright

	$(COPYRIGHT_FULL)
	All rights reserved.

# GNU GPL

*Source: <https://www.gnu.org/licenses/gpl-3.0.html>*

GNU GENERAL PUBLIC LICENSE
Version 3, 29 June 2007

Copyright (C) 2007 Free Software Foundation, Inc. <https://fsf.org/>
Everyone is permitted to copy and distribute verbatim copies
of this license document, but changing it is not allowed.

## Preamble

The GNU General Public License is a free, copyleft license for
software and other kinds of works.

The licenses for most software and other practical works are designed
to take away your freedom to share and change the works.  By contrast,
the GNU General Public License is intended to guarantee your freedom to
share and change all versions of a program--to make sure it remains free
software for all its users.  We, the Free Software Foundation, use the
GNU General Public License for most of our software; it applies also to
any other work released this way by its authors.  You can apply it to
your programs, too.

When we speak of free software, we are referring to freedom, not
price.  Our General Public Licenses are designed to make sure that you
have the freedom to distribute copies of free software (and charge for
them if you wish), that you receive source code or can get it if you
want it, that you can change the software or use pieces of it in new
free programs, and that you know you can do these things.

To protect your rights, we need to prevent others from denying you
these rights or asking you to surrender the rights.  Therefore, you have
certain responsibilities if you distribute copies of the software, or if
you modify it: responsibilities to respect the freedom of others.

For example, if you distribute copies of such a program, whether
gratis or for a fee, you must pass on to the recipients the same
freedoms that you received.  You must make sure that they, too, receive
or can get the source code.  And you must show them these terms so they
know their rights.

Developers that use the GNU GPL protect your rights with two steps:
(1) assert copyright on the software, and (2) offer you this License
giving you legal permission to copy, distribute and/or modify it.

For the developers' and authors' protection, the GPL clearly explains
that there is no warranty for this free software.  For both users' and
authors' sake, the GPL requires that modified versions be marked as
changed, so that their problems will not be attributed erroneously to
authors of previous versions.

Some devices are designed to deny users access to install or run
modified versions of the software inside them, although the manufacturer
can do so.  This is fundamentally incompatible with the aim of
protecting users' freedom to change the software.  The systematic
pattern of such abuse occurs in the area of products for individuals to
use, which is precisely where it is most unacceptable.  Therefore, we
have designed this version of the GPL to prohibit the practice for those
products.  If such problems arise substantially in other domains, we
stand ready to extend this provision to those domains in future versions
of the GPL, as needed to protect the freedom of users.

Finally, every program is threatened constantly by software patents.
States should not allow patents to restrict development and use of
software on general-purpose computers, but in those that do, we wish to
avoid the special danger that patents applied to a free program could
make it effectively proprietary.  To prevent this, the GPL assures that
patents cannot be used to render the program non-free.

The precise terms and conditions for copying, distribution and
modification follow.

## TERMS AND CONDITIONS

### 0. Definitions.

"This License" refers to version 3 of the GNU General Public License.

"Copyright" also means copyright-like laws that apply to other kinds of
works, such as semiconductor masks.

"The Program" refers to any copyrightable work licensed under this
License.  Each licensee is addressed as "you".  "Licensees" and
"recipients" may be individuals or organizations.

To "modify" a work means to copy from or adapt all or part of the work
in a fashion requiring copyright permission, other than the making of an
exact copy.  The resulting work is called a "modified version" of the
earlier work or a work "based on" the earlier work.

A "covered work" means either the unmodified Program or a work based
on the Program.

To "propagate" a work means to do anything with it that, without
permission, would make you directly or secondarily liable for
infringement under applicable copyright law, except executing it on a
computer or modifying a private copy.  Propagation includes copying,
distribution (with or without modification), making available to the
public, and in some countries other activities as well.

To "convey" a work means any kind of propagation that enables other
parties to make or receive copies.  Mere interaction with a user through
a computer network, with no transfer of a copy, is not conveying.

An interactive user interface displays "Appropriate Legal Notices"
to the extent that it includes a convenient and prominently visible
feature that (1) displays an appropriate copyright notice, and (2)
tells the user that there is no warranty for the work (except to the
extent that warranties are provided), that licensees may convey the
work under this License, and how to view a copy of this License.  If
the interface presents a list of user commands or options, such as a
menu, a prominent item in the list meets this criterion.

### 1. Source Code.

The "source code" for a work means the preferred form of the work
for making modifications to it.  "Object code" means any non-source
form of a work.

A "Standard Interface" means an interface that either is an official
standard defined by a recognized standards body, or, in the case of
interfaces specified for a particular programming language, one that
is widely used among developers working in that language.

The "System Libraries" of an executable work include anything, other
than the work as a whole, that (a) is included in the normal form of
packaging a Major Component, but which is not part of that Major
Component, and (b) serves only to enable use of the work with that
Major Component, or to implement a Standard Interface for which an
implementation is available to the public in source code form.  A
"Major Component", in this context, means a major essential component
(kernel, window system, and so on) of the specific operating system
(if any) on which the executable work runs, or a compiler used to
produce the work, or an object code interpreter used to run it.

The "Corresponding Source" for a work in object code form means all
the source code needed to generate, install, and (for an executable
work) run the object code and to modify the work, including scripts to
control those activities.  However, it does not include the work's
System Libraries, or general-purpose tools or generally available free
programs which are used unmodified in performing those activities but
which are not part of the work.  For example, Corresponding Source
includes interface definition files associated with source files for
the work, and the source code for shared libraries and dynamically
linked subprograms that the work is specifically designed to require,
such as by intimate data communication or control flow between those
subprograms and other parts of the work.

The Corresponding Source need not include anything that users
can regenerate automatically from other parts of the Corresponding
Source.

The Corresponding Source for a work in source code form is that
same work.

### 2. Basic Permissions.

All rights granted under this License are granted for the term of
copyright on the Program, and are irrevocable provided the stated
conditions are met.  This License explicitly affirms your unlimited
permission to run the unmodified Program.  The output from running a
covered work is covered by this License only if the output, given its
content, constitutes a covered work.  This License acknowledges your
rights of fair use or other equivalent, as provided by copyright law.

You may make, run and propagate covered works that you do not
convey, without conditions so long as your license otherwise remains
in force.  You may convey covered works to others for the sole purpose
of having them make modifications exclusively for you, or provide you
with facilities for running those works, provided that you comply with
the terms of this License in conveying all material for which you do
not control copyright.  Those thus making or running the covered works
for you must do so exclusively on your behalf, under your direction
and control, on terms that prohibit them from making any copies of
your copyrighted material outside their relationship with you.

Conveying under any other circumstances is permitted solely under
the conditions stated below.  Sublicensing is not allowed; section 10
makes it unnecessary.

### 3. Protecting Users' Legal Rights From Anti-Circumvention Law.

No covered work shall be deemed part of an effective technological
measure under any applicable law fulfilling obligations under article
11 of the WIPO copyright treaty adopted on 20 December 1996, or
similar laws prohibiting or restricting circumvention of such
measures.

When you convey a covered work, you waive any legal power to forbid
circumvention of technological measures to the extent such circumvention
is effected by exercising rights under this License with respect to
the covered work, and you disclaim any intention to limit operation or
modification of the work as a means of enforcing, against the work's
users, your or third parties' legal rights to forbid circumvention of
technological measures.

### 4. Conveying Verbatim Copies.

You may convey verbatim copies of the Program's source code as you
receive it, in any medium, provided that you conspicuously and
appropriately publish on each copy an appropriate copyright notice;
keep intact all notices stating that this License and any
non-permissive terms added in accord with section 7 apply to the code;
keep intact all notices of the absence of any warranty; and give all
recipients a copy of this License along with the Program.

You may charge any price or no price for each copy that you convey,
and you may offer support or warranty protection for a fee.

### 5. Conveying Modified Source Versions.

You may convey a work based on the Program, or the modifications to
produce it from the Program, in the form of source code under the
terms of section 4, provided that you also meet all of these conditions:

a) The work must carry prominent notices stating that you modified
it, and giving a relevant date.

b) The work must carry prominent notices stating that it is
released under this License and any conditions added under section
7.  This requirement modifies the requirement in section 4 to
"keep intact all notices".

c) You must license the entire work, as a whole, under this
License to anyone who comes into possession of a copy.  This
License will therefore apply, along with any applicable section 7
additional terms, to the whole of the work, and all its parts,
regardless of how they are packaged.  This License gives no
permission to license the work in any other way, but it does not
invalidate such permission if you have separately received it.

d) If the work has interactive user interfaces, each must display
Appropriate Legal Notices; however, if the Program has interactive
interfaces that do not display Appropriate Legal Notices, your
work need not make them do so.

A compilation of a covered work with other separate and independent
works, which are not by their nature extensions of the covered work,
and which are not combined with it such as to form a larger program,
in or on a volume of a storage or distribution medium, is called an
"aggregate" if the compilation and its resulting copyright are not
used to limit the access or legal rights of the compilation's users
beyond what the individual works permit.  Inclusion of a covered work
in an aggregate does not cause this License to apply to the other
parts of the aggregate.

### 6. Conveying Non-Source Forms.

You may convey a covered work in object code form under the terms
of sections 4 and 5, provided that you also convey the
machine-readable Corresponding Source under the terms of this License,
in one of these ways:

a) Convey the object code in, or embodied in, a physical product
(including a physical distribution medium), accompanied by the
Corresponding Source fixed on a durable physical medium
customarily used for software interchange.

b) Convey the object code in, or embodied in, a physical product
(including a physical distribution medium), accompanied by a
written offer, valid for at least three years and valid for as
long as you offer spare parts or customer support for that product
model, to give anyone who possesses the object code either (1) a
copy of the Corresponding Source for all the software in the
product that is covered by this License, on a durable physical
medium customarily used for software interchange, for a price no
more than your reasonable cost of physically performing this
conveying of source, or (2) access to copy the
Corresponding Source from a network server at no charge.

c) Convey individual copies of the object code with a copy of the
written offer to provide the Corresponding Source.  This
alternative is allowed only occasionally and noncommercially, and
only if you received the object code with such an offer, in accord
with subsection 6b.

d) Convey the object code by offering access from a designated
place (gratis or for a charge), and offer equivalent access to the
Corresponding Source in the same way through the same place at no
further charge.  You need not require recipients to copy the
Corresponding Source along with the object code.  If the place to
copy the object code is a network server, the Corresponding Source
may be on a different server (operated by you or a third party)
that supports equivalent copying facilities, provided you maintain
clear directions next to the object code saying where to find the
Corresponding Source.  Regardless of what server hosts the
Corresponding Source, you remain obligated to ensure that it is
available for as long as needed to satisfy these requirements.

e) Convey the object code using peer-to-peer transmission, provided
you inform other peers where the object code and Corresponding
Source of the work are being offered to the general public at no
charge under subsection 6d.

A separable portion of the object code, whose source code is excluded
from the Corresponding Source as a System Library, need not be
included in conveying the object code work.

A "User Product" is either (1) a "consumer product", which means any
tangible personal property which is normally used for personal, family,
or household purposes, or (2) anything designed or sold for incorporation
into a dwelling.  In determining whether a product is a consumer product,
doubtful cases shall be resolved in favor of coverage.  For a particular
product received by a particular user, "normally used" refers to a
typical or common use of that class of product, regardless of the status
of the particular user or of the way in which the particular user
actually uses, or expects or is expected to use, the product.  A product
is a consumer product regardless of whether the product has substantial
commercial, industrial or non-consumer uses, unless such uses represent
the only significant mode of use of the product.

"Installation Information" for a User Product means any methods,
procedures, authorization keys, or other information required to install
and execute modified versions of a covered work in that User Product from
a modified version of its Corresponding Source.  The information must
suffice to ensure that the continued functioning of the modified object
code is in no case prevented or interfered with solely because
modification has been made.

If you convey an object code work under this section in, or with, or
specifically for use in, a User Product, and the conveying occurs as
part of a transaction in which the right of possession and use of the
User Product is transferred to the recipient in perpetuity or for a
fixed term (regardless of how the transaction is characterized), the
Corresponding Source conveyed under this section must be accompanied
by the Installation Information.  But this requirement does not apply
if neither you nor any third party retains the ability to install
modified object code on the User Product (for example, the work has
been installed in ROM).

The requirement to provide Installation Information does not include a
requirement to continue to provide support service, warranty, or updates
for a work that has been modified or installed by the recipient, or for
the User Product in which it has been modified or installed.  Access to a
network may be denied when the modification itself materially and
adversely affects the operation of the network or violates the rules and
protocols for communication across the network.

Corresponding Source conveyed, and Installation Information provided,
in accord with this section must be in a format that is publicly
documented (and with an implementation available to the public in
source code form), and must require no special password or key for
unpacking, reading or copying.

### 7. Additional Terms.

"Additional permissions" are terms that supplement the terms of this
License by making exceptions from one or more of its conditions.
Additional permissions that are applicable to the entire Program shall
be treated as though they were included in this License, to the extent
that they are valid under applicable law.  If additional permissions
apply only to part of the Program, that part may be used separately
under those permissions, but the entire Program remains governed by
this License without regard to the additional permissions.

When you convey a copy of a covered work, you may at your option
remove any additional permissions from that copy, or from any part of
it.  (Additional permissions may be written to require their own
removal in certain cases when you modify the work.)  You may place
additional permissions on material, added by you to a covered work,
for which you have or can give appropriate copyright permission.

Notwithstanding any other provision of this License, for material you
add to a covered work, you may (if authorized by the copyright holders of
that material) supplement the terms of this License with terms:

a) Disclaiming warranty or limiting liability differently from the
terms of sections 15 and 16 of this License; or

b) Requiring preservation of specified reasonable legal notices or
author attributions in that material or in the Appropriate Legal
Notices displayed by works containing it; or

c) Prohibiting misrepresentation of the origin of that material, or
requiring that modified versions of such material be marked in
reasonable ways as different from the original version; or

d) Limiting the use for publicity purposes of names of licensors or
authors of the material; or

e) Declining to grant rights under trademark law for use of some
trade names, trademarks, or service marks; or

f) Requiring indemnification of licensors and authors of that
material by anyone who conveys the material (or modified versions of
it) with contractual assumptions of liability to the recipient, for
any liability that these contractual assumptions directly impose on
those licensors and authors.

All other non-permissive additional terms are considered "further
restrictions" within the meaning of section 10.  If the Program as you
received it, or any part of it, contains a notice stating that it is
governed by this License along with a term that is a further
restriction, you may remove that term.  If a license document contains
a further restriction but permits relicensing or conveying under this
License, you may add to a covered work material governed by the terms
of that license document, provided that the further restriction does
not survive such relicensing or conveying.

If you add terms to a covered work in accord with this section, you
must place, in the relevant source files, a statement of the
additional terms that apply to those files, or a notice indicating
where to find the applicable terms.

Additional terms, permissive or non-permissive, may be stated in the
form of a separately written license, or stated as exceptions;
the above requirements apply either way.

### 8. Termination.

You may not propagate or modify a covered work except as expressly
provided under this License.  Any attempt otherwise to propagate or
modify it is void, and will automatically terminate your rights under
this License (including any patent licenses granted under the third
paragraph of section 11).

However, if you cease all violation of this License, then your
license from a particular copyright holder is reinstated (a)
provisionally, unless and until the copyright holder explicitly and
finally terminates your license, and (b) permanently, if the copyright
holder fails to notify you of the violation by some reasonable means
prior to 60 days after the cessation.

Moreover, your license from a particular copyright holder is
reinstated permanently if the copyright holder notifies you of the
violation by some reasonable means, this is the first time you have
received notice of violation of this License (for any work) from that
copyright holder, and you cure the violation prior to 30 days after
your receipt of the notice.

Termination of your rights under this section does not terminate the
licenses of parties who have received copies or rights from you under
this License.  If your rights have been terminated and not permanently
reinstated, you do not qualify to receive new licenses for the same
material under section 10.

### 9. Acceptance Not Required for Having Copies.

You are not required to accept this License in order to receive or
run a copy of the Program.  Ancillary propagation of a covered work
occurring solely as a consequence of using peer-to-peer transmission
to receive a copy likewise does not require acceptance.  However,
nothing other than this License grants you permission to propagate or
modify any covered work.  These actions infringe copyright if you do
not accept this License.  Therefore, by modifying or propagating a
covered work, you indicate your acceptance of this License to do so.

### 10. Automatic Licensing of Downstream Recipients.

Each time you convey a covered work, the recipient automatically
receives a license from the original licensors, to run, modify and
propagate that work, subject to this License.  You are not responsible
for enforcing compliance by third parties with this License.

An "entity transaction" is a transaction transferring control of an
organization, or substantially all assets of one, or subdividing an
organization, or merging organizations.  If propagation of a covered
work results from an entity transaction, each party to that
transaction who receives a copy of the work also receives whatever
licenses to the work the party's predecessor in interest had or could
give under the previous paragraph, plus a right to possession of the
Corresponding Source of the work from the predecessor in interest, if
the predecessor has it or can get it with reasonable efforts.

You may not impose any further restrictions on the exercise of the
rights granted or affirmed under this License.  For example, you may
not impose a license fee, royalty, or other charge for exercise of
rights granted under this License, and you may not initiate litigation
(including a cross-claim or counterclaim in a lawsuit) alleging that
any patent claim is infringed by making, using, selling, offering for
sale, or importing the Program or any portion of it.

### 11. Patents.

A "contributor" is a copyright holder who authorizes use under this
License of the Program or a work on which the Program is based.  The
work thus licensed is called the contributor's "contributor version".

A contributor's "essential patent claims" are all patent claims
owned or controlled by the contributor, whether already acquired or
hereafter acquired, that would be infringed by some manner, permitted
by this License, of making, using, or selling its contributor version,
but do not include claims that would be infringed only as a
consequence of further modification of the contributor version.  For
purposes of this definition, "control" includes the right to grant
patent sublicenses in a manner consistent with the requirements of
this License.

Each contributor grants you a non-exclusive, worldwide, royalty-free
patent license under the contributor's essential patent claims, to
make, use, sell, offer for sale, import and otherwise run, modify and
propagate the contents of its contributor version.

In the following three paragraphs, a "patent license" is any express
agreement or commitment, however denominated, not to enforce a patent
(such as an express permission to practice a patent or covenant not to
sue for patent infringement).  To "grant" such a patent license to a
party means to make such an agreement or commitment not to enforce a
patent against the party.

If you convey a covered work, knowingly relying on a patent license,
and the Corresponding Source of the work is not available for anyone
to copy, free of charge and under the terms of this License, through a
publicly available network server or other readily accessible means,
then you must either (1) cause the Corresponding Source to be so
available, or (2) arrange to deprive yourself of the benefit of the
patent license for this particular work, or (3) arrange, in a manner
consistent with the requirements of this License, to extend the patent
license to downstream recipients.  "Knowingly relying" means you have
actual knowledge that, but for the patent license, your conveying the
covered work in a country, or your recipient's use of the covered work
in a country, would infringe one or more identifiable patents in that
country that you have reason to believe are valid.

If, pursuant to or in connection with a single transaction or
arrangement, you convey, or propagate by procuring conveyance of, a
covered work, and grant a patent license to some of the parties
receiving the covered work authorizing them to use, propagate, modify
or convey a specific copy of the covered work, then the patent license
you grant is automatically extended to all recipients of the covered
work and works based on it.

A patent license is "discriminatory" if it does not include within
the scope of its coverage, prohibits the exercise of, or is
conditioned on the non-exercise of one or more of the rights that are
specifically granted under this License.  You may not convey a covered
work if you are a party to an arrangement with a third party that is
in the business of distributing software, under which you make payment
to the third party based on the extent of your activity of conveying
the work, and under which the third party grants, to any of the
parties who would receive the covered work from you, a discriminatory
patent license (a) in connection with copies of the covered work
conveyed by you (or copies made from those copies), or (b) primarily
for and in connection with specific products or compilations that
contain the covered work, unless you entered into that arrangement,
or that patent license was granted, prior to 28 March 2007.

Nothing in this License shall be construed as excluding or limiting
any implied license or other defenses to infringement that may
otherwise be available to you under applicable patent law.

### 12. No Surrender of Others' Freedom.

If conditions are imposed on you (whether by court order, agreement or
otherwise) that contradict the conditions of this License, they do not
excuse you from the conditions of this License.  If you cannot convey a
covered work so as to satisfy simultaneously your obligations under this
License and any other pertinent obligations, then as a consequence you may
not convey it at all.  For example, if you agree to terms that obligate you
to collect a royalty for further conveying from those to whom you convey
the Program, the only way you could satisfy both those terms and this
License would be to refrain entirely from conveying the Program.

### 13. Use with the GNU Affero General Public License.

Notwithstanding any other provision of this License, you have
permission to link or combine any covered work with a work licensed
under version 3 of the GNU Affero General Public License into a single
combined work, and to convey the resulting work.  The terms of this
License will continue to apply to the part which is the covered work,
but the special requirements of the GNU Affero General Public License,
section 13, concerning interaction through a network will apply to the
combination as such.

### 14. Revised Versions of this License.

The Free Software Foundation may publish revised and/or new versions of
the GNU General Public License from time to time.  Such new versions will
be similar in spirit to the present version, but may differ in detail to
address new problems or concerns.

Each version is given a distinguishing version number.  If the
Program specifies that a certain numbered version of the GNU General
Public License "or any later version" applies to it, you have the
option of following the terms and conditions either of that numbered
version or of any later version published by the Free Software
Foundation.  If the Program does not specify a version number of the
GNU General Public License, you may choose any version ever published
by the Free Software Foundation.

If the Program specifies that a proxy can decide which future
versions of the GNU General Public License can be used, that proxy's
public statement of acceptance of a version permanently authorizes you
to choose that version for the Program.

Later license versions may give you additional or different
permissions.  However, no additional obligations are imposed on any
author or copyright holder as a result of your choosing to follow a
later version.

### 15. Disclaimer of Warranty.

THERE IS NO WARRANTY FOR THE PROGRAM, TO THE EXTENT PERMITTED BY
APPLICABLE LAW.  EXCEPT WHEN OTHERWISE STATED IN WRITING THE COPYRIGHT
HOLDERS AND/OR OTHER PARTIES PROVIDE THE PROGRAM "AS IS" WITHOUT WARRANTY
OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING, BUT NOT LIMITED TO,
THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
PURPOSE.  THE ENTIRE RISK AS TO THE QUALITY AND PERFORMANCE OF THE PROGRAM
IS WITH YOU.  SHOULD THE PROGRAM PROVE DEFECTIVE, YOU ASSUME THE COST OF
ALL NECESSARY SERVICING, REPAIR OR CORRECTION.

### 16. Limitation of Liability.

IN NO EVENT UNLESS REQUIRED BY APPLICABLE LAW OR AGREED TO IN WRITING
WILL ANY COPYRIGHT HOLDER, OR ANY OTHER PARTY WHO MODIFIES AND/OR CONVEYS
THE PROGRAM AS PERMITTED ABOVE, BE LIABLE TO YOU FOR DAMAGES, INCLUDING ANY
GENERAL, SPECIAL, INCIDENTAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF THE
USE OR INABILITY TO USE THE PROGRAM (ITHER PARTY HAS BEEN ADVISED OF THE
POSSIBILITY OF SUCH DAMAGES.

### 17. Interpretation of Sections 15 and 16.

If the disclaimer of warranty and limitation of liability provided
above cannot be given local legal effect according to their terms,
reviewing courts shall apply local law that most closely approximates
an absolute waiver of all civil liability in connection with the
Program, unless a warranty or assumption of liability accompanies a
copy of the Program in return for a fee.

### END OF TERMS AND CONDITIONS

## How to Apply These Terms to Your New Programs

If you develop a new program, and you want it to be of the greatest
possible use to the public, the best way to achieve this is to make it
free software which everyone can redistribute and change under these terms.

To do so, attach the following notices to the program.  It is safest
to attach them to the start of each source file to most effectively
state the exclusion of warranty; and each file should have at least
the "copyright" line and a pointer to where the full notice is found.

\<one line to give the program's name and a brief idea of what it does.\>
Copyright (C) \<year>  \<name of author>

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <https://www.gnu.org/licenses/>.

Also add information on how to contact you by electronic and paper mail.

If the program does terminal interaction, make it output a short
notice like this when it starts in an interactive mode:

\<program\>  Copyright (C) \<year\>  \<name of author\>
This program comes with ABSOLUTELY NO WARRANTY; for details type 'show w'.
This is free software, and you are welcome to redistribute it
under certain conditions; type 'show c' for details.

The hypothetical commands 'show w' and 'show c' should show the appropriate
parts of the General Public License.  Of course, your program's commands
might be different; for a GUI interface, you would use an "about box".

You should also get your employer (if you work as a programmer) or school,
if any, to sign a "copyright disclaimer" for the program, if necessary.
For more information on this, and how to apply and follow the GNU GPL, see
<https://www.gnu.org/licenses/>.

The GNU General Public License does not permit incorporating your program
into proprietary programs.  If your program is a subroutine library, you
may consider it more useful to permit linking proprietary applications with
the library.  If this is what you want to do, use the GNU Lesser General
Public License instead of this License.  But first, please read
<https://www.gnu.org/licenses/why-not-lgpl.html>.
endef

########################################
## {{{2 Heredoc: wordlist
########################################

override define HEREDOC_SPELL_WORDLIST =
########################################
# targets

bld
config
configyml
debugit
distrib
doforce
doitall
donotdo
dosetup
init
proc
subdirs
templatemd
templateyml

########################################
# options

docolor
docx
epub
failifw
makejobs
pptx
revealjs
toc

########################################
# commands

bootlint
bootswatch
chmod
coreutils
cp
diffutils
domake
env
findutils
fontawes
gzip
htop
ls
mdthemes
mdviewer
mkdir
mv
npm
pandoc
printf
procps
realmake
realpath
rs
rsync
scm
sed
uname
util
watercss
wget
yq

########################################
# variables

basename
checkit
cmd
cmt
codeblock
configs
conv
curdir
dateformat
datemark
datenow
datestamp
datestring
desc
destdir
dirs
dofail
endoline
eol
eval
expr
extn
fileext
firacct
firproj
fullname
gitattributes
gitbnch
gitconfig
gitignore
gitrepo
helpout
heredoc
lic
linerule
lnx
logfile
lpdf
makecmdgoal
makecmdgoals
makeflags
maxlist
metaauth
metadate
metadesc
metatags
metatitl
nocolor
nofail
num
nums
pagedir
pageone
reldate
repopage
rgx
rss
showdir
skel
src
tagsmain
techname
tgts
tinyname
tmp
tmpl
toafile
tst
ver

########################################
# configuration

colsbreak
colsorder
colsreorder
colsresize
colsscroll
colssize
datesdisplay
dateslibrary
datesparse
datestimezone
digestchars
digestcontinue
digestcount
digestexpanded
digestpermalink
digestspacer
digesttitle
folderauto
foldername
listsexpanded
listsspacer
metadatadescription
metadatahomepage
metainfodisplay
metainfoempty
metalist
metalistauthordisplay
metalistauthorempty
metalistauthortitle
metalistdatedisplay
metalistdateempty
metalistdatetitle
metalistdescriptiondisplay
metalistdescriptionempty
metalistdescriptiontitle
metalisttagsdisplay
metalisttagsempty
metalisttagstitle
metalisttitledisplay
metalisttitleempty
metalisttitletitle
navbarsbrand
navbarscomposer
navbarscopyright
navbarssearchcall
navbarssearchform
navbarssearchname
navbarssearchsite
pagesappend
pagescopy
pagescss
pagesfooter
pagesheader
readtimedisplay
readtimewpm
redirectdisplay
redirectexclude
redirecttime
redirecttitle
sitemapexclude
sitemapexpanded
sitemapspacer
sitemaptitle

########################################
# extensions

articleauthoring
asciidoc
asciidoctor
atx
autolink
backtick
bbcode
beamer
biblatex
bibtex
blankline
blockquote
chunkedhtml
commonmark
csljson
djot
docbook
dokuwiki
dzslides
escapable
exts
fb
fluxbb
gfm
hubzilla
icml
intraword
ipynb
jats
jira
markua
mediawiki
mmd
multiline
odt
opendocument
opml
phpbb
phpextra
rebase
rst
rtf
slideous
slidy
solarized
startnum
subsuperscripts
tagsmain
techname
tei
texinfo
typst
vimdoc
wikilinks
xenforo
xwiki
zimwiki

########################################
# examples

abspath
endif
foreach
ifneq
img
kae
kv
kz
lastword
metainfo
nav
navbars
permalink
pwd
readtime
txt
yml

########################################
# text

cms
composermk
composeryml
divs
garybgenett
genett
gpl
js
json
macports
makefile
pre
readme
yaml

########################################
# exceptions

jobserver
parsable
performant
prettification
recurse
recursing
stylesheet
stylesheets
subshells
webpages

########################################
# endef
endef

################################################################################
# }}}1
################################################################################
# {{{1 Composer Output
################################################################################

########################################
## {{{2 Colors
########################################

# https://en.wikipedia.org/wiki/ANSI_escape_code#Colors

override SED_ESCAPE_CONTROL		:= [[:cntrl:]][[][0-9]+[DC]
override SED_ESCAPE_COLOR		:= [[:cntrl:]][[][0-9]{1,2}([;][0-9]{2})?m

#>override _D				:= \e[0;37m
override define COMPOSER_COLOR =
override _D				:= \e[0m
override _H				:= \e[0;32m
override _C				:= \e[0;36m
override _M				:= \e[0;33m
override _N				:= \e[0;31m
override _E				:= \e[0;35m
override _S				:= \e[0;34m
override _F				:= \e[41;37m
endef

override define COMPOSER_NOCOLOR =
override _D				:=
override _H				:=
override _C				:=
override _M				:=
override _N				:=
override _E				:=
override _S				:=
override _F				:=
endef

override $(HEADERS)-colors = \
	$(PRINT) "$(_D)_D = Default$(_D)"; \
	$(PRINT) "$(_H)_H = Header$(_D)"; \
	$(PRINT) "$(_C)_C = Configuration$(_D)"; \
	$(PRINT) "$(_M)_M = Message$(_D)"; \
	$(PRINT) "$(_N)_N = Notice$(_D)"; \
	$(PRINT) "$(_E)_E = Extra$(_D)"; \
	$(PRINT) "$(_S)_S = Syntax$(_D)"; \
	$(PRINT) "$(_F)_F = Fail$(_D)"; \

ifneq ($(COMPOSER_DOCOLOR),)
$(eval $(call COMPOSER_COLOR))
else
$(eval $(call COMPOSER_NOCOLOR))
endif

########################################
## {{{2 Formatting
########################################

#> update: TITLE_LN := ENDOLINE LINERULE
override COMMENTED			:= $(_S)\#$(_D) $(NULL)
override CODEBLOCK			:= $(NULL)    $(NULL)
override ENDOLINE			= $(ECHO) "$(_D)\n"
override LINERULE			= $(ECHO) "$(_S)";	$(PRINTF)  "-%.0s" {1..$(COLUMNS)}	; $(ENDOLINE)
override HEADER_L			:= $(ECHO) "$(_S)";	$(PRINTF) "\#%.0s" {1..$(COLUMNS)}	; $(ENDOLINE)

# https://en.wikipedia.org/wiki/ANSI_escape_code#CSI_(Control_Sequence_Introducer)_sequences
ifneq ($(COMPOSER_DOCOLOR),)
override TABLE_C2			:= $(PRINTF) "$(_D)$(COMMENTED)%b$(_D)\e[128D\e[22C$(COMMENTED)%b$(_D)\n"
override TABLE_M2			:= $(PRINTF) "$(_S)|$(_D) %b$(_D)\e[128D\e[22C$(_S)|$(_D) %b$(_D)\n"
override TABLE_M3			:= $(PRINTF) "$(_S)|$(_D) %b$(_D)\e[128D\e[22C$(_S)|$(_D) %b$(_D)\e[128D\e[54C$(_S)|$(_D) %b$(_D)\n"
override TABLE_M5			:= $(PRINTF) "$(_S)|$(_D) %b$(_D)\e[128D\e[24C$(_S)|$(_D) %b$(_D)\e[128D\e[38C$(_S)|$(_D) %b$(_D)\e[128D\e[52C$(_S)|$(_D) %b$(_D)\e[128D\e[66C$(_S)|$(_D) %b$(_D)\e[128D\e[80C\n"
override COLUMN_2			:= $(PRINTF) "$(_D)%b$(_D)\e[128D\e[39C %b$(_D)\n"
override PRINT				:= $(PRINTF) "$(_D)%b$(_D)\n"
else
override TABLE_C2			:= $(PRINTF) "$(COMMENTED)%-20s$(COMMENTED)%s\n"
override TABLE_M2			:= $(PRINTF) "| %-20s| %s\n"
override TABLE_M3			:= $(PRINTF) "| %-20s| %-30s| %s\n"
override TABLE_M5			:= $(PRINTF) "| %-22s| %-12s| %-12s| %-12s| %-12s\n"
override COLUMN_2			:= $(PRINTF) "%-39s %s\n"
override PRINT				:= $(PRINTF) "%s\n"
endif

override TABLE_M2_HEADER_L		:= $(TABLE_M2) "$(_S):---" "$(_S):---"
override TABLE_M3_HEADER_L		:= $(TABLE_M3) "$(_S):---" "$(_S):---" "$(_S):---"
override TABLE_M5_HEADER_L		:= $(TABLE_M5) "$(_S):---" "$(_S):---" "$(_S):---" "$(_S):---" "$(_S):---"

########################################
## {{{2 Titles
########################################

#> update: TITLE_LN := ENDOLINE LINERULE

#>		if	[ "$(1)" = "-1" ]; \
#>		then	$(ECHO) "$(_D)\n$(_N)$(PUBLISH_CMD_BEG) fold-begin	1	1		$(SPECIAL_VAL) $(2) $(PUBLISH_CMD_END)$(_D)\n\n"; \
#>		else	$(ECHO) "$(_D)\n$(_N)$(PUBLISH_CMD_BEG) fold-begin	$(1)	$(SPECIAL_VAL)	$(SPECIAL_VAL) $(2) $(PUBLISH_CMD_END)$(_D)\n\n"; \
#>		fi;
override TITLE_LN = \
	if	[ "$(COMPOSER_DOITALL_$(HELPOUT))" = "$(PUBLISH)" ] && \
		[ "$(1)" != "-1" ] && \
		[ "$(1)" != "1" ] && \
		[ "$(1)" != "$(DEPTH_MAX)" ]; \
	then \
		$(ECHO) "$(_D)\n$(_N)$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)$(_D)\n\n"; \
		$(ECHO) "$(_D)\n$(_N)$(PUBLISH_CMD_BEG) box-begin $(1) $(2) $(PUBLISH_CMD_END)$(_D)\n\n"; \
	else \
		ttl_len="`$(EXPR) length '$(2)'`"; \
		ttl_len="`$(EXPR) $(COLUMNS) - 2 - $(1) - $${ttl_len}`"; \
		if [ "$(1)" -le "0" ]; then ttl_len="`$(EXPR) $${ttl_len} - 1 + $(1)`"; fi; \
		if [ "$(1)" -gt "0" ] && [ "$(1)" -le "$(HEAD_MAIN)" ]; then \
			if [ "$(COMPOSER_DOITALL_$(HELPOUT))" = "$(PUBLISH)" ]; \
			then	$(ECHO) "$(_D)\n$(_N)$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)$(_D)\n\n"; \
			else	$(ENDOLINE); $(LINERULE); \
			fi; \
		fi; \
		$(ENDOLINE); \
		$(ECHO) "$(_S)"; \
		if [ "$(1)" -le "0" ]; then $(ECHO) "\#"; fi; \
		if [ "$(1)" -gt "0" ]; then $(PRINTF) "\#%.0s" {1..$(1)}; fi; \
		$(ECHO) "$(_D) $(_H)$(2)$(_D) $(_S)"; \
		eval $(PRINTF) \"\#%.0s\" {1..$${ttl_len}}; \
		$(ENDOLINE); \
		if [ "$(1)" -eq "0" ]; then $(ENDOLINE); $(LINERULE); fi; \
		if [ -z "$(3)" ]; then $(ENDOLINE); fi; \
	fi

#>		$(ECHO) "$(_D)\n$(_N)$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)$(_D)\n\n";
override TITLE_END = \
	if [ "$(COMPOSER_DOITALL_$(HELPOUT))" = "$(PUBLISH)" ]; then \
		$(ECHO) "$(_D)\n$(_N)$(PUBLISH_CMD_BEG) box-end $(PUBLISH_CMD_END)$(_D)\n\n"; \
	fi

########################################
## {{{2 YQ Colors
########################################

override YQ_WRITE_OUT_COLOR_NULL := \
	$(KEY_NULL) \
	$(KEY_FALSE) \
	$(KEY_TRUE) \

override YQ_WRITE_OUT_COLOR_MARK := \
	spacer \

override YQ_WRITE_OUT_COLOR := \
	$(if $(COMPOSER_DOCOLOR),| $(SED) \
		$(foreach FILE,$(YQ_WRITE_OUT_COLOR_NULL),\
			-e "s|([[:space:]]+)[\"]?($(FILE))[\"]?($(SED_ESCAPE_COLOR))?($(SED_ESCAPE_COLOR))?($(SED_ESCAPE_COLOR))?$$|\1[_N]\2|g" \
		) \
		$(foreach FILE,$(YQ_WRITE_OUT_COLOR_MARK),\
			-e "s|([[:space:]]+)[\"]?($(FILE))[\"]?($(SED_ESCAPE_COLOR))?($(SED_ESCAPE_COLOR))?($(SED_ESCAPE_COLOR))?$$|\1[_M]\2|g" \
		) \
		-e "s|$$|[_D]|g" \
		$(foreach FILE,_D _N _M,\
			-e "s|[[]$(FILE)[]]|$(shell $(ECHO) "$($(FILE))")|g" \
		) \
	)

################################################################################
# {{{1 Composer Headers
################################################################################

########################################
## {{{2 $(.)set_title
########################################

#> validate: grep -E "set_title" Makefile
.PHONY: $(.)set_title-%
$(.)set_title-%:
ifeq ($(MAKELEVEL),0)
ifneq ($(COMPOSER_DOCOLOR),)
	@$(ECHO) "\e]0;$(COMPOSER_FULLNAME) ($(*)) $(DIVIDE) $(CURDIR)\a"
endif
endif
	@$(ECHO) ""

########################################
## {{{2 $(HEADERS)
########################################

#> $(@) > $(COMPOSER_PANDOC) > $(EXAMPLE) > $(SUBDIRS)

#WORKING:FIX:FORMAT
#	it may be the next evolution to turn COMPOSER_YML_DATA into a COMPOSER_TMP file, and pass around that value instead of a blob...
#	add ifneq ... MAKECMDGOALS delimeters throughout, to (hopefully) get lighter and faster...
#		create COMPOSER_RECURSIVE and other one-shot checkers, similar to PUBLISH_MAKECMDGOALS...
#			COMPOSER_LIBRARY + COMPOSER_LIBRARY_AUTO_UPDATE
#			DEBUGIT + TESTING
#			HELPOUT
#			CREATOR
#			PUBLISH-PRINTER
#			PUBLISH-EXAMPLE
#			etc.
#		really focus on wrapping all the HEREDOC entries, which are just burning memory and processing...
#	shouldn't $(EXAMPLE) be below $(@)?  and what about the formatting/structure for $(@)-options?
#	verify general header consistency; from "Reserved" section: grep -E -e "[{][{][{][0-9]+" -e "^([#][>])?[.]PHONY[:]" Makefile

#> validate: grep -oE "[$][(]HEADERS[)]-[^[:space:],]+" Makefile | sort -u

########################################
### {{{3 $(HEADERS)
########################################

ifneq ($(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),)
override COMPOSER_DEBUGIT		:= 1
override COMPOSER_DEBUGIT_ALL		:=
endif

override $(HEADERS)-list-path := \
	COMPOSER_ROOT \
	CURDIR \
	MAKEFILE_LIST \
	COMPOSER_INCLUDES \
	COMPOSER_YML_LIST \
	COMPOSER_LIBRARY \

override $(HEADERS)-list-make := \
	MAKEFLAGS \
	MAKELEVEL \

#> update: .PHONY: $(EXAMPLE)

override $(HEADERS)-$(EXAMPLE)-extension := \
	-$(INSTALL) \
	$(TOKEN) \
	$(.)yml \
	$(.)md \

.PHONY: $(HEADERS)
$(HEADERS): $(.)set_title-$(HEADERS)
$(HEADERS): $(NOTHING)-$(HEADERS)
$(HEADERS):
	@$(ECHO) ""

########################################
### {{{3 $(HEADERS)-$(EXAMPLE)
########################################

#> update: $(HEADERS),.*,.*,

.PHONY: $(HEADERS)-$(EXAMPLE)
$(HEADERS)-$(EXAMPLE): $(.)set_title-$(HEADERS)-$(EXAMPLE)
$(HEADERS)-$(EXAMPLE):
ifneq ($(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),)
	@$(foreach FILE,-1 0 1 2 3,\
		$(call TITLE_LN ,$(FILE),TITLE: $(FILE) / x)	; $(PRINT) "$(EXAMPLE)"; \
		$(call TITLE_LN ,$(FILE),TITLE: $(FILE) / 1,1)	; $(PRINT) "$(EXAMPLE)"; \
	)
endif
	@$(call $(HEADERS))
	@$(call $(HEADERS),$(TESTING),1)
	@$(call $(HEADERS),$(TESTING),,1)
	@$(call $(HEADERS),$(TESTING),1,1)
	@	$(eval override c_base := $(@)) \
		$(eval override c_list := $(@)$(COMPOSER_FILEEXT_DEFAULT)) \
		$(call $(HEADERS)-$(COMPOSER_PANDOC),$(notdir $(PANDOC)),$(COMPOSER_DEBUGIT)); \
		$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),\
			$(LINERULE); \
			$(ECHO) "$(_N)"; \
			$(call $(HEADERS)-$(COMPOSER_PANDOC)-$(PRINTER)); \
			$(ECHO) "$(_D)"; \
		)
#>	@$(LINERULE)
	@$(call $(HEADERS)-action,$(CURDIR),$(TESTING),$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),$(DEBUGIT)),$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),note))
	@$(call $(HEADERS)-note,$(CURDIR),$(TESTING),$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),$(DEBUGIT)),$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),note))
	@$(call $(HEADERS)-dir,$(CURDIR),directory,$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),note))
	@$(call $(HEADERS)-file,$(CURDIR),creating,$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),note))
	@$(call $(HEADERS)-skip,$(CURDIR),skipping,$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),note))
	@$(call $(HEADERS)-rm,$(CURDIR),removing,$(if $(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),note))
ifneq ($(COMPOSER_DOITALL_$(HEADERS)-$(EXAMPLE)),)
	@$(LINERULE)
	@$(call $(COMPOSER_TINYNAME)-note,				$(TESTING))
	@$(call $(COMPOSER_TINYNAME)-mkdir,				$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE))
	@$(call $(COMPOSER_TINYNAME)-makefile,				$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE)/$(MAKEFILE),1)
	@$(call $(COMPOSER_TINYNAME)-make,COMPOSER_DEBUGIT= --directory	$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE) $(NOTHING))
	@$(call $(COMPOSER_TINYNAME)-cp,				$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE)/$(MAKEFILE),$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE)/$(MAKEFILE).$(TESTING))
	@$(call $(COMPOSER_TINYNAME)-ln,				$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE)/$(MAKEFILE),$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE)/$(MAKEFILE).$(TESTING))
	@$(call $(COMPOSER_TINYNAME)-mv,				$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE)/$(MAKEFILE),$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE)/$(MAKEFILE).$(TESTING))
	@$(call $(COMPOSER_TINYNAME)-rm,				$(CURDIR)/$(COMPOSER_CMS)-$(HEADERS)-$(EXAMPLE),1)
#> update: .PHONY: $(EXAMPLE)
	@$(foreach FILE,$($(HEADERS)-$(EXAMPLE)-extension),\
		$(eval override EXT := $(subst $(TOKEN),,$(FILE))) \
		$(call $(HEADERS)-action,$(EXAMPLE)$(EXT)); \
		$(call $(.)$(EXAMPLE)$(EXT)) \
		$(call NEWLINE) \
	)
endif
	@$(LINERULE)
	@$(call $(HEADERS)-colors)

########################################
### {{{3 $(HEADERS)-$(@)
########################################

########################################
#### {{{4 $(HEADERS)-$(@)
########################################

#> update: COMPOSER_OPTIONS
#> update: $(HEADERS),.*,.*,

.PHONY: $(HEADERS)-%
$(HEADERS)-%:
	@$(call $(HEADERS),$(*))

#>	$(if $(or $(COMPOSER_DEBUGIT),$(2)),$(foreach FILE,$(if $(3),$(COMPOSER_OPTIONS_PANDOC),$(COMPOSER_OPTIONS_MAKE)),
override $(HEADERS) = \
	$(call $(HEADERS)-line,$(3)); \
	$(call $(HEADERS)-table,$(3)) "$(_H)$(COMPOSER_FULLNAME)" "$(_N)$(COMPOSER_DIR)"; \
	$(call $(HEADERS)-line,$(3),1); \
	$(foreach FILE,$($(HEADERS)-list-path),\
		$(call $(HEADERS)-table,$(3)) \
			"$(_E)$(FILE)" \
			"$(_N)$(if $(filter COMPOSER_ROOT,$(FILE)),$(COMPOSER_ROOT),$(call $(HEADERS)-options-conv,$(_N),$($(FILE))))"; \
	) \
	$(call $(HEADERS)-table,$(3)) \
		"$(_E)MAKECMDGOALS" \
		"$(_H)$(call $(HEADERS)-options-conv,$(_H),\
			$(if $(1),$(1),$(@)))$(if \
			$(COMPOSER_DOITALL_$(if $(1),$(1),$(@)))	,$(_D)-$(_E)$(COMPOSER_DOITALL_$(if $(1),$(1),$(@))))$(_D) $(_S)$(DIVIDE)$(if \
			$(MAKECMDGOALS)					,$(_D) $(_M)$(call $(HEADERS)-options-conv,$(_M),$(MAKECMDGOALS)))"; \
	$(if $(or $(COMPOSER_DEBUGIT),$(2)),$(foreach FILE,$($(HEADERS)-list-make),\
		$(call $(HEADERS)-table,$(3)) \
			"$(_E)$(FILE)" \
			"$(_N)$($(FILE))"; \
	)) \
	$(if $(or $(COMPOSER_DEBUGIT),$(2),$(3)),$(foreach FILE,$(if $(3),$(COMPOSER_OPTIONS_PANDOC),$(COMPOSER_OPTIONS_MAKE)),\
		$(call $(HEADERS)-options,$(FILE),$(3)); \
	)) \
	$(call $(HEADERS)-line,$(3))

########################################
#### {{{4 $(HEADERS)-options
########################################

########################################
##### {{{5 $(HEADERS)-options
########################################

#> update: COMPOSER_OPTIONS

override $(HEADERS)-options = \
	$(call $(HEADERS)-table,$(2)) \
		"$(_C)$(1)" \
		"$(if $(filter $(1),$(COMPOSER_OPTIONS_GLOBAL)),$(_E)$(MARKER))$(if \
			$(call $(HEADERS)-options-val,$(1)),$(if \
				$(filter $(1),$(COMPOSER_OPTIONS_GLOBAL)),$(_D) )$(strip \
				$(_M)$(call $(HEADERS)-options-conv,$(_M),$(call $(HEADERS)-options-val,$(1))) \
			))"

########################################
##### {{{5 $(HEADERS)-options-conv
########################################

#> update: $(HOME)
#> update: COMPOSER_CONV.*COMPOSER_TINYNAME

override $(HEADERS)-options-conv = \
	$(patsubst $(HOME)/%,$(_F)(~)/%$(1),\
		$(call COMPOSER_CONV,$(EXPAND),$(call COMPOSER_CONV,[$(COMPOSER_TINYNAME)],$(2),,1,1),1,1,1) \
	)

########################################
##### {{{5 $(HEADERS)-options-files
########################################

#> update: COMPOSER_MAXLIST

override $(HEADERS)-options-files = \
	$(if $(COMPOSER_MAXLIST),\
		$(if $(filter \
			$(SPECIAL_VAL) \
			$(words $($(1))) \
			,\
			$(COMPOSER_MAXLIST) \
		),\
			$(call $(HEADERS)-options-files-out,$(1)) \
		,\
			$(wordlist 1,$(COMPOSER_MAXLIST),$(call		$(HEADERS)-options-files-out,$(1)))$(if \
			$(wordlist $(COMPOSER_MAXLIST),$(words $(call	$(HEADERS)-options-files-out,$(1))),$($(1))),$(_D) $(call $(HEADERS)-options-files-maxlist)) \
		) \
	,\
		$(if $($(1)),$(call $(HEADERS)-options-files-maxlist)) \
	)

########################################
##### {{{5 $(HEADERS)-options-files-maxlist
########################################

#>	$(_F)$(EXPAND)$(_D) $(_E)[COMPOSER_MAXLIST] $(MARKER) [$(TARGETS)]
override $(HEADERS)-options-files-maxlist = \
	$(_F)$(EXPAND)$(_D) $(_E)COMPOSER_MAXLIST $(MARKER) $(TARGETS)

########################################
##### {{{5 $(HEADERS)-options-files-out
########################################

override $(HEADERS)-options-files-out = $(_D)$(strip $(if \
	$(call COMPOSER_FILTERS,$(1)_CONFIGS)		,[$(_F)$(call COMPOSER_FILTERS,$(1)_CONFIGS)$(_D)] )$(if \
	$(filter	$($(1)_DEFAULT),$($(1)))	,$(_H)$(filter $($(1)_DEFAULT),$($(1)))$(if \
	$(filter-out	$($(1)_DEFAULT),$($(1)))	,$(_D) $(_S)$(DIVIDE)$(_D) ))$(_M)$(filter-out $($(1)_DEFAULT),$($(1))) \
)

########################################
##### {{{5 $(HEADERS)-options-val
########################################

#> update: COMPOSER_MAXLIST

#>			$(if $(filter $(COMPOSER_ROOT)/%,$(COMPOSER_EXPORT)),	$(_H)$($(1))$(_D) $(_E)$(MARKER)
#>							$(_N)$(MARKER)$(_D)	$(_F)$($(1))
override $(HEADERS)-options-val = $(strip \
	$(if $(filter C_EXPORT_%,$(1)),\
		$(if $(filter C_EXPORT_DESTDIR,$(1)),\
			$(if $(filter $(COMPOSER_ROOT)/%,$(COMPOSER_EXPORT)),	$(_H)$(COMPOSER_EXPORT)$(_D) $(_E)$(MARKER) ,\
							$(_N)$(MARKER)$(_D)	$(_F)$(COMPOSER_EXPORT) \
			) \
		,\
			$(if $(filter $(COMPOSER_ROOT)/%,$(COMPOSER_EXPORT)),	$($(1)) ,\
							$(_N)$(DIVIDE)$(_D)	$(_E)$($(1)) \
			) \
		) \
	,\
	$(if $(filter $(COMPOSER_OPTIONS_MAXLIST),$(1)),	$(call $(HEADERS)-options-files,$(1)) ,\
	$(if $(filter c_css,$(1)),				$(call c_css_select,$(c_type)) ,\
	$(if $(filter c_list,$(1)),				$(call c_list_var) ,\
								$(subst ",\",$($(1))) \
	)))) \
)

########################################
### {{{3 $(HEADERS)-$(SUBDIRS)
########################################

override $(HEADERS)-$(SUBDIRS) = \
	if [ "$(MAKELEVEL)" = "0" ]; then \
		$(call $(HEADERS),$(1)); \
		$(call $(1)-$(CONFIGS),1) \
	fi; \
	if [ -n "$(COMPOSER_DOITALL_$(1))" ]; then \
		if [ -n "$(COMPOSER_DEBUGIT)" ]; then \
			$(call $(HEADERS),$(1),1); \
		else \
			$(call $(HEADERS)-dir,$(CURDIR)); \
		fi; \
	fi

########################################
### {{{3 $(HEADERS)-$(COMPOSER_PANDOC)
########################################

########################################
#### {{{4 $(HEADERS)-$(COMPOSER_PANDOC)
########################################

#> update: $(HEADERS),.*,.*,
override $(HEADERS)-$(COMPOSER_PANDOC) = \
	if [ -z "$(COMPOSER_DEBUGIT)" ]; then \
		$(call $(HEADERS)-file,$(CURDIR),$(1)); \
	else \
		$(call $(HEADERS),$(1),,1); \
		$(ECHO) "$(_H)$(MARKER)$(_D) $(_C)"; \
		$(call $(HEADERS)-$(COMPOSER_PANDOC)-options,$(2)); \
		$(ECHO) "$(_D)\n"; \
	fi

########################################
#### {{{4 $(HEADERS)-$(COMPOSER_PANDOC)-$(NOTHING)
########################################

#> update: $(HEADERS)-note.*$(_H)

#>		$(call $(NOTHING)-$(NOTHING),$(COMPOSER_PANDOC),c_type=\"$(c_type)\" c_base=\"$(c_base)\" c_list=\"$(c_list)\"$(_D) $(_E)c_list_var=\"$(call c_list_var_source)\");
override $(HEADERS)-$(COMPOSER_PANDOC)-$(NOTHING) = \
	if	[ -z "$(c_type)" ] || \
		[ -z "$(c_base)" ] || \
		[ -z "$(c_list)" ]; \
	then \
		$(call $(NOTHING)-$(NOTHING),$(@),c_type=\"$(c_type)\" c_base=\"$(c_base)\" c_list=\"$(c_list)\"$(_D) $(_E)c_list_var=\"$(call c_list_var_source)\"); \
		exit 1; \
	fi

########################################
#### {{{4 $(HEADERS)-$(COMPOSER_PANDOC)-$(PRINTER)
########################################

override $(HEADERS)-$(COMPOSER_PANDOC)-$(PRINTER) = \
	{ \
		$(ECHO) "$(call COMPOSER_TIMESTAMP) "; \
		$(call $(HEADERS)-$(COMPOSER_PANDOC)-options); \
		$(ECHO) "$(if $(c_list_file), #$(MARKER) $(c_list_file))"; \
		$(ECHO) "\n"; \
	}

########################################
#### {{{4 $(HEADERS)-$(COMPOSER_PANDOC)-options
########################################

override $(HEADERS)-$(COMPOSER_PANDOC)-options = \
	$(if $(1),\
		$(ECHO) "$(PANDOC) $(subst --,\\\\\n$(CODEBLOCK)--,$(subst ",\",$(subst \,\\\\,$(call PANDOC_OPTIONS)))) \\\\\n$(CODEBLOCK)$(subst $(NULL) , \\\\\n$(CODEBLOCK),$(call c_list_var))" ,\
		$(ECHO) "$(PANDOC) $(subst ",\",$(subst \,\\\\,$(call PANDOC_OPTIONS))) $(call c_list_var)" \
	)

########################################
### {{{3 $(HEADERS)-%
########################################

override $(HEADERS)-line	= $(if $(1),$(if $(2),$(TABLE_M2_HEADER_L),$(LINERULE)),$(HEADER_L))
override $(HEADERS)-table	= $(if $(1),$(TABLE_M2),$(TABLE_C2))

override $(HEADERS)-linerule = \
	$(if $(or $(1),$(filter	$(MAKEJOBS),$(MAKEJOBS_SINGLE))),$(LINERULE);)

override $(HEADERS)-action = \
	$(call $(HEADERS)-linerule,$(5)) \
	$(PRINT) "$(_H)$(MARKER) $(if $(4),$(4),$(@))$(_D) $(_S)$(DIVIDE)$(_D) $(_M)$(call COMPOSER_CONV,$(EXPAND),$(1),1,1)$(if $(2),$(_D) ($(_E)$(2)$(_D)$(if $(3), $(MARKER) $(if $(filter $(NOTHING)%,$(3)),$(_F),$(_E))$(3)$(_D))))"

override $(HEADERS)-note	= $(TABLE_M2) "$(_M)$(MARKER) Processing"	"$(_E)$(call COMPOSER_CONV,$(EXPAND),$(1),1,1)$(_D) $(_S)$(DIVIDE)$(_D) $(if $(4),$(_D)($(_H)$(4)$(_D)) )[$(if $(filter $(NOTHING)%,$(3)),$(_F),$(_C))$(if $(3),$(3),$(@))$(_D)]$(if $(2), $(_C)$(call COMPOSER_CONV,$(EXPAND),$(2),1,1,1))"
override $(HEADERS)-dir		= $(TABLE_M2) "$(_C)$(MARKER) Directory"	"$(_E)$(call COMPOSER_CONV,$(EXPAND),$(1),1,1)$(if $(2),$(_D) $(_S)$(DIVIDE)$(_D) $(if $(3),$(_D)($(_H)$(3)$(_D)) )$(_M)$(call COMPOSER_CONV,$(EXPAND),$(2),1,1,1))"
override $(HEADERS)-file	= $(TABLE_M2) "$(_H)$(MARKER) Creating"		"$(_N)$(call COMPOSER_CONV,$(EXPAND),$(1),1,1)$(if $(2),$(_D) $(_S)$(DIVIDE)$(_D) $(if $(3),$(_D)($(_H)$(3)$(_D)) )$(_M)$(call COMPOSER_CONV,$(EXPAND),$(2),1,1,1))"
override $(HEADERS)-skip	= $(TABLE_M2) "$(_H)$(MARKER) Skipping"		"$(_N)$(call COMPOSER_CONV,$(EXPAND),$(1),1,1)$(if $(2),$(_D) $(_S)$(DIVIDE)$(_D) $(if $(3),$(_D)($(_H)$(3)$(_D)) )$(_C)$(call COMPOSER_CONV,$(EXPAND),$(2),1,1,1))"
override $(HEADERS)-rm		= $(TABLE_M2) "$(_N)$(MARKER) Removing"		"$(_N)$(call COMPOSER_CONV,$(EXPAND),$(1),1,1)$(if $(2),$(_D) $(_S)$(DIVIDE)$(_D) $(if $(3),$(_D)($(_H)$(3)$(_D)) )$(_M)$(call COMPOSER_CONV,$(EXPAND),$(2),1,1,1))"

################################################################################
# }}}1
################################################################################
# {{{1 Global Targets
################################################################################

########################################
## {{{2 .DEFAULT
########################################

.DEFAULT_GOAL := $(DOITALL)
ifneq ($(COMPOSER_RELEASE),)
.DEFAULT_GOAL := $(HELPOUT)
ifeq ($(MAKECMDGOALS),)
.NOTPARALLEL:
endif
endif

.DEFAULT:
#>	@$(call $(HEADERS))
	@{ $(call $(HEADERS)); } >&2
	@{ \
		$(LINERULE); \
		$(PRINT) "$(_H)$(MARKER) ERROR"; \
		$(ENDOLINE); \
		$(PRINT) "  * $(_N)Target '$(_C)$(@)$(_N)' is not defined"; \
		$(ENDOLINE); \
		$(PRINT) "$(_H)$(MARKER) DETAILS"; \
		$(ENDOLINE); \
		$(PRINT) "  * This may be the result of a missing input file"; \
		$(PRINT) "  * New targets can be defined in '$(_M)$(COMPOSER_SETTINGS)$(_D)'"; \
		$(PRINT) "  * Use '$(_C)$(TARGETS)$(_D)' to get a list of available targets"; \
		$(PRINT) "  * See '$(_C)$(HELPOUT)$(_D)' or '$(_C)$(HELPOUT)-$(DOITALL)$(_D)' for more information"; \
		$(LINERULE); \
	} >&2
	@exit 1

########################################
## {{{2 $(MAKE_DB)
########################################

.PHONY: $(MAKE_DB)
$(MAKE_DB):
	@$(call $(.)$(MAKE_DB))

override $(.)$(MAKE_DB) = { \
	$(MAKE) $(call COMPOSER_OPTIONS_EXPORT) \
		--question \
		--print-data-base \
		--no-builtin-rules \
		--no-builtin-variables \
		|| $(TRUE); \
}

########################################
## {{{2 $(LISTING)
########################################

.PHONY: $(LISTING)
$(LISTING):
	@$(call $(.)$(LISTING),1)

override $(.)$(LISTING) = { \
	$(call $(.)$(MAKE_DB)) \
		| $(SED) -n "/^[\#][ ]Files$$/,/^[\#][ ]Finished[ ]Make[ ]data[ ]base/p" \
		| $(SED) -n "/^$(COMPOSER_REGEX)[:]+/p" \
		$(if $(1),,| $(SED) "/^$(COMPOSER_REGEX_PREFIX)/d") \
		| $(SORT); \
}

########################################
## {{{2 $(NOTHING)
########################################

########################################
### {{{3 $(NOTHING)
########################################

.PHONY: $(NOTHING)
$(NOTHING): $(.)set_title-$(NOTHING)
$(NOTHING): $(NOTHING)-$(NOTHING)
$(NOTHING):
	@$(ECHO) ""

########################################
### {{{3 $(NOTHING)-$(@)
########################################

#> validate: grep -E "[$][(]NOTHING[)][-]" Makefile | grep -E -v -e "[$][(]NOTHING[)][-][$][(]NOTHING[)]" -e "[$][(]wildcard[ ][$][(]firstword" -e "^#" -e "^[$]"

.PHONY: $(NOTHING)-%
$(NOTHING)-%:
	@$(call $(NOTHING)-$(NOTHING),,$(strip \
			$(subst $(_), ,$(word 1,$(subst $(TOKEN), ,$(*)))) \
	),$(strip	$(subst $(_), ,$(word 2,$(subst $(TOKEN), ,$(*)))) \
	))

########################################
### {{{3 $(NOTHING)-%
########################################

override $(NOTHING)-$(NOTHING) = \
	$(call $(HEADERS)-note,$(if $(1),$(1),$(CURDIR)),$(2),$(NOTHING),$(3))

################################################################################
# {{{1 Release Targets
################################################################################

########################################
## {{{2 $(DISTRIB)
########################################

.PHONY: $(DISTRIB)
$(DISTRIB): $(.)set_title-$(DISTRIB)
$(DISTRIB):
	@$(call $(HEADERS))
	@$(ECHO) "$(_E)"
ifneq ($(COMPOSER),$(CURDIR)/$(MAKEFILE))
	@$(CP) $(COMPOSER) $(CURDIR)/$(MAKEFILE)
endif
	@$(CHMOD) $(CURDIR)/$(MAKEFILE)
	@$(ECHO) "$(_D)"
ifneq ($(COMPOSER_DOITALL_$(DISTRIB)),)
ifneq ($(COMPOSER_DOITALL_$(DISTRIB)),$(TESTING))
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) --directory $(CURDIR) $(UPGRADE)-$(DOITALL)
endif
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) --directory $(CURDIR) $(CREATOR)-$(DOITALL)
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) --directory $(CURDIR) $(PUBLISH)-$(EXAMPLE)
ifneq ($(COMPOSER_RELEASE),)
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) --directory $(CURDIR) $(PUBLISH)-$(EXAMPLE)-$(TESTING)
ifeq ($(COMPOSER_DOITALL_$(DISTRIB)),$(TESTING))
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) --directory $(CURDIR) $(DEBUGIT)-$(TOAFILE)
endif
endif
else
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) --directory $(CURDIR) $(CREATOR)
endif

########################################
## {{{2 $(UPGRADE)
########################################

override $(UPGRADE)-commands := \
	src \
	bin \
	bld \

########################################
### {{{3 $(UPGRADE)
########################################

#> update: $(NOTHING)-%

.PHONY: $(UPGRADE)
$(UPGRADE): $(.)set_title-$(UPGRADE)
$(UPGRADE):
	@$(call $(HEADERS))
ifeq ($(and \
	$(wildcard $(firstword $(GIT))) ,\
	$(wildcard $(firstword $(RSYNC))) ,\
	$(wildcard $(firstword $(WGET))) ,\
	$(wildcard $(firstword $(TAR))) ,\
	$(wildcard $(firstword $(GZIP_BIN))) ,\
	$(wildcard $(firstword $(7Z))) ,\
	$(wildcard $(firstword $(NPM))) ,\
	$(wildcard $(firstword $(CURL))) \
),)
	@$(if $(wildcard $(firstword $(GIT))),,$(call $(NOTHING)-$(NOTHING),,git))
	@$(if $(wildcard $(firstword $(RSYNC))),,$(call $(NOTHING)-$(NOTHING),,rsync))
	@$(if $(wildcard $(firstword $(WGET))),,$(call $(NOTHING)-$(NOTHING),,wget))
	@$(if $(wildcard $(firstword $(TAR))),,$(call $(NOTHING)-$(NOTHING),,tar))
	@$(if $(wildcard $(firstword $(GZIP_BIN))),,$(call $(NOTHING)-$(NOTHING),,gzip))
	@$(if $(wildcard $(firstword $(7Z))),,$(call $(NOTHING)-$(NOTHING),,7z))
	@$(if $(wildcard $(firstword $(NPM))),,$(call $(NOTHING)-$(NOTHING),,npm))
	@$(if $(wildcard $(firstword $(CURL))),,$(call $(NOTHING)-$(NOTHING),,curl))
else
ifneq ($(COMPOSER_DOITALL_$(UPGRADE)),$(PRINTER))
	@$(MAKE) --makefile $(COMPOSER) \
		$(UPGRADE)-src \
		$(UPGRADE)-bin \
		$(if $(COMPOSER_DOITALL_$(UPGRADE)),\
			$(UPGRADE)-bld \
		)
endif
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(eval override $(UPGRADE)_$(FILE)_CMT := $(shell		$(call GIT_RUN_REPO_TAGS,$($(FILE)_DIR),1))) \
		$(call $(HEADERS)-action,$($(FILE)_DIR),$($(FILE)_CMT),$(filter-out $($(FILE)_CMT),$($(UPGRADE)_$(FILE)_CMT)),$($(FILE)_NAME),1); \
		$(if $(filter-out $($(FILE)_CMT),$($(UPGRADE)_$(FILE)_CMT)),\
			$(PRINT) "$(_F)$($(FILE)_CMT)$(_D) $(_H)$(MARKER)$(_D) $(_F)$($(UPGRADE)_$(FILE)_CMT)"; \
			$(foreach CMT,$($(FILE)_CMT) $($(UPGRADE)_$(FILE)_CMT),	$(call GIT_RUN_REPO,$($(FILE)_DIR),log $(CMT) -n1,1);) \
			$(ECHO) "$(_C)";					$(call GIT_RUN_REPO_TAGS,$($(FILE)_DIR),10); \
			$(ECHO) "$(_D)"; \
		) \
		$(call GIT_RUN_REPO,$($(FILE)_DIR),diff,1); \
		$(call NEWLINE) \
	)
	@$(LINERULE)
	@cd $(COMPOSER_DIR) && $(LS) --directory $$( \
		$(FIND) $(COMPOSER_DIR) -name "node_modules" \
		| $(SED) "s|^$(COMPOSER_DIR)[/]||g" \
	)
endif

########################################
### {{{3 $(UPGRADE)-$(NOTHING)
########################################

override define $(UPGRADE)-$(NOTHING) =
.PHONY: $(UPGRADE)-$(1)-$(2)
$(UPGRADE)-$(1)-$(2): $(NOTHING)-$(1)-$(2)
$(UPGRADE)-$(1)-$(2):
	@$$(ECHO) ""
endef

########################################
### {{{3 $(UPGRADE)-$(TARGETS)
########################################

override define $(UPGRADE)-$(TARGETS) =
.PHONY: $(UPGRADE)-$(1)
$(UPGRADE)-$(1): \
	$(foreach FILE,$(REPOSITORIES_LIST),\
		$(UPGRADE)-$(notdir $($(FILE)_DIR))-$(1) \
	)
$(UPGRADE)-$(1):
	@$$(ECHO) ""
endef

$(foreach FILE,$($(UPGRADE)-commands),\
	$(eval $(call $(UPGRADE)-$(TARGETS),$(FILE))) \
)

########################################
### {{{3 $(UPGRADE)-$(DOITALL)
########################################

override define $(UPGRADE)-$(DOITALL) =
.PHONY: $(UPGRADE)-$(notdir $($(1)_DIR))
$(UPGRADE)-$(notdir $($(1)_DIR)): \
	$(foreach FILE,$($(UPGRADE)-commands),\
		$(UPGRADE)-$(notdir $($(1)_DIR))-$(FILE) \
	)
$(UPGRADE)-$(notdir $($(1)_DIR)):
	@$$(ECHO) ""
endef

$(foreach FILE,$(REPOSITORIES_LIST),\
	$(eval $(call $(UPGRADE)-$(DOITALL),$(FILE))) \
)

########################################
### {{{3 $(UPGRADE)-src
########################################

override define $(UPGRADE)-src =
.PHONY: $(UPGRADE)-$(notdir $($(1)_DIR))-src
$(UPGRADE)-$(notdir $($(1)_DIR))-src:
	@$$(call GIT_REPO,$$(call COMPOSER_CONV,$$(CURDIR)/,$$($(1)_DIR)),$$($(1)_SRC),$$($(1)_CMT))
endef

$(foreach FILE,$(REPOSITORIES_LIST),\
	$(if $($(FILE)_CMT),\
		$(eval $(call $(UPGRADE)-src,$(FILE))) ,\
		$(eval $(call $(UPGRADE)-$(NOTHING),$(notdir $($(FILE)_DIR)),src)) \
	) \
)

########################################
### {{{3 $(UPGRADE)-bin
########################################

override define $(UPGRADE)-bin =
.PHONY: $(UPGRADE)-$(notdir $($(1)_DIR))-bin
$(UPGRADE)-$(notdir $($(1)_DIR))-bin: \
	$(foreach FILE,$(OS_VAR_LIST),\
		$(UPGRADE)-$(notdir $($(1)_DIR))-bin-$(OS_VAR_$(FILE)) \
	)
$(UPGRADE)-$(notdir $($(1)_DIR))-bin:
	@$$(ECHO) ""
endef

override define $(UPGRADE)-bin-os =
.PHONY: $(UPGRADE)-$(notdir $($(1)_DIR))-bin-$(OS_VAR_$(2))
#>$(UPGRADE)-$(notdir $($(1)_DIR))-bin-$(OS_VAR_$(2)): $(UPGRADE)-$(notdir $($(1)_DIR))-src
$(UPGRADE)-$(notdir $($(1)_DIR))-bin-$(OS_VAR_$(2)):
	@$$(call WGET_PACKAGE,$$(call COMPOSER_CONV,$$(CURDIR)/,$$($(1)_DIR)),$$($(1)_URL),$$($(1)_$(2)_SRC),$$($(1)_$(2)_DST),$$($(1)_$(2)_BIN),$$($(1)_$(2)_ZIP))
endef

$(foreach FILE,$(REPOSITORIES_LIST),\
	$(eval $(call $(UPGRADE)-bin,$(FILE))) \
	$(foreach VAR,$(OS_VAR_LIST),\
		$(if $($(FILE)_$(VAR)_BIN),\
			$(eval $(call $(UPGRADE)-bin-os,$(FILE),$(VAR))) ,\
			$(eval $(call $(UPGRADE)-$(NOTHING),$(notdir $($(FILE)_DIR)),bin-$(OS_VAR_$(VAR)))) \
		) \
	) \
)

########################################
### {{{3 $(UPGRADE)-bld
########################################

########################################
#### {{{4 $(UPGRADE)-bld
########################################

override define $(UPGRADE)-bld =
.PHONY: $(UPGRADE)-$(notdir $($(1)_DIR))-bld
$(UPGRADE)-$(notdir $($(1)_DIR))-bld: $(UPGRADE)-$(notdir $($(1)_DIR))-src
$(UPGRADE)-$(notdir $($(1)_DIR))-bld: $(UPGRADE)-$(notdir $($(1)_DIR))-bld-fetch
$(UPGRADE)-$(notdir $($(1)_DIR))-bld: $(UPGRADE)-$(notdir $($(1)_DIR))-bld-build
$(UPGRADE)-$(notdir $($(1)_DIR))-bld:
	@$$(ECHO) ""

$(UPGRADE)-$(notdir $($(1)_DIR))-bld-fetch \
$(UPGRADE)-$(notdir $($(1)_DIR))-bld-build \
: | \
	$(UPGRADE)-$(notdir $($(1)_DIR))-src

$(UPGRADE)-$(notdir $($(1)_DIR))-bld-build \
: | \
	$(UPGRADE)-$(notdir $($(1)_DIR))-bld-fetch
endef

override $(UPGRADE)-bld-list :=

########################################
#### {{{4 $(UPGRADE)-bld-$(BOOTSTRAP_DIR)
########################################

#> update: BOOTSTRAP_MODULES

override $(UPGRADE)-bld-list += BOOTSTRAP

.PHONY: $(UPGRADE)-$(notdir $(BOOTSTRAP_DIR))-bld-fetch
$(UPGRADE)-$(notdir $(BOOTSTRAP_DIR))-bld-fetch:
	@$(call BOOTSTRAP_MODULES) | while read -r FILE; do \
		$(call NPM_SETUP,$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_DIR))/$${FILE}); \
	done
	@$(call NPM_INSTALL,$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_DIR)))

.PHONY: $(UPGRADE)-$(notdir $(BOOTSTRAP_DIR))-bld-build
$(UPGRADE)-$(notdir $(BOOTSTRAP_DIR))-bld-build:
	@$(call NPM_RUN,$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_DIR)),run-script docs-build)
	@$(call BOOTSTRAP_MODULES) | while read -r FILE; do \
		$(call NPM_SETUP,$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_DIR))/$${FILE}); \
	done

########################################
#### {{{4 $(UPGRADE)-bld-$(BOOTLINT_DIR)
########################################

override $(UPGRADE)-bld-list += BOOTLINT

.PHONY: $(UPGRADE)-$(notdir $(BOOTLINT_DIR))-bld-fetch
$(UPGRADE)-$(notdir $(BOOTLINT_DIR))-bld-fetch:
	@$(call NPM_INSTALL,$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTLINT_DIR)))

.PHONY: $(UPGRADE)-$(notdir $(BOOTLINT_DIR))-bld-build
$(UPGRADE)-$(notdir $(BOOTLINT_DIR))-bld-build:
	@$(call $(HEADERS)-action,$(BOOTLINT_DIR),build)
	@$(LN)										$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTLINT_DIR))/src/cli-main.js \
											$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTLINT_DIR))/bootlint

########################################
#### {{{4 $(UPGRADE)-bld-$(WATERCSS_DIR)
########################################

override $(UPGRADE)-bld-list += WATERCSS

.PHONY: $(UPGRADE)-$(notdir $(WATERCSS_DIR))-bld-fetch
$(UPGRADE)-$(notdir $(WATERCSS_DIR))-bld-fetch:
	@$(call NPM_INSTALL,$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR)))
	@$(call NPM_INSTALL,$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR)),yarn)

.PHONY: $(UPGRADE)-$(notdir $(WATERCSS_DIR))-bld-build
$(UPGRADE)-$(notdir $(WATERCSS_DIR))-bld-build:
	@$(call $(HEADERS)-action,$(WATERCSS_DIR),build)
	@$(SED) -i \
		-e "/^dist[/]$$/d" \
		-e "/^out[/]$$/d" \
											$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/.gitignore
	@$(call HEREDOC_CUSTOM_HTML_CSS_WATER_CSS_HACK)					$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/src/parts/*.css
	@$(foreach FILE,light dark,\
		$(call DO_HEREDOC,HEREDOC_CUSTOM_HTML_CSS_WATER_SRC_SOLAR,,$(FILE))	>$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/src/builds/solarized-$(FILE).css; \
		$(call DO_HEREDOC,HEREDOC_CUSTOM_HTML_CSS_WATER_VAR_SOLAR,,$(FILE))	>$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/src/variables-solarized-$(FILE).css; \
		$(call NEWLINE) \
	)
	@$(CP)										$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/src/builds/water.css \
											$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/src/builds/water-all.css
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_HTML_CSS_WATER_VAR_OVERLAY)			>>$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/src/builds/water-all.css
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_HTML_CSS_WATER_SRC_SOLAR,,light)		>$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/src/builds/solarized-all.css
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_HTML_CSS_WATER_SRC_SOLAR,,dark:1)		>>$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR))/src/builds/solarized-all.css
	@$(call NPM_RUN,$(call COMPOSER_CONV,$(CURDIR)/,$(WATERCSS_DIR)),,yarn build)

########################################
#### {{{4 $(UPGRADE)-bld-$(MDVIEWER_DIR)
########################################

#> update: MDVIEWER_MODULES

override $(UPGRADE)-bld-list += MDVIEWER

.PHONY: $(UPGRADE)-$(notdir $(MDVIEWER_DIR))-bld-fetch
$(UPGRADE)-$(notdir $(MDVIEWER_DIR))-bld-fetch:
#>	@$(call NPM_INSTALL,$(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR)))
	@$(call MDVIEWER_MODULES) | while read -r FILE; do \
		$(call NPM_SETUP,$(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR))/build/$${FILE}); \
	done
	@$(call MDVIEWER_MODULES_BLD) | while read -r FILE; do \
		$(call NPM_INSTALL,$(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR))/build/$${FILE}); \
	done

.PHONY: $(UPGRADE)-$(notdir $(MDVIEWER_DIR))-bld-build
$(UPGRADE)-$(notdir $(MDVIEWER_DIR))-bld-build:
	@$(call $(HEADERS)-action,$(MDVIEWER_DIR),build)
	@$(MKDIR)	$(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR))/vendor
	@$(LN)		$(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR))/$(MDVIEWER_MANIFEST) \
			$(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR))/manifest.json
	@$(MAKE) --makefile $(COMPOSER) $(UPGRADE)-$(notdir $(MDVIEWER_DIR))-bld-build-modules

.PHONY: $(UPGRADE)-$(notdir $(MDVIEWER_DIR))-bld-build-modules
$(UPGRADE)-$(notdir $(MDVIEWER_DIR))-bld-build-modules:
	@$(call MDVIEWER_MODULES_BLD) | while read -r FILE; do \
		$(call NPM_BUILD,$(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR))/build/$${FILE}); \
	done
	@$(call MDVIEWER_MODULES) | while read -r FILE; do \
		$(call NPM_SETUP,$(call COMPOSER_CONV,$(CURDIR)/,$(MDVIEWER_DIR))/build/$${FILE}); \
	done

########################################
#### {{{4 $(UPGRADE)-bld-$(FIREBASE_DIR)
########################################

override $(UPGRADE)-bld-list += FIREBASE

.PHONY: $(UPGRADE)-$(notdir $(FIREBASE_DIR))-bld-fetch
$(UPGRADE)-$(notdir $(FIREBASE_DIR))-bld-fetch:
#>	@$(call NPM_INSTALL,$(call COMPOSER_CONV,$(CURDIR)/,$(FIREBASE_DIR)))
	@$(call NPM_INSTALL,$(call COMPOSER_CONV,$(CURDIR)/,$(FIREBASE_DIR)),$(notdir $(FIREBASE_DIR))@$(FIREBASE_VER))

.PHONY: $(UPGRADE)-$(notdir $(FIREBASE_DIR))-bld-build
$(UPGRADE)-$(notdir $(FIREBASE_DIR))-bld-build: $(NOTHING)-$(notdir $(FIREBASE_DIR))-bld-build
$(UPGRADE)-$(notdir $(FIREBASE_DIR))-bld-build:
	@$(ECHO) ""

########################################
#### {{{4 $(UPGRADE)-bld-$(NOTHING)
########################################

$(foreach FILE,$(REPOSITORIES_LIST),\
	$(eval $(call $(UPGRADE)-bld,$(FILE))) \
	$(if $(filter $(FILE),$($(UPGRADE)-bld-list)),,\
		$(eval $(call $(UPGRADE)-$(NOTHING),$(notdir $($(FILE)_DIR)),bld-fetch)) \
		$(eval $(call $(UPGRADE)-$(NOTHING),$(notdir $($(FILE)_DIR)),bld-build)) \
	) \
)

########################################
## {{{2 $(CREATOR)
########################################

########################################
### {{{3 $(CREATOR)
########################################

#> update: TYPE_TARGETS

.PHONY: $(CREATOR)
$(CREATOR): $(.)set_title-$(CREATOR)
$(CREATOR):
	@$(call $(HEADERS))
ifneq ($(COMPOSER_RELEASE),)
#> update: $(HEADERS)-note.*$(_H)
	@$(call $(HEADERS)-note,$(CURDIR),$(_H)$(COMPOSER_BASENAME))
endif
	@$(ECHO) "$(_S)"
	@$(MKDIR) \
		$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART)) \
		$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_IMAGES)) \
		$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT)) \
		$(call COMPOSER_CONV,$(CURDIR)/,$(abspath $(dir $(BOOTSTRAP_DEF_JS)))) \
		$(call COMPOSER_CONV,$(CURDIR)/,$(abspath $(dir $(COMPOSER_CUSTOM)))) \
		$(call COMPOSER_CONV,$(CURDIR)/,$(abspath $(dir $(call CUSTOM_PUBLISH_CSS_OVERLAY,$(CREATOR))))) \
		$(call COMPOSER_CONV,$(CURDIR)/,$(abspath $(dir $(call CSS_THEME,$(CREATOR))))) \
		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(CREATOR)) \
		$($(CREATOR)-$(TARGETS))

override $(CREATOR)-$(TARGETS) :=

########################################
### {{{3 $(CREATOR)$(_)$(CONFIGS)
########################################

ifneq ($(COMPOSER_RELEASE),)
ifneq ($(COMPOSER_DOITALL_$(CREATOR)),)
override $(CREATOR)-$(TARGETS) += $(CREATOR)$(_)$(CONFIGS)
endif
endif

.PHONY: $(CREATOR)$(_)$(CONFIGS)
$(CREATOR)$(_)$(CONFIGS):
	@$(call $(HEADERS)-file,$(CURDIR),$(CONFIGS))
	@$(call DO_HEREDOC,HEREDOC_GITATTRIBUTES)	| $(SED) "s|[[:space:]]+$$||g" >$(CURDIR)/.gitattributes
	@$(call DO_HEREDOC,HEREDOC_GITCONFIG)		| $(SED) "s|[[:space:]]+$$||g" >$(CURDIR)/.gitconfig
	@$(call DO_HEREDOC,HEREDOC_GITIGNORE)		| $(SED) "s|[[:space:]]+$$||g" >$(CURDIR)/.gitignore
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK,1)	| $(SED) "s|[[:space:]]+$$||g" >$(CURDIR)/$(COMPOSER_SETTINGS)
	@$(ECHO) "$(_E)"
	@$(RM)						$(CURDIR)/$(COMPOSER_YML) \
							$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

########################################
### {{{3 $(CREATOR)$(_)$(OUT_README)
########################################

#>ifneq ($(COMPOSER_RELEASE),)
#>ifneq ($(COMPOSER_DOITALL_$(CREATOR)),)
override $(CREATOR)-$(TARGETS) += $(CREATOR)$(_)$(OUT_README)
#>endif
#>endif

.PHONY: $(CREATOR)$(_)$(OUT_README)
$(CREATOR)$(_)$(OUT_README):
	@$(call $(HEADERS)-file,$(CURDIR),$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT))
	@$(call ENV_MAKE) --directory $(COMPOSER_DIR) $(HELPOUT)-$(HELPOUT) \
		| $(SED) \
			-e "/^[#][>]/d" \
			-e "s|[[:space:]]+$$||g" \
		>$(CURDIR)/$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)

########################################
### {{{3 $(CREATOR)$(_)$(OUT_README).$(PUBLISH)
########################################

ifneq ($(COMPOSER_RELEASE),)
ifneq ($(COMPOSER_DOITALL_$(CREATOR)),)
override $(CREATOR)-$(TARGETS) += $(CREATOR)$(_)$(OUT_README).$(PUBLISH)
endif
endif

.PHONY: $(CREATOR)$(_)$(OUT_README).$(PUBLISH)
$(CREATOR)$(_)$(OUT_README).$(PUBLISH):
	@$(call $(HEADERS)-file,$(CURDIR),$(OUT_README).$(PUBLISH)$(COMPOSER_FILEEXT_DEFAULT))
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_README) \
		| $(SED) "s|[[:space:]]+$$||g" \
		>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART))/$(OUT_README).$(PUBLISH).yml
	@$(ECHO) "$(_E)"
	@$(LN)	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART))/$(OUT_README).$(PUBLISH).yml \
		$(CURDIR)/$(OUT_README).$(PUBLISH).$(EXTN_HTML).yml \
		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
	@$(call ENV_MAKE) --directory $(COMPOSER_DIR) $(HELPOUT)-$(PUBLISH) \
		| $(SED) \
			-e "/^[#][>]/d" \
			-e "s|[[:space:]]+$$||g" \
		>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART))/$(OUT_README).$(PUBLISH)$(COMPOSER_FILEEXT_DEFAULT)

########################################
### {{{3 $(CREATOR)$(_)$(OUT_README).$(TYPE_PRES)
########################################

ifneq ($(COMPOSER_RELEASE),)
ifneq ($(COMPOSER_DOITALL_$(CREATOR)),)
override $(CREATOR)-$(TARGETS) += $(CREATOR)$(_)$(OUT_README).$(TYPE_PRES)
endif
endif

.PHONY: $(CREATOR)$(_)$(OUT_README).$(TYPE_PRES)
$(CREATOR)$(_)$(OUT_README).$(TYPE_PRES):
	@$(call $(HEADERS)-file,$(CURDIR),$(OUT_README).$(TYPE_PRES)$(COMPOSER_FILEEXT_DEFAULT))
	@$(call ENV_MAKE) --directory $(COMPOSER_DIR) $(HELPOUT)-$(TYPE_PRES) \
		| $(SED) \
			-e "/^[#][>]/d" \
			-e "s|[[:space:]]+$$||g" \
		>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART))/$(OUT_README).$(TYPE_PRES)$(COMPOSER_FILEEXT_DEFAULT)

########################################
### {{{3 $(CREATOR)$(_)$(OUT_LICENSE)
########################################

#>ifneq ($(COMPOSER_RELEASE),)
#>ifneq ($(COMPOSER_DOITALL_$(CREATOR)),)
override $(CREATOR)-$(TARGETS) += $(CREATOR)$(_)$(OUT_LICENSE)
#>endif
#>endif

.PHONY: $(CREATOR)$(_)$(OUT_LICENSE)
$(CREATOR)$(_)$(OUT_LICENSE):
	@$(call $(HEADERS)-file,$(CURDIR),$(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT))
ifneq ($(COMPOSER_RELEASE),)
ifneq ($(COMPOSER_DOITALL_$(CREATOR)),)
	@$(ECHO) "$(_E)"
	@$(LN)	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART))/$(OUT_README).$(PUBLISH).yml \
		$(CURDIR)/$(OUT_LICENSE).$(EXTN_HTML).yml \
		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
endif
endif
	@$(call DO_HEREDOC,HEREDOC_LICENSE) \
		| $(SED) \
			-e "/^[#][>]/d" \
			-e "s|[[:space:]]+$$||g" \
		>$(CURDIR)/$(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT)

########################################
### {{{3 $(CREATOR)$(_)$(COMPOSER_ART)
########################################

#>ifneq ($(COMPOSER_RELEASE),)
#>ifneq ($(COMPOSER_DOITALL_$(CREATOR)),)
override $(CREATOR)-$(TARGETS) += $(CREATOR)$(_)$(notdir $(COMPOSER_ART))
#>endif
#>endif

.PHONY: $(CREATOR)$(_)$(notdir $(COMPOSER_ART))
$(CREATOR)$(_)$(notdir $(COMPOSER_ART)):
	@$(call $(HEADERS)-file,$(CURDIR),$(call COMPOSER_CONV,,$(COMPOSER_ART)))
	@$(call DO_HEREDOC,HEREDOC_GITIGNORE)				| $(SED) "s|[[:space:]]+$$||g" >$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART))/.gitignore
#> update: $(HOME)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_HOME,1)			>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART))/$(COMPOSER_SETTINGS)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML,1)			>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ART))/$(COMPOSER_YML)
	@$(ECHO) "$(_E)"
	@$(ECHO) ""							>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_LOGO))
	@$(ECHO) ""							>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_ICON))
#> DIST_LOGO > DIST_ICON > DIST_SHOT
	@$(foreach DIST_SHOT,$(DIST_SHOT_VER),\
		$(ECHO) "$(DIST_SHOT_$(DIST_SHOT))"	| $(BASE64)	>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_IMAGES))/screenshot-$(DIST_SHOT).png; \
		$(call NEWLINE))
	@$(foreach DIST_LOGO,$(DIST_LOGO_VER),\
		$(ECHO) "$(DIST_LOGO_$(DIST_LOGO))"	| $(BASE64)	>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_IMAGES))/logo-$(DIST_LOGO).png; \
		$(call NEWLINE))
#>		$(ECHO) "$(DIST_ICON_$(DIST_ICON))"	| $(BASE64)	>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_IMAGES))/icon-$(DIST_ICON).png;
	@$(foreach DIST_ICON,$(DIST_ICON_VER),\
		$(LN)							$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_IMAGES))/logo-$(DIST_ICON).png \
									$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_IMAGES))/icon-$(DIST_ICON).png \
									$($(DEBUGIT)-output); \
		$(call NEWLINE))
	@$(foreach CSS_ICON,$(call CSS_ICONS),\
		$(eval override NAME := $(word 1,$(subst ;, ,$(CSS_ICON)))) \
		$(eval override TYPE := $(word 2,$(subst ;, ,$(CSS_ICON)))) \
		$(eval override FILE := $(word 3,$(subst ;, ,$(CSS_ICON)))) \
		$(call NEWLINE) \
		if [ -f "$(FILE)" ]; then \
			$(LN) $(FILE)					$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_IMAGES))/icon.$(NAME).$(TYPE) $($(DEBUGIT)-output); \
		else \
			$(ECHO) "$(FILE)"		| $(BASE64)	>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_IMAGES))/icon.$(NAME).$(TYPE); \
		fi; \
		$(call NEWLINE) \
	)
#> update: HEREDOC_CUSTOM_PUBLISH
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_SH)			| $(SED) -e "s|[[:space:]]+$$||g" -e "/$(TOKEN)$$/d" >$(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_PUBLISH_SH))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS)			>$(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_PUBLISH_CSS))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_OVERLAY,,light)	>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,light))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_OVERLAY,,dark)	>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,dark))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_THEME)		>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,custom))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_THEME)		| $(SED) "s|^(.*--$(COMPOSER_TINYNAME)-[^:]+[:][[:space:]]+).*(var[(]--solarized.+)$$|\1\2|g" \
									>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,custom-solar))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_TESTING)		>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,$(call /,$(TESTING))))
#> update: HEREDOC_CUSTOM_PUBLISH
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_HTML_CSS)			>$(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_HTML_CSS))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_LPDF_LATEX)			>$(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_LPDF_LATEX))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PRES_CSS)			>$(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_PRES_CSS))
	@$(LN) $(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_PUBLISH_CSS))	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_CUSTOM))-$(PUBLISH).css $($(DEBUGIT)-output)
	@$(LN) $(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_HTML_CSS))	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_CUSTOM))-$(TYPE_HTML).css $($(DEBUGIT)-output)
	@$(LN) $(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_LPDF_LATEX))	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_CUSTOM))-$(TYPE_LPDF).header $($(DEBUGIT)-output)
	@$(LN) $(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_PRES_CSS))	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_CUSTOM))-$(TYPE_PRES).css $($(DEBUGIT)-output)
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_JS_PRE)		>$(call COMPOSER_CONV,$(CURDIR)/,$(patsubst %.js,%-pre.js,$(BOOTSTRAP_ART_JS)))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_JS_POST)		>$(call COMPOSER_CONV,$(CURDIR)/,$(patsubst %.js,%-post.js,$(BOOTSTRAP_ART_JS)))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_PRE)		>$(call COMPOSER_CONV,$(CURDIR)/,$(patsubst %.css,%-pre.css,$(BOOTSTRAP_ART_CSS)))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_POST)		>$(call COMPOSER_CONV,$(CURDIR)/,$(patsubst %.css,%-post.css,$(BOOTSTRAP_ART_CSS)))
	@$(LN) $(BOOTSTRAP_DIR_JS)					$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_DEF_JS)) $($(DEBUGIT)-output)
	@$(CP) $(BOOTSTRAP_DIR_JS)					$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_ART_JS)) $($(DEBUGIT)-output)
	@$(LN) $(BOOTSTRAP_DIR_CSS)					$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_DEF_CSS)) $($(DEBUGIT)-output)
	@$(CP) $(BOOTSTRAP_DIR_CSS)					$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_ART_CSS)) $($(DEBUGIT)-output)
	@$(call HEREDOC_CUSTOM_PUBLISH_CSS_HACK)			$(call COMPOSER_CONV,$(CURDIR)/,$(BOOTSTRAP_ART_CSS))
	@$(SED) -i 's&HEREDOC_CUSTOM_PUBLISH_CSS_HACK&$(strip \
			$(patsubst $(word 1,$(SED))%,$(notdir $(word 1,$(SED)))%,$(call HEREDOC_CUSTOM_PUBLISH_CSS_HACK)) \
		) $(call COMPOSER_CONV,$(EXPAND)/,$(BOOTSTRAP_ART_CSS))&g' \
									$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,light)) \
									$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,dark))
#> update: FILE.*CSS_THEMES
	@$(foreach FILE,$(call CSS_THEMES),$(if $(filter-out $(TOKEN);%,$(FILE)),\
		$(eval override FTYPE := $(word 1,$(subst ;, ,$(FILE)))) \
		$(eval override THEME := $(word 2,$(subst ;, ,$(FILE)))) \
		$(eval override SFILE := $(word 3,$(subst ;, ,$(FILE)))) \
		$(eval override OVRLY := $(word 4,$(subst ;, ,$(FILE)))) \
		$(eval override TITLE := $(word 5,$(subst ;, ,$(FILE)))) \
		$(eval override DEFLT := $(word 6,$(subst ;, ,$(FILE)))) \
		$(eval override FEXTN := $(if $(filter $(FTYPE),$(TYPE_PRES)),$(EXTN_PRES),$(EXTN_HTML))) \
		$(if $(filter $(SPECIAL_VAL),$(THEME)),\
			$(filter-out --relative,$(LN))			$(notdir $(SFILE)) ,\
			$(LN)						$(SFILE) \
		)							$(call COMPOSER_CONV,$(CURDIR)/,$(call CSS_THEME,$(FTYPE),$(THEME))) \
									$($(DEBUGIT)-output); \
		$(call NEWLINE) \
	))
	@$(foreach TYPE,$(TYPE_TARGETS_LIST),\
		$(foreach FILE,\
			template \
			reference \
			,\
			$(PANDOC_BIN) --verbose \
				--output="$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(FILE)-default.$(TMPL_$(TYPE))" \
				$(if $(filter $(FILE),template),	--print-default-template="$(TMPL_$(TYPE))" ,\
									--print-default-data-file="$(FILE).$(TMPL_$(TYPE))" \
				) \
				|| $(TRUE); \
			if	[   -f "$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(FILE)-default.$(TMPL_$(TYPE))" ] && \
				[ ! -f "$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(FILE).$(TMPL_$(TYPE))" ]; \
			then \
				if [ "$(FILE).$(TMPL_$(TYPE))" = "template.$(TMPL_HTML)" ]; then \
					$(CP)	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(FILE)-default.$(TMPL_$(TYPE)) \
						$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(FILE).$(TMPL_$(TYPE)) \
						$($(DEBUGIT)-output); \
					$(call HEREDOC_CUSTOM_HTML_TEMPLATE_HACK) \
						$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(FILE).$(TMPL_$(TYPE)); \
				else \
					$(LN)	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(FILE)-default.$(TMPL_$(TYPE)) \
						$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(FILE).$(TMPL_$(TYPE)) \
						$($(DEBUGIT)-output); \
				fi; \
			fi; \
		) \
		$(call NEWLINE) \
	)
	@$(foreach FILE,\
		templates/styles.html \
		epub.css \
		,\
		$(PANDOC_BIN) --verbose \
			--output="$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(subst .,-default.,$(notdir $(FILE)))" \
			--print-default-data-file="$(FILE)" \
			; \
			if	[   -f "$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(subst .,-default.,$(notdir $(FILE)))" ] && \
				[ ! -f "$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(notdir $(FILE))" ]; \
			then \
				$(LN)	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(subst .,-default.,$(notdir $(FILE))) \
					$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(notdir $(FILE)) \
					$($(DEBUGIT)-output); \
			fi; \
		$(call NEWLINE) \
	)
	@$(foreach FILE,$(CUSTOM_TEMPLATES),\
		$(eval override HDOC := $(word 1,$(subst ;, ,$(FILE)))) \
		$(eval override NAME := $(word 2,$(subst ;, ,$(FILE)))) \
		$(eval override FEXT := $(word 3,$(subst ;, ,$(FILE)))) \
		$(call DO_HEREDOC,HEREDOC_CUSTOM_TEMPLATE_$(HDOC)) \
			>$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_CUSTOM))-$(NAME).$(FEXT); \
		$(LN)	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_CUSTOM))-$(NAME).$(FEXT) \
			$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(notdir $(COMPOSER_CUSTOM))-$(NAME).$(FEXT) \
			$($(DEBUGIT)-output); \
		$(LN)	$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/$(notdir $(COMPOSER_CUSTOM))-$(NAME).$(FEXT) \
			$(call COMPOSER_CONV,$(CURDIR)/,$(COMPOSER_DAT))/template.$(NAME) \
			$($(DEBUGIT)-output); \
		$(call NEWLINE) \
	)
	@$(ECHO) "$(_D)"

########################################
### {{{3 $(CREATOR)$(_)$(COMPOSER_BASENAME)
########################################

ifneq ($(COMPOSER_RELEASE),)
ifneq ($(COMPOSER_DOITALL_$(CREATOR)),)
override $(CREATOR)-$(TARGETS) += $(CREATOR)$(_)$(COMPOSER_BASENAME)
endif
endif

.PHONY: $(CREATOR)$(_)$(COMPOSER_BASENAME)
$(CREATOR)$(_)$(COMPOSER_BASENAME): $(filter-out $(CREATOR)$(_)$(COMPOSER_BASENAME),$($(CREATOR)-$(TARGETS)))
$(CREATOR)$(_)$(COMPOSER_BASENAME):
ifneq ($(COMPOSER_DEBUGIT),)
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) $(OUT_README).$(EXTN_HTML)
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) $(OUT_README).$(PUBLISH).$(EXTN_HTML)
else
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) $(CLEANER)
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) $(DOITALL)
endif
	@$(ECHO) "$(_E)"
	@$(LN)	$(CURDIR)/$(OUT_README).$(PUBLISH).$(EXTN_HTML) \
		$(CURDIR)/$(PUBLISH_INDEX).$(EXTN_HTML) \
		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

################################################################################
# {{{1 Debug Targets
################################################################################

########################################
## {{{2 $(DEBUGIT)
########################################

########################################
### {{{3 $(DEBUGIT)
########################################

#> update: $(NOTHING)-%
#> update: $(DEBUGIT): targets list

.PHONY: $(DEBUGIT)
ifneq ($(filter $(DEBUGIT)%,$(MAKECMDGOALS)),)
.NOTPARALLEL:
export override COMPOSER_DOITALL_$(CHECKIT) := $(DOITALL)
export override COMPOSER_DOITALL_$(CONFIGS) := $(DOITALL)
endif
$(DEBUGIT): $(.)set_title-$(DEBUGIT)
$(DEBUGIT): $(HEADERS)-$(DEBUGIT)
$(DEBUGIT): $(DEBUGIT)-$(HEADERS)
ifeq ($(and \
	$(wildcard $(firstword $(GIT))) ,\
	$(wildcard $(firstword $(DIFF))) ,\
	$(wildcard $(firstword $(RSYNC))) \
),)
$(if $(wildcard $(firstword $(GIT))),,		$(eval $(DEBUGIT): $(NOTHING)-git))
$(if $(wildcard $(firstword $(DIFF))),,		$(eval $(DEBUGIT): $(NOTHING)-diff))
$(if $(wildcard $(firstword $(RSYNC))),,	$(eval $(DEBUGIT): $(NOTHING)-rsync))
else
$(DEBUGIT): $(DEBUGIT)-CHECKIT
$(DEBUGIT): $(DEBUGIT)-CONFIGS
$(DEBUGIT): $(DEBUGIT)-TARGETS
$(DEBUGIT): $(DEBUGIT)-COMPOSER_DEBUGIT
ifneq ($(COMPOSER_DOITALL_$(DEBUGIT)),)
ifneq ($(COMPOSER_DOITALL_$(DEBUGIT)),$(TESTING))
$(DEBUGIT): $(DEBUGIT)-MARKER-TESTING
$(DEBUGIT): $(DEBUGIT)-TESTING
endif
endif
$(DEBUGIT): $(DEBUGIT)-MAKEFILE_LIST
$(DEBUGIT): $(DEBUGIT)-COMPOSER_INCLUDES
$(DEBUGIT): $(DEBUGIT)-COMPOSER_YML_LIST
$(DEBUGIT): $(DEBUGIT)-LISTING
$(DEBUGIT): $(DEBUGIT)-MAKE_DB
$(DEBUGIT): $(DEBUGIT)-COMPOSER_DIR
$(DEBUGIT): $(DEBUGIT)-CURDIR
ifneq ($(COMPOSER_DOITALL_$(DEBUGIT)),)
$(DEBUGIT): $(DEBUGIT)-MARKER-FOOTER
endif
ifneq ($(COMPOSER_DOITALL_$(DEBUGIT)),$(TESTING))
$(DEBUGIT): $(HELPOUT)-footer
endif
endif
$(DEBUGIT):
	@$(ECHO) ""

########################################
### {{{3 $(DEBUGIT)-$(@)
########################################

########################################
#### {{{4 $(DEBUGIT)-$(HEADERS)
########################################

.PHONY: $(DEBUGIT)-$(HEADERS)
$(DEBUGIT)-$(HEADERS):
	@{ \
		$(LINERULE); \
		$(PRINT) "$(_H)$(MARKER) DEBUGIT"; \
		$(ENDOLINE); \
		$(PRINT) "  * $(_N)This is the output of the '$(_C)$(DEBUGIT)$(_N)' target"; \
		$(ENDOLINE); \
		$(PRINT) "$(_H)$(MARKER) DETAILS"; \
		$(ENDOLINE); \
		$(PRINT) "  * It runs several targets and diagnostic commands"; \
		$(PRINT) "  * All information needed for troubleshooting is included"; \
		$(PRINT) "  * Use '$(_C)COMPOSER_DEBUGIT$(_D)' to test a list of targets $(_E)(they may be run)$(_D)"; \
		$(PRINT) "  * Use '$(_C)$(DEBUGIT)-$(TOAFILE)$(_D)' to create a text file with the results"; \
		$(LINERULE); \
	}

########################################
#### {{{4 $(DEBUGIT)-$(@)
########################################

.PHONY: $(DEBUGIT)-%
$(DEBUGIT)-%:
	@if [ "$(*)" = "$(patsubst MARKER-%,%,$(*))" ]; then \
		$(call TITLE_LN ,1,$(call VIM_FOLDING) $(MARKER)[ $(*) $(DIVIDE) $($(*)) ]$(MARKER)); \
	fi
	@if [ "$(*)" != "$(patsubst MARKER-%,%,$(*))" ]; then \
		$(ENDOLINE); \
		$(LINERULE); \
		$(ENDOLINE); \
		$(PRINT) "# $(call VIM_FOLDING,,1) $(*)"; \
	elif [ "$(*)" = "COMPOSER_DEBUGIT" ]; then \
		$(MAKE) $(MAKEFLAGS_NOFAIL) COMPOSER_DEBUGIT="$(SPECIAL_VAL)" $($(*)) 2>&1 || $(TRUE); \
	else \
		for FILE in $($(*)); do \
			if [ -d "$${FILE}" ]; then \
				$(call TITLE_LN ,2,$(call VIM_FOLDING,2) $(MARKER)[ $(*) $(DIVIDE) $${FILE} ]$(MARKER)); \
				$(LS) --recursive $${FILE}; \
			elif [ -f "$${FILE}" ]; then \
				$(call TITLE_LN ,2,$(call VIM_FOLDING,2) $(MARKER)[ $(*) $(DIVIDE) $${FILE} ]$(MARKER)); \
				$(CAT) $${FILE}; \
			else \
				$(MAKE) $(MAKEFLAGS_NOFAIL) COMPOSER_DEBUGIT= $${FILE} 2>&1 || $(TRUE); \
			fi; \
		done; \
	fi

########################################
### {{{3 $(DEBUGIT)-$(TOAFILE)
########################################

ifneq ($(filter $(DEBUGIT)-$(TOAFILE)%,$(MAKECMDGOALS)),)
.NOTPARALLEL:
export override COMPOSER_DOITALL_$(DEBUGIT) := file
export override DEBUGIT_FILE := $(CURDIR)/$(call OUTPUT_FILENAME,$(DEBUGIT))
endif
.PHONY: $(DEBUGIT)-$(TOAFILE)
$(DEBUGIT)-$(TOAFILE): $(.)set_title-$(DEBUGIT)-$(TOAFILE)
$(DEBUGIT)-$(TOAFILE): $(HEADERS)-$(DEBUGIT)
$(DEBUGIT)-$(TOAFILE): $(DEBUGIT)-$(HEADERS)
$(DEBUGIT)-$(TOAFILE):
	@$(ENDOLINE)
	@$(PRINT) "$(_H)$(MARKER) Printing to file$(_D) $(DIVIDE) $(_M)$(notdir $(DEBUGIT_FILE))"
	@$(PRINT) "$(_H)$(MARKER) This may take a few minutes..."
	@$(ENDOLINE)
	@$(ECHO) '# $(subst ','"'"',$(subst \,\\,$(subst %4s,%5s,$(subst %5s,%6s,$(VIM_OPTIONS)))))\n' >$(DEBUGIT_FILE)
	@$(MAKE) $(call COMPOSER_OPTIONS_EXPORT) \
		COMPOSER_DOCOLOR= \
		COMPOSER_DOITALL_$(call /,$(DEBUGIT))="$(COMPOSER_DOITALL_$(DEBUGIT))" \
		COMPOSER_DOITALL_$(call /,$(TESTING))="$(DEBUGIT)" \
		$(DEBUGIT) 2>&1 \
		| $(TEE) --append $(DEBUGIT_FILE) \
		| $(SED) "s|^.*$$||g" \
		| $(TR) '\n' '.'
	@$(ENDOLINE)
	@$(call $(TESTING)-$(TESTING),$(DEBUGIT_FILE))

########################################
## {{{2 $(TESTING)
########################################

########################################
### {{{3 $(TESTING)
########################################

#> update: $(NOTHING)-%
#> update: $(TESTING): targets list

.PHONY: $(TESTING)
ifneq ($(filter $(TESTING)%,$(MAKECMDGOALS)),)
.NOTPARALLEL:
export override COMPOSER_DOITALL_$(CHECKIT) := $(DOITALL)
export override COMPOSER_DOITALL_$(CONFIGS) := $(DOITALL)
endif
$(TESTING): $(.)set_title-$(TESTING)
$(TESTING): $(HEADERS)-$(TESTING)
$(TESTING): $(TESTING)-$(HEADERS)
ifeq ($(and \
	$(wildcard $(firstword $(GIT))) ,\
	$(wildcard $(firstword $(DIFF))) ,\
	$(wildcard $(firstword $(RSYNC))) \
),)
$(if $(wildcard $(firstword $(GIT))),,		$(eval $(TESTING): $(NOTHING)-git))
$(if $(wildcard $(firstword $(DIFF))),,		$(eval $(TESTING): $(NOTHING)-diff))
$(if $(wildcard $(firstword $(RSYNC))),,	$(eval $(TESTING): $(NOTHING)-rsync))
else
$(TESTING): $(TESTING)-$(HEADERS)-CHECKIT
$(TESTING): $(TESTING)-$(HEADERS)-CONFIGS
#>ifneq ($(COMPOSER_DOITALL_$(TESTING)),)
#>ifneq ($(COMPOSER_DOITALL_$(TESTING)),$(DEBUGIT))
#>$(TESTING): $(DEBUGIT)-MARKER-DEBUGIT
#>$(TESTING): $(TESTING)-$(HEADERS)-DEBUGIT
#>endif
#>endif
#> $(TESTING)-$(_)Think > $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)
$(TESTING): $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)
#>$(TESTING): $(TESTING)-$(_)Think
#>$(TESTING): $(TESTING)-heredoc
#>$(TESTING): $(TESTING)-stress
#> update: $(HOME)
$(TESTING): $(TESTING)-HOME
$(TESTING): $(TESTING)-$(COMPOSER_BASENAME)
$(TESTING): $(TESTING)-$(TARGETS)
$(TESTING): $(TESTING)-$(INSTALL)-MAKEJOBS
$(TESTING): $(TESTING)-COMPOSER_RECURSIVE
$(TESTING): $(TESTING)-COMPOSER_INCLUDE
$(TESTING): $(TESTING)-COMPOSER_DEPENDS
#>$(TESTING): $(TESTING)-COMPOSER_MAXLIST
$(TESTING): $(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES
$(TESTING): $(TESTING)-CSS
$(TESTING): $(TESTING)-COMPOSER_LOGFILE-COMPOSER_FILEEXT
$(TESTING): $(TESTING)-other
$(TESTING): $(TESTING)-$(EXAMPLE)
ifneq ($(COMPOSER_DOITALL_$(TESTING)),)
$(TESTING): $(DEBUGIT)-MARKER-FOOTER
endif
ifneq ($(COMPOSER_DOITALL_$(TESTING)),$(DEBUGIT))
$(TESTING): $(HELPOUT)-footer
endif
endif
$(TESTING):
	@$(ECHO) ""

########################################
### {{{3 $(TESTING)-$(@)
########################################

########################################
#### {{{4 $(TESTING)-$(HEADERS)
########################################

.PHONY: $(TESTING)-$(HEADERS)
$(TESTING)-$(HEADERS):
	@{ \
		$(LINERULE); \
		$(PRINT) "$(_H)$(MARKER) TESTING"; \
		$(ENDOLINE); \
		$(PRINT) "  * $(_N)This is the output of the '$(_C)$(TESTING)$(_N)' target"; \
		$(ENDOLINE); \
		$(PRINT) "$(_H)$(MARKER) DETAILS"; \
		$(ENDOLINE); \
		$(PRINT) "  * It runs test cases for all supported functionality $(_E)(some are interactive)$(_D)"; \
		$(PRINT) "  * All cases are run in the '$(_M)$(call COMPOSER_CONV,,$(TESTING_DIR))$(_D)' directory"; \
		$(PRINT) "  * It has a dedicated '$(_M)$(COMPOSER_CMS)$(_D)', and '$(_C)$(DOMAKE)$(_D)' can be run anywhere in the tree"; \
		$(PRINT) "  * Use '$(_C)$(TESTING)-$(TOAFILE)$(_D)' to create a text file with the results"; \
		$(LINERULE); \
	}

.PHONY: $(TESTING)-$(HEADERS)-%
$(TESTING)-$(HEADERS)-%:
	@$(call TITLE_LN ,1,$(call VIM_FOLDING) $(MARKER)[ $($(*)) ]$(MARKER))
	@$(MAKE) $($(*)) 2>&1

########################################
#### {{{4 $(TESTING)-dir
########################################

#> $(TESTING)-$(_)Think > $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)
.PHONY: $(TESTING)-dir
$(TESTING)-dir: override COMPOSER_DOITALL_$(TESTING) := dir
$(TESTING)-dir: $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)
$(TESTING)-dir: $(TESTING)-$(_)Think
$(TESTING)-dir:
	@$(LINERULE)
	@$(LS) \
		$(call $(TESTING)-pwd,/)/ \
		$(call $(TESTING)-pwd,$(COMPOSER_CMS))/

########################################
#### {{{4 $(TESTING)-$(PRINTER)
########################################

.PHONY: $(TESTING)-$(PRINTER)
$(TESTING)-$(PRINTER):
	@$(MAKE) $(LISTING) \
		| $(SED) -n "s|[:][ ]$(call /,$(TESTING),1)-$(call /,$(_)Think,1)||gp" \
		| $(SORT)

########################################
### {{{3 $(TESTING)-$(TOAFILE)
########################################

ifneq ($(filter $(TESTING)-$(TOAFILE)%,$(MAKECMDGOALS)),)
.NOTPARALLEL:
export override COMPOSER_DOITALL_$(TESTING) := file
export override TESTING_FILE := $(CURDIR)/$(call OUTPUT_FILENAME,$(TESTING))
endif
.PHONY: $(TESTING)-$(TOAFILE)
$(TESTING)-$(TOAFILE): $(.)set_title-$(TESTING)-$(TOAFILE)
$(TESTING)-$(TOAFILE): $(HEADERS)-$(TESTING)
$(TESTING)-$(TOAFILE): $(TESTING)-$(HEADERS)
$(TESTING)-$(TOAFILE):
	@$(ENDOLINE)
	@$(PRINT) "$(_H)$(MARKER) Printing to file$(_D) $(DIVIDE) $(_M)$(notdir $(TESTING_FILE))"
	@$(PRINT) "$(_H)$(MARKER) This may take a few minutes..."
	@$(ENDOLINE)
	@$(ECHO) '# $(subst ','"'"',$(subst \,\\,$(subst %4s,%5s,$(subst %5s,%6s,$(VIM_OPTIONS)))))\n' >$(TESTING_FILE)
	@$(MAKE) $(call COMPOSER_OPTIONS_EXPORT) \
		COMPOSER_DOCOLOR= \
		COMPOSER_DOITALL_$(call /,$(DEBUGIT))="$(TESTING)" \
		COMPOSER_DOITALL_$(call /,$(TESTING))="$(COMPOSER_DOITALL_$(TESTING))" \
		$(TESTING) 2>&1 \
		| $(TEE) --append $(TESTING_FILE) \
		| $(SED) "s|^.*$$||g" \
		| $(TR) '\n' '.'
	@$(ENDOLINE)
	@$(call $(TESTING)-$(TESTING),$(TESTING_FILE))

########################################
### {{{3 $(TESTING)-%
########################################

#> $(TESTING)-* > $(TESTING)-%

########################################
#### {{{4 $(TESTING)-%
########################################

override $(TESTING)-name		= $(patsubst %-init,%,$(patsubst %-done,%,$(if $(1),$(1),$(@))))
override $(TESTING)-pwd			= $(abspath $(TESTING_DIR)/$(call $(TESTING)-name,$(if $(1),$(1),$(call /,$(@)))))

override $(TESTING)-log			= $(call $(TESTING)-pwd,$(1))/$(call TESTING_LOGFILE,$(2))
override $(TESTING)-make		= $(call $(INSTALL)-$(MAKEFILE),$(call $(TESTING)-pwd,$(1))/$(MAKEFILE),-$(INSTALL),$(2),1)
override $(TESTING)-run			= $(call ENV_MAKE,$(2),$(3),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(TESTING)) --directory $(call $(TESTING)-pwd,$(1))

########################################
#### {{{4 $(TESTING)-$(HEADERS)
########################################

#> $(TESTING)-$(_)Think > $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)
override $(TESTING)-$(HEADERS) = \
	$(call TITLE_LN ,1,$(call VIM_FOLDING) $(MARKER)[ $(patsubst $(TESTING)-%,%,$(@)) ]$(MARKER)); \
	$(ECHO) "$(_M)$(MARKER) PURPOSE:$(_D) $(strip $(1))$(_D)\n"; \
	$(ECHO) "$(_M)$(MARKER) RESULTS:$(_D) $(strip $(2))$(_D)\n"; \
	if [ -z "$(1)" ]; then exit 1; fi; \
	if [ -z "$(2)" ]; then exit 1; fi; \
	$(ENDOLINE); \
	if	[ "$(@)" != "$(TESTING)-$(_)Think" ] && \
		[ "$(@)" != "$(TESTING)-$(DISTRIB)$(_)$(DOSETUP)" ]; \
	then \
		$(DIFF) $(COMPOSER) $(TESTING_MAKEFILE); \
	fi

########################################
#### {{{4 $(TESTING)-$(TESTING)
########################################

override $(TESTING)-$(TESTING) = \
	$(LINERULE); \
	$(LS) $(1); \
	$(TAIL) -n10 $(1); \
	$(ECHO) "$(_F)"; \
	$(SED) -n "/FAILED[!]$$/p" $(1); \
	$(ECHO) "$(_D)"

########################################
#### {{{4 $(TESTING)-mark
########################################

override $(TESTING)-mark = \
	$(ENDOLINE); \
	$(PRINT) "$(_M)$(MARKER) MARK [$(@)]:"; \
	$(MKDIR) $(call $(TESTING)-pwd,$(1)); \
	$(RM) $(call $(TESTING)-pwd,$(1))/$(COMPOSER_SETTINGS); \
	$(RM) $(call $(TESTING)-pwd,$(1))/$(COMPOSER_YML); \
	$(call $(TESTING)-make,$(1),$(TESTING_MAKEFILE)); \
	$(call $(TESTING)-run,$(1),$(TESTING_MAKEJOBS)) $(CREATOR); \
	if [ -n "$(2)" ]; then \
		$(MV) $(call $(TESTING)-pwd,$(1))/$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT) $(call $(TESTING)-pwd,$(1))/$(OUT_README); \
		$(MV) $(call $(TESTING)-pwd,$(1))/$(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT) $(call $(TESTING)-pwd,$(1))/$(OUT_LICENSE); \
	fi

########################################
#### {{{4 $(TESTING)-load
########################################

#> update: $(TESTING_DIR).*$(COMPOSER_ROOT)
override $(TESTING)-load = \
	$(ENDOLINE); \
	$(PRINT) "$(_M)$(MARKER) LOAD [$(@)]:"; \
	$(MKDIR) $(call $(TESTING)-pwd,$(1)); \
	$(RM) $(call $(TESTING)-pwd,$(1))/$(COMPOSER_SETTINGS); \
	$(RM) $(call $(TESTING)-pwd,$(1))/$(COMPOSER_YML); \
	if [ "$(COMPOSER_ROOT)" != "$(TESTING_DIR)" ] && [ "$(abspath $(dir $(COMPOSER_ROOT)))" != "$(TESTING_DIR)" ]; then \
		$(RSYNC) \
			--delete-excluded \
			--filter="-_/$(call TESTING_LOGFILE,*)" \
			--filter="P_/$(call TESTING_LOGFILE,*)" \
			$(foreach VAR,$(OS_VAR_LIST),--filter="-_/$(PANDOC_$(VAR)_BIN)") \
			--filter="-_/$(PANDOC_DIR_TESTING)" \
			$(PANDOC_DIR)/ \
			$(call $(TESTING)-pwd,$(1)); \
		$(call $(TESTING)-make,$(1),$(TESTING_MAKEFILE)); \
	fi; \
	$(call $(TESTING)-run,$(1),$(TESTING_MAKEJOBS)) $(INSTALL)-$(DOFORCE)

########################################
#### {{{4 $(TESTING)-init
########################################

#> update: $(TESTING_DIR).*$(COMPOSER_ROOT)
override $(TESTING)-init = \
	$(ENDOLINE); \
	$(PRINT) "$(_M)$(MARKER) INIT [$(@)]:"; \
	$(MKDIR) $(call $(TESTING)-pwd,$(1)); \
	$(ECHO) "" >$(call $(TESTING)-log,$(1),init); \
	if [ -n "$(COMPOSER_DEBUGIT)" ]; then \
		$(TOUCH) $(call $(TESTING)-pwd,$(1))/.$(DEBUGIT); \
	else \
		$(RM) $(call $(TESTING)-pwd,$(1))/.$(DEBUGIT); \
	fi; \
	if [ "$(@)" = "$(TESTING)-$(_)Think" ]; then \
		$(MKDIR) $(abspath $(dir $(TESTING_MAKEFILE))); \
		if [ ! -L "$(TESTING_MAKEFILE)" ]; then \
			$(CP) $(COMPOSER) $(TESTING_MAKEFILE); \
		fi; \
	else \
		$(call $(TESTING)-make,$(1),$(TESTING_MAKEFILE)); \
	fi; \
	$(call ENV_MAKE,$(TESTING_MAKEJOBS),,$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(TESTING)) $(@)-init 2>&1 \
		| $(TEE) $(call $(TESTING)-log,$(1),init); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi

########################################
#### {{{4 $(TESTING)-done
########################################

override $(TESTING)-done = \
	$(ENDOLINE); \
	$(PRINT) "$(_M)$(MARKER) DONE [$(@)]"; \
	$(ECHO) "" >$(call $(TESTING)-log,$(1),done); \
	$(call ENV_MAKE,$(TESTING_MAKEJOBS),,$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(TESTING)) $(@)-done 2>&1 \
		| $(TEE) $(call $(TESTING)-log,$(1),done); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi; \
	$(call $(TESTING)-success)

########################################
#### {{{4 $(TESTING)-find
########################################

override $(TESTING)-find = \
	$(PRINT) "$(_H)$(DIVIDE) find ($(if $(3),-z,-n)) {$(1)}"; \
	$(SED) -n "/$(1)/p" $(call $(TESTING)-log,$(2),init); \
	if [ ! $(if $(3),-z,-n) "$(shell $(SED) -n "/$(1)/p" $(call $(TESTING)-log,$(2),init) | $(SED) "s|[$$]|.|g")" ]; then \
		$(call $(TESTING)-fail); \
	fi

########################################
#### {{{4 $(TESTING)-count
########################################

override $(TESTING)-count = \
	$(PRINT) "$(_H)$(DIVIDE) count ($(1)) {$(2)}"; \
	$(SED) -n "/$(2)/p" $(call $(TESTING)-log,$(3),init); \
	$(SED) -n "/$(2)/p" $(call $(TESTING)-log,$(3),init) | $(WC); \
	if [ "$(shell $(SED) -n "/$(2)/p" $(call $(TESTING)-log,$(3),init) | $(WC))" != "$(1)" ]; then \
		$(call $(TESTING)-fail); \
	fi

########################################
#### {{{4 $(TESTING)-success
########################################

override $(TESTING)-success = \
	$(PRINT) "$(_M)$(MARKER) [$(@)]$(_D) $(_H)SUCCESS!"

########################################
#### {{{4 $(TESTING)-fail
########################################

override $(TESTING)-fail = \
	$(PRINT) "$(_M)$(MARKER) [$(@)]$(_D) $(_F)FAILED!"; \
	if [ -z "$(COMPOSER_DOITALL_$(TESTING))" ]; then \
		exit 1; \
	fi

########################################
#### {{{4 $(TESTING)-hold
########################################

override $(TESTING)-hold = \
	$(ENDOLINE); \
	if [ -z "$(COMPOSER_DOITALL_$(TESTING))" ]; then \
		$(PRINT) "$(_H)$(MARKER) ENTER TO CONTINUE"; \
		read $(call /,$(TESTING)); \
	else \
		$(PRINT) "$(_H)$(MARKER) PAUSE TO REVIEW"; \
	fi

########################################
### {{{3 $(TESTING)-$(_)Think
########################################

#> $(TESTING)-$(_)Think > $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)

#> update: $(TESTING)-$(_)Think

.PHONY: $(TESTING)-$(_)Think
#>$(TESTING)-$(_)Think: $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)
$(TESTING)-$(_)Think:
	@$(call $(TESTING)-$(HEADERS),\
		Install the '$(_C)$(COMPOSER_CMS)$(_D)' directory ,\
		\n\t * Verify '$(_C)$(COMPOSER_CMS)$(_D)' configuration \
		\n\t * Top-level '$(_C)$(notdir $(TESTING_DIR))$(_D)' directory ready for direct use \
	)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)

.PHONY: $(TESTING)-$(_)Think-init
$(TESTING)-$(_)Think-init:
	@$(call $(TESTING)-make,/,$(TESTING_MAKEFILE))
	@$(call $(TESTING)-run) --makefile $(TESTING_MAKEFILE) $(INSTALL)-$(DOFORCE)
	@$(call $(INSTALL)-$(MAKEFILE),$(call $(TESTING)-pwd,/)/$(COMPOSER_SETTINGS),,,1)
	@$(call $(INSTALL)-$(MAKEFILE),$(call $(TESTING)-pwd,/)/$(COMPOSER_YML),$(.)yml,,1)
	@$(call $(INSTALL)-$(MAKEFILE),$(call $(TESTING)-pwd,$(COMPOSER_CMS))/$(COMPOSER_SETTINGS),,,1)
	@$(call $(INSTALL)-$(MAKEFILE),$(call $(TESTING)-pwd,$(COMPOSER_CMS))/$(COMPOSER_YML),$(.)yml,,1)
	@$(call $(TESTING)-run) $(CONFIGS)
	@$(ENDOLINE)
	@$(LS) \
		$(COMPOSER) \
		$(call $(TESTING)-pwd,$(COMPOSER_CMS))/ \
		$(call $(TESTING)-pwd,/)/ \
		$(call $(TESTING)-pwd)/
	@$(CAT) \
		$(call $(TESTING)-pwd,/)/$(MAKEFILE) \
		$(call $(TESTING)-pwd)/$(MAKEFILE)
#>	@$(CAT) \
#>		$(call $(TESTING)-pwd,$(COMPOSER_CMS))/$(COMPOSER_SETTINGS) \
#>		$(call $(TESTING)-pwd,/)/$(COMPOSER_SETTINGS)
#>	@$(CAT) \
#>		$(call $(TESTING)-pwd,$(COMPOSER_CMS))/$(COMPOSER_YML) \
#>		$(call $(TESTING)-pwd,/)/$(COMPOSER_YML)

.PHONY: $(TESTING)-$(_)Think-done
$(TESTING)-$(_)Think-done:
	@$(call $(TESTING)-find,COMPOSER_TARGETS)
	@$(call $(TESTING)-count,2,override COMPOSER_TEACHER := .+[/]$(subst .,[.],$(COMPOSER_CMS))[/]$(MAKEFILE))

########################################
### {{{3 $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)
########################################

#> $(TESTING)-$(_)Think > $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)

.PHONY: $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)
#>$(TESTING)-$(DISTRIB)$(_)$(DOSETUP): $(TESTING)-$(_)Think
$(TESTING)-$(DISTRIB)$(_)$(DOSETUP):
	@$(call $(TESTING)-$(HEADERS),\
		Install '$(_C)$(COMPOSER_CMS)$(_D)' using '$(_C)$(if $(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT)),$(DISTRIB),$(DOSETUP))$(_D)' ,\
		\n\t * $(_H)Successful run $(DIVIDE) Manual review of output$(_D) \
	)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)-init
$(TESTING)-$(DISTRIB)$(_)$(DOSETUP)-init:
	@$(MKDIR) $(call $(TESTING)-pwd,$(COMPOSER_CMS))
	@$(if $(and \
		$(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT)) ,\
		$(if $(wildcard $(TESTING_MAKEFILE)),,1) \
	),\
		$(call $(TESTING)-run,$(COMPOSER_CMS))	--makefile $(COMPOSER) $(DISTRIB) ,\
		$(call $(TESTING)-run,/)		--makefile $(COMPOSER) $(DOSETUP) \
	)

.PHONY: $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)-done-env
$(TESTING)-$(DISTRIB)$(_)$(DOSETUP)-done-env:
	@$(LS) \
		$(foreach FILE,$(REPOSITORIES_LIST),\
			$(foreach VAR,$(OS_VAR_LIST),\
				$(if $($(FILE)_$(VAR)_BIN),\
					$($(FILE)_DIR)/$($(FILE)_$(VAR)_BIN) \
				) \
			) \
			$($(FILE)_BIN) \
		)

.PHONY: $(TESTING)-$(DISTRIB)$(_)$(DOSETUP)-done
$(TESTING)-$(DISTRIB)$(_)$(DOSETUP)-done:
	@$(call $(TESTING)-run) $(@)-env

########################################
### {{{3 $(TESTING)-heredoc
########################################

.PHONY: $(TESTING)-heredoc
$(TESTING)-heredoc: $(TESTING)-$(_)Think
$(TESTING)-heredoc:
	@$(call $(TESTING)-$(HEADERS),\
		Export of all embedded files ,\
		\n\t * $(_H)Manual review of formatting and content$(_D) \
	)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-heredoc-init
$(TESTING)-heredoc-init:
	@$(foreach FILE,$(shell \
		$(SED) -n "s|^.*define.+(HEREDOC[_][^[:space:]]+).*$$|\1|gp" $(COMPOSER) \
		),\
		$(call DO_HEREDOC ,$(FILE),1,$(notdir $(call $(TESTING)-pwd)))	>$(call $(TESTING)-pwd)/$(FILE).$(EXTN_TEXT); \
		$(call NEWLINE) \
	)
	@$(foreach FILE,$(shell \
		$(SED) -n "/^[#].*[ ]Embedded[ ]Files.*$$/,/^[#].*[ ]Heredoc[ ]Function.*$$/p" $(COMPOSER) \
		| $(SED) "/[[:space:]][A-Z_]+_VER[[:space:]]/d" \
		| $(SED) -n "s|^$(call COMPOSER_REGEX_OVERRIDE).*$$|\1|gp" \
		),\
		$(ECHO) "$($(FILE))" | $(BASE64)				>$(call $(TESTING)-pwd)/$(FILE).png; \
		$(call NEWLINE) \
	)
	@$(CAT) $(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(EXTN_TEXT) \
		| $(SED) \
			-e "/^[#]/d" \
			-e "/^$$/d" \
		| $(SORT) \
		>$(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(MAKEFILE)
	@$(SED) -n "s|^.+DO_HEREDOC[,]([^[:space:]]+).*$$|\1|gp" $(COMPOSER) \
		| $(SED) \
			-e "s|[)]$$||g" \
			-e "s|[,].*$$||g" \
		| $(SORT) \
		>$(call $(TESTING)-pwd)/.DO_HEREDOC.$(EXTN_TEXT)

#> update: $(NOTHING)-%

.PHONY: $(TESTING)-heredoc-done
$(TESTING)-heredoc-done:
	@$(CAT) $(call $(TESTING)-pwd)/.DO_HEREDOC.$(EXTN_TEXT)
	@$(call $(HEADERS)-action,HEREDOC_SPELL_WORDLIST.$(HELPOUT),,,heredoc,1)
	@$(call ENV_MAKE) --directory $(COMPOSER_DIR) $(HELPOUT)-$(HELPOUT) \
		| $(SED) \
			-e "/^[#][>]/d" \
			-e "s|[[:space:]]+$$||g" \
		>$(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(HELPOUT)
	@$(call $(HEADERS)-action,HEREDOC_SPELL_WORDLIST.$(HELPOUT).$(if $(COMPOSER_DOCOLOR),$(COMPOSER_DOCOLOR),$(NOTHING)),COMPOSER_DOCOLOR,$(if $(COMPOSER_DOCOLOR),$(COMPOSER_DOCOLOR),$(NOTHING)),heredoc,1)
	@$(call ENV_MAKE,,,$(COMPOSER_DOCOLOR)) --directory $(COMPOSER_DIR) $(HELPOUT)-$(HELPOUT) \
		| $(SED) \
			-e "/^$(SED_ESCAPE_COLOR)[#][>]/d" \
			-e "s|[[:space:]]+$$||g" \
		>$(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(HELPOUT).$(if $(COMPOSER_DOCOLOR),$(COMPOSER_DOCOLOR),$(NOTHING))
ifeq ($(and \
	$(wildcard $(firstword $(ASPELL))) ,\
	$(word 1,$(wildcard $(ASPELL_DIR))) \
),)
	@$(if $(wildcard $(firstword $(ASPELL))),,$(call $(NOTHING)-$(NOTHING),,aspell))
	@$(if $(wildcard $(ASPELL_DIR)),,$(call $(NOTHING)-$(NOTHING),,$(ASPELL_DIR)))
else
	@$(CAT) $(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(MAKEFILE) \
		| $(ASPELL) \
			--dict-dir="$(word 1,$(wildcard $(ASPELL_DIR)))" \
			--lang="en" \
			create master \
			$(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(notdir $(word 1,$(ASPELL)))
	@$(CAT) $(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(HELPOUT) \
		| $(ASPELL) list $(ASPELL_OPTS) \
		| tr 'A-Z' 'a-z' \
		| $(SORT) \
		>$(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(DOITALL)
	@$(CAT) $(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(HELPOUT) \
		| $(ASPELL) list $(ASPELL_OPTS) \
			--extra-dicts="$(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(notdir $(word 1,$(ASPELL)))" \
		| tr 'A-Z' 'a-z' \
		| $(SORT) \
		| while read -r FILE; do \
			$(call $(HEADERS)-action,$${FILE},,,heredoc,1); \
			$(CAT) $(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(HELPOUT).$(if $(COMPOSER_DOCOLOR),$(COMPOSER_DOCOLOR),$(NOTHING)) \
				| $(SED) -n "/$${FILE}/Ip"; \
		done
ifeq ($(wildcard $(firstword $(DIFF))),)
	@$(if $(wildcard $(firstword $(DIFF))),,$(call $(NOTHING)-$(NOTHING),,diff))
else
	@$(LINERULE)
	@$(ECHO) "$(_C)"
	@$(DIFF) \
		$(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(MAKEFILE) \
		$(call $(TESTING)-pwd)/HEREDOC_SPELL_WORDLIST.$(DOITALL) \
		| $(SED) -n "/^[-+]/p"
	@$(ECHO) "$(_D)"
endif
endif

########################################
### {{{3 $(TESTING)-stress
########################################

#> uname -a
#>	Linux phoenix 6.18.50-gentoo.gary-os #1 SMP PREEMPT_DYNAMIC Tue Sep 29 02:04:24 -00 2026 x86_64 Intel(R) Core(TM) i9-10900K CPU @ 3.70GHz GenuineIntel GNU/Linux
#> grep -i -e "^model name" -e "^siblings" /proc/cpuinfo | head -n2
#>	model name: Intel(R) Core(TM) i9-10900K CPU @ 3.70GHz
#>	siblings: 20
#> grep -i "^memtotal" /proc/meminfo
#>	MemTotal: 65714020 kB

#> COMPOSER_DEBUGIT=""
#>	Directories |  228
#>	Makefiles   |  231
#>	Sources     |  439
#>	Outputs     | 2276
#>	Jobs        |   16
#>	Debug       |    -
#>	<10s	install-force
#>	<2m	all-all
#>	<10s	clean-all
#>	<10m	site-force  [442] .null
#>	<10m	site-force  [884] HEREDOC_COMPOSER_YML_PUBLISH_TESTING
#>	<25m	site-force [1326] HEREDOC_COMPOSER_YML_PUBLISH_EXAMPLE
#>	<25m	site-force [1798] HEREDOC_COMPOSER_YML_PUBLISH_CONFIGS

#> COMPOSER_DEBUGIT="1"
#>	Directories |   306
#>	Makefiles   |   309
#>	Sources     | 13894
#>	Outputs     | 69551
#>	Jobs        |    16
#>	Debug       |     1
#>	<30s	install-force
#>	<10m	all-all
#>	<30s	clean-all
#>	<90m	site-force [13897] .null
#>	<90m	site-force [27794] HEREDOC_COMPOSER_YML_PUBLISH_TESTING
#>	<180m	site-force [41691] HEREDOC_COMPOSER_YML_PUBLISH_EXAMPLE
#>	<180m	site-force [55618] HEREDOC_COMPOSER_YML_PUBLISH_CONFIGS

.PHONY: $(TESTING)-stress
$(TESTING)-stress: $(TESTING)-$(_)Think
$(TESTING)-stress:
	@$(call $(TESTING)-$(HEADERS),\
		Measure processing speed with a large directory \
		\n\t $(_N)$(MARKER) For performance testing and fun$(_D) \
		\n\t $(_N)$(MARKER) Tool to determine appropriate '$(_C)MAKEJOBS$(_N)' value for system$(_D) \
		,\
		\n\t * $(_H)Successful run $(DIVIDE) Manual review of output$(_D) \
		\n\t * Test runs: \
		\n\t\t * '$(_C)$(INSTALL)-$(DOFORCE)$(_D)' \
		\n\t\t * '$(_C)$(DOITALL)-$(DOITALL)$(_D)' \
		\n\t\t * '$(_C)$(CLEANER)-$(DOITALL)$(_D)' \
		\n\t\t * '$(_C)$(PUBLISH)-$(DOFORCE)$(_D)' $(_E)(no configuration)$(_D) \
		\n\t\t * '$(_C)$(PUBLISH)-$(DOFORCE)$(_D)' $(_E)(HEREDOC_COMPOSER_YML + $(_N)*$(_E)_PUBLISH_TESTING)$(_D) \
		\n\t\t * '$(_C)$(PUBLISH)-$(DOFORCE)$(_D)' $(_E)(HEREDOC_COMPOSER_YML + $(_N)*$(_E)_PUBLISH_EXAMPLE)$(_D) \
		\n\t\t * '$(_C)$(PUBLISH)-$(DOFORCE)$(_D)' $(_E)(HEREDOC_COMPOSER_YML + $(_N)*$(_E)_PUBLISH_CONFIGS)$(_D) \
	)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-stress-init
$(TESTING)-stress-init:
	@$(call $(TESTING)-stress-init)
#> $(PUBLISH) > $(INSTALL) > $(CLEANER) > $(DOITALL)
	@time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(INSTALL)-$(DOFORCE)
#>	@time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(PUBLISH)-$(DOFORCE)
	@time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(DOITALL)-$(DOITALL)
	@time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(CLEANER)-$(DOITALL)
	@$(call $(TESTING)-stress-init-$(PUBLISH))
	@$(call $(TESTING)-stress-init-$(PUBLISH),HEREDOC_COMPOSER_YML_PUBLISH_TESTING)
	@$(call $(TESTING)-stress-init-$(PUBLISH),HEREDOC_COMPOSER_YML_PUBLISH_EXAMPLE)
	@$(call $(TESTING)-stress-init-$(PUBLISH),HEREDOC_COMPOSER_YML_PUBLISH_CONFIGS)

#> update: $(PUBLISH)-$(EXAMPLE)-$(INSTALL)
override $(TESTING)-stress-init = \
	if [ -z "$(1)" ]; then \
		$(call $(PUBLISH)-$(EXAMPLE)-$(INSTALL),$(call $(TESTING)-pwd),$(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT))); \
		$(RM) $(call $(TESTING)-pwd)/$(COMPOSER_YML); \
	else \
		$(call DO_HEREDOC,HEREDOC_COMPOSER_YML,1) >$(call $(TESTING)-pwd)/$(COMPOSER_YML); \
	fi; \
	$(call DO_HEREDOC,$(TESTING)-stress-init-$(COMPOSER_SETTINGS),,$(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT))) >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
	$(call $(TESTING)-stress-init-$(CONFIGS),$(call $(TESTING)-pwd),$(filter $(1),HEREDOC_COMPOSER_YML_PUBLISH_CONFIGS)); \
	$(RM) --recursive $(call $(TESTING)-pwd)/$(notdir $(PUBLISH_LIBRARY)); \
	for TLD in {1..3}; do \
		if [ -z "$(1)" ]; then \
			$(call $(PUBLISH)-$(EXAMPLE)-$(INSTALL),$(call $(TESTING)-pwd)/tld$${TLD},$(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT))); \
			$(RM) $(call $(TESTING)-pwd)/tld$${TLD}/$(COMPOSER_YML); \
		else \
			$(call DO_HEREDOC,$(1),,$(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT))) >$(call $(TESTING)-pwd)/tld$${TLD}/$(COMPOSER_YML); \
		fi; \
		$(call $(TESTING)-stress-init-$(CONFIGS),$(call $(TESTING)-pwd)/tld$${TLD},$(filter $(1),HEREDOC_COMPOSER_YML_PUBLISH_CONFIGS)); \
		$(RM) --recursive $(call $(TESTING)-pwd)/tld$${TLD}/$(notdir $(PUBLISH_LIBRARY)); \
		for SUB in {1..3}; do \
			if [ -z "$(1)" ]; then \
				$(call $(PUBLISH)-$(EXAMPLE)-$(INSTALL),$(call $(TESTING)-pwd)/tld$${TLD}/sub$${SUB},$(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT))); \
			fi; \
			$(RM) --recursive $(call $(TESTING)-pwd)/tld$${TLD}/sub$${SUB}/$(notdir $(PUBLISH_LIBRARY)); \
		done; \
	done

#>$(if $(1),override COMPOSER_FAILIFW :=)
override define $(TESTING)-stress-init-$(COMPOSER_SETTINGS) =
override COMPOSER_FAILIFW :=
endef

override $(TESTING)-stress-init-$(CONFIGS) = \
	if [ -z "$(2)" ]; then \
		$(RM) --recursive $(1)/$(word 3,$(PUBLISH_DIRS)); \
	else \
		$(MKDIR) $(1)/$(word 3,$(PUBLISH_DIRS)) $($(DEBUGIT)-output); \
		$(call $(INSTALL)-$(MAKEFILE),$(1)/$(word 3,$(PUBLISH_DIRS))/$(MAKEFILE),-$(INSTALL)); \
		$(call DO_HEREDOC,PUBLISH_PAGE_3_HEADER) >$(1)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_HEADER); \
		$(call DO_HEREDOC,PUBLISH_PAGE_3_FOOTER) >$(1)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_FOOTER); \
		$(call DO_HEREDOC,PUBLISH_PAGE_3_APPEND) >$(1)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND); \
	fi

override $(TESTING)-stress-init-$(PUBLISH) = \
	$(call $(TESTING)-stress-init,$(1)); \
	FILE="$$($(SED) -n "/Creating.+[.]$(EXTN_DEFAULT)/p" $(call $(TESTING)-log,,init) | $(WC))"; \
	$(call $(HEADERS)-note,$(PUBLISH)-$(DOFORCE),$(if $(1),$(1),$(NOTHING)),$${FILE}); \
	$(LS) \
		$(call $(TESTING)-pwd)/$(COMPOSER_YML) \
		$(call $(TESTING)-pwd)/tld*/$(COMPOSER_YML) \
		$(call $(TESTING)-pwd)/tld*/sub*/$(COMPOSER_YML) \
		2>/dev/null \
		|| $(TRUE); \
	time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(PUBLISH)-$(DOFORCE)

.PHONY: $(TESTING)-stress-done
$(TESTING)-stress-done:
ifneq ($(COMPOSER_DEBUGIT),)
	@$(call PROCPS_TESTING)
endif
	@$(call $(TESTING)-find,MAKECMDGOALS)
	@$(call $(TESTING)-find,$(PUBLISH)-$(DOFORCE).+$(DIVIDE))
	@$(call $(TESTING)-find,^real)
	@$(TABLE_M2) "$(_H)$(MARKER) Directories"	"$(_C)$$($(FIND) $(call $(TESTING)-pwd) \( -path \*/$(notdir $(COMPOSER_TMP)) -prune \) -o \( -path \*/$(notdir $(PUBLISH_LIBRARY)) -prune \) -o \( -type d -print \) | $(WC))"
	@$(TABLE_M2) "$(_H)$(MARKER) $(MAKEFILE)s"	"$(_C)$$($(SED) -n "/Creating.+$(MAKEFILE)/p" $(call $(TESTING)-log,,init) | $(WC))"
	@$(TABLE_M2) "$(_H)$(MARKER) Sources"		"$(_C)$$($(FIND) $(call $(TESTING)-pwd) \( -path \*/$(notdir $(COMPOSER_TMP)) -prune \) -o \( -path \*/$(notdir $(PUBLISH_LIBRARY)) -prune \) -o \( -type f -print \) | $(SED) -n "/[^/]+$(subst .,[.],$(COMPOSER_FILEEXT_DEFAULT))$$/p" | $(WC))"
	@$(TABLE_M2) "$(_H)$(MARKER) Outputs"		"$(_C)$$($(SED) -n "/Creating.+[.]$(EXTN_DEFAULT)/p" $(call $(TESTING)-log,,init) | $(WC))"
	@$(TABLE_M2) "$(_H)$(MARKER) Jobs"		"$(_C)$(TESTING_MAKEJOBS)"
	@$(TABLE_M2) "$(_H)$(MARKER) Debug"		"$(_C)$(if $(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT)),1,-)"

########################################
### {{{3 $(TESTING)-$(HOME)
########################################

#> update: $(HOME)
#> update: COMPOSER_CONV.*COMPOSER_TINYNAME

override $(TESTING)-HOME-dir := _home

.PHONY: $(TESTING)-HOME
$(TESTING)-HOME: $(TESTING)-$(_)Think
$(TESTING)-HOME:
	@$(call $(TESTING)-$(HEADERS),\
		Validate '$(_C)$(COMPOSER_SETTINGS)$(_D)' in the '$(_C)\$$HOME$(_D)' directory behavior ,\
		\n\t * $(_H)Successful run $(DIVIDE) Manual review of output$(_D) \
	)
	@$(call $(TESTING)-load)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

#> $(HEADERS)-list-path
.PHONY: $(TESTING)-HOME-init
$(TESTING)-HOME-init:
$(TESTING)-HOME-init:
	@$(MKDIR)							$(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_HOME,1)			>$(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)/$(COMPOSER_SETTINGS)
	@$(ECHO) ""							>$(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)/$(COMPOSER_CSS)
	@$(ECHO) ""							>$(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)/$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)
	@$(MKDIR)							$(call $(TESTING)-pwd)/$(PANDOC_DIR_TESTING)
#>	@$(RM)								$(call $(TESTING)-pwd)/$(PANDOC_DIR_TESTING)/$(COMPOSER_SETTINGS)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_HOME,1)			>$(call $(TESTING)-pwd)/$(PANDOC_DIR_TESTING)/$(COMPOSER_SETTINGS)
	@{ \
		set -x; \
		export HOME="$(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)"; \
		$(eval unexport MAKEJOBS COMPOSER_DEBUGIT COMPOSER_KEEPING) \
		$(MAKE) --directory $(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)	--makefile $(TESTING_MAKEFILE) $(OUT_README).$(EXTN_DEFAULT)			| $(SED) -n "/--css=/p"; \
		$(MAKE) --directory $(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)	--makefile $(TESTING_MAKEFILE) $(CONFIGS) COMPOSER_DEBUGIT="$(SPECIAL_VAL)"	| $(HEAD) -n80; \
		$(MAKE) --directory $(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)	--makefile $(TESTING_MAKEFILE) $(CONFIGS) COMPOSER_KEEPING="1"			| $(HEAD) -n20; \
		$(MAKE) --directory $(call $(TESTING)-pwd)/$(PANDOC_DIR_TESTING)	--makefile $(TESTING_MAKEFILE) $(CONFIGS)					| $(HEAD) -n20; \
		$(MAKE) --directory $(call $(TESTING)-pwd)				$(CONFIGS)									| $(HEAD) -n20; \
		$(MAKE) --directory $(call $(TESTING)-pwd)/data				$(CONFIGS)									| $(HEAD) -n20; \
		$(MAKE) --directory $(call $(TESTING)-pwd)/data/odt			$(CONFIGS)									| $(HEAD) -n20; \
	} 2>&1 \
		| $(SED) "/^[+][[:space:]].+$(notdir $(word 1,$(PRINTF)))/d" \
		| $(SED) -n \
			-e "/^[+][[:space:]]cd/p" \
			-e "/^[+][[:space:]].+$(notdir $(word 1,$(REALMAKE)))/p" \
			-e "/--css=/p" \
			\
			-e "/COMPOSER_INCLUDES/p" \
			-e "/COMPOSER_ROOT/p" \
			-e "/CURDIR/p" \
			-e "/MAKEFILE_LIST/p" \
			\
			-e "/MAKEJOBS/p" \
			-e "/COMPOSER_DEBUGIT/p" \
			-e "/COMPOSER_KEEPING/p" \
	;

.PHONY: $(TESTING)-HOME-done
$(TESTING)-HOME-done:
	@$(call $(TESTING)-find,^[#][>])
	@$(call $(TESTING)-count,1,--css=.+$(subst /,[/],$(realpath $(call $(TESTING)-pwd)/$($(TESTING)-HOME-dir)/$(COMPOSER_CSS))))
	@$(call $(TESTING)-count,6,MAKEJOBS.+[#].*[[:space:]]($(SED_ESCAPE_COLOR))?$(SPECIAL_VAL))
	@$(call $(TESTING)-count,1,COMPOSER_DEBUGIT.+[#].*[[:space:]]($(SED_ESCAPE_COLOR))?$(SPECIAL_VAL))
	@$(call $(TESTING)-count,5,COMPOSER_DEBUGIT.+[#].*[[:space:]]($(SED_ESCAPE_COLOR))?1)
	@$(call $(TESTING)-count,1,COMPOSER_KEEPING.+[#].*[[:space:]]($(SED_ESCAPE_COLOR))?1)
	@$(call $(TESTING)-count,5,COMPOSER_KEEPING.+[#][^1]+$$)
	@$(call $(TESTING)-count,2,COMPOSER_ROOT.+[#].+$(subst /,[/],$(realpath $($(TESTING)-pwd)/$($(TESTING)-HOME-dir))))
	@$(call $(TESTING)-count,1,COMPOSER_ROOT.+[#].+$(subst /,[/],$(realpath $($(TESTING)-pwd)/$(PANDOC_DIR_TESTING))))
	@$(call $(TESTING)-count,3,COMPOSER_ROOT.+[#].+$(subst /,[/],$(realpath $($(TESTING)-pwd)))[^/]*$$)
	@$(call $(TESTING)-count,4,COMPOSER_INCLUDES.+[#].+[(][~][)][/]$(COMPOSER_SETTINGS))
	@$(call $(TESTING)-count,6,COMPOSER_INCLUDES.+[#].+[[]$(COMPOSER_TINYNAME)[]][/]$(COMPOSER_SETTINGS))
#>	@$(call $(TESTING)-count,2,COMPOSER_INCLUDES.+[#].+$(subst .,[.],$(EXPAND))[/]$(COMPOSER_SETTINGS))
	@$(call $(TESTING)-count,3,COMPOSER_INCLUDES.+[#].+$(subst .,[.],$(EXPAND))[/]$(COMPOSER_SETTINGS))

########################################
### {{{3 $(TESTING)-$(COMPOSER_BASENAME)
########################################

.PHONY: $(TESTING)-$(COMPOSER_BASENAME)
$(TESTING)-$(COMPOSER_BASENAME): $(TESTING)-$(_)Think
$(TESTING)-$(COMPOSER_BASENAME):
	@$(call $(TESTING)-$(HEADERS),\
		Basic '$(_C)$(COMPOSER_BASENAME)$(_D)' functionality ,\
		\n\t * Variable alias precedence \
		\n\t * Input file selection methods: \
		\n\t\t * Automatic input file detection \
		\n\t\t * Variable-defined '$(_C)c_list$(_D)' overrides: \
		\n\t\t\t * '$(_M)<filename>.<extension>$(_D)' \
		\n\t\t\t * '$(_M)<filename>.<extension>$(_D)/$(_C)c_list$(_D)' \
		\n\t\t\t * '$(_M)<filename>.$(_N)*$(_D)/$(_C)c_list$(_D)' \
		\n\t\t * Command-line '$(_C)c_list$(_D)' options \
		\n\t\t * $(PANDOC_NAME) '$(_C)c_type$(_D)' pass-through \
		\n\t * Expansion of '$(_C)c_margins$(_D)' variable \
		\n\t * Quoting in '$(_C)c_options$(_D)' variable \
		\n\t * Empty '$(_C)COMPOSER_TARGETS$(_D)' and '$(_C)COMPOSER_SUBDIRS$(_D)' values \
		\n\t\t * Use of '$(_C)$(PHANTOM)$(_D)' targets \
		\n\t\t * Use of '$(_C)$(NOTHING)$(_D)' targets \
	)
	@$(call $(TESTING)-mark)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)

.PHONY: $(TESTING)-$(COMPOSER_BASENAME)-init
$(TESTING)-$(COMPOSER_BASENAME)-init:
	#> precedence
	@$(call $(TESTING)-run,,$(NOTHING)) MAKEJOBS="100" J="10" $(CONFIGS)
	@$(call $(TESTING)-run,,$(NOTHING)) J="10" $(CONFIGS)
	#> input
	@$(call $(TESTING)-run) $(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT).$(EXTN_DEFAULT)
	@$(call $(TESTING)-run) $(OUT_LICENSE).$(EXTN_DEFAULT)
	@$(call $(TESTING)-run,,,1) $(COMPOSER_PANDOC) c_type=""		c_base=""		c_list=""						|| $(TRUE)
	@$(call $(TESTING)-run,,,1) $(COMPOSER_PANDOC) c_type="$(TYPE_DEFAULT)"	c_base=""		c_list=""						|| $(TRUE)
	@$(call $(TESTING)-run,,,1) $(COMPOSER_PANDOC) c_type=""		c_base="$(OUT_MANUAL)"	c_list=""						|| $(TRUE)
	@$(call $(TESTING)-run,,,1) $(COMPOSER_PANDOC) c_type=""		c_base=""		c_list="$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)"	|| $(TRUE)
	@$(call $(TESTING)-run,,,1) $(COMPOSER_PANDOC) c_type="$(TYPE_DEFAULT)"	c_base="$(OUT_MANUAL)"	c_list="$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)"	|| $(TRUE)
	@$(foreach FILE,LIST EXTN WILD BASE,\
		$(CP)	$(call $(TESTING)-pwd)/$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT) \
			$(call $(TESTING)-pwd)/$(OUT_README)$(.)$(FILE)$(if $(filter $(FILE),BASE),,$(COMPOSER_FILEEXT_DEFAULT)); \
	)
	@$(call $(TESTING)-$(COMPOSER_BASENAME)-init,$(TYPE_DEFAULT))
	@$(call $(TESTING)-$(COMPOSER_BASENAME)-init,json)
	#> margins
	@$(call $(TESTING)-run,,,1) c_margin= c_margin_top="1in" c_margin_bottom="2in" c_margin_left="3in" c_margin_right="4in" $(OUT_README).$(EXTN_LPDF)
	#> options
	@$(call $(TESTING)-run,,,1) c_options="--variable='$(TESTING)=$(DEBUGIT)'" $(CONFIGS)
	@$(call $(TESTING)-run,,,1) c_options="--variable='$(TESTING)=$(DEBUGIT)'" $(CLEANER) $(OUT_README).$(EXTN_DEFAULT)
	@$(call $(TESTING)-run,,,1) c_options="--variable=\"$(TESTING)=$(DEBUGIT)\"" $(CONFIGS)
	@$(call $(TESTING)-run,,,1) c_options="--variable=\"$(TESTING)=$(DEBUGIT)\"" $(CLEANER) $(OUT_README).$(EXTN_DEFAULT)
	@$(call $(TESTING)-run,,,1) c_options='--variable="$(TESTING)=$(DEBUGIT)"' $(CONFIGS)
	@$(call $(TESTING)-run,,,1) c_options='--variable="$(TESTING)=$(DEBUGIT)"' $(CLEANER) $(OUT_README).$(EXTN_DEFAULT)
	@$(call $(TESTING)-run,,,1) c_options='--variable='"'$(TESTING)=$(DEBUGIT)'" $(CONFIGS)
	@$(call $(TESTING)-run,,,1) c_options='--variable='"'$(TESTING)=$(DEBUGIT)'" $(CLEANER) $(OUT_README).$(EXTN_DEFAULT)
	#> values
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_TARGETS := $(PHANTOM) $(notdir $(call $(TESTING)-pwd))\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_SUBDIRS := $(PHANTOM) $(notdir $(call $(TESTING)-pwd))\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(call $(TESTING)-run) $(CONFIGS)
#>	@$(call $(TESTING)-run) $(DOITALL)-$(DOITALL)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_TARGETS := $(NOTHING) $(notdir $(call $(TESTING)-pwd))\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_SUBDIRS := $(NOTHING) $(notdir $(call $(TESTING)-pwd))\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(call $(TESTING)-run) $(CONFIGS)
	@$(call $(TESTING)-run) $(DOITALL)-$(DOITALL)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_TARGETS := $(NOTHING)-$(notdir $(call $(TESTING)-pwd))$(_)$(TARGETS)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_SUBDIRS := $(NOTHING)-$(notdir $(call $(TESTING)-pwd))$(_)$(SUBDIRS)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(call $(TESTING)-run) $(CONFIGS)
	@$(call $(TESTING)-run) $(DOITALL)-$(DOITALL)

override $(TESTING)-$(COMPOSER_BASENAME)-$(CONFIGS) = \
	$(if $(filter $(1),$(TYPE_DEFAULT)),\
		$(eval override TYPE := $(TYPE_DEFAULT)) \
		$(eval override EXTN := $(EXTN_DEFAULT)) \
	,\
		$(eval override TYPE := $(1)) \
		$(eval override EXTN := $(1)) \
	)

override $(TESTING)-$(COMPOSER_BASENAME)-init = \
	$(call $(TESTING)-$(COMPOSER_BASENAME)-$(CONFIGS),$(1)) \
	$(RM) $(call $(TESTING)-pwd)/*.$(EXTN); \
	$(ECHO) "override c_type := $(TYPE)\n" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
	$(call $(TESTING)-run,,,1) $(COMPOSER_PANDOC) c_base="$(OUT_README)$(_)LIST" c_list="$(OUT_README)$(.)LIST$(COMPOSER_FILEEXT_DEFAULT)"; \
	$(call $(TESTING)-run,,,1) $(COMPOSER_PANDOC) c_base="$(OUT_README)$(.)EXTN"; \
	$(call $(TESTING)-run,,,1) $(COMPOSER_PANDOC) c_base="$(OUT_README)$(.)BASE"; \
	$(call $(TESTING)-run,,,1) $(TARGETS); \
	$(ECHO) "override c_type := $(TYPE)\n" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
	$(call $(TESTING)-run,,,1) $(OUT_README)$(_)LIST.$(EXTN) c_list="$(OUT_README)$(.)LIST$(COMPOSER_FILEEXT_DEFAULT)"; \
	$(call $(TESTING)-run,,,1) $(OUT_README)$(.)EXTN.$(EXTN); \
	$(call $(TESTING)-run,,,1) $(OUT_README)$(.)BASE.$(EXTN); \
	$(call DO_HEREDOC,$(TESTING)-$(COMPOSER_BASENAME)-$(COMPOSER_SETTINGS)) >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
	$(call $(TESTING)-run,,,1) $(OUT_README)$(_)LIST.$(EXTN); \
	$(call $(TESTING)-run,,,1) $(OUT_README)$(.)EXTN.$(EXTN); \
	$(call $(TESTING)-run,,,1) $(OUT_README)$(.)WILD.$(EXTN); \
	$(call $(TESTING)-run,,,1) $(TARGETS); \
	$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
	$(RM) $(call $(TESTING)-pwd)/*.$(EXTN); \

override define $(TESTING)-$(COMPOSER_BASENAME)-$(COMPOSER_SETTINGS) =
override COMPOSER_TARGETS				:= $(PHANTOM) $(OUT_README)$(_)LIST.$(EXTN)
override c_type						:= $(TYPE)
override $(OUT_README)$(_)LIST.$(EXTN)$(>)c_list	:= $(OUT_README)$(.)LIST$(COMPOSER_FILEEXT_DEFAULT)
override $(OUT_README)$(_)LIST.$(EXTN)			:= $(OUT_README)$(.)EXTN$(COMPOSER_FILEEXT_DEFAULT)
override $(OUT_README)$(_)LIST.*			:= $(OUT_README)$(.)WILD$(COMPOSER_FILEEXT_DEFAULT)
#>override $(OUT_README)$(.)EXTN.$(EXTN)$(>)c_list	:= $(OUT_README)$(.)LIST$(COMPOSER_FILEEXT_DEFAULT)
override $(OUT_README)$(.)EXTN.$(EXTN)			:= $(OUT_README)$(.)EXTN$(COMPOSER_FILEEXT_DEFAULT)
override $(OUT_README)$(.)EXTN.*			:= $(OUT_README)$(.)WILD$(COMPOSER_FILEEXT_DEFAULT)
#>override $(OUT_README)$(.)WILD.$(EXTN)$(>)c_list	:= $(OUT_README)$(.)LIST$(COMPOSER_FILEEXT_DEFAULT)
#>override $(OUT_README)$(.)WILD.$(EXTN)		:= $(OUT_README)$(.)EXTN$(COMPOSER_FILEEXT_DEFAULT)
override $(OUT_README)$(.)WILD.*			:= $(OUT_README)$(.)WILD$(COMPOSER_FILEEXT_DEFAULT)
endef

override $(TESTING)-$(COMPOSER_BASENAME)-done = \
	$(call $(TESTING)-$(COMPOSER_BASENAME)-$(CONFIGS),$(1)) \
	$(call NEWLINE) $(call $(TESTING)-count,2,\#$(MARKER).+$(OUT_README)[$(_)]LIST.$(EXTN)[$(>)]c_list); \
	$(call NEWLINE) $(call $(TESTING)-count,1,c_list := $(OUT_README).LIST$(COMPOSER_FILEEXT_DEFAULT).+$(OUT_README)[$(_)]LIST.$(EXTN)[$(>)]c_list); \
	$(call NEWLINE) $(call $(TESTING)-count,1,\#$(MARKER).+$(OUT_README)[$(.)]EXTN.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,2,\#$(MARKER).+$(OUT_README)[$(.)]WILD.[*]); \
	$(call NEWLINE) $(call $(TESTING)-count,0,\#$(MARKER).+$(OUT_README)[$(.)]BASE); \
	$(call NEWLINE) $(call $(TESTING)-count,3,^[[:space:]]*[0-9].+$(OUT_README)[$(_)]LIST.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,4,^[[:space:]]*[0-9].+$(OUT_README)[$(.)]EXTN.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,2,^[[:space:]]*[0-9].+$(OUT_README)[$(.)]WILD.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,2,^[[:space:]]*[0-9].+$(OUT_README)[$(.)]BASE.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,1,$(OUT_README)[$(_)]LIST.$(EXTN).+$(DIVIDE).+$(COMPOSER_PANDOC)); \
	$(call NEWLINE) $(call $(TESTING)-count,1,$(OUT_README)[$(.)]EXTN.$(EXTN).+$(DIVIDE).+$(COMPOSER_PANDOC)); \
	$(call NEWLINE) $(call $(TESTING)-count,0,$(OUT_README)[$(.)]WILD.$(EXTN).+$(DIVIDE).+$(COMPOSER_PANDOC)); \
	$(call NEWLINE) $(call $(TESTING)-count,1,$(OUT_README)[$(.)]BASE.$(EXTN).+$(DIVIDE).+$(COMPOSER_PANDOC)); \
	$(call NEWLINE) $(call $(TESTING)-count,5,MAKECMDGOALS.+$(OUT_README)[$(_)]LIST.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,5,MAKECMDGOALS.+$(OUT_README)[$(.)]EXTN.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,2,MAKECMDGOALS.+$(OUT_README)[$(.)]WILD.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,3,MAKECMDGOALS.+$(OUT_README)[$(.)]BASE.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,3,output[=].+$(OUT_README)[$(_)]LIST.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,3,output[=].+$(OUT_README)[$(.)]EXTN.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,1,output[=].+$(OUT_README)[$(.)]WILD.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,2,output[=].+$(OUT_README)[$(.)]BASE.$(EXTN)); \
	$(call NEWLINE) $(call $(TESTING)-count,0,Nothing to be done); \
	$(call NEWLINE) $(call $(TESTING)-count,0,is up to date); \

.PHONY: $(TESTING)-$(COMPOSER_BASENAME)-done
$(TESTING)-$(COMPOSER_BASENAME)-done:
	#> precedence
	@$(call $(TESTING)-count,1,MAKEJOBS.+100)
	@$(call $(TESTING)-count,1,MAKEJOBS.+10($(SED_ESCAPE_COLOR))?$$)
	#> input
	@$(call $(TESTING)-count,1,Creating.+$(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT).$(EXTN_DEFAULT))
	@$(call $(TESTING)-count,1,Creating.+$(OUT_LICENSE).$(EXTN_DEFAULT))
	@$(call $(TESTING)-count,3,c_type=[\"][\"])
	@$(call $(TESTING)-count,3,c_base=[\"][\"])
	@$(call $(TESTING)-count,3,c_list=[\"][\"])
	@$(call $(TESTING)-count,4,c_list_var=[\"][\"])
	@$(call $(TESTING)-count,1,output[=].+$(subst +,[+],$(OUT_MANUAL).$(EXTN_DEFAULT)))
	@$(call $(TESTING)-$(COMPOSER_BASENAME)-done,$(TYPE_DEFAULT))
	@$(call $(TESTING)-$(COMPOSER_BASENAME)-done,json)
	#> margins
	@$(call $(TESTING)-count,37,\|.+c_margin)
	@$(call $(TESTING)-count,1,\|.+c_margin_top.+1in)
	@$(call $(TESTING)-count,1,\|.+c_margin_bottom.+2in)
	@$(call $(TESTING)-count,1,\|.+c_margin_left.+3in)
	@$(call $(TESTING)-count,1,\|.+c_margin_right.+4in)
	#> options
	@$(call $(TESTING)-count,6,[\"]$(call /,$(TESTING),1)=$(call /,$(DEBUGIT),1)[\"])
	@$(call $(TESTING)-count,6,[']$(call /,$(TESTING),1)=$(call /,$(DEBUGIT),1)['])
	#> values
	@$(call $(TESTING)-count,1,COMPOSER_TARGETS.+$(PHANTOM).+$(OUT_README).$(EXTN_DEFAULT).+$(DIVIDE).+$(notdir $(call $(TESTING)-pwd)))
	@$(call $(TESTING)-count,1,COMPOSER_SUBDIRS.+$(PHANTOM).+artifacts.+$(DIVIDE).+$(notdir $(call $(TESTING)-pwd)))
	@$(call $(TESTING)-count,1,COMPOSER_TARGETS.+$(NOTHING)[^-]+$(notdir $(call $(TESTING)-pwd)))
	@$(call $(TESTING)-count,1,COMPOSER_SUBDIRS.+$(NOTHING)[^-]+$(notdir $(call $(TESTING)-pwd)))
	@$(call $(TESTING)-count,0,Processing.+$(DOITALL).+$(NOTHING).+$(NOTHING))
	@$(call $(TESTING)-count,0,Processing.+$(DOITALL).+$(NOTHING).+$(NOTHING))
	@$(call $(TESTING)-count,1,COMPOSER_TARGETS.+$(NOTHING)[-]$(notdir $(call $(TESTING)-pwd)))
	@$(call $(TESTING)-count,1,COMPOSER_SUBDIRS.+$(NOTHING)[-]$(notdir $(call $(TESTING)-pwd)))
	@$(call $(TESTING)-count,1,Processing.+$(DOITALL).+$(NOTHING).+$(notdir $(call $(TESTING)-pwd)).+$(TARGETS))
	@$(call $(TESTING)-count,1,Processing.+$(DOITALL).+$(NOTHING).+$(notdir $(call $(TESTING)-pwd)).+$(SUBDIRS))

########################################
### {{{3 $(TESTING)-$(TARGETS)
########################################

#> update: TYPE_TARGETS

.PHONY: $(TESTING)-$(TARGETS)
$(TESTING)-$(TARGETS): $(TESTING)-$(_)Think
$(TESTING)-$(TARGETS):
	@$(call $(TESTING)-$(HEADERS),\
		Test every combination of formats and formatting variables ,\
		\n\t * $(_H)Successful run $(DIVIDE) Manual review of output$(_D) \
	)
	@$(call $(TESTING)-mark)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-$(TARGETS)-init
$(TESTING)-$(TARGETS)-init:
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).*.[x0-9].[x0-9].*
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override c_list := $(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)\n"	>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_TARGETS :=\n"					>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
#>				$(call $(TESTING)-run) $(OUT_README).$(EXTN_$(TYPE)).$(TOC).$(LEVEL).$(EXTN_$(TYPE)) || $(TRUE)
	@$(foreach TYPE,$(TYPE_TARGETS_LIST),\
		$(foreach TOC,x 0 1 2 3 4 5 6,\
			$(foreach LEVEL,x 0 1 2 3 4 5 6,\
				$(ECHO) "override COMPOSER_TARGETS += $(OUT_README).$(EXTN_$(TYPE)).$(TOC).$(LEVEL).$(EXTN_$(TYPE))\n"			>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
				$(ECHO) "override $(OUT_README).$(EXTN_$(TYPE)).$(TOC).$(LEVEL).$(EXTN_$(TYPE))$(>)c_toc := $(subst x,,$(TOC))\n"	>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
				$(ECHO) "override $(OUT_README).$(EXTN_$(TYPE)).$(TOC).$(LEVEL).$(EXTN_$(TYPE))$(>)c_level := $(subst x,,$(LEVEL))\n"	>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
				$(call NEWLINE) \
			) \
		) \
	)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(MAKEFLAGS_NOFAIL) $(DOITALL) || $(TRUE)
	@$(LS) $(call $(TESTING)-pwd)/$(OUT_README).*.[x0-9].*

.PHONY: $(TESTING)-$(TARGETS)-done
$(TESTING)-$(TARGETS)-done:
	@$(foreach TYPE,$(TYPE_TARGETS_LIST),\
		$(eval override COUNT := 64) \
		$(call $(TESTING)-count,$(COUNT), $(subst /,[/],$(call $(TESTING)-pwd))[/]$(OUT_README)[.]$(EXTN_$(TYPE))[.][x0-9][.][x0-9][.]$(EXTN_$(TYPE))); \
		$(call NEWLINE) \
	)

########################################
### {{{3 $(TESTING)-$(INSTALL)-MAKEJOBS
########################################

#> $(INSTALL) > $(CLEANER) > $(DOITALL)

.PHONY: $(TESTING)-$(INSTALL)-MAKEJOBS
$(TESTING)-$(INSTALL)-MAKEJOBS: $(TESTING)-$(_)Think
$(TESTING)-$(INSTALL)-MAKEJOBS:
	@$(call $(TESTING)-$(HEADERS),\
		Test '$(_C)$(INSTALL)$(_D)' in an existing directory ,\
		\n\t * $(_H)Successful run $(DIVIDE) Manual review of output$(_D) \
		\n\t * Missing '$(_C)$(MAKEFILE)$(_D)' detection \
		\n\t * Ensure threading is working properly \
		\n\t * Test runs: \
		\n\t\t * Parallel '$(_C)$(INSTALL)-$(DOFORCE)$(_D)' $(_E)(from '$(TESTING)-load')$(_D) \
		\n\t\t * Parallel '$(_C)$(DOITALL)$(_D)' \
		\n\t\t * Parallel '$(_C)$(CLEANER)$(_D)' \
		\n\t\t * Linear '$(_C)$(INSTALL)$(_D)' \
		\n\t\t * Linear '$(_C)$(DOITALL)$(_D)' \
		\n\t\t * Linear '$(_C)$(CLEANER)$(_D)' \
	)
	@$(call $(TESTING)-load)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-$(INSTALL)-MAKEJOBS-init
$(TESTING)-$(INSTALL)-MAKEJOBS-init:
	@$(RM) $(call $(TESTING)-pwd)/data/*/$(MAKEFILE)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(DOITALL)-$(DOITALL)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(CLEANER)-$(DOITALL)
	@$(call $(TESTING)-run) $(INSTALL)-$(DOITALL)
	@$(call $(TESTING)-run) $(DOITALL)-$(DOITALL)
	@$(call $(TESTING)-run) $(CLEANER)-$(DOITALL)

.PHONY: $(TESTING)-$(INSTALL)-MAKEJOBS-done
$(TESTING)-$(INSTALL)-MAKEJOBS-done:
	@$(call $(TESTING)-find,Processing.+$(DOITALL).+$(NOTHING).+$(MAKEFILE))
	@$(call $(TESTING)-find,Processing.+$(CLEANER).+$(NOTHING).+$(MAKEFILE))

########################################
### {{{3 $(TESTING)-$(COMPOSER_RECURSIVE)
########################################

#> $(EXPORTS) > $(PUBLISH) > $(INSTALL) > $(CLEANER) > $(DOITALL)

#> update: COMPOSER_RECURSIVE

.PHONY: $(TESTING)-COMPOSER_RECURSIVE
$(TESTING)-COMPOSER_RECURSIVE: $(TESTING)-$(_)Think
$(TESTING)-COMPOSER_RECURSIVE:
	@$(call $(TESTING)-$(HEADERS),\
		Test recursive targets behavior: \
			$(wordlist 2,$(COMPOSER_MAXLIST),$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
				/ '$(_C)$(RECURSIVE)$(_D)' \
			)) ,\
		\n\t * $(_H)Successful run $(DIVIDE) Manual review of output$(_D) \
		\n\t * Creation / export / deletion of files \
		\n\t * Verify user-defined targets $(_E)(also with parallel execution)$(_D): \
		$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
			\n\t\t * '$(_N)*$(_C)-$(RECURSIVE)$(_D)' \
		) \
		\n\t * Empty '$(_C)COMPOSER_TARGETS$(_D)' detection \
	)
	@$(call $(TESTING)-load)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-COMPOSER_RECURSIVE-init
$(TESTING)-COMPOSER_RECURSIVE-init:
	@$(ECHO) "override COMPOSER_KEEPING :=\n"		>$(call $(TESTING)-pwd)/doc/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_IGNORES := *\n"		>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(ECHO) "ifneq (\$$(COMPOSER_CURDIR),)\n"		>>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
		$(foreach NUM,1 2 3 4 5 6 7 8 9,\
			{ \
				$(ECHO) '\n'; \
				$(ECHO) '.PHONY: $(call /,$(TESTING))-$(NUM)-$(RECURSIVE)\n'; \
				$(ECHO) '$(call /,$(TESTING))-$(NUM)-$(RECURSIVE):\n'; \
				$(ECHO) '\t@$$(PRINT) "$$(@): $$(CURDIR)"\n'; \
			} \
				>>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS); \
			$(call NEWLINE) \
		) \
	)
	@$(ECHO) "\n"		>>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(ECHO) "endif\n"	>>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(foreach FILE,\
		$(CONFIGS) \
		$(TARGETS) \
		$(COMPOSER_RECURSIVE) \
		,\
		$(call $(TESTING)-run) \
			COMPOSER_KEEPING= \
			COMPOSER_TARGETS="$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),$(call /,$(TESTING))-1-$(RECURSIVE))" \
			COMPOSER_SUBDIRS="$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),$(call /,$(TESTING))-1-$(RECURSIVE))" \
			COMPOSER_EXPORTS="$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),$(call /,$(TESTING))-1-$(RECURSIVE))" \
			$(FILE)-$(DOITALL); \
			$(call NEWLINE) \
	)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(INSTALL)-$(DOITALL)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(PUBLISH)-$(DOITALL)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(CLEANER)-$(DOITALL)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(DOITALL)-$(DOITALL)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(EXPORTS)-$(DOITALL)

.PHONY: $(TESTING)-COMPOSER_RECURSIVE-done
$(TESTING)-COMPOSER_RECURSIVE-done:
	@$(call $(TESTING)-count,2,Creating.+changelog.html)
	@$(call $(TESTING)-count,2,Creating.+getting-started.html)
	@$(call $(TESTING)-count,1,Removing.+changelog.html)
	@$(call $(TESTING)-count,1,Removing.+getting-started.html)
	@$(call $(TESTING)-count,0,changelog.html.+$(DIVIDE).+changelog.md)
	@$(call $(TESTING)-count,1,COMPOSER_TARGETS.*[[].*$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),$(call /,$(TESTING))-1-$(RECURSIVE)).*[]])
	@$(call $(TESTING)-count,1,COMPOSER_SUBDIRS.*[[].*$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),$(call /,$(TESTING))-1-$(RECURSIVE)).*[]])
	@$(call $(TESTING)-count,1,COMPOSER_EXPORTS.*[[].*$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),$(call /,$(TESTING))-1-$(RECURSIVE)).*[]])
	@$(call $(TESTING)-count,4,Processing.+[[]($(SED_ESCAPE_COLOR))?$(CLEANER)($(SED_ESCAPE_COLOR))?[]].+$(COMPOSER_LOGFILE_DEFAULT))
	@$(call $(TESTING)-count,85,Processing.+[[]($(SED_ESCAPE_COLOR))?$(CLEANER)($(SED_ESCAPE_COLOR))?[]].+$(notdir $(COMPOSER_TMP)))
	@$(call $(TESTING)-count,8,$(EXPORTS).+$(notdir $(word 1,$(RSYNC))))
	@$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
		$(if $(filter $(RECURSIVE),$(EXPORTS)),\
		$(call $(TESTING)-count,1,Processing.+[(]($(SED_ESCAPE_COLOR))?$(RECURSIVE)($(SED_ESCAPE_COLOR))?[)].+$(NOTHING).+$(EXPORTS));	,\
		$(if $(filter $(RECURSIVE),$(INSTALL)),\
		$(call $(TESTING)-count,0,Processing.+[(]($(SED_ESCAPE_COLOR))?$(RECURSIVE)($(SED_ESCAPE_COLOR))?[)].+$(NOTHING).+$(TARGETS))	$(call NEWLINE) ,\
		$(call $(TESTING)-count,1,Processing.+[(]($(SED_ESCAPE_COLOR))?$(RECURSIVE)($(SED_ESCAPE_COLOR))?[)].+$(NOTHING).+$(TARGETS))	$(call NEWLINE) )) \
		$(call $(TESTING)-count,2,Processing.+[(]($(SED_ESCAPE_COLOR))?$(RECURSIVE)($(SED_ESCAPE_COLOR))?[)].+$(NOTHING).+$(SUBDIRS))	$(call NEWLINE) \
		$(call $(TESTING)-count,5,$(call /,$(TESTING))-1-$(RECURSIVE));									$(call NEWLINE) \
	)
	@$(TABLE_M2) "$(_H)$(MARKER) Directories" \
		"$(_C)$$( \
			$(FIND) $(call $(TESTING)-pwd) \
			\( -path "$(call $(TESTING)-pwd)/*/$(notdir $(COMPOSER_TMP))" -prune \) \
			-o \( -path "$(call $(TESTING)-pwd)/$(notdir $(COMPOSER_EXPORT_DEFAULT))" -prune \) \
			-o \( -path "$(call $(TESTING)-pwd)/.github" -prune \) \
			-o -type d -print \
			| $(WC) \
		)$(_D) - $(_C)$$( \
			$(FIND) $(call $(TESTING)-pwd)/data \
			\( -path "$(call $(TESTING)-pwd)/*/$(notdir $(COMPOSER_TMP))" -prune \) \
			-o -type d -print \
			| $(WC) \
		)$(_D) - $(_C)$$( \
			$(FIND) $(call $(TESTING)-pwd)/doc \
			\( -path "$(call $(TESTING)-pwd)/*/$(notdir $(COMPOSER_TMP))" -prune \) \
			-o -type d -print \
			| $(WC) \
		)"

########################################
### {{{3 $(TESTING)-COMPOSER_INCLUDE
########################################

.PHONY: $(TESTING)-COMPOSER_INCLUDE
$(TESTING)-COMPOSER_INCLUDE: $(TESTING)-$(_)Think
$(TESTING)-COMPOSER_INCLUDE:
	@$(call $(TESTING)-$(HEADERS),\
		Validate '$(_C)COMPOSER_INCLUDE$(_D)' behavior ,\
		\n\t * Use '$(_C)COMPOSER_DEPENDS$(_D)' in '$(_C)$(COMPOSER_SETTINGS)$(_D)' \
		\n\t * One run each with '$(_C)COMPOSER_INCLUDE$(_D)' enabled and disabled: \
		\n\t\t * All files in place \
		\n\t\t * Remove from '$(_C)$(notdir $(call $(TESTING)-pwd))$(_D)' \
		\n\t\t * Remove from '$(_C)$(notdir $(call $(TESTING)-pwd,/))$(_D)' \
		\n\t\t * Remove from '$(_C)$(notdir $(call $(TESTING)-pwd,$(COMPOSER_CMS)))$(_D)' \
		\n\t * Verify '$(_C)$(COMPOSER_YML)$(_D)' and '$(_C)$(COMPOSER_CSS)$(_D)' in parallel \
		\n\t * Ensure $(PANDOC_NAME) precedence $(_E)(using 'title-prefix' and 'css')$(_D) \
		\n\t * Check '$(_C)COMPOSER_CURDIR$(_D)' variable \
	)
	@$(call $(TESTING)-mark)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
#>	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-COMPOSER_INCLUDE-init
$(TESTING)-COMPOSER_INCLUDE-init:
	@$(call $(TESTING)-make)
	@$(call $(TESTING)-COMPOSER_INCLUDE-init,1)
	@$(call $(TESTING)-COMPOSER_INCLUDE-init)

override $(TESTING)-COMPOSER_INCLUDE-init = \
	$(PRINT) "$(_F)$(MARKER) COMPOSER_INCLUDE [$(1)]"; \
	$(foreach FILE,\
		$(realpath $(call $(TESTING)-pwd,$(COMPOSER_CMS))) \
		$(realpath $(call $(TESTING)-pwd,/)) \
		$(realpath $(call $(TESTING)-pwd)) \
		,\
		$(ECHO) "override COMPOSER_DEPENDS := $(subst /,-,$(FILE))\n"			>$(FILE)/$(COMPOSER_SETTINGS); \
		$(call DO_HEREDOC,$(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_YML),,$(FILE))		>$(FILE)/$(COMPOSER_YML); \
		$(call DO_HEREDOC,$(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_CSS),,$(FILE))		>$(FILE)/$(COMPOSER_CSS); \
	) \
	$(call DO_HEREDOC,$(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_SETTINGS)-/)			>>$(call $(TESTING)-pwd,/)/$(COMPOSER_SETTINGS); \
	$(call DO_HEREDOC,$(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_SETTINGS),,$(1))		>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
	$(foreach FILE,.defaults .variables .options,\
		$(call DO_HEREDOC,$(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_CSS),,$(FILE))		>$(call $(TESTING)-pwd)/$(FILE).css; \
	) \
	$(foreach FILE,\
		$(call $(TESTING)-pwd) \
		$(call $(TESTING)-pwd,/) \
		$(call $(TESTING)-pwd,$(COMPOSER_CMS)) \
		$(call $(TESTING)-pwd) \
		,\
		$(call $(TESTING)-COMPOSER_INCLUDE-init-run,$(FILE)); \
	) \
	$(eval override FILE := $(call $(TESTING)-pwd)) \
		$(call DO_HEREDOC,$(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_SETTINGS),,$(1))	>$(FILE)/$(COMPOSER_SETTINGS); \
		$(call DO_HEREDOC,$(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_YML),,$(FILE))		>$(FILE)/$(COMPOSER_YML); \
		$(SED) -i -e "/title-prefix/d" -e "/css/d"					$(FILE)/$(COMPOSER_SETTINGS); \
		$(SED) -i "/variables/d"							$(FILE)/$(COMPOSER_YML); \
		$(call $(TESTING)-COMPOSER_INCLUDE-init-run,$(FILE)); \
	$(call $(TESTING)-run,/) $(CONFIGS) | $(SED) -n "/COMPOSER_CURDIR/p"; \
	$(RM) $(call $(TESTING)-pwd,/)/$(COMPOSER_SETTINGS)

override $(TESTING)-COMPOSER_INCLUDE-init-run = \
	$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_HTML); \
	$(call $(TESTING)-run,,,1) $(OUT_README).$(EXTN_HTML); \
	$(SED) -n \
		-e "/<title>/p" \
		-e "/<!-- css/p" \
		$(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_HTML); \
	$(SED) -i "/COMPOSER_DEPENDS/d"	$(1)/$(COMPOSER_SETTINGS); \
	$(RM)				$(1)/$(COMPOSER_YML); \
	$(RM)				$(1)/$(COMPOSER_CSS)

override define $(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_SETTINGS)-/ =
ifneq ($$(COMPOSER_CURDIR),)
$$(info #COMPOSER_CURDIR)
endif
endef

override define $(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_SETTINGS) =
override COMPOSER_INCLUDE := $(1)
override c_options := \\
	--title-prefix=".options" \\
	--css="$(call $(TESTING)-pwd)/.options.css"
endef

override define $(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_YML) =
title-prefix: ".defaults"
css: "$(call $(TESTING)-pwd)/.defaults.css"
variables:
  title-prefix: ".variables"
  css: "$(call $(TESTING)-pwd)/.variables.css"
metadata:
  title: "$(1)"
endef

override define $(TESTING)-COMPOSER_INCLUDE-$(COMPOSER_CSS) =
<!-- css: $(1) -->
endef

.PHONY: $(TESTING)-COMPOSER_INCLUDE-done
$(TESTING)-COMPOSER_INCLUDE-done:
	#> $(call $(TESTING)-pwd)
	@$(call $(TESTING)-count,2,COMPOSER_DEPENDS.+$(strip	$(subst /,[-],$(realpath $(call $(TESTING)-pwd)))($(SED_ESCAPE_COLOR))?$$))
	@$(call $(TESTING)-count,2,^[^<]+<title>.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd)))[<]))
	@$(call $(TESTING)-count,2,^<!-- css.+$(strip		$(subst /,[/],$(realpath $(call $(TESTING)-pwd)))[[:space:]]))
	@$(call $(TESTING)-count,4,^[^|]+--defaults=.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd))/$(COMPOSER_YML))))
	@$(call $(TESTING)-count,2,^[^|]+--css=.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd))/$(COMPOSER_CSS))))
	#> $(call $(TESTING)-pwd,/)
	@$(call $(TESTING)-count,1,COMPOSER_DEPENDS.+$(strip	$(subst /,[-],$(realpath $(call $(TESTING)-pwd,/)))($(SED_ESCAPE_COLOR))?$$))
	@$(call $(TESTING)-count,1,^[^<]+<title>.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd,/)))[<]))
	@$(call $(TESTING)-count,2,^<!-- css.+$(strip		$(subst /,[/],$(realpath $(call $(TESTING)-pwd,/)))[[:space:]]))
	@$(call $(TESTING)-count,2,^[^|]+--defaults=.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd,/))/$(COMPOSER_YML))))
	@$(call $(TESTING)-count,2,^[^|]+--css=.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd,/))/$(COMPOSER_CSS))))
	#> $(call $(TESTING)-pwd,$(COMPOSER_CMS))
	@$(call $(TESTING)-count,3,COMPOSER_DEPENDS.+$(strip	$(subst /,[-],$(realpath $(call $(TESTING)-pwd,$(COMPOSER_CMS))))($(SED_ESCAPE_COLOR))?$$))
	@$(call $(TESTING)-count,3,^[^<]+<title>.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd,$(COMPOSER_CMS))))[<]))
	@$(call $(TESTING)-count,6,^<!-- css.+$(strip		$(subst /,[/],$(realpath $(call $(TESTING)-pwd,$(COMPOSER_CMS))))[[:space:]]))
	@$(call $(TESTING)-count,6,^[^|]+--defaults=.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd,$(COMPOSER_CMS)))/$(COMPOSER_YML))))
	@$(call $(TESTING)-count,6,^[^|]+--css=.+$(strip	$(subst /,[/],$(realpath $(call $(TESTING)-pwd,$(COMPOSER_CMS)))/$(COMPOSER_CSS))))
	#> $(CONFIGS)
	@$(call $(TESTING)-count,4,COMPOSER_DEPENDS.+$(strip	$(MARKER)($(SED_ESCAPE_COLOR))?$$))
	@$(call $(TESTING)-count,2,^[#]COMPOSER_CURDIR)
	#> validation
	@$(call $(TESTING)-count,10,COMPOSER_DEPENDS)
	@$(call $(TESTING)-count,10,^[^<]+<title>)
	@$(call $(TESTING)-count,36,^<!-- css:)
	@$(call $(TESTING)-count,12,^<!-- css: .defaults)
	@$(call $(TESTING)-count,6,^<!-- css: .variables)
	@$(call $(TESTING)-count,8,^<!-- css: .options)
	@$(call $(TESTING)-count,10,^<!-- css: $(subst /,[/],$(realpath $(call $(TESTING)-pwd,/))))
	@$(call $(TESTING)-count,12,^[^|]+--defaults=)
#>	@$(call $(TESTING)-count,40,^[^|]+--css=)
	@$(call $(TESTING)-count,38,^[^|]+--css=)
	@$(call $(TESTING)-count,10,^[^|]+--css=.+[/]$(notdir $(WATERCSS_CSS_ALT)))
	@$(call $(TESTING)-count,10,^[^|]+--css=.+[/]$(notdir $(CUSTOM_HTML_CSS)))
	@$(call $(TESTING)-count,10,^[^|]+--css=.+[/]$(notdir $(COMPOSER_CSS)))
	@$(call $(TESTING)-count,10,^[^|]+--css=.+[/]$(notdir $(call $(TESTING)-pwd)))
	@$(call $(TESTING)-count,10,^[^|]+--output=)
	@$(call $(TESTING)-count,2,<title>.+$(COMPOSER_HEADLINE)[<])
	@$(call $(TESTING)-count,2,<title>[.]defaults[[:space:]])
	@$(call $(TESTING)-count,0,<title>[.]variables[[:space:]])
	@$(call $(TESTING)-count,6,<title>[.]variables[.]options[[:space:]])
	@$(call $(TESTING)-count,2,<title>[.]options[[:space:]])
	@$(call $(TESTING)-find,^(($(SED_ESCAPE_COLOR)$(SED_ESCAPE_COLOR))?$(MARKER)[ ]COMPOSER_INCLUDE|[^<]+<title>|<!-- css:))

########################################
### {{{3 $(TESTING)-COMPOSER_DEPENDS
########################################

.PHONY: $(TESTING)-COMPOSER_DEPENDS
$(TESTING)-COMPOSER_DEPENDS: $(TESTING)-$(_)Think
$(TESTING)-COMPOSER_DEPENDS:
	@$(call $(TESTING)-$(HEADERS),\
		Validate '$(_C)COMPOSER_DEPENDS$(_D)' behavior ,\
		\n\t * $(_H)Successful run $(DIVIDE) Manual review of output$(_D) \
		\n\t * Reverse '$(_C)COMPOSER_TARGETS$(_D)' and '$(_C)COMPOSER_SUBDIRS$(_D)' processing \
		\n\t * Manual '$(_C)$(DOITALL)-$(DOITALL)$(_D)' dependencies $(_E)('templates' before 'docx')$(_D) \
		\n\t * Manual '$(_C)$(DOITALL)$(_D)' dependencies $(_E)('$(OUT_README).$(EXTN_DEFAULT)' before '$(OUT_LICENSE).$(EXTN_DEFAULT)')$(_D) \
	)
	@$(call $(TESTING)-load)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-COMPOSER_DEPENDS-init
$(TESTING)-COMPOSER_DEPENDS-init:
	@$(RM) $(call $(TESTING)-pwd)/data/*$(COMPOSER_FILEEXT_DEFAULT)
	@$(RM) $(call $(TESTING)-pwd)/data/*.$(EXTN_DEFAULT)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/data/$(OUT_README)$(COMPOSER_FILEEXT_DEFAULT)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/data/$(OUT_LICENSE)$(COMPOSER_FILEEXT_DEFAULT)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_DEPENDS := 1\n"					>>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(ECHO) "$(OUT_LICENSE).$(EXTN_DEFAULT): $(OUT_README).$(EXTN_DEFAULT)\n"	>>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(ECHO) "$(DOITALL)-$(SUBDIRS)-odt: $(DOITALL)-$(SUBDIRS)-templates\n"		>>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(ECHO) "$(sort \
		$(filter-out $(DOITALL)-$(SUBDIRS)-odt,\
		$(filter-out $(DOITALL)-$(SUBDIRS)-templates,\
		$(addprefix $(DOITALL)-$(SUBDIRS)-,\
		$(notdir \
		$(patsubst %/.,%,$(wildcard $(addsuffix /.,$(call $(TESTING)-pwd)/data/*))) \
		))))): $(DOITALL)-$(SUBDIRS)-odt\n" \
											>>$(call $(TESTING)-pwd)/data/$(COMPOSER_SETTINGS)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(DOITALL)-$(DOITALL)

.PHONY: $(TESTING)-COMPOSER_DEPENDS-done
$(TESTING)-COMPOSER_DEPENDS-done:
	@$(call $(TESTING)-find,$(subst .,[.],$(EXPAND))[/]data)

########################################
### {{{3 $(TESTING)-COMPOSER_MAXLIST
########################################

#> $(CONFIGS) > $(TARGETS) > $(EXPORTS) > $(PUBLISH) > $(INSTALL) > $(CLEANER) > $(DOITALL)

#> update: COMPOSER_MAXLIST
#> update: COMPOSER_RECURSIVE

override $(TESTING)-COMPOSER_MAXLIST-files	:= 1000
override $(TESTING)-COMPOSER_MAXLIST-runs	:= $(if $(or $(COMPOSER_DEBUGIT),$(wildcard $(call $(TESTING)-pwd,$(call /,$(TESTING))-COMPOSER_MAXLIST)/.$(DEBUGIT))),8,22)
override $(TESTING)-COMPOSER_MAXLIST-target	:= $(if $(or $(COMPOSER_DEBUGIT),$(wildcard $(call $(TESTING)-pwd,$(call /,$(TESTING))-COMPOSER_MAXLIST)/.$(DEBUGIT))),8,0)
override $(TESTING)-COMPOSER_MAXLIST-yml	:= $(if $(or $(COMPOSER_DEBUGIT),$(wildcard $(call $(TESTING)-pwd,$(call /,$(TESTING))-COMPOSER_MAXLIST)/.$(DEBUGIT))),9,13)
override $(TESTING)-COMPOSER_MAXLIST-append	:= $(if $(or $(COMPOSER_DEBUGIT),$(wildcard $(call $(TESTING)-pwd,$(call /,$(TESTING))-COMPOSER_MAXLIST)/.$(DEBUGIT))),$(NULL) $(EXPAND))

.PHONY: $(TESTING)-COMPOSER_MAXLIST
$(TESTING)-COMPOSER_MAXLIST: $(TESTING)-$(_)Think
$(TESTING)-COMPOSER_MAXLIST:
	@$(call $(TESTING)-$(HEADERS),\
		Measure processing capacity with a large directory \
		\n\t $(_N)$(MARKER) For performance testing and fun$(_D) \
		\n\t $(_N)$(MARKER) Tool to determine appropriate '$(_C)COMPOSER_MAXLIST$(_N)' value for system$(_D) \
		,\
		\n\t * $(_H)Successful run $(DIVIDE) Manual review of output$(_D) \
		\n\t * Test runs: \
		\n\t\t * '$(_C)$(CONFIGS)$(_D)' \
		\n\t\t * '$(_C)$(INSTALL)-$(DOITALL)$(_D)' \
		\n\t\t * '$(_C)$(DOITALL)-$(DOITALL)$(_D)' \
		\n\t\t * '$(_C)$(PUBLISH)-$(DOITALL)$(_D)' \
		\n\t\t * '$(_C)$(TARGETS)$(_D)' \
		\n\t\t * '$(_C)$(EXPORTS)-$(DOITALL)$(_D)' \
		\n\t\t * '$(_C)$(CLEANER)-$(DOITALL)$(_D)' \
	)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-COMPOSER_MAXLIST-init
$(TESTING)-COMPOSER_MAXLIST-init:
	@$(foreach FILE,\
		$(notdir $(COMPOSER_EXPORT_DEFAULT)) \
		$(notdir $(COMPOSER_LOGFILE_DEFAULT)) \
		$(notdir $(COMPOSER_TMP)) \
		$(OUT_README).* \
		$(SUBDIRS).* \
		,\
		$(call FIND_TIME,$(call $(TESTING)-pwd),,$(FILE)) \
			| while read -r FILE; do \
				$(RM) --recursive $${FILE}; \
			done \
		$(call NEWLINE) \
	)
	@$(RM) $(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(RM) $(call $(TESTING)-pwd)/$(COMPOSER_YML)
	@time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) \
		COMPOSER_MAXLIST="1" \
		COMPOSER_TARGETS="1 2 3" \
		COMPOSER_SUBDIRS="1 2 3" \
		COMPOSER_EXPORTS="1 2 3" \
		COMPOSER_IGNORES="A B C" \
		$(TARGETS)
	@$(call DO_HEREDOC,$(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_SETTINGS))	>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(call DO_HEREDOC,$(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_YML))		>$(call $(TESTING)-pwd)/$(COMPOSER_YML)
	@$(MKDIR) $(call $(TESTING)-pwd)/$(notdir $(COMPOSER_TMP))
	@RUN="1"; while [ "$${RUN}" -le "$($(TESTING)-COMPOSER_MAXLIST-runs)" ]; do \
		$(LINERULE); \
		$(PRINT) "$(_F)$(MARKER) $${RUN}"; \
		NUM="0"; while [ "$${NUM}" -lt "$($(TESTING)-COMPOSER_MAXLIST-files)" ]; do \
			$(call DO_HEREDOC,$(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_SETTINGS)-$(CONFIGS),,RUN$(TOKEN)NUM) >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
			if [ "$${RUN}" -le "$($(TESTING)-COMPOSER_MAXLIST-target)" ]; then \
				$(call DO_HEREDOC,$(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_SETTINGS)-$(TARGETS),,RUN$(TOKEN)NUM) >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
			fi; \
			$(SED) -i -e "s|RUN|$${RUN}|g" -e "s|NUM|$${NUM}|g" $(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
			if [ "$${RUN}" -le "$($(TESTING)-COMPOSER_MAXLIST-yml)" ]; then \
				$(ECHO) "    - \"$${RUN}-$${NUM}$($(TESTING)-COMPOSER_MAXLIST-append)\"\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_YML); \
			fi; \
			$(ECHO) "" >$(call $(TESTING)-pwd)/$(notdir $(COMPOSER_TMP))/$(CLEANER).$${RUN}.$${NUM}; \
			$(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-title,1) >$(call $(TESTING)-pwd)/$(OUT_README).$${RUN}.$${NUM}$(COMPOSER_FILEEXT_DEFAULT); \
			$(MKDIR) $(call $(TESTING)-pwd)/$(SUBDIRS).$${RUN}.$${NUM} >/dev/null; \
			$(call DO_HEREDOC,$(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_SETTINGS)-$(SUBDIRS)) >>$(call $(TESTING)-pwd)/$(SUBDIRS).$${RUN}.$${NUM}/$(COMPOSER_SETTINGS); \
			$(ECHO) "."; \
			NUM="$$($(EXPR) $${NUM} + 1)"; \
		done; \
		$(ENDOLINE); \
		$(ECHO) "$(_F)$(MARKER) ";	$(call FIND_TIME,$(call $(TESTING)-pwd),,$(OUT_README).*$(COMPOSER_FILEEXT_DEFAULT))		| $(WC) | $(TR) '\n' '\0'; \
		$(ECHO) " $(DIVIDE) ";		$(SED) -n "/[-]$(DOITALL)[:]$$/p" $(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)			| $(WC) | $(TR) '\n' '\0'; \
		$(ECHO) " $(DIVIDE) ";		$(YQ_READ) ".variables.maxlist"	$(call $(TESTING)-pwd)/$(COMPOSER_YML) | $(YQ_WRITE_OUT)	| $(WC) | $(TR) '\n' '\0'; \
		$(ENDOLINE); \
		time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(CONFIGS); \
		time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(INSTALL)-$(DOITALL); \
		time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(DOITALL)-$(DOITALL); \
		time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(PUBLISH)-$(DOITALL); \
		time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(TARGETS); \
		RUN="$$($(EXPR) $${RUN} + 1)"; \
	done
	@time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(EXPORTS)-$(DOITALL)
	@$(call FIND_TIME,$(call $(TESTING)-pwd)/$(notdir $(COMPOSER_EXPORT_DEFAULT)))
	@$(call FIND_TIME,$(call $(TESTING)-pwd)/$(notdir $(COMPOSER_TMP)))
	@time $(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(CLEANER)-$(DOITALL)

override define $(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_SETTINGS) =
override COMPOSER_TARGETS :=
override COMPOSER_SUBDIRS :=
override COMPOSER_EXPORTS :=
override c_css := $(SPECIAL_VAL)
endef

override define $(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_SETTINGS)-$(CONFIGS) =
$(NULL)
ifneq ($$(COMPOSER_CURDIR),)
override COMPOSER_TARGETS += $(OUT_README).$(word 1,$(subst $(TOKEN), ,$(1))).$(word 2,$(subst $(TOKEN), ,$(1))).$(EXTN_DEFAULT)
override COMPOSER_SUBDIRS +=    $(SUBDIRS).$(word 1,$(subst $(TOKEN), ,$(1))).$(word 2,$(subst $(TOKEN), ,$(1)))
override COMPOSER_EXPORTS += $(OUT_README).$(word 1,$(subst $(TOKEN), ,$(1))).$(word 2,$(subst $(TOKEN), ,$(1))).$(EXTN_DEFAULT)
endif
endef

override define $(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_SETTINGS)-$(TARGETS) =
ifneq ($$(COMPOSER_CURDIR),)
.PHONY: \\
$(strip $(foreach RECURSIVE,$(COMPOSER_RECURSIVE), $(word 1,$(subst $(TOKEN), ,$(1)))-$(word 2,$(subst $(TOKEN), ,$(1)))-$(RECURSIVE)))
$(strip $(foreach RECURSIVE,$(COMPOSER_RECURSIVE), $(word 1,$(subst $(TOKEN), ,$(1)))-$(word 2,$(subst $(TOKEN), ,$(1)))-$(RECURSIVE))):
	@$$(ECHO) "$$(@)-$(TARGETS)\\n"
endif
endef

override define $(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_SETTINGS)-$(SUBDIRS) =
override COMPOSER_INCLUDE :=
endef

override define $(TESTING)-COMPOSER_MAXLIST-$(COMPOSER_YML) =
variables:
  $(PUBLISH)-library:
    folder:
      name:		$(LIBRARY_FOLDER_ALT)
      auto_update:	$(LIBRARY_AUTO_UPDATE_ALT)
  maxlist:
endef

.PHONY: $(TESTING)-COMPOSER_MAXLIST-done
$(TESTING)-COMPOSER_MAXLIST-done:
ifneq ($(COMPOSER_DEBUGIT),)
	@$(call PROCPS_TESTING)
	@$(SED) -n "/$(MARKER) [0-9]+..$(DIVIDE)/p" $(call $(TESTING)-log,,init)
	@$(LINERULE)
endif
	@$(eval override $(TESTING)-COMPOSER_MAXLIST-count := $(shell \
		$(EXPR) $($(TESTING)-COMPOSER_MAXLIST-runs) \* $($(TESTING)-COMPOSER_MAXLIST-files) \
	))
	@$(eval override $(TESTING)-COMPOSER_MAXLIST-total := $(shell \
		CNT="0"; \
		RUN="1"; while [ "$${RUN}" -le "$($(TESTING)-COMPOSER_MAXLIST-runs)" ]; do \
			CNT="$$($(EXPR) $${CNT} + \( $${RUN} \* $($(TESTING)-COMPOSER_MAXLIST-files) \))"; \
			RUN="$$($(EXPR) $${RUN} + 1)"; \
		done; \
		$(ECHO) "$${CNT}"; \
	))
	@$(eval override $(TESTING)-COMPOSER_MAXLIST-tgtcnt := $(shell \
		$(EXPR) $($(TESTING)-COMPOSER_MAXLIST-target) \* $($(TESTING)-COMPOSER_MAXLIST-files) \
	))
	@$(eval override $(TESTING)-COMPOSER_MAXLIST-tgtttl := $(shell \
		CNT="0"; \
		RUN="1"; while [ "$${RUN}" -le "$($(TESTING)-COMPOSER_MAXLIST-runs)" ]; do \
			if [ "$${RUN}" -le "$($(TESTING)-COMPOSER_MAXLIST-target)" ]; then \
				CNT="$$($(EXPR) $${CNT} + \( $${RUN} \* $($(TESTING)-COMPOSER_MAXLIST-files) \))"; \
			else	CNT="$$($(EXPR) $${CNT} + \( $($(TESTING)-COMPOSER_MAXLIST-target) \* $($(TESTING)-COMPOSER_MAXLIST-files) \))" || $(TRUE); \
			fi; \
			RUN="$$($(EXPR) $${RUN} + 1)"; \
		done; \
		$(ECHO) "$${CNT}"; \
	))
	@$(eval override $(TESTING)-COMPOSER_MAXLIST-ymlcnt := $(shell \
		CNT="0"; \
		RUN="1"; while [ "$${RUN}" -le "$($(TESTING)-COMPOSER_MAXLIST-runs)" ]; do \
			if [ "$${RUN}" -le "$($(TESTING)-COMPOSER_MAXLIST-yml)" ]; then \
				CNT="$$($(EXPR) $${CNT} + \( $${RUN} \* $($(TESTING)-COMPOSER_MAXLIST-files) \))"; \
			else	CNT="$$($(EXPR) $${CNT} + \( $($(TESTING)-COMPOSER_MAXLIST-yml) \* $($(TESTING)-COMPOSER_MAXLIST-files) \))" || $(TRUE); \
			fi; \
			RUN="$$($(EXPR) $${RUN} + 1)"; \
		done; \
		$(ECHO) "$${CNT}"; \
	))
ifeq ($(COMPOSER_DEBUGIT),)
#>	@$(foreach FILE,$(filter-out COMPOSER_IGNORES,$(COMPOSER_OPTIONS_MAXLIST)),\
#>	$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-runs) \* 3 + 3),COMPOSER_MAXLIST.+$(FILE))			$(call NEWLINE) \
#>	)
	@$(foreach FILE,$(COMPOSER_OPTIONS_MAXLIST),\
	$(call $(TESTING)-count,1,COMPOSER_MAXLIST.+$(FILE))										$(call NEWLINE) \
	)
	@$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
	$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-tgtttl) \* 1),^[0-9]+[-][0-9]+[-]$(RECURSIVE)$$)		$(call NEWLINE) \
	$(if $(filter $(INSTALL) $(DOITALL) $(PUBLISH),$(RECURSIVE)),\
	$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-tgtttl) \* 1),^[0-9]+[-][0-9]+[-]$(RECURSIVE)-$(TARGETS)$$)	$(call NEWLINE) ,\
	$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-tgtcnt) \* 1),^[0-9]+[-][0-9]+[-]$(RECURSIVE)-$(TARGETS)$$)	$(call NEWLINE) ) \
	)
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-ymlcnt) \* 1),^($(SED_ESCAPE_COLOR))?[[:space:]]{4}($(SED_ESCAPE_COLOR))?[-]($(SED_ESCAPE_COLOR))?[[:space:]][0-9]+[-][0-9]+)
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-total) \* 2),Creating.+$(OUT_README)[.][0-9]+[.][0-9]+[.]$(EXTN_DEFAULT)($(SED_ESCAPE_COLOR))?$$)
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-total) \* 1),$(PUBLISH).+$(OUT_README)[.][0-9]+[.][0-9]+$(subst .,[.],$(COMPOSER_FILEEXT_DEFAULT)).+$(MARKER).+$(notdir $(COMPOSER_TMP))[/]$(OUT_README)[.][0-9]+[.][0-9]+[.]$(EXTN_DEFAULT)[.].+$(subst .,[.],$(COMPOSER_FILEEXT_DEFAULT))($(SED_ESCAPE_COLOR))?$$)
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-total) \* 1),^($(SED_ESCAPE_COLOR))?$(OUT_README)[.][0-9]+[.][0-9]+[.]$(EXTN_DEFAULT).+$(DIVIDE).+$(OUT_README)[.][0-9]+[.][0-9]+$(subst .,[.],$(COMPOSER_FILEEXT_DEFAULT)))
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-total) \* 2),^[[:space:]]*[0-9].+$(OUT_README)[.][0-9]+[.][0-9]+[.]$(EXTN_DEFAULT)$$)
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-total) \* 1),^[[:space:]]*[0-9].+$(SUBDIRS)[.][0-9]+[.][0-9]+[/]?$$)
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-total) \* 1),$(OUT_README)[.][0-9]+[.][0-9]+$(subst .,[.],$(COMPOSER_FILEEXT_DEFAULT))$$)
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-count) \* 1),^[/].+[/]$(subst +,[+],$(notdir $(COMPOSER_EXPORT_DEFAULT)))[/])
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-count) \* 1),Removing.+$(OUT_README)[.][0-9]+[.][0-9]+[.]$(EXTN_DEFAULT)($(SED_ESCAPE_COLOR))?$$)
	@$(call $(TESTING)-count,$$($(EXPR) $(COMPOSER_KEEPING)),^[/].+[/]$(notdir $(COMPOSER_TMP))[/])
	@$(call $(TESTING)-count,$$($(EXPR) $($(TESTING)-COMPOSER_MAXLIST-runs) \* 5 + 3),MAKECMDGOALS)
else
	@$(call $(TESTING)-find,MAKECMDGOALS)
endif
	@$(call $(TESTING)-find,^real)
	@$(TABLE_M2) "$(_H)$(MARKER) Files"	"$(_C)$($(TESTING)-COMPOSER_MAXLIST-files)"
	@$(TABLE_M2) "$(_H)$(MARKER) Runs"	"$(_C)$($(TESTING)-COMPOSER_MAXLIST-runs)"
	@$(TABLE_M2) "$(_H)$(MARKER) Count"	"$(_C)$($(TESTING)-COMPOSER_MAXLIST-count)"
	@$(TABLE_M2) "$(_H)$(MARKER) Total"	"$(_C)$($(TESTING)-COMPOSER_MAXLIST-total)"
	@$(TABLE_M2) "$(_H)$(MARKER) T-Count"	"$(_C)$($(TESTING)-COMPOSER_MAXLIST-tgtcnt)"
	@$(TABLE_M2) "$(_H)$(MARKER) T-Total"	"$(_C)$($(TESTING)-COMPOSER_MAXLIST-tgtttl)"
	@$(TABLE_M2) "$(_H)$(MARKER) Y-Count"	"$(_C)$($(TESTING)-COMPOSER_MAXLIST-ymlcnt)"
	@$(TABLE_M2) "$(_H)$(MARKER) Jobs"	"$(_C)$(TESTING_MAKEJOBS)"
	@$(TABLE_M2) "$(_H)$(MARKER) Debug"	"$(_C)$(if $(wildcard $(call $(TESTING)-pwd)/.$(DEBUGIT)),1,-)"

########################################
### {{{3 $(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES
########################################

.PHONY: $(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES
$(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES: $(TESTING)-$(_)Think
$(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES:
	@$(call $(TESTING)-$(HEADERS),\
		Validate '$(_C)COMPOSER_EXPORTS$(_D)' and '$(_C)COMPOSER_IGNORES$(_D)' behavior ,\
		\n\t * Verify '$(_C)COMPOSER_EXPORTS$(_D)' are included $(_E)(including wildcards)$(_D) \
		\n\t * Verify '$(_C)COMPOSER_IGNORES$(_D)' are skipped $(_E)(including wildcards)$(_D) \
		\n\t * Also with parallel execution \
		\n\t * Use '$(_C)$(PHANTOM)$(_D)' \
	)
	@$(call $(TESTING)-load)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)

.PHONY: $(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES-init
$(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES-init:
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS)) $(DOITALL)-$(DOITALL)
	@$(call $(TESTING)-run,,$(TESTING_MAKEJOBS),1) $(EXPORTS)-$(DOITALL)
	@$(LS) --recursive $(call COMPOSER_CONV,$(call $(TESTING)-pwd)/,$(COMPOSER_EXPORT),1)
	@$(ECHO) "override COMPOSER_EXPORTS := $(PHANTOM)\n"			>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override COMPOSER_IGNORES := $(OUT_README).* data\n"		>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(call DO_HEREDOC,$(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES-init)	>>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(MKDIR) $(call COMPOSER_CONV,$(call $(TESTING)-pwd)/,$(COMPOSER_EXPORT),1)/$(call /,$(TESTING))
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(call /,$(TESTING)).$(EXTN_HTML)
	@$(LN) $(call $(TESTING)-pwd)/$(call /,$(TESTING)).$(EXTN_HTML) $(call $(TESTING)-pwd)/$(PUBLISH_REDIRECT_FILE).$(EXTN_HTML)
	@$(call $(TESTING)-run,,,1) $(EXPORTS)-$(DOITALL)
	@$(LS) --recursive $(call COMPOSER_CONV,$(call $(TESTING)-pwd)/,$(COMPOSER_EXPORT),1)

override define $(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES-init =
ifneq ($$(COMPOSER_CURDIR),)
.PHONY: $(call /,$(TESTING))-$(EXPORTS)
$(call /,$(TESTING))-$(EXPORTS):
	@$(MKDIR) $(call COMPOSER_CONV,$(call $(TESTING)-pwd)/,$(COMPOSER_EXPORT),1)/$(call /,$(TESTING))
endif
endef

.PHONY: $(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES-done
$(TESTING)-COMPOSER_EXPORTS-COMPOSER_IGNORES-done:
	@$(call $(TESTING)-count,19,Processing.+$(EXPORTS).+$(notdir $(word 1,$(RSYNC))))
	@$(call $(TESTING)-count,12,deleting)
	@$(call $(TESTING)-count,1,Removing.+$(call /,$(TESTING)))
	@$(call $(TESTING)-count,4,[ ]$(call /,$(TESTING)).$(EXTN_HTML))
	@$(call $(TESTING)-count,4,[ ]$(PUBLISH_REDIRECT_FILE).$(EXTN_HTML))
	@$(call $(TESTING)-count,4,\+\+\+[ ]+$(OUT_README).$(EXTN_DEFAULT))
	@$(call $(TESTING)-count,1,\+\+\+[ ]+template.html)
	@$(call $(TESTING)-count,4,deleting[ ]+$(OUT_README).$(EXTN_DEFAULT))
	@$(call $(TESTING)-count,1,deleting.+[/]template.html)

########################################
### {{{3 $(TESTING)-CSS
########################################

.PHONY: $(TESTING)-CSS
$(TESTING)-CSS: $(TESTING)-$(_)Think
$(TESTING)-CSS:
	@$(call $(TESTING)-$(HEADERS),\
		Use '$(_C)c_css$(_D)' to verify each method of setting variables ,\
		\n\t * Default: '$(_C)$(PUBLISH)$(_D)' $(_E)(and 'css_overlay' selection, with '$(notdir $(CUSTOM_PUBLISH_CSS))' overlay)$(_D) \
		\n\t * Default: '$(_M)$(TYPE_HTML)$(_D)' $(_E)(and 'template' selection, with '$(COMPOSER_BASENAME)' overlay)$(_D) \
		\n\t * Default: '$(_M)$(TYPE_PRES)$(_D)' \
		\n\t * Environment: '$(_N)$(CSS_ALT)$(_D)' alias $(_E)(and '$(TYPE_EPUB)' use of '$(TYPE_HTML)')$(_D) \
		\n\t * Environment: '$(_M)$(TYPE_PRES).$(CSS_ALT)$(_D)' alias $(_E)(and cross-type theme selection)$(_D) \
		\n\t * Environment: '$(_N)$(SPECIAL_VAL)$(_D)' $(PANDOC_NAME) default \
		\n\t * File: '$(_C)$(COMPOSER_SETTINGS)$(_D)' $(_E)(precedence over everything, and direct file path)$(_D) \
		\n\t * File: '$(_C)$(COMPOSER_SETTINGS)$(_D)' per-target $(_E)(precedence over everything)$(_D) \
		\n\t * Default: '$(_M)$(TYPE_LPDF)$(_D)' $(_E)(solely for 'header' selection)$(_D) \
		\n\t * Default: '$(_M)$(TYPE_DOCX)$(_D)' $(_E)(solely for 'reference' selection)$(_D) \
	)
	@$(call $(TESTING)-mark)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)

.PHONY: $(TESTING)-CSS-init
$(TESTING)-CSS-init:
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_HTML); $(call $(TESTING)-run,,,1) c_site="1" $(OUT_README).$(EXTN_HTML)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_HTML); $(call $(TESTING)-run,,,1) $(OUT_README).$(EXTN_HTML)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_PRES); $(call $(TESTING)-run,,,1) $(OUT_README).$(EXTN_PRES)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_EPUB); $(call $(TESTING)-run,,,1) c_css="$(CSS_ALT)" $(OUT_README).$(EXTN_EPUB)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_EPUB); $(call $(TESTING)-run,,,1) c_css="$(TYPE_PRES).$(CSS_ALT)" $(OUT_README).$(EXTN_EPUB)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_EPUB); $(call $(TESTING)-run,,,1) c_css="$(SPECIAL_VAL)" $(OUT_README).$(EXTN_EPUB)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override c_css := $(call COMPOSER_CONV,$(call $(TESTING)-pwd,$(COMPOSER_CMS))/,$(CUSTOM_PUBLISH_CSS))\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_EPUB); $(call $(TESTING)-run,,,1) c_css="$(SPECIAL_VAL)" $(OUT_README).$(EXTN_EPUB)
	@$(ECHO) "override $(OUT_README).$(EXTN_EPUB)$(>)c_css := $(PUBLISH).$(CSS_ALT)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_EPUB); $(call $(TESTING)-run,,,1) c_css="$(SPECIAL_VAL)" $(OUT_README).$(EXTN_EPUB)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_LPDF); $(call $(TESTING)-run,,,1) $(OUT_README).$(EXTN_LPDF)
	@$(RM) $(call $(TESTING)-pwd)/$(OUT_README).$(EXTN_DOCX); $(call $(TESTING)-run,,,1) $(OUT_README).$(EXTN_DOCX)

#> update: PANDOC_FILES
.PHONY: $(TESTING)-CSS-done
$(TESTING)-CSS-done:
	@$(call $(TESTING)-count,1,$(notdir $(call CSS_THEME,$(PUBLISH))))
		@$(call $(TESTING)-count,1,$(notdir $(WATERCSS_CSS_SOLAR_ALT)))
		@$(call $(TESTING)-count,1,$(notdir $(call CUSTOM_PUBLISH_CSS_OVERLAY,dark)))
		@$(call $(TESTING)-count,3,$(notdir $(CUSTOM_PUBLISH_CSS)))
		@$(call $(TESTING)-count,1,$(notdir $(BOOTSTRAP_ART_JS)))
		@$(call $(TESTING)-count,2,$(notdir $(BOOTSTRAP_ART_CSS)))
	@$(call $(TESTING)-count,1,$(notdir $(call CSS_THEME,$(TYPE_HTML))))
		@$(call $(TESTING)-count,2,$(notdir $(WATERCSS_CSS_ALT)))
		@$(call $(TESTING)-count,1,$(notdir $(CUSTOM_HTML_CSS)))
		@$(call $(TESTING)-count,2,template.$(TMPL_HTML))
	@$(call $(TESTING)-count,1,$(notdir $(call CSS_THEME,$(TYPE_PRES))))
		@$(call $(TESTING)-count,1,$(notdir $(REVEALJS_CSS_SOLAR_DARK)))
		@$(call $(TESTING)-count,3,$(OUT_README).$(EXTN_PRES).[-0-9]+.css)
	@$(call $(TESTING)-count,1,$(notdir $(call CSS_THEME,$(TYPE_HTML),$(CSS_ALT))))
		@$(call $(TESTING)-count,2,$(notdir $(WATERCSS_CSS_ALT)))
	@$(call $(TESTING)-count,1,$(notdir $(call CSS_THEME,$(TYPE_PRES),$(CSS_ALT))))
		@$(call $(TESTING)-count,1,$(notdir $(REVEALJS_CSS_ALT)))
	@$(call $(TESTING)-count,1,c_css[^/]+$$)
	@$(call $(TESTING)-count,3,$(notdir $(CUSTOM_PUBLISH_CSS)))
	@$(call $(TESTING)-count,1,$(notdir $(call CSS_THEME,$(PUBLISH),$(CSS_ALT))))
		@$(call $(TESTING)-count,2,$(notdir $(BOOTSWATCH_CSS_ALT)))
	@$(call $(TESTING)-count,14,--css=)
	@$(call $(TESTING)-count,1,$(notdir $(CUSTOM_LPDF_LATEX)))
	@$(call $(TESTING)-count,1,reference.$(TMPL_DOCX))

########################################
### {{{3 $(TESTING)-$(COMPOSER_LOGFILE)$(COMPOSER_FILEEXT)
########################################

.PHONY: $(TESTING)-COMPOSER_LOGFILE-COMPOSER_FILEEXT
$(TESTING)-COMPOSER_LOGFILE-COMPOSER_FILEEXT: $(TESTING)-$(_)Think
$(TESTING)-COMPOSER_LOGFILE-COMPOSER_FILEEXT:
	@$(call $(TESTING)-$(HEADERS),\
		Proper operation of '$(_C)COMPOSER_LOGFILE$(_D)' and '$(_C)COMPOSER_FILEEXT$(_D)' ,\
		\n\t * Build '$(_C)$(DOITALL)$(_D)' with empty '$(_C)COMPOSER_FILEEXT$(_D)' \
		\n\t * Do '$(_C)$(CLEANER)$(_D)' with both empty \
		\n\t * Do '$(_C)$(PRINTER)$(_D)' with empty '$(_C)COMPOSER_LOGFILE$(_D)' \
		\n\t * Do '$(_C)$(PRINTER)$(_D)' with empty '$(_C)COMPOSER_FILEEXT$(_D)' \
		\n\t * Detect updated files with '$(_C)$(PRINTER)$(_D)' \
	)
	@$(call $(TESTING)-mark,,1)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)

.PHONY: $(TESTING)-COMPOSER_LOGFILE-COMPOSER_FILEEXT-init
$(TESTING)-COMPOSER_LOGFILE-COMPOSER_FILEEXT-init:
	@$(call $(TESTING)-run) COMPOSER_FILEEXT= $(DOITALL)
	@$(call $(TESTING)-run) COMPOSER_LOGFILE= COMPOSER_FILEEXT= $(CLEANER)
	@$(call $(TESTING)-run) COMPOSER_LOGFILE= $(PRINTER)
	@$(call $(TESTING)-run) COMPOSER_FILEEXT= $(PRINTER)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(patsubst .%,%,$(COMPOSER_LOGFILE_DEFAULT))$(COMPOSER_FILEEXT_DEFAULT)
	@$(RM) $(call $(TESTING)-pwd)/$(COMPOSER_LOGFILE_DEFAULT)
	@$(call $(TESTING)-run) $(PRINTER)

.PHONY: $(TESTING)-COMPOSER_LOGFILE-COMPOSER_FILEEXT-done
$(TESTING)-COMPOSER_LOGFILE-COMPOSER_FILEEXT-done:
	@$(call $(TESTING)-find,Creating.+$(OUT_README).$(EXTN_DEFAULT))
	@$(call $(TESTING)-find,Removing.+$(OUT_README).$(EXTN_DEFAULT))
	@$(call $(TESTING)-find,Processing.+$(NOTHING).+COMPOSER_LOGFILE)
	@$(call $(TESTING)-find,Processing.+$(NOTHING).+COMPOSER_FILEEXT)
	@$(call $(TESTING)-find, $(subst .,[.],$(COMPOSER_LOGFILE_DEFAULT))$$)
	@$(call $(TESTING)-find, $(patsubst .%,%,$(COMPOSER_LOGFILE_DEFAULT))$(subst .,[.],$(COMPOSER_FILEEXT_DEFAULT))[*]?$$)

########################################
### {{{3 $(TESTING)-other
########################################

.PHONY: $(TESTING)-other
$(TESTING)-other: $(TESTING)-$(_)Think
$(TESTING)-other:
	@$(call $(TESTING)-$(HEADERS),\
		Miscellaneous test cases ,\
		\n\t * Check binary files \
		\n\t * Repository versions variables \
		\n\t * Git '$(_C)$(CONVICT)$(_D)' target \
		\n\t * Upstream '$(_C)$(EXPORTS)$(_D)' variables \
	)
	@$(call $(TESTING)-mark)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)

.PHONY: $(TESTING)-other-init
$(TESTING)-other-init:
	#> versions
	@$(MKDIR) $(call $(TESTING)-pwd)/_bin
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(if $($(FILE)_BIN_NAME),\
			$(ECHO) "[ \"\$${1}\" == \"--version\" ] && $(ECHO) \"$(PHANTOM)\"" >$(call $(TESTING)-pwd)/_bin/$($(FILE)_BIN_NAME); \
			$(CHMOD) $(call $(TESTING)-pwd)/_bin/$($(FILE)_BIN_NAME); \
		) \
		$(call NEWLINE) \
	)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(call $(TESTING)-run) PATH="$(call $(TESTING)-pwd)/_bin:$(PATH)" $(CHECKIT)-$(DOITALL)
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(ECHO) "override $(FILE)_CMT := $(NOTHING)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
		$(call NEWLINE) \
	)
	@$(call $(TESTING)-run) PATH="$(call $(TESTING)-pwd)/_bin:$(PATH)" $(CHECKIT)-$(DOITALL)
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(if $($(FILE)_VER),\
			$(ECHO) "override $(FILE)_VER := $(NOTHING)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
			$(call NEWLINE) \
		) \
	)
	@$(call $(TESTING)-run) PATH="$(call $(TESTING)-pwd)/_bin:$(PATH)" $(CHECKIT)-$(DOITALL)
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(if $($(FILE)_VER),\
			$(ECHO) "override $(FILE)_CMT := $($(FILE)_VER)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS); \
			$(call NEWLINE) \
		) \
	)
	@$(call $(TESTING)-run) PATH="$(call $(TESTING)-pwd)/_bin:$(PATH)" $(CHECKIT)-$(DOITALL)
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	#> convict
	@$(CP) \
		$(call $(TESTING)-pwd,$(call COMPOSER_CONV,$(COMPOSER_CMS),$(COMPOSER_ART),,1))/.gitignore \
		$(call $(TESTING)-pwd)/.gitignore
	@$(RM) --recursive $(call $(TESTING)-pwd)/.git
	@cd $(call $(TESTING)-pwd) \
		&& $(GIT) init \
		&& $(GIT) config --local user.name "$(COMPOSER_FULLNAME)" \
		&& $(GIT) config --local user.email "$(COMPOSER_BASENAME)@example.com"
	@$(call $(TESTING)-run) $(CONVICT)-$(DOITALL)
	@cd $(call $(TESTING)-pwd) \
		&& $(GIT) log
	#> exports
	@$(ECHO) "" >$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override C_EXPORT_DESTDIR := $(NOTHING)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override C_EXPORT_GITREPO := $(NOTHING)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override C_EXPORT_GITBNCH := $(NOTHING)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override C_EXPORT_FIRACCT := $(NOTHING)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(ECHO) "override C_EXPORT_FIRPROJ := $(NOTHING)\n" >>$(call $(TESTING)-pwd)/$(COMPOSER_SETTINGS)
	@$(call $(TESTING)-run) $(CONFIGS)

.PHONY: $(TESTING)-other-done-env
$(TESTING)-other-done-env:
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(call $(HEADERS)-options,$(FILE)); \
		$(if $($(FILE)_BIN),		$(call $(HEADERS)-options,$(FILE)_BIN);) \
		$(if $($(FILE)_BIN_BLD),	$(call $(HEADERS)-options,$(FILE)_BIN_BLD);) \
		$(call NEWLINE) \
	)
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(foreach VAR,\
			$(FILE)_BIN \
			$(FILE)_BIN_BLD \
		,\
			$(if $(and \
				$($(VAR)) ,\
				$(filter-out $($(FILE)),$($(VAR))) \
			),\
				$(call $(TESTING)-fail); \
			) \
		) \
		$(call NEWLINE) \
	)

.PHONY: $(TESTING)-other-done
$(TESTING)-other-done:
	#> binaries
	@$(call $(TESTING)-run) $(@)-env
	#> versions
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(if $($(FILE)_VER_COMPOSER),\
			$(call $(TESTING)-count,$(strip \
					$(if $($(FILE)_BIN_BLD),8,10 \
				)),$($(FILE)_NAME).+$($(FILE)_VER_COMPOSER)); \
			$(ECHO) "$(_D)"; \
			$(call NEWLINE) \
		) \
	)
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(if $($(FILE)_BIN),\
			$(call $(TESTING)-count,$(strip \
					$(if $($(FILE)_BIN_BLD),2,2 \
				)),$($(FILE)_NAME).+$(subst /,[/],$(call COMPOSER_CONV,,$($(FILE)_BIN)))); \
			$(ECHO) "$(_D)"; \
			$(call NEWLINE) \
		) \
	)
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(if $($(FILE)_BIN_NAME),\
			$(call $(TESTING)-count,$(strip \
					$(if $($(FILE)_BIN_BLD),2,2 \
				)),$($(FILE)_NAME).+[/][_]bin[/]$($(FILE)_BIN_NAME)); \
			$(ECHO) "$(_D)"; \
			$(call NEWLINE) \
		) \
	)
	@$(call $(TESTING)-count,6,$(subst .,[.],$(PHANTOM)))
	@$(call $(TESTING)-count,38,$(subst .,[.],$(NOTHING)))
	#> convict
	@$(call $(TESTING)-find,create mode.+$(MAKEFILE)$$)
	@$(call $(TESTING)-find,$(COMPOSER_FULLNAME).+$(COMPOSER_BASENAME)@example.com)
	#> exports
	@$(call $(TESTING)-count,5,C_EXPORT_)
	@$(call $(TESTING)-count,38,$(subst .,[.],$(NOTHING)))

########################################
### {{{3 $(TESTING)-$(EXAMPLE)
########################################

.PHONY: $(TESTING)-$(EXAMPLE)
$(TESTING)-$(EXAMPLE): $(TESTING)-$(_)Think
$(TESTING)-$(EXAMPLE):
	@$(call $(TESTING)-$(HEADERS),\
		Template '$(_C)$(TESTING)$(_D)' test case ,\
		\n\t * Empty '$(_C)COMPOSER_DOCOLOR$(_D)' \
		\n\t * Manual '$(_C)$(NOTHING)$(_D)' markers \
	)
#>	@$(call $(TESTING)-load)
#>	@$(call $(TESTING)-mark)
	@$(call $(TESTING)-init)
	@$(call $(TESTING)-done)
#>	@$(call $(TESTING)-hold)

.PHONY: $(TESTING)-$(EXAMPLE)-init
$(TESTING)-$(EXAMPLE)-init:
	@$(call $(TESTING)-run) COMPOSER_DOCOLOR= $(NOTHING)
	@$(call $(TESTING)-run) COMPOSER_DOCOLOR= $(NOTHING)-$(subst -,$(_),$(notdir $(call $(TESTING)-pwd)))

.PHONY: $(TESTING)-$(EXAMPLE)-done
$(TESTING)-$(EXAMPLE)-done:
	@$(call $(TESTING)-find,Processing.+$(NOTHING)$$)
	@$(call $(TESTING)-find,Processing.+$(TESTING)[ ]$(EXAMPLE)$$)

################################################################################
# {{{1 Information Targets
################################################################################

########################################
## {{{2 $(CHECKIT)
########################################

$(foreach FILE,$(REPOSITORIES_LIST),\
	$(eval override $(FILE)_CMT_DISPLAY := $($(FILE)_CMT)$(_D)$(if \
		$(filter-out $(patsubst v%,%,$($(FILE)_CMT)),$($(FILE)_VER))		, ($(_F)$($(FILE)_VER)$(_D)))$(if \
		$(filter-out $(patsubst v%,%,$($(FILE)_VER)),$($(FILE)_VER_COMPOSER))	, [$(_N)$($(FILE)_VER_COMPOSER)$(_D)])) \
)

#> update: COMPOSER_CONV.*COMPOSER_TINYNAME
override $(CHECKIT)-path = $(if $(filter $($(1)),$($(1)_BIN)),$(_M),$(_F))$(call COMPOSER_CONV,[$(COMPOSER_TINYNAME)],$($(1)),,1)

#> update: Tooling Versions
.PHONY: $(CHECKIT)
ifneq ($(COMPOSER_DOITALL_$(CHECKIT)),$(HELPOUT))
$(CHECKIT): $(.)set_title-$(CHECKIT)
endif
$(CHECKIT):
ifneq ($(COMPOSER_DOITALL_$(CHECKIT)),$(HELPOUT))
	@$(call $(HEADERS))
endif
	@$(TABLE_M3) "$(_H)Repository"						"$(_H)Commit"				"$(_H)License"
	@$(TABLE_M3_HEADER_L)
	@$(foreach FILE,$(REPOSITORIES_LIST),\
		$(TABLE_M3) "$(_E)[$($(FILE)_NAME)]"				"$(_E)$($(FILE)_CMT_DISPLAY)"		"$(_N)$($(FILE)_LIC)"; \
		$(call NEWLINE) \
	)
	@$(ENDOLINE)
ifeq ($(COMPOSER_DOITALL_$(CHECKIT)),$(HELPOUT))
	@$(TABLE_M2) "$(_H)Project"						"$(_H)$(COMPOSER_BASENAME) Version"
	@$(TABLE_M2_HEADER_L)
	@$(TABLE_M2) "$(_C)[GNU Bash]"						"$(_M)$(BASH_VER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[GNU Coreutils]"			"$(_M)$(COREUTILS_VER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[GNU Findutils]"			"$(_M)$(FINDUTILS_VER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[GNU Sed]"				"$(_M)$(SED_VER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[Util-Linux]"				"$(_M)$(UTIL_LINUX_VER)"
	@$(TABLE_M2) "$(_C)[GNU Make]"						"$(_M)$(MAKE_VER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[$(PANDOC_NAME)]"			"$(_M)$(PANDOC_VER_COMPOSER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[$(YQ_NAME)]"				"$(_M)$(YQ_VER_COMPOSER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[$(PDF_LATEX_NAME)]$(_D) $(_C)[PDF]"	"$(_M)$(PDF_LATEX_VER_COMPOSER)"
	@$(TABLE_M2) "$(_H)Supporting Tools:"					"$(_S)--"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[GNU Diffutils]"			"$(_E)$(DIFFUTILS_VER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[Git SCM]"				"$(_E)$(GIT_VER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[Procps]"				"$(_E)$(PROCPS_VER)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[Rsync]"				"$(_E)$(RSYNC_VER)"
else
	@$(TABLE_M3) "$(_H)Project"						"$(_H)$(COMPOSER_BASENAME) Version"	"$(_H)System Version"
	@$(TABLE_M3_HEADER_L)
	@$(TABLE_M3) "$(_C)[GNU Bash]"						"$(_M)$(BASH_VER)"			"$(_D)$$($(word 1,$(BASH))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_C)[GNU Coreutils]"			"$(_M)$(COREUTILS_VER)"			"$(_D)$$($(word 1,$(LS))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_C)[GNU Findutils]"			"$(_M)$(FINDUTILS_VER)"			"$(_D)$$($(word 1,$(FIND))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_C)[GNU Sed]"				"$(_M)$(SED_VER)"			"$(_D)$$($(word 1,$(SED))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_C)[Util-Linux]"				"$(_M)$(UTIL_LINUX_VER)"		"$(_D)$$($(word 1,$(COLUMN))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_C)[GNU Make]"						"$(_M)$(MAKE_VER)"			"$(_D)$$($(word 1,$(REALMAKE))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_C)[$(PANDOC_NAME)]"			"$(_M)$(PANDOC_VER_COMPOSER)"		"$(_D)$$($(word 1,$(PANDOC))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_C)[$(YQ_NAME)]"				"$(_M)$(YQ_VER_COMPOSER)"		"$(_D)$$($(word 1,$(YQ))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_C)[$(PDF_LATEX_NAME)]$(_D) $(_C)[PDF]"	"$(_M)$(PDF_LATEX_VER_COMPOSER)"	"$(_D)$$($(word 1,$(PDF_LATEX))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_H)Supporting Tools:"					"$(_S)--"				"$(_S)--"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)[GNU Diffutils]"			"$(_E)$(DIFFUTILS_VER)"			"$(_N)$$($(word 1,$(DIFF))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)[Git SCM]"				"$(_E)$(GIT_VER)"			"$(_N)$$($(word 1,$(GIT))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)[Procps]"				"$(_E)$(PROCPS_VER)"			"$(_N)$$($(word 1,$(PS))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)[Rsync]"				"$(_E)$(RSYNC_VER)"			"$(_N)$$($(word 1,$(RSYNC))	--version	2>/dev/null | $(HEAD) -n1)"
ifneq ($(COMPOSER_DOITALL_$(CHECKIT)),)
	@$(TABLE_M3) "$(_H)Target: [$(UPGRADE)]"				"$(_S)--"				"$(_S)--"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)Wget"					"$(_E)$(WGET_VER)"			"$(_N)$$($(word 1,$(WGET))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)GNU Tar"				"$(_E)$(TAR_VER)"			"$(_N)$$($(word 1,$(TAR))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)GNU Gzip"				"$(_E)$(GZIP_VER)"			"$(_N)$$($(word 1,$(GZIP_BIN))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)7z"					"$(_E)$(7Z_VER)"			"$(_N)$$($(word 1,$(7Z))			2>/dev/null | $(HEAD) -n2 | $(TAIL) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)Node.js ([npm])"			"$(_E)$(NPM_VER)"			"$(_N)$$($(word 1,$(NPM))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)Curl"					"$(_E)$(CURL_VER)"			"$(_N)$$($(word 1,$(CURL))	--version	2>/dev/null | $(HEAD) -n1)"
	@$(TABLE_M3) "$(_H)Target: [$(EXPORTS)]"				"$(_S)--"				"$(_S)--"
	@$(TABLE_M3) "$(_S)--$(_D) $(_E)[$(FIREBASE_NAME)]"			"$(_E)$(FIREBASE_VER_COMPOSER)"		"$(_N)$$($(call FIREBASE_RUN)	--version	2>/dev/null | $(HEAD) -n1)"
endif
	@$(ENDOLINE)
	@$(TABLE_M2) "$(_H)Project"						"$(_H)Location & Options"
	@$(TABLE_M2_HEADER_L)
	@$(TABLE_M2) "$(_C)[GNU Bash]"						"$(_D)$(BASH)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[GNU Coreutils]"			"$(_D)$(LS)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[GNU Findutils]"			"$(_D)$(FIND)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[GNU Sed]"				"$(_D)$(SED)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[Util-Linux]"				"$(_D)$(COLUMN)"
	@$(TABLE_M2) "$(_C)[GNU Make]"						"$(_D)$(REALMAKE)$(if $(COMPOSER_DOITALL_$(CHECKIT)), $(_H)$(MAKEFLAGS))"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[$(PANDOC_NAME)]"			"$(call $(CHECKIT)-path,PANDOC)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[$(YQ_NAME)]"				"$(call $(CHECKIT)-path,YQ)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_C)[$(PDF_LATEX_NAME)]$(_D) $(_C)[PDF]"	"$(_D)$(PDF_LATEX)"
	@$(TABLE_M2) "$(_H)Supporting Tools:"					"$(_S)--"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[GNU Diffutils]"			"$(_N)$(DIFF)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[Git SCM]"				"$(_N)$(GIT)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[Procps]"				"$(_N)$(PS)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[Rsync]"				"$(_N)$(RSYNC)"
ifneq ($(COMPOSER_DOITALL_$(CHECKIT)),)
	@$(TABLE_M2) "$(_H)Target: [$(UPGRADE)]"				"$(_S)--"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)Wget"					"$(_N)$(WGET)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)GNU Tar"				"$(_N)$(TAR)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)GNU Gzip"				"$(_N)$(GZIP_BIN)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)7z"					"$(_N)$(7Z)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)Node.js ([npm])"			"$(_N)$(NPM)"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)Curl"					"$(_N)$(CURL)"
	@$(TABLE_M2) "$(_H)Target: [$(EXPORTS)]"				"$(_S)--"
	@$(TABLE_M2) "$(_S)--$(_D) $(_E)[$(FIREBASE_NAME)]"			"$(call $(CHECKIT)-path,FIREBASE)"
endif
ifneq ($(COMPOSER_DOITALL_$(CHECKIT)),)
	@$(ENDOLINE)
	@$(PRINT) "$(_E)*$(OS_UNAME)*"
endif
endif

########################################
## {{{2 $(CONFIGS)
########################################

########################################
### {{{3 $(CONFIGS)
########################################

#> update: COMPOSER_OPTIONS

.PHONY: $(CONFIGS)
$(CONFIGS): $(.)set_title-$(CONFIGS)
$(CONFIGS):
	@$(call $(HEADERS))
	@$(call $(EXPORTS)-$(CONFIGS))
	@$(foreach FILE,$(COMPOSER_OPTIONS),\
		$(call $(HEADERS)-options,$(FILE),1); \
	)
ifneq ($(COMPOSER_YML_LIST),)
	@$(LINERULE)
	@$(ECHO) '$(call YQ_EVAL_DATA_FORMAT,$(COMPOSER_YML_DATA))' \
		| $(YQ_WRITE_OUT) $(YQ_WRITE_OUT_COLOR)
endif
ifeq ($(COMPOSER_DOITALL_$(CONFIGS)),$(DOITALL))
	@$(LINERULE); $(MAKE)		$(CONFIGS)-env
	@$(LINERULE); $(call ENV_MAKE)	$(CONFIGS)-env
endif

########################################
### {{{3 $(CONFIGS)-$(@)
########################################

########################################
#### {{{4 $(CONFIGS)-env
########################################

.PHONY: $(CONFIGS)-env
$(CONFIGS)-env:
	@$(subst $(NULL) - , ,$(ENV)) | $(SORT)

########################################
#### {{{4 $(CONFIGS)$(.)$(*)
########################################

.PHONY: $(CONFIGS)$(.)%
$(CONFIGS)$(.)%:
	@$(eval override c_list := $(call c_list_var))
#>	@$(foreach FILE,$(sort $($(*))),
	@$(foreach FILE,$($(*)),\
		$(ECHO) "$(FILE)\n"; \
		$(call NEWLINE) \
	)
	@$(ECHO) ""

########################################
#### {{{4 $(CONFIGS)$(.)yml
########################################

.PHONY: $(CONFIGS)$(.)yml
$(CONFIGS)$(.)yml:
ifneq ($(COMPOSER_YML_LIST),)
	@$(ECHO) '$(call YQ_EVAL_DATA_FORMAT,$(COMPOSER_YML_DATA))' | $(YQ_WRITE)
else
	@$(ECHO) "{}\n"
endif

########################################
### {{{3 $(CONFIGS)-$(TARGETS)
########################################

#> update: $(CONFIGS)-$(TARGETS)
#> update: NOTHING.*MAKEFILE

override define $(CONFIGS)-$(TARGETS) =
.PHONY: $(CONFIGS)$(.)$(1)
$(CONFIGS)$(.)$(1):
	@$$(call ENV_MAKE,$$(TESTING_MAKEJOBS),,,COMPOSER_DOITALL_$$(CONFIGS)) \
		$$(CONFIGS)-$$(TARGETS)$$(.)$(1) \
		$$(if $$(COMPOSER_DOITALL_$$(CONFIGS)),\
			$$(CONFIGS)-$$(SUBDIRS)$$(.)$(1) \
		)

.PHONY: $(CONFIGS)-$(TARGETS)$(.)$(1)
$(CONFIGS)-$(TARGETS)$(.)$(1): $(addprefix $(CONFIGS)-$(TARGETS)$(.)$(1)$(TOKEN),$($(1)))
$(CONFIGS)-$(TARGETS)$(.)$(1):
	@$$(ECHO) ""

#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	need to work out a better dependencies mechanism than just -nt... it doesn't account for c_list_match...

.PHONY: $(CONFIGS)-$(TARGETS)$(.)$(1)$(TOKEN)%
$(CONFIGS)-$(TARGETS)$(.)$(1)$(TOKEN)%:
	@$$(if $$(filter COMPOSER_EXPORTS_LISTING,$(1)),$$(call COMPOSER_VARIABLES,$$(*),,$$(@)))
	@$$(if $$(filter COMPOSER_EXPORTS_FILEEXT,$(1)),$$(call COMPOSER_VARIABLES,$$(patsubst %$$(COMPOSER_FILEEXT),%.$$(EXTN_HTML),$$(*)),,$$(@)))
	@if	[ ! -f "$$(COMPOSER_DOITALL_$$(CONFIGS))" ] || \
		[ "$$(CURDIR)/$$(*)" -nt "$$(COMPOSER_DOITALL_$$(CONFIGS))" ]; \
	then \
		$$(ECHO) "$$(CURDIR)$$(strip \
				$$(if $$(filter COMPOSER_EXPORTS_LISTING,$(1)),\
					$$(TOKEN)$$(*)$$(strip \
						$$(TOKEN)$$(TOKEN)$$(subst $$(NULL) ,$$(TOKEN),$$(strip $$(c_list))) \
					) \
				,$$(if $$(filter COMPOSER_EXPORTS_FILEEXT,$(1)),\
					/$$(patsubst %$$(COMPOSER_FILEEXT),%$$(TOKEN)$$(COMPOSER_FILEEXT),$$(*))$$(strip \
						$$(TOKEN)$$(TOKEN)$$(subst $$(NULL) ,$$(TOKEN),$$(strip $$(c_list))) \
					) \
				,\
					/$$(*) \
				)) \
			)$$(strip \
				$$(if \
					$$(filter $$(CURDIR),$$(COMPOSER_LIBRARY)) ,\
					$$(TOKEN) \
				) \
			)\n"; \
	fi

.PHONY: $(CONFIGS)-$(SUBDIRS)$(.)$(1)
$(CONFIGS)-$(SUBDIRS)$(.)$(1): $(addprefix $(CONFIGS)-$(SUBDIRS)$(.)$(1)$(TOKEN),$(COMPOSER_SUBDIRS_LISTING))
$(CONFIGS)-$(SUBDIRS)$(.)$(1):
	@$$(ECHO) ""

.PHONY: $(CONFIGS)-$(SUBDIRS)$(.)$(1)$(TOKEN)%
$(CONFIGS)-$(SUBDIRS)$(.)$(1)$(TOKEN)%:
	@$$(if $$(wildcard $$(CURDIR)/$$(*)/$$(MAKEFILE)),\
		$$(call ENV_MAKE,$$(TESTING_MAKEJOBS),,,COMPOSER_DOITALL_$$(CONFIGS)) \
			--directory $$(CURDIR)/$$(*) \
			$$(CONFIGS)$$(.)$(1); \
	,\
		$$(call $$(NOTHING)-$$(NOTHING),$$(CURDIR)/$$(*),$$(MAKEFILE),$$(PUBLISH)) >&2 \
	)
endef

$(foreach EXPORT,\
	COMPOSER_TARGETS_LISTING \
	COMPOSER_SUBDIRS_LISTING \
	COMPOSER_EXPORTS_LISTING \
	COMPOSER_EXPORTS_FILEEXT \
	COMPOSER_IGNORES_LISTING \
	COMPOSER_IGNORES_FILEEXT \
	,\
	$(eval $(call $(CONFIGS)-$(TARGETS),$(EXPORT))) \
)

########################################
## {{{2 $(TARGETS)
########################################

########################################
### {{{3 $(TARGETS)
########################################

#> $(TARGETS)-$(CHECKIT) > $(TARGETS)-$(CLEANER) > $(TARGETS)-$(PRINTER)

.PHONY: $(TARGETS)
ifneq ($(filter $(TARGETS)%,$(MAKECMDGOALS)),)
.NOTPARALLEL:
endif
$(TARGETS): $(.)set_title-$(TARGETS)
$(TARGETS): $(HEADERS)-$(TARGETS)
$(TARGETS): $(TARGETS)-$(MAKE_DB)
$(TARGETS): $(TARGETS)-$(LISTING)
$(TARGETS): $(TARGETS)-$(PRINTER)
$(TARGETS): $(PRINTER)-$(PRINTER)
$(TARGETS): $(TARGETS)-$(CHECKIT)
$(TARGETS): $(TARGETS)-$(CLEANER)
$(TARGETS):
	@$(ECHO) ""

########################################
### {{{3 $(TARGETS)-$(MAKE_DB)
########################################

.PHONY: $(TARGETS)-$(MAKE_DB)
$(TARGETS)-$(MAKE_DB):
	@$(foreach FILE,\
		$(call COMPOSER_CONV,$(EXPAND),$(sort $(shell $(call $(TARGETS)-$(TARGETS),$(COMPOSER_DEBUGIT)))),1,1,1) \
		,\
		$(eval override NAME := $(word 1,$(subst :, ,$(filter $(FILE),$(subst :=,,$(FILE)))))) \
		$(eval override DEPS := $(word 2,$(subst :, ,$(filter $(FILE),$(subst :=,,$(FILE)))))) \
		$(eval override BASE := $(word 1,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(NAME))))) \
		$(eval override EXTN := $(word 2,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(NAME))))) \
		$(if $(DEPS),\
			$(eval override DEPS := $(subst $(TOKEN), ,$(DEPS))) \
			$(eval override VSRC := $(call c_list_var_source,$(BASE),$(EXTN))) \
			$(eval override SVAL := $(call c_list_var,$(BASE),$(EXTN))) \
		,\
			$(eval override DEPS :=) \
			$(eval override VSRC :=) \
			$(eval override SVAL :=) \
		) \
		$(if $(DEPS),\
			$(ECHO) "$(_M)$(NAME)$(_D) $(_S)$(DIVIDE)"; \
			$(if $(COMPOSER_DEBUGIT),\
				$(foreach DEP,$(DEPS),	$(ECHO) "$(_D)\n\t$(if $(filter $(DEP),$(SVAL)),$(_C)$(DEP),($(_H)$(DEP)$(_D)))";) \
				,\
				$(ECHO) "$(if \
					$(filter-out	$(SVAL),$(DEPS)),$(_D) ($(_H)$(filter-out $(SVAL),$(DEPS))$(_D)))$(if \
					$(filter	$(SVAL),$(DEPS)),$(_D) $(_C)$(filter $(SVAL),$(DEPS)))"; \
			) \
		,\
			$(ECHO) "$(_M)$(subst : ,$(_D) $(_S)$(DIVIDE)$(_D) $(_C),$(subst $(TOKEN), ,$(subst ",\",$(FILE))))"; \
		) \
		$(if $(VSRC),\
			$(ECHO) "$(_D)$(if $(COMPOSER_DEBUGIT),\n\t, )$(_S)#$(MARKER)$(_D) $(_E)$(VSRC)"; \
		) \
		$(ENDOLINE); \
		$(call NEWLINE) \
		$(foreach VAR,$(call COMPOSER_VARIABLES,$(BASE),$(EXTN)),\
			$(eval override OPT := $(firstword $(subst $(TOKEN), ,$(VAR)))) \
			$(eval override SRC := $(lastword $(subst $(TOKEN), ,$(VAR)))) \
			$(eval override VAL := $(strip $(filter-out $(NOTHING),$(subst $(TOKEN), ,\
				$(patsubst $(OPT)$(TOKEN)%,%,\
				$(patsubst %$(TOKEN)$(SRC),%,\
				$(VAR) \
			)))))) \
			$(PRINT) "$(_M)$(NAME)$(_D) $(_S)$(DIVIDE)$(_D) $(_C)$(OPT) :=$(if $(VAL), $(subst ",\",$(VAL)))$(_D) $(_S)#$(MARKER)$(_D) $(_E)$(SRC)"; \
			$(call NEWLINE) \
		) \
	)

########################################
### {{{3 $(TARGETS)-$(LISTING)
########################################

.PHONY: $(TARGETS)-$(LISTING)
$(TARGETS)-$(LISTING):
	@$(foreach FILE,\
		TARGETS \
		SUBDIRS \
		EXPORTS \
		IGNORES \
		,\
		$(call $(HEADERS)-action,COMPOSER_$(FILE),,,$(TARGETS),1); \
		$(foreach LIST,$(COMPOSER_$(FILE)_LISTING),\
			$(LS) --directory $(LIST) $(COLUMN_LS); \
			$(call NEWLINE) \
		) \
		$(if $(COMPOSER_LIBRARY),$(if $(filter \
			EXPORTS \
			IGNORES \
			,\
			$(FILE) \
		),\
			$(call $(HEADERS)-action,COMPOSER_$(FILE),$(COMPOSER_FILEEXT),,$(TARGETS),1); \
			$(foreach LIST,$(COMPOSER_$(FILE)_FILEEXT),\
				$(LS) --directory $(LIST) $(COLUMN_LS); \
				$(call NEWLINE) \
			) \
		)) \
	)

########################################
### {{{3 $(TARGETS)-$(CHECKIT)
########################################

.PHONY: $(TARGETS)-$(CHECKIT)
$(TARGETS)-$(CHECKIT):
	@$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
		$(call $(HEADERS)-action,$(_N)*$(_M)-$(RECURSIVE),,,$(TARGETS),1); \
		$(ECHO) "$(_E)"; \
		$(call $(TARGETS)-$(TARGETS),,$(RECURSIVE)) \
			| $(SED) "s|[ ]+|\n|g" \
			| $(SORT); \
		$(ECHO) "$(_D)"; \
		$(call NEWLINE) \
	)

########################################
### {{{3 $(TARGETS)-$(TARGETS)
########################################

#> update: TYPE_TARGETS
#> update: PANDOC_FILES
override $(TARGETS)-$(TARGETS) = \
	$(if $(wildcard $(call COMPOSER_TMP_FILE,,$(TARGETS))),,\
		$(call $(HEADERS)-note,$(CURDIR),$(_E)$(call COMPOSER_TMP_FILE,1,$(TARGETS)),$(TARGETS)) 1>&2; \
		$(MKDIR) $(COMPOSER_TMP) >/dev/null; \
		$(call $(.)$(LISTING)) 2>/dev/null | $(SED) \
			-e "/^$(MAKEFILE)[:]/d" \
			$(if $(COMPOSER_FILEEXT),-e "/^[^:]+$(subst .,[.],$(COMPOSER_FILEEXT))[:]/d") \
			$(foreach FILE,$(COMPOSER_RESERVED),\
				-e "/^$(shell \
					$(ECHO) "$(FILE)" \
					| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g" \
				)[:$(.)-]/d" \
			) \
			-e "s|[|].*$$||g" \
			-e "s|([=])+[[:space:]]*$$|\\1|g" \
			-e "s|([:])+[[:space:]]*$$||g" \
			-e "s|[[:space:]]*$$||g" \
			-e "s|[[:space:]]+|$(TOKEN)|g" \
			>$(call COMPOSER_TMP_FILE,,$(TARGETS)); \
	) \
	$(CAT) $(call COMPOSER_TMP_FILE,,$(TARGETS)) | $(SED) \
		$(if $(2),\
			-n "/^[^:]+[-]$(2)([:]|$$)/p" \
		,\
			$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
				-e "/^[^:]+[-]$(RECURSIVE)([:]|$$)/d" \
			) \
			$(if $(1),,\
				-e "s|$$|$(TOKEN)|g" \
				$(foreach TDEP,$(sort \
				$(foreach TNAM,$(COMPOSER_TARGETS),\
				$(foreach TTYP,$(TYPE_TARGETS_LIST),\
				$(foreach TFIL,$(call $(COMPOSER_PANDOC)-dependencies,$(TYPE_$(TTYP)),$(TNAM),,1),\
					$(TFIL) \
				)))),\
					-e "s|$(TOKEN)$(shell \
						$(ECHO) "$(TDEP)" \
						| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g" \
					)$(TOKEN)|$(TOKEN)|g" \
				) \
				-e "s|$(TOKEN)$$||g" \
			) \
			-e "s|[:]$$||g" \
		)

########################################
### {{{3 $(TARGETS)-$(CLEANER)
########################################

.PHONY: $(TARGETS)-$(CLEANER)
$(TARGETS)-$(CLEANER):
	@$(call $(CLEANER)-$(CLEANER))

########################################
### {{{3 $(TARGETS)-$(PRINTER)
########################################

.PHONY: $(TARGETS)-$(PRINTER)
$(TARGETS)-$(PRINTER):
#>	@$(call $(HEADERS)-action,$(PRINTER),,,$(TARGETS),1)
	@$(call $(HEADERS)-action,$(TMPL_INPUT),,,$(TARGETS),1)

########################################
## {{{2 $(PROCESS)
########################################

.PHONY: $(PROCESS)
$(PROCESS): $(PROCESS)-$(PROCESS)
$(PROCESS):
	@$(ECHO) ""

.PHONY: $(PROCESS)-%
$(PROCESS)-%:
#>	@$(call PROCPS,$(*),$(CURDIR),$(c_list))
	@$(call PROCPS,$(*),$(COMPOSER_ROOT),$(c_list))

################################################################################
# {{{1 Repository Targets
################################################################################

########################################
## {{{2 $(DOSETUP)
########################################

#> update: $(NOTHING)-%

.PHONY: $(DOSETUP)
$(DOSETUP): $(.)set_title-$(DOSETUP)
$(DOSETUP):
	@$(call $(HEADERS))
ifneq ($(or \
	$(COMPOSER_RELEASE) ,\
	$(filter $(COMPOSER),$(CURDIR)/$(COMPOSER_CMS)/$(MAKEFILE)) \
),)
#> update: $(HEADERS)-note.*$(_H)
	@$(call $(NOTHING)-$(NOTHING),,$(_H)--makefile $(EXPAND)/$(MAKEFILE))
else
	@$(call $(HEADERS)-file,$(CURDIR),$(COMPOSER_CMS))
	@$(call $(INSTALL)-$(MAKEFILE),$(CURDIR)/$(MAKEFILE),-$(INSTALL),$(CURDIR)/$(COMPOSER_CMS)/$(MAKEFILE),1)
	@$(ECHO) "$(_S)"
	@$(MKDIR) $(CURDIR)/$(COMPOSER_CMS) $($(DEBUGIT)-output)
	@$(FIND) $(CURDIR)/$(COMPOSER_CMS) -mindepth 1 -maxdepth 1 -type l \
		| $(SORT) \
		| while read -r FILE; do \
			$(RM) $${FILE} $($(DEBUGIT)-output); \
		done
	@$(ECHO) "$(_D)"
	@$(foreach FILE,\
		$(COMPOSER) \
		$(COMPOSER_ART)/.gitignore \
		$(COMPOSER_SRC) \
		$(COMPOSER_ART) \
		$(foreach FILE,$(REPOSITORIES_LIST),$($(FILE)_DIR)) \
		,\
		if [ ! -e "$(CURDIR)/$(COMPOSER_CMS)/$(notdir $(FILE))" ]; then \
			$(ECHO) "$(_E)"; \
			$(LN) $(FILE) $(CURDIR)/$(COMPOSER_CMS)/$(notdir $(FILE)) $($(DEBUGIT)-output); \
			$(ECHO) "$(_D)"; \
		fi; \
		$(call NEWLINE) \
	)
	@if [ ! -e "$(CURDIR)/.gitignore" ]; then \
		$(ECHO) "$(_E)"; \
		$(CP) $(CURDIR)/$(COMPOSER_CMS)/.gitignore $(CURDIR)/.gitignore; \
		$(ECHO) "$(_D)"; \
	fi
ifeq ($(wildcard $(firstword $(DIFF))),)
	@$(if $(wildcard $(firstword $(DIFF))),,$(call $(NOTHING)-$(NOTHING),,diff))
else
	@$(ECHO) "$(_C)"
	@$(DIFF) \
		$(CURDIR)/$(COMPOSER_CMS)/.gitignore \
		$(CURDIR)/.gitignore \
		|| $(TRUE)
	@$(ECHO) "$(_D)"
endif
endif

########################################
## {{{2 $(CONVICT)
########################################

#> update: $(NOTHING)-%

override GIT_OPTS_CONVICT := \
	--verbose \
	$(if $(c_list),\
		$(call COMPOSER_CONV,.,$(abspath $(c_list)),1,1) ,\
		$(call COMPOSER_CONV,.,$(CURDIR),1,1) \
	)

.PHONY: $(CONVICT)
$(CONVICT): $(.)set_title-$(CONVICT)
$(CONVICT):
	@$(call $(HEADERS))
ifeq ($(wildcard $(firstword $(GIT))),)
	@$(if $(wildcard $(firstword $(GIT))),,$(call $(NOTHING)-$(NOTHING),,git))
else
	@$(call GIT_RUN_COMPOSER,add --all $(GIT_OPTS_CONVICT))
	@$(call GIT_RUN_COMPOSER,commit \
		$(if $(filter $(DOITALL),$(COMPOSER_DOITALL_$(CONVICT))),,--edit) \
		--message='$(call COMPOSER_TIMESTAMP)' \
		$(GIT_OPTS_CONVICT) \
	)
endif

########################################
## {{{2 $(EXPORTS)
########################################

#> $(EXPORTS)-$(@) > $(EXPORTS)-redirect-vars > $(EXPORTS)-redirect-files

########################################
### {{{3 $(EXPORTS)-redirect-vars
########################################

#> update: REDIRECT_[A-Z]*

override REDIRECT_TITLE			:=
override REDIRECT_DISPLAY		:=
override REDIRECT_EXCLUDE		:=
override REDIRECT_TIME			:=

override $(EXPORTS)-redirect-glob :=
override $(EXPORTS)-redirect-files :=
ifneq ($(and \
	$(c_site) ,\
	$(filter $(EXPORTS)%,$(MAKECMDGOALS)) \
),)
override REDIRECT_TITLE			:= $(call COMPOSER_YML_DATA_VAL,helpers.redirect.title)
override REDIRECT_DISPLAY		:= $(call COMPOSER_YML_DATA_VAL,helpers.redirect.display)
override REDIRECT_EXCLUDE		:= $(call COMPOSER_YML_DATA_VAL,helpers.redirect.exclude,, $(NULL))
override REDIRECT_TIME			:= $(call COMPOSER_YML_DATA_VAL,helpers.redirect.time)
#> update: $(HEADERS)-note.*$(_H)
#>$(info $(shell $(call $(HEADERS)-note,$(CURDIR),$(_H)$(REDIRECT_EXCLUDE),$(EXPORTS)-redirect)))
override $(EXPORTS)-redirect-glob := \
	$(foreach FILE,$(COMPOSER_EXPORTS_LISTING),\
		$(if $(filter $(realpath $(CURDIR)/$(FILE)),$(CURDIR)/$(FILE)),,$(FILE)) \
	)
override $(EXPORTS)-redirect-files := \
	$(addprefix $(call COMPOSER_CONV,$(COMPOSER_EXPORT),$(CURDIR),1,1)/,\
	$(filter-out $(subst *,%,$(REDIRECT_EXCLUDE)),\
		$(filter %.$(EXTN_HTML),$($(EXPORTS)-redirect-glob)) \
	))
override $(EXPORTS)-redirect-excl := \
	$(notdir \
	$(filter $(subst *,%,$(REDIRECT_EXCLUDE)),\
		$(filter %.$(EXTN_HTML),$($(EXPORTS)-redirect-glob)) \
	))
#> magic token!
override $(EXPORTS)-redirect-skip := \
	$(notdir \
		$(filter-out %.$(EXTN_HTML),$($(EXPORTS)-redirect-glob)) \
	)
ifneq ($($(EXPORTS)-redirect-excl),)
#> update: $(HEADERS)-note.*$(_H)
$(info $(shell $(call $(NOTHING)-$(NOTHING),,$(_H)$(COMPOSER_YML)$(_D) $(MARKER) $(_H)$(PUBLISH)-helpers.redirect.exclude$(_D) $(MARKER) $(_N)$(REDIRECT_EXCLUDE),$(EXPORTS))))
endif
ifneq ($($(EXPORTS)-redirect-skip),)
#> update: $(HEADERS)-note.*$(_H)
$(info $(shell $(call $(NOTHING)-$(NOTHING),,$(_H)redirect$(_D) $(MARKER) $(_N)!*.$(EXTN_HTML),$(EXPORTS))))
endif
endif

########################################
### {{{3 $(EXPORTS)-redirect-files
########################################

#> update: REDIRECT_[A-Z]*

$($(EXPORTS)-redirect-files): $(filter-out $($(PUBLISH)-cache)%,$(call $(COMPOSER_PANDOC)-dependencies,$(TYPE_HTML),,,1))
$($(EXPORTS)-redirect-files):
#>	@$(call $(HEADERS)-note,$(@),*,$(EXPORTS)-redirect)
	@$(eval override REDIRECT_URL	:= $(shell $(REALPATH) $(CURDIR) $(realpath $(CURDIR)/$(notdir $(@))) 2>/dev/null))
	@$(eval override $(@)_BASE	:= $(word 1,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$(@)))))
	@$(eval override $(@)_LIST	:= $(COMPOSER_TMP)/$(EXPORTS)-redirect$(_)$(notdir $(@))$(COMPOSER_FILEEXT_DEFAULT))
#>	@$(call $(HEADERS)-action,$(CURDIR),$(notdir $(@)),$(if $(REDIRECT_URL),$(REDIRECT_URL),$(NOTHING)),$(EXPORTS))
#>		$(call $(NOTHING)-$(NOTHING),,$(notdir $(@))$(_D) $(MARKER) $(_N)$(EXPAND),$(EXPORTS))
	@$(if $(REDIRECT_URL),\
		$(call $(HEADERS)-note,$(CURDIR),$(notdir $(@))$(_D) $(MARKER) $(_E)$(REDIRECT_URL),$(EXPORTS),redirect) ,\
		$(call $(NOTHING)-$(NOTHING),,$(notdir $(@))$(_D) $(MARKER) $(_N)$(EXPAND),redirect) \
	)
	@if [ -z "$(REDIRECT_URL)" ]; then \
		exit 1; \
	fi
	@$(ECHO) "$(_S)"
	@$(MKDIR) \
		$(abspath $(dir $($(@)_BASE))) \
		$(abspath $(dir $($(@)_LIST))) \
		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
	@$(call DO_HEREDOC,HEREDOC_REDIRECT_MD)		>$($(@)_LIST)
	@$(call DO_HEREDOC,HEREDOC_REDIRECT_YML)	>$($(@)_BASE).$(EXTN_HTML).yml
	@$(SED) -n "1,/^---$$/p" $($(@)_LIST) \
		| $(YQ_WRITE) ".header-includes" \
		| $(call COMPOSER_YML_DATA_PARSE) \
							>$($(@)_BASE).$(EXTN_HTML).header
#>	@$(TOUCH) \
#>		$($(@)_LIST) \
#>		$($(@)_BASE).$(EXTN_HTML).yml \
#>		$($(@)_BASE).$(EXTN_HTML).header
	@$(MAKE) \
		$(COMPOSER_PANDOC) \
		c_site="1" \
		c_type="$(TYPE_HTML)" \
		c_base="$($(@)_BASE)" \
		c_list="$($(@)_LIST)"
	@$(ECHO) "$(_S)"
	@$(RM) \
		$($(@)_BASE).$(EXTN_HTML).yml \
		$($(@)_BASE).$(EXTN_HTML).header \
		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

########################################
### {{{3 $(EXPORTS)
########################################

#> update: $(NOTHING)-%

override $(EXPORTS)-$(LISTING) := \

override $(EXPORTS)-$(LISTING)-done := \
	$($(EXPORTS)-redirect-files) \
	$(EXPORTS)-$(CLEANER) \
	$(if $(and \
		$(filter $(MAKELEVEL),0) ,\
		$(COMPOSER_DOITALL_$(EXPORTS)) \
	),\
		$(EXPORTS)-$(PUBLISH) \
	) \

$(EXPORTS)-$(CLEANER) \
$(EXPORTS)-$(PUBLISH) \
: | \
	$($(EXPORTS)-redirect-files)

$(EXPORTS)-$(PUBLISH) \
: | \
	$(EXPORTS)-$(CLEANER)

########################################
### {{{3 $(EXPORTS)-$(CONFIGS)
########################################

override $(EXPORTS)-$(CONFIGS) = \
	$(if $(or \
		$(C_EXPORT_DESTDIR) ,\
		$(C_EXPORT_GITREPO) ,\
		$(C_EXPORT_GITBNCH) ,\
		$(C_EXPORT_FIRACCT) ,\
		$(C_EXPORT_FIRPROJ) ,\
		$(1) ,\
	),\
		$(foreach FILE,\
			C_EXPORT_DESTDIR \
			C_EXPORT_GITREPO \
			C_EXPORT_GITBNCH \
			C_EXPORT_FIRACCT \
			C_EXPORT_FIRPROJ \
			,\
			$(call $(HEADERS)-options,$(FILE)); \
		) \
		$(call $(HEADERS)-line); \
	)

########################################
### {{{3 $(EXPORTS)-$(TARGETS)
########################################

#> update: $(NOTHING)-%

#> update: $(TARGETS) := $(sort
override $(EXPORTS)-$(TARGETS) := $(sort \
	$(if $(COMPOSER_EXPORTS_LISTING),\
		$(EXPORTS)-$(EXPORTS) \
	) \
)

########################################
### {{{3 $(EXPORTS)-$(EXPORTS)
########################################

.PHONY: $(EXPORTS)-$(EXPORTS)
$(EXPORTS)-$(EXPORTS):
ifeq ($(wildcard $(firstword $(RSYNC))),)
	@$(if $(wildcard $(firstword $(RSYNC))),,$(call $(NOTHING)-$(NOTHING),,rsync))
	@exit 1
else
#>	@$(call $(HEADERS)-action,$(CURDIR),$(notdir $(word 1,$(RSYNC))),$(call COMPOSER_TMP_FILE,1,$(EXPORTS)),$(EXPORTS))
	@$(call $(HEADERS)-note,$(CURDIR),$(notdir $(word 1,$(RSYNC)))$(_D) $(MARKER) $(_E)$(call COMPOSER_TMP_FILE,1,$(EXPORTS)),$(EXPORTS))
	@$(ECHO) "$(_S)"
	@$(MKDIR) $(call COMPOSER_CONV,$(COMPOSER_EXPORT),$(CURDIR),1,1) $($(DEBUGIT)-output)
	@$(MKDIR) $(COMPOSER_TMP) $($(DEBUGIT)-output)
	@$(ECHO) "$(_F)"
	@$(ECHO) "" >$(call COMPOSER_TMP_FILE,,$(EXPORTS))
	@$(foreach FILE,$(COMPOSER_SUBDIRS_LISTING),\
		$(ECHO) "P_/$(FILE)\n" >>$(call COMPOSER_TMP_FILE,,$(EXPORTS)) \
		$(call NEWLINE) \
	)
	@$(foreach FILE,$(COMPOSER_EXPORTS_LISTING),\
		$(ECHO) "$(if $(filter $(FILE),$(notdir $($(EXPORTS)-redirect-files))),P,+)_/$(FILE)\n" >>$(call COMPOSER_TMP_FILE,,$(EXPORTS)) \
		$(call NEWLINE) \
	)
	@$(ECHO) "-_/*\n" >>$(call COMPOSER_TMP_FILE,,$(EXPORTS))
	@$(ECHO) "$(_N)"
#> magic token!
	@$(RSYNC) \
		--copy-links \
		--delete-excluded \
		--filter="merge $(call COMPOSER_TMP_FILE,,$(EXPORTS))" \
		$(call COMPOSER_CONV,$(COMPOSER_ROOT),$(CURDIR),1,1)/ \
		$(call COMPOSER_CONV,$(COMPOSER_EXPORT),$(CURDIR),1,1) \
		$(if $(COMPOSER_DOITALL_$(EXPORTS)),\
			$($(DEBUGIT)-output) \
		)
	@$(ECHO) "$(_D)"
ifneq ($(COMPOSER_DOITALL_$(EXPORTS)),)
#>	@$(LINERULE)
#>	@$(call $(HEADERS)-linerule)
endif
endif

########################################
### {{{3 $(EXPORTS)-$(PUBLISH)
########################################

#> update: $(NOTHING)-%

.PHONY: $(EXPORTS)-$(PUBLISH)
$(EXPORTS)-$(PUBLISH):
ifeq ($(COMPOSER_DOITALL_$(EXPORTS)),)
	@$(call $(HEADERS))
	@$(call $(EXPORTS)-$(CONFIGS),1)
else
#>	@$(LINERULE)
	@$(call $(HEADERS)-linerule,1)
endif
ifeq ($(filter $(COMPOSER_ROOT)/%,$(COMPOSER_EXPORT)),)
#> update: $(HEADERS)-note.*$(_H)
	@$(call $(NOTHING)-$(NOTHING),$(COMPOSER_EXPORT),$(_H)C_EXPORT_DESTDIR$(_D) $(MARKER) $(_H)COMPOSER_ROOT)
else
ifeq ($(and \
	$(C_EXPORT_GITREPO) ,\
	$(C_EXPORT_GITBNCH) \
),)
	@$(call $(NOTHING)-$(NOTHING),,$(EXPORTS)-git)
else ifeq ($(wildcard $(firstword $(GIT))),)
	@$(if $(wildcard $(firstword $(GIT))),,$(call $(NOTHING)-$(NOTHING),,git))
else
	@$(call GIT_RUN_COMPOSER,subtree split $(if $(COMPOSER_DEBUGIT),-d) --prefix "$(call COMPOSER_CONV,,$(COMPOSER_EXPORT),1)" --branch "$(C_EXPORT_GITBNCH)")
	@$(call GIT_RUN_COMPOSER,log --max-count="$(GIT_LOG_COUNT)" --pretty=format:'$(GIT_LOG_FORMAT)' "$(C_EXPORT_GITBNCH)")
	@$(ENDOLINE)
	@$(call GIT_RUN_COMPOSER,push --force "$(C_EXPORT_GITREPO)" "$(C_EXPORT_GITBNCH)")
endif
ifeq ($(and \
	$(C_EXPORT_FIRACCT) ,\
	$(C_EXPORT_FIRPROJ) \
),)
	@$(call $(NOTHING)-$(NOTHING),,$(EXPORTS)-firebase)
else ifeq ($(wildcard $(firstword $(FIREBASE))),)
#> update: $(HEADERS)-note.*$(_H)
#>	@$(if $(wildcard $(firstword $(FIREBASE))),,$(call $(NOTHING)-$(NOTHING),,firebase))
	@$(call $(NOTHING)-$(NOTHING),,firebase$(_D) $(MARKER) $(_H)$(UPGRADE)-$(notdir $(FIREBASE_DIR)))
else
ifeq ($(wildcard $(COMPOSER_ROOT)/firebase.json),)
	@$(call $(HEADERS)-action,$(COMPOSER_ROOT),firebase,init,$(EXPORTS),1)
	@$(call FIREBASE_RUN) \
		--interactive \
		login
	@$(call FIREBASE_RUN) \
		--account $(C_EXPORT_FIRACCT) \
		--project $(C_EXPORT_FIRPROJ) \
		--interactive \
		init hosting
endif
	@$(call $(HEADERS)-action,$(COMPOSER_ROOT),firebase,,$(EXPORTS),1)
	@$(call FIREBASE_RUN) \
		--config $(COMPOSER_ROOT)/firebase.json \
		--account $(C_EXPORT_FIRACCT) \
		--project $(C_EXPORT_FIRPROJ) \
		--non-interactive \
		projects:list
	@$(call FIREBASE_RUN) \
		--config $(COMPOSER_ROOT)/firebase.json \
		--account $(C_EXPORT_FIRACCT) \
		--project $(C_EXPORT_FIRPROJ) \
		--non-interactive \
		deploy \
			--public $(call COMPOSER_CONV,,$(COMPOSER_EXPORT),1) \
			--only hosting
endif
endif

########################################
### {{{3 $(EXPORTS)-$(CLEANER)
########################################

.PHONY: $(EXPORTS)-$(CLEANER)
$(EXPORTS)-$(CLEANER):
	@$(call $(CLEANER)-$(CLEANER))
ifeq ($(MAKELEVEL),0)
ifneq ($(wildcard $(COMPOSER_EXPORT)),)
	@$(call $(HEADERS)-action,$(COMPOSER_EXPORT),empty,directories,$(EXPORTS),1)
	@while [ -n "$$($(FIND) $(COMPOSER_EXPORT) -type d -empty)" ]; do \
		$(FIND) $(COMPOSER_EXPORT) -type d -empty \
		| $(SED) "s|^$(COMPOSER_EXPORT_REGEX)[/]||g" \
		| while read -r FILE; do \
			$(call $(HEADERS)-rm,$(COMPOSER_EXPORT),$${FILE}); \
			$(ECHO) "$(_S)"; \
			$(RM) --dir $(COMPOSER_EXPORT)/$${FILE} $($(DEBUGIT)-output); \
			$(ECHO) "$(_D)"; \
		done; \
	done
	@$(call $(HEADERS)-action,$(COMPOSER_EXPORT),empty,files,$(EXPORTS),1)
	@cd $(COMPOSER_EXPORT) && $(FIND) $(COMPOSER_EXPORT) -empty \
		| $(SED) "s|^$(COMPOSER_EXPORT_REGEX)[/]||g" \
		| $(SORT) \
		| while read -r FILE; do \
			$(LS) --directory $${FILE} $(COLUMN_LS); \
		done
endif
endif

################################################################################
# {{{1 Composer Targets
################################################################################

########################################
## {{{2 $(PUBLISH)
########################################

#> $(PUBLISH)-cache > $(PUBLISH)-library > $(EXAMPLE) > $(TARGETS) > $(PUBLISH) > $(CLEANER) > $(PRINTER)

#> update: $(PUBLISH)-$(*) + $(DOITALL)-$(*)

########################################
### {{{3 $(PUBLISH)
########################################

override $(PUBLISH)-$(LISTING) := \

override $(PUBLISH)-$(LISTING)-done := \
	$(PUBLISH)-$(CLEANER)-$(DOITALL) \

ifneq ($(PUBLISH_MAKECMDGOAL),)
override $(PUBLISH)-$(LISTING)-done += \
	$(PUBLISH)-library-done
endif

########################################
### {{{3 $(PUBLISH)-$(TARGETS)
########################################

#> update: $(PUBLISH).*$(MAKECMDGOALS)
#> update: $(TARGETS) := $(sort

override $(PUBLISH)-$(TARGETS) :=
ifneq ($(PUBLISH_MAKECMDGOAL),)
override $(PUBLISH)-$(TARGETS) := $(sort \
	$($(COMPOSER_PANDOC)-$(LISTING)) \
	$($(COMPOSER_PANDOC)-$(TARGETS)) \
)
endif

########################################
### {{{3 $(PUBLISH)-$(CLEANER)
########################################

#> $(@) > $(LISTING) > $(TARGETS) > $(CLEANER)

########################################
#### {{{4 $(PUBLISH)-$(CLEANER)-$(DOITALL)
########################################

.PHONY: $(PUBLISH)-$(CLEANER)-$(DOITALL)
$(PUBLISH)-$(CLEANER)-$(DOITALL):
	@$(call $(CLEANER)-$(CLEANER))

########################################
#### {{{4 $(PUBLISH)-$(CLEANER)
########################################

.PHONY: $(PUBLISH)-$(CLEANER)
$(PUBLISH)-$(CLEANER): $(.)set_title-$(PUBLISH)-$(CLEANER)
$(PUBLISH)-$(CLEANER): $(PUBLISH)-$(CLEANER)-$(HEADERS)
$(PUBLISH)-$(CLEANER): $(PUBLISH)-$(CLEANER)-$(CLEANER)
$(PUBLISH)-$(CLEANER): $(PUBLISH)-$(CLEANER)-$(TARGETS)
$(PUBLISH)-$(CLEANER):
	@$(ECHO) ""

.PHONY: $(PUBLISH)-$(CLEANER)-$(HEADERS)
$(PUBLISH)-$(CLEANER)-$(HEADERS):
	@$(call $(HEADERS),$(PUBLISH)-$(CLEANER))

########################################
#### {{{4 $(PUBLISH)-$(CLEANER)-$(TARGETS)
########################################

#> update: WILDCARD_YML

#> update: $(TARGETS) := $(sort
override $(PUBLISH)-$(CLEANER)-$(TARGETS) := $(sort \
	$(addprefix $(PUBLISH)-$(CLEANER)-,\
		$(wildcard $($(PUBLISH)-cache-root)*) \
	) \
)

.PHONY: $(PUBLISH)-$(CLEANER)-$(TARGETS)
$(PUBLISH)-$(CLEANER)-$(TARGETS): $(PUBLISH)-$(CLEANER)-$(HEADERS)
$(PUBLISH)-$(CLEANER)-$(TARGETS): $($(PUBLISH)-$(CLEANER)-$(TARGETS))
$(PUBLISH)-$(CLEANER)-$(TARGETS):
	@$(ECHO) ""

.PHONY: $($(PUBLISH)-$(CLEANER)-$(TARGETS))
$($(PUBLISH)-$(CLEANER)-$(TARGETS)): $(PUBLISH)-$(CLEANER)-$(HEADERS)
$($(PUBLISH)-$(CLEANER)-$(TARGETS)):
	@$(eval override $(@) := $(patsubst $(PUBLISH)-$(CLEANER)-%,%,$(@)))
	@if [ -f "$($(@))" ]; then \
		$(call $(HEADERS)-rm,$(abspath $(dir $($(@)))),$(notdir $($(@)))); \
		$(ECHO) "$(_S)"; \
		$(RM) $($(@)) $($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
	fi

########################################
#### {{{4 $(PUBLISH)-$(CLEANER)-$(CLEANER)
########################################

.PHONY: $(PUBLISH)-$(CLEANER)-$(CLEANER)
$(PUBLISH)-$(CLEANER)-$(CLEANER): $(PUBLISH)-$(CLEANER)-$(HEADERS)
$(PUBLISH)-$(CLEANER)-$(CLEANER):
	@$(call $(PUBLISH)-$(CLEANER)-$(CLEANER))

override $(PUBLISH)-$(CLEANER)-$(CLEANER) = \
	if	[ -n "$(COMPOSER_LIBRARY)" ] && \
		[ -d "$(COMPOSER_LIBRARY)" ] && \
		[ "$(CURDIR)" = "$(COMPOSER_LIBRARY_ROOT)" ]; \
	then \
		$(call $(HEADERS)-rm,$(COMPOSER_LIBRARY_ROOT),$(notdir $(COMPOSER_LIBRARY))); \
		$(ECHO) "$(_S)"; \
		$(RM) --recursive $(COMPOSER_LIBRARY) $($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
	fi

########################################
### {{{3 $(PUBLISH)-$(PUBLISH)
########################################

########################################
#### {{{4 $(PUBLISH)-$(PUBLISH)
########################################

override $(PUBLISH)-$(PUBLISH) = \
	HEADER="$(INCLUDE_FILE_HEADER)"; \
	FOOTER="$(INCLUDE_FILE_FOOTER)"; \
	$(ECHO) "$(_E)"; \
	$(ECHO) "" >$(1); \
	$(ECHO) "<!-- $(PUBLISH)-$(PUBLISH)-metainfo $(MARKER) $(call COMPOSER_CONV,$(EXPAND),$(word 1,$(call c_list_var)),1,1) -->\n" $($(PUBLISH)-$(DEBUGIT)-output); \
	$(call PUBLISH_SH_RUN) metainfo-block $(SPECIAL_VAL) $(word 1,$(call c_list_var)) \
		$($(PUBLISH)-$(DEBUGIT)-date) \
		| $(TEE) --append $(1) $($(PUBLISH)-$(DEBUGIT)-output); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi; \
	$(call $(PUBLISH)-$(PUBLISH)-cache,$(1),$($(PUBLISH)-caches-begin)); \
	if [ -n "$${HEADER}" ]; then $(call $(PUBLISH)-$(PUBLISH)-file,$(1),$${HEADER}); fi; \
	$(call $(PUBLISH)-$(PUBLISH)-file,$(1),$(call c_list_var)); \
	if [ -n "$${FOOTER}" ]; then $(call $(PUBLISH)-$(PUBLISH)-file,$(1),$${FOOTER}); fi; \
	$(call $(PUBLISH)-$(PUBLISH)-cache,$(1),$($(PUBLISH)-caches-end)); \
	$(ECHO) "$(_D)"

override $(PUBLISH)-$(PUBLISH)-cache = \
	for FILE in $(2); do \
		$(ECHO) "<!-- $(PUBLISH)-$(PUBLISH)-cache $(MARKER) $($(PUBLISH)-cache).$${FILE}.$(EXTN_HTML) -->\n" \
			| $(SED) "s|$(COMPOSER_ROOT_REGEX)|$(EXPAND)|g"; \
		$(CAT) $($(PUBLISH)-cache).$${FILE}.$(EXTN_HTML); \
	done \
		| $(TEE) --append $(1) $($(PUBLISH)-$(DEBUGIT)-output); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi

override $(PUBLISH)-$(PUBLISH)-file = \
	{ \
		$(ECHO) "<!-- $(PUBLISH)-$(PUBLISH)-file $(MARKER) $(2) -->\n" \
			| $(SED) "s|$(COMPOSER_ROOT_REGEX)|$(EXPAND)|g"; \
		$(call PUBLISH_SH_RUN,$(word 1,$(call c_list_var))) $(2) \
			$($(PUBLISH)-$(DEBUGIT)-date) \
			; \
	} \
		| $(TEE) --append $(1) $($(PUBLISH)-$(DEBUGIT)-output); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi

########################################
#### {{{4 $(PUBLISH)-$(PUBLISH)-helpers
########################################

override $(PUBLISH)-$(PUBLISH)-helpers = \
	$(eval override HELPER := $(if $(filter metalist-%,$(2)),metalist,$(2))) \
	$(eval override TAGGER := $(if $(filter metalist-%,$(2)),$(patsubst metalist-%,%,$(2)))) \
	$(eval override DOFILE := $(1).$(HELPER)$(if $(TAGGER),-$(TAGGER))) \
	MENU="$$($(SED) -n "s|^$(PUBLISH_CMD_BEG) ($(HELPER)-menu$(if $(TAGGER), $(TAGGER)).*) $(PUBLISH_CMD_END)$$|\1|gp" $(1) | $(HEAD) -n1)"; \
	LIST="$$($(SED) -n "s|^$(PUBLISH_CMD_BEG) ($(HELPER)-list$(if $(TAGGER), $(TAGGER)).*) $(PUBLISH_CMD_END)$$|\1|gp" $(1) | $(HEAD) -n1)"; \
	if	[ -n "$${MENU}" ] || \
		[ -n "$${LIST}" ]; \
	then \
		MENU="$$($(ECHO) "$${MENU}" | $(SED) "s|^$(HELPER)-menu[[:space:]]*||g")"; \
		LIST="$$($(ECHO) "$${LIST}" | $(SED) "s|^$(HELPER)-list[[:space:]]*||g")"; \
		$(call $(HEADERS)-note,$(1),$(patsubst metalist-%,metalist (%),$(2)),$(PUBLISH)); \
		$(ECHO) "$(_E)"; \
		$(ECHO) "" >$(DOFILE)-menu; \
		$(ECHO) "" >$(DOFILE)-list; \
		$(call $(PUBLISH)-$(PUBLISH)-$(HELPER),$(1),$(TAGGER)); \
		$(PANDOC_MD_TO_HTML) $(DOFILE)-menu \
			>$(DOFILE)-menu-done; \
			if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi; \
		$(call PUBLISH_SH_RUN) $(DOFILE)-list \
			| $(SED) "/[/]$$( \
					$(ECHO) "$(notdir $(DOFILE)-list)" \
					| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g" \
				) -->$$/d" \
			>$(DOFILE)-list-done; \
			if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi; \
		$(call $(PUBLISH)-$(PUBLISH)-$(HELPER)-done,$(1),$(TAGGER)); \
		$(ECHO) "$(_S)"; \
		if [ -n "$(COMPOSER_DEBUGIT)" ]; then \
			$(MV) $(DOFILE)-menu $(DOFILE)-menu-src $($(DEBUGIT)-output); \
			$(MV) $(DOFILE)-list $(DOFILE)-list-src $($(DEBUGIT)-output); \
		fi; \
		$(MV) $(DOFILE)-menu-done $(DOFILE)-menu $($(DEBUGIT)-output); \
		$(MV) $(DOFILE)-list-done $(DOFILE)-list $($(DEBUGIT)-output); \
		$(SED) -i "/^$(PUBLISH_CMD_BEG) $(HELPER)-menu$(if $(TAGGER), $(TAGGER)).* $(PUBLISH_CMD_END)$$/r $(DOFILE)-menu" $(1); \
		$(SED) -i "/^$(PUBLISH_CMD_BEG) $(HELPER)-list$(if $(TAGGER), $(TAGGER)).* $(PUBLISH_CMD_END)$$/r $(DOFILE)-list" $(1); \
		if [ -z "$(COMPOSER_DEBUGIT)" ]; then \
			$(RM) $(DOFILE)-menu $($(DEBUGIT)-output); \
			$(RM) $(DOFILE)-list $($(DEBUGIT)-output); \
		fi; \
		$(ECHO) "$(_D)"; \
	fi

########################################
#### {{{4 $(PUBLISH)-$(PUBLISH)-metainfo
########################################

#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	this metainfo-block is not accounting for c_list_match...?

override $(PUBLISH)-$(PUBLISH)-metainfo = \
	$(call PUBLISH_SH_RUN) metainfo-block . $(1) \
		$($(PUBLISH)-$(DEBUGIT)-date) \
							>>$(1).metainfo-list; \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi; \
	$(ECHO) "\n"					>>$(1).metainfo-list

override $(PUBLISH)-$(PUBLISH)-metainfo-done = \
	$(ECHO) ""

########################################
#### {{{4 $(PUBLISH)-$(PUBLISH)-metalist
########################################

#> update: title / date / metalist:*

override $(PUBLISH)-$(PUBLISH)-metalist = \
	META="$$( \
		$(call PUBLISH_SH_RUN) metainfo-block "$(2)" $(call c_list_var) \
			$($(PUBLISH)-$(DEBUGIT)-date) \
	)"; \
	$(ECHO) "$${META}\n" \
		| $(HEAD) -n1 \
		>>$(1).metalist-$(2)-list; \
	$(ECHO) "$${META}\n" \
		| $(TAIL) -n+2 \
		| $(SED) "s|^|  * |g" \
		>>$(1).metalist-$(2)-menu

override $(PUBLISH)-$(PUBLISH)-metalist-done = \
	$(SED) -i \
		-e "1d" \
		-e '$$d' \
		-e "s|^[<]li[>]|<li class=\"breadcrumb-item\">|g" \
		$(1).metalist-$(2)-menu-done

########################################
#### {{{4 $(PUBLISH)-$(PUBLISH)-contents
########################################

#> update: $(HELPOUT)-$(TARGETS)-format

#>			LIST_TXT="$${TXT}"; \
#>			if [ "$${LIST}" = "$(SPECIAL_VAL)" ]; then \
#>				LIST_TXT="$$( ... )"; \
#>			fi
override $(PUBLISH)-$(PUBLISH)-contents = \
	PAST="$$( \
		$(filter-out --strip-comments,$(PANDOC_MD_TO_JSON)) $(1) \
		| $(YQ_WRITE) \
			"[.. | select(has(\"t\")) | select( \
				(.t == \"Header\") or \
				(select(.t == \"RawBlock\") | .c[1] | contains(\"<!-- $(PUBLISH)-header $(DIVIDE) start $(MARKER) \")) \
			) | .c]" \
		| $(SED) "s|\\\\|\\\\\\\\|g" \
	)"; \
	ROOT=; \
	if [ -n "$$($(ECHO) "$${MENU}" | $(SED) -n "/^$(MENU_SELF)/p")" ]; then \
		ROOT="$(MENU_SELF)"; \
		MENU="$${MENU/\#$(MENU_SELF)}"; \
	fi; \
	if [ -z "$${MENU}" ]; then				MENU_MAX="$(DEPTH_MAX)"; \
		elif [ "$${MENU}" = "$(SPECIAL_VAL)" ]; then	MENU_MAX="$(DEPTH_MAX)"; \
		else						MENU_MAX="$${MENU}"; \
		fi; \
	if [ -z "$${LIST}" ]; then				LIST_MAX="$(DEPTH_MAX)"; \
		elif [ "$${LIST}" = "$(SPECIAL_VAL)" ]; then	LIST_MAX="$(DEPTH_MAX)"; \
		else						LIST_MAX="$${LIST}"; \
		fi; \
	CNT="$$($(ECHO) "$${PAST}" | $(YQ_WRITE) "length")"; \
	NUM="0"; while [ "$${NUM}" -lt "$${CNT}" ]; do \
		MENU_HDR="$(SPECIAL_VAL)"; \
		LIST_HDR="$(SPECIAL_VAL)"; \
		LVL="$$($(ECHO) "$${PAST}" | $(YQ_WRITE) ".[$${NUM}][0]")"; \
		if [ "$${LVL}" = "html" ]; then \
			LNK="$$($(ECHO) "$${PAST}" | $(YQ_WRITE) ".[$${NUM}][1]")"; \
			LVL="$$($(ECHO) "$${LNK}" | $(SED) "s|^<!-- $(PUBLISH)-header $(DIVIDE) start $(MARKER) ([0-9]+) (.*) -->$$|\1|g")"; \
			TXT="$$($(ECHO) "$${LNK}" | $(SED) "s|^<!-- $(PUBLISH)-header $(DIVIDE) start $(MARKER) ([0-9]+) (.*) -->$$|\2|g")"; \
			TTL="$$( \
				$(ECHO) "$${TXT}" | $(SED) "s|^(.*)$$( \
					$(ECHO) "$(HTML_HIDE)" \
					| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g" \
				)(.*)$$|\1|g" \
			)"; \
			LNK="$$($(call $(HELPOUT)-$(TARGETS)-format,$${TTL}))"; \
			if [ -z "$${LNK}" ]; then \
				LNK="$${TTL}"; \
			fi; \
		else \
			if [ "$${MENU}" = "$(SPECIAL_VAL)" ]; then MENU_HDR=; fi; \
			if [ "$${LIST}" = "$(SPECIAL_VAL)" ]; then LIST_HDR=; fi; \
			LNK="$$($(ECHO) "$${PAST}" | $(YQ_WRITE) ".[$${NUM}][1][0]")"; \
			LEN="$$($(ECHO) "$${PAST}" | $(YQ_WRITE) ".[$${NUM}][2] | length")"; \
			TXT=; STR="0"; while [ "$${STR}" -lt "$${LEN}" ]; do \
				TYP="$$( \
					$(ECHO) "$${PAST}" \
					| $(YQ_WRITE) ".[$${NUM}][2][$${STR}].[\"t\"]" \
				)"; \
				if [ "$${TYP}" = "Space" ]; then \
					TXT="$${TXT} "; \
				elif [ "$${TYP}" = "Code" ]; then \
					TXT="$${TXT}$$( \
						$(ECHO) "$${PAST}" \
						| $(YQ_WRITE) ".[$${NUM}][2][$${STR}].[\"c\"][1]" \
					)"; \
				elif [ "$${TYP}" = "Str" ]; then \
					TXT="$${TXT}$$( \
						$(ECHO) "$${PAST}" \
						| $(YQ_WRITE) ".[$${NUM}][2][$${STR}].[\"c\"]" \
					)"; \
				fi; \
				STR="$$($(EXPR) $${STR} + 1)"; \
			done; \
		fi; \
		$(ECHO) "$(MARKER) $${LVL}" $($(DEBUGIT)-output); \
		if [ -n "$${MENU_HDR}" ] && [ -n "$${TXT}" ] && [ "$${LVL}" -le "$${MENU_MAX}" ]; then \
			if [ "$${LVL}" = "1" ]; then	$(ECHO) "  *"				>>$(1).contents-menu; \
			elif [ "$${LVL}" = "2" ]; then	$(ECHO) "    *"				>>$(1).contents-menu; \
			elif [ "$${LVL}" = "3" ]; then	$(ECHO) "        *"			>>$(1).contents-menu; \
			elif [ "$${LVL}" = "4" ]; then	$(ECHO) "            *"			>>$(1).contents-menu; \
			elif [ "$${LVL}" = "5" ]; then	$(ECHO) "                *"		>>$(1).contents-menu; \
			elif [ "$${LVL}" = "6" ]; then	$(ECHO) "                    *"		>>$(1).contents-menu; \
			fi; \
			MENU_TXT="$$( \
				$(ECHO) "$${TXT}" | $(SED) "s|^(.*)$$( \
					$(ECHO) "$(HTML_HIDE)" \
					| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g" \
				)(.*)$$|\1|g" \
			)"; \
			$(ECHO) " [$${MENU_TXT}](\#$${LNK}){.dropdown-item}\n"			>>$(1).contents-menu; \
			$(ECHO) " menu" $($(DEBUGIT)-output); \
		else \
			$(ECHO) "    -" $($(DEBUGIT)-output); \
		fi; \
		if [ -n "$${LIST_HDR}" ] && [ -n "$${TXT}" ] && [ "$${LVL}" -le "$${LIST_MAX}" ]; then \
			if [ "$${LVL}" = "1" ]; then	$(ECHO) "  *"				>>$(1).contents-list; \
			elif [ "$${LVL}" = "2" ]; then	$(ECHO) "    *"				>>$(1).contents-list; \
			elif [ "$${LVL}" = "3" ]; then	$(ECHO) "        *"			>>$(1).contents-list; \
			elif [ "$${LVL}" = "4" ]; then	$(ECHO) "            *"			>>$(1).contents-list; \
			elif [ "$${LVL}" = "5" ]; then	$(ECHO) "                *"		>>$(1).contents-list; \
			elif [ "$${LVL}" = "6" ]; then	$(ECHO) "                    *"		>>$(1).contents-list; \
			fi; \
			LIST_TXT="$$( \
				$(ECHO) "$${TXT}" | $(SED) "s|^(.*)$$( \
					$(ECHO) "$(HTML_HIDE)" \
					| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g" \
				)(.*)$$|\1|g" \
			)"; \
			$(ECHO) " [$${LIST_TXT}](\#$${LNK})\n"					>>$(1).contents-list; \
			$(ECHO) " list" $($(DEBUGIT)-output); \
		else \
			$(ECHO) "    -" $($(DEBUGIT)-output); \
		fi; \
		$(ECHO) " $(DIVIDE) $${TXT}\n" $($(DEBUGIT)-output); \
		NUM="$$($(EXPR) $${NUM} + 1)"; \
	done; \
	if [ -n "$${ROOT}" ]; then \
		$(SED) -i \
			-e "s|^  \* (.+)$$|\n\1\n|g" \
			-e "s|^    \* |  * |g" \
			-e "s|^    ||g" \
			$(1).contents-menu; \
	fi

override $(PUBLISH)-$(PUBLISH)-contents-done = \
	if [ -n "$${ROOT}" ]; then \
		$(call HEREDOC_COMPOSER_YML_README_HACK) $(1).contents-menu-done; \
		R_DD="<li class=\"nav-item dropdown\">"; \
		R_UL="<ul class=\"$(COMPOSER_TINYNAME)-menu-$(call COMPOSER_YML_DATA_VAL,config.cols.break) dropdown-menu\">"; \
		R_CL="class=\"nav-link dropdown-toggle\" data-bs-toggle=\"dropdown\""; \
		$(SED) -i "    N; s|^[<]p[>](.*)class[=][\"][^\"]+[\"](.*)[<][/]p[>]\n[<]ul[>]$$|</li>\n$${R_DD}\n\1$${R_CL}\2\n$${R_UL}|g" $(1).contents-menu-done; \
		$(SED) -i "1n; N; s|^[<]p[>](.*)class[=][\"][^\"]+[\"](.*)[<][/]p[>]\n[<]ul[>]$$|</li>\n$${R_DD}\n\1$${R_CL}\2\n$${R_UL}|g" $(1).contents-menu-done; \
		$(SED) -i "    N; s|^[<]p[>](.*)class[=][\"][^\"]+[\"](.*)[<][/]p[>]\n[<]ul[>]$$|</li>\n$${R_DD}\n\1$${R_CL}\2\n$${R_UL}|g" $(1).contents-menu-done; \
		$(SED) -i "1n; N; s|^[<]p[>](.*)class[=][\"][^\"]+[\"](.*)[<][/]p[>]\n[<]ul[>]$$|</li>\n$${R_DD}\n\1$${R_CL}\2\n$${R_UL}|g" $(1).contents-menu-done; \
		$(ECHO) "</li>\n\n" >>$(1).contents-menu-done; \
	fi; \
	$(SED) -i \
		-e "1d" \
		-e '$$d' \
		-e "s|^([<]ul)([>])$$|\1 class=\"$(COMPOSER_TINYNAME)-menu-list\"\2|g" \
		$(1).contents-menu-done

########################################
#### {{{4 $(PUBLISH)-$(PUBLISH)-readtime
########################################

override $(PUBLISH)-$(PUBLISH)-readtime = \
	WORD="$$( \
		$(call PUBLISH_SH_RUN) $(call c_list_var) \
		$($(PUBLISH)-$(DEBUGIT)-date) \
		| $(PANDOC_MD_TO_TEXT) \
		| $(WC_WORD) \
	)"; \
	WPM="$(call COMPOSER_YML_DATA_VAL,helpers.readtime.wpm)"; \
	TIME="1"; \
	if [ "$${WORD}" -gt "$${WPM}" ]; then \
		TIME="$$($(EXPR) $${WORD} / $${WPM})"; \
	fi; \
	$(ECHO) "$(call COMPOSER_YML_DATA_VAL,helpers.readtime.display)\n" \
		| $(SED) \
			-e "s|<word>|$${WORD}|g" \
			-e "s|<time>|$${TIME}|g" \
		>>$(1).readtime-list

override $(PUBLISH)-$(PUBLISH)-readtime-done = \
	$(SED) -i "/^$$/d" $(1).readtime-list-done

########################################
### {{{3 $(PUBLISH)-cache
########################################

$($(PUBLISH)-cache): $(call $(COMPOSER_PANDOC)-dependencies)
$($(PUBLISH)-cache): $($(PUBLISH)-caches)
$($(PUBLISH)-cache):
	@$(ECHO) "$(call COMPOSER_TIMESTAMP)\n" >$(@)

$($(PUBLISH)-caches): $(call $(COMPOSER_PANDOC)-dependencies)
$($(PUBLISH)-caches):
	@$(eval $(@) := $(patsubst $($(PUBLISH)-cache).%.$(EXTN_HTML),%,$(@)))
#> update: WILDCARD_YML
	@$(call $(HEADERS)-note,$(abspath $(dir $($(PUBLISH)-cache))),$($(@)),$(PUBLISH)-cache,$(strip \
		$(if $(COMPOSER_YML_LIST_FILE),$(patsubst $($(PUBLISH)-cache-root)$(_)%.$($(@)).$(EXTN_HTML),%,$(@))) \
	))
	@$(ECHO) "$(_S)"
	@$(MKDIR) $(COMPOSER_TMP) $($(DEBUGIT)-output)
	@$(ECHO) "$(_E)"
	@if [ "$($(@))" = "nav-top" ]; then \
		$(call PUBLISH_SH_RUN) "$($(@))" "$(if $(c_logo),$(abspath $(c_logo)))"; \
	elif [ "$($(@))" = "column-begin" ]; then \
		$(call PUBLISH_SH_RUN) "$($(@))" "center"; \
	else \
		$(call PUBLISH_SH_RUN) "$($(@))"; \
	fi \
		| $(TEE) $(@).$(COMPOSER_BASENAME) $($(PUBLISH)-$(DEBUGIT)-output); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi
	@$(ECHO) "$(_D)"
	@if [ -s "$(@).$(COMPOSER_BASENAME)" ]; then \
		$(ECHO) "$(_S)"; \
		$(MV) $(@).$(COMPOSER_BASENAME) $(@) $($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
	else \
		exit 1; \
	fi

########################################
### {{{3 $(PUBLISH)-library
########################################

########################################
#### {{{4 $(PUBLISH)-library
########################################

#> update: $(HEADERS)-note.*$(_H)
#> update: library.folder
override $(NOTHING)-$(PUBLISH)-library = \
	$(call $(NOTHING)-$(NOTHING),,$(_H)$(COMPOSER_YML)$(_D) $(MARKER) $(_H)$(PUBLISH)-library.folder.name)

.PHONY: $(PUBLISH)-library
ifneq ($(and \
	$(filter $(MAKELEVEL),0) ,\
	$(filter $(PUBLISH)-library,$(MAKECMDGOALS)) \
),)
$(PUBLISH)-library: $(.)set_title-$(PUBLISH)-library
$(PUBLISH)-library: $(PUBLISH)-library-$(HEADERS)

.PHONY: $(PUBLISH)-library-$(HEADERS)
$(PUBLISH)-library-$(HEADERS):
	@$(call $(HEADERS),$(PUBLISH)-library)

$(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY)) \
: | \
	$(PUBLISH)-library-$(HEADERS)
endif

ifneq ($(COMPOSER_LIBRARY),)
$(PUBLISH)-library: $($(PUBLISH)-library)
$(PUBLISH)-library: $($(PUBLISH)-library)-digest
$(PUBLISH)-library: $($(PUBLISH)-library)-sitemap
$(PUBLISH)-library:
	@$(ECHO) ""
else
$(PUBLISH)-library:
	@$(call $(NOTHING)-$(PUBLISH)-library)
endif

########################################
#### {{{4 $(PUBLISH)-library-$(@)
########################################

#> update: $(PUBLISH)-library-$(@)

.PHONY: $(PUBLISH)-library-done
$(PUBLISH)-library-done:
ifneq ($(COMPOSER_LIBRARY_AUTO_UPDATE),)
	@$(MAKE) \
		COMPOSER_DOITALL_$(PUBLISH)="$(DOFORCE)" \
		$(PUBLISH)-library
endif
	@$(ECHO) ""

$($(PUBLISH)-library): $($(PUBLISH)-library)-digest
$($(PUBLISH)-library): $($(PUBLISH)-library)-sitemap
$($(PUBLISH)-library):
#>	@$(MAKE) --directory $(COMPOSER_LIBRARY) $(PUBLISH)
	@$(ECHO) "$(call COMPOSER_TIMESTAMP)\n" >$(@)

$($(PUBLISH)-library)-digest: $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
$($(PUBLISH)-library)-digest: $($(PUBLISH)-library-digest)
$($(PUBLISH)-library)-digest:
	@$(MAKE) --directory $(COMPOSER_LIBRARY) $(PUBLISH)
	@$(ECHO) "$(call COMPOSER_TIMESTAMP)\n" >$(@)

$($(PUBLISH)-library)-sitemap: $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
$($(PUBLISH)-library)-sitemap: $($(PUBLISH)-library-sitemap)
$($(PUBLISH)-library)-sitemap:
	@$(MAKE) --directory $(COMPOSER_LIBRARY) $(PUBLISH)
	@$(ECHO) "$(call COMPOSER_TIMESTAMP)\n" >$(@)

#> update: $(PUBLISH)-library-$(@)
ifeq ($(filter $(PUBLISH)-library-sitemap,$(MAKECMDGOALS)),)
$($(PUBLISH)-library-sitemap) \
$($(PUBLISH)-library-sitemap-src) \
$($(PUBLISH)-library-sitemap-files) \
	: \
	$($(PUBLISH)-library)-digest
endif

########################################
#### {{{4 $(PUBLISH)-library-$(MAKEFILE)
########################################

#> update: COMPOSER_OPTIONS

$(COMPOSER_LIBRARY)/$(MAKEFILE): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY),,\
	$(COMPOSER_LIBRARY)/$(MAKEFILE) \
	$($(PUBLISH)-library-metadata) \
	$($(PUBLISH)-library-index) \
)
$(COMPOSER_LIBRARY)/$(MAKEFILE):
#> update: $(HEADERS)-note.*$(_H)
	@$(call $(HEADERS)-note,$(CURDIR),$(_H)$(COMPOSER_LIBRARY),$(PUBLISH)-library)
	@$(ECHO) "$(_S)"
	@$(MKDIR) $(COMPOSER_LIBRARY) $($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
	@$(foreach FILE,SETTINGS YML,\
		$(call $(HEADERS)-file,$(COMPOSER_LIBRARY),$(COMPOSER_$(FILE))); \
		$(call $(PUBLISH)-$(COMPOSER_$(FILE))) >$(COMPOSER_LIBRARY)/$(COMPOSER_$(FILE)); \
		$(call NEWLINE) \
	)
	@$(call DO_HEREDOC,$(PUBLISH)-library-append-src) >$($(PUBLISH)-library-append)
	@$(call $(INSTALL)-$(MAKEFILE),$(COMPOSER_LIBRARY)/$(MAKEFILE),-$(INSTALL),,1)

override $(PUBLISH)-$(COMPOSER_SETTINGS) = { \
	$(call DO_HEREDOC,COMPOSER_OPTIONS_PUBLISH); \
	$(ECHO) "\n"; \
	$(ECHO) ".PHONY: library-$(PUBLISH) library-$(DOITALL)\n"; \
	$(ECHO) "library-$(PUBLISH) library-$(DOITALL):\n"; \
	$(ECHO) "\t@\$$(call $(COMPOSER_TINYNAME)-ln,$(call PUBLISH_LIBRARY_ITEM,digest),$(PUBLISH_INDEX).$(EXTN_HTML))\n"; \
}

#> $(PUBLISH)-helpers > $(PUBLISH)-library

#> update: library.folder
override $(PUBLISH)-$(COMPOSER_YML) = { \
	$(if $(wildcard $(COMPOSER_LIBRARY).yml),\
		$(YQ_READ) $(COMPOSER_LIBRARY).yml \
		| $(YQ_WRITE_FILE) " \
				.variables.$(PUBLISH)-library.folder.name = $(KEY_NULL) \
			|	.variables.$(PUBLISH)-library.folder.auto_update = $(KEY_NULL) \
			|	.variables.$(PUBLISH)-library.sitemap.exclude = [ \"$(PUBLISH_INDEX).$(EXTN_HTML)\" ] \
			|	.variables.$(PUBLISH)-helpers.redirect.exclude = [ \"$(PUBLISH_INDEX).$(EXTN_HTML)\" ] \
		"; \
	,\
		$(ECHO) "{}"; \
	) \
}

########################################
#### {{{4 $(PUBLISH)-library-metadata
########################################

#> $(PUBLISH)-library-metadata > $(PUBLISH)-library-metadata-$(@) > $(PUBLISH)-library-metadata-create

#WORKING:FIX:TESTING:CLISTVAR
#	consider creating some macros for *everything*... doing a lot of copy/pasta...
#	add a file to site-template-+test that has metadata, but not a title... want to see "empty" come through...
#	use PUBLISH_META(TITL|DATE) instead of title/date everywhere... along with $(KEY_NULL) instead of null...

#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	need to turn this into a *-glob pattern like digest/sitemap, to force rebuilds on new/updated files...
#	also, this code can be tighted up, just like sitemap... particularly the metadata-create FILE*= madness...
#	how does that play with COMPOSER_LIBRARY_AUTO_UPDATE though...?
#	test final solution with site-library, to ensure that digest/sitemap are both working correctly... particularly sitemap...

########################################
##### {{{5 $(PUBLISH)-library-metadata
########################################

#WORKING:FIX:TESTING:CLIST
#> update: $(CONFIGS)$(.)COMPOSER_.*

$($(PUBLISH)-library-metadata): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY),,\
	$($(PUBLISH)-library-metadata) \
	$($(PUBLISH)-library-index) \
)
$($(PUBLISH)-library-metadata):
#> update: $(HEADERS)-note.*$(_H)
	@$(call $(HEADERS)-note,$(CURDIR),$(_H)$(COMPOSER_LIBRARY),$(PUBLISH)-metadata)
	@$(ECHO) "{" >$(@).$(COMPOSER_BASENAME)
	@$(ECHO) "$(_N)"
	@$(ECHO) "\"$(COMPOSER_CMS)\": { \"$(KEY_UPDATED)\": \"$(!)$(call DATESTAMP,$(DATENOW))\" }\n" \
		| $(TEE) --append $(@).$(COMPOSER_BASENAME) $($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
	@$(call ENV_MAKE,$(TESTING_MAKEJOBS)) \
		--directory $(COMPOSER_LIBRARY_ROOT) \
		COMPOSER_DOITALL_$(CONFIGS)="$(@)" \
		$(CONFIGS)$(.)COMPOSER_EXPORTS_FILEEXT \
		| $(SED) \
			-e "/^.+$(TOKEN)$$/d" \
			-e "s|^$(COMPOSER_LIBRARY_ROOT_REGEX)[/]||g" \
		| while read -r FILE; do \
			$(call $(PUBLISH)-library-metadata-create,$(@).$(COMPOSER_BASENAME),$${FILE}); \
		done
	@$(ECHO) "}" >>$(@).$(COMPOSER_BASENAME)
	@if [ ! -s "$(@)" ]; then \
		$(ECHO) "{}" >$(@).$(PRINTER); \
	else \
		$(ECHO) "$(_S)"; \
		$(CP) $(@) $(@).$(PRINTER) $($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
	fi
	@$(ECHO) "$(_F)"
	@$(YQ_EVAL_FILES) \
			$(@).$(PRINTER) \
			$(@).$(COMPOSER_BASENAME) \
		| $(YQ_WRITE_FILE) "sort_keys(..)" \
		>$(@).$(PUBLISH); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi
	@$(ECHO) "$(_D)"
	@if [ -s "$(@).$(PUBLISH)" ]; then \
		$(ECHO) "$(_S)"; \
		$(RM) $(@).$(COMPOSER_BASENAME)	$($(DEBUGIT)-output); \
		$(RM) $(@).$(PRINTER)		$($(DEBUGIT)-output); \
		$(MV) $(@).$(PUBLISH) $(@)	$($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
	else \
		exit 1; \
	fi

########################################
##### {{{5 $(PUBLISH)-library-metadata-create
########################################

#> update: title / date / metalist:*
#> update: YQ_WRITE.*title

override $(PUBLISH)-library-metadata-create = \
	FILEPATH="$$($(ECHO) "$(2)" | $(SED) "s|^(.+)$(TOKEN)(.+)$(TOKEN)$(TOKEN)(.+)|\1\2|g")"; \
	FILEBASE="$$($(ECHO) "$(2)" | $(SED) "s|^(.+)$(TOKEN)(.+)$(TOKEN)$(TOKEN)(.+)|\1|g")"; \
	FILEFEXT="$$($(ECHO) "$(2)" | $(SED) "s|^(.+)$(TOKEN)(.+)$(TOKEN)$(TOKEN)(.+)|\2|g")"; \
	FILELIST="$$($(ECHO) "$(2)" | $(SED) "s|^(.+)$(TOKEN)(.+)$(TOKEN)$(TOKEN)(.+)|\3|g")"; \
	FILEROOT="$$($(ECHO) "$(COMPOSER_LIBRARY_ROOT)/$${FILEPATH}" | $(SED) "s|[/]?[^/]+$$||g")"; \
	$(call $(HEADERS)-note,$(patsubst %.$(COMPOSER_BASENAME),%,$(1)),$${FILEPATH},$(PUBLISH)-metadata); \
	$(ECHO) "$(_N)"; \
	$(ECHO) ",\"$${FILEPATH}\":" | $(TEE) --append $(1) $($(DEBUGIT)-output); \
	$(call PUBLISH_SH_RUN) metainfo-block $(TOKEN) \
			$$(for INCL in $${FILELIST//$(TOKEN)/ }; do \
				if [ "$${INCL}" != "$$($(ECHO) "$${INCL}" | $(SED) "s|^[/]||g")" ]; then \
					$(ECHO) " $${INCL}"; \
				else \
					$(ECHO) " $${FILEROOT}/$${INCL}"; \
				fi; \
			done) \
		$($(PUBLISH)-$(DEBUGIT)-date) \
		| $(YQ_WRITE_JSON) \
		| $(YQ_WRITE) ". $(YQ_EVAL) { \"$(COMPOSER_CMS)\": { \
				\"$(KEY_UPDATED)\":		\"$(!)$(call DATESTAMP,$(DATENOW))\", \
				\"$(KEY_FILE)\": { \
					\"$(KEY_FILE_BASE)\":	\"$${FILEBASE}\", \
					\"$(KEY_FILE_EXT)\":	\"$${FILEFEXT}\", \
					\"$(KEY_FILE_LIST)\":	[ \"$${FILELIST//$(TOKEN)/\",\"}\" ] \
				} \
			}}" \
		| $(TEE) --append $(1) $($(DEBUGIT)-output); \
	$(ECHO) "$(_D)"

########################################
##### {{{5 $(PUBLISH)-library-metadata-$(@)
########################################

#> update: metainfo-block
#> update: title / date / metalist:*

#> make -C _site/config site-library-metadata metadata="index.html"
#> make -C _site/config site-library-metadata metadata="pages.pdf"
#> make -C _site/pandoc/doc site-library-metadata metadata="customizing-pandoc.html"

.PHONY: $(PUBLISH)-library-metadata
$(PUBLISH)-library-metadata: override c_type := $(TYPE_$(call PANDOC_FILES_TYPE,EXTN,	$(word 2,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$($(call /,$(KEY_META))))))))
$(PUBLISH)-library-metadata: override c_base :=						$(word 1,$(subst $(TOKEN), ,$(call PANDOC_FILES_SPLIT,$($(call /,$(KEY_META))))))
$(PUBLISH)-library-metadata: $(call COMPOSER_VARIABLES,$($(call /,$(KEY_META))),,$(PUBLISH)-library-metadata)
$(PUBLISH)-library-metadata: $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
$(PUBLISH)-library-metadata:
	@$(call $(HEADERS)-action,$(call c_list_var),,,,1)
#>			| $(call COMPOSER_YML_DATA_PARSE)
	@$(foreach FILE,$(call c_list_var),\
		$(call TITLE_LN ,-1,$(FILE),1); \
		$(ECHO) "$(_E)"; \
		$(YQ_READ) $(FILE) \
			| $(YQ_WRITE_FILE) \
			; \
		$(ECHO) "$(_D)"; \
		$(call NEWLINE) \
	)
	@$(ENDOLINE)
	@$(foreach FILE,\
		$(TOKEN) \
		$(SPECIAL_VAL) \
		. \
		$(PUBLISH_METATITL) \
		$(PUBLISH_METADESC) \
		$(PUBLISH_METADATE) \
		$(PUBLISH_METAAUTH) \
		$(PUBLISH_METATAGS) \
		,\
		$(if $(filter $(TOKEN),$(FILE)),\
			$(LINERULE); \
			$(ECHO) "$(_S)"; \
			$(MKDIR) $(COMPOSER_TMP) $($(DEBUGIT)-output); \
			$(ECHO) "$(_D)"; \
			$(ECHO) "" >$(COMPOSER_TMP)/$(@); \
			$(call $(PUBLISH)-library-metadata-create,$(COMPOSER_TMP)/$(@),$(strip \
				$(patsubst $(COMPOSER_LIBRARY_ROOT)/%,%,$(abspath $(c_base)))$(TOKEN)$(COMPOSER_FILEEXT)$(TOKEN)$(subst $(NULL) ,,$(addprefix $(TOKEN),$(call c_list_var))) \
			)); \
			$(SED) -i -e "s|^[$(COMMA)]|{|g" -e "s|$$|}|g" $(COMPOSER_TMP)/$(@); \
			$(YQ_READ) $(COMPOSER_TMP)/$(@) | $(YQ_WRITE_OUT) $(YQ_WRITE_OUT_COLOR); \
			$(call NEWLINE) \
		) \
		$(LINERULE); \
		$(if $(filter $(FILE),$(TOKEN)),	$(ECHO) "$(_C)"; \
		,$(if $(filter $(FILE),$(SPECIAL_VAL)),	$(ECHO) "$(_H)"; \
		,$(if $(filter $(FILE),.),		$(ECHO) "$(_M)"; \
		,					$(ECHO) "$(_N)"; \
		))) \
		$(call PUBLISH_SH_RUN) metainfo-block $(FILE) $(call c_list_var) $($(PUBLISH)-$(DEBUGIT)-date); \
		$(if $(filter .,$(FILE)),		$(ENDOLINE);) \
		$(call NEWLINE) \
	)
	@$(LINERULE)

########################################
#### {{{4 $(PUBLISH)-library-index
########################################

########################################
##### {{{5 $(PUBLISH)-library-index
########################################

$($(PUBLISH)-library-index): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY),,\
	$($(PUBLISH)-library-index) \
)
$($(PUBLISH)-library-index):
#> update: $(HEADERS)-note.*$(_H)
	@$(call $(HEADERS)-note,$(CURDIR),$(_H)$(COMPOSER_LIBRARY),$(PUBLISH)-index)
#>		$(ECHO) "}\n";
	@{ \
		$(ECHO) "{"; \
		$(ECHO) "\"$(COMPOSER_CMS)\": {},\n"; \
		$(ECHO) '$(strip $(call COMPOSER_YML_DATA_SKEL_METALIST))'; \
		$(ECHO) "}"; \
	} \
		>$(@).$(PRINTER)
	@$(ECHO) "{" >$(@).$(COMPOSER_BASENAME)
	@$(ECHO) "$(_N)"
	@$(ECHO) "\"$(COMPOSER_CMS)\": { \"$(KEY_UPDATED)\": \"$(!)$(call DATESTAMP,$(DATENOW))\" },\n" \
		| $(TEE) --append $(@).$(COMPOSER_BASENAME) $($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
	@$(foreach FILE,$(COMPOSER_YML_DATA_METALIST),\
		$(call $(PUBLISH)-library-index-create,$(@).$(COMPOSER_BASENAME),$(FILE)); \
		$(call NEWLINE) \
	)
	@$(ECHO) "}" >>$(@).$(COMPOSER_BASENAME)
	@$(ECHO) "$(_F)"
#>		| $(YQ_WRITE_FILE) "sort_keys(..)"
	@$(YQ_EVAL_FILES) \
			$(@).$(PRINTER) \
			$(@).$(COMPOSER_BASENAME) \
		| $(YQ_WRITE_FILE) \
		>$(@).$(PUBLISH); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi
	@$(ECHO) "$(_D)"
	@if [ -s "$(@).$(PUBLISH)" ]; then \
		$(ECHO) "$(_S)"; \
		$(RM) $(@).$(PRINTER)		$($(DEBUGIT)-output); \
		$(RM) $(@).$(COMPOSER_BASENAME)	$($(DEBUGIT)-output); \
		$(MV) $(@).$(PUBLISH) $(@)	$($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
	else \
		exit 1; \
	fi

########################################
##### {{{5 $(PUBLISH)-library-index-create
########################################

#> update: title / date / metalist:*
#> update: join(.*)

override $(PUBLISH)-library-index-create = \
	$(ECHO) "$(2): {\n" >>$(1); \
	if	[ "$(2)" = "$(PUBLISH_METATITL)" ] || \
		[ "$(2)" = "$(PUBLISH_METADESC)" ]; \
	then \
		$(foreach FILE,NULL FALSE,\
			if [ -n "$$( \
				$(YQ_READ) "map(select(.\"$(2)\" == $(KEY_$(FILE))))" $($(PUBLISH)-library-metadata) \
				| $(call COMPOSER_YML_DATA_PARSE) \
			)" ]; then \
				$(ECHO) "$(KEY_$(FILE))\n"; \
			fi; \
		) \
		if [ -n "$$( \
			$(YQ_READ) "map(select(.\"$(2)\" != $(KEY_NULL) and .\"$(2)\" != $(KEY_FALSE)))" $($(PUBLISH)-library-metadata) \
			| $(call COMPOSER_YML_DATA_PARSE) \
		)" ]; then \
			$(ECHO) "$(KEY_TRUE)\n"; \
		fi; \
	elif [ "$(2)" = "$(PUBLISH_METADATE)" ]; then \
		$(YQ_WRITE_FILE) ".[].\"$(COMPOSER_CMS)\".\"$(KEY_DATE)\".\"$(KEY_DATE_LIBRARY)\"" $($(PUBLISH)-library-metadata) \
		| $(SED) "s|^[$(!)]||g"; \
	else \
		$(foreach FILE,NULL FALSE,\
			if [ -n "$$( \
				$(YQ_READ) "map(select(.\"$(2)\" == $(KEY_$(FILE))))" $($(PUBLISH)-library-metadata) \
				| $(call COMPOSER_YML_DATA_PARSE) \
			)" ]; then \
				$(ECHO) "$(KEY_$(FILE))\n"; \
			fi; \
		) \
		$(YQ_WRITE) ".[].$(2).[]" $($(PUBLISH)-library-metadata) \
		| $(call COMPOSER_YML_DATA_PARSE,,,$(KEY_FALSE) $(KEY_TRUE)); \
	fi \
		| $(call $(PUBLISH)-library-sort-sh,$(2)) \
		| while read -r FILE; do \
			$(call $(HEADERS)-note,$(patsubst %.$(COMPOSER_BASENAME),%,$(1)),$$($(call $(PUBLISH)-library-index-title,$(2),$${FILE},1)),$(PUBLISH)-index); \
			$(ECHO) "$(_N)"; \
			$(ECHO) "\"$${FILE}\": [\n" \
				| $(TEE) --append $(1) $($(DEBUGIT)-output); \
			if		[ "$(2)" = "$(PUBLISH_METATITL)" ] || \
					[ "$(2)" = "$(PUBLISH_METADESC)" ]; \
			then	if	[ "$${FILE}" = "$(KEY_NULL)" ] || \
					[ "$${FILE}" = "$(KEY_FALSE)" ]; then		$(YQ_WRITE) "map(select(.\"$(2)\" == $${FILE}))"								$($(PUBLISH)-library-metadata); \
				elif	[ "$${FILE}" = "$(KEY_TRUE)" ]; then		$(YQ_WRITE) "map(select(	.\"$(2)\" != $(KEY_NULL)	and \
															.\"$(2)\" != $(KEY_FALSE)	))"						$($(PUBLISH)-library-metadata); \
				fi; \
			elif		[ "$(2)" = "$(PUBLISH_METADATE)" ]; then \
				if	[ "$${FILE}" = "$(KEY_NULL)" ] || \
					[ "$${FILE}" = "$(KEY_FALSE)" ] || \
					[ "$${FILE}" = "$(KEY_TRUE)" ]; then		$(YQ_WRITE) "map(select(.\"$(COMPOSER_CMS)\".\"$(KEY_DATE)\".\"$(KEY_DATE_LIBRARY)\" == $${FILE}))"		$($(PUBLISH)-library-metadata); \
				else							$(YQ_WRITE) "map(select(.\"$(COMPOSER_CMS)\".\"$(KEY_DATE)\".\"$(KEY_DATE_LIBRARY)\" == \"$(!)$${FILE}\"))"	$($(PUBLISH)-library-metadata); \
				fi; \
			else	if	[ "$${FILE}" = "$(KEY_NULL)" ] || \
					[ "$${FILE}" = "$(KEY_FALSE)" ] || \
					[ "$${FILE}" = "$(KEY_TRUE)" ]; then		$(YQ_WRITE) "map(select(.\"$(2)\" == $${FILE}))"								$($(PUBLISH)-library-metadata); \
				else							$(YQ_WRITE) "map(select(.\"$(2)\" | .[] | contains(\"$${FILE}\")))"						$($(PUBLISH)-library-metadata); \
				fi; \
			fi \
				| $(YQ_WRITE) " \
						$(call $(PUBLISH)-library-sort-yq) \
						| .[].\"$(COMPOSER_CMS)\".\"$(KEY_FILE)\" | ( .\"$(KEY_FILE_BASE)\" + .\"$(KEY_FILE_EXT)\" ) \
					" \
				| $(call COMPOSER_YML_DATA_PARSE) \
				| $(SED) "s|$$|,|g" \
				| $(TEE) --append $(1) $($(DEBUGIT)-output); \
			$(ECHO) "],\n" \
				| $(TEE) --append $(1) $($(DEBUGIT)-output); \
			$(ECHO) "$(_D)"; \
		done; \
	$(ECHO) "$(_E)"; \
	$(ECHO) "},\n" >>$(1); \
	$(ECHO) "$(_D)"

########################################
##### {{{5 $(PUBLISH)-library-index-title
########################################

#> update: title / date / metalist:*

override $(PUBLISH)-library-index-title = \
	TITLE="$(call COMPOSER_YML_DATA_VAL,helpers.metalist.[\"$(1)\"].title)"; \
	if [ -n "$${TITLE}" ]; then \
		$(ECHO) "$${TITLE}" | $(SED) "s|<name>|$(2)|g"; \
	else \
		$(ECHO) "$(if $(3),($(1)): )$(2)"; \
	fi

########################################
#### {{{4 $(PUBLISH)-library-digest
########################################

#> $(PUBLISH)-library-digest > $(PUBLISH)-library-digest-vars

########################################
##### {{{5 $(PUBLISH)-library-digest-vars
########################################

#> update: title / date / metalist:*
#> update: $(PUBLISH)-library-$(@)

override $(PUBLISH)-library-digest-vars = \
	$(eval override FEED_HOMEPAGE		:= $(call COMPOSER_YML_DATA_VAL,config.metadata.homepage)) \
	$(eval override FEED_DESCRIPTION	:= $(call COMPOSER_YML_DATA_VAL,config.metadata.description)) \
	$(eval override FEED_COPYRIGHT		:= $(call COMPOSER_YML_DATA_VAL,config.navbars.copyright)) \
	\
	$(eval override DIGEST_TITLE		:= $(call COMPOSER_YML_DATA_VAL,library.digest.title)) \
	$(eval override DIGEST_CONTINUE		:= $(call COMPOSER_YML_DATA_VAL,library.digest.continue)) \
	$(eval override DIGEST_PERMALINK	:= $(call COMPOSER_YML_DATA_VAL,library.digest.permalink)) \
	$(eval override DIGEST_CHARS		:= $(call COMPOSER_YML_DATA_VAL,library.digest.chars)) \
	$(eval override DIGEST_COUNT		:= $(call COMPOSER_YML_DATA_VAL,library.digest.count)) \
	$(eval override DIGEST_EXPANDED		:= $(call COMPOSER_YML_DATA_VAL,library.$(1).expanded)) \
	$(eval override DIGEST_SPACER		:= $(call COMPOSER_YML_DATA_VAL,library.$(1).spacer)) \

override $(PUBLISH)-library-digest-glob :=
override $(PUBLISH)-library-digest-files :=
override $(PUBLISH)-library-digests-glob :=
override $(PUBLISH)-library-digests-files :=
ifneq ($(and \
	$(COMPOSER_LIBRARY_AUTO_UPDATE) ,\
	$(filter-out $(PUBLISH)-library-sitemap,$(MAKECMDGOALS)) \
),)
ifneq ($(wildcard $($(PUBLISH)-library-index)),)
#> update: $(HEADERS)-note.*$(_H)
$(info $(shell $(call $(HEADERS)-note,$(CURDIR),$(_H)$(COMPOSER_LIBRARY),$(PUBLISH)-digest)))
#>		$(PUBLISH_METATITL)
#>		$(PUBLISH_METADESC)
#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	mixed make/shell syntax can be improved, here...
#	use a double $(TOKEN) before the tags, just like $(COMPOSER)$(.)COMPOSER_EXPORTS_* ...
override $(PUBLISH)-library-digest-glob := $(shell \
	for TYPE in $(filter-out \
		$(PUBLISH_METATITL) \
		$(PUBLISH_METADESC) \
		,\
		$(COMPOSER_YML_DATA_METALIST) \
	); do \
		$(YQ_WRITE) ".\"$${TYPE}\" | keys | .[]" $($(PUBLISH)-library-index) \
			| $(call COMPOSER_YML_DATA_PARSE,,,$(KEY_FALSE) $(KEY_TRUE)) \
			| while read -r FILE; do \
				$(ECHO) "$(COMPOSER_LIBRARY)/$${TYPE}-$$( \
					$(call $(HELPOUT)-$(TARGETS)-format,$${FILE}) \
				)$(COMPOSER_FILEEXT_DEFAULT)$(TOKEN)$${TYPE}$(TOKEN)$$( \
					$(ECHO) "$${FILE}" \
					| $(SED) "s|[[:space:]]|$(TOKEN)|g" \
				)\n"; \
			done; \
	done \
)
override $(PUBLISH)-library-digest-files := \
	$(filter $(COMPOSER_LIBRARY)/%,$(subst $(TOKEN), ,$($(PUBLISH)-library-digest-glob)))
endif
ifneq ($(wildcard $($(PUBLISH)-library-metadata)),)
#> update: $(HEADERS)-note.*$(_H)
$(info $(shell $(call $(HEADERS)-note,$(CURDIR),$(_H)$(COMPOSER_LIBRARY),$(PUBLISH)-digests)))
override $(PUBLISH)-library-digests-glob := $(shell \
	$(YQ_READ) " \
			map(select(.\"$(COMPOSER_CMS)\".\"$(KEY_META)\" != $(KEY_NULL))) \
			| .[].\"$(COMPOSER_CMS)\".\"$(KEY_FILE)\" | ( .\"$(KEY_FILE_BASE)\" + .\"$(KEY_FILE_EXT)\" ) \
		" $($(PUBLISH)-library-metadata) \
	| $(TR) '"' ' ' \
)
override $(PUBLISH)-library-digests-files := \
	$(addprefix $($(PUBLISH)-library-digest-dir)/,$($(PUBLISH)-library-digests-glob))
$(foreach FILE,$($(PUBLISH)-library-digests-glob),\
	$(eval $($(PUBLISH)-library-digest-dir)/$(FILE): \
		$(COMPOSER_LIBRARY_ROOT)/$(FILE) \
		$(foreach SRC,\
			$(shell $(YQ_WRITE) ".\"$(FILE)\".\"$(COMPOSER_CMS)\".\"$(KEY_FILE)\".\"$(KEY_FILE_LIST)\" | .[]" $($(PUBLISH)-library-metadata)) \
		,\
			$(sort $(wildcard \
				$(filter /%,$(SRC)) \
				$(abspath $(COMPOSER_LIBRARY_ROOT)/$(dir $(FILE)))/$(SRC) \
			)) \
		) \
	) \
)
endif
endif

.PHONY: $(PUBLISH)-library-digest
ifneq ($(and \
	$(filter $(MAKELEVEL),0) ,\
	$(filter $(PUBLISH)-library-digest,$(MAKECMDGOALS)) \
),)
$(PUBLISH)-library-digest: $($(PUBLISH)-library)-digest
$(PUBLISH)-library-digest: $($(PUBLISH)-library-digest)
endif
$(PUBLISH)-library-digest: $($(PUBLISH)-library-digest-src)
$(PUBLISH)-library-digest: $($(PUBLISH)-library-digest-files)
$(PUBLISH)-library-digest: $($(PUBLISH)-library-digests-files)
$(PUBLISH)-library-digest:
	@$(ECHO) ""

########################################
##### {{{5 $(PUBLISH)-library-digest
########################################

$($(PUBLISH)-library-digest): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
$($(PUBLISH)-library-digest): $($(PUBLISH)-library-digest-src)
$($(PUBLISH)-library-digest): $($(PUBLISH)-library-digest-files)
$($(PUBLISH)-library-digest): $($(PUBLISH)-library-digests-files)
$($(PUBLISH)-library-digest): $(call $(PUBLISH)-library-digest-vars,digest)
$($(PUBLISH)-library-digest):
	@$(MAKE) \
		COMPOSER_DOITALL_$(PUBLISH)="$(DOFORCE)" \
		$(PUBLISH)-library-digest
	@$(ECHO) "$(_F)"
	@$(PANDOC_MD_TO_HTML) --template="$(COMPOSER_DAT)/template.rss" --output="$($(PUBLISH)-library-feed-rss)" $($(PUBLISH)-library-feed)
	@$(PANDOC_MD_TO_HTML) --template="$(COMPOSER_DAT)/template.atom" --output="$($(PUBLISH)-library-feed-atom)" $($(PUBLISH)-library-feed)
	@$(ECHO) "$(_D)"
	@$(call $(PUBLISH)-library-digest-file) >$(@)

#>		$(ECHO) "$(PUBLISH_METATITL): \"$(DIGEST_TITLE)\"\n";
override $(PUBLISH)-library-digest-file = \
	{ \
		$(ECHO) "---\n"; \
		$(ECHO) "pagetitle: \"$(DIGEST_TITLE)\"\n"; \
		$(ECHO) "$(PUBLISH_METADESC): \"$(FEED_DESCRIPTION)\"\n"; \
		$(ECHO) "$(PUBLISH_METADATE): \"$(call DATEMARK,$(DATENOW))\"\n"; \
		$(ECHO) "---\n"; \
		$(ECHO) "$(PUBLISH_CMD_BEG) $(patsubst $(COMPOSER_ROOT)%,$(PUBLISH_CMD_ROOT)%,$($(PUBLISH)-library-digest-src)) $(PUBLISH_CMD_END)\n"; \
	}

#WORKING:ADD:RSS
#	add a metadata author to composer.yml, and do a metainfo-block pass-through like description...
#	also need to add FEED_AUTHOR to digest-vars and sitemap-vars...
#	add to all constructed library pages...?
override define $(PUBLISH)-library-feed-file-beg =
---
$(PUBLISH_METATITL): "$(DIGEST_TITLE)"
$(PUBLISH_METADESC): "$(FEED_DESCRIPTION)"
$(PUBLISH_METADATE): "$(call DATEMARK,$(DATENOW))"
$(PUBLISH_METAAUTH): "$(FEED_AUTHOR)"
id: "$(FEED_HOMEPAGE)"
homepage: "$(FEED_HOMEPAGE)"
copyright: "$(FEED_COPYRIGHT)"
updated: "$(call DATEMARK,$(DATENOW))"
lang: "$(c_lang)"
entries:
endef
override define $(PUBLISH)-library-feed-file-end =
---
endef

########################################
##### {{{5 $(PUBLISH)-library-digest-src
########################################

#> update: YQ_WRITE.*title

$($(PUBLISH)-library-digest-src): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
#>$($(PUBLISH)-library-digest-src): $($(PUBLISH)-library-digest-files)
#>$($(PUBLISH)-library-digest-src): $($(PUBLISH)-library-digests-files)
$($(PUBLISH)-library-digest-src): $(call $(PUBLISH)-library-digest-vars,digest)
$($(PUBLISH)-library-digest-src):
#>	@$(call $(HEADERS)-note,$(@),*,$(PUBLISH)-digest)
	@$(ECHO) "" >$(@).$(COMPOSER_BASENAME)
	@$(ECHO) "" >$($(PUBLISH)-library-feed).$(COMPOSER_BASENAME)
	@$(ECHO) "$(PUBLISH_CMD_BEG) fold-begin group library-digest $(PUBLISH_CMD_END)\n" >>$(@).$(COMPOSER_BASENAME)
	@$(call DO_HEREDOC,$(PUBLISH)-library-feed-file-beg) \
		| $(SED) "s|<!--.*-->[[:space:]]*||g" \
		>>$($(PUBLISH)-library-feed).$(COMPOSER_BASENAME)
#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	this yq_write is a duplicate of $(PUBLISH)-library-digests-glob...
#		add sort there, and rewrite this as a $(foreach loop...
#		use $(wordlist 1,$(DIGEST_COUNT) in place of $(HEAD)...
#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	this metainfo-block does not have full paths...
#WORKING:ADD:RSS
#	@$(eval override DIGEST_COUNT := 1)
#	need to convert guid/link extension to $(EXTN_HTML) ...
	@shopt -s lastpipe; \
		NUM="0"; \
		$(YQ_WRITE) " \
			map(select(.\"$(COMPOSER_CMS)\".\"$(KEY_META)\" != $(KEY_NULL))) \
			| $(call $(PUBLISH)-library-sort-yq) \
			| .[].\"$(COMPOSER_CMS)\".\"$(KEY_FILE)\" | ( .\"$(KEY_FILE_BASE)\" + .\"$(KEY_FILE_EXT)\" ) \
		" $($(PUBLISH)-library-metadata) \
		| $(call COMPOSER_YML_DATA_PARSE) \
		| $(HEAD) -n$(DIGEST_COUNT) \
	| while read -r FILE; do \
		$(call PUBLISH_SH_RUN) metainfo-block $(SPECIAL_VAL) $(COMPOSER_LIBRARY_ROOT)/$${FILE} \
			$($(PUBLISH)-$(DEBUGIT)-date) \
			| $(YQ_READ) " \
				.\"guid\" = \"$(FEED_HOMEPAGE)/$${FILE}\" \
				| .\"link\" = \"$(FEED_HOMEPAGE)/$${FILE}\" \
				" \
			| $(YQ_WRITE_FILE) \
			| $(SED) \
				-e "s|^|    |g" \
				-e "s|^    pagetitle[:](.*)$$|  - $(PUBLISH_METATITL):\1|g" \
			>>$($(PUBLISH)-library-feed).$(COMPOSER_BASENAME); \
		$(ECHO) "    content: |\n" \
			>>$($(PUBLISH)-library-feed).$(COMPOSER_BASENAME); \
		$(call PUBLISH_SH_RUN) $(MENU_SELF) \
				$(COMPOSER_LIBRARY_ROOT)/$${FILE} \
				$(INCLUDE_FILE_APPEND) \
			| $(SED) \
				-e "s|$(PUBLISH_CMD_ROOT)|$(FEED_HOMEPAGE)|g" \
				-e "s|^|      |g" \
			>>$($(PUBLISH)-library-feed).$(COMPOSER_BASENAME); \
		$(call $(PUBLISH)-library-digest-create,$(@).$(COMPOSER_BASENAME),$${FILE}); \
		NUM="$$($(EXPR) $${NUM} + 1)"; \
	done
	@$(ECHO) "$(PUBLISH_CMD_BEG) fold-end group $(PUBLISH_CMD_END)\n" >>$(@).$(COMPOSER_BASENAME)
	@$(call DO_HEREDOC,$(PUBLISH)-library-feed-file-end) >>$($(PUBLISH)-library-feed).$(COMPOSER_BASENAME)
	@$(ECHO) "$(_S)"
	@$(MV) $(@).$(COMPOSER_BASENAME) $(@) $($(DEBUGIT)-output)
	@$(MV) $($(PUBLISH)-library-feed).$(COMPOSER_BASENAME) $($(PUBLISH)-library-feed) $($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

########################################
##### {{{5 $(PUBLISH)-library-digest-files
########################################

#> update: title / date / metalist:*

$($(PUBLISH)-library-digest-files): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
#>$($(PUBLISH)-library-digest-files): $($(PUBLISH)-library-digests-files)
$($(PUBLISH)-library-digest-files): $(call $(PUBLISH)-library-digest-vars,lists)
$($(PUBLISH)-library-digest-files):
#>	@$(call $(HEADERS)-note,$(@),*,$(PUBLISH)-digest)
	@$(ECHO) "" >$(@).$(COMPOSER_BASENAME)
#>			$(ECHO) "$(PUBLISH_METATITL): \"$$($(call $(PUBLISH)-library-index-title,$(TYPE),$(NAME)))\"\n";
#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	break out the overrides into macros, like sitemap...
#	adding a double $(TOKEN) above will make this much cleaner and easier to read...
	@shopt -s lastpipe; \
		NUM="0"; \
		$(eval override TYPE := $(word 2,$(subst $(TOKEN), ,$(filter $(@)$(TOKEN)%,$($(PUBLISH)-library-digest-glob))))) \
		$(eval override NAME :=          $(subst $(TOKEN), ,$(filter $(@)$(TOKEN)%,$($(PUBLISH)-library-digest-glob)))) \
		$(eval override NAME := $(wordlist 3,$(words $(NAME)),$(NAME))) \
		{ \
			$(ECHO) "---\n"; \
			$(ECHO) "pagetitle: \"$$($(call $(PUBLISH)-library-index-title,$(TYPE),$(NAME)))\"\n"; \
			$(ECHO) "$(PUBLISH_METADESC): \"$(call COMPOSER_YML_DATA_VAL,config.metadata.description)\"\n"; \
			$(ECHO) "$(PUBLISH_METADATE): \"$(call DATEMARK,$(DATENOW))\"\n"; \
			$(ECHO) "---\n"; \
		} \
			>>$(@).$(COMPOSER_BASENAME); \
		$(ECHO) "$(PUBLISH_CMD_BEG) fold-begin group library-digest $(PUBLISH_CMD_END)\n" >>$(@).$(COMPOSER_BASENAME); \
		$(YQ_WRITE) ".[\"$(TYPE)\"].[\"$(NAME)\"] | .[]" $($(PUBLISH)-library-index) \
	| while read -r FILE; do \
		$(call $(PUBLISH)-library-digest-create,$(@).$(COMPOSER_BASENAME),$${FILE}); \
		NUM="$$($(EXPR) $${NUM} + 1)"; \
	done
	@$(ECHO) "$(PUBLISH_CMD_BEG) fold-end group $(PUBLISH_CMD_END)\n" >>$(@).$(COMPOSER_BASENAME)
	@$(ECHO) "$(_S)"
	@$(MV) $(@).$(COMPOSER_BASENAME) $(@) $($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

########################################
##### {{{5 $(PUBLISH)-library-digest-create
########################################

override $(PUBLISH)-library-digest-create = \
	$(call $(HEADERS)-note,$(patsubst %.$(COMPOSER_BASENAME),%,$(1)),$(2),$(PUBLISH)-digest); \
	$(ECHO) "$(_N)"; \
	{ $(call $(PUBLISH)-library-digest-run,$(1),$(2)); } \
		| $(TEE) --append $(1) $($(PUBLISH)-$(DEBUGIT)-output); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi; \
	if [ -z "$(COMPOSER_DEBUGIT)" ]; then \
		$(ECHO) "$(_S)"; \
		$(RM)	$(1)$(COMPOSER_FILEEXT_SPECIAL) \
			$(1).json \
			$($(DEBUGIT)-output); \
	fi; \
	$(ECHO) "$(_D)"

#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	this metainfo-block does not have full paths for $FILELIST...

override $(PUBLISH)-library-digest-run = \
	if [ "$${NUM}" -gt "0" ] && [ -n "$(DIGEST_SPACER)" ]; then \
		$(ECHO) "$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)\n"; \
	fi; \
	EXPAND="$(SPECIAL_VAL)"; \
	if [ -n "$(DIGEST_EXPANDED)" ]; then \
		if	[ "$(DIGEST_EXPANDED)" = "$(SPECIAL_VAL)" ] || \
			[ "$${NUM}" -lt "$(DIGEST_EXPANDED)" ]; \
		then \
			EXPAND="."; \
		fi; \
	fi; \
	$(ECHO) "$(PUBLISH_CMD_BEG) fold-begin 1 $${EXPAND} library-digest $$( \
			$(call PUBLISH_SH_RUN) metainfo-block . $(COMPOSER_LIBRARY_ROOT)/$(2) \
			$($(PUBLISH)-$(DEBUGIT)-date) \
		) $(PUBLISH_CMD_END)\n"; \
	$(ECHO) "$(PUBLISH_CMD_BEG) $(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT),$($(PUBLISH)-library-digest-dir),1,1)/$(2) $(PUBLISH_CMD_END)\n"; \
	$(ECHO) "$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)\n"

########################################
##### {{{5 $(PUBLISH)-library-digests-files
########################################

#> update: title / date / metalist:*

#WORKING:FIX:TESTING:CLISTVAR:DIGEST
#	why does the configuration options table break in the config/index.md source-to-digest-to-html process...?
#	give this code a good read, for speed and readability...

$($(PUBLISH)-library-digests-files): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
$($(PUBLISH)-library-digests-files): $(call $(PUBLISH)-library-digest-vars,lists)
$($(PUBLISH)-library-digests-files):
	@$(eval override $(@) := $(patsubst $($(PUBLISH)-library-digest-dir)/%,%,$(@)))
#>	@$(call $(HEADERS)-note,$(COMPOSER_LIBRARY),$($(@)),$(PUBLISH)-digests)
	@$(call $(HEADERS)-note,$($(PUBLISH)-library-digest-dir),$($(@)),$(PUBLISH)-digests)
	@$(ECHO) "$(_S)"
	@$(MKDIR) $(abspath $(dir $(@))) $($(DEBUGIT)-output)
	@$(ECHO) "$(_N)"
#>		$(call PUBLISH_SH_RUN) metainfo-block $(SPECIAL_VAL) \
#>				$(filter-out $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY)),$(^)) \
#>			$($(PUBLISH)-$(DEBUGIT)-date);
#> magic token!
	@{ \
		$(call PUBLISH_SH_RUN) $(MENU_SELF) \
				$(filter-out $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY)),$(^)) \
				$($(PUBLISH)-library-append) \
				$(INCLUDE_FILE_APPEND) \
			$($(PUBLISH)-$(DEBUGIT)-date) \
			$(if $(COMPOSER_DEBUGIT),| $(TEE) $(@)$(COMPOSER_FILEEXT_SPECIAL)) \
			| $(SED) "s|$(PUBLISH_CMD_ROOT)|$(TOKEN)|g" \
			| $(PANDOC_MD_TO_JSON) \
			>$(@).json; \
		LEN="$$($(EXPR) $$( \
			$(CAT) $(@).json \
			| $(YQ_WRITE) ".blocks | length" \
		) - $$( \
			$(call PUBLISH_SH_RUN) $(MENU_SELF) \
				$($(PUBLISH)-library-append) \
				$(INCLUDE_FILE_APPEND) \
			| $(SED) "s|$(PUBLISH_CMD_ROOT)|$(TOKEN)|g" \
			| $(PANDOC_MD_TO_JSON) \
			| $(YQ_WRITE) ".blocks | length" \
		))" || $(TRUE); \
		SIZ="0"; BLK="0"; \
		while \
			[ "$${BLK}" -lt "$${LEN}" ] && \
			[ "$${SIZ}" -lt "$(DIGEST_CHARS)" ]; \
		do \
			if [ -n "$(COMPOSER_DEBUGIT_ALL)" ]; then \
				$(ECHO) "<!-- $(MARKER) $($(@)) $(DIVIDE) $${BLK} / $${LEN} = $${SIZ} -->\n\n"; \
			fi; \
			TEXT="$$( \
				$(CAT) $(@).json \
				| $(YQ_WRITE) ".blocks |= pick([$${BLK}])" \
				| $(SED) "s|$(TOKEN)|$(PUBLISH_CMD_ROOT)|g" \
				| $(PANDOC_JSON_TO_LINT) \
			)"; \
			if [ "$${TEXT}" = "$(COMPOSER_TINYNAME)$(DIVIDE)break" ]; then \
				$(ECHO) "$(PUBLISH_CMD_BEG) break $(PUBLISH_CMD_END)\n\n"; \
				break; \
			fi; \
			SIZ="$$( \
				$(EXPR) $${SIZ} + $$( \
					$(ECHO) "$${TEXT}\n" \
					| $(SED) "/^[[:space:]-]+$$/d" \
					| $(WC_CHAR) \
				) \
			)"; \
			$(ECHO) "$${TEXT}\n\n"; \
			BLK="$$($(EXPR) $${BLK} + 1)"; \
		done; \
		if [ "$${BLK}" -lt "$${LEN}" ]; then \
			$(ECHO) "$(DIGEST_CONTINUE)\n"; \
		fi; \
		COMPOSER_FILEEXT="$$( \
			$(YQ_WRITE) " \
				.\"$($(@))\".\"$(COMPOSER_CMS)\".\"$(KEY_FILE)\".\"$(KEY_FILE_EXT)\" \
			" $($(PUBLISH)-library-metadata) \
		)"; \
		$(ECHO) "[$$( \
				if [ -n "$(DIGEST_PERMALINK)" ]; then \
					$(ECHO) "$(DIGEST_PERMALINK)"; \
				else \
					$(ECHO) "$(notdir $($(@)))" \
					| $(SED) "s|$${COMPOSER_FILEEXT}$$||g"; \
				fi \
			)]($(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT),$(COMPOSER_LIBRARY_ROOT),1,1)/$$( \
				$(ECHO) "$($(@))" \
				| $(SED) "s|$${COMPOSER_FILEEXT}$$|.$(EXTN_HTML)|g" \
			))\n"; \
	} \
		| $(TEE) $(@).$(COMPOSER_BASENAME) $($(PUBLISH)-$(DEBUGIT)-output)
	@$(ECHO) "$(_S)"
	@$(MV) $(@).$(COMPOSER_BASENAME) $(@) $($(DEBUGIT)-output)
	@if [ -z "$(COMPOSER_DEBUGIT)" ]; then \
		$(RM)	$(@)$(COMPOSER_FILEEXT_SPECIAL) \
			$(@).json \
			$($(DEBUGIT)-output); \
	fi
	@$(ECHO) "$(_D)"

########################################
#### {{{4 $(PUBLISH)-library-sitemap
########################################

#> $(PUBLISH)-library-sitemap > $(PUBLISH)-library-sitemap-vars

########################################
##### {{{5 $(PUBLISH)-library-sitemap-vars
########################################

#> update: $(PUBLISH)-library-$(@)
#WORKING:FIX:TESTING:CLIST
#> update: $(CONFIGS)$(.)COMPOSER_.*

override $(PUBLISH)-library-sitemap-vars = \
	$(eval override FEED_HOMEPAGE		:= $(call COMPOSER_YML_DATA_VAL,config.metadata.homepage)) \
	$(eval override FEED_DESCRIPTION	:= $(call COMPOSER_YML_DATA_VAL,config.metadata.description)) \
	$(eval override FEED_COPYRIGHT		:= $(call COMPOSER_YML_DATA_VAL,config.navbars.copyright)) \
	\
	$(eval override SITEMAP_TITLE		:= $(call COMPOSER_YML_DATA_VAL,library.sitemap.title)) \
	$(eval override SITEMAP_EXCLUDE		:= $(call COMPOSER_YML_DATA_VAL,library.sitemap.exclude,, $(NULL))) \
	$(eval override SITEMAP_EXPANDED	:= $(call COMPOSER_YML_DATA_VAL,library.sitemap.expanded)) \
	$(eval override SITEMAP_SPACER		:= $(call COMPOSER_YML_DATA_VAL,library.sitemap.spacer)) \

override $(PUBLISH)-library-sitemap-glob :=
override $(PUBLISH)-library-sitemap-files :=
ifneq ($(and \
	$(COMPOSER_LIBRARY_AUTO_UPDATE) ,\
	$(filter-out $(PUBLISH)-library-digest,$(MAKECMDGOALS)) \
),)
ifneq ($(and \
	$(wildcard $($(PUBLISH)-library-index)) ,\
	$(wildcard $($(PUBLISH)-library-metadata)) \
),)
#> update: $(HEADERS)-note.*$(_H)
$(info $(shell $(call $(HEADERS)-note,$(CURDIR),$(_H)$(COMPOSER_LIBRARY),$(PUBLISH)-sitemap)))
override $(PUBLISH)-library-sitemap-glob := $(shell \
	$(call ENV_MAKE,$(TESTING_MAKEJOBS)) \
		--directory $(COMPOSER_LIBRARY_ROOT) \
		COMPOSER_DOITALL_$(CONFIGS)="$(DOITALL)" \
		$(CONFIGS)$(.)COMPOSER_EXPORTS_LISTING \
	) \
	$(abspath $(dir			$($(PUBLISH)-library-sitemap) \
	))$(TOKEN)$(notdir		$(call PUBLISH_LIBRARY_ITEM,sitemap) \
	)$(TOKEN)$(TOKEN)$(notdir	$($(PUBLISH)-library-sitemap) \
	)
override $(PUBLISH)-library-sitemap-files := \
	$(patsubst $(COMPOSER_LIBRARY_ROOT)/%,$($(PUBLISH)-library-sitemap-dir)/%,\
	$(addsuffix /$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL),\
	$(sort $(abspath $(dir \
		$(subst $(TOKEN),/,$(filter-out $(TOKEN)%,$(subst $(TOKEN)$(TOKEN), $(TOKEN),\
			$($(PUBLISH)-library-sitemap-glob) \
		))) \
	)))))
override $(PUBLISH)-library-sitemap-conv = \
	$(patsubst $($(PUBLISH)-library-sitemap-dir)%/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL),$(2)%,\
		$(1) \
	)
override $(PUBLISH)-library-sitemap-name = \
	$(patsubst $(TOKEN)/%,%,$(patsubst $(TOKEN),/,\
	$(call $(PUBLISH)-library-sitemap-conv,$(1),$(TOKEN)) \
	))
override $(PUBLISH)-library-sitemap-root = \
	$(call $(PUBLISH)-library-sitemap-conv,$(1),$(COMPOSER_LIBRARY_ROOT))
override $(PUBLISH)-library-sitemap-pull = \
	$(filter \
		$(call $(PUBLISH)-library-sitemap-conv,$(1),$(COMPOSER_LIBRARY_ROOT))$(TOKEN)$(2)% ,\
		$($(PUBLISH)-library-sitemap-glob) \
	)
override $(PUBLISH)-library-sitemap-tgts = \
	$(filter-out %$(TOKEN),\
	$(subst $(TOKEN),$(TOKEN) ,$(filter-out $(TOKEN)%,$(subst $(TOKEN)$(TOKEN), $(TOKEN),\
		$(call $(PUBLISH)-library-sitemap-pull,$(1)) \
	))))
override $(PUBLISH)-library-sitemap-list = \
	$(subst $(TOKEN), ,$(filter $(TOKEN)%,$(subst $(TOKEN)$(TOKEN), $(TOKEN),\
		$(call $(PUBLISH)-library-sitemap-pull,$(1),$(2)) \
	)))
override $(PUBLISH)-library-sitemap-link = \
	$(subst $(TOKEN), ,$(filter $(TOKEN)%,$(subst $(TOKEN)$(TOKEN), $(TOKEN),\
	$(filter \
		$(abspath $(dir $(realpath	$(call $(PUBLISH)-library-sitemap-root,$(1))/$(2) \
		)))$(TOKEN)$(notdir $(realpath	$(call $(PUBLISH)-library-sitemap-root,$(1))/$(2) \
		))% ,\
		$($(PUBLISH)-library-sitemap-glob) \
	))))
$(foreach FILE,$($(PUBLISH)-library-sitemap-files),\
	$(eval $(FILE): \
		$(filter-out $(COMPOSER_LIBRARY)/$(call PUBLISH_LIBRARY_ITEM,sitemap),\
		$(addprefix $(call $(PUBLISH)-library-sitemap-root,$(FILE))/,$(call $(PUBLISH)-library-sitemap-tgts,$(FILE))) \
		) \
	) \
)
endif
endif

.PHONY: $(PUBLISH)-library-sitemap
ifneq ($(and \
	$(filter $(MAKELEVEL),0) ,\
	$(filter $(PUBLISH)-library-sitemap,$(MAKECMDGOALS)) \
),)
$(PUBLISH)-library-sitemap: $($(PUBLISH)-library)-sitemap
$(PUBLISH)-library-sitemap: $($(PUBLISH)-library-sitemap)
endif
$(PUBLISH)-library-sitemap: $($(PUBLISH)-library-sitemap-src)
$(PUBLISH)-library-sitemap: $($(PUBLISH)-library-sitemap-files)
$(PUBLISH)-library-sitemap:
	@$(ECHO) ""

#> update: $(PUBLISH)-library-$(@)
ifeq ($(filter $(PUBLISH)-library-sitemap,$(MAKECMDGOALS)),)
$($(PUBLISH)-library-sitemap-files) \
	: \
	$($(PUBLISH)-library)-digest
endif

########################################
##### {{{5 $(PUBLISH)-library-sitemap
########################################

#> update: $(PUBLISH)-library-$(@)

$($(PUBLISH)-library-sitemap): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
$($(PUBLISH)-library-sitemap): $($(PUBLISH)-library-sitemap-src)
$($(PUBLISH)-library-sitemap): $($(PUBLISH)-library-sitemap-files)
$($(PUBLISH)-library-sitemap): $($(PUBLISH)-library-sitemap-vars)
$($(PUBLISH)-library-sitemap):
	@$(MAKE) \
		COMPOSER_DOITALL_$(PUBLISH)="$(DOFORCE)" \
		$(PUBLISH)-library-sitemap
	@$(call $(PUBLISH)-library-sitemap-file) >$(@)

#>		$(ECHO) "$(PUBLISH_METATITL): \"$(SITEMAP_TITLE)\"\n";
override $(PUBLISH)-library-sitemap-file = \
	{ \
		$(ECHO) "---\n"; \
		$(ECHO) "pagetitle: \"$(SITEMAP_TITLE)\"\n"; \
		$(ECHO) "$(PUBLISH_METADESC): \"$(FEED_DESCRIPTION)\"\n"; \
		$(ECHO) "$(PUBLISH_METADATE): \"$(call DATEMARK,$(DATENOW))\"\n"; \
		$(ECHO) "---\n"; \
		$(ECHO) "$(PUBLISH_CMD_BEG) $(patsubst $(COMPOSER_ROOT)%,$(PUBLISH_CMD_ROOT)%,$($(PUBLISH)-library-sitemap-src)) $(PUBLISH_CMD_END)\n"; \
	}

override $(PUBLISH)-library-sitemap-self = \
	if [ ! -f "$(COMPOSER_LIBRARY)/$(call PUBLISH_LIBRARY_ITEM,sitemap)" ]; then \
		$(call $(PUBLISH)-library-sitemap-file) >$($(PUBLISH)-library-sitemap); \
		$(TOUCH) $(COMPOSER_LIBRARY)/$(call PUBLISH_LIBRARY_ITEM,sitemap); \
	fi

########################################
##### {{{5 $(PUBLISH)-library-sitemap-src
########################################

#> update: $(PUBLISH)-library-$(@)

$($(PUBLISH)-library-sitemap-src): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
$($(PUBLISH)-library-sitemap-src): $($(PUBLISH)-library-sitemap-files)
$($(PUBLISH)-library-sitemap-src): $(call $(PUBLISH)-library-sitemap-vars)
$($(PUBLISH)-library-sitemap-src):
	@$(call $(HEADERS)-note,$(@),*,$(PUBLISH)-sitemap)
	@$(ECHO) "" >$(@).$(COMPOSER_BASENAME)
	@$(ECHO) "$(PUBLISH_CMD_BEG) fold-begin group library-sitemap $(PUBLISH_CMD_END)\n" >>$(@).$(COMPOSER_BASENAME)
	@$(eval override NUM := 0) \
		$(foreach FILE,$($(PUBLISH)-library-sitemap-files),\
			$(eval override NAME := $(call $(PUBLISH)-library-sitemap-name,$(FILE))) \
			if [ "$(NUM)" -gt "0" ] && [ -n "$(SITEMAP_SPACER)" ]; then \
				$(ECHO) "$(PUBLISH_CMD_BEG) spacer $(PUBLISH_CMD_END)\n" >>$(@).$(COMPOSER_BASENAME); \
			fi; \
			EXPAND="$(SPECIAL_VAL)"; \
			if [ -n "$(SITEMAP_EXPANDED)" ]; then \
				if	[ "$(SITEMAP_EXPANDED)" = "$(SPECIAL_VAL)" ] || \
					[ "$(NUM)" -lt "$(SITEMAP_EXPANDED)" ]; \
				then \
					EXPAND="."; \
				fi; \
			fi; \
			{ \
				$(ECHO) "$(PUBLISH_CMD_BEG) fold-begin 1 $${EXPAND} library-sitemap $(NAME) $(PUBLISH_CMD_END)\n"; \
				$(ECHO) "$(PUBLISH_CMD_BEG) $(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT),$(FILE),1,1) $(PUBLISH_CMD_END)\n"; \
				$(ECHO) "$(PUBLISH_CMD_BEG) fold-end $(PUBLISH_CMD_END)\n"; \
			} \
				>>$(@).$(COMPOSER_BASENAME); \
			$(call NEWLINE) \
			$(eval override NUM := $(shell $(EXPR) $(NUM) + 1)) \
		)
	@$(ECHO) "$(PUBLISH_CMD_BEG) fold-end group $(PUBLISH_CMD_END)\n" >>$(@).$(COMPOSER_BASENAME)
	@$(ECHO) "$(_S)"
	@$(MV) $(@).$(COMPOSER_BASENAME) $(@) $($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

########################################
##### {{{5 $(PUBLISH)-library-sitemap-files
########################################

#> update: $(PUBLISH)-library-$(@)

$($(PUBLISH)-library-sitemap-files): $(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))
$($(PUBLISH)-library-sitemap-files): $(call $(PUBLISH)-library-sitemap-vars)
$($(PUBLISH)-library-sitemap-files):
	@$(eval override NAME := $(call $(PUBLISH)-library-sitemap-name,$(@)))
	@$(eval override ROOT := $(call $(PUBLISH)-library-sitemap-root,$(@)))
	@$(call $(HEADERS)-note,$(@),$(NAME),$(PUBLISH)-sitemap)
#> magic token!
	@$(eval override SITEMAP_EXCLUDE := $(shell \
		$(call ENV_MAKE) --directory $(ROOT) $(CONFIGS)$(.)yml \
		| $(YQ_WRITE) ".variables.$(PUBLISH)-library.sitemap.exclude" \
		| $(call COMPOSER_YML_DATA_PARSE,, $(NULL)) \
	))
	@$(if $(filter $(ROOT),$(COMPOSER_LIBRARY)),\
		$(call $(PUBLISH)-library-sitemap-self) \
	)
	@$(ECHO) "$(_S)"
	@$(MKDIR) $(abspath $(dir $(@))) $($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
	@$(ECHO) "" >$(@).$(COMPOSER_BASENAME)
	@$(ECHO) "|||\n|:------|:---|\n" >>$(@).$(COMPOSER_BASENAME)
#> update: $(HEADERS)-note.*$(_H)
	@$(if $(and \
		$(SITEMAP_EXCLUDE) ,\
		$(filter $(subst *,%,$(SITEMAP_EXCLUDE)),$(call $(PUBLISH)-library-sitemap-tgts,$(@))) \
	),\
		$(call $(NOTHING)-$(NOTHING),$(@),$(_H)$(COMPOSER_YML)$(_D) $(MARKER) $(_H)$(PUBLISH)-library.sitemap.exclude$(_D) $(MARKER) $(_N)$(SITEMAP_EXCLUDE),$(PUBLISH)-sitemap); \
	)
	@$(foreach FILE,$(sort $(filter-out $(subst *,%,$(SITEMAP_EXCLUDE)),$(call $(PUBLISH)-library-sitemap-tgts,$(@)))),\
		$(call $(PUBLISH)-library-sitemap-create,$(@).$(COMPOSER_BASENAME),$(FILE)); \
		$(call NEWLINE) \
	)
	@$(PANDOC_MD_TO_HTML) $(@).$(COMPOSER_BASENAME) \
		| $(SED) "s|^[<]table.+$$|<table class=\"$(COMPOSER_TINYNAME)-table\">|g" \
		>$(@).$(PUBLISH)
	@$(ECHO) "$(_S)"
	@$(RM) $(@).$(COMPOSER_BASENAME)	$($(DEBUGIT)-output)
	@$(MV) $(@).$(PUBLISH) $(@)		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

########################################
##### {{{5 $(PUBLISH)-library-sitemap-create
########################################

#>	$(call $(HEADERS)-note,$(patsubst %.$(COMPOSER_BASENAME),%,$(1)),$(2),$(PUBLISH)-sitemap);
override $(PUBLISH)-library-sitemap-create = \
	$(ECHO) "$(_N)"; \
	{ $(call $(PUBLISH)-library-sitemap-run,$(1),$(2)); } \
		| $(TEE) --append $(1) $($(PUBLISH)-$(DEBUGIT)-output); \
		if [ "$${PIPESTATUS[0]}" != "0" ]; then exit 1; fi; \
	$(ECHO) "$(_D)"

#WORKING:FIX:TESTING:CLISTVAR:DIGEST:SITEMAP
#	readme.txt ends up with "--"... can't we try to parse it...?
#		is there any case where we want "--" instead of a "no metadata" output...?
#		this should probably be only for unknown file types, which we then need to add an example to the site... (or just convert readme.txt into a different extension...)
#	need a sitemap fail condition for failed symlinks, yes..?
#		need a test for redirect/sitemap excludes headers...

#WORKING:FIX:FORMAT
#	need to clean up all the "update" comments, now that everything is refactored...
#	for example, TYPE_TARGETS no longer has any bearing here... we are all equal in the eyes of...

#> update: TYPE_TARGETS
override $(PUBLISH)-library-sitemap-run = \
	ROOT="$(ROOT)"; \
	DEST=""; \
	LIST=($(call $(PUBLISH)-library-sitemap-list,$(@),$(2))); \
	if [ -L "$(ROOT)/$(2)" ]; then \
		ROOT="$(abspath $(dir $(realpath $(ROOT)/$(2))))"; \
		DEST="$(realpath $(ROOT)/$(2))"; \
		LIST=($(call $(PUBLISH)-library-sitemap-link,$(@),$(2))); \
	fi; \
	$(ECHO) "| "; \
	if [ -n "$${LIST[0]}" ]; then \
		$(ECHO) "[$$( \
			cd $${ROOT} && $(call PUBLISH_SH_RUN) metainfo-block . $${LIST[@]} \
			$($(PUBLISH)-$(DEBUGIT)-date); \
		)]($(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT),$(ROOT)/$(2),1,1))"; \
	else \
		$(ECHO) "--"; \
	fi; \
	$(ECHO) " | "; \
	$(ECHO) "[$(2)]($(call COMPOSER_CONV,$(PUBLISH_CMD_ROOT),$(ROOT)/$(2),1,1))$$( \
			if [ -L "$(ROOT)/$(2)" ]; then \
				$(ECHO) " *$(MARKER)* *[$$( \
					$(REALPATH) $(ROOT) $${DEST} \
				)]($$( \
					$(ECHO) "$${DEST}" \
					| $(SED) "s|^$(COMPOSER_ROOT_REGEX)|$(PUBLISH_CMD_ROOT)|g" \
				))*"; \
			fi \
		)"; \
	$(ECHO) "\n"

########################################
#### {{{4 $(PUBLISH)-library-%
########################################

#> update: $(PUBLISH)-library-sort-yq

#WORKING:FIX:TESTING:CLISTVAR
#>	| .[].\"$(COMPOSER_CMS)\".\"$(KEY_DATE)\" |= .\"$(COMPOSER_CMS)\".\"$(KEY_DATE_PARSE)\" \
#>	| .[] |= pick([ \
#>		\"\"$(COMPOSER_CMS)\".$(KEY_DATE)\", \
#>		\"title\", \
#>		\"$(COMPOSER_CMS)\".\"$(KEY_FILE)\" | ( .\"$(KEY_FILE_BASE)\" + .\"$(KEY_FILE_EXT)\" ) \
#>	])

override $(PUBLISH)-library-sort-yq = \
	sort_by( \
		.title, \
		.\"$(COMPOSER_CMS)\".\"$(KEY_FILE)\" | ( .\"$(KEY_FILE_BASE)\" + .\"$(KEY_FILE_EXT)\" ) \
	) | reverse \
	| sort_by( \
		with_dtf(\"$(!)$(PUBLISH_DATES_FORMAT_INTERNAL)\"; .\"$(COMPOSER_CMS)\".\"$(KEY_DATE)\".\"$(KEY_DATE_PARSE)\") \
	) | reverse

override $(PUBLISH)-library-sort-sh = \
	if [ "$(1)" = "date" ]; then \
		$(SORT_NUM) --reverse; \
	else \
		$(SORT_NUM); \
	fi

########################################
### {{{3 $(PUBLISH)-$(PRINTER)
########################################

########################################
#### {{{4 $(PUBLISH)-$(PRINTER)-$(@)
########################################

#> $(PUBLISH)-$(PRINTER) > $(PUBLISH)-$(PRINTER)-$(@)

ifneq ($(COMPOSER_LIBRARY),)
ifneq ($(filter $(PUBLISH)-$(PRINTER)%,$(MAKECMDGOALS)),)
override $(PUBLISH)-$(PRINTER)-dir	:= $(patsubst $(COMPOSER_LIBRARY_ROOT),,$(patsubst $(COMPOSER_LIBRARY_ROOT)/%,%/,$(CURDIR)))
override $(PUBLISH)-$(PRINTER)-file	:= $(if $(c_list),$(if $(wildcard $(CURDIR)/$(c_list)),$(abspath $(CURDIR)/$(c_list)),$(c_list)))
override $(PUBLISH)-$(PRINTER)-file	:= $(patsubst $(COMPOSER_LIBRARY_ROOT)/%,%,$($(PUBLISH)-$(PRINTER)-file))
override $(PUBLISH)-$(PRINTER)-rgx-dir	:= $(shell $(ECHO) "$($(PUBLISH)-$(PRINTER)-dir)"	| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g")
override $(PUBLISH)-$(PRINTER)-rgx-file	:= $(shell $(ECHO) "$($(PUBLISH)-$(PRINTER)-file)"	| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g")
override $(PUBLISH)-$(PRINTER)-tst-dir	:= (test(\"^$($(PUBLISH)-$(PRINTER)-rgx-dir)$(if $(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)),,[^/]+$$)\"))
override $(PUBLISH)-$(PRINTER)-sed-dir	:=    -e "/^$($(PUBLISH)-$(PRINTER)-rgx-dir)$(if $(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)),,[^/]+$$)/p"
override $(PUBLISH)-$(PRINTER)-tst-file	:= (test(\"^$($(PUBLISH)-$(PRINTER)-rgx-file)$$\")$(if $(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)), or test(\"[/]$($(PUBLISH)-$(PRINTER)-rgx-file)$$\")))
override $(PUBLISH)-$(PRINTER)-sed-file	:=    -e "/^$($(PUBLISH)-$(PRINTER)-rgx-file)$$/p"$(if $(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)),      -e "/[/]$($(PUBLISH)-$(PRINTER)-rgx-file)$$/p")
override $(PUBLISH)-$(PRINTER)-tst	:= $(if $($(PUBLISH)-$(PRINTER)-file),$($(PUBLISH)-$(PRINTER)-tst-file),$($(PUBLISH)-$(PRINTER)-tst-dir))
override $(PUBLISH)-$(PRINTER)-output = \
	| $(SED) "s|^$(COMPOSER_LIBRARY_ROOT_REGEX)[/]||g" \
	| $(SED) -n $(if $($(PUBLISH)-$(PRINTER)-file),$($(PUBLISH)-$(PRINTER)-sed-file),$($(PUBLISH)-$(PRINTER)-sed-dir)) \
	| $(SORT)
endif
endif

.PHONY: $(PUBLISH)-$(PRINTER)$(.)%
$(PUBLISH)-$(PRINTER)$(.)%: export override COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)$(.) ?=
$(PUBLISH)-$(PRINTER)$(.)%:
	@$(MAKE) \
		COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)="$(if $(filter undefined,$(origin COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))),$(*),$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)))" \
		COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)$(.)="$(*)" \
		COMPOSER_DOCOLOR= \
		c_list="$(c_list)" \
		$(PUBLISH)-$(PRINTER)

########################################
#### {{{4 $(PUBLISH)-$(PRINTER)
########################################

#> $(PUBLISH)-$(PRINTER) > $(PUBLISH)-$(PRINTER)-$(@)

#> update: del(.*)

.PHONY: $(PUBLISH)-$(PRINTER)
$(PUBLISH)-$(PRINTER): $(.)set_title-$(PUBLISH)-$(PRINTER)
$(PUBLISH)-$(PRINTER):
ifeq ($(or \
	$(filter $(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)$(.)),metadata) ,\
	$(filter $(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)$(.)),index) ,\
),)
	@$(call $(HEADERS))
ifneq ($(c_list),)
	@$(call $(HEADERS)-options,c_list)
	@$(call $(HEADERS)-line)
endif
endif
ifeq ($(COMPOSER_LIBRARY),)
	@$(call $(NOTHING)-$(PUBLISH)-library)
else ifeq ($(and \
	$(wildcard $($(PUBLISH)-library-metadata)) ,\
	$(wildcard $($(PUBLISH)-library-index)) \
),)
#> update: $(HEADERS)-note.*$(_H)
	@$(if $(wildcard $($(PUBLISH)-library-metadata)),,	$(call $(NOTHING)-$(NOTHING),,$(_H)$($(PUBLISH)-library-metadata)))
	@$(if $(wildcard $($(PUBLISH)-library-index)),,		$(call $(NOTHING)-$(NOTHING),,$(_H)$($(PUBLISH)-library-index)))
else ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)$(.)),metadata)
	@$(YQ_WRITE_JSON) " \
		del(.\"$(COMPOSER_CMS)\") \
		| with_entries(select(.key | $($(PUBLISH)-$(PRINTER)-tst-dir))) \
		| with_entries(select(.key | $($(PUBLISH)-$(PRINTER)-tst))) \
		" $($(PUBLISH)-library-metadata)
else ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)$(.)),index)
	@NAME="$$( \
		$(YQ_WRITE_JSON) " \
		del(.\"$(COMPOSER_CMS)\") \
		| .[].[] |= with_entries(select(.value | $($(PUBLISH)-$(PRINTER)-tst-dir))) \
		| .[].[] |= with_entries(select(.value | $($(PUBLISH)-$(PRINTER)-tst))) \
		| .[].[] |= [ (to_entries | .[].value) ] \
		| .[].[] |= del(select(length == 0)) \
		| .[] |= del(select(length == 0)) \
		" $($(PUBLISH)-library-index) \
	)"; \
	$(if $(c_list),ATTR="$$( \
		$(YQ_WRITE_JSON) " \
		del(.\"$(COMPOSER_CMS)\") \
		| .[].[] |= with_entries(select(.value | $($(PUBLISH)-$(PRINTER)-tst-dir))) \
		| .[].[] |= [ (to_entries | .[].value) ] \
		| .[].[] |= del(select(length == 0)) \
		| .[] |= with_entries(select(.key | $($(PUBLISH)-$(PRINTER)-tst-file))) \
		| .[] |= del(select(length == 0)) \
		" $($(PUBLISH)-library-index) \
	)";) \
	$(ECHO) "$${NAME}" | \
		$(YQ_WRITE_JSON) " \
		. $(if $(c_list),$(YQ_EVAL_MERGE) $${ATTR}) \
		| .[].[] |= (sort_by(.) | unique) \
		"
else ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)),$(DONOTDO))
#> magic token!
#>		.[] |= with_entries(select(.key | (. == \"$(KEY_NULL)\" or . == \"$(KEY_FALSE)\")))
	@$(MAKE) \
		COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)="$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))" \
		c_list= \
		$(PUBLISH)-$(PRINTER)$(.)index \
	| $(YQ_WRITE_OUT) " \
		.[] |= with_entries(select(.key | (. == \"$(KEY_NULL)\"))) \
		| [ [ .[].[].[] ] | unique ] \
		| to_entries | (.[0].key = \"$(call /,$(KEY_META))\") | from_entries \
		$(if $(call COMPOSER_YML_DATA_VAL,config.navbars.$(COMPOSER_TINYNAME)),\
			| (.[] | select(length == 0)) = \"$(subst *,,$(COMPOSER_TAGLINE))\" \
			) \
		" \
		| $(call COMPOSER_YML_DATA_PARSE) \
		$(YQ_WRITE_OUT_COLOR)
	@$(MAKE) \
		COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)="$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))" \
		c_list= \
		$(PUBLISH)-$(PRINTER)$(.)index \
	| $(YQ_WRITE_OUT) " \
		.[] |= .\"$(KEY_FALSE)\" \
		$(if $(call COMPOSER_YML_DATA_VAL,config.navbars.$(COMPOSER_TINYNAME)),\
			| (.[] | select(length == 0)) = \"$(subst *,,$(COMPOSER_TAGLINE))\" \
			) \
		" \
		| $(call COMPOSER_YML_DATA_PARSE) \
		$(YQ_WRITE_OUT_COLOR)
else
#>		| .[] |= [ (to_entries | .[].key) ]
	@$(MAKE) \
		COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)="$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))" \
		c_list="$(c_list)" \
		$(PUBLISH)-$(PRINTER)$(.)index \
	| $(YQ_WRITE_OUT) " \
		.[].[] |= length \
		$(if $(filter $(PRINTER),$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))),\
			| .[] |= (to_entries | (sort_by(.value) | reverse) | from_entries) \
			) \
		" \
		| $(call COMPOSER_YML_DATA_PARSE) \
		$(YQ_WRITE_OUT_COLOR)
ifneq ($(c_list),)
	@$(LINERULE)
	@$(MAKE) \
		COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)="$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))" \
		c_list="$(c_list)" \
		$(PUBLISH)-$(PRINTER)$(.)index \
	| $(YQ_WRITE_OUT) \
		| $(call COMPOSER_YML_DATA_PARSE) \
		$(YQ_WRITE_OUT_COLOR)
endif
#WORKING:FIX:TESTING:CLIST
#	see if these $(MAKE) commands can be $($(MAKE) ... &), to maybe speed up performance
#	this whole thing actually needs a bit of review... the COMPOSER_EXPORTS_FILEEXT is pulling a whole list, and c_list is doing nothing there... using the publish-printer-output to filter this one...
#	so why use c_list on the other two?  any value there...?
#> update: $(CONFIGS)$(.)COMPOSER_.*
ifneq ($(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)),$(PRINTER))
	@{ \
		$(call ENV_MAKE,$(TESTING_MAKEJOBS)) \
			COMPOSER_DOITALL_$(CONFIGS)="$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))" \
			c_list="$(c_list)" \
			$(CONFIGS)$(.)COMPOSER_EXPORTS_FILEEXT \
			| $(SED) \
				-e "/^.+$(TOKEN)$$/d" \
				-e "s|$(TOKEN)$(TOKEN).+$$||g" \
				-e "s|(.+)$(TOKEN)(.+)|\1\2|g" \
			; \
		$(MAKE) \
			COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)="$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))" \
			c_list="$(c_list)" \
			$(PUBLISH)-$(PRINTER)$(.)metadata \
			| $(YQ_WRITE) ".[].\"$(COMPOSER_CMS)\".\"$(KEY_FILE)\" | ( .\"$(KEY_FILE_BASE)\" + .\"$(KEY_FILE_EXT)\" )" \
			| $(call COMPOSER_YML_DATA_PARSE) \
			; \
		$(MAKE) \
			COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER)="$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))" \
			c_list="$(c_list)" \
			$(PUBLISH)-$(PRINTER)$(.)index \
			| $(YQ_WRITE) ".[].[].[]" \
			| $(call COMPOSER_YML_DATA_PARSE) \
			; \
	} \
		$(call $(PUBLISH)-$(PRINTER)-output) \
		| $(SORT) \
		| while read -r FILE; do \
			$(LINERULE); \
			$(call $(PUBLISH)-$(PRINTER)-$(TARGETS),$${FILE}); \
		done
	@$(LINERULE)
	@$(ECHO) "$(_N)"
	@$(call ENV_MAKE,$(TESTING_MAKEJOBS)) \
		COMPOSER_DOITALL_$(CONFIGS)="$(COMPOSER_DOITALL_$(PUBLISH)-$(PRINTER))" \
		c_list="$(c_list)" \
		$(CONFIGS)$(.)COMPOSER_IGNORES_FILEEXT \
		| $(SED) "/^.+$(TOKEN)$$/d" \
		| $(SORT) \
		$(call $(PUBLISH)-$(PRINTER)-output)
	@$(ECHO) "$(_D)"
endif
endif

########################################
#### {{{4 $(PUBLISH)-$(PRINTER)-$(TARGETS)
########################################

#> update: del(.*)

#WORKING:FIX:TESTING:CLISTVAR
#		del(.\"$(COMPOSER_CMS)\") \
#		| .\"$(1)\" \
#		| del(.\"$(KEY_UPDATED)\") \
#		| del(.\"$(KEY_FILE)\") \

#>		cd $(COMPOSER_LIBRARY_ROOT) && $(LS) --color="none" $(1) $(COLUMN_LS);
override $(PUBLISH)-$(PRINTER)-$(TARGETS) = \
	$(PRINT) "$(_M)$(MARKER) $(1)"; \
	$(ECHO) "$(_N)$(DIVIDE) "; \
	if [ -f "$(COMPOSER_LIBRARY_ROOT)/$(1)" ]; then \
		cd $(COMPOSER_LIBRARY_ROOT) && $(LS) --color="none" $(1); \
		$(ECHO) "$(_D)"; \
		$(YQ_READ) $(COMPOSER_LIBRARY_ROOT)/$(1) \
			| $(YQ_WRITE_OUT) \
			| $(call COMPOSER_YML_DATA_PARSE) \
			$(YQ_WRITE_OUT_COLOR); \
	else \
		$(PRINT) "$(_F)$(KEY_NULL)"; \
	fi; \
	$(PRINT) "$(_E)$(DIVIDE) $(call COMPOSER_CONV,$(EXPAND),$($(PUBLISH)-library-metadata),1,1)"; \
	$(YQ_WRITE_OUT) ".\"$(1)\" " $($(PUBLISH)-library-metadata) \
		| $(call COMPOSER_YML_DATA_PARSE) \
		$(YQ_WRITE_OUT_COLOR); \
	$(PRINT) "$(_E)$(DIVIDE) $(call COMPOSER_CONV,$(EXPAND),$($(PUBLISH)-library-index),1,1)"; \
	$(YQ_WRITE_OUT) " \
		del(.\"$(COMPOSER_CMS)\") \
		| .[].[] |= with_entries(select(.value | test(\"^$$( \
				$(ECHO) "$(1)" \
				| $(SED) "s|($(SED_ESCAPE_LIST))|[\1]|g" \
			)$$\"))) \
		| .[].[] |= [ (to_entries | .[].value) ] \
		| .[].[] |= del(select(length == 0)) \
		| .[] |= del(select(length == 0)) \
		| .[] |= [ (to_entries | .[].key) ] \
		| with(select(.title); (.title |= (to_entries | .[0].value))) \
		" $($(PUBLISH)-library-index) \
		| $(call COMPOSER_YML_DATA_PARSE) \
		$(YQ_WRITE_OUT_COLOR); \
	$(ECHO) "$(_D)"

########################################
### {{{3 $(PUBLISH)-$(EXAMPLE)
########################################

#WORKING:FIX:TESTING:CLISTVAR
#	add a breaking test to verify that COMPOSER_DEPENDS works correctly, particularly with COMPOSER_LIBRARY_AUTO_UPDATE
#	what we need to see is: what about *.md files that are *constructed* in a lower directory?

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)
########################################

#WORKING:FIX:TESTING
#	the testing version is simply too unweildy to be useful...
#		collapse into a single two-tier directory that expresses all the various tests...
#		exclude the directory from sitemap...

#> update: $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)

#> $(PUBLISH)-$(EXAMPLE): $(.)$(PUBLISH)-$(INSTALL)
#>	$(PUBLISH)-$(EXAMPLE)-$(INSTALL),$(COMPOSER_DEBUGIT) || --filter="-_/$(PANDOC_DIR_TESTING)/**"
#> $(PUBLISH)-$(EXAMPLE)-$(TESTING) = $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)
#>	$(CONFIGS)
#>		$(COMPOSER_SETTINGS)
#>			$(word 3,$(PUBLISH_DIRS)) == COMPOSER_INCLUDE=""
#>			COMPOSER_DEPENDS="1"
#>			$(PUBLISH_REDIRECT_FILE)$(_)$(call /,$(TESTING)).$(EXTN_HTML)
#>			$(PUBLISH_REDIRECT_FILE)$(_)$(call /,$(TESTING)).$(EXTN_LPDF)
#>		$(COMPOSER_YML)
#>			$(*_MOD)
#>			folder.auto_update: $(LIBRARY_AUTO_UPDATE_MOD) = 1
#>			library * $(SPECIAL_VAL)
#>			$(PUBLISH)-info-top: ICON
#>			$(word 2,$(PUBLISH_DIRS)) == $(TESTING)
#>		$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_CSS_PUBLISH)
#>		$(call DO_HEREDOC,PUBLISH_PAGE_EXAMPLE_DISPLAY)
#>	$(SHELL)
#>		$(PUBLISH_PAGEDIR)$(COMPOSER_FILEEXT_DEFAULT) + $(word 3,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
#>		$(PUBLISH_PAGEDIR).$(EXTN_LPDF)
#>		$(dir $(PUBLISH_EXAMPLE))/$(call /,$(TESTING))$(COMPOSER_FILEEXT_DEFAULT)
#>		$(dir $(PUBLISH_EXAMPLE))/$(DONOTDO)$(COMPOSER_FILEEXT_DEFAULT) + $(dir $(PUBLISH_EXAMPLE))/$(DONOTDO).*
#>		$(PUBLISH)-$(DOFORCE) [x1]
#> $(PUBLISH)-$(EXAMPLE)-$(CONFIGS) = $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(CONFIGS)
#>	$(SHELL)
#>		exit 0
#> $(COMPOSER_DEBUGIT)
#>	$(CONFIGS)
#>		$(COMPOSER_YML)
#>			folder.auto_update: $(KEY_NULL)
#>	$(SHELL)
#>		$(COMPOSER_RELEASE) && "#> update: HEREDOC_CUSTOM_PUBLISH"
#>		$(PUBLISH_DIRS_CONFIGS) + $(PUBLISH_DIRS_DEBUGIT)

#> update: $(NOTHING)-%

.PHONY: $(PUBLISH)-$(EXAMPLE)
$(PUBLISH)-$(EXAMPLE): $(.)set_title-$(PUBLISH)-$(EXAMPLE)
$(PUBLISH)-$(EXAMPLE): $(PUBLISH_ROOT)/$(.)$(PUBLISH)-$(INSTALL)
$(PUBLISH)-$(EXAMPLE):
	@$(call $(HEADERS))
ifeq ($(wildcard $(firstword $(RSYNC))),)
	@$(if $(wildcard $(firstword $(RSYNC))),,$(call $(NOTHING)-$(NOTHING),,rsync))
else
	@$(foreach FILE,$(PUBLISH_DIRS_CONFIGS),\
		$(call $(HEADERS)-note,$(PUBLISH_ROOT),$(FILE),,$(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE))); \
	)
	@$(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)) \
		$($(PUBLISH)-$(EXAMPLE)-$(TARGETS))
endif

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) :=

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)-$(INSTALL)
########################################

#> update: $(NOTHING)-%

$(PUBLISH_ROOT)/$(.)$(PUBLISH)-$(INSTALL):
ifneq ($(wildcard $(firstword $(RSYNC))),)
	@$(call $(HEADERS),$(PUBLISH)-$(EXAMPLE))
	@$(ECHO) "$(_S)"
	@$(MKDIR)						$(PUBLISH_ROOT) $($(DEBUGIT)-output)
	@$(foreach FILE,$(PUBLISH_DIRS_CONFIGS),\
		$(MKDIR)					$(PUBLISH_ROOT)/$(FILE) $($(DEBUGIT)-output); \
		$(call NEWLINE) \
	)
	@$(ECHO) "$(_D)"
	@$(call ENV_MAKE,$(MAKEJOBS),,$(COMPOSER_DOCOLOR)) \
		--directory $(PUBLISH_ROOT) \
		--makefile $(COMPOSER) \
		$(DOSETUP)
	@$(call $(PUBLISH)-$(EXAMPLE)-$(INSTALL),$(PUBLISH_ROOT),$(COMPOSER_DEBUGIT))
	@$(call ENV_MAKE,$(MAKEJOBS),,$(COMPOSER_DOCOLOR),COMPOSER_RELEASE_EXAMPLE) \
		--directory $(PUBLISH_ROOT) \
		--makefile $(PUBLISH_ROOT)/$(COMPOSER_CMS)/$(MAKEFILE) \
		$(INSTALL)-$(DOFORCE)
	@$(ECHO) "$(call COMPOSER_TIMESTAMP)\n" >$(@)
endif
	@$(ECHO) ""

#> update: $(PUBLISH)-$(EXAMPLE)-$(INSTALL)
override $(PUBLISH)-$(EXAMPLE)-$(INSTALL) = \
	$(MKDIR) $(1); \
	if [ -z "$(2)" ]; then \
		$(RM) --recursive				$(1)/$(notdir $(PANDOC_DIR))/$(PANDOC_DIR_TESTING); \
	fi; \
	$(RSYNC) \
		--delete-excluded \
		--prune-empty-dirs \
		--filter="-_/.**" \
		--filter="-_/**/.**" \
		--filter="-_/$(MAKEFILE)" \
		--filter="P_/$(MAKEFILE)" \
		--filter="-_/**/$(MAKEFILE)" \
		--filter="P_/**/$(MAKEFILE)" \
		\
		--filter="+_/**/" \
		$(if $(2),,--filter="-_/$(PANDOC_DIR_TESTING)/**") \
		--filter="+_/**$(COMPOSER_FILEEXT_DEFAULT)" \
		--filter="-_/**" \
		$(PANDOC_DIR)/					$(1)/$(notdir $(PANDOC_DIR)); \
	if [ -n "$(2)" ]; then \
		$(call DO_HEREDOC,$(PUBLISH)-$(EXAMPLE)-$(INSTALL)-$(PANDOC_BIN_NAME)) \
								>$(1)/$(notdir $(PANDOC_DIR))/$(PANDOC_DIR_TESTING)/$(COMPOSER_SETTINGS); \
	fi; \
	$(RSYNC) $(PANDOC_DIR)/MANUAL.txt			$(1)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_DEFAULT),$(word 4,$(PUBLISH_FILES))); \
	$(RSYNC) \
		--delete-excluded \
		--prune-empty-dirs \
		--filter="-_/.**" \
		--filter="-_/**/.**" \
		--filter="-_/$(MAKEFILE)" \
		--filter="P_/$(MAKEFILE)" \
		--filter="-_/**/$(MAKEFILE)" \
		--filter="P_/**/$(MAKEFILE)" \
		\
		$(BOOTSTRAP_DIR)/$(PUBLISH_BOOTSTRAP_SRC)/	$(1)/$(notdir $(BOOTSTRAP_DIR)); \
	$(FIND)							$(1)/$(notdir $(BOOTSTRAP_DIR)) \
		-path "*$(PUBLISH_BOOTSTRAP_FILEEXT)" \
		| while read -r FILE; do \
			$(SED) -i -e "s|^[\#]{1}||g" -e "s|[<]img[ ][^>]+[>]||g" $${FILE}; \
			$(TOUCH) --date="$(call DATEMARK,$(DATENOW))" $${FILE}; \
		done

override define $(PUBLISH)-$(EXAMPLE)-$(INSTALL)-$(PANDOC_BIN_NAME) =
override COMPOSER_FAILIFW :=
override COMPOSER_IGNORES := horizontalRule.md
endef

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)-$(PRINTER)
########################################

#> update: COMPOSER_CONV.*COMPOSER_TINYNAME

override $(PUBLISH)-$(EXAMPLE)-$(PRINTER) := \
	$(foreach PDIR,$(PUBLISH_DIRS),\
	$(foreach PCMD,$(PUBLISH_DIRS_PRINTER),\
		$(PCMD)$(TOKEN)$(PDIR) \
	))

.PHONY: $(PUBLISH)-$(EXAMPLE)-$(PRINTER)
$(PUBLISH)-$(EXAMPLE)-$(PRINTER): $($(PUBLISH)-$(EXAMPLE)-$(PRINTER))
$(PUBLISH)-$(EXAMPLE)-$(PRINTER):
	@$(ECHO) ""

$($(PUBLISH)-$(EXAMPLE)-$(PRINTER)):
	@$(eval override PDST := $(PUBLISH_ROOT)/$(.)$(PUBLISH)-$(PRINTER))
	@$(eval override PDIR := $(word 2,$(subst $(TOKEN), ,$(@))))
	@$(eval override PCMD := $(word 1,$(subst $(TOKEN), ,$(@))))
	@$(eval override POUT := $(patsubst .,_$(PUBLISH_INDEX),$(subst /,$(.),$(PDIR)))$(.)$(PCMD))
	@$(ECHO) "$(_S)"
	@$(MKDIR)	$(PUBLISH_ROOT)/$(.)$(PUBLISH)-$(PRINTER)		$($(DEBUGIT)-output)
	@$(RM)		$(PUBLISH_ROOT)/$(.)$(PUBLISH)-$(PRINTER)/$(POUT)	$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
#>		{ $(call $(HEADERS)-action,$(PDIR),$(PCMD),$(LOUT),$(PUBLISH)-$(EXAMPLE)-$(PRINTER),1); }
	@$(foreach PLST,$(PUBLISH_DIRS_PRINTER_LIST),\
		$(eval override LOUT := $(subst $(TOKEN), ,$(PLST))) \
		$(ENDOLINE) | $(TEE) --append $(PDST)/$(POUT); \
		$(call $(HEADERS)-note,$(PDIR),$(LOUT),$(PCMD),$(PUBLISH)-$(EXAMPLE)-$(PRINTER)) \
			| $(TEE) --append $(PDST)/$(POUT) \
			; \
		$(call NEWLINE) \
		time $(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR),COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)) \
			--directory $(PUBLISH_ROOT)/$(PDIR) \
			$(PCMD) \
			c_list="$(LOUT)" \
			| $(SED) "s|$(PUBLISH_ROOT)|$(EXPAND)|g" \
			| $(TEE) --append $(PDST)/$(POUT) \
			; \
		$(call NEWLINE) \
	)

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_SETTINGS)
########################################

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) += $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_SETTINGS)

.PHONY: $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_SETTINGS)
$(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_SETTINGS):
	@$(call $(HEADERS)-file,$(PUBLISH_ROOT),$(EXPAND)/$(COMPOSER_SETTINGS))
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH)				>$(PUBLISH_ROOT)/$(COMPOSER_CMS)/$(COMPOSER_SETTINGS)
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_EXAMPLE,,1)		>$(PUBLISH_ROOT)/$(word 1,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
else
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_EXAMPLE)			>$(PUBLISH_ROOT)/$(word 1,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
endif
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_NOTHING)			>$(PUBLISH_ROOT)/$(word 2,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS,,1)		>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
else
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS)			>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
endif
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_PANDOC_DIR)		>$(PUBLISH_ROOT)/$(word 4,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
#>	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_BOOTSTRAP_DST)		>$(PUBLISH_ROOT)/$(word 5,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
	@$(foreach FILE,$(PUBLISH_BOOTSTRAP_DST),\
		$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_BOOTSTRAP_DST)	>$(PUBLISH_ROOT)/$(notdir $(BOOTSTRAP_DIR))/$(FILE)/$(COMPOSER_SETTINGS) \
		$(call NEWLINE) \
	)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_BOOTSTRAP_SRC)		>$(PUBLISH_ROOT)/$(notdir $(BOOTSTRAP_DIR))/$(COMPOSER_SETTINGS)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_PAGEDIR)			>$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)/$(COMPOSER_SETTINGS)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_MK_PUBLISH_SHOWDIR)			>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(COMPOSER_SETTINGS)
	@$(SED) -i "s|[[:space:]]*$$||g"					$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(COMPOSER_SETTINGS)
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
#>	@$(ECHO) "override COMPOSER_INCLUDE :=\n"				>>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
	@$(foreach FILE,$(PUBLISH_DIRS_CONFIGS),\
		$(ECHO) "override COMPOSER_DEPENDS := 1\n"			>>$(PUBLISH_ROOT)/$(FILE)/$(COMPOSER_SETTINGS); \
	)
endif

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_YML)
########################################

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) += $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_YML)

.PHONY: $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_YML)
$(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_YML):
	@$(call $(HEADERS)-file,$(PUBLISH_ROOT),$(EXPAND)/$(COMPOSER_YML))
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML,1,1)				>$(PUBLISH_ROOT)/$(COMPOSER_CMS)/$(COMPOSER_YML)
else
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML,1)				>$(PUBLISH_ROOT)/$(COMPOSER_CMS)/$(COMPOSER_YML)
endif
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_LIBRARY,,$(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY)$(COMPOSER_FILEEXT_SPECIAL)) \
										>$(PUBLISH_ROOT)/$(PUBLISH_LIBRARY).yml
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_LIBRARY,,$(PUBLISH_CMD_ROOT)/$(PUBLISH_LIBRARY_ALT)$(COMPOSER_FILEEXT_SPECIAL)) \
										>$(PUBLISH_ROOT)/$(PUBLISH_LIBRARY_ALT).yml
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_EXAMPLE,,1)		>$(PUBLISH_ROOT)/$(word 1,$(PUBLISH_DIRS))/$(COMPOSER_YML)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_NOTHING,,1)		>$(PUBLISH_ROOT)/$(word 2,$(PUBLISH_DIRS))/$(COMPOSER_YML)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_CONFIGS,,1)		>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_YML)
else
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_EXAMPLE)		>$(PUBLISH_ROOT)/$(word 1,$(PUBLISH_DIRS))/$(COMPOSER_YML)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_NOTHING)		>$(PUBLISH_ROOT)/$(word 2,$(PUBLISH_DIRS))/$(COMPOSER_YML)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_CONFIGS)		>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_YML)
endif
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_PANDOC_DIR)		>$(PUBLISH_ROOT)/$(word 4,$(PUBLISH_DIRS))/$(COMPOSER_YML)
#>	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_BOOTSTRAP_DST)		>$(PUBLISH_ROOT)/$(word 5,$(PUBLISH_DIRS))/$(COMPOSER_YML)
	@$(foreach FILE,$(PUBLISH_BOOTSTRAP_DST),\
		$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_BOOTSTRAP_DST)	>$(PUBLISH_ROOT)/$(notdir $(BOOTSTRAP_DIR))/$(FILE)/$(COMPOSER_YML) \
		$(call NEWLINE) \
	)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_BOOTSTRAP_SRC)		>$(PUBLISH_ROOT)/$(notdir $(BOOTSTRAP_DIR))/$(COMPOSER_YML)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_PAGEDIR)		>$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)/$(COMPOSER_YML)
	@$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_SHOWDIR)		>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(COMPOSER_YML)
	@$(SED) -i "s|[[:space:]]*$$||g"					$(PUBLISH_ROOT)/$(word 2,$(PUBLISH_DIRS))/$(COMPOSER_YML)
	@$(ECHO) "$(_E)"
	@$(LN)									$(PUBLISH_ROOT)/$(PUBLISH_LIBRARY).yml \
										$(PUBLISH_ROOT)/$(PUBLISH_INCLUDE).$(EXTN_HTML).yml \
										$($(DEBUGIT)-output)
	@$(LN)									$(PUBLISH_ROOT)/$(PUBLISH_LIBRARY).yml \
										$(PUBLISH_ROOT)/$(PUBLISH_SITEMAP).$(EXTN_HTML).yml \
										$($(DEBUGIT)-output)
	@$(LN)									$(PUBLISH_ROOT)/$(PUBLISH_LIBRARY_ALT).yml \
										$(PUBLISH_ROOT)/$(PUBLISH_INCLUDE_ALT).$(EXTN_HTML).yml \
										$($(DEBUGIT)-output)
	@$(LN)									$(PUBLISH_ROOT)/$(PUBLISH_LIBRARY_ALT).yml \
										$(PUBLISH_ROOT)/$(PUBLISH_SITEMAP_ALT).$(EXTN_HTML).yml \
										$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_CSS_PUBLISH)
########################################

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) += $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_CSS_PUBLISH)

.PHONY: $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_CSS_PUBLISH)
$(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_CSS_PUBLISH):
	@$(call $(HEADERS)-file,$(PUBLISH_ROOT),$(EXPAND)/$(COMPOSER_CSS_PUBLISH))
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(ECHO) "$(_E)"
	@$(LN)	$(call CSS_THEME,$(PUBLISH),custom) \
		$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_CSS_PUBLISH) \
		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
else
	@$(ECHO) "$(_S)"
	@$(RM)	$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_CSS_PUBLISH) \
		$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
endif

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_FILEEXT_DEFAULT)
########################################

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) += $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_FILEEXT_DEFAULT)

.PHONY: $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_FILEEXT_DEFAULT)
$(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_FILEEXT_DEFAULT):
	@$(call $(HEADERS)-file,$(PUBLISH_ROOT),$(EXPAND)/*$(COMPOSER_FILEEXT_DEFAULT))
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,PUBLISH_PAGE_1,,1)			>$(PUBLISH_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_DEFAULT),$(word 1,$(PUBLISH_FILES)))
else
	@$(call DO_HEREDOC,PUBLISH_PAGE_1)			>$(PUBLISH_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_DEFAULT),$(word 1,$(PUBLISH_FILES)))
endif
	@$(call DO_HEREDOC,PUBLISH_PAGE_1_INCLUDE)		>$(PUBLISH_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_SPECIAL),$(word 1,$(PUBLISH_FILES)))
	@$(call DO_HEREDOC,PUBLISH_PAGE_2)			>$(PUBLISH_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_DEFAULT),$(word 2,$(PUBLISH_FILES)))
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,PUBLISH_PAGE_3,,1)			>$(PUBLISH_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_DEFAULT),$(word 3,$(PUBLISH_FILES)))
else
	@$(call DO_HEREDOC,PUBLISH_PAGE_3)			>$(PUBLISH_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_DEFAULT),$(word 3,$(PUBLISH_FILES)))
endif
	@$(SED) -i "s|[[:space:]]+$$||g"			$(PUBLISH_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_DEFAULT),$(word 1,$(PUBLISH_FILES)))
	@$(SED) -i "s|[[:space:]]+$$||g"			$(PUBLISH_ROOT)/$(patsubst %.$(EXTN_HTML),%$(COMPOSER_FILEEXT_DEFAULT),$(word 3,$(PUBLISH_FILES)))
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,PUBLISH_PAGE_3_HEADER,,1)		>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_HEADER)
else
	@$(call DO_HEREDOC,PUBLISH_PAGE_3_HEADER)		>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_HEADER)
endif
	@$(call DO_HEREDOC,PUBLISH_PAGE_3_FOOTER)		>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_FOOTER)
	@$(call DO_HEREDOC,PUBLISH_PAGE_3_APPEND)		>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
#> update: HELPOUT.*-links
	@$(ECHO) "\n"						>>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
	@$(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-links,1)	>>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
	@$(ECHO) "\n"						>>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
	@$(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-links_ext,1)	>>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
#>	@$(ECHO) "\n"						>>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
#>	@$(call ENV_MAKE) $(HELPOUT)-$(TARGETS)			>>$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
	@$(SED) -i "s|[[:space:]]+$$||g"			$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(PUBLISH_FILE_APPEND)
	@$(call DO_HEREDOC,PUBLISH_PAGE_4_HEADER)		>$(PUBLISH_ROOT)/$(word 4,$(PUBLISH_DIRS))/$(PUBLISH_FILE_HEADER)
#>	@$(call DO_HEREDOC,PUBLISH_PAGE_5_HEADER)		>$(PUBLISH_ROOT)/$(word 5,$(PUBLISH_DIRS))/$(PUBLISH_FILE_HEADER)
	@$(call DO_HEREDOC,PUBLISH_PAGE_5_HEADER)		>$(PUBLISH_ROOT)/$(notdir $(BOOTSTRAP_DIR))/$(PUBLISH_FILE_HEADER)
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,PUBLISH_PAGE_EXAMPLE,,1)		>$(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)$(COMPOSER_FILEEXT_DEFAULT)
else
	@$(call DO_HEREDOC,PUBLISH_PAGE_EXAMPLE)		>$(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)$(COMPOSER_FILEEXT_DEFAULT)
endif
	@$(call DO_HEREDOC,PUBLISH_PAGE_EXAMPLE_INCLUDE)	>$(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)$(COMPOSER_FILEEXT_SPECIAL)
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,PUBLISH_PAGE_EXAMPLE_DISPLAY,,1)	>$(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE).yml
else
	@$(call DO_HEREDOC,PUBLISH_PAGE_EXAMPLE_DISPLAY)	>$(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE).yml
endif
	@$(call DO_HEREDOC,PUBLISH_PAGE_PAGEDIR_HEADER)		>$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)-header$(COMPOSER_FILEEXT_SPECIAL)
	@$(call DO_HEREDOC,PUBLISH_PAGE_PAGEDIR_FOOTER)		>$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)-footer$(COMPOSER_FILEEXT_SPECIAL)

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)$(_)$(PUBLISH_PAGEDIR)
########################################

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) += $(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_PAGEDIR))

.PHONY: $(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_PAGEDIR))
$(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_PAGEDIR)):
	@$(call $(HEADERS)-file,$(PUBLISH_ROOT),$(EXPAND)/$(PUBLISH_PAGEDIR))
#> update: $(PUBLISH)-library-sort-yq
	@$(foreach YEAR,$(PUBLISH_PAGES_YEARS),\
		$(foreach NUM,$(PUBLISH_PAGES_NUMS),\
		$(eval override FILE := $(YEAR)$(PUBLISH_PAGES_DATE)$(PUBLISH_PAGES_JOIN)$(NUM)$(COMPOSER_FILEEXT_DEFAULT)) \
		$(call $(HEADERS)-file,$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR),$(FILE)); \
		$(call DO_HEREDOC,PUBLISH_PAGE_PAGEONE,1,$(YEAR) $(NUM)) \
			$(if $(COMPOSER_DOCOLOR),| $(SED) \
				-e "s|$(SED_ESCAPE_CONTROL)||g" \
				-e "s|$(SED_ESCAPE_COLOR)||g" \
			) \
										>$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)/$(FILE); \
		$(call HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS_HACK,$(FILE))	$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS); \
		$(call NEWLINE) \
	))
	@$(call HEREDOC_COMPOSER_MK_PUBLISH_CONFIGS_HACK_DONE)			$(PUBLISH_ROOT)/$(word 3,$(PUBLISH_DIRS))/$(COMPOSER_SETTINGS)
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(ECHO) "$(_S)"
	@$(RM)									$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)$(COMPOSER_FILEEXT_DEFAULT) \
										$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
else
	@$(ECHO) "$(_E)"
	@$(LN)									$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)-header$(COMPOSER_FILEEXT_SPECIAL) \
										$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)$(COMPOSER_FILEEXT_DEFAULT) \
										$($(DEBUGIT)-output)
	@$(TOUCH) --no-dereference --date="$(call DATEMARK,$(DATENOW))"		$(PUBLISH_ROOT)/$(PUBLISH_PAGEDIR)$(COMPOSER_FILEEXT_DEFAULT)
	@$(ECHO) "$(_D)"
endif

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)$(_)$(PUBLISH_SHOWDIR)
########################################

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) += $(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_SHOWDIR))

.PHONY: $(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_SHOWDIR))
$(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_SHOWDIR)):
	@$(call $(HEADERS)-file,$(PUBLISH_ROOT),$(EXPAND)/$(PUBLISH_SHOWDIR))
#> update: FILE.*CSS_THEMES
#> update: Theme:.*Overlay:
#> update: $(1).$(2)+$(3).$(4)
	@$(foreach FILE,$(call CSS_THEMES),\
		$(eval override FTYPE := $(word 1,$(subst ;, ,$(FILE)))) \
		$(eval override THEME := $(word 2,$(subst ;, ,$(FILE)))) \
		$(eval override SFILE := $(word 3,$(subst ;, ,$(FILE)))) \
		$(eval override OVRLY := $(word 4,$(subst ;, ,$(FILE)))) \
		$(eval override TITLE := $(word 5,$(subst ;, ,$(FILE)))) \
		$(eval override DEFLT := $(word 6,$(subst ;, ,$(FILE)))) \
		$(eval override FEXTN := $(if $(filter $(FTYPE),$(TYPE_PRES)),$(EXTN_PRES),$(EXTN_HTML))) \
		$(if $(filter-out $(TOKEN),$(OVRLY)),\
			$(call $(HEADERS)-file,$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR),$(FTYPE).$(THEME)$(_D) $(_C)($(OVRLY))); \
			$(ECHO) "$(_E)"; \
			$(call DO_HEREDOC,HEREDOC_COMPOSER_YML_PUBLISH_SHOWDIR,,$(OVRLY))	>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(COMPOSER_YML)-$(OVRLY); \
			$(filter-out --relative,$(LN))						$(COMPOSER_YML)-$(OVRLY) \
												$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(FTYPE).$(THEME)+$(OVRLY).$(FEXTN).yml \
												$($(DEBUGIT)-output); \
			$(ECHO) "$(_D)"; \
			$(call NEWLINE) \
		) \
	)
	@$(call DO_HEREDOC,PUBLISH_PAGE_SHOWDIR)						>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_DEFAULT)
	@$(call DO_HEREDOC,PUBLISH_PAGE_SHOWDIR_INCLUDE)					>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL)
#> update: HELPOUT.*-links
#>	@$(ECHO) "\n"										>>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL)
	@$(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-links,1)					>>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL)
	@$(ECHO) "\n"										>>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL)
	@$(call DO_HEREDOC,$(HELPOUT)-$(DOITALL)-links_ext,1)					>>$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL)
	@$(SED) -i -e "s|[[:space:]]*$$||g" -e "s|\\t| |g"					$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX)$(COMPOSER_FILEEXT_SPECIAL)
	@$(ECHO) "$(_E)"
	@if [ ! -e "$(call COMPOSER_CONV,$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_ART))" ]; then \
		$(MKDIR)									$(abspath $(dir $(call COMPOSER_CONV,$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_ART)))) \
												$($(DEBUGIT)-output); \
		$(LN)										$(COMPOSER_ART) \
												$(call COMPOSER_CONV,$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/,$(COMPOSER_ART)) \
												$($(DEBUGIT)-output); \
	fi
	@$(filter-out --relative,$(LN))								$(call COMPOSER_CONV,,$(COMPOSER_ART))/$(OUT_README).$(TYPE_PRES)$(COMPOSER_FILEEXT_DEFAULT) \
												$(PUBLISH_ROOT)/$(PUBLISH_SHOWDIR)/$(PUBLISH_INDEX).$(TYPE_PRES)$(COMPOSER_FILEEXT_DEFAULT) \
												$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)$(_)$(PUBLISH_LIBRARY)
########################################

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) += $(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_LIBRARY))

.PHONY: $(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_LIBRARY))
$(PUBLISH)-$(EXAMPLE)$(_)$(notdir $(PUBLISH_LIBRARY)):
	@$(call $(HEADERS)-file,$(PUBLISH_ROOT),$(EXPAND)/$(notdir $(PUBLISH_LIBRARY)))
	@$(call DO_HEREDOC,PUBLISH_PAGE_LIBRARY)	>$(PUBLISH_ROOT)/$(PUBLISH_LIBRARY)$(COMPOSER_FILEEXT_SPECIAL)
	@$(call DO_HEREDOC,PUBLISH_PAGE_LIBRARY_ALT)	>$(PUBLISH_ROOT)/$(PUBLISH_LIBRARY_ALT)$(COMPOSER_FILEEXT_SPECIAL)
	@$(call DO_HEREDOC,PUBLISH_PAGE_INCLUDE)	>$(PUBLISH_ROOT)/$(PUBLISH_INCLUDE)$(COMPOSER_FILEEXT_DEFAULT)
	@$(call DO_HEREDOC,PUBLISH_PAGE_INCLUDE_ALT)	>$(PUBLISH_ROOT)/$(PUBLISH_INCLUDE_ALT)$(COMPOSER_FILEEXT_DEFAULT)
	@$(call DO_HEREDOC,PUBLISH_PAGE_SITEMAP)	>$(PUBLISH_ROOT)/$(PUBLISH_SITEMAP)$(COMPOSER_FILEEXT_DEFAULT)
	@$(call DO_HEREDOC,PUBLISH_PAGE_SITEMAP_ALT)	>$(PUBLISH_ROOT)/$(PUBLISH_SITEMAP_ALT)$(COMPOSER_FILEEXT_DEFAULT)

########################################
#### {{{4 $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_BASENAME)
########################################

override $(PUBLISH)-$(EXAMPLE)-$(TARGETS) += $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_BASENAME)

.PHONY: $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_BASENAME)
$(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_BASENAME): $(filter-out $(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_BASENAME),$($(PUBLISH)-$(EXAMPLE)-$(TARGETS)))
$(PUBLISH)-$(EXAMPLE)$(_)$(COMPOSER_BASENAME):
ifneq ($(COMPOSER_RELEASE),)
ifneq ($(COMPOSER_DEBUGIT),)
#>	@$(call $(HEADERS)-file,$(abspath $(dir $(CUSTOM_PUBLISH_SH))),$(notdir $(CUSTOM_PUBLISH_SH)),$(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)))
	@$(call $(HEADERS)-file,$(abspath $(dir $(CUSTOM_PUBLISH_SH))),$(notdir $(CUSTOM_PUBLISH_SH)),$(DEBUGIT))
#> update: HEREDOC_CUSTOM_PUBLISH
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_SH)			| $(SED) -e "s|[[:space:]]+$$||g" -e "/$(TOKEN)$$/d" >$(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_PUBLISH_SH))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS)			>$(call COMPOSER_CONV,$(CURDIR)/,$(CUSTOM_PUBLISH_CSS))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_OVERLAY,,light)	>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,light))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_OVERLAY,,dark)	>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,dark))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_THEME)		>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,custom))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_THEME)		| $(SED) "s|^(.*--$(COMPOSER_TINYNAME)-[^:]+[:][[:space:]]+).*(var[(]--solarized.+)$$|\1\2|g" \
									>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,custom-solar))
	@$(call DO_HEREDOC,HEREDOC_CUSTOM_PUBLISH_CSS_TESTING)		>$(call COMPOSER_CONV,$(CURDIR)/,$(call CUSTOM_PUBLISH_CSS_OVERLAY,$(call /,$(TESTING))))
#> update: HEREDOC_CUSTOM_PUBLISH
endif
endif
	@$(FIND) $(PUBLISH_ROOT) \
		\( -path "**/$(notdir $(COMPOSER_TMP))" -prune \) \
		-o \( -path "*$(COMPOSER_FILEEXT_DEFAULT)" -print \) \
		| while read -r FILE; do \
			$(TOUCH) --date="$(call DATEMARK,$(DATENOW))" $${FILE}; \
		done
ifneq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(CONFIGS))
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(ECHO) "$(_S)"
	@$(RM)						$(abspath $(dir $(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)))/$(call /,$(TESTING))$(COMPOSER_FILEEXT_DEFAULT) \
							$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
	@$(call DO_HEREDOC,PUBLISH_PAGE_EXAMPLE,,1)	>$(abspath $(dir $(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)))/$(DONOTDO)$(COMPOSER_FILEEXT_DEFAULT)
	@$(TOUCH) --date="$(call DATEMARK,$(DATENOW))"	$(abspath $(dir $(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)))/$(DONOTDO)$(COMPOSER_FILEEXT_DEFAULT)
endif
ifneq ($(COMPOSER_DEBUGIT),)
	@$(foreach FILE,$(PUBLISH_DIRS_CONFIGS),\
		{ \
			$(call TITLE_LN ,$(DEPTH_MAX),$(FILE)); \
			$(ECHO) "$(_M)"; $(CAT) $(PUBLISH_ROOT)/$(FILE)/$(COMPOSER_SETTINGS)		|| $(TRUE); \
			$(ECHO) "$(_C)"; $(CAT) $(PUBLISH_ROOT)/$(FILE)/$(COMPOSER_YML)			|| $(TRUE); \
			$(ECHO) "$(_E)"; $(CAT) $(PUBLISH_ROOT)/$(FILE)/$(PUBLISH_LIBRARY).yml		|| $(TRUE); \
			$(ECHO) "$(_E)"; $(CAT) $(PUBLISH_ROOT)/$(FILE)/$(PUBLISH_LIBRARY_ALT).yml	|| $(TRUE); \
			$(ECHO) "$(_D)"; \
		}; \
		$(call NEWLINE) \
	)
	@$(foreach FILE,$(PUBLISH_DIRS_DEBUGIT),\
		time $(call ENV_MAKE,$(MAKEJOBS),$(COMPOSER_DEBUGIT),$(COMPOSER_DOCOLOR)) \
			--directory $(abspath $(dir $(PUBLISH_ROOT)/$(FILE))) \
			$(if $(filter %/$(PUBLISH),$(FILE)),\
				$(PUBLISH) ,\
				$(notdir $(FILE)) \
			); \
		$(call NEWLINE) \
	)
else
	@$(foreach FILE,\
		$(PUBLISH)-$(DOITALL) \
		$(PUBLISH)-$(DOFORCE) \
		$(if $(filter $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)),,$(PUBLISH)-$(DOFORCE)) \
		$(EXPORTS)-$(DOITALL) \
		,\
		time $(call ENV_MAKE,$(MAKEJOBS),,$(COMPOSER_DOCOLOR),COMPOSER_RELEASE_EXAMPLE) \
			--directory $(PUBLISH_ROOT) \
			$(FILE); \
		$(call NEWLINE) \
	)
endif
ifeq ($(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING))
	@$(call DO_HEREDOC,PUBLISH_PAGE_EXAMPLE,,1)	>$(abspath $(dir $(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)))/$(call /,$(TESTING))$(COMPOSER_FILEEXT_DEFAULT)
	@$(TOUCH) --date="$(call DATEMARK,$(DATENOW))"	$(abspath $(dir $(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)))/$(call /,$(TESTING))$(COMPOSER_FILEEXT_DEFAULT)
	@$(ECHO) "$(_S)"
	@$(RM)						$(abspath $(dir $(PUBLISH_ROOT)/$(PUBLISH_EXAMPLE)))/$(DONOTDO).* \
							$($(DEBUGIT)-output)
	@$(ECHO) "$(_D)"
endif
ifneq ($(COMPOSER_RELEASE),)
	@$(call ENV_MAKE,$(MAKEJOBS),,,COMPOSER_RELEASE_EXAMPLE $(if $(filter $(COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE)),$(TESTING)),COMPOSER_DOITALL_$(PUBLISH)-$(EXAMPLE))) \
		$(PUBLISH)-$(EXAMPLE)-$(PRINTER) \
		| $(SED) -n "/$(PUBLISH)-$(EXAMPLE)-$(PRINTER)/p"
	@$(TABLE_M2) "$(_H)$(MARKER) Source (core)"	"$(_C)$$($(call ENV_MAKE,$(TESTING_MAKEJOBS)) --directory $(PUBLISH_ROOT) COMPOSER_DOITALL_$(CONFIGS)="$(DOITALL)" $(CONFIGS)$(.)COMPOSER_EXPORTS_FILEEXT | $(SED) "/^.+$(TOKEN)$$/d"	| $(WC))"
	@$(TABLE_M2) "$(_H)$(MARKER) Source (library)"	"$(_C)$$($(call ENV_MAKE,$(TESTING_MAKEJOBS)) --directory $(PUBLISH_ROOT) COMPOSER_DOITALL_$(CONFIGS)="$(DOITALL)" $(CONFIGS)$(.)COMPOSER_EXPORTS_FILEEXT				| $(WC))"
	@$(TABLE_M2) "$(_H)$(MARKER) Export (core)"	"$(_C)$$($(call ENV_MAKE,$(TESTING_MAKEJOBS)) --directory $(PUBLISH_ROOT) COMPOSER_DOITALL_$(CONFIGS)="$(DOITALL)" $(CONFIGS)$(.)COMPOSER_EXPORTS_LISTING | $(SED) "/^.+$(TOKEN)$$/d"	| $(WC))"
	@$(TABLE_M2) "$(_H)$(MARKER) Export (library)"	"$(_C)$$($(call ENV_MAKE,$(TESTING_MAKEJOBS)) --directory $(PUBLISH_ROOT) COMPOSER_DOITALL_$(CONFIGS)="$(DOITALL)" $(CONFIGS)$(.)COMPOSER_EXPORTS_LISTING				| $(WC))"
endif
endif
	@$(ECHO) ""

########################################
## {{{2 $(INSTALL)
########################################

#> $(INSTALL)-$(TARGETS) > $(INSTALL)-$(INSTALL)

########################################
### {{{3 $(INSTALL)
########################################

#> magic token!
override $(INSTALL)-$(LISTING) := \
	$(if $(or \
		$(filter $(MAKELEVEL),0) ,\
		$(filter $(CURDIR),$(COMPOSER_ROOT)) ,\
	),\
		$(INSTALL)-$(INSTALL) \
	) \
	$(if $(COMPOSER_DOITALL_$(INSTALL)),\
		$(INSTALL)-$(SUBDIRS) \
	) \

override $(INSTALL)-$(LISTING)-done := \
	$(INSTALL)-$(CLEANER) \

########################################
### {{{3 $(INSTALL)-$(INSTALL)
########################################

#> update: $(HEADERS)-note.*$(_H)

.PHONY: $(INSTALL)-$(INSTALL)
$(INSTALL)-$(INSTALL):
ifneq ($(COMPOSER_RELEASE),)
	@$(call $(HEADERS)-note,$(CURDIR),$(_H)$(COMPOSER_BASENAME),$(INSTALL))
else
ifeq ($(CURDIR),$(COMPOSER_ROOT))
	@$(call $(HEADERS)-note,$(CURDIR),$(_H)$(MAKEFILE),$(INSTALL))
endif
	@$(call $(INSTALL)-$(MAKEFILE),$(CURDIR)/$(MAKEFILE),-$(INSTALL),$(if $(filter $(CURDIR),$(COMPOSER_ROOT)),$(COMPOSER)),$(filter $(DOFORCE),$(COMPOSER_DOITALL_$(INSTALL))))
endif

########################################
### {{{3 $(INSTALL)-$(TARGETS)
########################################

override $(INSTALL)-$(TARGETS) :=

########################################
### {{{3 $(INSTALL)-$(SUBDIRS)
########################################

#> update: $(TARGETS) := $(sort
override $(INSTALL)-$(SUBDIRS) := $(sort \
	$(addprefix $(INSTALL)-,\
		$(COMPOSER_SUBDIRS_LISTING) \
	) \
)

.PHONY: $(INSTALL)-$(SUBDIRS)
$(INSTALL)-$(SUBDIRS): $($(INSTALL)-$(SUBDIRS))
$(INSTALL)-$(SUBDIRS):
	@$(ECHO) ""

#> magic token!
.PHONY: $($(INSTALL)-$(SUBDIRS))
$($(INSTALL)-$(SUBDIRS)): | $(INSTALL)-$(HEADERS)
$($(INSTALL)-$(SUBDIRS)):
	@$(eval override $(@) := $(patsubst $(INSTALL)-%,%,$(@)))
	@$(call $(INSTALL)-$(MAKEFILE),$(CURDIR)/$($(@))/$(MAKEFILE),-$(INSTALL),,$(filter $(DOFORCE),$(COMPOSER_DOITALL_$(INSTALL))))

########################################
### {{{3 $(INSTALL)-$(CLEANER)
########################################

.PHONY: $(INSTALL)-$(CLEANER)
$(INSTALL)-$(CLEANER):
	@$(call $(CLEANER)-$(CLEANER))

########################################
### {{{3 $(INSTALL)-%
########################################

override $(INSTALL)-$(MAKEFILE) = \
	if	[ -f "$(1)" ] && \
		[ -z "$(4)" ]; \
	then \
		$(call $(HEADERS)-skip,$(abspath $(dir $(1))),$(notdir $(1))); \
	else \
		$(call $(HEADERS)-file,$(abspath $(dir $(1))),$(notdir $(1))); \
		$(call $(EXAMPLE),$(2)) \
			| $(SED) "s|$(SED_ESCAPE_COLOR)||g" \
			>$(1); \
		if [ -n "$(3)" ]; then \
			$(SED) -i \
				"s|^($(call COMPOSER_REGEX_OVERRIDE,COMPOSER_TEACHER)).*$$|\1 \$$(abspath \$$(COMPOSER_MY_PATH)/`$(REALPATH) $(abspath $(dir $(1))) $(3)`)|g" \
				$(1); \
		fi; \
	fi

########################################
## {{{2 $(CLEANER)
########################################

########################################
### {{{3 $(CLEANER)
########################################

override $(CLEANER)-$(LISTING) := \
	$(CLEANER)-$(CLEANER) \

override $(CLEANER)-$(LISTING)-done := \

########################################
### {{{3 $(CLEANER)-$(TARGETS)
########################################

#> update: OUTPUT_FILENAME

#> update: $(TARGETS) := $(sort
override $(CLEANER)-$(TARGETS) := $(sort \
	$(addprefix $(CLEANER)-,\
		$(wildcard $(COMPOSER_FILENAME).*) \
		$($(COMPOSER_PANDOC)-$(LISTING)) \
		$($(COMPOSER_PANDOC)-$(TARGETS)) \
	) \
)

.PHONY: $($(CLEANER)-$(TARGETS))
$($(CLEANER)-$(TARGETS)):
	@$(eval override $(@) := $(patsubst $(CLEANER)-%,%,$(@)))
	@if [ -f "$(CURDIR)/$($(@))" ]; then \
		$(call $(HEADERS)-rm,$(CURDIR),$($(@))); \
		$(ECHO) "$(_S)"; \
		$(RM) $(CURDIR)/$($(@)) $($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
	fi

########################################
### {{{3 $(CLEANER)-$(CLEANER)
########################################

#> $(PUBLISH) > $(CLEANER)

.PHONY: $(CLEANER)-$(CLEANER)
$(CLEANER)-$(CLEANER):
	@$(call $(CLEANER)-$(CLEANER),1)
	@$(call $(PUBLISH)-$(CLEANER)-$(CLEANER))

override $(CLEANER)-$(CLEANER) = \
	COMPOSER_KEEPING="$(if $(1),,$(COMPOSER_KEEPING))"; \
	if	[ "$${COMPOSER_KEEPING}" != "$(SPECIAL_VAL)" ] && \
		[ -n "$(COMPOSER_LOGFILE)" ] && \
		[ -f "$(CURDIR)/$(COMPOSER_LOGFILE)" ]; \
	then \
		if [ -z "$${COMPOSER_KEEPING}" ]; then \
			$(call $(HEADERS)-note,$(CURDIR),$(COMPOSER_LOGFILE),$(CLEANER)); \
			$(ECHO) "$(_S)"; \
			$(RM) $(CURDIR)/$(COMPOSER_LOGFILE) $($(DEBUGIT)-output); \
		elif [ "$$($(CAT) $(CURDIR)/$(COMPOSER_LOGFILE) | $(WC))" -gt "$${COMPOSER_KEEPING}" ]; then \
			$(call $(HEADERS)-note,$(CURDIR),$(COMPOSER_LOGFILE),$(CLEANER)); \
			$(ECHO) "$(_S)"; \
			$(TAIL) -n$${COMPOSER_KEEPING} $(CURDIR)/$(COMPOSER_LOGFILE) >$(CURDIR)/$(COMPOSER_LOGFILE).$(@); \
			$(MV) $(CURDIR)/$(COMPOSER_LOGFILE).$(@) $(CURDIR)/$(COMPOSER_LOGFILE) $($(DEBUGIT)-output); \
		fi; \
		$(ECHO) "$(_D)"; \
	fi; \
	if	[ "$${COMPOSER_KEEPING}" != "$(SPECIAL_VAL)" ] && \
		[ -d "$(COMPOSER_TMP)" ]; \
	then \
		if [ -z "$${COMPOSER_KEEPING}" ]; then \
			$(call $(HEADERS)-note,$(CURDIR),$(notdir $(COMPOSER_TMP)),$(CLEANER)); \
			$(ECHO) "$(_S)"; \
			$(RM) --recursive $(COMPOSER_TMP) $($(DEBUGIT)-output); \
		elif [ "$$($(call FIND_TIME,$(COMPOSER_TMP)) | $(WC))" -gt "$${COMPOSER_KEEPING}" ]; then \
			$(call $(HEADERS)-note,$(CURDIR),$(notdir $(COMPOSER_TMP)),$(CLEANER)); \
			$(ECHO) "$(_S)"; \
			$(call FIND_TIME,$(COMPOSER_TMP)) \
				| $(TAIL) -n+$$($(EXPR) $${COMPOSER_KEEPING} + 1) \
				| while read -r FILE; do \
					$(RM) --recursive $${FILE} $($(DEBUGIT)-output); \
				done; \
		fi; \
		$(ECHO) "$(_D)"; \
	fi

########################################
## {{{2 $(DOITALL)
########################################

#> update: $(PUBLISH)-$(*) + $(DOITALL)-$(*)

########################################
### {{{3 $(DOITALL)
########################################

override $(DOITALL)-$(LISTING) := \

override $(DOITALL)-$(LISTING)-done := \
	$(DOITALL)-$(CLEANER) \

ifeq ($(PUBLISH_MAKECMDGOAL),)
override $(DOITALL)-$(LISTING)-done += \
	$(PUBLISH)-library-done
endif

########################################
### {{{3 $(DOITALL)-$(TARGETS)
########################################

#> update: $(PUBLISH).*$(MAKECMDGOALS)
#> update: $(TARGETS) := $(sort

override $(DOITALL)-$(TARGETS) :=
ifeq ($(PUBLISH_MAKECMDGOAL),)
override $(DOITALL)-$(TARGETS) := $(sort \
	$($(COMPOSER_PANDOC)-$(LISTING)) \
	$($(COMPOSER_PANDOC)-$(TARGETS)) \
)
endif

########################################
### {{{3 $(DOITALL)-$(CLEANER)
########################################

.PHONY: $(DOITALL)-$(CLEANER)
$(DOITALL)-$(CLEANER):
	@$(call $(CLEANER)-$(CLEANER))

########################################
## {{{2 $(SUBDIRS)
########################################

#> $(SUBDIRS)-$(EXAMPLE) > $(SUBDIRS)-$(CONFIGS)

########################################
### {{{3 $(SUBDIRS)
########################################

.PHONY: $(SUBDIRS)
$(SUBDIRS): $(.)set_title-$(SUBDIRS)
$(SUBDIRS): $(NOTHING)-$(SUBDIRS)
$(SUBDIRS):
	@$(ECHO) ""

########################################
### {{{3 $(SUBDIRS)-$(CONFIGS)
########################################

#> update: COMPOSER_RECURSIVE
#> update: $(PUBLISH).*$(MAKECMDGOALS)

$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
	$(eval override $(RECURSIVE)-$(SUBDIRS)-$(CHECKIT) := \
		$(if $(filter $(RECURSIVE),$(EXPORTS)),	$(call $(COMPOSER_PANDOC)-$(CHECKIT),EXPORTS,$($(RECURSIVE)-$(TARGETS)),$(RECURSIVE)) ,\
		$(if $(filter $(RECURSIVE),$(INSTALL)),	$($(RECURSIVE)-$(TARGETS)) ,\
							$(call $(COMPOSER_PANDOC)-$(CHECKIT),TARGETS,$($(RECURSIVE)-$(TARGETS)),$(RECURSIVE)) \
		)) \
	) \
	$(eval override $(RECURSIVE)-$(SUBDIRS)-$(CHECKIT)-dependencies := \
		$(if $(and \
			$(strip $(if $(PUBLISH_MAKECMDGOAL),\
				$(filter $(RECURSIVE),$(PUBLISH)) ,\
				$(filter $(RECURSIVE),$(DOITALL)) \
			)),\
			$(call $(COMPOSER_PANDOC)-$(TESTING),\
				$($(COMPOSER_PANDOC)-$(LISTING)) \
				$($(COMPOSER_PANDOC)-$(TARGETS)) \
			) \
		),\
			$(if $(COMPOSER_LIBRARY_AUTO_UPDATE),\
			$(call $(COMPOSER_PANDOC)-dependencies,$(COMPOSER_LIBRARY))) \
			$(call $(COMPOSER_PANDOC)-dependencies,$(TYPE_HTML),,,1) \
		) \
	) \
	$(eval override $(RECURSIVE)-$(SUBDIRS)-$(TARGETS)		:=) \
	$(eval override $(RECURSIVE)-$(SUBDIRS)-$(TARGETS)-$(HEADERS)	:=) \
	$(if $(or \
		$(strip $(if $(filter $(RECURSIVE),$(PUBLISH)),\
			$(PUBLISH_MAKECMDGOAL) ,\
			$(filter $(RECURSIVE)%,$(MAKECMDGOALS)) \
		)),\
		$(call $(COMPOSER_PANDOC)-$(TESTING),$(RECURSIVE),$(SPECIAL_VAL)) \
	),\
		$(eval override $(RECURSIVE)-$(SUBDIRS)-$(TARGETS)		:= $(shell $(call $(TARGETS)-$(TARGETS),,$(RECURSIVE)))) \
		$(eval override $(RECURSIVE)-$(SUBDIRS)-$(TARGETS)-$(HEADERS)	:= $(addsuffix -$(HEADERS),$($(RECURSIVE)-$(SUBDIRS)-$(TARGETS)))) \
	) \
	$(if $(COMPOSER_DOITALL_$(RECURSIVE)),\
		$(eval override $(RECURSIVE)-$(SUBDIRS)-$(SUBDIRS) := $(call $(COMPOSER_PANDOC)-$(CHECKIT),SUBDIRS,$(addprefix $(RECURSIVE)-$(SUBDIRS)-,$(COMPOSER_SUBDIRS)),$(RECURSIVE))) \
	) \
)

########################################
### {{{3 $(SUBDIRS)-$(EXAMPLE)
########################################

#> update: $(PUBLISH).*$(MAKECMDGOALS)

#> $(1)-$(HEADERS)
#> $($(1)-$(LISTING))
#> $($(1)-$(SUBDIRS)-$(CHECKIT)) = $($(1)-$(TARGETS))
#> $($(1)-$(SUBDIRS)-$(CHECKIT)-dependencies)
#> $($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS))
#> $($(1)-$(SUBDIRS)-$(TARGETS))
#> $($(1)-$(SUBDIRS)-$(SUBDIRS))
#> $($(1)-$(LISTING)-done)

override define $(SUBDIRS)-$(EXAMPLE) =
.PHONY: $(1)
$(1): $(.)set_title-$(1)
$(1): $(1)-$(HEADERS)
$(1): $($(1)-$(LISTING))
$(1): $($(1)-$(SUBDIRS)-$(CHECKIT))
$(1): $($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS))
$(1): $($(1)-$(SUBDIRS)-$(TARGETS))
$(1): $($(1)-$(SUBDIRS)-$(SUBDIRS))
$(1): $($(1)-$(LISTING)-done)
$(1):
	@$$(ECHO) ""

.PHONY: $(1)-$(HEADERS)
$(1)-$(HEADERS):
#>	@$$(call $$(HEADERS),$(1))
	@$$(call $$(HEADERS)-$$(SUBDIRS),$(1))

$($(1)-$(LISTING)) \
: | \
	$(1)-$(HEADERS) \

$($(1)-$(SUBDIRS)-$(CHECKIT)) \
$($(1)-$(SUBDIRS)-$(CHECKIT)-dependencies) \
$($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS)) \
$($(1)-$(SUBDIRS)-$(TARGETS)) \
$($(1)-$(SUBDIRS)-$(SUBDIRS)) \
$($(1)-$(LISTING)-done) \
: | \
	$(1)-$(HEADERS) \
	$($(1)-$(LISTING)) \

$($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS)) \
$($(1)-$(SUBDIRS)-$(TARGETS)) \
: | \
	$($(1)-$(SUBDIRS)-$(CHECKIT)) \

$($(1)-$(LISTING)-done) \
: | \
	$($(1)-$(SUBDIRS)-$(CHECKIT)) \
	$($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS)) \
	$($(1)-$(SUBDIRS)-$(TARGETS)) \
	$($(1)-$(SUBDIRS)-$(SUBDIRS)) \

ifneq ($(COMPOSER_DEPENDS),)
$($(1)-$(SUBDIRS)-$(CHECKIT)) \
$($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS)) \
$($(1)-$(SUBDIRS)-$(TARGETS)) \
: | \
	$($(1)-$(SUBDIRS)-$(SUBDIRS))
else
$($(1)-$(SUBDIRS)-$(SUBDIRS)) \
: | \
	$($(1)-$(SUBDIRS)-$(CHECKIT)) \
	$($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS)) \
	$($(1)-$(SUBDIRS)-$(TARGETS))
endif

$(foreach FILE,$($(1)-$(SUBDIRS)-$(TARGETS)),\
	$(eval $(FILE): $(FILE)-$(HEADERS)) \
)
.PHONY: $($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS))
$($(1)-$(SUBDIRS)-$(TARGETS)-$(HEADERS)):
	@$$(eval override $$(@) := $$(patsubst %-$(HEADERS),%,$$(@)))
	@$$(call $$(HEADERS)-note,$$(CURDIR),$$($$(@)),$(1),*-$(1))

#> update: NOTHING.*MAKEFILE
.PHONY: $(filter-out $(NOTHING)-%,$($(1)-$(SUBDIRS)-$(SUBDIRS)))
$(filter-out $(NOTHING)-%,$($(1)-$(SUBDIRS)-$(SUBDIRS))):
	@$$(eval override $$(@) := $$(CURDIR)/$$(patsubst $(1)-$$(SUBDIRS)-%,%,$$(@)))
	@$$(if $$(wildcard $$($$(@))/$$(MAKEFILE)),\
		$$(MAKE) --directory $$($$(@)) $(1) ,\
		$$(call $$(NOTHING)-$$(NOTHING),$$($$(@)),$$(MAKEFILE),$(1)) \
	)
endef

$(foreach RECURSIVE,$(COMPOSER_RECURSIVE),\
$(eval $(call $(SUBDIRS)-$(EXAMPLE),$(RECURSIVE))) \
)

########################################
## {{{2 $(EXTRACT)
########################################

#> update: EXTRACT.*MAKECMDGOALS

.PHONY: $(EXTRACT)
$(EXTRACT): $(COMPOSER_PANDOC)
$(EXTRACT):
	@$(ECHO) ""

########################################
## {{{2 $(PRINTER)
########################################

########################################
### {{{3 $(PRINTER)
########################################

.PHONY: $(PRINTER)
ifneq ($(filter $(PRINTER)%,$(MAKECMDGOALS)),)
.NOTPARALLEL:
endif
$(PRINTER): $(.)set_title-$(PRINTER)
$(PRINTER): $(HEADERS)-$(PRINTER)
$(PRINTER): $(PRINTER)-$(PRINTER)
$(PRINTER):
	@$(ECHO) ""

########################################
### {{{3 $(PRINTER)-$(PRINTER)
########################################

.PHONY: $(PRINTER)-$(PRINTER)
$(PRINTER)-$(PRINTER): $(if $(COMPOSER_LOGFILE),\
	$(COMPOSER_LOGFILE) ,\
	$(NOTHING)-COMPOSER_LOGFILE \
)
$(PRINTER)-$(PRINTER):
	@$(ECHO) ""

########################################
### {{{3 $(PRINTER)-$(COMPOSER_LOGFILE)
########################################

ifneq ($(COMPOSER_LOGFILE),)
$(COMPOSER_LOGFILE): $(if $(wildcard $(COMPOSER_LOGFILE)),,\
	$(NOTHING)-$(COMPOSER_LOGFILE) \
)
#>	$(COMPOSER_CONTENTS_FILEEXT)
$(COMPOSER_LOGFILE): $(if $(COMPOSER_FILEEXT),\
	$(COMPOSER_EXPORTS_FILEEXT) ,\
	$(NOTHING)-COMPOSER_FILEEXT \
)
$(COMPOSER_LOGFILE):
	@$(foreach FILE,\
		$(wildcard $(COMPOSER_LOGFILE)) \
		$(wildcard $(?)) \
		,\
		$(LS) $(FILE) $(COLUMN_LS); \
		$(call NEWLINE) \
	)
endif

################################################################################
# {{{1 Pandoc Targets
################################################################################

########################################
## {{{2 $(COMPOSER_PANDOC)
########################################

.PHONY: $(COMPOSER_PANDOC)
$(COMPOSER_PANDOC): $(.)set_title-$(COMPOSER_PANDOC)
ifneq ($($(COMPOSER_PANDOC)-$(LISTING)),)
$(COMPOSER_PANDOC): $(call COMPOSER_VARIABLES,$($(COMPOSER_PANDOC)-$(LISTING)),,$(COMPOSER_PANDOC))
$(COMPOSER_PANDOC): $($(COMPOSER_PANDOC)-$(LISTING))
endif
$(COMPOSER_PANDOC):
	@$(call $(HEADERS)-$(COMPOSER_PANDOC)-$(NOTHING))

########################################
## {{{2 $(COMPOSER_PANDOC)-$(COMPOSER_TARGETS)
########################################

ifneq ($(or \
	$($(COMPOSER_PANDOC)-$(LISTING)) ,\
	$($(COMPOSER_PANDOC)-$(TARGETS)) ,\
),)
$(foreach TARGET,\
	$($(COMPOSER_PANDOC)-$(LISTING)) \
	$($(COMPOSER_PANDOC)-$(TARGETS)) \
,\
	$(if $(call $(COMPOSER_PANDOC)-$(TESTING),$(TARGET)),\
		$(call COMPOSER_VARIABLES,$(TARGET),,$(TARGET)) \
	) \
)
$($(COMPOSER_PANDOC)-$(LISTING)) \
$($(COMPOSER_PANDOC)-$(TARGETS)) \
:
	@$(call $(HEADERS)-$(COMPOSER_PANDOC)-$(NOTHING))
#> update: WILDCARD_YML
	@$(if $(or \
		$(and \
			$(if $($(>)$(@)),,1) ,\
			$(call PANDOC_FILES_OVERRIDE,,$(@),yml) \
		) ,\
		$(filter-out $(TOKEN)$($(>)c_site),$(TOKEN)$(c_site)) ,\
	),\
		$(MAKE) $(call COMPOSER_OPTIONS_EXPORT) $(>)$(@)="$(@)" $(@); \
		$(call NEWLINE) \
	,\
		$(call $(COMPOSER_PANDOC)-$(HEADERS)) \
		$(call $(COMPOSER_PANDOC)-$(PUBLISH)) \
		$(call $(COMPOSER_PANDOC)-$(TYPE_LPDF)) \
		$(call $(COMPOSER_PANDOC)-$(TYPE_PRES)) \
		$(call $(COMPOSER_PANDOC)-$(PANDOC_BIN_NAME)) \
		$(call $(COMPOSER_PANDOC)-$(COMPOSER_LOGFILE)) \
	)
	@$(if $(call $(COMPOSER_PANDOC)-$(TESTING),$(@),1),\
		$(call $(COMPOSER_PANDOC)-$(CLEANER)) \
	)
endif

########################################
## {{{2 $(COMPOSER_PANDOC)-$(HEADERS)
########################################

override $(COMPOSER_PANDOC)-$(HEADERS) = \
	$(call $(HEADERS)-$(COMPOSER_PANDOC),$(@),$(COMPOSER_DEBUGIT)); \
	$(if $(PANDOC_OPTIONS_ERROR),\
		$(PRINT) "$(_F)$(MARKER) ERROR [$(@)]: $(call PANDOC_OPTIONS_ERROR)" >&2; \
		exit 1; \
	) \
	$(call NEWLINE)

########################################
## {{{2 $(COMPOSER_PANDOC)-$(PUBLISH)
########################################

override $(COMPOSER_PANDOC)-$(PUBLISH) = \
	$(if $(and \
		$(c_site) ,\
		$(filter $(c_type),$(TYPE_HTML)) \
	),\
		$(call $(HEADERS)-note,$(CURDIR),$(call c_list_var)$(_D) $(MARKER) $(_E)$(call COMPOSER_TMP_FILE,1)$(COMPOSER_FILEEXT_DEFAULT),$(PUBLISH)); \
			$(ECHO) "$(_S)"; \
			$(MKDIR) $(COMPOSER_TMP) $($(DEBUGIT)-output); \
			$(ECHO) "$(_D)"; \
			$(call NEWLINE) \
		$(call $(PUBLISH)-$(PUBLISH),$(c_list_file)); \
			$(call NEWLINE) \
		$(foreach FILE,$(PUBLISH_SH_HELPERS),\
			$(call $(PUBLISH)-$(PUBLISH)-helpers,$(c_list_file),$(FILE)); \
			$(call NEWLINE) \
		) \
		$(call NEWLINE) \
	)

########################################
## {{{2 $(COMPOSER_PANDOC)-$(TYPE_LPDF)
########################################

override $(COMPOSER_PANDOC)-$(TYPE_LPDF) = \
	$(if $(filter $(c_type),$(TYPE_LPDF)),\
		$(call $(HEADERS)-note,$(CURDIR),$(call c_list_var)$(_D) $(MARKER) $(_E)$(call COMPOSER_TMP_FILE,1),$(TYPE_LPDF)); \
		$(ECHO) "$(_S)"; \
		$(MKDIR) $(call COMPOSER_TMP_FILE) $($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
		$(call NEWLINE) \
	)

########################################
## {{{2 $(COMPOSER_PANDOC)-$(TYPE_PRES)
########################################

#> update: PANDOC_FILES

override $(COMPOSER_PANDOC)-$(TYPE_PRES) = \
	$(if $(and \
		$(filter $(c_type),$(TYPE_PRES)) ,\
		$(wildcard $(COMPOSER_CUSTOM)-$(c_type).css) \
	),\
		$(call $(HEADERS)-note,$(CURDIR),$(call c_list_var)$(_D) $(MARKER) $(_E)$(call COMPOSER_TMP_FILE,1).css,$(TYPE_PRES)); \
		$(ECHO) "$(_S)"; \
		$(MKDIR) $(COMPOSER_TMP) $($(DEBUGIT)-output); \
		$(CP) $(COMPOSER_CUSTOM)-$(c_type).css $(call COMPOSER_TMP_FILE).css $($(DEBUGIT)-output); \
		$(ECHO) "$(_D)"; \
		$(call HEREDOC_CUSTOM_PRES_CSS_HACK) $(call COMPOSER_TMP_FILE).css; \
		$(call NEWLINE) \
	)

########################################
## {{{2 $(COMPOSER_PANDOC)-$(PANDOC_BIN_NAME)
########################################

override $(COMPOSER_PANDOC)-$(PANDOC_BIN_NAME) = \
	$(ECHO) "$(_F)"; \
	$(PANDOC) $(call PANDOC_OPTIONS) $(if $(c_list_file),$(c_list_file),$(call c_list_var)); \
	$(ECHO) "$(_D)"; \
	$(if $(filter $(c_type),$(TYPE_HTML)),\
		$(call HEREDOC_CUSTOM_HTML_PANDOC_HACK) $(abspath $(@)); \
	) \
	$(call NEWLINE)

########################################
## {{{2 $(COMPOSER_PANDOC)-$(COMPOSER_LOGFILE)
########################################

override $(COMPOSER_PANDOC)-$(COMPOSER_LOGFILE) = \
	$(if $(and \
		$(COMPOSER_KEEPING) ,\
		$(COMPOSER_LOGFILE) \
	),\
		$(call $(HEADERS)-$(COMPOSER_PANDOC)-$(PRINTER)) >>$(CURDIR)/$(COMPOSER_LOGFILE); \
		$(call NEWLINE) \
	)

########################################
## {{{2 $(COMPOSER_PANDOC)-$(CLEANER)
########################################

override $(COMPOSER_PANDOC)-$(CLEANER) = \
	$(call $(CLEANER)-$(CLEANER))

################################################################################
# }}}1
################################################################################
# End Of File
################################################################################
