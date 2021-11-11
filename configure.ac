#                                               -*- Autoconf -*-
# Process this file with autoconf to produce a configure script.

AC_PREREQ([2.69])
AC_INIT(myTCPClient, 0.0.7, raffaele.granito@tiscali.it)                                  # UPD
AC_CONFIG_SRCDIR([config.h.in])
AC_CONFIG_HEADERS([config.h])

# Checks for programs.
AC_PROG_CC
#AC_PROG_INSTALL
#AC_PROG_MAKE_SET

#Aggiunto a mano successivamente. R.Granito (20/01/2009)                                  # ADD
AM_INIT_AUTOMAKE                                                                          # ADD
AC_PROG_RANLIB                                                                            # ADD

#Aggiunto a mano successivamente. R.Granito (20/04/2018)
AC_ARG_WITH([tibems], [AS_HELP_STRING([--with-tibems], [Tibco EMS support (no|check) @<:@default=no@:>@])], [], [with_tibems=no])

# Checks for libraries.
# FIXME: Replace `main' with a function in `-lcrypto':
AC_CHECK_LIB([crypto], [main])
# FIXME: Replace `main' with a function in `-lpthread':
AC_CHECK_LIB([pthread], [main])
# FIXME: Replace `main' with a function in `-lssl':
AC_CHECK_LIB([ssl], [main])

#Aggiunto a mano successivamente. R.Granito (20/04/2018)
LIBTIBEMS=
AS_IF([test "x$with_tibems" != xno],
      [AC_CHECK_LIB([tibems],
                    [main],
                    [AC_SUBST([LIBTIBEMS],
                              ["-ltibems"])
                     AC_DEFINE([HAVE_LIBTIBEMS],
                               [1],
                               [Defineif you have libtibems])
                    ],
                    [if test "x$with_tibems" != xcheck; then
                        AC_MSG_FAILURE([--with-tibems was given, but test for libtibems failed])
                     fi
                    ],
                    -ltibems)
      ]
)

# Checks for header files.
AC_HEADER_RESOLV
AC_CHECK_HEADERS([OS.h arpa/inet.h fcntl.h inttypes.h limits.h malloc.h memory.h netdb.h netinet/in.h stddef.h stdint.h stdlib.h string.h sys/ioctl.h sys/param.h sys/socket.h sys/time.h sys/timeb.h termios.h unistd.h])

# Checks for typedefs, structures, and compiler characteristics.
AC_CHECK_HEADER_STDBOOL
AC_C_INLINE
AC_TYPE_PID_T
AC_TYPE_SIZE_T
AC_TYPE_SSIZE_T
AC_TYPE_UINT16_T
AC_TYPE_UINT32_T

# Checks for library functions.
AC_FUNC_ERROR_AT_LINE
AC_FUNC_FORK
AC_FUNC_LSTAT_FOLLOWS_SLASHED_SYMLINK
AC_FUNC_MALLOC
AC_CHECK_FUNCS([alarm bzero gethostbyaddr gethostbyname gettimeofday inet_ntoa memmove memset pow select socket strcasecmp strchr strcspn strdup strerror strrchr strspn strstr strtoul])

AC_CONFIG_FILES([Makefile
                 src/_ext/conf/Makefile
                 src/_ext/output/Makefile
                 src/_ext/param/Makefile
                 src/_ext/strIPv4/Makefile
                 src/client/Makefile
                 src/client/protocol/ems/Makefile
                 src/client/protocol/http/Makefile
                 src/client/protocol/smtp/Makefile
                 src/client/protocol/ssl/Makefile
                 src/client/protocol/tcp/Makefile
                 src/client/protocol/tems/Makefile
                 src/frontend/Makefile])
AC_OUTPUT
