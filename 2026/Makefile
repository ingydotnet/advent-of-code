YEAR-DIR := $(dir $(realpath $(lastword $(MAKEFILE_LIST))))
R := https://github.com/makeplus/makes
M := $(YEAR-DIR).cache/makes
$(shell [ -d '$M' ] || git clone -q $R '$M')

YAMLSCRIPT-VERSION := 0.3.7
DAYS := 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24
YEAR := $(notdir $(patsubst %/,%,$(YEAR-DIR)))

include $M/init.mk
include $M/yamlscript.mk
ifneq (,$(filter test,$(MAKECMDGOALS)))
include $M/perl.mk
endif
ifneq (,$(filter readme part1-submit part2-submit $(DAYS),$(MAKECMDGOALS)))
include $M/pandoc.mk
endif
include $M/clean.mk
include $M/shell.mk

MAKES-CLEAN := ReadMe.md input.txt

.PHONY: $(DAYS)
$(DAYS): $(PANDOC)
	@bash '$(YEAR-DIR)start-day' '$(PANDOC)' '$(YEAR)' '$@'

ifeq ($(CURDIR)/,$(YEAR-DIR))
.DEFAULT_GOAL := run

day ?= 01
part ?= 1
file ?= $(day)/input.txt

run: $(YS)
	ys '$(day)/part$(part).ys' '$(file)'

test:
	@$(MAKE) --no-print-directory -C '$(day)' test
else
.DEFAULT_GOAL := part1-example

DAY := $(patsubst 0%,%,$(notdir $(CURDIR)))
example-file = $(or $(wildcard example$(1).txt),example.txt)

test: $(PERL) $(YS)
	@AOC_YS='$(YS)' \
	  AOC_EXAMPLE1='$(call example-file,1)' \
	  AOC_EXAMPLE2='$(call example-file,2)' \
	  prove -v -e '$(PERL)' '$(YEAR-DIR)example.t'

readme: $(PANDOC)
	@tmp=$$(mktemp ReadMe.md.XXXXXX) && \
	  trap 'rm -f -- "$$tmp"' EXIT && \
	  bash '$(YEAR-DIR)read-puzzle' '$(PANDOC)' '$(YEAR)' '$(DAY)' > "$$tmp" && \
	  mv -- "$$tmp" ReadMe.md && trap - EXIT

part1-example part2-example: part%-example: part%.ys $(YS)
	@$(YS) '$<' '$(call example-file,$*)'

part1-real part2-real: part%-real: part%.ys $(YS)
	@input=$$(bash '$(YEAR-DIR)get-input' '$(YEAR)' '$(DAY)') && \
	  $(YS) '$<' "$$input"

part1-submit part2-submit: export AOC_ANSWER = $(value answer)
part1-submit part2-submit: part%-submit: $(PANDOC)
	@: "$${AOC_ANSWER:?Pass answer=YOUR_ANSWER}"; \
	  bash '$(YEAR-DIR)aoc-fetch' '$(YEAR)' '$(DAY)' /answer \
	    --data-urlencode 'level=$*' --data-urlencode "answer=$$AOC_ANSWER" | \
	  '$(PANDOC)' --from=html+raw_html --to=plain --columns=80 \
	    --lua-filter='$(YEAR-DIR)answer-result.lua'
endif
