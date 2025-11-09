# SwissFiles

The core application layer of the SwissFiles umbrella project. This application contains the business logic, data models, database interactions, and shared functionality.

## Components

- **Application** - OTP application supervisor and startup logic
- **Repo** - Ecto repository for database operations
- **Mailer** - Email functionality using Swoosh

## Database

This application uses PostgreSQL through Ecto for data persistence. The database configuration can be found in `config/config.exs` and environment-specific configs.

### Running Migrations

From the umbrella root:
```bash
cd apps/swiss_files
mix ecto.migrate
```

## Usage

This application is designed to be used by other applications in the umbrella, particularly `swiss_files_web`. It should not be run standalone.
