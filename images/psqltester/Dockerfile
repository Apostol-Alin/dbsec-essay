FROM postgres@sha256:f8f9045d6c44914ba11f543c384de341695e210d2af440c6b82a409de20a80c6

RUN apt-get update -qq && \
    apt-get install -y -qq ca-certificates libpq-oauth

CMD [ "tail", "-F", "/dev/null"]
