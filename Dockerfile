
FROM postgres:15

# Default DB creds
ENV POSTGRES_USER=admin12
ENV POSTGRES_PASSWORD=admin123
ENV POSTGRES_DB=ecommerce  # we'll override and create universitydb in init.sql

# Copy initialization script
COPY init.sql /docker-entrypoint-initdb.d/
