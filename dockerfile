FROM bitnami/wordpress:latest

USER root

RUN printf '#!/bin/bash\nset -e\nchown -R 1001:1001 /bitnami/wordpress 2>/dev/null || true\nchown -R 1001:1001 /bitnami/apache 2>/dev/null || true\nsu -s /bin/bash -c "/opt/bitnami/scripts/wordpress/entrypoint.sh /opt/bitnami/scripts/wordpress/run.sh" daemon\n' > /railway-entrypoint.sh && \
    chmod +x /railway-entrypoint.sh

ENTRYPOINT ["/railway-entrypoint.sh"]
