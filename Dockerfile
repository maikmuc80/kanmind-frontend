# Static frontend behind nginx; nginx also forwards the API to the backend service.
FROM nginx:1.29-alpine
COPY deploy/nginx/default.conf /etc/nginx/conf.d/default.conf
COPY deploy/nginx/security-headers.conf /etc/nginx/snippets/security-headers.conf
COPY index.html styles.css script.js /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets
COPY pages /usr/share/nginx/html/pages
COPY shared /usr/share/nginx/html/shared
# Alpine: 127.0.0.1 instead of localhost, otherwise wget tries IPv6
HEALTHCHECK --interval=30s --timeout=5s --retries=3 CMD wget -qO- http://127.0.0.1/healthz >/dev/null || exit 1
