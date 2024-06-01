/*
<<preamble>>=
#!/bin/sh
set -eu
rtt_gdb(){
    tmux split-window -h -l '75%' gdb --quiet --args rtt "$@";
}
rtt__pure_c__stdout(){
    __RTT_PURE_C__=1
    export __RTT_PURE_C__
    set -- -D__RTT__=1 -D__RTT_PURE_C__=1 "$@"
    set -- -D__RTT_OUTPUT='"/dev/stdout"' "$@"
    rtt -x "$@"
    # rtt -x -E -P "$@"
    # rtt_gdb -x "$@"
}
<<rtt>>=
<<preamble>>
rtt__pure_c__stdout -I../include -I.. rtt-aux.r
<<*>>=
nofake-exec.sh --error -Rrtt rtt-aux.r -- sh -eu
@
 */

#ifndef __RTT__
#error "Not using rtt?"
#endif

#define __STDC__ 1
#define __STDC_VERSION__ 199901L

#ifndef _BSD_SOURCE
#define _BSD_SOURCE
#endif
#ifndef _ISOC99_SOURCE
#define _ISOC99_SOURCE
#endif
#ifndef _XOPEN_SOURCE
#define _XOPEN_SOURCE           600
#endif
#ifndef _POSIX_C_SOURCE
#define _POSIX_C_SOURCE         200112L
#endif

typedef IGNORE __builtin_va_list;
typedef IGNORE va_list;
typedef IGNORE _Bool;

#define __PT__va_arg(_1, _2) passthru(va_arg(_1, passthru(_2)))

#define __PT__fpclassify(x) passthru(fpclassify(passthru(x)))
#define __PT__isinf(x)      passthru(     isinf(passthru(x)))
#define __PT__isnan(x)      passthru(     isnan(passthru(x)))
#define __PT__isnormal(x)   passthru(  isnormal(passthru(x)))
#define __PT__isfinite(x)   passthru(  isfinite(passthru(x)))

#define __attribute__(x)

#define restrict
#define inline

#include <stddef.h>
#include <stdarg.h>
#include <inttypes.h>
#include <unistd.h>
#include <sys/stat.h>
#include <time.h>
#include <math.h>
#include <stdint.h>

#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <fcntl.h>
#include <assert.h>
#include <locale.h>
#include <ctype.h>
#include <limits.h>
#include <signal.h>
#include <setjmp.h>
#include <errno.h>
#include <pthread.h>
#include <sys/mman.h>
#include <utime.h>
#include <dlfcn.h>
#include <sys/time.h>
#include <sys/resource.h>
#include <pwd.h>

#include <alloca.h>
#include <malloc.h>
#include <sys/types.h>
#include <sys/wait.h>

#undef va_arg
#define va_arg(_1, _2) __PT__va_arg(_1, _2)

#include "define.h"
#include "arch.h"
#include "cpuconf.h"
#include "config.h"
#include "typedefs.h"
#include "cstructs.h"
#include "tree.h"
#include "link.h"
#include "opcode.h"
#include "lexdef.h"
#include "rmacros.h"
#include "rstructs.h"

#include "noexpand.r"

#output __RTT_OUTPUT

#passthru "definitions" #define __GENERATED_FROM_RTT 1

#passthru "includes" #include <stddef.h>
#passthru "includes" #include <stdarg.h>
#passthru "includes" #include <inttypes.h>
#passthru "includes" #include <unistd.h>
#passthru "includes" #include <sys/stat.h>
#passthru "includes" #include <time.h>
#passthru "includes" #include <math.h>
#passthru "includes" #include <stdint.h>

#passthru "includes" #include <stdlib.h>
#passthru "includes" #include <stdio.h>
#passthru "includes" #include <string.h>
#passthru "includes" #include <fcntl.h>
#passthru "includes" #include <assert.h>
#passthru "includes" #include <locale.h>
#passthru "includes" #include <ctype.h>
#passthru "includes" #include <limits.h>
#passthru "includes" #include <signal.h>
#passthru "includes" #include <setjmp.h>
#passthru "includes" #include <errno.h>
#passthru "includes" #include <pthread.h>
#passthru "includes" #include <sys/mman.h>
#passthru "includes" #include <utime.h>
#passthru "includes" #include <dlfcn.h>
#passthru "includes" #include <sys/time.h>
#passthru "includes" #include <sys/resource.h>
#passthru "includes" #include <pwd.h>

#passthru "includes" #include <alloca.h>
#passthru "includes" #include <malloc.h>
#passthru "includes" #include <sys/types.h>
#passthru "includes" #include <sys/wait.h>

#passthru "includes" #include "define.h"
#passthru "includes" #include "arch.h"
#passthru "includes" #include "cpuconf.h"
#passthru "includes" #include "config.h"
#passthru "includes" #include "typedefs.h"
#passthru "includes" #include "cstructs.h"
#passthru "includes" #include "tree.h"
#passthru "includes" #include "link.h"
#passthru "includes" #include "opcode.h"
#passthru "includes" #include "lexdef.h"
#passthru "includes" #include "rmacros.h"
#passthru "includes" #include "rstructs.h"

/*
 * "tglobals.r" must be included before all other code that also includes
 * "tglobals.h".
 */
#include "tglobals.c"

#include "lcode.c"
#include "lglob.c"
#include "link.c"
#include "llex.c"
#include "lmem.c"
#include "lnklist.c"
#include "lsym.c"
#include "opcode.c"
#include "tcode.c"
#include "tlex.c"
#include "tmem.c"
#include "tparse.c"
#include "trans.c"
#include "tree.c"
#include "tsym.c"
#include "util.c"
#include "munix.c"
#include "long.c"
#include "filepart.c"
#include "alloc.c"
#include "localely.c"
#include "strtbl.c"
#include "ipp.c"

/* unified icon/icont program?
 */
#include "tunix.c"

/* what about these? */
/* #include "ixhdr.c" */
/* #include "newhdr.c" */

/* #define C_GENERIC_CONSOLE */

#ifdef C_GENERIC_CONSOLE
int main(int argc, char **argv)
{
   puts("Now what?");
   return 0;
}
#endif
