#!/bin/bash
docker build -t my_docker:part04 .
docker run -d -p 80:81 --name nginx_04 my_docker:part04