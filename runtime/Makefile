
# automatically generated from Makefile.nw

SH = sh -eu

SOURCES = \
    Makefile.nw iconx.nw

TARGETS = listings.nw \
    iconx iconx.c

.PHONY: all
all: $(TARGETS)

listings.nw: $(SOURCES)
	rm -f listings.nw
	nofake-exec.sh --error -R'generate listings.nw' $^ -- $(SH) >listings.nw
	chmod 0444 listings.nw

iconx: listings.nw \
    iconx.c iconx.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'iconx' Makefile.nw listings.nw -- $(SH)

iconx.c: listings.nw \
    ../common/assert.nw ../common/cast.nw ../common/compiler.nw ../icont/alloc.nw ../icont/arch.nw \
    ../icont/config.nw ../icont/cpuconf.nw ../icont/cstructs.nw ../icont/define.nw ../icont/error.nw \
    ../icont/esctab.nw ../icont/fdefs.nw ../icont/features.nw ../icont/filepart.nw ../icont/header.nw \
    ../icont/icont.nw ../icont/ipp.nw ../icont/kdefs.nw ../icont/keyword.nw ../icont/lcode.nw \
    ../icont/lexdef.nw ../icont/lextab.nw ../icont/lfile.nw ../icont/lglob.nw ../icont/link.nw \
    ../icont/linkh.nw ../icont/llex.nw ../icont/lmem.nw ../icont/lnklist.nw ../icont/localely-dist.nw \
    ../icont/long.nw ../icont/lsym.nw ../icont/munix.nw ../icont/opcode.nw ../icont/opdefs.nw \
    ../icont/parserr.nw ../icont/report.nw ../icont/rmacros.nw ../icont/rstructs.nw ../icont/strtbl.nw \
    ../icont/tcode.nw ../icont/tglobals.nw ../icont/tmem.nw ../icont/tparse.nw ../icont/trans.nw \
    ../icont/tree.nw ../icont/treeh.nw ../icont/tsym.nw ../icont/tsymh.nw ../icont/ttoken.nw \
    ../icont/typedefs.nw ../icont/util.nw ../icont/version.nw ../icont/yylex.nw cnv.nw \
    data.nw def.nw errmsg.nw fconv.nw fload.nw \
    fmath.nw fmisc.nw fscan.nw fstr.nw fstranl.nw \
    fstruct.nw fsys.nw grttin.nw iconx.nw imain.nw \
    imisc.nw init.nw interp.nw invoke.nw keyword.nw \
    lmisc.nw munix.nw oarith.nw oasgn.nw ocat.nw \
    ocomp.nw odefs.nw omisc.nw oref.nw oset.nw \
    ovalue.nw profile.nw ralc.nw rcoexpr.nw rcomp.nw \
    rdebug.nw rexternal.nw rlrgint.nw rmemmgt.nw rmisc.nw \
    rstruct.nw rswitch.nw rsys.nw time.nw
	@SH='$(SH)' nofake-exec.sh --error -R'run recipe' --aa-- 'iconx.c' Makefile.nw listings.nw -- $(SH)

.PHONY: touch
touch:
	-touch -c $(TARGETS)

.PHONY: clean
clean:
	-rm -f $(TARGETS)
