#!/bin/bash
pkill nginx || true
pkill spawn-fcgi || true
export DOCKER_CONTENT_TRUST=1
gcc -Wall -Werror -Wextra server.c -o /home/server.fcgi -lfcgi
/home/server.fcgi &
sleep 2
nginx -g "daemon off;"