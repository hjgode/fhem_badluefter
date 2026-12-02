#!/bin/bash
if [ -d FHEM ]; then
   cd FHEM
fi
if [ $? -eq 0 ]; then
    echo OK
    ls -l -G --time-style +"%Y-%m-%d %H:%M:%S" 98*.pm |awk '{print "UPD " $4 " " $5 "_" $6 " FHEM/" $7 }'>../controls_BadLuefter.txt
    cd ..
    cat controls_BadLuefter.txt
else
    echo "FAIL FHEM directory does not exist"
fi


