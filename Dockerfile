FROM ubuntu:24.04


RUN apt-get update
RUN apt-get install -y fortune-mod cowsay netcat-openbsd
ENV PATH="/usr/games:${PATH}"

WORKDIR /app


COPY wisecow.sh .
RUN chmod +x wisecow.sh
RUN useradd -m accuknox
RUN chown -R accuknox:accuknox /app
USER accuknox


EXPOSE 4499

CMD ["./wisecow.sh"]

