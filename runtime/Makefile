#  Makefile for the Icon run-time system.

include ../../Makedefs

HDRS = ../h/define.h ../h/arch.h ../h/config.h ../h/typedefs.h \
	  ../h/cstructs.h ../h/cpuconf.h ../h/grttin.h\
	  ../h/rmacros.h ../h/rexterns.h ../h/rstructs.h \
	  ../h/rproto.h ../h/mproto.h ../h/sys.h

GHDRS = ../h/graphics.h ../h/xwin.h ../h/mswin.h

COBJS = ../common/long.o ../common/time.o \
 ../common/rswitch.o ../common/xwindow.o \
 ../common/alloc.o ../common/filepart.o ../common/munix.o

XNW = cnv.nw def.nw errmsg.nw fconv.nw fload.nw fmath.nw ralc.nw \
 rlrgint.nw fmisc.nw fscan.nw fstr.nw fstranl.nw fstruct.nw fsys.nw \
 fwindow.nw imain.nw imisc.nw interp.nw invoke.nw \
 keyword.nw lmisc.nw oarith.nw oasgn.nw ocat.nw ocomp.nw \
 omisc.nw oref.nw oset.nw ovalue.nw init.nw profile.nw rcoexpr.nw rcomp.nw \
 rdebug.nw rexternal.nw rmemmgt.nw rmisc.nw rstruct.nw \
 rsys.nw rwinrsc.nw rwinsys.nw rwindow.nw rcolor.nw rimage.nw data.nw

XC = cnv.c def.c errmsg.c fconv.c fload.c fmath.c ralc.c \
 rlrgint.c fmisc.c fscan.c fstr.c fstranl.c fstruct.c fsys.c \
 fwindow.c imain.c imisc.c interp.c invoke.c \
 keyword.c lmisc.c oarith.c oasgn.c ocat.c ocomp.c \
 omisc.c oref.c oset.c ovalue.c init.c profile.c rcoexpr.c rcomp.c \
 rdebug.c rexternal.c rmemmgt.c rmisc.c rstruct.c \
 rsys.c rwinrsc.c rwinsys.c rwindow.c rcolor.c rimage.c data.c

XOBJS = cnv.o def.o errmsg.o fconv.o fload.o fmath.o ralc.o \
 rlrgint.o fmisc.o fscan.o fstr.o fstranl.o fstruct.o fsys.o \
 fwindow.o imain.o imisc.o interp.o invoke.o \
 keyword.o lmisc.o oarith.o oasgn.o ocat.o ocomp.o \
 omisc.o oref.o oset.o ovalue.o init.o profile.o rcoexpr.o rcomp.o \
 rdebug.o rexternal.o rmemmgt.o rmisc.o rstruct.o \
 rsys.o rwinrsc.o rwinsys.o rwindow.o rcolor.o rimage.o data.o

RTT = ../rtt/rtt

.SUFFIXES: # clean suffixes
.SUFFIXES: .c .o .r .nw

all: protos.h $(XC) iconx

protos.h: $(XNW)
	nofake.sh --error -Rprotos -oprotos.h $^

.r.nw:	; $(RTT) -x $*.r && mv -f 'x$*.nw' '$*.nw'
.nw.c:	; nofake.sh --error -o'$*.c' placeholder.nw '$*.nw'
.c.o:	; $(CC) -c $(CFLAGS) -o '$*.o' '$*.c'

iconx: $(COBJS) $(XOBJS)
	cd ../common && $(MAKE) common rswitch.o
	$(CC) $(RLINK) -o iconx $(XOBJS) $(COBJS) $(XL) $(RLIBS) $(TLIBS)
	rm -f ../../bin/iconx$(EXE)
	cp iconx ../../bin
	$(STRIP) $(SFLAGS) ../../bin/iconx$(EXE)

$(COBJS):
	cd ../common && $(MAKE)

$(XOBJS): $(HDRS) $(GHDRS)

data.o:  ../h/fdefs.h ../h/odefs.h ../h/kdefs.h

fmisc.o: ../h/opdefs.h 

imain.o: ../h/version.h ../h/header.h ../h/opdefs.h ../h/version.h

init.o:  ../h/header.h ../h/odefs.h ../h/version.h

keyword.o:  ../h/kdefs.h ../h/features.h ../h/version.h

rdebug.o:   ../h/opdefs.h

rwinrsc.o:  rxrsc.ri

rwinsys.o:  rxwin.ri rmswin.ri
