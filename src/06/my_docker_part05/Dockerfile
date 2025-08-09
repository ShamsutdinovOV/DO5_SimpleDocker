FROM alpine/git

WORKDIR /home
RUN  apk update && \
    apk add --no-cache gcc libc-dev fcgi-dev spawn-fcgi procps nginx
COPY ./nginx/nginx.conf /etc/nginx/
COPY server.c /home/
COPY run.sh /home/
RUN chmod +x /home/run.sh
USER root
ENTRYPOINT ["sh", "/home/run.sh"] 
HEALTHCHECK --interval=30s --retries=2 CMD curl -f http://localhost:80 || exit 1
