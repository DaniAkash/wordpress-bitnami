FROM bitnami/wordpress:latest

USER root

# Create entrypoint wrapper - fix permissions only if paths exist
RUN printf '#!/bin/bash\nset -e\nchown -R 1001:1001 /bitnami/wordpress 2>/dev/null || true\nchown -R 1001:1001 /bitnami/apache 2>/dev/null || true\nexec runuser -u 1001 -- /opt/bitnami/scripts/wordpress/entrypoint.sh /opt/bitnami/scripts/wordpress/run.sh\n' > /docker-entrypoint.sh && \
    chmod +x /docker-entrypoint.sh

ENTRYPOINT ["/docker-entrypoint.sh"]
