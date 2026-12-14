# Use Ubuntu 22.04 as base image
FROM ubuntu:22.04

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies including software-properties-common
RUN apt-get update && apt-get install -y \
    curl \
    git

# Add NodeSource Node.js 22 repo and install nodejs
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get install -y nodejs dos2unix && \
    apt-get clean


# Create a non-root user with password
RUN useradd -u 10002 -ms /bin/bash node && \
    echo 'node:node' | chpasswd && \
    adduser node sudo

COPY --chown=node:node start.sh /home/node/start.sh

RUN chmod +x /home/node/start.sh

COPY --chown=node:node package.json /home/node/lib/package.json

# Switch to non-root user
USER 10002


RUN cd /home/node/lib && npm install && rm package.json

# Expose the port will use
EXPOSE 4000

WORKDIR /home/node

ENTRYPOINT ["/home/node/start.sh"]

# CMD ["npm", "start"]
