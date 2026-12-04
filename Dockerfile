# Includes jpgc-udp, jpgc-standard, jpgc-graphs-basic, jpgc-graphs-additional, bzm-parallel and bzm-random-csv.
FROM qainsights/jmeter:5.6.3-plugins

LABEL org.opencontainers.image.authors="NaveenKumar Namachivayam"
LABEL org.opencontainers.image.url="https://qainsights.com"
LABEL org.opencontainers.image.description="Apache JMeter Dockerfile for GitHub Actions with JMeter Plugins"
LABEL org.opencontainers.image.version="1.0"

# GitHub runs Docker actions as root so they can write to the mounted workspace.
USER root

# Kept from the previous image so OS Process Samplers that call bash still work.
RUN apk add --no-cache bash

COPY perfaction-entrypoint.sh /perfaction-entrypoint.sh
RUN sed -i 's/\r$//' /perfaction-entrypoint.sh && chmod +x /perfaction-entrypoint.sh

ENTRYPOINT ["/perfaction-entrypoint.sh"]
