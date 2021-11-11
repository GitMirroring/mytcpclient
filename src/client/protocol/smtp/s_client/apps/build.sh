#!/bin/bash

home=/home/37502307/_mytcpclient/mytcpclient-0.0.5r5/src/client/protocol/smtp/s_client/

gcc s_client.c -o s_client \
s_cb.o \
apps.o \
app_rand.o \
s_socket.o \
-I $home/include/ \
-I $home/apps/ \
-I $home/ \
-L $home \
-lssl \
-lcrypto

