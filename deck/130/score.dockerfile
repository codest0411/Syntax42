FROM alpine:3.20

ARG SCORE_LHS=6
ARG SCORE_RHS=7
ENV SCORE=42 \
    TEMP_C=100 \
    TARGET=42

LABEL org.opencontainers.image.title="Syntax42" \
      org.opencontainers.image.description="Syntax42 challenge runner"

WORKDIR /syntax42

RUN set -eu; \
    ans=$((SCORE_LHS * SCORE_RHS)); \
    fact=1; for i in 2 3 4 5 6; do fact=$((fact * i)); done; \
    f=$((TEMP_C * 9 / 5 + 32)); \
    parity=$([ $((ans % 2)) -eq 0 ] && echo even || echo odd); \
    printf 'ans=%s fact=%s tempF=%s parity=%s\n' "$ans" "$fact" "$f" "$parity" > /syntax42/result.txt

HEALTHCHECK --interval=30s --timeout=3s CMD test -s /syntax42/result.txt || exit 1

CMD ["cat", "/syntax42/result.txt"]
