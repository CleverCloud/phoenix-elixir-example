# Phoenix Elixir Example Application on Clever Cloud
[![Clever Cloud - PaaS](https://img.shields.io/badge/Clever%20Cloud-PaaS-orange)](https://clever-cloud.com)

This is a simple Phoenix application that demonstrates how to deploy an Elixir web application to Clever Cloud using the Elixir runtime.

## About the Application

This application provides a simple web page:
- `/` - Displays a welcome page with the Phoenix version

## Technology Stack

- [Elixir](https://elixir-lang.org/) 1.19
- [Phoenix](https://www.phoenixframework.org/) 1.8
- [Bandit](https://github.com/mtrudel/bandit) (HTTP server)

## Prerequisites

- Elixir 1.15+
- Erlang/OTP 26+

## Running the Application Locally

### Development Mode

```bash
mix setup
mix phx.server
```

The application will be accessible at http://localhost:4000.

You can also run it inside IEx (Interactive Elixir):

```bash
iex -S mix phx.server
```

## Deploying on Clever Cloud

You have two options to deploy your Phoenix application on Clever Cloud: using the Web Console or using the Clever Tools CLI.

### Option 1: Deploy using the Web Console

#### 1. Create an account on Clever Cloud

If you don't already have an account, go to the [Clever Cloud console](https://console.clever-cloud.com/) and follow the registration instructions.

#### 2. Set up your application on Clever Cloud

1. Log in to the [Clever Cloud console](https://console.clever-cloud.com/)
2. Click on "Create" and select "An application"
3. Choose "Elixir" as the runtime environment
4. Configure your application settings (name, region, etc.)

#### 3. Configure Environment Variables

Add the following environment variables in the Clever Cloud console:

| Variable | Value | Description |
|----------|-------|-------------|
| `CC_ELIXIR_VERSION` | `1.19` | Specifies the Elixir version |
| `SECRET_KEY_BASE` | *(generate with `mix phx.gen.secret`)* | Secret key for signing cookies and sessions |
| `PHX_SERVER` | `true` | Tells Phoenix to start the web server |
| `PHX_HOST` | `your-app.cleverapps.io` | Your application's hostname |
| `PORT` | `8080` | Port the application listens on (Clever Cloud default) |

#### 4. Deploy Your Application

You can deploy your application using Git:

```bash
# Add Clever Cloud as a remote repository
git remote add clever git+ssh://git@push-par-clevercloud-customers.services.clever-cloud.com/app_<your-app-id>.git

# Push your code to deploy
git push clever master
```

### Option 2: Deploy using Clever Tools CLI

#### 1. Install Clever Tools

Install the Clever Tools CLI following the [official documentation](https://www.clever-cloud.com/doc/clever-tools/getting_started/):

```bash
# Using npm
npm install -g clever-tools

# Or using Homebrew (macOS)
brew install clever-tools
```

#### 2. Log in to your Clever Cloud account

```bash
clever login
```

#### 3. Create a new application

```bash
# Step 1: Initialize the current directory as a Clever Cloud application
clever create --type elixir <YOUR_APP_NAME>

# Step 2: Set the required environment variables
clever env set CC_ELIXIR_VERSION "1.19"
clever env set SECRET_KEY_BASE "$(mix phx.gen.secret)"
clever env set PHX_SERVER "true"
clever env set PHX_HOST "$(clever domain | sed 's|/$||')"
clever env set PORT "8080"
```

#### 4. Deploy your application

```bash
clever deploy
```

#### 5. Open your application in a browser

Once deployed, you can access your application at `https://<YOUR_DOMAIN_NAME>/`.

### Monitoring Your Application

Once deployed, you can monitor your application through:

- **Web Console**: The Clever Cloud console provides logs, metrics, and other tools to help you manage your application.
- **CLI**: Use `clever logs` to view application logs and `clever status` to check the status of your application.

## Additional Resources

- [Clever Cloud Elixir Documentation](https://www.clever-cloud.com/developers/doc/applications/elixir/)
- [Phoenix Framework Guides](https://hexdocs.pm/phoenix/overview.html)
- [Elixir Documentation](https://elixir-lang.org/docs.html)
