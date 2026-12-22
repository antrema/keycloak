FROM quay.io/keycloak/keycloak:24.0.5

# Build options. They are fixed in the image by "kc.sh build".
ENV KC_DB=postgres
ENV KC_HTTP_RELATIVE_PATH=/auth
ENV KC_CACHE=local

# Trust the Antrema CAs. LDAP with StartTLS needs them.
COPY antrema-ca*.crt /opt/keycloak/conf/truststores/

RUN /opt/keycloak/bin/kc.sh build
