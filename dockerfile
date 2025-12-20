FROM bitnami/wordpress:latest

USER root

RUN printf '#!/bin/bash\nset -e\nchown -R 1001:1001 /bitnami/wordpress 2>/dev/null || true\nchown -R 1001:1001 /bitnami/apache 2>/dev/null || true\nexport HOME=/opt/bitnami/wordpress\nexec /opt/bitnami/scripts/wordpress/entrypoint.sh\n' > /railway-entrypoint.sh && \
    chmod +x /railway-entrypoint.sh

ENTRYPOINT ["/railway-entrypoint.sh"]
CMD ["/opt/bitnami/scripts/apache/run.sh"]
