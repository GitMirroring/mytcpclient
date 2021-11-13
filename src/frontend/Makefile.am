
# Copyright (C) 2008
# Raffaele Granito <raffaele.granito@tiscali.it>
#
# This file is part of myTCPClient:
# Universal TCP Client
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.


#
# note. required openssl/libssl.a and openssl/libcrypto.a
#       and libtibems.a 

INCLUDES = \
-I$(top_srcdir)/src/client/include \
-I$(top_srcdir)/src/frontend/include \
-I$(top_srcdir)/src/_ext/param/include \
-I$(top_srcdir)/src/_ext/output/include

bin_PROGRAMS = myTCPClient 

myTCPClient_SOURCES = myTCPClient.c

myTCPClient_LDADD = \
$(top_builddir)/src/_ext/conf/conf.o              \
$(top_builddir)/src/_ext/param/param.o            \
$(top_builddir)/src/_ext/output/output.o          \
$(top_builddir)/src/_ext/strIPv4/strIPv4.o        \
$(top_builddir)/src/client/client.o               \
$(top_builddir)/src/client/protocol/tcp/tcp.o     \
$(top_builddir)/src/client/protocol/ssl/ssl.o     \
$(top_builddir)/src/client/protocol/http/http.o   \
$(top_builddir)/src/client/protocol/ems/ems.o     \
$(top_builddir)/src/client/protocol/tems/tems.o   \
-lm \
-lpthread \
-lssl \
-lcrypto

#.----------------------------------------------------------------------.
#| Link della tibems condizionato al valore della variabile WITH_TIBEMS | 
#| definita nella configure.ac                                          | 
#'----------------------------------------------------------------------' 
#if WITH_TIBEMS 
#myTCPClient_LDADD += "-ltibems"
#endif
#.----------------------------------------------------------------------.
#'----------------------------------------------------------------------'

EXTRA_DIST = include/myTCPClient.h  
