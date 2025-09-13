# syntax=docker/dockerfile:1

ARG VARIANT="dev-22"
FROM mcr.microsoft.com/devcontainers/javascript-node:${VARIANT}

# Install some generally useful tools
RUN apt-get update && apt-get -y install --no-install-recommends curl git sqlite3 vim fzf bat gnupg

# Install Cloud Foundry CLI using direct download (more reliable)
RUN curl -fsSL "https://packages.cloudfoundry.org/stable?release=linux64-binary&version=v8&source=github" | tar -xzC /usr/local/bin

# Install CAP, UI5 Tooling, Yeoman, Easy UI5 Generator
RUN npm install -g @sap/cds-dk @ui5/cli yo generator-easy-ui5

# Install SAP CAP SDK globally
USER node
WORKDIR /home/node

# Copy .bash_aliases file
COPY .bash_aliases /home/node/.bash_aliases