FROM bitnami/wordpress:latest

USER root

# Create entrypoint wrapper using runuser
RUN printf '#!/bin/bash\nset -e\nchown -R 1001:1001 /bitnami/wordpress /bitnami/apache\nexec runuser -u 1001 -- /opt/bitnami/scripts/wordpress/entrypoint.sh /opt/bitnami/scripts/wordpress/run.sh\n' > /docker-entrypoint.sh && \
    chmod +x /docker-entrypoint.sh

ENTRYPOINT ["/docker-entrypoint.sh"]
