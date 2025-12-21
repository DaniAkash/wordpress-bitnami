[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/wordpress-bitnami-1?referralCode=ynD8AX&utm_medium=integration&utm_source=template&utm_campaign=generic)

# WordPress Bitnami Deployment

This repository provides a reliable way to deploy a WordPress Bitnami image to Railway, offering a robust cloud hosting solution. Additionally, it includes a convenient Docker Compose setup for running WordPress locally, enabling seamless development and testing.

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Quick Start

1. Clone the repository:
   ```bash
   git clone https://github.com/DaniAkash/wordpress-bitnami.git
   cd wordpress-bitnami
   ```

2. Create a `.env` file with your configuration:
   ```bash
   cp .env.example .env
   ```

3. Run WordPress:
   ```bash
   docker compose up -d
   ```

4. Access WordPress at [http://localhost:8080](http://localhost:8080)

## Configuration

Create a `.env` file with the following variables:

```env
# Database
MARIADB_ROOT_USER=super_admin
MARIADB_ROOT_PASSWORD=super_password
MARIADB_DATABASE=wordpress

# WordPress Admin
WORDPRESS_USERNAME=admin
WORDPRESS_PASSWORD=admin123
WORDPRESS_EMAIL=admin@example.com
WORDPRESS_FIRST_NAME=Admin
WORDPRESS_LAST_NAME=User
WORDPRESS_BLOG_NAME="My WordPress Site"
```

## Services

| Service   | Port | Description          |
|-----------|------|----------------------|
| WordPress | 8080 | HTTP                 |
| WordPress | 8443 | HTTPS                |
| MariaDB   | 3306 | Database (internal)  |

## Commands

```bash
# Start services
docker compose up -d

# Stop services
docker compose down

# View logs
docker compose logs -f

# Reset everything (removes data)
docker compose down -v
```

## Data Persistence

Data is persisted in Docker volumes:
- `mariadb_data` - Database files
- `wordpress_data` - WordPress files and uploads

## License

MIT
