FROM quay.io/keycloak/keycloak:22.0.5

# Build options. They are fixed in the image by "kc.sh build".
ENV KC_DB=postgres
ENV KC_HTTP_RELATIVE_PATH=/auth
ENV KC_CACHE=local

# Trust the Antrema CAs. LDAP with StartTLS needs them.
USER root
COPY antrema-ca*.crt /tmp/antrema/
RUN for cert in /tmp/antrema/*.crt; do \
    keytool -importcert -noprompt -cacerts -storepass changeit \
      -alias "$(basename "$cert" .crt)" -file "$cert" || exit 1; \
  done \
  && rm -r /tmp/antrema
USER 1000

RUN /opt/keycloak/bin/kc.sh build
