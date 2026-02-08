
# automatically generated from Makefile.nw

SH = sh -eu

SOURCES = \
    Makefile.nw icont.nw ixhdr.nw localely.nw newhdr.nw

TARGETS = listings.nw \
    hdr.h icont icont.c ixhdr.c ixhdr.hdr \
    localely-dist.nw newhdr newhdr.c

.PHONY: all
all: $(TARGETS)

listings.nw: $(SOURCES)
	rm -f listings.nw
	nofake-exec.sh --error -R'generate listings.nw' $^ -- $(SH) >listings.nw
	chmod 0444 listings.nw

hdr.h: listings.nw \
    ixhdr.hdr newhdr newhdr.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'hdr.h' Makefile.nw listings.nw -- $(SH)

icont: listings.nw \
    icont.c icont.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'icont' Makefile.nw listings.nw -- $(SH)

icont.c: listings.nw \
    ../common/assert.nw ../common/cast.nw ../common/compiler.nw alloc.nw arch.nw \
    config.nw cpuconf.nw cstructs.nw define.nw error.nw \
    esctab.nw fdefs.nw features.nw filepart.nw header.nw \
    icont.nw ipp.nw kdefs.nw keyword.nw lcode.nw \
    lexdef.nw lextab.nw lfile.nw lglob.nw link.nw \
    linkh.nw llex.nw lmem.nw lnklist.nw localely-dist.nw \
    localely.nw long.nw lsym.nw munix.nw opcode.nw \
    opdefs.nw parserr.nw report.nw rmacros.nw rstructs.nw \
    size_t_aux.nw strtbl.nw tcode.nw tglobals.nw tmem.nw \
    tparse.nw trans.nw tree.nw treeh.nw tsym.nw \
    tsymh.nw ttoken.nw tunix.nw typedefs.nw util.nw \
    version.nw yylex.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'icont.c' Makefile.nw listings.nw -- $(SH)

ixhdr.c: listings.nw \
    ../common/assert.nw ../common/cast.nw ../common/compiler.nw alloc.nw config.nw \
    define.nw icont.nw ixhdr.nw localely.nw munix.nw \
    size_t_aux.nw typedefs.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'ixhdr.c' Makefile.nw listings.nw -- $(SH)

ixhdr.hdr: listings.nw \
    ixhdr.c ixhdr.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'ixhdr.hdr' Makefile.nw listings.nw -- $(SH)

localely-dist.nw: listings.nw \
    localely.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'localely-dist.nw' Makefile.nw listings.nw -- $(SH)

newhdr: listings.nw \
    newhdr.c newhdr.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'newhdr' Makefile.nw listings.nw -- $(SH)

newhdr.c: listings.nw \
    ../common/assert.nw ../common/cast.nw ../common/compiler.nw config.nw icont.nw \
    newhdr.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'newhdr.c' Makefile.nw listings.nw -- $(SH)

.PHONY: touch
touch:
	-touch -c $(TARGETS)

.PHONY: clean
clean:
	-rm -f $(TARGETS)
