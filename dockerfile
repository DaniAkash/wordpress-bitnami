FROM bitnami/wordpress:6.4.2

USER root

# Create and set permissions for volume mount
RUN mkdir -p /bitnami/wordpress /bitnami/apache && \
    chown -R 1001:1001 /bitnami && \
    chmod -R 755 /bitnami

USER 1001
