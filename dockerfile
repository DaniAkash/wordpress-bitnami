FROM bitnami/wordpress:latest

USER root

# Install gosu for proper user switching
RUN install_packages gosu

# Create wrapper script that fixes permissions then drops to user 1001
RUN echo '#!/bin/bash\n\
set -e\n\
chown -R 1001:1001 /bitnami/wordpress /bitnami/apache\n\
exec gosu 1001 "$@"' \
> /entrypoint-wrapper.sh && chmod +x /entrypoint-wrapper.sh

ENTRYPOINT ["/entrypoint-wrapper.sh", "/opt/bitnami/scripts/wordpress/entrypoint.sh"]
CMD ["/opt/bitnami/scripts/wordpress/run.sh"]