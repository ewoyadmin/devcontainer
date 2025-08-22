# syntax=docker/dockerfile:1

ARG VARIANT="dev-22"
FROM mcr.microsoft.com/devcontainers/javascript-node:${VARIANT}

# Install some generally useful tools
RUN apt-get update && apt-get -y install --no-install-recommends curl git sqlite3 vim fzf bat

RUN (apt update && apt install --yes curl gnupg) > /dev/null 2>&1

# Add the Cloud Foundry GPG key
RUN curl -fsSL https://packages.cloudfoundry.org/debian/cli.cloudfoundry.org.key | gpg --dearmor -o /usr/share/keyrings/cloudfoundry-keyring.gpg

# Add the Cloud Foundry repository
RUN echo "deb [signed-by=/usr/share/keyrings/cloudfoundry-keyring.gpg] https://packages.cloudfoundry.org/debian stable main" | tee /etc/apt/sources.list.d/cloudfoundry.list

RUN apt update > /dev/null 2>&1

# Install the Cloud Foundry CLI
RUN apt install --yes cf8-cli

# Install CAP, UI5 Tooling, Yeoman, Easy UI5 Generator
RUN npm install -g @sap/cds-dk @ui5/cli yo generator-easy-ui5

# Install SAP CAP SDK globally
USER node
WORKDIR /home/node

# Copy .bash_aliases file
COPY .bash_aliases /home/node/.bash_aliases