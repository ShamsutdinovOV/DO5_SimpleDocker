#!/bin/bash
pkill nginx || true
pkill spawn-fcgi || true
gcc -Wall -Werror -Wextra server.c -o /home/server.fcgi -lfcgi
/home/server.fcgi &
sleep 2
nginx -g "daemon off;"