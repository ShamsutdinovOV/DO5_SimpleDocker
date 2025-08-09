FROM alpine/git
WORKDIR /home
RUN  apk update && \
    apk add gcc libc-dev fcgi-dev spawn-fcgi procps nginx
COPY ./nginx/nginx.conf /etc/nginx/
COPY server.c /home/
COPY run.sh /home/
RUN chmod +x /home/run.sh
ENTRYPOINT ["sh", "/home/run.sh"]

