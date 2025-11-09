# SwissFiles

SwissFiles is a Phoenix-based web application built using an umbrella project structure. It provides a foundation for building file management and web applications using the Phoenix Framework.

## Project Structure

This is an Elixir umbrella project containing two applications:

- **swiss_files** - The core business logic and data layer
- **swiss_files_web** - The Phoenix web interface

## Getting Started

### Prerequisites

- Elixir 1.14 or later
- Erlang/OTP 25 or later
- PostgreSQL database
- Node.js (for asset compilation)

### Installation

1. Install dependencies:
   ```bash
   mix setup
   ```

2. Start the Phoenix server:
   ```bash
   cd apps/swiss_files_web
   mix phx.server
   ```

3. Visit [`localhost:4000`](http://localhost:4000) in your browser

## Development

### Running Tests

```bash
mix test
```

### Database Operations

```bash
# Create the database
mix ecto.create

# Run migrations
mix ecto.migrate

# Reset the database
mix ecto.reset
```

## Learn More

- Official Phoenix website: https://www.phoenixframework.org/
- Phoenix guides: https://hexdocs.pm/phoenix/overview.html
- Elixir documentation: https://elixir-lang.org/docs.html
