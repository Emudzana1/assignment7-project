FROM fedora:latest

USER root

RUN dnf -y install httpd shadow-utils && dnf clean all

RUN mkdir -p /structure && chmod 777 /structure

USER sync
RUN mkdir /structure/sync-work

USER nobody
RUN mkdir /structure/nobody-work

USER root
RUN useradd collin

RUN echo "Containers are easy!" > /var/www/html/index.html

EXPOSE 80

ENTRYPOINT /usr/sbin/httpd -DFOREGROUND
