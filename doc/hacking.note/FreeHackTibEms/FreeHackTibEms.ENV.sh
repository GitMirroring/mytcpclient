# -- environment tibco reverse ;) 

export CPPFLAGS=""
export LDFLAGS=""

# OPENSSL
#export CPPFLAGS="-I/home/jack0e/Desktop/stunnelHack/source/openssl-0.9.8g/include/ "
#export LDFLAGS="-L/home/jack0e/Desktop/stunnelHack/source/openssl-0.9.8g/lib/ "

# TIBCO EMS
export CPPFLAGS=$CPPFLAGS"-I/home/jack0e/ems.server/5.0.0.000/ems/5.0/include/"
export LDFLAGS=$LDFLAGS"-L/home/jack0e/ems.server/5.0.0.000/ems/5.0/lib/"
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/home/jack0e/ems.server/5.0.0.000/ems/5.0/lib/


echo "CPPGLAGS: $CPPFLAGS"
echo "LDFLAGS: $LDFLAGS"
echo "LD_LIBRARY_PATH: $LD_LIBRARY_PATH"

make distcheck
