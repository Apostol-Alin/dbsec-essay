FROM postgres@sha256:f8f9045d6c44914ba11f543c384de341695e210d2af440c6b82a409de20a80c6 AS builder

ARG PG_OIDC_VALIDATOR_VERSION="1.1.0"

# Follow postgres customization with oidc validator from here https://github.com/percona/pg_oidc_validator/blob/main/examples/keycloak/docker-compose.yml
# 1.1.0 has no .deb assets, so it is built from the source tag. clang-19 is needed because the server was built with LLVM (JIT bitcode).
RUN apt-get update -qq && \
    apt-get install -y -qq --no-install-recommends build-essential git ca-certificates libcurl4-openssl-dev postgresql-server-dev-19 clang-19 && \
    git clone --depth 1 --branch ${PG_OIDC_VALIDATOR_VERSION} https://github.com/Percona-Lab/pg_oidc_validator.git /tmp/pg_oidc_validator && \
    make -C /tmp/pg_oidc_validator USE_PGXS=1 install -j && \
    rm -rf /tmp/pg_oidc_validator /var/lib/apt/lists/*

FROM postgres@sha256:f8f9045d6c44914ba11f543c384de341695e210d2af440c6b82a409de20a80c6

RUN apt-get update -qq && \
    apt-get install -y -qq --no-install-recommends libcurl4t64 && \
    rm -rf /var/lib/apt/lists/*

COPY --from=builder /usr/lib/postgresql/19/lib/pg_oidc_validator.so /usr/lib/postgresql/19/lib/pg_oidc_validator.so
