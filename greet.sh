#!/bin/bash
# Conky greeting — Indonesian
H=$(date +%H)
USER_NAME="${USER:-nusantara}"
if [ $H -lt 12 ]; then
    echo "Selamat pagi, $USER_NAME"
elif [ $H -lt 17 ]; then
    echo "Selamat siang, $USER_NAME"
else
    echo "Selamat malam, $USER_NAME"
fi
