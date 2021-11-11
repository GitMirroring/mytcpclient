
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
# note. required openssl/ssl.h and openssl/crypto.h
#

INCLUDES = \
-I$(top_srcdir)/src/_ext/output/include \
-I$(top_srcdir)/src/client/include \
-I$(top_srcdir)/src/client/protocol/tcp/include \
-I$(top_srcdir)/src/client/protocol/ssl/include \
-I$(top_srcdir)/src/client/protocol/smtp/include 

noinst_LIBRARIES = libsmtp.a
libsmtp_a_SOURCES = smtp.c

EXTRA_DIST = include/smtp.h include/smtp_messages.h 
