# SAP BTP Development Container

A pre-configured development container for SAP Business Technology Platform (BTP) development with CAP (Cloud Application Programming) and UI5 tooling.

## Overview

This devcontainer provides a complete development environment for SAP BTP applications, including:

- **SAP CAP Development Kit** - For building cloud-native applications
- **UI5 Tooling** - For developing SAP Fiori/UI5 applications  
- **Cloud Foundry CLI** - For deploying to SAP BTP
- **Essential Development Tools** - Git, SQLite, Vim, fzf, bat, and more

## What's Included

### Core Technologies
- Node.js (version 22) with npm
- SAP CAP Development Kit (`@sap/cds-dk`)
- UI5 CLI (`@ui5/cli`)
- Yeoman and Easy UI5 Generator for scaffolding

### Development Tools
- Cloud Foundry CLI (`cf8-cli`)
- SQLite3 for local database development
- Git for version control
- Vim text editor
- fzf (fuzzy finder) and bat (syntax highlighting)

### VS Code Extensions
- SAP CDS Language Support
- ESLint for code quality
- REST Client for API testing
- SQLite Viewer
- Rainbow CSV for data files
- Prettier for code formatting
- SAP Fiori Tools extension pack

## Quick Start

### Prerequisites
- [Visual Studio Code](https://code.visualstudio.com/)
- [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
- [Docker Desktop](https://www.docker.com/products/docker-desktop)

### Usage

1. **Copy the devcontainer configuration**:
   ```bash
   cp -r .devcontainer /path/to/your/project/
   ```

2. **Open in VS Code**:
   - Open your project folder in VS Code
   - When prompted, click "Reopen in Container"
   - Or use Command Palette: `Dev Containers: Reopen in Container`

3. **Start developing**:
   - The container will automatically build and configure the environment
   - Port 4004 is forwarded for CAP applications
   - All SAP development tools are ready to use

### Alternative: Direct Docker Usage

```bash
# Build the container
docker build -t btp-dev .

# Run interactively
docker run --rm -it btp-dev bash
```

## Common Commands

Once inside the container, you can use:

```bash
# Initialize a new CAP project
cds init my-bookshop

# Start CAP development server
cds watch

# Create UI5 application
yo easy-ui5

# Build UI5 application
ui5 build

# Deploy to Cloud Foundry
cf push
```

## Port Configuration

- **4004** - Default CAP application port (automatically forwarded)

## Base Image

Built on Microsoft's official devcontainer for JavaScript/Node.js:
- Base: `mcr.microsoft.com/devcontainers/javascript-node:dev-22`
- Documentation: https://mcr.microsoft.com/en-us/artifact/mar/devcontainers/javascript-node

## Contributing

Feel free to customize the Dockerfile and devcontainer.json to suit your specific development needs.
