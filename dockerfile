FROM bitnami/wordpress:latest

# Declare build arguments
ARG WORDPRESS_DATABASE_HOST
ARG WORDPRESS_DATABASE_PORT_NUMBER
ARG WORDPRESS_DATABASE_USER
ARG WORDPRESS_DATABASE_PASSWORD
ARG WORDPRESS_DATABASE_NAME
ARG WORDPRESS_USERNAME
ARG WORDPRESS_PASSWORD
ARG WORDPRESS_EMAIL
ARG WORDPRESS_FIRST_NAME
ARG WORDPRESS_LAST_NAME
ARG WORDPRESS_BLOG_NAME

# Set them as environment variables
ENV WORDPRESS_DATABASE_HOST=${WORDPRESS_DATABASE_HOST}
ENV WORDPRESS_DATABASE_PORT_NUMBER=${WORDPRESS_DATABASE_PORT_NUMBER}
ENV WORDPRESS_DATABASE_USER=${WORDPRESS_DATABASE_USER}
ENV WORDPRESS_DATABASE_PASSWORD=${WORDPRESS_DATABASE_PASSWORD}
ENV WORDPRESS_DATABASE_NAME=${WORDPRESS_DATABASE_NAME}
ENV WORDPRESS_USERNAME=${WORDPRESS_USERNAME}
ENV WORDPRESS_PASSWORD=${WORDPRESS_PASSWORD}
ENV WORDPRESS_EMAIL=${WORDPRESS_EMAIL}
ENV WORDPRESS_FIRST_NAME=${WORDPRESS_FIRST_NAME}
ENV WORDPRESS_LAST_NAME=${WORDPRESS_LAST_NAME}
ENV WORDPRESS_BLOG_NAME=${WORDPRESS_BLOG_NAME}

USER root

RUN echo '#!/bin/bash' > /opt/bitnami/scripts/wordpress/entrypoint-wrapper.sh && \
    echo 'chown -R 1001:1001 /bitnami/wordpress /bitnami/apache 2>/dev/null || true' >> /opt/bitnami/scripts/wordpress/entrypoint-wrapper.sh && \
    echo 'exec /opt/bitnami/scripts/wordpress/entrypoint.sh "$@"' >> /opt/bitnami/scripts/wordpress/entrypoint-wrapper.sh && \
    chmod +x /opt/bitnami/scripts/wordpress/entrypoint-wrapper.sh

ENTRYPOINT ["/opt/bitnami/scripts/wordpress/entrypoint-wrapper.sh"]
CMD ["/opt/bitnami/scripts/wordpress/run.sh"]
